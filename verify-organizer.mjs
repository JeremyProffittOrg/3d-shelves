import { spawnSync } from 'node:child_process';
if (process.argv[2]?.endsWith('.3mf')) {
 const result = spawnSync('python', ['-c', `import sys,zipfile,json,xml.etree.ElementTree as ET,posixpath
z=zipfile.ZipFile(sys.argv[1]); cfg=json.loads(z.read('Metadata/project_settings.config'))
ns={'m':'http://schemas.microsoft.com/3dmanufacturing/core/2015/02'}
prod='{http://schemas.microsoft.com/3dmanufacturing/production/2015/06}'
identity=[1,0,0,0,1,0,0,0,1,0,0,0]
def transform(p,t):
 return [sum(p[j]*t[j*3+i] for j in range(3))+t[9+i] for i in range(3)]
def matrix(e):
 t=list(map(float,e.get('transform','').split())) if e.get('transform') else identity
 assert all(abs(sum(t[i*3+k]*t[j*3+k] for k in range(3))-(1 if i==j else 0))<0.00001 for i in range(3) for j in range(3)), 'non-rigid transform changes functional dimensions'
 return t
def points(path,oid):
 doc=ET.fromstring(z.read(path)); obj=doc.find('m:resources/m:object[@id="'+oid+'"]',ns)
 assert obj is not None, 'missing object'
 for v in obj.findall('m:mesh/m:vertices/m:vertex',ns): yield [float(v.get(k)) for k in ('x','y','z')]
 for c in obj.findall('m:components/m:component',ns):
  childpath=c.get(prod+'path',path).lstrip('/')
  for p in points(childpath,c.get('objectid')): yield transform(p,matrix(c))
doc=ET.fromstring(z.read('3D/3dmodel.model')); vertices=[]
for item in doc.findall('m:build/m:item',ns):
 if item.get('printable','1')=='1': vertices.extend(transform(p,matrix(item)) for p in points('3D/3dmodel.model',item.get('objectid')))
assert vertices,'no printable mesh'
lo=[min(p[i] for p in vertices) for i in range(3)]; hi=[max(p[i] for p in vertices) for i in range(3)]
area=[list(map(float,v.split('x'))) for v in cfg['printable_area']]; bedlo=[min(p[i] for p in area) for i in range(2)]+[0]; bedhi=[max(p[i] for p in area) for i in range(2)]+[float(cfg['printable_height'])]
result={'printer':cfg.get('printer_model'),'bounds':[lo,hi],'bed':[bedlo,bedhi],'supports':cfg.get('enable_support'),'pass':False}
print(json.dumps(result))
assert all(lo[i]>=bedlo[i]-0.01 and hi[i]<=bedhi[i]+0.01 for i in range(3)), 'model outside build volume'
assert abs(lo[2])<0.01,'model not resting on build plate'
assert cfg.get('printer_model') in ['Bambu Lab H2D','Bambu Lab H3C'],'wrong printer profile'
assert all(abs(a-b)<0.02 for a,b in zip(sorted([hi[0]-lo[0],hi[1]-lo[1]]),[230,280])) and abs(hi[2]-lo[2]-232.884736)<0.02,'unexpected dimensions'
# The single-material mesh must fit at least one individual nozzle reach area.
regions=cfg.get('extruder_printable_area',[])
if regions:
 boxes=[[list(map(float,p.split('x'))) for p in s.split(',')] for s in regions if s]
 assert any(all(lo[i]>=min(p[i] for p in box)-0.01 and hi[i]<=max(p[i] for p in box)+0.01 for i in range(2)) for box in boxes),'model outside all individual nozzle reach areas'
result['pass']=True;print(json.dumps(result))
`, process.argv[2]], {windowsHide:true, encoding:'utf8'});
 process.stdout.write(result.stdout ?? '');
 process.stderr.write(result.stderr ?? '');
 if (result.error) console.error(result.error.message);
 process.exit(result.status ?? 1);
}
import fs from 'node:fs';
import assert from 'node:assert/strict';
const path = process.argv[2] ?? 'build/stl/77-inch-industrial-shelves-280mm-deep-organizer.stl';
const b = fs.readFileSync(path);
const n = b.readUInt32LE(80);
assert.equal(b.length,84+50*n,'binary STL length');
const vertices=[], triangles=[], lookup=new Map(), edges=new Map();
const lo=[Infinity,Infinity,Infinity], hi=[-Infinity,-Infinity,-Infinity];
for(let i=0;i<n;i++) {
 const t=[];
 for(let j=0;j<3;j++) {
  const p=[0,1,2].map(k=>b.readFloatLE(84+i*50+12+j*12+k*4));
  p.forEach((x,k)=>{lo[k]=Math.min(lo[k],x);hi[k]=Math.max(hi[k],x)});
  const key=p.map(x=>Math.round(x*10000)).join(',');
  if(!lookup.has(key)){lookup.set(key,vertices.length);vertices.push(p)}
  t.push(lookup.get(key));
 }
 assert.equal(new Set(t).size,3,'nondegenerate triangle');triangles.push(t);
 for(let j=0;j<3;j++) {
  const a=t[j],c=t[(j+1)%3],key=a<c?a+','+c:c+','+a;
  const entry=edges.get(key)??{count:0,balance:0,faces:[]};
  entry.count++;entry.balance+=a<c?1:-1;entry.faces.push(i);edges.set(key,entry);
 }
}
const parent=triangles.map((_,i)=>i);
function find(i){while(parent[i]!==i){parent[i]=parent[parent[i]];i=parent[i]}return i}
for(const e of edges.values()) {
 assert.equal(e.count,2,'watertight: two faces per edge');
 assert.equal(e.balance,0,'consistent winding');
 parent[find(e.faces[0])]=find(e.faces[1]);
}
assert.equal(new Set(parent.map((_,i)=>find(i))).size,1,'single connected solid');
const sub=(a,b)=>a.map((x,i)=>x-b[i]);
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const c=Math.SQRT1_2, d=[0,c,-c], y0=230-(127+107.95)*c,z0=10+31.75+107.95*c;
function firstHit(origin,dir) {
 let nearest=Infinity;
 for(const t of triangles) {
  const [a,b,c]=t.map(i=>vertices[i]),e1=sub(b,a),e2=sub(c,a),h=cross(dir,e2),det=dot(e1,h);
  if(Math.abs(det)<1e-10)continue;
  const inv=1/det,s=sub(origin,a),u=dot(s,h)*inv;if(u < -1e-6 || u>1.000001)continue;
  const q=cross(s,e1),v=dot(dir,q)*inv;if(v < -1e-6 || u+v>1.000001)continue;
  const dist=dot(e2,q)*inv;if(dist>1e-5)nearest=Math.min(nearest,dist);
 }
 return nearest;
}
// Check each shelf-top case at the installed equipment and fan positions.
const compute=path.match(/(DGX|Tiny)-([A-Za-z]+)\.stl$/);
if(compute){
 const tiny=compute[1]==='Tiny';
 const style=['Portal','Crossbrace','Louver','Porthole','Chevron','TwinArch','Honeycomb','Fin','Orbit','Diagonal'].indexOf(compute[2]);
 assert.ok(style>=0);
 const tiers=tiny?3:2, pitch=80, height=9+tiers*pitch, rear=tiny?241:217;
 const near=(actual,expected)=>assert.ok(Math.abs(actual-expected)<0.03,actual+' expected '+expected);
 const at=x=>style%2?270-x:x;
 [270,rear+5,height].forEach((extent,i)=>{near(lo[i],0);near(hi[i],extent)});
 // Below the 3 mm high rim the entire footprint must be 270 x 220.
 near(firstHit([135,221,2],[0,-1,0]),1);
 const fans=5*tiers;
 for(let i=0;i<tiers;i++){
  const seat=9+i*pitch;
  const z=seat+52;
  for(const center of [34,84,134,193,239]){
   const x=at(center);
   for(const [dx,dz,r] of [[0,0,17.5],[-16,-16,1.7],[-16,16,1.7],[16,-16,1.7],[16,16,1.7]]){
    near(firstHit([x+dx,rear+2,z+dz],[1,0,0]),r);
    assert.ok(firstHit([x+dx,rear+6,z+dz],[0,-1,0])>6);
   }
  }
  for(const [center,width] of [[84,116],[216,62]]){
   const x=at(center);
   for(const sign of [-1,1]){
    near(firstHit([x,rear+2,seat+16],[sign,0,0]),width/2);
    near(firstHit([x,rear+2,seat+16],[0,0,sign]),13);
   }
   // Route a connector straight through the plate and across the cable space.
   for(const dx of [-15,0,15])for(const dz of [-8,8])
    assert.ok(firstHit([x+dx,rear+6,seat+16+dz],[0,-1,0])>=56.8);
  }
  for(const [x,width,depth,h] of [[tiny?9.6:10.6,tiny?179:150,tiny?182:150,tiny?34.5:50.5],[(tiny?260.4:259.4)-(tiny?64:72),tiny?64:72,162,tiny?40:23]]){
   const cx=at(x+width/2);
   near(firstHit([cx,75,seat+2],[0,0,-1]),2);
   // The front crossbar is solid even when a roof vent lies above the device.
   near(firstHit([cx,8,seat+2],[0,0,1]),pitch-7);
   for(const sign of [-1,1]){
    near(firstHit([cx,75,seat+4],[sign,0,0]),width/2+0.6);
    near(firstHit([cx,4+depth+1,seat+4],[sign,0,0]),width/2-5);
   }
   for(const u of [-0.4,0,0.4])for(const v of [4,h-2])
    assert.ok(firstHit([at(x+width*(0.5+u)),4,seat+v],[0,1,0])>=depth+50.8);
   near(firstHit([cx,4+depth+20,seat-2],[1,0,0]),width*0.4);
  }
 }
 console.log(JSON.stringify({path,tiers,fans,watertight:true,clearance:rear-4-(tiny?182:150)}));
 process.exit(0);
}
// Reuse the connected-mesh and ray checks for the two drawer shelf parts.
if (path.endsWith('-drawer-cabinet.stl') || path.endsWith('-drawer.stl')) {
 const near=(actual,expected)=>assert.ok(Math.abs(actual-expected)<0.01,actual+' expected '+expected);
 if (path.endsWith('-drawer-cabinet.stl')) {
  [280,230,190.9].forEach((value,i)=>near(hi[i],value));
  near(lo[2],-25);
  near(firstHit([140,115,200],[0,0,-1]),12.1);
  for(const axis of [0,1])for(const sign of [-1,1]){
   const dir=[0,0,0], center=[140,115,189.4];
   dir[axis]=sign;
   near(firstHit(center,dir),center[axis]-3);
   center[axis]+=sign*(center[axis]-1.5);
   near(firstHit(center,[0,0,1]),1.5);
  }
  // Both shoulders of the rim follow a 1 mm quarter circle.
  for(const x of [0.5,2.5])near(firstHit([x,115,200],[0,0,-1]),10.1-Math.sqrt(0.75));
  near(firstHit([75,150,-5],[0,1,0]),10);
  near(firstHit([75,150,-5],[0,-1,0]),6);
  for(let col=0;col<3;col++)for(let row=0;row<3;row++){
   const x=5+130/3+col*275/3, z=10+27.15+row*59.3;
   near(firstHit([x,-1,z],[0,1,0]),226);
   for(const sign of [-1,1]){
    near(firstHit([x,100,z],[sign,0,0]),130/3);
    near(firstHit([x,100,z],[0,0,sign]),27.15);
   }
  }
 } else {
  [257/3,225,53.3].forEach((value,i)=>near(hi[i],value));
  near(lo[1],-19.05);
  near(firstHit([40,100,53.3],[0,0,-1]),50.8);
  for(const sign of [-1,1])near(firstHit([257/6,-12,49],[sign,0,0]),257/6);
  near(firstHit([257/6,-9.525,60],[0,0,-1]),7.7);
  // Radius 4 at the two front corners, rolled nose and lower 45 degree bevel.
  for(const sign of [-1,1])near(firstHit([257/6,-18.25,47.8],[sign,0,0]),257/6-1.6);
  near(firstHit([257/6,-19.04,40],[0,0,1]),7.219);
  assert.ok(firstHit([257/6,-19.04,60],[0,0,-1])>11.6);
 }
 console.log(JSON.stringify({path,watertight:true,components:1,bounds:[lo,hi]}));
 process.exit(0);
}
let rays=0;
function depthAt(u,v,depth) {
 const point=[u,y0+v*c-d[1],z0+v*c-d[2]];
 const hit=firstHit(point,d)-1;
 assert.ok(Math.abs(hit-depth)<0.025,'pocket/face depth '+[u,v,hit,depth]);rays++;
}
// Probe center and inner rim of every opening, then adjacent solid material.
for(let col=0;col<4;col++)for(let row=0;row<5;row++){
 const u=16.175+25.4*col,v=12.7+25.4*row;
 for(const [du,dv] of [[0,0],[6.2,0],[-6.2,0],[0,6.2],[0,-6.2]])depthAt(u+du,v+dv,101.6);
 depthAt(u+6.5,v,0);depthAt(u,v+6.5,0);
}
for(let col=0;col<3;col++)for(let row=0;row<2;row++){
 const u=105.075+57.15*col+25.4,v=9.525+57.15*row+25.4;
 for(const [du,dv] of [[0,0],[25.3,25.3],[-25.3,25.3],[25.3,-25.3],[-25.3,-25.3]])depthAt(u+du,v+dv,101.6);
 depthAt(u+25.5,v,0);depthAt(u,v+25.5,0);
}
for(let k=0;k<3;k++){assert.ok(Math.abs(lo[k]-[0,0,-25][k])<0.01);assert.ok(Math.abs(hi[k]-[280,230,10+31.75+(127+107.95)*c][k])<0.01)}
// Mounting gap is clear, rear wall starts at y=160 and front wall at y=122.
assert.ok(Math.abs(firstHit([75,150,-5],[0,1,0])-10)<0.01);
assert.ok(Math.abs(firstHit([75,150,-5],[0,-1,0])-6)<0.01);
// Five front pockets: square 48.38 mm openings and 20 mm vertical depth.
for(let col=0;col<5;col++) {
 const x=6.35+col*(48.38+6.35)+48.38/2,y=6.35+48.38/2;
 for(const [dx,dy] of [[0,0],[24,24],[-24,24],[24,-24],[-24,-24]]) {
  assert.ok(Math.abs(firstHit([x+dx,y+dy,37.35],[0,0,-1])-21)<0.025,'front pocket depth');rays++;
 }
 assert.ok(Math.abs(firstHit([x+24.3,y,37.35],[0,0,-1])-1)<0.025,'front pocket side wall');
}
// A pen can leave the lowest row along its axis without hitting the front bins.
for(let col=0;col<4;col++) {
 const u=16.175+25.4*col,v=12.7;
 assert.equal(firstHit([u,y0+v*c-c,z0+v*c+c],[0,-c,c]),Infinity,'pen access blocked');
}
console.log(JSON.stringify({pass:true,triangles:n,components:1,watertight:true,bounds:[lo,hi],penHoles:20,squarePockets:6,frontPockets:5,frontPocketDepth:20,pocketDepth:101.6,measurementRays:rays,railGap:16},null,2));

import json,sys,hashlib
from math import gcd
def verify(w):
 n=w['n'];grid={(x,y) for x in range(n) for y in range(n)}
 spokes=[tuple(map(tuple,e)) for e in w['spokes']]; matching=[tuple(map(tuple,e)) for e in w['matching']]
 E=spokes+matching;lights={p for e in E for p in e};assert lights<=grid and len(lights)==w['lamps'] and len(E)==len(lights)
 deg={p:0 for p in lights};dirs=set();covered=set(lights)
 for p,q in E:
  dx,dy=q[0]-p[0],q[1]-p[1];g=gcd(dx,dy);assert g>0
  a,b=dx//g,dy//g
  if a<0 or (a==0 and b<0):a,b=-a,-b
  assert (a,b) not in dirs;dirs.add((a,b));deg[p]+=1;deg[q]+=1
  for j in range(1,g):
   r=(p[0]+j*dx//g,p[1]+j*dy//g);assert r not in lights;covered.add(r)
 assert all(d==2 for d in deg.values()) and covered==grid
 return hashlib.sha256(json.dumps([spokes,matching],separators=(',',':')).encode()).hexdigest()
if __name__=='__main__':
 for line in open(sys.argv[1]):
  w=json.loads(line);print(w['n'],w['lamps'],verify(w),flush=True)

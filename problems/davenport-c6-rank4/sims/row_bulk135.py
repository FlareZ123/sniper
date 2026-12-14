"""Exact bulk-purity profile and two constant-scalar row identities."""
from collections import defaultdict
from pathlib import Path
import json

E=(4,5,6,8)
U=tuple(g for g in range(4,16) if g not in E)
CAP=(2,0,0,2)
def hit(w,g): return (w&g).bit_count()%2
def clean(p): return {e:a for e,a in p.items() if a}
def mul(p,q):
 out=defaultdict(int)
 for e,a in p.items():
  for f,b in q.items():out[tuple(x+y for x,y in zip(e,f))]+=a*b
 return clean(out)
def sub(p,q):
 out=defaultdict(int,p)
 for e,a in q.items():out[e]-=a
 return clean(out)
def add(p,q):return sub(p,{e:-a for e,a in q.items()})
one={(0,0,0):1};x={(1,0,0):1};y={(0,1,0):1};z={(0,0,1):1}
EXPECTED={
 'rc':mul(mul(sub(x,y),sub(z,one)),sub(add(x,y),one)),
 'conic':sub(add(add(mul(x,z),mul(y,z)),z),add(add(add(mul(x,y),x),y),mul(z,z)))
}
def profile(Q,d,cap=CAP):
 assert sum(d)+len(Q)==3
 assert all(-c<=a<=c+1 for a,c in zip(d,cap))
 gaps=[sum(hit(w,g)*(1-2*(g in Q)) for g in U)
       +sum(hit(w,g)*(1-2*a) for g,a in zip(E,d)) for w in range(16)]
 assert min(gaps)==0
 return gaps
def main():
 Q={10,12,13,15};d=(-1,0,1,-1);G=profile(Q,d,(1,0,0,1))
 assert G==[0,2,0,0,2,4,2,2,2,4,2,2,8,2,8,8]
 ties={w:tuple(1-a if hit(w,g) else a for g,a in zip(E,d))
       for w,v in enumerate(G) if v==0}
 assert ties=={0:(-1,0,1,-1),2:(-1,0,0,-1),3:(-1,1,0,-1)}
 assert sum(ties[2])==-2 and all(sum(ties[w])==-1 for w in(0,3))
 assert all(not hit(w,g) for w in(0,3) for g in(4,8))
 data=json.loads(Path(__file__).with_suffix('.json').read_text());seen=set();count=0
 for c in data['certificates']:
  name=c['name'];assert name in EXPECTED and name not in seen;seen.add(name)
  lhs=defaultdict(int);rhs=defaultdict(int)
  for v,d,a,e in c['rows']:
   assert isinstance(a,int) and a and len(e)==3 and all(isinstance(t,int)for t in e)
   cap=(2,0,0,0) if name=='rc' else (0,0,0,2)
   Q=set(c['Q0'])^set(g for g in U if hit(v,g));G=profile(Q,d,cap);rhs[tuple(e)]+=a;count+=1
   for w,gap in enumerate(G):
    if gap:continue
    ds=tuple(1-t if hit(w,g)else t for g,t in zip(E,d));s=sum(ds);assert s<=0
    if s<-1:continue
    exponent=tuple(t+u for t,u in zip(e,ds[1:]));idx=v^w
    if s==-1:lhs[idx,0,exponent]+=a
    else:
     lhs[idx,1,exponent]+=a
     for k in range(3):lhs[idx,2+k,exponent]+=a*ds[k]
  assert not clean(lhs),(name,clean(lhs))
  assert clean(rhs)==EXPECTED[name],(name,clean(rhs))
 assert seen==set(EXPECTED) and count==15
 print('PASS: exact bulk-purity profile; 15 Laurent rows / 240 gaps; R_C at cap2000 and conic at cap0002 checked literally.')
if __name__=='__main__':main()

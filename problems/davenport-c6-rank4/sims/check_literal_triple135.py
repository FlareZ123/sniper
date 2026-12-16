"""Literal three-position identities at caps (2,2,1,0), standard library only.

Variables, in order, are x,z,a,b,c. Only x and z are units. In particular
the checker prohibits negative a,b,c exponents in any multiplier or term.
"""
from collections import defaultdict
from pathlib import Path
import json

E=(4,5,6,8)
U=tuple(g for g in range(4,16) if g not in E)
CAP=(2,2,1,0)
def hit(w,g): return (w&g).bit_count()%2
def clean(p): return {e:a for e,a in p.items() if a}
def target(i,j,side):
 out=defaultdict(int)
 for label,sign in [(i,1),(j,-1)]:
  e=[0]*5;e[2+label]=1
  out[tuple(e)]-=sign
  e[side]+=1;out[tuple(e)]+=sign
 return clean(out)

def check(data):
 assert data['E']==list(E) and data['Q0']==[7] and data['cap']==list(CAP)
 expected={(i,j,s) for i,j in [(0,1),(1,2),(0,2)] for s in (0,1)}
 seen=set();nrows=0
 for cert in data['certificates']:
  i,j=cert['pair'];side=cert['side'];assert (i,j,side) in expected
  assert (i,j,side) not in seen;seen.add((i,j,side))
  left=defaultdict(int);right=defaultdict(int)
  assert len(cert['rows'])==4
  for v,d,B,a,e in cert['rows']:
   assert isinstance(v,int) and 0<=v<16 and len(d)==4 and len(e)==5
   assert all(isinstance(t,int) and -c<=t<=c+1 for t,c in zip(d,CAP))
   assert B==sorted(set(B)) and set(B)<=set(range(3)) and len(B)==1+d[2]
   assert all(isinstance(t,int) for t in e) and min(e[2:])>=0
   assert isinstance(a,int) and a
   Q=set(data['Q0'])^set(g for g in U if hit(v,g))
   assert len(Q)+sum(d)==3
   gaps=[sum(hit(w,g)*(1-2*(g in Q)) for g in U)
         +sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16)]
   assert min(gaps)==0
   right[tuple(e)]+=a;nrows+=1
   for w,G in enumerate(gaps):
    if G: continue
    ds=tuple(1-t if hit(w,g) else t for g,t in zip(E,d))
    s=sum(ds);assert s<=0
    BB=set(range(3))-set(B) if hit(w,6) else set(B)
    assert len(BB)==1+ds[2]
    if s<-1: continue
    scalar=(ds[1],ds[3])+tuple(int(k in BB) for k in range(3))
    exponent=tuple(q+t for q,t in zip(e,scalar))
    assert min(exponent[2:])>=0
    idx=v^w
    if s==-1:
     left[idx,0,exponent]+=a
    else:
     left[idx,1,exponent]+=a
     for col,k in enumerate((0,1,3)): left[idx,2+col,exponent]+=a*ds[k]
     for k in BB:
      derivative=list(exponent);derivative[2+k]-=1
      assert min(derivative[2:])>=0
      left[idx,5+k,tuple(derivative)]+=a
  assert not clean(left),((i,j,side),clean(left))
  assert clean(right)==target(i,j,side),((i,j,side),clean(right))
 assert seen==expected and nrows==24
 print('PASS: six literal triple identities; 24 actual-position rows; '
       '384 exact gaps; every H-coefficient cancels; no a,b,c inverses or factors removed.')
 return nrows

if __name__=='__main__':
 check(json.loads(Path(__file__).with_name('literal_triple135_certificates.json').read_text()))

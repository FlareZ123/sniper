# Exact all finite-place C6-character relations on Q; analytic reduction in companion proof.
from itertools import product
from math import gcd,isqrt
from local_product_barrier103 import mask,pairs,addrel,close,row,mandatory,TARGETS
N=6
def prime_char(p):
 for g in range(1,p):
  D={};x=1
  while x not in D:D[x]=len(D);x=x*g%p
  if len(D)==p-1:
   assert x==1 and 0 not in D
   return D,g
 raise AssertionError('no primitive root')
def group(labels):
 d=gcd(N,*labels)
 return tuple(range(0,N,d))
def tame(p):
 D,g=prime_char(p)
 out={}
 for h in range(N):
  if h*(p-1)%N:continue
  e=h*D[p-1]%N
  R={(h*b%N,h*D[(x+1)%p]%N) for x,b in D.items() if x!=p-1}
  for a in range(N):
   G=group([h,a]);S=close(R|set(pairs(mandatory(G,e))),e)
   out.setdefault((e,S),(p,h,a,g))
 return out
def wild(p,k):
 q=p**k;U=[u for u in range(q) if u%p];out={}
 for vals in product(range(N),repeat=len(U)-1):
  D=dict(zip(U,(0,)+vals))
  if any(D[u*v%q]!=(D[u]+D[v])%N for u,v in product(U,repeat=2)):continue
  e=D[q-1]
  for a in range(N):
   G=group([a,*D.values()]);R=set(pairs(mandatory(G,e)))
   for v in range(1,k):
    for u,b in D.items():R.add(((a*v+b)%N,D[(1+p**v*u)%q]))
   for u,b in D.items():
    y=(1+u)%q
    if not y:continue
    v=0
    while y%p==0:y//=p;v+=1
    for j in range(p**v):R.add((b,(a*v+D[y+j*p**(k-v)])%N))
   S=close(R,e);out.setdefault((e,S),(p,k,a,tuple(D.items())))
 return out
def generic():
 out={}
 for d in [1,2,3,6]:
  J=tuple(range(0,N,N//d))
  for e in J:
   if 2*e%N:continue
   for a in range(N):
    G=group([N//d,a]);S=close(set(product(J,J))|set(pairs(mandatory(G,e))),e)
    out.setdefault((e,S),(d,e,a))
 return out
def add(s,t):return ((s[0]+t[0])%N,addrel(s[1],t[1]))
EXPECTED=[
(0,(127,3,5,9,17,33)),(0,(127,3,21,9,21,33)),
(0,(127,11,53,27,29,37)),(0,(127,27,45,63,27,45)),
(0,(127,63,47,63,59,63)),(0,(127,63,63,63,63,63)),
(3,(5,19,7,127,49,41)),(3,(7,55,53,127,29,59)),
(3,(7,55,55,127,61,59)),(3,(9,3,5,127,17,33)),
(3,(11,39,53,127,29,51)),(3,(15,55,55,127,61,59)),
(3,(19,11,37,127,25,37)),(3,(19,47,53,127,29,55)),
(3,(21,27,5,127,17,45)),(3,(21,63,21,127,21,63)),
(3,(55,27,45,127,27,45)),(3,(55,63,63,127,63,63)),
(3,(63,27,45,127,27,45)),(3,(63,63,61,127,31,63)),
(3,(63,63,63,127,63,63))]
def run():
 sign={(0,1):'trivial real',(3,mask([(0,0),(3,0),(3,3)])):'real sign'}
 D={**sign};D[(0,1)]='trivial'
 B=generic();todo=list(D)
 for s in todo:
  for t,w in B.items():
   z=add(s,t)
   if z not in D:D[z]=(D[s],('generic',w));todo.append(z)
 assert (len(B),len(D))==(10,16)
 print('generic factors',len(B),'with sign closure',len(D),flush=True)
 steps=[('2',wild(2,3)),('3',wild(3,2))]+[(str(p),tame(p)) for p in range(5,441) if all(p%d for d in range(2,isqrt(p)+1))]
 for p,B in steps:
  E=D.copy()
  for s,w in D.items():
   for t,v in B.items():
    z=add(s,t)
    E.setdefault(z,(w,v))
  D=E
  if p in ['2','3','5','7','13','19','31','43','67','127','439']:print('prime',p,'factor states',len(B),'closure states',len(D),flush=True)
 def image(R):return {a for a,b in pairs(R)}
 def canon(e,R):
  R2=mask((-a%6,-b%6) for a,b in pairs(R))
  return min(row(R,e),row(R2,e))
 surj={(e,canon(e,R)) for e,R in D if len(image(R))==N}
 assert (len(D),sum(len(image(R))==N for e,R in D),len(surj))==(35,29,21)
 assert sorted(surj)==EXPECTED
 print('all states',len(D),'surj labeled',sum(len(image(R))==N for e,R in D),'surj iso',len(surj),flush=True)
 for e,r in sorted(surj):
  R=mask((a,b) for a,b in product(range(N),repeat=2) if r[a]>>b&1)
  print(e,r,'witness',D[(e,R)])
 for i,t in enumerate(TARGETS):
  T=mask((a,b) for a,b in product(range(N),repeat=2) if t[a]>>b&1)
  sub=[(e,R) for e,R in D if e==3 and not R&~T]
  assert (3,T) not in D
  assert (len(sub),sum(len(image(R))==N for e,R in sub))==[(6,5),(9,8),(7,5),(4,3),(6,5),(8,6),(11,9)][i]
  print('target',i+1,'Q restrictions',len(sub),'surj',sum(len(image(R))==N for e,R in sub))
  for e,R in sorted(sub):print(' ',row(R,e),D[(e,R)])
 return D,surj
if __name__=='__main__':run()

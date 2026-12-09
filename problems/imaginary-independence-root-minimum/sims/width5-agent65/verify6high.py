#!/usr/bin/env python3
"""Exact order-27 high-core width-six exclusion, using verify6.py's bad-atom theorem."""
import itertools as it,subprocess,tempfile
from pathlib import Path
from verify31 import table,dot,add,mulx
from verify6 import RAYS,support

def mul(a,b):
 c=(0,0,0,0)
 for t in b:c=add(c,tuple(t*x for x in a));a=mulx(a)
 return c

def trees(n):
 # Prufer codes exhaust all labeled trees; n>=2.
 for code in it.product(range(n),repeat=n-2):
  deg=[1]*n
  for v in code:deg[v]+=1
  E=[]
  for v in code:
   u=deg.index(1);E.append((u,v));deg[u]-=1;deg[v]-=1
  E.append(tuple(i for i,d in enumerate(deg) if d==1));yield tuple(E)

def connected(n,E):
 S={0}
 for _ in range(n):
  for a,b in E:
   if a in S or b in S:S.update((a,b))
 return len(S)==n

def types(e):
 for E in trees(e+1):yield e+1,E
 if e==1:yield 1,((0,),);return
 for E in trees(e):
  for i in range(e):yield e,E+((i,),)
  for f in E:yield e,E+(f,)
 if e>=3:
  for E in it.combinations(it.combinations(range(e),2),e):
   if connected(e,E):yield e,E

def poly(v,E):
 z=table(v);out=z[0][v]
 for m in range(1,1<<len(E)):
  U=set();j=m.bit_count()
  for i,e in enumerate(E):
   if m>>i&1:U.update(e)
  assert len(U)>=j
  a=z[min(j,5)][v-len(U)]
  if j==6:a=mulx(a)
  out=add(out,a)
 return out

def lib6():
 L={e:{(v,poly(v,E)) for v,E in types(e)} for e in range(1,7)}
 assert [len(L[e]) for e in range(1,7)]==[2,3,6,12,26,60]
 D={0:{(0,(1,0,0,0))}}
 for e in range(1,7):D[e]={(u+v,mul(P,Q)) for j in range(1,e+1) for u,P in D[e-j] for v,Q in L[j]}
 assert [len(D[e]) for e in range(1,7)]==[2,6,15,41,104,278]
 return D[6]

EXPECTED={17:((77525,0),(527141,0)),18:((95760,0),(658920,0)),19:((117040,0),(813960,0)),20:((141680,0),(994840,0)),21:((170016,0),(1204280,0))}
def main():
 L=lib6();src=Path(__file__).resolve().parent
 with tempfile.TemporaryDirectory() as td:
  exact=Path(td)/'exact';end=Path(td)/'endpoints'
  for name,e in [('exact5.cpp',exact),('endpoints_multi.cpp',end)]:subprocess.run(['g++','-std=c++17','-O3',str(src/name),'-o',str(e)],check=True)
  for r in range(17,22):
   z=table(r);t=tuple(-x for x in z[0][r]);m=21-r
   W=[RAYS[r],tuple(-x for x in RAYS[r])]+list(it.product((-1,0,1),repeat=4));W.remove((0,0,0,0));W=list(dict.fromkeys(W));rows=[]
   T={tuple(-x for x in mul(P,z[0][r-v])) for v,P in L if v<=r};assert len(T)==268
   for w in W:
    B=[0]+[support(exact,r,w,p) for p in range(1,m+1)];C=[0]
    for k in range(1,m+1):C.append(max(C[k-p]+B[p] for p in range(1,k+1)))
    rows.append((*w,dot(w,t)-C[-1]));T={a for a in T if dot(w,a)<=C[-1]}
   assert not T;print('K6',r,'268 targets excluded',flush=True)
   data=str(len(rows))+'\n'+'\n'.join(' '.join(map(str,row)) for row in rows)+'\n'
   for s in (1,2):
    out=subprocess.check_output([str(end),str(r),str(s)],input=data,text=True).splitlines();a,n,b=map(int,out[0].split());assert len(out)==1 and a==b==0 and (n,b)==EXPECTED[r][s-1]
    print('K6-e',r,s,n,'empty',flush=True)
 # At r=6 every high-score K6 has six disjoint singleton missing sets,
 # hence clique polynomial (1+2x)^6 for the core plus that atom.
 P=(1,0,0,0)
 for _ in range(6):P=add(P,tuple(2*x for x in mulx(P)))
 v=add(P,tuple(-x for x in table(6)[0][6]));assert v==(-36,-180,-126,-418)
 # v[0] < 0 and verify6 gives positive threshold 219/60; no high atom.
 print('PASS: order-27 width-six cores 6 and 17–21 closed')
if __name__=='__main__':main()

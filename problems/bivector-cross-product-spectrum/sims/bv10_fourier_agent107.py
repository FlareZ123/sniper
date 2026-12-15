from itertools import combinations, product
from functools import reduce
from math import gcd
import bv10_full_agent107 as C

# Integer cyclotomic coefficients a+b*w, w^2=-1-w.
Z=(0,0); I=(1,0); W=(0,1); W2=(-1,-1)
WPOW=[I,W,W2]
def ca(x,y):return(x[0]+y[0],x[1]+y[1])
def cm(x,y):
 a,b=x;c,d=y
 return (a*c-b*d,a*d+b*c-b*d)
def cs(c,x):return(c*x[0],c*x[1])
def add(p,q,c=1):
 p=p.copy()
 for t,v in q.items():
  p[t]=ca(p.get(t,Z),cs(c,v))
  if p[t]==Z:del p[t]
 return p
def mul(p,q):
 r={}
 for i,a in p.items():
  for j,b in q.items():
   t=tuple(x+y for x,y in zip(i,j));r[t]=ca(r.get(t,Z),cm(a,b))
 return {t:v for t,v in r.items() if v!=Z}
def scale(p,c):return {t:cm(v,c) for t,v in p.items() if cm(v,c)!=Z}
def norm(r):
 if not r:return r
 terms=[(t,c) for p in r.values() for t,c in p.items()]
 g=reduce(gcd,(abs(a) for t,c in terms for a in c))
 sh=tuple(min(t[i] for t,c in terms) for i in range(4))
 return {k:{tuple(a-b for a,b in zip(t,sh)):(c[0]//g,c[1]//g) for t,c in p.items()} for k,p in r.items()}
def trans(x,t):return ((x//3+t//3)%3)*3+(x%3+t%3)%3
def orbit_map(cols,chi):
 out={};reps=[]
 for q in sorted(cols):
  if q in out:continue
  reps.append(q)
  for t in range(9):
   order=[trans(x,t) for x in q];key=tuple(sorted(order));assert key not in out and key in cols
   out[key]=(q,cs(C.sgn(order),WPOW[(chi[0]*(t//3)+chi[1]*(t%3))%3]))
 return out,reps

def row_at(beta,om,i,j,k,cols):
 r=C.radd(C.D(beta,i,j,k,cols),C.D(beta,j,i,k,cols))
 out={}
 for q,p in r.items():
  rep,c=om[q];out[rep]=add(out.get(rep,{}),{t:cs(a,c) for t,a in p.items()})
 return {q:p for q,p in out.items() if p}

def elim(rows):
 rows=[(idx,norm(r)) for idx,r in rows if r];piv=[]
 while True:
  opts=[(len(r),sum(len(p) for p in r.values()),i,k) for i,(idx,r) in enumerate(rows) for k,p in r.items() if len(p)==1]
  if not opts:break
  _,_,i,k=min(opts,key=lambda x:(x[0],x[1],tuple(-v for v in x[3]),x[2]))
  idx,r0=rows.pop(i);p=r0[k];piv.append((idx,k,r0));new=[]
  for idx,r in rows:
   if k not in r:new.append((idx,r));continue
   c=r[k];s={}
   for q in set(r)|set(r0):
    z=add(mul(p,r.get(q,{})),mul(c,r0.get(q,{})),-1)
    if z:s[q]=z
   if s:new.append((idx,norm(s)))
  rows=new
 return piv,rows

def run(n,s,chi):
 b=C.make_beta(n,s);cols=set(C.Q)
 if n==2:cols={q for q in C.Q if all(0<len(set(q)&set(l))<3 for ls in C.L[:2] for l in ls)}
 om,reps=orbit_map(cols,chi)
 rows=[((j,k),row_at(b,om,0,j,k,cols)) for j in range(9) for k in range(9)]
 p,rs=elim(rows);free=sorted(set(reps)-{q for _,q,_ in p});print('n,sg,chi',n,s,chi,'dim',len(reps),'rank',len(p),'resid',len(rs),'free',free)
 if n==3 and rs:
  for q in free:
   rr=[r[q] for i,r in rs if set(r)=={q}]; print('  ',q,'singletons',rr[:5])
 return p,rs,reps

if __name__=='__main__':
 modes=[(0,0),(0,1),(1,0),(1,1),(1,2)]
 expected={4:[13,14,14,14,14],3:[12,13,14,13,14],2:[4,5,5,5,5]}
 for n,s in [(4,0),(3,0),(2,1),(2,-1)]:
  for chi,rank in zip(modes,expected[n]):
   p,rs,reps=run(n,s,chi)
   assert len(p)==rank and len(reps)==(5 if n==2 else 14)
   if n==3 and chi in [(0,0),(1,1),(0,1)]:
    col=(0,1,3,5) if chi==(0,1) else (0,1,3,4)
    poly={(0,2,0,0):(-1,-1),(0,0,2,0):(1,0)} if chi==(0,1) else {(0,2,0,0):(1,0),(0,0,2,0):(-1,0)}
    assert any(set(row)=={col} and (row[col]==poly or row[col]==scale(poly,(-1,0))) for _,row in rs)
 print('PASS Fourier ranks and specialized residuals')

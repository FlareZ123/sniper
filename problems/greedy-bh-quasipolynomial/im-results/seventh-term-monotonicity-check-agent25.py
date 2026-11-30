"""Exact finite counterexample to monotonicity of the seventh positive greedy B_h term."""
from pathlib import Path
from runpy import run_path
import time
C=run_path(str(Path(__file__).with_name('sixth-term-certificate-agent25.py')))
globals().update({k:C[k] for k in ('Z','plus','scale','const','le','lt','eq','n','a','b','c','d','disj','lit','Checker','run','stats','smt','norm')})
affine=C['affine']
def weights6(h):
 c=[(5,8,7,6),(5,7,7,9),(4,10,6,4),(7,5,9,3),(6,6,8,8),(6,6,8,6)][h%6]
 g5=(2*h**4+c[0]*h**3+c[1]*h**2+c[2]*h+c[3])//6
 w=[1,h+1,h*h+h+1,((h+3)//2)*h*h+(3*h+2)//2,g5]
 nn,r=divmod(h,30);_,_,dd=affine(r)
 return w+[sum((a*nn+b)*v for (a,b),v in zip(dd,w[::-1]))]
def digits(x,w):
 d=[]
 for a in w[::-1]:q,x=divmod(x,a);d.append(q)
 assert x==0
 return d[::-1]
def kernel(w):
 return [([0]*len(w)) if j==0 else [-x for x in digits(w[j],w[:j])]+[1]+[0]*(len(w)-j-1) for j in range(len(w))]
def ceildiv(a,b):return -((-a)//b)
def witnesses(x,w,h):
 def rec(z,i,P,N):
  if i==0:
   if -N<=z<=P:yield (z,)
   return
  a,b=w[i],w[i-1]
  lo=max(-N,ceildiv(z-P*b,a));hi=min(P,(z+N*b)//a)
  for e in range(lo,hi+1):
   p=P-max(0,e);n=N-max(0,-e);zz=z-e*a
   if -n*b<=zz<=p*b:
    for t in rec(zz,i-1,p,n):yield (*t,e)
 for r in range(1,min(h,h*w[-1]//x)+1):
  for e in rec(r*x,len(w)-1,h,h-r):yield r,e
W=[(1, (-2, -1, 0, 0, 2)), (1, (-2, -1, 0, 1, 1)), (1, (-2, -1, 1, 0, 2)), (1, (-2, -1, 1, 1, 1)), (1, (-2, -1, 2, 1, 0)), (1, (-2, 0, 0, 1, 1)), (1, (-2, 0, 0, 2, 0)), (1, (-2, 0, 1, 0, 2)), (1, (-1, -2, 1, 0, 2)), (1, (-1, -1, -1, 0, 2)), (1, (-1, -1, 0, 0, 2)), (1, (-1, -1, 0, 1, 1)), (1, (-1, -1, 1, 0, 1)), (1, (-1, -1, 1, 1, 0)), (1, (-1, -1, 1, 1, 1)), (1, (-1, -1, 2, 0, 0)), (1, (-1, -1, 2, 0, 1)), (1, (-1, -1, 2, 1, 0)), (1, (-1, 0, -1, 0, 2)), (1, (-1, 0, -1, 1, 1)), (1, (-1, 0, 0, 0, 1)), (1, (-1, 0, 0, 0, 2)), (1, (-1, 0, 0, 1, 0)), (1, (-1, 0, 0, 1, 1)), (1, (-1, 0, 0, 2, 0)), (1, (-1, 0, 1, 0, 1)), (1, (-1, 0, 1, 0, 2)), (1, (-1, 0, 1, 1, 0)), (1, (-1, 0, 1, 1, 1)), (1, (-1, 0, 2, 0, 0)), (1, (-1, 1, -1, 1, 1)), (1, (-1, 1, 0, 0, 1)), (1, (-1, 1, 0, 1, 0)), (1, (-1, 1, 0, 1, 1)), (1, (-1, 1, 1, 0, 1)), (1, (0, -2, 0, 0, 2)), (1, (0, -2, 1, 0, 2)), (1, (0, -2, 2, 0, 1)), (1, (0, -1, -1, 0, 2)), (1, (0, -1, 0, 0, 1)), (1, (0, -1, 0, 0, 2)), (1, (0, -1, 0, 1, 1)), (1, (0, -1, 1, 0, 1)), (1, (0, -1, 1, 1, 0)), (1, (0, -1, 1, 1, 1)), (1, (0, -1, 2, 0, 0)), (1, (0, -1, 2, 0, 1)), (1, (0, 0, -1, 0, 1)), (1, (0, 0, -1, 1, 1)), (1, (0, 0, 0, -1, 2)), (1, (0, 0, 0, 0, 0)), (1, (0, 0, 0, 0, 1)), (1, (0, 0, 0, 1, 0)), (1, (0, 0, 0, 1, 1)), (1, (0, 0, 1, 0, 0)), (1, (0, 0, 1, 0, 1)), (1, (0, 0, 1, 1, 0)), (1, (0, 0, 2, 0, 0)), (1, (0, 0, 2, 1, -1)), (1, (0, 1, -1, 0, 1)), (1, (0, 1, -1, 1, 0)), (1, (0, 1, 0, 0, 0)), (1, (0, 1, 0, 0, 1)), (1, (0, 1, 0, 1, 0)), (1, (0, 1, 0, 1, 1)), (1, (0, 1, 1, 0, 0)), (1, (0, 1, 1, 1, -1)), (1, (0, 1, 1, 1, 0)), (1, (1, -2, 0, 0, 2)), (1, (1, -1, -1, 0, 2)), (1, (1, -1, 0, 0, 1)), (1, (1, -1, 0, 0, 2)), (1, (1, -1, 0, 1, 1)), (1, (1, 0, -1, 0, 1)), (1, (1, 0, -1, 1, 1)), (1, (1, 0, 0, -1, 1)), (1, (1, 0, 0, 0, 0)), (1, (1, 0, 0, 0, 1)), (1, (1, 0, 0, 1, 0)), (1, (1, 0, 0, 1, 1)), (1, (1, 0, 1, -1, 1)), (1, (1, 0, 1, 0, 0)), (1, (1, 1, -1, 0, 1)), (1, (1, 1, -1, 1, 0)), (1, (1, 1, -1, 2, 0)), (1, (1, 1, 0, 0, 0)), (1, (1, 1, 0, 1, 0)), (1, (2, 1, -2, 1, 1)), (2, (-3, -2, 1, 1, 2)), (2, (-3, -1, 1, 2, 1)), (2, (-3, 0, 1, 1, 2)), (2, (-2, -1, 1, 1, 1)), (2, (-2, -1, 1, 2, 1)), (2, (-2, -1, 2, 1, 1)), (2, (-2, 0, 0, 2, 1)), (2, (-2, 0, 1, 0, 2)), (2, (-2, 0, 1, 1, 1)), (2, (-2, 1, 0, 2, 1)), (2, (-1, -2, 1, 1, 2)), (2, (-1, -1, 0, 1, 1)), (2, (-1, -1, 1, 2, 1)), (2, (-1, -1, 2, 1, 0)), (2, (-1, -1, 2, 1, 1)), (2, (-1, 0, -1, 2, 1)), (2, (-1, 0, 0, 1, 1)), (2, (-1, 0, 2, 1, 1)), (2, (-1, 1, 0, 1, 1)), (2, (-1, 1, 1, 1, 2)), (2, (-1, 1, 1, 2, 1)), (2, (-1, 1, 2, 1, 0)), (2, (-1, 1, 2, 1, 1)), (2, (0, -1, 0, 1, 1)), (2, (0, -1, 1, 1, 1)), (2, (0, -1, 1, 1, 2)), (2, (0, -1, 1, 2, 1)), (2, (0, -1, 2, 1, 1)), (2, (0, 0, -1, 1, 1)), (2, (0, 0, 0, 0, 0)), (2, (0, 0, 1, 0, 2)), (2, (0, 0, 1, 1, 1)), (2, (0, 0, 2, -1, 2)), (2, (0, 2, 0, 0, 0)), (2, (1, -2, 1, 1, 2)), (2, (1, -2, 2, 1, 1)), (2, (1, -1, 2, 1, 0)), (2, (1, 0, -1, 2, 1)), (2, (1, 0, 0, 1, 1)), (2, (1, 0, 1, 1, 2)), (2, (1, 0, 1, 2, 1)), (2, (1, 0, 2, 1, 0)), (2, (1, 0, 2, 1, 1)), (2, (1, 1, 1, 0, 0)), (2, (1, 1, 1, 0, 1)), (2, (1, 1, 1, 1, 1)), (2, (2, 0, 0, 0, 0)), (2, (2, 1, -1, 1, 1)), (2, (2, 2, -1, 3, 0)), (3, (-1, 1, 2, 1, 1)), (3, (0, 0, 0, 0, 0)), (3, (0, 3, 0, 0, 0)), (3, (2, 2, 0, 1, 0)), (3, (3, 0, 0, 0, 0))]
def clean(cs):
 out=[]
 for clause in cs:
  cc=[];sat=False
  for q in clause:
   q=norm(q)
   if not any(q[:-1]):
    if q[-1]<=0:sat=True;break
   else:cc.append(q)
  if not sat:out.append(tuple(dict.fromkeys(cc)))
 return list(dict.fromkeys(out))
def lex_cnf(xs,ys):
 return [tuple(lt(xs[j],ys[j]) for j in range(i))+(le(xs[i],ys[i]) if i+1<len(xs) else lt(xs[i],ys[i]),) for i in range(len(xs))]
def fixed_cnf(h,top,ws,threshold=None):
 w=weights6(h);ker=kernel(w);vs=[d,c,b,a,n,const(top)]
 cs=[(le(Z,v),) for v in vs[:-1]]
 for j in range(1,len(w)):
  cs.extend(lex_cnf(vs[:j][::-1],list(map(const,digits(w[j],w[:j])[::-1]))))
 if threshold is not None:
  cs.extend(lex_cnf(vs[:-1][::-1],list(map(const,threshold))))
 for q,s in ws:
  if s[-1]<-q:continue
  e=[plus(scale(q,v),const(sum(s[j-1]*ker[j][i] for j in range(1,len(vs))))) for i,v in enumerate(vs)]
  p=plus(const(h),scale(-1,e[-1]));m=const(h-q)
  good=[le(Z,e[-1]),le(e[-1],const(h))]
  for mask in range(1,32):
   x=plus(*(v for i,v in enumerate(e[:-1]) if mask>>i&1));good.extend([le(x,p),le(scale(-1,x),m)])
  cs.append(tuple(plus(scale(-1,g),const(1)) for g in good))
 return clean(cs)
def make(cs,timeout=60000):
 q=['(set-option :produce-proofs true)',f'(set-option :timeout {timeout})','(set-logic QF_LRA)']+['(declare-const '+v+' Real)' for v in 'nabcd']
 for cl in cs:
  cc=[smt(a) for a in cl];q.append('(assert '+(cc[0] if len(cc)==1 else '(or '+' '.join(cc)+')')+')')
 q+=['(check-sat)','(get-proof)'];return '\n'.join(q)

if __name__=='__main__':
 h,top=311,118
 assert all(q>=1 and q<=h and s[-1]>=-q for q,s in W)
 cs=fixed_cnf(h,top,W)
 t=time.time();s=run(make(cs));assert s.startswith('unsat');assert Checker([disj(*(lit(q) for q in cl)) for cl in cs]).check(s)
 L=(top+1)*weights6(h)[-1]
 U=61641902683550
 assert U>weights6(h+1)[-1] and not list(witnesses(U,weights6(h+1),h+1))
 assert L==61971415645895 and L>U
 print('PASS',L,U,dict(stats),time.time()-t)

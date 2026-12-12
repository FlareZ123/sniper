#!/usr/bin/env python3
from fiverow37 import *
from boxfive37 import boxes,intervals
from math import factorial,prod

def quotient(a,j):
 L=a[j];p=sum(a);d=p-L;n=p+5
 ans=[0]*(d+5)
 for c in C:
    g=intervals(c);m=1;D=1;xs=[]
    for l,r in g:
        u=sum(a[l:r]);k=r-l
        if l<=j<r:
            assert u>=L
            m=prod(range(u+k+1,n+1));xs.extend(range(L+1,u+1))
        else:
            D*=factorial(u+k);xs.extend(range(1,u+1))
    assert m%D==0;m//=D
    x=polynomial(xs);y=scalar(a,c)
    for i,b in enumerate(x):
        for h,z in enumerate(y):ans[i+h]+=m*b*z
 return ans

def nearpatterns(K=5,p0=128):
 for b in boxes(K,p0):
    if sum(not f for u,f in b)!=1 or sum(u for u,f in b if f)>5:continue
    j=next(i for i,(u,f) in enumerate(b) if not f);a=tuple(0 if i==j else u for i,(u,f) in enumerate(b));yield j,a

def newton(a,j,p0):
 d=sum(a);k=d+4;L0=p0-d
 vals=[]
 for i in range(k+1):
    v=list(a);v[j]=L0+i;vals.append(quotient(v,j))
 out=[]
 while vals:
    out.append(vals[0]);vals=[[y-x for x,y in zip(b,c)] for b,c in zip(vals,vals[1:])]
 return out

def try_cert(f,p):
 if not any(f):return True,0
 for A in [p, *range(2,min(p,100))]:
    c=carry(f,A)
    if c is not None:return True,A
 g=f.copy();ss=[]
 for s in range(p+1):
    while len(g)>1 and sum(c*(-s)**i for i,c in enumerate(g))==0:
        g=div1(g,s);ss.append(s)
 for A in [p,*range(2,min(p,100))]:
    c=carry(g,A)
    if c is not None:
        cert={tuple(sorted(w+tuple(ss))):m for w,m in c.items()}
        assert expand(cert,len(f)-1,p)==f
        return True,A
 return False,None
if __name__=='__main__':
 import time
 cc=Counter();bad=[];t0=time.monotonic()
 for j,a in nearpatterns():
    for s,f in enumerate(newton(a,j,128)):
        ok,A=try_cert(f,128);cc['pass' if ok else 'fail']+=1
        if not ok:bad.append((j,a,s,f))
 print(cc,'bad patterns',len(set((j,a) for j,a,s,f in bad)),'elapsed',time.monotonic()-t0)
 print('examples',bad[:10])
 assert not bad

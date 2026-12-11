from formula import *
import random

def facts(n,g):
    if len(g)==1:
        return [(n//g[0],)] if n>=0 and n%g[0]==0 else []
    out=[]
    for i in range(n//g[-1]+1):
        out.extend(z+(i,) for z in facts(n-i*g[-1],g[:-1]))
    return out

def direct(n,g):
    F=facts(n,g)
    if not F:return None
    if len(F)==1:return 0
    M=[10**9]*len(F);M[0]=0;done=[False]*len(F);res=0
    for _ in F:
        i=min((i for i in range(len(F)) if not done[i]),key=M.__getitem__)
        done[i]=True;res=max(res,M[i]);z=F[i];l=sum(z)
        for j,w in enumerate(F):
            if not done[j]:
                d=max(l,sum(w))-sum(min(x,y) for x,y in zip(z,w))
                M[j]=min(M[j],d)
    return res

if __name__=='__main__':
    count=0
    for a in range(2,8):
     for k in range(1,a):
      for h in range(1,4):
       for d in range(1,4):
        if gcd(a,d)>1:continue
        g=[a]+[h*a+j*d for j in range(1,k+1)]
        for q in range(12):
         for r in range(a):
            n=q*a+r*d
            x=direct(n,g);y=cat_formula(a,h,d,k,q,r)
            assert x==y,(a,h,d,k,q,r,n,x,y)
            count+=1
    print('full fibers',count,flush=True)
    rng=random.Random(68054)
    count=0
    for _ in range(2000):
        a=rng.randrange(3,14);k=rng.randrange(1,min(6,a));h=rng.randrange(1,8);d=rng.randrange(1,8)
        if gcd(a,d)>1:continue
        q=rng.randrange(1,21);r=rng.randrange(a);n=q*a+r*d;g=[a]+[h*a+j*d for j in range(1,k+1)]
        x=direct(n,g);y=cat_formula(a,h,d,k,q,r)
        assert x==y,(a,h,d,k,q,r,n,x,y)
        count+=1
    print('random full fibers',count,flush=True)

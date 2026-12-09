#!/usr/bin/env python3
"""Agent42 exact diagnostic: direct signed product, canonical pivot rank and shear."""
from itertools import combinations
from random import Random

def diagnostic():
    rng=Random(4204067)
    count=[0,0,0,0]
    for p in (2,3,5,7):
      for n in range(2,7):
       N=1<<n
       words=[s for k in range(n) for s in combinations(range(1,n),k)]
       def C(j,u):
        out=[0]*N
        for k in range(N):
         if k>>j&1:out[k^(1<<j)]=(-1)**((k&((1<<j)-1)).bit_count())*u[k]%p
        return out
       def co(z,u):
        out=[0]*N
        for j,c in enumerate(z):
         if c:out=[(x+c*y)%p for x,y in zip(out,C(j,u))]
        return out
       def basis(k):return [int(i==k) for i in range(N)]
       def vc(j):return [int(i==j) for i in range(n)]
       def lin(*args):return [sum(c*v[i] for c,v in args)%p for i in range(len(args[0][1]))]
       def shear(u,t):
        out=u.copy()
        for k in range(1,N,2):
         for j in range(1,n):
          if not (k>>j&1):
           a=k^1
           out[a|(1<<j)]=(out[a|(1<<j)]+u[k]*t[j]*(-1)**((a&((1<<j)-1)).bit_count()))%p
        return out
       for s in (1,-1):
        for trial in range(5):
         h=[0,0]+[rng.randrange(p) for _ in range(N-2)]
         g=C(0,h);k=lin((1,h),(-1,g));ell=[C(j,h)[0] for j in range(n)];mu=[C(j,h)[1] for j in range(n)]
         al=lin((1,ell),(1,mu));be=lin((1,ell),(2,mu))
         a=(lin((1,h),(1,basis(0))),vc(0))
         def J(z):return lin((s,co(z,k)),(-s*sum(x*y for x,y in zip(al,z)),g))
         def pr(a,b):
          u,z=a;w,t=b
          return lin((1,co(t,u)),(s,co(z,w))),lin((w[0],z),(s*u[0],t))
         def E(y):
          for _ in range(p):y=pr(a,pr(a,y))
          return y
         def Q(y):
          u,z=y;w,t=E(y)
          return lin((1,u),(-1,w)),lin((1,z),(-1,t))
         def D(j,y):
          P=a if j==0 else (J(vc(j)),vc(j))
          u,z=Q(pr(P,y));return lin((s,u)),lin((s,z))
         def d(j,u):return D(j,(u,lin((-s*(u[0]+u[1]),vc(0)))))[0]
         def form(word,u):
          for j in reversed(word):u=d(j,u)
          return u[1]
         masks=[1+sum(1<<j for j in w) for w in words]
         for w in words:
          for k0,ws in zip(masks,words):
           if len(ws)>=len(w):
            expect=basis(k0)
            for j in reversed(w):expect=C(j,expect)
            assert form(w,basis(k0))==expect[1],(n,p,s,w,ws)
            count[0]+=1
         for i in range(1,n):
          u=[rng.randrange(p) for _ in range(N)]
          z=vc(i);z[0]=(s*(u[0]+u[1])-be[i])%p
          b=Q((u,vc(i)))[0]
          assert E((u,vc(i)))==(J(z),z)
          assert z[0]==s*(b[0]+b[1])%p
          assert b[1]==(u[1]-s*mu[i])%p
          count[1]+=3
         us=[[rng.randrange(p) for _ in range(N)] for i in range(1,n)]
         t=[0]+[(s*(u[0]+u[1])-be[i])%p for i,u in enumerate(us,1)]
         hp=shear(h,t);gp=C(0,hp);kp=lin((1,hp),(-1,gp))
         alp=lin((1,[C(j,hp)[0] for j in range(n)]),(1,[C(j,hp)[1] for j in range(n)]))
         for i,u in enumerate(us,1):
          zi=vc(i);zi[0]=t[i]
          assert shear(J(zi),t)==lin((s,C(i,kp)),(-s*alp[i],gp))
          bp=shear(Q((u,vc(i)))[0],t)
          assert (bp[0]+bp[1])*s%p==t[i]
          assert shear(shear(u,t),[-x for x in t])==u
          count[2]+=3
         if (1+s)%p:
          ea=E(a);assert ea[1]==lin((1+s,vc(0)))
          for i in range(4):
           u=[rng.randrange(p) for _ in range(N)]
           y=u,lin((-s*(u[0]+u[1]),vc(0)))
           w,z=E(pr(y,ea))
           assert (lin((s,w)),lin((s,z)))==(lin((u[0]+u[1],ea[0])),lin((u[0]+u[1],ea[1])))
           count[3]+=1
    return count

if __name__=="__main__":
    counts=diagnostic()
    print("PASS",counts,"total",sum(counts))

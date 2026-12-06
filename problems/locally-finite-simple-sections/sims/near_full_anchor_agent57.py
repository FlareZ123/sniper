#!/usr/bin/env python3
"""Literal signed product, arbitrary low anchor coefficients; exact prime-field diagnostic."""
from itertools import combinations
from random import Random

def run(n,p,sig,trials,rng):
    m=1<<n; Z=[0]*n
    S=[s for k in range(n+1) for s in combinations(range(n),k)]
    def add(a,b):return ([(x+y)%p for x,y in zip(a[0],b[0])],[(x+y)%p for x,y in zip(a[1],b[1])])
    def mul(c,a):return ([(c*x)%p for x in a[0]],[(c*x)%p for x in a[1]])
    def sub(a,b):return add(a,mul(-1,b))
    def C(j,u):
        bit=1<<j;out=[0]*m
        for k in range(m):
            if k&bit:out[k^bit]=(-1 if (k&(bit-1)).bit_count()%2 else 1)*u[k]%p
        return out
    def contr(z,u):
        out=[0]*m
        for j,c in enumerate(z):
            if c:
                for i,x in enumerate(C(j,u)):out[i]=(out[i]+c*x)%p
        return out
    def product(a,b):
        u,z=a;w,t=b
        return ([(x+sig*y)%p for x,y in zip(contr(t,u),contr(z,w))],[(w[0]*x+sig*u[0]*y)%p for x,y in zip(z,t)])
    def coord(j):return [int(i==j) for i in range(n)]
    def wordC(s,u):
        for j in reversed(s):u=C(j,u)
        return u[0]
    checks=0
    for trial in range(trials):
        h=[rng.randrange(p) if k not in (0,1) else 0 for k in range(m)]
        bs=[[rng.randrange(p) for k in range(m)] for _ in range(1,n)]
        if trial%4==0:
            h=[0]*m
            for b in bs:b[1]=0
        else:bs[rng.randrange(n-1)][1]=rng.randrange(1,p)
        g=C(0,h);k=[(x-y)%p for x,y in zip(h,g)]
        ell=[C(j,h)[0] for j in range(n)];mu=[C(j,h)[1] for j in range(n)]
        aa=[(x+y)%p for x,y in zip(ell,mu)];bb=[(x+2*y)%p for x,y in zip(ell,mu)]
        a=(h.copy(),coord(0));a[0][0]=1
        def T(y):return product(a,product(a,y))
        def E(y):
            for _ in range(p):y=T(y)
            return y
        def Q(y):return sub(y,E(y))
        def J(z):
            c=sum(x*y for x,y in zip(aa,z))%p
            return [sig*(x-c*y)%p for x,y in zip(contr(z,k),g)]
        xs=[a]
        for j,b in enumerate(bs,1):
            u=[(x+y)%p for x,y in zip(b,J(coord(j)))];z=coord(j);z[0]=(-sig*(b[0]+b[1]))%p
            xs.append((u,z))
        P=[a]+[E(x) for x in xs[1:]]
        for j in range(1,n):
            assert P[j]==(J(coord(j)),coord(j));assert Q(xs[j])[0]==bs[j-1]
        def D(j,y):return mul(sig,Q(product(P[j],y)))
        cache={}
        def wd(s,y):
            key=(s,tuple(y[0]),tuple(y[1]))
            if key not in cache:cache[key]=D(s[0],wd(s[1:],y)) if s else y
            return cache[key]
        def ed(s,y):return wd(s,y)[0][0]
        def ld(s,y):
            u=wd(s,y)[0];return (u[0]+u[1])%p
        def K(T,pv):return mul(sig,E(product(T,pv)))
        for y in [Q(x) for x in xs]:
            assert E(y)==([0]*m,Z)
            for j in range(n):
                u=y[0];cj=C(j,u);ck=C(j,k);cg=C(j,g);e=u[0];l=(u[0]+u[1])%p
                coef=(-(cj[0]+cj[1])+(aa[j]+bb[j])*e+sig*bb[j]*l)%p
                expect=[(x-e*z+sig*l*t+coef*v)%p for x,z,t,v in zip(cj,ck,cg,g)]
                assert D(j,y)[0]==expect,(n,p,sig,j,h,u,D(j,y)[0],expect);checks+=1
        for j in range(1,n):
            pv=P[1];expect=1
            for t in range(n):
                Tj=D(t,Q(xs[j]));pv=K(Tj,pv);expect=expect*Tj[0][0]%p
                assert E(pv)==pv and pv[1][1]==expect
            checks+=n
        piv=next((i for i in range(1,n) if bs[i-1][1]),None)
        if piv is not None:
            y=Q(xs[piv]);c=y[0][1];inv=pow(c,-1,p)
            G=mul(-inv,D(0,D(0,y)));assert G[0]==g
            ks={0:G};e2=[0]*n;m2=[0]*n
            for j in range(1,n):
                Gj=D(j,G);m2[j]=-Gj[0][0]%p;raw=add(D(j,D(0,y)),D(0,D(j,y)))
                e2[j]=(-inv*raw[0][0]-sig*m2[j])%p
                assert (e2[j],m2[j])==(ell[j],mu[j]),(n,p,sig,j,e2,m2,ell,mu)
                r=D(j,y)[0][0];Cjg=sub(Gj,mul(m2[j],G))
                ks[j]=add(sub(mul(sig-1,Cjg),mul(inv,raw)),mul(-r*inv+(2+sig)*e2[j]+2*(1+sig)*m2[j],G))
                assert ks[j][0]==C(j,k),(n,p,sig,j,ks[j][0],C(j,k));checks+=2
        else:
            G=mul(0,Q(xs[1]));ks={j:G for j in range(n)};e2=m2=[0]*n
        ac=[(x+y)%p for x,y in zip(e2,m2)]
        kc={():0,**{(j,):ac[j] for j in range(n)}};gc={():0,**{(j,):-m2[j]%p for j in range(n)}}
        def rec(s,y,topzero=False):
            end=len(s) if topzero else len(s)+1
            return (ed(s,y)+sum(kc[s[:t]]*ed(s[t:],y)-sig*gc[s[:t]]*ld(s[t:],y) for t in range(1,end))+sum(gc[s[:t-1]]*(ld(s[t-1:],y)-ac[s[t-1]]*(ed(s[t:],y)+sig*ld(s[t:],y))) for t in range(1,len(s)+1)))%p
        for s in S:
            if len(s)<2:continue
            kc[s]=rec(s[:-1],ks[s[-1]]);gc[s]=rec(s,G,topzero=True)
            assert kc[s]==wordC(s,k) and gc[s]==wordC(s,g),(n,p,sig,s,kc[s],gc[s],wordC(s,k),wordC(s,g));checks+=2
        for j,b in enumerate(bs,1):
            for s in S:
                assert rec(s,Q(xs[j]))==wordC(s,b);checks+=1
    return checks

if __name__=='__main__':
    rng=Random(57063);checks=tuples=0
    for p in (2,3,5,7):
        for n,t in ((2,20),(3,20),(4,10),(5,5),(6,2)):
            for sig in (1,-1):checks+=run(n,p,sig,t,rng);tuples+=t
    print(f'PASS {tuples} tuples, {checks} exact projection/gate/recovery checks')

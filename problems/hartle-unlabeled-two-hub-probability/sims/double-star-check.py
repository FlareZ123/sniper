"""Exact checks against genuine unrooted automorphism-orbit attachment."""
from fractions import Fraction as F
from math import comb

def rooted(g,v,p=-1):
    return '('+''.join(sorted(rooted(g,w,v) for w in g[v] if w!=p))+')'

def key(g):
    return min(rooted(g,v) for v in range(len(g)))

def extend(g,v):
    h=[list(x) for x in g]; h[v].append(len(g));h.append([v]);return h

def rise(x,n):
    r=F(1)
    for i in range(n):r*=x+i
    return r

def star(a,N):
    return rise(a+1,N-3)/rise(2*a+1,N-3)

def ordered(a,m,n):
    q=F(0)
    for r in range(1,m+1):
        entry=star(a,r+2)*a/(r+2*a)
        t=m+n-r-1
        q+=entry*comb(t,n-1)*rise(r+a,m-r)*rise(a+1,n-1)/rise(r+1+4*a,t)
    return q

def unordered(a,m,n):
    return ordered(a,m,n)+(ordered(a,n,m) if m!=n else 0)

def exact_one(m,n):
    S=m+n
    return (40*m+F(20*m*(m-1),n+1)+F(4*m*(m-1)*(m-2),(n+1)*(n+2)))/F(S*(S+1)*(S+2)*(S+3))

def run(a,Nmax=12):
    g=[[1,2],[0],[0]]; states={key(g):(g,F(1))}; checks=0
    for N in range(3,Nmax+1):
        for g,p in states.values():
            hs=[len(v)-1 for v in g if len(v)>1]
            if len(hs)==1:
                assert p==star(a,N);checks+=1
            elif len(hs)==2:
                m,n=hs
                assert p==unordered(a,m,n),(a,N,m,n,p,unordered(a,m,n));checks+=1
        assert sum(p for g,p in states.values())==1
        if N==Nmax:break
        nxt={}
        for g,p in states.values():
            orbits={}
            for i in range(N):orbits.setdefault(rooted(g,i),i)
            den=sum(F(len(g[i])-1)+a for i in orbits.values())
            for i in orbits.values():
                h=extend(g,i);k=key(h);pp=p*(len(g[i])-1+a)/den
                if k in nxt:nxt[k]=(nxt[k][0],nxt[k][1]+pp)
                else:nxt[k]=(h,pp)
        states=nxt
    print('a=',a,'trees at n=',Nmax,len(states),'star/double checks=',checks,flush=True)
    return checks

if __name__=='__main__':
    total=sum(run(a) for a in map(F,['1/2','1','3/2','2']))
    for m in range(1,21):
        for n in range(1,21):assert ordered(F(1),m,n)==exact_one(m,n)
    print('TRUE ORBIT MODEL checks',total,'plus 400 a=1 closed-form checks: PASS')
    for m in (10,100,1000):print('m=',m,'m^3 P(m,m)=',float(m**3*exact_one(m,m)))

"""Exact stencil diagnostics for the actual near-equal-area energy argument."""
from random import Random
rng=Random(136)
E=(1,0); W=(-1,0); N=(0,1); S=(0,-1); NE=(1,1); SW=(-1,-1)
DIR=(E,W,N,S,NE,SW)
MONO=((E,W),(N,S),(NE,SW),(E,N,SW),(W,S,NE))

def shape(g,i,j):
    z=g[i,j]
    return (g[i+1,j]+g[i-1,j]-2*z,g[i,j+1]+g[i,j-1]-2*z,
            g[i+1,j]+g[i,j+1]-g[i+1,j+1]-z,
            g[i-1,j]+g[i,j-1]-g[i-1,j-1]-z)
def area(v):
    x,y,c,p=v
    return 2*x*y-c*c-p*p
def polar(v,u):
    x,y,c,p=v; X,Y,C,P=u
    return y*X+x*Y-c*C-p*P
def weights(v):
    x,y,c,p=v
    return (y-c,y-p,x-c,x-p,c,p)

sites=0
for _ in range(100):
    M=rng.randint(10,10000)
    g={(i,j):M*(i*i+j*j-i*j)+rng.randint(-1,1)
       for i in range(-8,9) for j in range(-8,9)}
    v={(i,j):shape(g,i,j) for i in range(-7,8) for j in range(-7,8)}
    A=min(map(area,v.values())); B=max(map(area,v.values())); D=B-A
    assert A>0
    for i in range(-6,7):
        for j in range(-6,7):
            u=v[i,j]; x,y,c,p=u; a=weights(u)
            assert min(a)>=0
            assert 0<=c<=min(x,y) and 0<=p<=min(x,y)
            for k,(di,dj) in enumerate(DIR):
                assert a[k]==weights(v[i+di,j+dj])[k^1]
                assert polar(u,v[i+di,j+dj])>=A
            # Exact commutation and lower bound for each of five monotone stencils.
            for directions in MONO:
                def q(s,t):
                    return sum(g[s+di,t+dj]-g[s,t] for di,dj in directions)
                lhs=sum(w*(q(i+di,j+dj)-q(i,j)) for w,(di,dj) in zip(a,DIR))
                rhs=sum(polar(u,v[i+di,j+dj])-area(u) for di,dj in directions)
                assert lhs==rhs>=-len(directions)*D
            # Balance and exact five-stencil decomposition of frozen weights.
            assert sum(w*di for w,(di,dj) in zip(a,DIR))==0
            assert sum(w*dj for w,(di,dj) in zip(a,DIR))==0
            t=p-c
            al=(a[0]-max(t,0),a[2]-max(t,0),a[4]-max(-t,0),max(t,0),max(-t,0))
            assert min(al)>=0
            assert tuple(sum(w for w,ds in zip(al,MONO) if e in ds) for e in DIR)==a
            sites+=1
for _ in range(20000):
    u,v,s,t,z=(rng.randint(-1000,1000) for _ in range(5))
    assert (v-u)*(t*t*v-s*s*u)==(t*v-s*u)**2-u*v*(t-s)**2
    assert (u-v)**2<=2*((u-z)**2+(z-v)**2)
print(f'PASS: {sites} actual stencil sites (5 monotone identities each), 20000 edge identities')

"""Exact rational diagnostics for the direct-defect square proof (not a PDE proof)."""
from fractions import Fraction as Q
from math import comb, factorial, isqrt
from random import Random

rng = Random(160516)

def envelope_checks():
    cases = 0
    for m in (3, 4, 8, 16, 32, 64, 100):
        for A0 in (1, 2, 7, 37):
            F = A0*m*m
            beta = Q(1,128*F)
            rho = 16384*F*F*A0*m*m
            N = {-1: Q(A0), 0: Q(A0)}
            N.update({k: beta*rho**k*factorial(k)/((k+1)**2) for k in range(1,m)})
            for L in (m*rho,2*m*rho):
                for eps in (Q(0), Q(1,32*F*F*2**m), Q(1,1024*F*F*2**m)):
                    E = {-1: Q(0), 0: Q(0)}
                    E.update({k: 4*F*eps*(2*L)**k for k in range(1,m)})
                    for k in range(1,m-1):
                        nn = sum(comb(k,a)*N[a]*N[k-a] for a in range(1,k))
                        ne = sum(comb(k,a)*(N[a]*E[k-a]+E[a]*N[k-a]) for a in range(1,k))
                        ee = sum(comb(k,a)*E[a]*E[k-a] for a in range(1,k))
                        assert F*nn <= N[k]/16
                        assert F*(nn+m*N[k-1]+m*m*N[k-2]) <= N[k]/4
                        assert F*ne <= E[k]/64
                        assert F*ee <= E[k]/8
                        assert F*(m*E[k-1]+m*m*E[k-2]) <= E[k]/32
                        assert F*(ne+ee+m*E[k-1]+m*m*E[k-2]+eps*(2*L)**k) <= E[k]
                        cases += 1
    return cases

def mass(v):
    x,y,c,p=v
    return 2*x*y-c*c-p*p

def polar(v,u):
    x,y,c,p=v; a,b,s,t=u
    return y*a+x*b-c*s-p*t

def energy(v,u):
    return sum((a-b)**2 for a,b in zip(v,u))

def pair_checks():
    for _ in range(20000):
        vs=[]
        for _ in range(2):
            x=Q(rng.randint(1,500),rng.randint(1,100))
            c=x*Q(rng.randrange(101),100); p=x*Q(rng.randrange(101),100)
            k=1+Q(rng.randrange(101),100)
            y=(k+c*c+p*p)/(2*x)
            vs.append((x,y,c,p))
        v,u=vs; x,y,c,p=v; a,b,s,t=u
        lam=max(2,*v,*u)
        pol=polar(v,u)-1
        assert 2*x*a*pol==a*a*(mass(v)-1)+x*x*(mass(u)-1)+(a-x)**2+(a*c-x*s)**2+(a*p-x*t)**2
        assert pol>=0 and energy(v,u)<=1024*lam**8*pol
    return 20000

DIRS=((1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1))
def add(v,d): return v[0]+d[0],v[1]+d[1]
def weights(v):
    x,y,c,p=v
    return (y-c,y-p,x-c,x-p,c,p)
def shape(g,i,j):
    z=g[i,j]; e=g[i+1,j]; w=g[i-1,j]; n=g[i,j+1]; s=g[i,j-1]
    return (e+w-2*z,n+s-2*z,e+n-g[i+1,j+1]-z,w+s-g[i-1,j-1]-z)

def grid_checks():
    count=0
    for _ in range(100):
        h=rng.randint(8,15)
        g={(i,j):100*i*i+150*j*j-30*i*j+rng.randint(-2,2) for i in range(h+2) for j in range(h+2)}
        raw={(i,j):shape(g,i,j) for i in range(1,h+1) for j in range(1,h+1)}
        S=isqrt(min(map(mass,raw.values())))
        V={a:tuple(Q(x,S) for x in v) for a,v in raw.items()}
        eps=max(map(mass,V.values()))-1
        assert eps<=1 and all(1<=mass(v)<=1+eps and min(weights(v))>=0 for v in V.values())
        def op(f,a):
            return sum(w*(f[b]-f[a]) for d,w in zip(DIRS,weights(V[a])) if (b:=add(a,d)) in V)
        for a,v in V.items():
            for k,d in enumerate(DIRS):
                b=add(a,d)
                if b in V: assert weights(v)[k]==weights(V[b])[k^1]
        X={a:v[0] for a,v in V.items()}; Y={a:v[1] for a,v in V.items()}
        phi={a:Q(max(0,min(a[0]-1,h-a[0]))*max(0,min(a[1]-1,h-a[1])),h*h) for a in V}
        total=Q(0); positive=Q(0)
        for a,v in V.items():
            if phi[a]==0: continue
            k=mass(v)
            px=sum(polar(v,V[add(a,d)]) for d in DIRS[:2])
            py=sum(polar(v,V[add(a,d)]) for d in DIRS[2:4])
            assert op(X,a)==px-2*k and op(Y,a)==py-2*k
            assert op(X,a)+op(Y,a)+4*eps>=px+py-4>=0
            positive+=phi[a]*(px+py-4)
            total+=phi[a]*(op(X,a)+op(Y,a)+4*eps)
            count+=1
        assert total==sum((X[a]+Y[a])*op(phi,a)+4*eps*phi[a] for a in V)
        assert total>=positive
        t=rng.randint(2,h-2)
        B={(i,j) for i in range(2,t+2) for j in range(2,t+2)}
        edge_energy=sum(energy(V[a],V[add(a,d)]) for a in B for d in (DIRS[0],DIRS[2]) if add(a,d) in B)
        assert all(energy(V[a],V[b])<=2*t*edge_energy for a in B for b in B)
    return count

if __name__=='__main__':
    print('envelope orders',envelope_checks())
    print('polar coercivity pairs',pair_checks())
    print('integer chart energy identities',grid_checks())

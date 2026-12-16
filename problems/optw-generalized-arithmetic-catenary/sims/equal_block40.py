"""Equal catenary formula and independent colored linear-ideal component oracle."""
from itertools import product, combinations
from collections import defaultdict
from functools import lru_cache, reduce
from math import gcd
import random, sympy as sp


def ceildiv(a,b):return -((-a)//b)

def denumerants(gs,N):
    ds=[1]+[0]*N
    for a in gs:
        for n in range(a,N+1): ds[n]+=ds[n-a]
    return ds

def valid(A,B,b,K):
    gs=tuple(sorted([A]+[B+i*b for i in range(K+1)]))
    if len(set(gs))!=len(gs) or reduce(gcd,gs)!=1:return False
    return all(not denumerants(gs[:i]+gs[i+1:],a)[a] for i,a in enumerate(gs))


def seeds_eq(A,B,b,K):
    g=gcd(A-B,b);t=b//g;m=(A-B)//g
    D=max(t,ceildiv(m,K),t+ceildiv(-m,K))
    lo=max(0,m); hi=min(K*D,m+K*(D-t))
    assert 0<=hi-lo<K and D>=2
    return D,[B*D+b*w for w in range(lo,hi+1)]


def eq_formula(A,B,b,K,n,ds):
    D,ss=seeds_eq(A,B,b,K)
    if any(n>=v and ds[n-v] for v in ss):return D
    if any(n>=2*B+b*j and ds[n-2*B-b*j] for j in range(2,2*K-1)):return 2
    return 0


@lru_cache(None)
def factors(gs,n):
    if len(gs)==1:return ((n//gs[0],),) if n%gs[0]==0 else ()
    a=gs[0]
    return tuple((i,)+z for i in range(n//a+1) for z in factors(gs[1:],n-i*a))


def distance(x,y):return max(sum(max(a-b,0) for a,b in zip(x,y)),sum(max(b-a,0) for a,b in zip(x,y)))


def bottleneck(points,dist):
    if len(points)<=1:return 0
    D=[10**9]*len(points);seen=[False]*len(points);D[0]=0;best=0
    for i in range(len(points)):
        j=min((k for k in range(len(points)) if not seen[k]),key=D.__getitem__)
        seen[j]=True;best=max(best,D[j])
        for k in range(len(points)):
            if not seen[k]:D[k]=min(D[k],dist(points[j],points[k]))
    return best


def raw_eq(gs,n):
    groups=defaultdict(list)
    for x in factors(gs,n):groups[sum(x)].append(x)
    return max((bottleneck(xs,distance) for xs in groups.values()),default=0)


def state_dist(K,dz,dy,dw):
    P=max(0,-dy,ceildiv(-dw,K),ceildiv(dw-K*dy,K))
    return P+max(0,-dz,dy,dy+dz)


def states(A,B,b,K,n):
    for z in range(n//A+1):
        r=n-A*z
        for y in range(r//B+1):
            v=r-B*y
            if v%b==0 and 0<=v//b<=K*y:yield (z,y,v//b)


def compressed_eq(A,B,b,K,n):
    groups=defaultdict(list); ans=0
    for z,y,W in states(A,B,b,K,n):
        groups[z+y].append((z,y,W))
        if K>=2 and y>=2 and 2<=W<=K*y-2:ans=2
    for xs in groups.values():
        ans=max(ans,bottleneck(xs,lambda x,y:state_dist(K,*(b-a for a,b in zip(x,y)))))
    return ans


def seed_pairs(A,B,b,K,N):
    for dz,dy in product(range(-N,N+1),repeat=2):
        wd=-A*dz-B*dy
        if wd%b:continue
        dw=wd//b
        if state_dist(K,dz,dy,dw)>N:continue
        for r in range(K):
            dp,s=divmod(r+dw,K);dq=dy-dp-int(s>0)+int(r>0)
            v=(dz,dp,dq)
            x=tuple(max(0,-a) for a in v);y=tuple(max(0,a) for a in v)
            if (x,r)!=(y,s):yield (x,r),(y,s)


def normal_leads(A,B,b,K,N):
    X=sp.symbols('z p q');Y=sp.symbols('y:'+str(K))
    def mon(term):
        x,r=term
        return sp.prod(a**n for a,n in zip(X,x))*Y[r]
    gs=list({mon(x)-mon(y) for x,y in seed_pairs(A,B,b,K,N)})
    # Full polynomial ideal, but all generators have color degree 1.
    G=sp.groebner(gs,*X,*Y[::-1],order='lex',domain=sp.QQ)
    leads=defaultdict(list)
    for p in G.polys:
        m=p.LM(order='lex').exponents
        if sum(m[3:])==1:
            r=K-1-m[3:].index(1);leads[r].append(m[:3])
    return leads


def normal_count(A,B,b,K,n,leads):
    total=0
    for z,y,W in states(A,B,b,K,n):
        p,r=divmod(W,K);q=y-p-int(r>0)
        if not any(all(a<=v for a,v in zip(m,(z,p,q))) for m in leads[r]):total+=1
    return total


def raw_components(gs,n,N):
    xs=factors(gs,n);seen=set();count=0
    for x in xs:
        if x in seen:continue
        count+=1;todo=[x];seen.add(x)
        for a in todo:
            for b in xs:
                if b not in seen and distance(a,b)<=N:seen.add(b);todo.append(b)
    return count


def main():
    rng=random.Random(401213)
    small=[(A,B,b,K) for A in range(2,12) for B in range(2,12) for b in range(1,5) for K in range(1,4) if valid(A,B,b,K)]
    rng.shuffle(small);small=small[:180]
    raw=comp=spect=0
    for A,B,b,K in small:
        gs=(A,)+tuple(B+b*i for i in range(K+1));D,ss=seeds_eq(A,B,b,K)
        a=min(gs);G=max(gs);bound=min(ss)+(a-1)*G+1
        ds=denumerants(gs,max(90,bound+G))
        expected={0,D}
        if any(not any(v>=w and ds[v-w] for w in ss) for v in [2*B+b*j for j in range(2,2*K-1)]):expected.add(2)
        got=set(eq_formula(A,B,b,K,n,ds) for n in range(bound+G+1) if ds[n])
        assert expected==got,(A,B,b,K,expected,got)
        assert all(eq_formula(A,B,b,K,n,ds)==D for n in range(bound,bound+G+1))
        spect+=1
        for n in range(0,81):
            v=eq_formula(A,B,b,K,n,ds)
            w=raw_eq(gs,n)
            assert v==w,(A,B,b,K,n,v,w);raw+=1
        factors.cache_clear()
    count=0
    for _ in range(20000):
        A=rng.randint(2,45);B=rng.randint(2,45);b=rng.randint(1,20);K=rng.randint(1,6)
        if not valid(A,B,b,K):continue
        n=rng.randint(0,450);ds=denumerants((A,)+tuple(B+b*i for i in range(K+1)),n)
        v=eq_formula(A,B,b,K,n,ds);w=compressed_eq(A,B,b,K,n)
        assert v==w,(A,B,b,K,n,v,w);comp+=1
    # Independent algebraic (not custom rewrite completion) component test.
    for A,B,b,K in small[:20]:
        gs=(A,)+tuple(B+b*i for i in range(K+1))
        for N in range(2,min(max(gs),5)+1):
            leads=normal_leads(A,B,b,K,N)
            for n in range(0,51):
                v=normal_count(A,B,b,K,n,leads);w=raw_components(gs,n,N)
                assert v==w,(A,B,b,K,n,N,v,w);count+=1
        factors.cache_clear()
    print('PASS raw equal',raw,'compressed equal',comp,'exact spectra',spect,'independent Groebner component counts',count)

if __name__=='__main__':main()

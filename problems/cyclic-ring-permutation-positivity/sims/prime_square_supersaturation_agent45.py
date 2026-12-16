"""Deterministic finite diagnostics for the analytic prime-square bounds.
Not an exhaustive proof of the asymptotic theorem; no third-party packages.
Run: python3 prime_square_supersaturation_agent45.py
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
from random import Random

rng = Random(45061206)


def carry_coeffs(p):
    return [0]+[(comb(p,l)//p)%p for l in range(1,p)]


def test_carry(p):
    c=carry_coeffs(p)
    teich=[pow(i,p,p*p) for i in range(p)]
    for a in range(p):
        for b in range(p):
            v=(teich[(a+b)%p]-teich[a]-teich[b])//p%p
            assert v == sum(c[l]*pow(a,l,p)*pow(b,p-l,p) for l in range(1,p))%p
            assert teich[a]*teich[b]%(p*p)==teich[a*b%p]
    for r in range(p//10+1):
        for k in range(r+1,p):
            x=sum(comb(r,j)*c[k-j] for j in range(r+1))%p
            denom=1
            for j in range(r+1): denom=denom*(k-j)%p
            assert x*denom%p == ((-1)**(k-1+r)*__import__('math').factorial(r))%p


def line_pair_data(p, points, arbitrary=False):
    cells=defaultdict(list)
    for x,y in points: cells[x%p,y%p].append((x,y))
    W=Counter(); A=Counter(); T0=P=0
    for (i,j), pts in cells.items():
        M=len(pts); P+=comb(M,2); T0+=comb(M,3)
        for s in range(p): W[s,(j-s*i)%p]+=M
        if arbitrary: W[p,i]+=M
        for (x,y),(xx,yy) in combinations(pts,2):
            t=(xx-x)//p%p; u=(yy-y)//p%p
            if t:
                s=u*pow(t,-1,p)%p
                A[s,(j-s*i)%p]+=1
            else:
                assert arbitrary and u
                A[p,i]+=1
    U=sum(A[l]*W[l] for l in A)
    N=len(points)
    Vscaled=sum((p*W[s,h]-N)**2 for s in range(p+int(arbitrary)) for h in range(p))
    rows=Counter(x%p for x,y in points)
    assert sum(W.values())==(p+int(arbitrary))*N and sum(A.values())==P
    if arbitrary:
        assert Vscaled==p**3*sum(len(c)**2 for c in cells.values())-p*N*N
    else:
        assert Vscaled==p*p*(p*sum(len(c)**2 for c in cells.values())-sum(z*z for z in rows.values()))
    assert U>=2*P+3*T0
    X=U-2*P-3*T0
    return cells,W,A,N,P,T0,U,X,Vscaled


def det(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(c[0]-a[0])*(b[1]-a[1])


def test_incidence(p, points, arbitrary=False):
    cells,W,A,N,P,T0,U,X,Vscaled=line_pair_data(p,points,arbitrary)
    counts=Counter()
    for a,b,c in combinations(points,3):
        if det(a,b,c)%(p*p)==0:
            counts[len({(x%p,y%p) for x,y in (a,b,c)})]+=1
    assert counts[1]==T0 and counts[2]==X
    T=sum(counts.values()); bins=defaultdict(list)
    for c in cells.values():
        if len(c)>=2: bins[len(c).bit_length()-1].extend(c)
    R=sum(map(len,bins.values()))
    ds={k:line_pair_data(p,pts,arbitrary) for k,pts in bins.items()}
    for k,data in ds.items():
        _,W,A,N,P,T0,U,X,Vscaled=data; m=1<<k
        assert m*N<=4*P and Vscaled<=p*p*2*p*m*N
        assert all(A[l]<=m*W[l] for l in A)
        if 2*p*U<N*P: assert (N*P-p*U)**2<=m*U*Vscaled
        assert N**3<=128*p**3*U
        assert U<=9*(X+T0)+2*N
    assert R**3<=73728*p**3*(T+p*p)
    return T


def poly_value(poly,i,j,p):
    return sum(c*pow(i,a,p)*pow(j,b,p) for (a,b),c in poly.items())%p


def square(poly,p):
    out=Counter()
    for (a,b),c in poly.items():
        for (aa,bb),cc in poly.items(): out[a+aa,b+bb]+=c*cc
    return {k:v%p for k,v in out.items() if v%p}


def test_footprint(p,K,corrupt=False):
    W=square(K,p); D=max(a+b for a,b in W); r=max(b for a,b in W)
    m=max(a for a,b in W if b==r); k=(p+r)//2; d=p-1-m-k
    assert d>=0 and d+D+2<=p-2 and r+1<=k<p and p+r-k<p
    teich=[pow(i,p,p*p) for i in range(p)]
    # Each row begins as a coarse bijection; only alter outputs with K=0.
    # Random fine y, with fine x assigned by a random row permutation.
    u={}; t={}; cells=defaultdict(list)
    for i in range(p):
        perm=list(range(p)); rng.shuffle(perm)
        for j in range(p):
            jj=j
            if corrupt and not poly_value(K,i,j,p):
                choices=[v for v in range(p) if not poly_value(K,i,v,p)]
                jj=rng.choice(choices)
            cells[i,jj].append((perm[j],rng.randrange(p)))
    for i in range(p):
        for j in range(p):
            c=cells[i,j]; w=poly_value(W,i,j,p)
            if w: assert len(c)==1
            t[i,j]=sum(a for a,b in c)%p
            u[i,j]=sum(b for a,b in c)%p
    count=0
    for s in range(p):
        for h in range(p):
            moment=0
            for i in range(p):
                j=(s*i+h)%p; w=poly_value(W,i,j,p)
                if not w: continue
                C=(teich[j]-teich[s]*teich[i]-teich[h])//p%p
                z=(u[i,j]-s*t[i,j]+C)%p
                # Independent lift arithmetic, valid modulo p.
                x=teich[i]+p*t[i,j]; y=teich[j]+p*u[i,j]
                assert z==(y-teich[s]*x-teich[h])//p%p
                moment+=pow(i,d,p)*w*z
            count+=bool(moment%p)
    # A leading top-degree monomial has both exponents <= p/2+D+1.
    bound=max(0,p-((p+1)//2+D+1))**2
    assert count>=bound and count>0
    if D==0: assert count>=(p*p-1)//4
    return count


def test_double_root(p):
    for a in range(p):
        # A simple vanishing factor leaves a nonzero omitted-pole correction.
        assert sum((i-a)*pow((i-a)%p,-1,p) for i in range(p) if i!=a)%p==p-1
        for d in range(p-3):
            assert sum(pow(i,d,p)*(i-a)**2*pow((i-a)%p,-1,p) for i in range(p) if i!=a)%p==0


if __name__=='__main__':
    for p in (3,5,7,11,17,31,101): test_carry(p)
    print('Teichmuller carry and finite difference identities: PASS (7 primes)')
    cases=0
    for p in (3,5,7):
        n=p*p
        for trial in range(25):
            if trial%3==0: f=[rng.randrange(n) for _ in range(n)]
            elif trial%3==1: f=list(range(n)); rng.shuffle(f)
            else: f=[rng.randrange(p) for _ in range(n)]
            test_incidence(p,list(enumerate(f))); cases+=1
        for trial in range(10):
            pts=rng.sample([(x,y) for x in range(n) for y in range(n)],n)
            test_incidence(p,pts,True); cases+=1
    print('Direct triple / weighted incidence / bin identities:',cases,'PASS')
    cases=0
    for p in (11,17,31,101):
        test_double_root(p)
        for K in ({(0,0):1},{(1,0):1,(0,0):-2},
                  {(0,1):1,(0,0):-3},{(1,0):1,(0,1):2,(0,0):1}):
            test_footprint(p,K,True); cases+=1
        if p>=17:
            test_footprint(p,{(0,2):1,(0,1):-1},True); cases+=1
    print('Weighted footprints:',cases,'PASS; reciprocal double-root and negative control PASS')

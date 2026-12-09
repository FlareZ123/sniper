from itertools import product, permutations
from random import Random
from fractions import Fraction

def edd(jobs, L):
    z=0
    for p,d in sorted(jobs,key=lambda t:t[1]):
        z+=p
        if z>min(d,L):return False
    return True

def fixedpoint(a,b,ds,fs,L):
    ds=[(min(d,L),min(D,L)) for d,D in ds]
    fs=[(p,min(d,L)) for p,d in fs]
    ts=sorted({0,L,*[d for d,D in ds],*[D for d,D in ds],*[d for p,d in fs]})
    E=[{j for j,(d,D) in enumerate(ds) if d<=t} for t in ts]
    R=[{j for j,(d,D) in enumerate(ds) if D<=t} for t in ts]
    C=[t-sum(p for p,d in fs if d<=t)-b*len(r) for t,r in zip(ts,R)]
    u=list(map(len,E)); n=len(ds); count=0
    while True:
        count+=1
        S=set()
        for j in sorted(range(n),key=lambda j:ds[j][1]):
            if all(len((S|{j})&e)<=v for e,v in zip(E,u)):S.add(j)
        ru=[len(S&r) for r in R]
        v=[min(z,(c+b*r)//a) for z,c,r in zip(u,C,ru)]
        if min(v)<0:return None,count
        if v==u:
            assert edd(fs+[(a,d) if j in S else (b,D) for j,(d,D) in enumerate(ds)],L)
            return S,count
        u=v

def brute(a,b,ds,fs,L):
    return any(edd(fs+[(a,d) if s else (b,D) for s,(d,D) in zip(ss,ds)],L) for ss in product([0,1],repeat=len(ds)))

def branch_brute(bs,B,x):
    m=len(bs); out=set()
    for pp in permutations(range(m+1)):
        c=1;y=0
        for i in pp:
            if i==m:y=c;c+=x
            else:
                if c>bs[i]:break
                c+=1
        else:
            if c<=1+B:out.add(y)
    return out

def branch_formula(bs,B,x):
    bs=sorted(bs);m=len(bs)
    if any(v<i for i,v in enumerate(bs,1)):return set()
    return {p for p in range(1,m+2) if x<=min([B-m]+[bs[i-1]-i for i in range(p,m+1)])}

rng=Random(20261201); cases=0; loops=0; maxiter=0; yes=0
for _ in range(10000):
    n=rng.randrange(9);a=rng.randrange(1,5);b=a+rng.randrange(1,5);L=rng.randrange(0,6*n+13)
    ds=[]
    for j in range(n):
        d=rng.randrange(L+5);D=d+rng.randrange(L+5-d);ds.append((d,D))
    fs=[(rng.randrange(1,5),rng.randrange(L+5)) for _ in range(rng.randrange(4))]
    S,c=fixedpoint(a,b,ds,fs,L)
    assert (S is not None)==brute(a,b,ds,fs,L),(a,b,ds,fs,L,S)
    cases+=1;loops+=c;maxiter=max(maxiter,c);yes+=S is not None
print('binary exact comparisons',cases,'yes',yes,'total iterations',loops,'max',maxiter)
branches=0
for _ in range(900):
    bs=[rng.randrange(0,13) for _ in range(rng.randrange(6))];B=rng.randrange(0,16)
    for x in range(1,9):
        assert branch_brute(bs,B,x)==branch_formula(bs,B,x),(bs,B,x)
        branches+=1
print('branch exact comparisons',branches)
# LP gap in the 3-mode case.
modes=[[(1,1),(2,3),(3,4)],[(1,2),(2,4),(3,5)]]; fixed=[(1,1)];L=5
assert not any(edd(fixed+list(s),L) for s in product(*modes))
w=[[0,Fraction(2,3),Fraction(1,3)],[Fraction(2,3),0,Fraction(1,3)]]
for t in range(1,L+1):
    assert sum(p for p,d in fixed if d<=t)+sum(p*w[j][i] for j,mm in enumerate(modes) for i,(p,d) in enumerate(mm) if d<=t)<=t
print('exact LP gap confirmed')

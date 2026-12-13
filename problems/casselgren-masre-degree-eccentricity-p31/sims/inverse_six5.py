"""Exact six-candidate inverse degree-eccentricity maximization, A5."""
from fractions import Fraction as Q
from random import Random

def A(k): return k+Q(1,k+2)-Q(1,2)

def value(N,c,D):
    q,r=divmod(N-D,c)
    return Q(3*D*D+12*D+D%2,8)+N-D+A(c)*(q*D-(q+1)**2//4)+A(r)*(D-(q+2)//2)

def direct(N,c,D):
    q,r=divmod(N-D,c)
    es=sorted((max(i,D-i) for i in range(1,D)),reverse=True)
    ks=[c]*q+([r] if r else [])+[0]*(D-1-q-bool(r))
    return 2*D+sum(Q(e,k+2)+k*(e+1) for e,k in zip(es,ks))

def candidates(N,c):
    assert 2<=c<=N-2
    a=A(c); H=a*(c+Q(1,4))-Q(3*c*c,8)
    L=(a-Q(3*c,4))*N-Q(c,2)-a/2
    x=L/(2*H)
    if x<=1: return [N-c]
    q=x.numerator//x.denominator
    if x==q: return [N-c*q]
    d=N-c*q; f=(q+2)//2
    M=max(0,min(c,d-q-2))
    B=Q(d,4)-f-a*q; J=d-f+2
    out=[]
    for p in (0,1):
        if p>M: continue
        m=(M-p)//2
        def diff(i):
            r=p+2*i
            return -Q(5*(r+1),2)+2*B-Q(2*J,(r+2)*(r+4))
        ix={0}
        if m:
            lo,hi=0,m-1
            while lo<hi:
                mid=(lo+hi)//2
                if diff(mid)<diff(mid+1): lo=mid+1
                else: hi=mid
            if diff(lo)>=0:
                hi=m-1
                while lo<hi:
                    mid=(lo+hi+1)//2
                    if diff(mid)>=0: lo=mid
                    else: hi=mid-1
                ix.update((lo,lo+1))
        out.extend(d-p-2*i for i in ix)
    return sorted(set(out))

def check():
    rng=Random(513)
    pairs=[(N,c) for N in range(4,151) for c in range(2,N-1)]
    pairs += [(N:=rng.randrange(151,3500),rng.randrange(2,N-1)) for _ in range(200)]
    max_size=0; ties=0; partial=0; direct_checks=0
    for N,c in pairs:
        Ds=range((N+c+c)//(c+1),N-c+1) # ceil((N+c)/(c+1))
        vs={D:value(N,c,D) for D in Ds}
        assert vs
        if N<=30:
            for D in Ds:
                assert direct(N,c,D)==vs[D]
                direct_checks+=1
        best=max(vs.values()); want={D for D,v in vs.items() if v==best}
        cand=candidates(N,c)
        assert set(cand)<=set(vs),(N,c,cand)
        assert want=={D for D in cand if vs[D]==max(vs[j] for j in cand)},(N,c,cand,want)
        max_size=max(max_size,len(cand)); ties+=len(want)>1
        partial+=any((N-D)%c for D in want)
    print('pairs, largest candidate set, tied optima, partial optima, direct checks',len(pairs),max_size,ties,partial,direct_checks)
if __name__=='__main__': check()

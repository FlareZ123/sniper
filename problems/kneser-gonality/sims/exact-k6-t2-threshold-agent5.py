"""Exact integer Gram certificates for generalized Kneser k=6,t=2 threshold."""
from itertools import combinations, product
from math import comb, prod, lcm, isqrt
from fractions import Fraction as F
from functools import lru_cache

K=6
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def masks(n):
    return [sum(1<<j for j in c) for c in combinations(range(n),K)]
def edge(n,o):
    a=(1<<K)-1
    b=((1<<o)-1)|(((1<<(K-o))-1)<<K)
    assert b < (1<<n)
    return a,b
def adjacent(a,b):
    return (a&b).bit_count()<2
def cells(n,comp):
    out=[0]*(1<<len(comp))
    for j in range(n):
        v=sum(((x>>j)&1)<<i for i,x in enumerate(comp))
        out[v]|=1<<j
    return out
def representatives(n,comp,allowed):
    seen=set()
    cs=cells(n,comp)
    for x in masks(n):
        if x in comp or not allowed(x):
            continue
        p=tuple((x&z).bit_count() for z in cs)
        if p not in seen:
            seen.add(p)
            yield (*comp,x)
def triples(n):
    for o in (0,1):
        a,b=edge(n,o)
        yield from representatives(n,(a,b),lambda x:adjacent(a,x) or adjacent(b,x))
def cycles(n,comp):
    ends=[x for x in comp if sum(adjacent(x,y) for y in comp)==1]
    center=next(x for x in comp if x not in ends)
    assert len(ends)==2
    yield from representatives(n,comp,lambda x:not adjacent(x,center) and all(adjacent(x,y) for y in ends))
@lru_cache(None)
def local(m,p,q,j,z):
    return sum((-1)**(j-b)*C(j,b)*C(p-b,z-b)*C(m-p-j+b,q-j-z+b)
               for b in range(j+1))
def coeffs(ms,p,q,js):
    c0,c1=1,0
    for m,a,b,j in zip(ms,p,q,js):
        z0,z1=local(m,a,b,j,0),local(m,a,b,j,1)
        c0,c1=c0*z0,c1*z0+c0*z1
    return c0,c1
def is_pd(B):
    """Exact integer Gram residual: strict positive diagonal dominance."""
    n=len(B)
    assert all(B[i][j]==B[j][i] for i in range(n) for j in range(i))
    S=10**12
    S2=S*S
    eps=S2//1000
    M=[[S2*b for b in row[:i+1]] for i,row in enumerate(B)]
    for i in range(n):
        M[i][i]-=eps
    err=[0]*n
    diagr=[0]*n
    for k in range(n):
        diag=M[k][k]
        if diag<=0:return False
        d=isqrt(diag)
        if not d:return False
        diagr[k]=eps+diag-d*d
        col=[0]*(n-k-1)
        for i in range(k+1,n):
            v,rem=divmod(M[i][k],d)
            col[i-k-1]=v
            err[i]+=abs(rem)
            err[k]+=abs(rem)
        for i in range(k+1,n):
            vi=col[i-k-1]
            row=M[i]
            for j in range(k+1,i+1):
                row[j]-=vi*col[j-k-1]
    return all(a>b for a,b in zip(diagr,err))
PARAM={
    15:(F(-77,20),F(6851,100)),16:(F(-3),F(118)),
    17:(F(-7,3),F(210)),18:(F(-13,7),F(330)),
    19:(F(-3,2),F(495)),20:(F(-11,9),F(715)),
    21:(F(-1),F(1001)),22:(F(-9,11),F(1365))
}
def blocks(n,comp,s,L,zero_only=False):
    ms=[x.bit_count() for x in cells(n,comp)]
    types=[p for p in product(*(range(m+1) for m in ms))
           if sum(p)==K and all(sum(p[i] for i in range(len(ms)) if i>>j&1)>=2
                                for j in range(len(comp)))]
    w,D=PARAM[n]
    c=(D+s)/L
    scale=lcm(w.denominator,D.denominator,c.denominator)
    W0,DD,JJ=int(scale*w),int(scale*D),int(scale*c)
    jtypes=[(0,)*len(ms)] if zero_only else product(*(range(m//2+1) for m in ms))
    for js in jtypes:
        ps=[p for p in types if all(j<=min(a,m-a) for m,a,j in zip(ms,p,js))]
        if not ps:continue
        d=[prod(C(m-2*j,a-j) for m,a,j in zip(ms,p,js)) for p in ps]
        B=[[0]*len(ps) for p in ps]
        for i,p in enumerate(ps):
            for j,q in enumerate(ps):
                a0,a1=coeffs(ms,p,q,js)
                B[i][j]=d[i]*(W0*a0+scale*a1+(DD if i==j else 0))-(JJ*d[i]*d[j] if not any(js) else 0)
        yield B
def certificate(n,comp,s,L,zero_only=False):
    count=0;largest=0
    for B in blocks(n,comp,s,L,zero_only):
        count+=1;largest=max(largest,len(B))
        if not is_pd(B):
            return False,count,largest
    return True,count,largest

def main():
    count=0;largest=0
    L=C(13,4)+1-5
    for o in (0,1):
        ok,a,b=certificate(15,edge(15,o),F(1),L)
        assert ok
        count+=a;largest=max(largest,b)
    bad=[];ntrip=0;ntri=0;additional=0
    for comp in triples(15):
        ntrip+=1
        e=sum(adjacent(a,b) for a,b in combinations(comp,2))
        ntri+=e==3
        s=F(16,5) if e==3 else F(2)
        ok,a,b=certificate(15,comp,s,L)
        assert ok,(comp,s)
        count+=a;largest=max(largest,b)
        if e==2:
            ok,a,b=certificate(15,comp,F(12,5),L,zero_only=True)
            if ok:
                additional+=a
                continue
            bad.append(comp)
            # P is already positive definite on the path residual.
            # On every smaller cycle residual the nonzero harmonic blocks of
            # P-cJ are therefore positive definite, so only j=0 is needed.
            for cy in cycles(15,comp):
                ok,a,b=certificate(15,cy,F(12,5),L,zero_only=True)
                assert ok,(comp,cy)
                additional+=a
                largest=max(largest,b)
    print("n15: triples",ntrip,"triangles",ntri,"base blocks",count,
          "extra zero blocks",additional,"difficult path types",len(bad),"largest",largest)
    assert ntrip==39 and ntri==1 and len(bad)==4
    for n,q in [(16,5),(17,4),(18,4),(19,3),(20,3),(21,3),(22,3)]:
        L=C(n-2,4)+1-(q-1)
        ans=[certificate(n,edge(n,o),F(q-2),L) for o in (0,1)]
        assert all(x[0] for x in ans)
        print(n,"blocks",sum(x[1] for x in ans),"largest",max(x[2] for x in ans))
    for n,q in [(15,6),(16,5),(17,4),(18,4),(19,3),(20,3),(21,3),(22,3),(23,2)]:
        N=C(n,6);T=N-C(n-2,4)
        d=C(n-6,6)+6*C(n-6,5)
        lams=[(-1)**j*(C(n-6-j,6-j)+6*C(n-6-j,5-j)-j*C(n-5-j,6-j)) for j in range(1,7)]
        g=d-max(lams)
        assert g*q*(N-q)>=N*T
        if n==23:assert 2*d-2>=T
    assert 2*(C(18,6)+6*C(18,5))>C(24,6)
    for n in (13,14):
        assert 4*C(n-4,3)+C(n-4,2)>C(n-2,4)
    print("All exact hitting, egg-cut and endpoint inequalities passed.")

if __name__=="__main__":
    main()

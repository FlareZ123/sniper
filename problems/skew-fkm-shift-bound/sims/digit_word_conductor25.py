#!/usr/bin/env python3
"""Exact degree-preserving digit-word carry and dense (d,m)=(9,145) cap.
All polynomial vectors are ascending and use Python integers only.
"""
from itertools import permutations
from math import comb, factorial, prod
from random import Random


def mul_lin(P, a, b):
    Q = [0] * (len(P) + 1)
    for i, c in enumerate(P):
        Q[i] += a*c
        Q[i+1] += b*c
    return Q


def add_scaled(P, Q, scale=1):
    P += [0] * max(0, len(Q)-len(P))
    for i, c in enumerate(Q):
        P[i] += scale*c
    return P


def parity(p):
    return -1 if sum(p[i]>p[j] for i in range(len(p))
                     for j in range(i+1,len(p))) % 2 else 1


def dense_endpoint(defect, m, A):
    """N! times literal four-row Kreweras determinant at x=A,s=w-1."""
    lam = (m+2*defect,m+defect,m+defect,m)
    mu = (2*defect,defect,defect,0)
    N = 4*m
    facts = [factorial(k) for k in range(N+1)]
    E = [0]*(N+1)
    for p in permutations(range(4)):
        K = [lam[i]-mu[j]+j-i for i,j in enumerate(p)]
        if min(K)<0:
            continue
        assert sum(K)==N
        denom = prod(facts[k] for k in K)
        assert facts[N] % denom == 0
        P = [parity(p)*(facts[N]//denom)]
        for i,j in enumerate(p):
            for h in range(i-j,lam[i]-mu[j]):
                P = mul_lin(P,A-h,h)
        assert len(P)==N+1
        E = [a+b for a,b in zip(E,P)]
    return E


def endpoint_from_xy(c, A):
    """c_b for x^(D-b)y^b, y=x+s; return P(A,w-1)."""
    D = len(c)-1
    E = [c[D]]
    for b in range(D-1,-1,-1):
        E = mul_lin(E,A-1,1)
        E[0] += c[b]*A**(D-b)
    return E


def digit_carry(c, A):
    """Return endpoint multiplicities, retained digit words and exact charges.
    A word (b,j,r) denotes x^(D-b-j) y_1^(b-1) y_r z^j.
    The Horner recurrence reconstructs all endpoint coefficients at once.
    """
    D = len(c)-1
    assert A>=2
    rows = [[0]*(D-b+1) for b in range(D+1)]
    for b,v in enumerate(c):
        rows[b][0]=v
    words=[]
    R=[]
    for b in range(D,0,-1):
        B=[0]*(D-b+2)
        for j,n in enumerate(rows[b]):
            q,r=divmod(n,A)
            rows[b-1][j]+=(A-1)*q+max(0,r-1)
            rows[b-1][j+1]+=q
            if r:
                words.append((b,j,r))
                B[j]+=A-r
                B[j+1]+=r
        R=mul_lin(R,A-1,1)
        add_scaled(R,B,A**(D-b))
    R += [0]*max(0,D+1-len(R))
    assert len(R)==D+1
    h=rows[0]; den=A**D
    E=[r+den*v for r,v in zip(R,h)]
    assert E==endpoint_from_xy(c,A), 'full polynomial identity'
    assert all(0<=r<=2*D*den for r in R)
    assert 0<=R[-1]<den
    return h,words,R


def random_diagnostics():
    rng=Random(251215)
    total=0
    max_words=0
    for D in range(0,21):
        for A in [2,3,4,7,17,101,1009,65537]:
            for trial in range(12):
                c=[rng.randrange(-10**12,10**12) for _ in range(D+1)]
                E=endpoint_from_xy(c,A); den=A**D
                for j,e in enumerate(E):
                    target=0 if j==D else 2*D
                    m=max(0,(target*den-e+den-1)//den)
                    for k in range(j+1):
                        c[k]+=m*comb(j,k)*A**k*(1-A)**(j-k)
                E=endpoint_from_xy(c,A)
                assert all(e>=2*D*den for e in E[:-1]) and E[-1]>=0
                h,w,R=digit_carry(c,A)
                assert min(h)>=0
                max_words=max(max_words,len(w));total+=1
    print('signed carry random cases',total,'max retained digit words',max_words)


def word_xy(shifts):
    p=[1]
    for r in shifts:
        p=mul_lin(p,1-r,r)
    return p


def boundary_pair(shifts,A):
    return prod(A-r for r in shifts),prod(shifts)


def boundary_witness(words,A,D):
    """Compress an existing boundary witness; pure endpoint words may have
    large multiplicity, at most A-1+2(D-1) other words survive."""
    U=sum(boundary_pair(w,A)[0] for w in words)
    V=sum(boundary_pair(w,A)[1] for w in words)
    mixed=[w for w in words if 0 not in w and A not in w]
    while len(mixed)>=A:
        seen={0:0}; z=0
        for i,w in enumerate(mixed[:A],1):
            z=(z+prod(w))%A
            if z in seen:
                del mixed[seen[z]:i]
                break
            seen[z]=i
        else:
            raise AssertionError('zero sum')
    U0=U-sum(boundary_pair(w,A)[0] for w in mixed)
    V0=V-sum(boundary_pair(w,A)[1] for w in mixed)
    assert U0>=0 and V0>=0 and U0%A==0 and V0%A==0
    W=[(1,w) for w in mixed]
    for value,side in [(U0,0),(V0,1)]:
        value//=A
        for i in range(1,D):
            value,r=divmod(value,A)
            if r:
                w=([A]*i+[r]+[1]*(D-i-1)) if side else ([0]*i+[A-r]+[A-1]*(D-i-1))
                W.append((1,w))
        if value:
            W.append((value,[A if side else 0]*D))
    assert sum(m*boundary_pair(w,A)[0] for m,w in W)==U
    assert sum(m*boundary_pair(w,A)[1] for m,w in W)==V
    assert len([w for m,w in W if w not in ([0]*D,[A]*D)])<=A-1+2*(D-1)
    return W


def boundary_diagnostics():
    rng=Random(625)
    total=0
    for D in range(2,10):
        for A in [2,3,4,7,17,101]:
            for trial in range(8):
                words=[[rng.randrange(A+1) for _ in range(D)] for _ in range(2*A+3)]
                c=[0]*(D+1)
                for w in words:
                    add_scaled(c,word_xy(w))
                E=endpoint_from_xy(c,A);den=A**D
                threshold=A+4*D-7
                for j in range(1,D):
                    m=max(0,(threshold*den-E[j]+den-1)//den)
                    add_scaled(c,word_xy([0]*(D-j)+[A]*j),m)
                assert all(e>=threshold*den for e in endpoint_from_xy(c,A)[1:-1])
                W=boundary_witness(words,A,D)
                for m,w in W:
                    add_scaled(c,word_xy(w),-m)
                assert c[-1]==0
                q=[0]*(D-1)
                for j in range(D-2,-1,-1):
                    n=c[j+1]-(1-A)*(q[j+1] if j+1<len(q) else 0)
                    assert n%A==0
                    q[j]=n//A
                assert mul_lin(q,1-A,A)==c[:-1]
                h,w,R=digit_carry(q,A)
                assert min(h)>=0
                total+=1
    for A in range(3,30):
        for D in [2,4,6,8]:
            c=[comb(D,k)*(-1)**(D-k) for k in range(D+1)]
            for j in range(1,D):
                add_scaled(c,word_xy([0]*(D-j)+[A]*j),10000)
            E=endpoint_from_xy(c,A)
            assert E[0]==E[-1]==1 and min(E)>0
            assert boundary_pair([1]*D,A)==((A-1)**D,1)
    print('boundary compression and exact quotient cases',total,
          'thick real-cone integer obstruction examples',27*4)


def dense_certificate():
    defect,m=9,145; N=4*m
    E0=dense_endpoint(defect,m,146)
    assert [j for j,x in enumerate(E0) if x<0]==[1,2]
    E=dense_endpoint(defect,m,147);den=147**N
    assert E[-1]==0 and all(e>=N*146*den for e in E[:-1])
    j=min(range(N),key=E.__getitem__)
    print('dense optimum 147; negative coordinates at 146: 1,2')
    print('minimum non-top coordinate index',j,'floor',E[j]//den)
    c=dense_endpoint(defect,m,1)
    assert endpoint_from_xy(c,147)==E
    h,w,R=digit_carry(c,147)
    assert min(h)>=0 and h[-1]==0
    assert all(r+den*v==e for r,v,e in zip(R,h,E))
    assert all(1<=r<147 and b>=1 and j>=0 and b+j<=N for b,j,r in w)
    print('full identity PASS; retained digit words',len(w),
          'positive endpoint multiplicities',sum(v>0 for v in h),
          'total words (with multiplicity) digits',len(str(sum(h)+len(w))))


if __name__=='__main__':
    random_diagnostics()
    boundary_diagnostics()
    dense_certificate()

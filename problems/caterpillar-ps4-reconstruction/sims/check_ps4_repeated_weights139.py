#!/usr/bin/env python3
"""Exact diagnostics for repeated-weight PS4 rigidity; analytic proof is separate."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict

def comps(s,m):
    if m==1:
        yield (s,)
    else:
        for a in range(s+1):
            for tail in comps(s-a,m-1): yield (a,)+tail

def normalize(k):
    d=list(k)+[0,0]
    old=sum(d); drops=0; neutral=0; j=0
    while j<len(d):
        if d[j]>=3:
            if j+2>=len(d):d.extend([0,0])
            d[j]-=3
            if d[j+1]:
                d[j+1]-=1; drops+=1
            else:
                d[j+1]=2;d[j+2]+=1;neutral+=1
        else:j+=1
    while len(d)>1 and not d[-1]:d.pop()
    assert sum(d)==old-4*drops
    if neutral and drops==0: assert 2 in d
    assert all(0<=x<3 for x in d)
    return d,drops,neutral

def base(k):return sum(x*(-3)**j for j,x in enumerate(k))

def check_digits():
    cases=0; nontrivial=0; neutral=0
    for m in range(1,10):
        targets={(sum(x),base(x)):x for x in product((0,1),repeat=m)}
        for s in range(m+1):
            for k in comps(s,m):
                d,dr,ne=normalize(k)
                assert base(d)==base(k)
                if (s,base(k)) in targets:assert k==targets[s,base(k)]
                if dr or ne:nontrivial+=1
                if ne and not dr:neutral+=1
                cases+=1
    return cases,nontrivial,neutral

def check_variance():
    rho=F(-1,3); cases=0; inverse_checks=0
    for m in range(2,9):
        # scaled K, avoiding large repeated fractions
        den=3**(m-1)
        K=[[(-1)**abs(i-j)*3**(m-1-abs(i-j)) for j in range(m)] for i in range(m)]
        Q=[[0]*m for _ in range(m)] # 8*K^{-1}
        for i in range(m):
            Q[i][i]=9 if i in (0,m-1) else 10
            if i+1<m:Q[i][i+1]=Q[i+1][i]=3
        assert all(sum(abs(x) for x in row)<=16 for row in Q)
        for i in range(m):
            for j in range(m):
                assert sum(K[i][h]*Q[h][j] for h in range(m))==(8*den if i==j else 0)
                inverse_checks+=1
        a=[rho**i+rho**(m-1-i) for i in range(m)]
        assert all(abs(t-F(2,9))<=F(8,9) for t in a)
        basev=sum(sum(row) for row in K)
        for k in comps(m,m):
            d=[x-1 for x in k]
            v=sum(k[i]*k[j]*K[i][j] for i in range(m) for j in range(m))
            norm=sum(x*x for x in d)
            assert 18*(v-basev)>=den*norm
            assert (v==basev)==(not any(d))
            cases+=1
    return cases,inverse_checks

def proper(m):
    for c in product(range(4),repeat=m):
        if all(c[j]!=c[j+1] for j in range(m-1)):yield c

def check_anchor():
    rho=F(-1,3);checks=0
    # Check group correlations at a uniquely labelled endpoint for every ternary
    # word on positions 1..m-1 (0=gap, 1,2=repeated groups).
    for m in range(2,8):
        cs=list(proper(m));den=len(cs)//4
        # exact anchor-colour 0 marginal at each position
        probs=[F(sum(c[0]==0 and c[i]==0 for c in cs),den) for i in range(m)]
        for w in product(range(3),repeat=m-1):
            for g in (1,2):
                d=[int(x==g) for x in w]
                h=sum(d)
                left=sum(probs[i+1]*v for i,v in enumerate(d))
                assert left==F(h,4)+F(3,4)*sum(v*rho**(i+1) for i,v in enumerate(d))
                checks+=1
    return checks

if __name__=='__main__':
    print('PASS digit arrays, nontrivial normalizations, neutral-only:',*check_digits())
    print('PASS uniform variance compositions, inverse matrix entries:',*check_variance())
    print('PASS repeated group anchor correlations:',check_anchor())

def check_palindromes():
    ncases=0
    for m in range(1,11):
        h=(m+1)//2
        def pal(a):return a+a[:m//2][::-1]
        tar={(sum(pal(a)),base(pal(a))):pal(a) for a in product(range(3),repeat=h)}
        for a in product(range(5),repeat=h):
            k=pal(a);d,dr,ne=normalize(k)
            if (sum(k),base(k)) in tar:assert k==tar[sum(k),base(k)]
            ncases+=1
    return ncases

def check_shell_orientation():
    # Full multigroup covariance signatures for sparse words over {gap,A,B}.
    # Fixed symmetric shells and exact covariance must determine orientation.
    checks=0; weighted_checks=0
    for m in range(2,10):
        K=[[(-1)**abs(i-j)*3**(m-1-abs(i-j)) for j in range(m)] for i in range(m)]
        def signature(A,B):
            sh=tuple((A[i]+A[-1-i],B[i]+B[-1-i]) for i in range((m+1)//2))
            gram=tuple(sum(X[i]*Y[j]*K[i][j] for i in range(m) for j in range(m)) for X,Y in ((A,A),(A,B),(B,B)))
            return sh,gram
        tar={}
        for w in product(range(3),repeat=m):
            A=tuple(int(x==1) for x in w);B=tuple(int(x==2) for x in w)
            sig=signature(A,B)
            if sig in tar:assert w==tar[sig] or w[::-1]==tar[sig]
            else:tar[sig]=w
            checks+=1
        # All competing allocations of each known shell, including merging two
        # different group units on one site or doubling a single group unit.
        if m<=6:
            for w in product(range(3),repeat=m):
                if w>w[::-1]:continue
                A=tuple(int(x==1) for x in w);B=tuple(int(x==2) for x in w)
                sig=signature(A,B)
                choices=[]
                for i in range(m//2):
                    a=A[i]+A[-1-i];b=B[i]+B[-1-i]
                    choices.append([(x,y,a-x,b-y) for x in range(a+1) for y in range(b+1)])
                for alloc in product(*choices):
                    X=list(A);Y=list(B)
                    for i,(a,b,c,d) in enumerate(alloc):X[i],Y[i],X[-1-i],Y[-1-i]=a,b,c,d
                    if signature(X,Y)==sig:
                        assert (tuple(X),tuple(Y)) in ((A,B),(A[::-1],B[::-1]))
                    weighted_checks+=1
    return checks,weighted_checks

def check_equal_endpoints():
    rho=F(-1,3);checks=0
    for m in range(3,9):
        cs=[c for c in proper(m) if c[0]==c[-1]==0]
        assert cs
        for i in range(m):
            actual=F(sum(2*c[i]-3 for c in cs),2*len(cs))
            expected=F(-3,2)*(rho**i+rho**(m-1-i)+2*rho**(m-1))/(1+3*rho**(m-1))
            assert actual==expected
            checks+=1
    return checks

if __name__=='__main__':
    print('PASS palindromic digit arrays:',check_palindromes())
    print('PASS sparse group word covariance signatures, competing shell allocations:',*check_shell_orientation())
    print('PASS equal-endpoint bridge expectations:',check_equal_endpoints())

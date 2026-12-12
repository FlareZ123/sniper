"""Finite arithmetic certificate for noncyclic residual 3-primary BGGH.
Requires primary3_cyclic_agent41.py alongside this file (pinned companion).
All combinatorial and theorem bridges in primary3-noncyclic-agent41.md.
"""
from collections import Counter
from math import isqrt
from primary3_cyclic_agent41 import F,T,A,Q,orders,rows,zbound,word_ball

def cases(M,m):
    k=isqrt(M)
    ss={(m//2,0),((m+1)//2,0)}
    if m>=2*k-1:ss|={(k-1,0),(k,0)}
    if m==2*k:ss|={(k-1,1),(k,1),(k+1,1)}
    if m==2*k+1:ss.add((k+1,0))
    return sorted(ss)

def cap(M,N,m):
    # The strengthened N=9 cap for M=243 is by the local pairing lemma.
    return min(A(M,N,m),(N-1)//2,3 if M==243 and N==9 else M)

def bcap(M,N,m):
    # B is antisymmetric in G/J, with aperiodic support and x in J.
    return min((N-1)//2,cap(M,3*N,m)-1,isqrt(4*N-5)-1)

def triangle_non3(M,m,s,stats):
    for h in orders(M):
        if h==3:amin=1;hbound=2
        elif h==9:amin=3;hbound=7
        else:amin=(h//2).bit_length();hbound=(h+1)//2
        if amin>cap(M,h,m):continue
        for N in orders(M):
            if N<h or N==3 or N==M//3:continue
            for a in range(amin,cap(M,N,m)+1):
                z=zbound(M,N,s,a,h==3)
                credit=max((N//h)*hbound,F(a),7 if N==9 and a>=3 else 0)
                assert z>=M//N or credit*z>=T(s)+1,(M,m,s,h,N,a,z,credit)
                stats['triangle lifts']+=1

def triangle_line(M,m,s,stats):
    if A(M,3,m)==0:return
    c=s-1;target=(T(s)+2)//2;U=M//3
    assert 2*F(c)+F(c-2)>=T(s)+1
    word_ball(M,c,target,stats)
    for n in orders(U):
        amax=bcap(M,n,m)
        for ell in range(3,U//n+1,2):
            q=(ell-1)//2
            if not q*n<c<=q*n+amax:continue
            for a in range(c-q*n,amax+1):
                stats['nonfaithful line profiles']+=1
                for NN in orders(U):
                    if NN<n:continue
                    aa=a if NN==n else bcap(M,NN,m)
                    # At least one outside bin since B generates G/J.
                    # Its interior counts 1..d_i-1 (d_i>=n-a+1)
                    # produce >=min(3,n-a) values in the proper lift quotient.
                    z=max(1,Q(c-aa,NN)-2,min(3,n-a))
                    # In this full-triple profile the antisymmetric 4-set D
                    # has aperiodic support >=8 (any antisymmetric triple
                    # has >=7; the fourth adds >=1). Restricted doubling
                    # of R followed by R gives >=3|R|-4.
                    if NN==n and n==3 and c==3*q+1 and q==4:
                        z=max(z,3*8-4)
                    assert z>=U//NN or NN*z+1>=target,(M,m,s,n,q,a,NN,aa,z,target)
                    stats['nonfaithful line lifts']+=1

def endpoint_faith(M,m,s,stats):
    for N in orders(M):
        for ell in range(3,M//N+1,2):
            if (ell-1)*N>=2*s:continue
            lim=cap(M,N,m)+(ell-1)*N//3+1
            if M>=729 and N>=9:lim=min(lim,cap(M,N,m)+(ell-1)*N//9+7)
            assert lim<s,(M,m,s,N,ell,lim)
            stats['endpoint faithfulness']+=1

def project(M,m,H,s):
    v=M//H
    for N in orders(M):
        if N<H:continue
        z=M//N if N==M//3 else min(M//N,zbound(M,N,s,cap(M,N,m),False))
        v=min(v,N//H*z)
    return v

def main():
    stats=Counter()
    for M,m in rows():
        if M<243:continue
        k=isqrt(M);stats['cardinality rows']+=1
        # All rank >=3 at M243, and rank >=4 at M729, impossible.
        rank=2 if M==243 else 3
        assert 3**(rank+1)*(m*m-M)>M*(m-1)
        # Pair direction classes in G/3G. Index-three H has 3^(r-1)
        # outside directions. Balanced split, plus deletion budget.
        out=m-A(M,M//3,m)
        need=2 if m<=2*k-2 else (3 if m<=2*k else 4)
        assert (out-3**(rank-1)+1)//2>=need
        if m==2*k:
            # Imbalanced split: at most two cross-class forced pairs,
            # two reserved elements; up to two deletions.
            assert M==243 and (out-3**(rank-1)-4+1)//2>=4
        stats['split rank / occupancy rows']+=1
        for s,d in cases(M,m):
            if s<=k-1:
                assert 2*s*s+3*s<=2*M+5 and 2*(T(s)+1)<=M
                triangle_non3(M,m,s,stats);triangle_line(M,m,s,stats)
                stats['strong triangle rows']+=1
            else:
                assert s in (k,k+1)
                endpoint_faith(M,m,s,stats)
                if s==k:assert 2*(T(k-1)+1)>=s*(s-3)
                else:
                    assert M>=k*k+k+1
                    assert 2*min(T(k),M-(T(s)-2))>=s*(s-3)
                stats['weak endpoint rows']+=1
        target=min(F(m),M)
        if m<=2*k-2:
            assert T(m//2)+T((m+1)//2)+1>=target
        elif m==2*k-1:
            bound=T(k-1)+T(k)
            if bound<target:
                assert (M,m)==(243,29) and bound==target-1
                for H in orders(M):
                    assert project(M,m,H,k-1)+project(M,m,H,k)>=M//H+2
                    stats['critical overlaps']+=1
                assert T(k-1)+1+T(k)!=M
        elif m==2*k:
            assert (M,m)==(243,30)
            assert 2*T(k)-1==target-2 and (target-1)%2==0
            assert T(k-1)+T(k+1)-1==target-1
            for H in orders(M):
                assert 2*project(M,m,H,k)>=M//H+2
                assert project(M,m,H,k-1)+project(M,m,H,k+1)>=M//H+2
                stats['critical overlaps']+=2
            assert 2*T(k)!=M and T(k-1)+T(k+1)!=M
        else:
            assert m==2*k+1 and T(k)+T(k+1)-2>=target
    print(dict(stats));print('PASS: all noncyclic residual 3-primary cardinalities excluded')

if __name__=='__main__':main()

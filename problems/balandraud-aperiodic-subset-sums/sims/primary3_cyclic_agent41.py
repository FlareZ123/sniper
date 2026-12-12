"""Finite arithmetic/census certificate for cyclic 3-primary BGGH closure.
Run Python 3 (stdlib only), assertions enabled. See companion manuscript.
The A100 structural lemmas (line injection and E9 cap) are mathematical inputs.
"""
from math import isqrt
from itertools import combinations
from collections import Counter

F=lambda m:1+(max(0,m)+1)**2//4
T=lambda s:s*(s+1)//2

def Q(c,L):
    q,r=divmod(max(0,c),L)
    return 1+(L-r)*(F(q)-1)+r*(F(q+1)-1)

def A(M,N,m):return isqrt(4*min(N-1,(F(m)-1)//(M//N))-1)-1

def orders(M):
    N=3
    while N<M:
        yield N
        N*=3

def rows():
    for M in (81,243,729):
        for m in range(1,2*isqrt(M)+3):
            if 2*F(m)>M+1 and F(m-1)<M:yield M,m

def cap(M,N,m,d=0):
    a=A(M,N,m)
    return min(a,(a+1)//2+d,(N-1)//2)

def sizes(M,m):
    k=isqrt(M);ss={(m//2,0),((m+1)//2,0)}
    if m>=2*k-1:ss|={(k-1,0),(k,0)}
    if m==2*k:ss|={(k-1,1),(k,1),(k+1,1)}
    if m==2*k+1:ss.add((k+1,0))
    return ss

def zbound(M,N,s,a,occupied):
    c=max(0,s-a);best=c+1
    for J,B in [(3,0 if occupied else 1),(9,7)]:
        if J>N or (J==9 and M<729):continue
        e=min(c,B)
        best=max(best,Q(c,N//J+B),Q(c-e,N//J)+e)
    return best

def census(N,s):
    mask=(1<<N)-1;total=0;mini=N
    for B in combinations(range(1,(N+1)//2),s):
        a=1
        for x in B:a|=((a<<x)|(a>>(N-x)))&mask
        if a==((a<<(N//3))|(a>>(2*N//3)))&mask:continue
        total+=1;mini=min(mini,a.bit_count())
    return total,mini

def triangle_non3(M,m,s,d,stats):
    for h in orders(M):
        if h==3:amin=1;hbound=2
        elif h==9:amin=3;hbound=7
        else:amin=(h//2).bit_length();hbound=(h+1)//2
        if amin>cap(M,h,m,d):continue
        for N in orders(M):
            if N<h or N==3 or N==M//3:continue
            for a in range(amin,cap(M,N,m,d)+1):
                z=zbound(M,N,s,a,h==3)
                credit=max((N//h)*hbound,F(a),7 if N==9 and a>=3 else 0)
                assert z>=M//N or credit*z>=T(s)+1,(M,m,s,d,h,N,a,z,credit)
                stats['triangle lifts']+=1

def word_ball(M,c,target,stats):
    U=M//3
    for y in range(F(c),target):
        b=min(y,U-y);alpha=y-F(c-1)
        upper=sum(min(2*c,U-1-2*c*(j-1))*min(j*alpha,b)
                  for j in range(1,(U-1+2*c-1)//(2*c)+1))
        assert b*(U-b)>upper,(M,c,y,upper)
        stats['faithful line sizes']+=1

def triangle_line(M,m,s,d,stats):
    if A(M,3,m)==0:return
    c=s-1;target=(T(s)+2)//2
    assert 2*F(c)+F(c-2)>=T(s)+1
    if M==81:
        assert c in (6,7) and (c==7 or 22>=target)
        return
    word_ball(M,c,target,stats)
    U=M//3
    for n in orders(U):
        amax=min((n-1)//2,cap(M,3*n,m,d)-1)
        for ell in range(3,U//n+1,2):
            q=(ell-1)//2
            if not q*n<c<=q*n+amax:continue
            for a in range(c-q*n,amax+1):
                stats['nonfaithful line profiles']+=1
                for NN in orders(U):
                    if NN<n:continue
                    aa=a if NN==n else min(cap(M,3*NN,m,d)-1,(NN-1)//2)
                    z=max(1,Q(c-aa,NN)-2)
                    # If n=3,a=1 and q=4, every nonorigin bin is full;
                    # exact anti-symmetric census in C27 gives |Sigma(D)|>=10.
                    if NN==n and n==3 and c==3*q+1 and q==4:
                        assert U//n==27
                        z=max(z,3*(10-1)-1)
                    assert z>=U//NN or NN*z+1>=target,(M,m,s,d,n,q,a,NN,aa,z)
                    stats['nonfaithful line lifts']+=1

def endpoint_faith(M,m,s,d,stats):
    for N in orders(M):
        for ell in range(3,M//N+1,2):
            if (ell-1)*N>=2*s:continue
            lim=cap(M,N,m,d)+(ell-1)*N//3+1
            if M>=729 and N>=9:lim=min(lim,cap(M,N,m,d)+(ell-1)*N//9+7)
            assert lim<s,(M,m,s,d,N,ell,lim)
            stats['endpoint faithfulness']+=1

def project(M,m,H,s,d):
    v=M//H
    for N in orders(M):
        if N<H:continue
        z=M//N if N==M//3 else min(M//N,zbound(M,N,s,cap(M,N,m,d),False))
        v=min(v,N//H*z)
    return v

def main():
    stats=Counter()
    assert census(9,3)==(4,7)
    assert census(27,4)==(714,10)
    assert census(27,6)==(366,22)
    assert census(27,7)==(0,27)
    print('cyclic anti-symmetric censuses PASS: C9 size3; C27 sizes4,6,7')
    for M,m in rows():
        stats['cardinality rows']+=1;k=isqrt(M)
        for s,d in sizes(M,m):
            assert s-cap(M,M//3,m,d)>=2
            if s<=k-1:
                assert 2*s*s+3*s<=2*M+5 and 2*(T(s)+1)<=M
                triangle_non3(M,m,s,d,stats);triangle_line(M,m,s,d,stats)
                stats['strong triangle rows']+=1
            else:
                assert s in (k,k+1)
                endpoint_faith(M,m,s,d,stats)
                if s==k:
                    assert T(k-1)+1>=s*(s-3)//2
                else:
                    assert M>=k*k+k+1
                    assert min(T(k),M-(T(s)-2))*2>=s*(s-3)
                stats['weak endpoint rows']+=1
        target=min(F(m),M)
        if m<=2*k-2:
            assert T(m//2)+T((m+1)//2)+1>=target
        elif m==2*k-1:
            bound=T(k-1)+T(k)
            if bound<target:
                assert (M,m)==(243,29) and bound==target-1
                for H in orders(M):
                    assert project(M,m,H,k-1,0)+project(M,m,H,k,0)>=M//H+2
                    stats['critical overlaps']+=1
                assert T(k-1)+1+T(k)!=M
        elif m==2*k:
            assert (M,m)==(243,30)
            assert 2*T(k)-1==target-2 and (target-1)%2==0
            assert T(k-1)+T(k+1)-1==target-1
            for H in orders(M):
                assert 2*project(M,m,H,k,0)>=M//H+2
                assert project(M,m,H,k-1,0)+project(M,m,H,k+1,1)>=M//H+2
                stats['critical overlaps']+=2
            assert 2*T(k)!=M and T(k-1)+T(k+1)!=M
        else:
            assert m==2*k+1 and T(k)+T(k+1)-2>=target
    print(dict(stats));print('PASS: all cyclic 3-primary residual cardinalities excluded')

if __name__=='__main__':main()

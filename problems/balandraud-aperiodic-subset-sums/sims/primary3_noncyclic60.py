#!/usr/bin/env python3
"""Exact scalar and small-group certificate for noncyclic ternary-primary BGGH.
Mathematical inputs: A11/A100/A4/A53 and the cited addition theorems.
No imported repository checker; Python 3 standard library only.
"""
from collections import Counter
from fractions import Fraction
from itertools import product, combinations
from math import comb, isqrt


def F(m):
    return 1+(max(0,m)+1)**2//4

def T(s):
    return s*(s+1)//2

def Q(c,L):
    t,r=divmod(max(c,0),L)
    return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1)

def A(M,N,m):
    return isqrt(4*min(N-1,(F(m)-1)//(M//N))-1)-1

def orders(M):
    N=3
    while N<M:
        yield N
        N*=3

def rows(M):
    return [m for m in range(1,isqrt(4*M-1)+1)
            if 2*F(m)>M+1 and F(m-1)<M]

def discrepancy(M):
    return 5 if M==243 else 12

def cap(M,N,m,d=0):
    a=A(M,N,m)
    return min(a,(a+discrepancy(M))//2+d,(N-1)//2,
               3 if N==9 else a)

def sizes(M,m):
    k=isqrt(M)
    ss={(m//2,0),((m+1)//2,0)}
    if m>=2*k-1:
        ss|={(k-1,0),(k,0)}
    if m==2*k:
        ss|={(k-1,1),(k,1),(k+1,1)}
    if m==2*k+1:
        ss.add((k+1,0))
    return sorted(ss)

def group(mods):
    xs=list(product(*[range(n) for n in mods]));idx={v:i for i,v in enumerate(xs)}
    add=[[idx[tuple((a+b)%n for a,b,n in zip(x,y,mods))] for y in xs] for x in xs]
    neg=[idx[tuple(-a%n for a,n in zip(x,mods))] for x in xs]
    return xs,add,neg

def subgroup_counts(mods):
    # Closure under adjoining one element. Coset representatives suffice;
    # every finite subgroup has a finite generating sequence.
    xs,add,_=group(mods);M=len(xs)
    seen={frozenset([0])};queue=[frozenset([0])]
    for H in queue:
        uncovered=set(range(M))-H
        while uncovered:
            x=min(uncovered);uncovered-={add[x][h] for h in H}
            P=set(H);y=x
            while y not in H:
                P.update(add[y][h] for h in H)
                y=add[x][y]
            P=frozenset(P)
            if P not in seen:
                seen.add(P);queue.append(P)
    assert frozenset(range(M)) in seen
    return Counter(len(H) for H in seen if 1<len(H)<M)

def tail(r,a,d):
    k=r//2
    return Fraction(sum(comb(a,x)*comb(r-a,k-x)
                        for x in range(max(0,k-r+a),min(a,k)+1)
                        if abs(2*x-a)>d),comb(r,k))

def split_checks(stats):
    cases=[((81,3),{3:4,9:4,27:4,81:4}),
           ((243,3),{3:4,9:4,27:4,81:4,243:4}),
           ((81,9),{3:4,9:13,27:13,81:13,243:4}),
           ((81,3,3),{3:13,9:22,27:22,81:22,243:13})]
    for mods,expected in cases:
        cnt=subgroup_counts(mods);assert cnt==expected,(mods,cnt)
        M=1
        for n in mods:M*=n
        worst=Fraction(0);arg=None
        for m in rows(M):
            # r is the number of unpaired singletons; m-r is even.
            for r in range(m%2,m+1,2):
                bound=sum(k*max(tail(r,a,discrepancy(M))
                                for a in range(min(r,A(M,N,m))+1))
                          for N,k in cnt.items())
                assert bound<1,(mods,m,r,bound)
                stats['split union bounds']+=1
                if bound>worst:worst,arg=bound,(m,r)
        print('split',mods,'subgroups',dict(sorted(cnt.items())),
              'worst',worst,'at',arg)

def census(mods,s):
    xs,add,neg=group(mods);M=len(xs)
    anti=[x for x in range(1,M) if x<neg[x]]
    order3=[x for x in anti if add[add[x][x]][x]==0]
    total=0;mini=M
    for B in combinations(anti,s):
        Y={0}
        for x in B:Y|={add[x][y] for y in Y}
        if any(all(add[x][y] in Y for y in Y) for x in order3):continue
        total+=1;mini=min(mini,len(Y))
    return total,mini

def zbound(M,N,s,a,occupied):
    c=max(0,s-a);best=c+1
    for J,B in [(3,0 if occupied else 1),(9,7)]:
        if J>N or (J==9 and M<729):continue
        e=min(c,B)
        best=max(best,Q(c,N//J+B),Q(c-e,N//J)+e)
    return best

def non3(M,m,s,d,stats):
    for h in orders(M):
        if h==3:amin,hbound=1,2
        elif h==9:amin,hbound=3,7
        else:amin,hbound=(h//2).bit_length(),(h+1)//2
        if amin>cap(M,h,m,d):continue
        for N in orders(M):
            if N<h or N==3 or N==M//3:continue
            for a in range(amin,cap(M,N,m,d)+1):
                z=zbound(M,N,s,a,h==3)
                credit=max(N//h*hbound,F(a),7 if N==9 and a>=3 else 0)
                assert z>=M//N or credit*z>=T(s)+1,(M,m,s,d,h,N,a,z,credit)
                stats['nonline triangle lifts']+=1

def line(M,m,s,d,stats):
    if A(M,3,m)==0:return
    U=M//3;c=s-1;target=(T(s)+2)//2
    assert 2*F(c)+F(c-2)>=T(s)+1
    for y in range(F(c),target):
        b=min(y,U-y);alpha=y-F(c-1)
        upper=sum(min(2*c,U-1-2*c*(j-1))*min(j*alpha,b)
                  for j in range(1,(U-1+2*c-1)//(2*c)+1))
        assert b*(U-b)>upper,(M,m,s,d,y,upper)
        stats['faithful line sizes']+=1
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
                    if NN==n and n==3 and c==3*q+1 and q==4:
                        # Every order-27 type has aperiodic antisymmetric 4-set
                        # support at least 8; here the three layers coincide.
                        assert U//n==27
                        z=max(z,3*(8-1)-1)
                    assert z>=U//NN or NN*z+1>=target,(M,m,s,d,n,q,a,NN,aa,z,target)
                    stats['nonfaithful line lifts']+=1

def endpoint_faith(M,m,s,d,stats):
    for N in orders(M):
        for ell in range(3,M//N+1,2):
            if (ell-1)*N>=2*s:continue
            lim=cap(M,N,m,d)+(ell-1)*N//3+1
            if M>=729 and N>=9:
                lim=min(lim,cap(M,N,m,d)+(ell-1)*N//9+7)
            assert lim<s,(M,m,s,d,N,ell,lim)
            stats['endpoint faithfulness']+=1

def project(M,m,H,s,d):
    return min([M//H]+[N//H*(M//N if N==M//3 else min(M//N,zbound(M,N,s,cap(M,N,m,d),False)))
                       for N in orders(M) if N>=H])

def triangle_checks(stats):
    for M in (243,729):
        k=isqrt(M)
        for m in rows(M):
            stats['cardinality rows']+=1
            for s,d in sizes(M,m):
                assert s-cap(M,M//3,m,d)>=2,(M,m,s,d)
                stats['saturation rows']+=1
                if s<=k-1:
                    assert 2*s*s+3*s<=2*M+5 and 2*(T(s)+1)<=M
                    assert 2*F(s-1)+F(s-3)>=T(s)+1
                    non3(M,m,s,d,stats);line(M,m,s,d,stats)
                    stats['strong triangle rows']+=1
                else:
                    assert s in (k,k+1)
                    endpoint_faith(M,m,s,d,stats)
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

def main():
    stats=Counter();split_checks(stats)
    for mods,expected in [((9,),(4,7)),((3,3),(4,7))]:
        assert census(mods,3)==expected
    for mods,expected in [((27,),(714,10)),((9,3),(712,8)),((3,3,3),(715,8))]:
        assert census(mods,4)==expected
    assert census((9,),4)==(0,9)
    print('all order-9/27 antisymmetric small censuses PASS')
    triangle_checks(stats)
    print(dict(stats));print('PASS: all noncyclic 3-primary residual groups excluded')

if __name__=='__main__':main()

#!/usr/bin/env python3
"""Integer replay of dense/transition comb covers. Floats choose parameters only;
all group sums, used radii and tooth cover obligations are checked as integers.
Finite greedy-packing failures are reported, not suppressed.
"""
from collections import defaultdict
from fractions import Fraction
from math import ceil, floor, sqrt
from argparse import ArgumentParser


def equal_groups(L, n, A):
    """Disjoint subsets of first L odds, all of sum A (multiple of 4)."""
    assert 0 < n and L >= 2*n and A % 4 == 0 and A >= 4*n and n*A <= L*L
    if A <= 2*L:
        return [[i, A//2-1-i] for i in range(n)]
    if A >= 4*L:
        G = equal_groups(L-2*n, n, A-4*(L-n))
        return [g+[L-2*n+i,L-1-i] for i,g in enumerate(G)]
    p = min(n,L-A//4)
    G = [[L-2*(L-A//4)+i,L-1-i] for i in range(p)]
    if p<n:
        G += equal_groups(L-2*p,n-p,A)
    return G


def pair_groups(start, targets):
    """Pairs of consecutive 2b radii starting at start, varying target sums.
    Uses cyclic shifts on disjoint contiguous blocks. Returns None on a finite
    bucket-packing failure; the asymptotic proof establishes eventual success.
    """
    b = len(targets)
    if not b:
        return []
    base=4*(start+b)
    d=[(w-base+1)//2 for w in targets]
    if sum(d)>0:
        return None
    if max(d)<=0:
        return [[start+i,start+2*b-1-i] for i in range(b)]
    # Upward rounding consumes at most half the available slack.
    step=max(1,-sum(d)//(2*b))
    buckets=defaultdict(list)
    for i,x in enumerate(d):
        buckets[-((-x)//step)*step].append(i)
    if sum(x*len(v) for x,v in buckets.items())>0:
        return None
    groups=[None]*b
    off=0
    for D in sorted((x for x in buckets if x>0), reverse=True):
        while buckets[D]:
            neg=[-x for x,v in buckets.items() if x<0 and len(v)>=D]
            if not neg:
                return None
            E=max(neg,key=lambda e:e*len(buckets[-e]))
            for k in range(D+E):
                j=(k-D)%(D+E)
                disp=k-j
                if disp<0:
                    idx=buckets[-E].pop()
                elif buckets[D]:
                    idx=buckets[D].pop()
                else:
                    fill=next((x for x,v in buckets.items() if x<=0 and v),None)
                    if fill is None:
                        return None
                    idx=buckets[fill].pop()
                assert groups[idx] is None
                groups[idx]=[start+off+k,start+2*b-1-off-j]
            off+=D+E
    for x,v in buckets.items():
        assert x<=0 or not v
        for idx in v:
            groups[idx]=[start+off,start+2*b-1-off]
            off+=1
    assert off==b and all(groups)
    assert all(sum(2*r+1 for r in g)>=w for g,w in zip(groups,targets))
    return groups


def high_dense(L, targets):
    n=len(targets)
    assert L>=4*n and n>0
    residual=L-2*n
    A=4*(residual*residual//(4*n))
    G=equal_groups(residual,n,A)
    P=pair_groups(residual,[w-A for w in targets])
    return None if P is None else [g+p for g,p in zip(G,P)]


def dense_groups(L, targets):
    n=len(targets)
    assert L>=2*n and n>0
    if L>=4*n:
        return high_dense(L,targets)
    p=(4*n*L-L*L+4*n-1)//(4*n)
    assert 0<p<=n
    z=n-p
    R=L-2*p
    assert R>=4*z
    # Balanced cyclic window, or exploit small groups by assigning low demands.
    # Try all three deterministic selections; success is checked independently.
    order=sorted(range(n),key=targets.__getitem__)
    choices=[]
    if p==n:
        choices=[order]
    else:
        choices=[order[:p],order[z:]]
        goal=Fraction(p*sum(targets),n)
        cur=sum(targets[:p]);best=(abs(cur-goal),0)
        for i in range(1,n):
            cur+=targets[(i+p-1)%n]-targets[i-1]
            best=min(best,(abs(cur-goal),i))
        choices.append([(best[1]+i)%n for i in range(p)])
    for I in choices:
        Iset=set(I);J=[i for i in range(n) if i not in Iset]
        P=pair_groups(R,[targets[i] for i in I])
        if P is None:
            continue
        if z:
            A=4*(R*R//(4*z))
            Q=equal_groups(R,z,A) if max(targets[i] for i in J)<=A else high_dense(R,[targets[i] for i in J])
            if Q is None:
                continue
        else:
            Q=[]
        G=[None]*n
        for i,g in zip(I,P):G[i]=g
        for i,g in zip(J,Q):G[i]=g
        return G
    return None


def cone_costs(n,k):
    x=max(k-1,(n+k*k-2*k+2*k-1)//(2*k))
    lengths=[2*(x-i)+1 for i in range(k)]
    trim=sum(lengths)-n
    for i in reversed(range(k)):
        d=min(trim,lengths[i]-1);lengths[i]-=d;trim-=d
    assert trim==0 and sum(lengths)==n
    roots=[];pos=0
    for length in lengths:
        roots.append(pos+(length-1)//2);pos+=length
    C=[10*n]*n
    for i,p in enumerate(roots):C[p]=min(C[p],i)
    for i in range(1,n):C[i]=min(C[i],C[i-1]+1)
    for i in reversed(range(n-1)):C[i]=min(C[i],C[i+1]+1)
    assert max(C)<=x and min(C)==0
    assert sum(C)<=k*(x*x+x)-sum(i*i for i in range(k))
    return C,roots


def cover(n,t,epsilon):
    assert t>=n and n>1
    lam=max(2,t/n)
    alpha=1/(sqrt(2*lam+1)+sqrt(2*lam))
    f=1/(4*alpha)+alpha/2-alpha**3/12
    k=max(1,floor(alpha*sqrt(n)))
    C,roots=cone_costs(n,k)
    L=t-k
    tau=ceil((f+epsilon)*sqrt(n))
    if L>=2*n:
        m=t+L*L//n-tau
        targets=[m-t+c for c in C]
        G=dense_groups(L,targets)
    else:
        b=L-n;p=n-b
        assert 0<b<n
        m=t+4*b-tau
        targets=[m-t+c for c in C]
        I=sorted(range(n),key=C.__getitem__)
        P=pair_groups(0,[targets[i] for i in I[p:]])
        if P is None:
            G=None
        else:
            G=[None]*n
            for j,i in enumerate(I[:p]):G[i]=[2*b+j]
            for i,g in zip(I[p:],P):G[i]=g
    if G is None:
        return None
    # Check every radius assignment and every exact integer interval obligation.
    used=bytearray(L)
    for j,g in enumerate(G):
        assert g and t-C[j]>0
        for r in g:
            assert 0<=r<L and not used[r]
            used[r]=1
        assert t-C[j]+sum(2*r+1 for r in g)>=m
    assert all(0<=p<n for p in roots)
    # Prefix certificate: compute distances to actual spine fires independently
    # by interval sweeps, not using the selected cone assignment.
    v=[-10*n]*n
    for i,p in enumerate(roots):v[p]=max(v[p],t-i)
    for j in range(1,n):v[j]=max(v[j],v[j-1]-1)
    for j in reversed(range(n-1)):v[j]=max(v[j],v[j+1]-1)
    assert all(v[j]==t-C[j] for j in range(n))
    F=Fraction(5*t-4*n) if t<=2*n else Fraction(t*t,n)+t
    return m,float(F-m)/sqrt(n),k,used.count(0)


def original():
    """Independent tiny recurrence and distinct base exact odd partition."""
    for k in range(101):
        t=9+8*k;m=(t*t+2*t-3)//4
        G=[[13,3],[15],[9,7],[11,5,1]]
        for w in range(17,2*t-2,16):
            for i in range(4):G[i]+=[w+2*i,w+14-2*i]
        assert sorted(sum(G,[]))==list(range(1,2*t-2,2))
        assert [t-abs(i-1)+sum(g) for i,g in enumerate(G)]==[m]*4
        for v in (t,t+1):
            mins=[]
            for s in range(4):
                a=sorted(v-abs(i-s) for i in range(4))
                for w in range(2*v-3,0,-2):a=sorted([a[0]+w]+a[1:])
                mins.append(a[0])
            assert max(mins)<m if v==t else min(mins)>=m
        assert (t-1)**2+2*(t-1)+1<4*m
    return 101


if __name__=='__main__':
    print('original family exact checks:',original())
    p=ArgumentParser();p.add_argument('--n',type=int,default=20000);p.add_argument('--epsilon',type=float,default=.5);a=p.parse_args()
    n=a.n
    tests=[2*n-int(sqrt(n)),2*n,2*n+int(sqrt(n)),2*n+int(n**.8),5*n//2,3*n,4*n-int(n**.8),4*n,4*n+int(sqrt(n)),5*n,8*n]
    ok=0
    for t in tests:
        ans=cover(n,t,a.epsilon)
        print(n,t,ans if ans else 'finite pairing failed',flush=True)
        ok+=ans is not None
    print('exact integer covers:',ok,'/',len(tests))

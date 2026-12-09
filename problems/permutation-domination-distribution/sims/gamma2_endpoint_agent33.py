"""Sharp cross-cover endpoint budget, exact color-word optimizer and diagnostics.
Usage: python gamma2_endpoint_agent33.py [brute_order=7] [max_cap=4]
Standalone standard library; literal graph domination is independently checked.
"""
from itertools import permutations, product, groupby
from functools import lru_cache
from math import isqrt
import sys


def front(total, s, L):
    """Lexicographically largest s positive parts <= L with given total."""
    assert s <= total <= s*L
    a = []
    for i in range(s):
        x = min(L, total-(s-i-1))
        a.append(x)
        total -= x
    assert total == 0
    return tuple(a)


def inversion_cost(a, b):
    """Internal B lengths a_j, H lengths b_i; cost sum_{i<=j} b_i*a_j."""
    pref = ans = 0
    for x,y in zip(a,b):
        pref += y
        ans += pref*x
    return ans


@lru_cache(None)
def endpoint_budget(e, L):
    """Return exact optimal endpoint word length and a maximizing run witness."""
    assert e >= 0 and L >= 1
    best = (2*L, (L,), (L,))
    # s = number of internal B (or H) runs; baseline s(s+1)/2 <= e.
    for s in range(1, (isqrt(1+8*e)-1)//2+1):
        for A in range(s, min(s*L,e)+1):
            a = front(A,s,L)
            # Inversion cost monotone in B total, so binary search largest B.
            lo,hi = s,s*L
            if inversion_cost(a,front(lo,s,L)[::-1]) > e:
                continue
            while lo < hi:
                mid = (lo+hi+1)//2
                if inversion_cost(a,front(mid,s,L)[::-1]) <= e:
                    lo = mid
                else:
                    hi = mid-1
            B = lo
            b = front(B,s,L)[::-1]
            if 2*L+A+B > best[0]:
                best = (2*L+A+B, (L,)+a, b+(L,))
    return best


def simple_budget(e,L):
    w = (1+isqrt(1+8*e))//2
    return min(2*w*L, 2*L+e+(e>0))


def boundary(e):
    if e == 0:
        return 1
    h = (1+isqrt(1+4*e))//2
    return 2*h-(e<h*h)


def exponents(T):
    old=[]; new=[]
    for e in range(T):
        L=T-e
        h=(1+isqrt(1+4*e))//2; w=(1+isqrt(1+8*e))//2
        b=1 if e==0 else 2*h
        old.append(b+(b+2+2*w)*L)
        bb=boundary(e)
        new.append(bb+(bb+2)*L+endpoint_budget(e,L)[0])
    return max(old),max(new),new.index(max(new))


def literal_cross(pi,k):
    """Cross dominating pairs for threshold B labels <= k; positions zero-based."""
    n=len(pi); allv=(1<<n)-1
    nbr=[1<<i for i in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            if pi[i]>pi[j]:
                nbr[i]|=1<<j; nbr[j]|=1<<i
    e=0; F=[]
    for i in range(n):
        for j in range(i+1,n):
            if (pi[i]<=k)==(pi[j]<=k): continue
            if nbr[i]|nbr[j]!=allv: continue
            if pi[i]>pi[j]:e+=1
            else:F.append((i,j))
    return e,F


def depths(F):
    D={}
    for a,c in sorted(F,key=lambda I:I[1]-I[0]):
        D[a,c]=1+max((d for (b,f),d in D.items() if a<=b and f<=c),default=0)
    return D


def endpoint_word(D,L):
    P=[I for I,d in D.items() if d<=L]
    left={a for a,c in P}; right={c for a,c in P}
    assert not left&right
    return tuple(0 if x in left else 1 for x in sorted(left|right))


def word_inv(w):
    H=ans=0
    for x in w:
        if x:H+=1
        else:ans+=H
    return ans


def perm_from_runs(a,b):
    # Make each color decreasing; B labels are 1..k, H labels k+1..n.
    k=sum(a);lo=k;hi=k+sum(b);pi=[]
    for x,y in zip(a,b):
        pi.extend(range(lo,lo-x,-1));lo-=x
        pi.extend(range(hi,hi-y,-1));hi-=y
    assert lo==0 and hi==k
    return tuple(pi),k


def optimizer_diagnostics(max_e=15,max_L=6):
    checks=0
    for L in range(1,max_L+1):
        for e in range(max_e+1):
            M,a,b=endpoint_budget(e,L)
            assert M==sum(a)+sum(b)<=simple_budget(e,L)
            assert (M==2*L+e+1 if 1<=e<=L else True)
            assert M==2*L if e==0 else True
            pi,k=perm_from_runs(a,b)
            E,F=literal_cross(pi,k)
            w=endpoint_word(depths(F),L)
            assert E<=e and len(w)==M and word_inv(w)==E,(e,L,M,a,b,E,w)
            # Independent brute optimization of the internal run lengths.
            if L<=4 and e<=10:
                M0=2*L
                for s in range(1,(isqrt(1+8*e)-1)//2+1):
                    for aa in product(range(1,L+1),repeat=s):
                        for bb in product(range(1,L+1),repeat=s):
                            cost=sum(bb[i]*aa[j] for i in range(s) for j in range(i,s))
                            if cost<=e:M0=max(M0,2*L+sum(aa)+sum(bb))
                assert M==M0,(e,L,M,M0)
            checks+=1
    print('optimizer and sharp witness cases:',checks)


def graph_diagnostics(N=7,Lmax=4):
    ncases=checks=0
    for n in range(2,N+1):
        for pi in permutations(range(1,n+1)):
            for k in range(1,n):
                e,F=literal_cross(pi,k);D=depths(F);ncases+=1
                for L in range(1,Lmax+1):
                    w=endpoint_word(D,L)
                    if w:
                        assert w[0]==0 and w[-1]==1
                        assert max(sum(1 for _ in run) for _,run in groupby(w))<=L
                    assert word_inv(w)<=e
                    assert len(w)<=endpoint_budget(e,L)[0]<=simple_budget(e,L)
                    checks+=1
        print('literal order',n,'cumulative colored permutations',ncases,flush=True)
    print('PASS literal endpoint-cap checks:',checks)


if __name__=='__main__':
    args=list(map(int,sys.argv[1:]));N=args[0] if args else 7;L=args[1] if len(args)>1 else 4
    optimizer_diagnostics();graph_diagnostics(N,L)
    for T in (2,3,4,6,10,20,50,100):print('cap',T,'old/new/maximizer',exponents(T))

"""Exact rank-histogram constructor for A24's rank-separated reserve theorem.

Input types (A,B,m), m positive. Scalar feasibility and length hypotheses
are the analytic premises, not tested by floating-point approximation.
Actual output prefix-stock inequalities are additionally checked exactly
at every occupied rank and depth. Run as a script for exact diagnostics.
"""
from collections import Counter
from math import comb
from random import Random
from fractions import Fraction


def choose(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def count(profile):
    return sum(profile.values())


def weighted(profile):
    w = Counter()
    for (a, b), m in profile.items():
        if m:
            w[a+b] += m << a
    return +w


def stock(profile, base=None):
    """Necessary and sufficient exact Parikh-prefix feasibility.

    base(k,a) counts available length-k rank-a words in a fixed region
    which is a union of cylinders at an earlier depth. Check just ranks at
    which new leaves are demanded; unoccupied ranks propagate by Pascal.
    """
    if base is None:
        base = choose
    prior = []
    for (a,b), m in sorted(profile.items(), key=lambda item: (sum(item[0]),item[0])):
        if not m:
            continue
        k = a+b
        if min(a,b,m) < 0 or k == 0:
            return False
        available = base(k,a)
        for (c,d), n in prior:
            available -= n * choose(k-c-d,a-c)
        if m > available:
            return False
        prior.append(((a,b),m))
    return True


def outside(r,k,a):
    """Words whose first 2r letters have fewer than r a's."""
    assert k>=2*r
    return sum(choose(2*r,j)*choose(k-2*r,a-j) for j in range(r))


def add_prefix(profile, prefix):
    aa = prefix.count('a'); bb = len(prefix)-aa
    return Counter({(a+aa,b+bb):m for (a,b),m in profile.items()})


def shift_threshold(r,t,C):
    """ceil(C*r^(3t/(3t-1))) by exact integer comparisons."""
    power=3*t
    rhs=C**(power-1)*r**power
    lo=0; hi=C*r**2+1
    while lo+1<hi:
        mid=(lo+hi)//2
        if mid**(power-1)>=rhs:
            hi=mid
        else:
            lo=mid
    return hi


def min_gap(H,d,h,t):
    """Sufficient k-H for the even-head theorem (or H=0 global theorem)."""
    r=h+d+t
    C=1024 if H==0 else 1024*4**(d+1)
    return max(H-d+2*r,5*r,2*H*r,shift_threshold(r,t,C))


def pack_tail(profile,z='',t=1,N=None,require_threshold=True):
    """Return exact suffix histograms for the low, rare, balanced, marker lanes.

    The already fixed head has depth H=len(z), and both z and b^H are
    available. If H>0 all tail types must be mixed. If H=0 pure axes are
    allowed; the optional extra a^N is a weighted target, not a UD claim.
    The high reserve in z is all length-2r suffix prefixes of a-rank >=r.
    We check actual capacities even when the sufficient threshold is disabled.
    """
    assert all(min(a,b)>=0 and a+b>0 and m>0 for (a,b),m in profile.items())
    profile=Counter(profile)
    assert t>=1
    H=len(z);d=z.count('b');c=H-d
    assert H==0 or all(a>=1 and b>=1 for a,b in profile)
    n=count(profile);h=max(1,(max(1,n)-1).bit_length());r=h+d+t
    cutoff=H+t+r-1
    low=Counter(); balanced=Counter(); rare=Counter()
    original=weighted(profile)
    for (a,b),m in profile.items():
        k=a+b
        assert k>H
        if require_threshold:
            assert k-H>=min_gap(H,d,h,t)
        if a<=cutoff:
            low[k]+=m<<a
        elif b>=r-t+1:
            balanced[a,b]+=m
        else:
            rare[a,b]+=m
    low_suffix=Counter()
    for k,W in low.items():
        l=k-H;a=0
        while W:
            if W&1:
                assert 0<=a<=l
                low_suffix[a,l-a]+=1
            a+=1;W>>=1
    same=z=='b'*H
    assert count(low_suffix)<=n
    assert stock(low_suffix, (lambda k,a:outside(r,k,a)) if same else None)
    # Rare-b source types undergo the localized t-shift, in z. Their
    # suffix b-counts are <=r, so every length-2r suffix prefix is in reserve.
    rare_suffix=Counter()
    for (a,b),m in rare.items():
        l=a+b-H
        assert l>=2*r and l>=b+t
        rare_suffix[l-b-t,b+t]+=m<<(d+t)
    assert stock(rare_suffix)
    assert all(b<=r for a,b in rare_suffix)
    # Balanced output copies get distinct headers of r ab/ba pairs plus b.
    # The headers have r a's and r+1 b's; each header lies in reserve and
    # cannot occur as a prefix of any rare output with at most r b's.
    bal_suffix=Counter()
    for (a,b),m in balanced.items():
        l=a+b-H
        assert a-H-t>=r and b+t>=r+1
        bal_suffix[l-b-t,b+t]+=m<<(d+t)
    assert count(bal_suffix)<=1<<r
    assert stock(bal_suffix)
    # Marker in z: one all-a suffix and 2(2^d-1) one-b suffixes. All high
    # outputs contain a b; if d>0, mixed tail and t>=1 give at least two.
    mark_suffix=Counter()
    if N is not None:
        assert N>max((a+b for a,b in profile),default=H)
        u=N-H
        assert u>=2*r
        mark_suffix[u,0]=1
        if d:
            m=2*((1<<d)-1)
            assert u>=m
            mark_suffix[u-1,1]=m
        original[N]+=1<<N
    assert stock(rare_suffix+bal_suffix+mark_suffix)
    merged=add_prefix(low_suffix,'b'*H)+add_prefix(rare_suffix+bal_suffix+mark_suffix,z)
    assert weighted(merged)==original
    assert stock(merged)
    assert count(merged)<=n*(1<<(d+t))+(0 if N is None else (1<<(d+1))-1)
    return (low_suffix,rare_suffix,bal_suffix,mark_suffix),merged


def tests():
    rng=Random(2404203)
    low_tests=0;balanced_tests=0;rare_tests=0;joint_tests=0
    for _ in range(1400):
        H=rng.randrange(0,8)
        z='b'*H if rng.randrange(3)==0 else ''.join(rng.choice('ab') for _ in range(H))
        d=z.count('b');c=H-d;t=rng.randrange(1,4)
        n=rng.randrange(1,80);h=max(1,(n-1).bit_length());r=h+d+t
        cutoff=H+t+r-1
        prof=Counter()
        for i in range(n):
            if rng.randrange(2):
                a=rng.randrange(1,cutoff+1)
                k=H+max(c+2*r,5*r)+rng.randrange(0,12)
                prof[a,k-a]+=1;low_tests+=1
            else:
                a=cutoff+1+rng.randrange(0,12)
                b=r-t+1+rng.randrange(0,12)
                if a+b-H<2*r+1:b+=2*r+1-(a+b-H)
                prof[a,b]+=1;balanced_tests+=1
        N=max(a+b for a,b in prof)+max(10,1<<(d+1))+H+2
        pack_tail(prof,z,t,N,False);joint_tests+=1
    # Sparse rare-b profiles at moderate lengths; actual rank capacities
    # tested exactly, not inferred from a below-threshold invocation.
    for _ in range(500):
        H=rng.randrange(0,5)
        z=''.join(rng.choice('ab') for _ in range(H))
        d=z.count('b');t=rng.randrange(1,3)
        n=rng.randrange(1,20);h=max(1,(n-1).bit_length());r=h+d+t
        prof=Counter()
        for i in range(n):
            b=rng.randrange(0 if H==0 else 1,r-t+1)
            k=100+5*n+10*H+rng.randrange(0,20)
            prof[k-b,b]+=1;rare_tests+=1
        N=max(a+b for a,b in prof)+max(10,1<<(d+1))+H+2
        pack_tail(prof,z,t,N,False);joint_tests+=1
    # Pure-b saturation: b^s and b^i a b^s, 0<=i<s, are a prefix code.
    # Exactly s distinct depth rank-one digits exhaust the rank-one stock.
    # Add a late mixed word beginning aa, still prefix-incomparable.
    pure_tests=0
    for s in range(25,75):
        prof=Counter({(0,s):1})
        for i in range(s):prof[1,i+s]+=1
        prof[s,s]+=1
        # Last term begins aa; it cannot extend a b^i a b^s word.
        pack_tail(prof,'',1,3*s,False);joint_tests+=1;pure_tests+=1
    # Full sufficient-threshold calls with a common-length sparse profile
    # (literal cap and all-bias feasibility immediate at a common length).
    for n in (1,2,3,7):
        h=max(1,(n-1).bit_length());k=min_gap(0,0,h,1)
        prof=Counter({(k-1,1):n})
        pack_tail(prof,'',1,k+10,True);joint_tests+=1;rare_tests+=n
    for H,d in ((1,0),(2,0),(2,1),(3,1),(3,3)):
        z='a'*(H-d)+'b'*d;n=3;h=2;t=1
        k=H+min_gap(H,d,h,t)
        pack_tail(Counter({(k-1,1):n}),z,t,k+max(10,1<<(d+1)),True)
        joint_tests+=1;rare_tests+=n
    # Exact comparisons in the improved shortened-profile normalization.
    normalization=0
    for H in range(1,25):
        p=Fraction(2*H-1,2*H)
        assert p**H>=Fraction(1,2)
        for b in range(0,15):
            for l in (max(1,2*H*b),max(1,2*H*b)+7):
                assert 2*choose(l,b)>=choose(l+H,b)
                assert Fraction(l-b,l)>=p
                normalization+=1
    print('PASS',joint_tests,'joint exact stock/weight tests;',low_tests,'low terms;',balanced_tests,'balanced terms;',rare_tests,'rare terms;',pure_tests,'pure-b saturation tests;',normalization,'shortening comparisons')


if __name__=='__main__':
    tests()

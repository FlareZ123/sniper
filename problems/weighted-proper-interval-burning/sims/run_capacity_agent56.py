#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the binary run-parameter FPT proof.

This implements the constructive arithmetic subroutines, not Lenstra's ILP.
The large constants in the proof are sufficient, not required for a successful
construction. Tests assert every produced partition, and separately exercise
both parity preferences and all prefix-compression branches.
"""
from collections import Counter
from math import isqrt
from random import Random


def v(k):
    return 2*k+1


def capacity(k, label, heavy):
    return v(k) if heavy else 4*k+2*label+1


def pair_indices(n, z, forbidden):
    """Two different indices in [0,n) summing to z, avoiding forbidden."""
    lo = max(0, z-(n-1))
    hi = min(n-1, (z-1)//2)
    for i in range(lo, hi+1):
        if i not in forbidden and z-i not in forbidden:
            return i, z-i
    raise ValueError('no pair')


def prefix_exact(M, deleted, target, K):
    """Take the shortest surviving prefix of mass >= target+K; remove <=3."""
    assert target >= 1
    S = 0
    for k in range(M):
        if k not in deleted:
            S += v(k)
        if S >= target+K:
            m = k+1
            break
    else:
        raise ValueError('prefix too short')
    D = S-target
    forbidden = set(deleted)
    removed = []
    if D % 2:
        a = next(i for i in range(m) if i not in forbidden)
        removed.append(a)
        forbidden.add(a)
        D -= v(a)
    assert D % 2 == 0
    removed.extend(pair_indices(m, D//2-1, forbidden))
    out = set(range(m))-deleted-set(removed)
    assert sum(map(v,out)) == target
    return out, m, len(removed)


def high_gain(M, preferred_deleted, wrong_deleted, tau, s):
    """The constructive lower bound on maximum preference count difference."""
    p = s+1
    K = 128*p
    WP = M*M-sum(map(v,preferred_deleted))
    WQ = M*M-sum(map(v,wrong_deleted))
    assert len(preferred_deleted)+len(wrong_deleted)<=s
    assert (1000*p)**2<=tau<=(WP+WQ)//2
    wrong=set()
    V=0
    if tau+K>WP:
        for k in range(M-1,-1,-1):
            if k not in wrong_deleted:
                wrong.add(k)
                V += v(k)
                if tau-V+K<=WP:
                    break
        assert len(wrong)<=2*p
    pref, m, removed = prefix_exact(M,preferred_deleted,tau-V,K)
    assert sum(map(v,pref))+sum(map(v,wrong))==tau
    g=len(pref)-len(wrong)
    # g >= sqrt(tau)-10p, checked without floating-point square roots.
    assert (g+10*p)**2>=tau and g+10*p>=0
    return pref, wrong, m, removed


def balanced_subset(N, L, D, deleted, Q):
    """L distinct surviving integers in [0,N] with prescribed sum D."""
    q = D//L
    assert L*Q <= D <= L*(N-Q)
    assert Q >= 10*(L+len(deleted)+1)**2
    take=[]
    for x in range(q,q+L+len(deleted)+1):
        if x not in deleted and len(take)<L-2:
            take.append(x)
    assert len(take)==L-2
    take.extend(pair_indices(N+1,D-sum(take),set(deleted)|set(take)))
    assert len(set(take))==L and set(take).isdisjoint(deleted)
    assert sum(take)==D and min(take)>=0 and max(take)<=N
    return set(take)


def compactify(M, deleted, selected, s):
    """Preserve count and index sum using a prefix with bounded omissions."""
    p=s+1
    L=32*p
    Q=10*(L+s+1)**2
    F=L*Q
    e=len(selected)
    assert e>=2*Q and len(deleted)<=s
    assert selected.isdisjoint(deleted)
    S=sum(selected)
    assert S<=e*(e-1)//2+11*p*e
    avail=[k for k in range(M) if k not in deleted]
    if len(avail)<e+L:
        out=set(selected);m=M;branch='short'
    else:
        delta=S-sum(avail[:e]);assert 0<=delta<=11*p*e
        if delta<L*Q:
            m=max(selected)+1;out=set(selected);branch='small'
        else:
            pref=avail[:e+L];m=pref[-1]+1
            D=sum(pref)-S
            omit=balanced_subset(m-1,L,D,deleted & set(range(m)),Q)
            out=set(pref)-omit;branch='balanced'
    assert len(out)==e and sum(out)==S
    assert out.isdisjoint(deleted) and max(out)<m
    assert len(set(range(m))-deleted-out)<=F
    assert e<=m<=e+s+F
    return out,m,branch


def homogeneous_exact(m, a, d, deleted, demands, K):
    """Complement-pair assignment; exact demands sum to all primary mass."""
    assert (a,d) in [(1,2),(3,4)]
    t=len(demands)
    assert t and all(x>=K for x in demands)
    c=lambda k:a+d*k
    available=set(range(m))-deleted
    assert sum(demands)==sum(map(c,available))
    P=2*a+d*(m-1)
    j=max(range(t),key=lambda i:demands[i]);bins=[set() for _ in demands]
    mate=lambda k:m-1-k
    forbid=set(deleted)|{mate(k) for k in deleted}
    # Send the mates of deleted entries and an available fixed middle to j.
    bins[j]|={mate(k) for k in deleted if mate(k) in available}
    if m%2:
        mid=m//2
        forbid.add(mid)
        if mid in available:bins[j].add(mid)
    for i,b in enumerate(demands):
        if i==j:continue
        r=b%P
        if not r:continue
        D=r if r>=K else r+P
        assert K<=D<P+K and D<=b
        n=next(n for n in range(2,6) if (n*a-D)%d==0)
        chosen=set()
        for _ in range(n-2):
            k=next(k for k in range(m) if k not in forbid)
            chosen.add(k);forbid|={k,mate(k)}
        R=D-sum(map(c,chosen))
        assert (R-2*a)%d==0
        chosen.update(pair_indices(m,(R-2*a)//d,forbid))
        assert sum(map(c,chosen))==D
        bins[i]|=chosen
        bins[j]|={mate(k) for k in chosen}-chosen
        forbid|=chosen|{mate(k) for k in chosen}
    used=set().union(*bins)
    assert sum(map(len,bins))==len(used)
    remain=available-used
    pairs=[(k,mate(k)) for k in sorted(remain) if k<mate(k)]
    assert len(remain)==2*len(pairs)
    assert all(x in remain and y in remain for x,y in pairs)
    cursor=0
    for i,b in enumerate(demands):
        r=b-sum(map(c,bins[i]));assert r>=0 and r%P==0
        cnt=r//P
        assert cursor+cnt<=len(pairs)
        for x,y in pairs[cursor:cursor+cnt]:bins[i].update([x,y])
        cursor+=cnt
    assert cursor==len(pairs)
    assert set().union(*bins)==available and sum(map(len,bins))==len(available)
    assert [sum(map(c,b)) for b in bins]==demands
    return bins


def primary_plus_supplement(m,a,d,deleted,supplement,demands,K):
    """Lower-bound allocation; supplements are labelled by list index."""
    t=len(demands);c=lambda k:a+d*k
    assert all(x>=K for x in demands)
    mass=sum(c(k) for k in range(m) if k not in deleted)
    assert sum(demands)<=mass+sum(supplement)
    rem=list(demands);assigned=[[] for _ in rem];stopped=False
    for j,x in enumerate(supplement):
        eligible=[i for i in range(t) if rem[i]-x>=K]
        if not eligible:
            stopped=True;break
        i=max(eligible,key=lambda i:rem[i]);assigned[i].append(j);rem[i]-=x
    assert sum(rem)<=mass
    rem[max(range(t),key=lambda i:rem[i])]+=mass-sum(rem)
    bins=homogeneous_exact(m,a,d,deleted,rem,K)
    assert all(sum(c(k) for k in b)+sum(supplement[j] for j in a0)>=q
               for b,a0,q in zip(bins,assigned,demands))
    return bins,assigned,stopped


def tests():
    rng=Random(560710)
    # Full parity pair formulas and preference identity with arbitrary holes.
    for M in range(1,30):
        for _ in range(15):
            live={(k,l) for k in range(M) for l in range(2) if rng.randrange(5)}
            H={x for x in live if rng.randrange(2)}
            L=live-H
            h=sum(capacity(k,l,True) for k,l in H)
            ell=sum(capacity(k,l,False) for k,l in L)
            base=sum(capacity(k,l,False) for k,l in live)
            g=sum(1 if l==0 else -1 for k,l in H)
            assert 2*h+ell==base+g
    high=0;near_top=0
    for s in [0,1,3,7]:
        p=s+1;M=1300*p
        for _ in range(20):
            # Include asymmetric holes at the upper endpoint.
            # The near-top branch is deliberately forced when possible.
            D0=set(rng.sample(range(M-3*s-5,M),s))
            D1=set()
            W0=M*M-sum(map(v,D0));W1=M*M
            for tau in [(1000*p)**2,(W0+W1)//2,rng.randint((1000*p)**2,(W0+W1)//2)]:
                pref,wrong,_,_=high_gain(M,D0,D1,tau,s)
                high+=1;near_top+=bool(wrong)
    assert near_top>0
    # Exercise short, small-deficit and balanced compression. For s=0,
    # LQ=348480; large e is intentionally used to force the third branch.
    L=32;Q=10*(L+1)**2;F=L*Q;e=2*Q+100
    branches=Counter()
    for M,sel in [(e+5,set(range(e))),
                  (e+200,set(range(1,e+1))),
                  (F+e+1,set(range(e-1))|{F+e})]:
        # Third sample above needs e large enough that F<=11e; adjust e.
        if sum(sel)>len(sel)*(len(sel)-1)//2+11*len(sel):continue
        _,_,b=compactify(M,set(),sel,0);branches[b]+=1
    e=F//8+100
    sel=set(range(e-1))|{e-1+F}
    _,_,b=compactify(e+F+1,set(),sel,0);branches[b]+=1
    assert set(branches)=={'short','small','balanced'}
    # Arithmetic allocation with actual constants much smaller than the
    # deliberately generous global theorem bounds; every constructed result
    # is independently checked. Use K=1024, m=20000 (ample for these cases).
    homogeneous=0;greedy_stops=0
    for a,d in [(1,2),(3,4)]:
        for t in [1,2,5,8]:
            for _ in range(10):
                m=20000;K=1024;deleted=set(rng.sample(range(m),5))
                mass=sum(a+d*k for k in range(m) if k not in deleted)
                demand=[K+rng.randrange(100*m) for _ in range(t)]
                demand[-1]+=mass-sum(demand)
                homogeneous_exact(m,a,d,deleted,demand,K);homogeneous+=1
                # The supplement phase may consume all or stop early.
                sup=[1+rng.randrange(4*m) for _ in range(40)]
                dem=[K+rng.randrange(3*m) for _ in range(t)]
                if rng.randrange(2):dem[-1]+=mass-sum(dem)+sum(sup)
                _,_,stop=primary_plus_supplement(m,a,d,deleted,sup,dem,K)
                greedy_stops+=stop
    assert greedy_stops>0
    print('PASS parity 435; high-gain',high,'near-top',near_top,
          'compression',dict(branches),'homogeneous',homogeneous,
          'supplement',homogeneous,'early stops',greedy_stops)

if __name__=='__main__':tests()

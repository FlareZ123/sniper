#!/usr/bin/env python3
"""Exact diagnostics for the low-stock-first linear rank-two cardinality proof.

Uses integer dyadic inventories and Fraction for the independent scalar/reference
ledger. No floating-point arithmetic, solver, or external dependency.
This is not an exhaustive UD proof; the manuscript proves the general theorem.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
import random

P = F(2, 3)
Q = 1-P
C_GAP = F(1, 2**30)
NORM_K = 2**35


def sp(code):
    """Literal Sardinas-Patterson criterion; independently tracks suffix sets."""
    code = tuple(code)
    if len(set(code)) != len(code) or any(not w for w in code):
        return False
    current = {v[len(u):] for u in code for v in code if u != v and v.startswith(u)}
    seen = set()
    while current:
        if '' in current:
            return False
        key = frozenset(current)
        if key in seen:
            return True
        seen.add(key)
        current = ({v[len(u):] for u in code for v in current if v.startswith(u)} |
                   {u[len(v):] for u in code for v in current if u.startswith(v)})
    return True


def mass(stock):
    return sum((F(n, 2**j) for j,n in stock.items()), F(0))


def expand(stock):
    result = Counter()
    for j,n in stock.items():
        if n:
            result[j] += n
            result[j+1] += n
    return +result


def high_take(stock, units):
    """Pay integral quarter-units using B>=2, descending among these coins."""
    assert units >= 0
    needed = F(units,4)
    chosen = Counter()
    for j in sorted(stock):
        if j < 2 or not needed:
            continue
        d = needed * 2**j
        assert d.denominator == 1, (stock, units, j, needed)
        n = min(stock[j], int(d))
        if n:
            chosen[j] = n
            needed -= F(n,2**j)
    assert not needed, (stock, units, needed)
    return chosen


def pay_low_stock_first(stock, units):
    """Exact payment when pure axis implies rank-one stock before expansion.

    This step also works for arbitrary expanded stock with a rank-one coin
    whenever there is rank-zero stock, and integral high mass >=1 when an odd
    payment must spend some low-rank coins.
    """
    assert units >= 0 and stock[0] <= 1
    hm = 4*sum((F(n,2**j) for j,n in stock.items() if j>=2),F(0))
    u = hm.numerator//hm.denominator
    c0,c1 = stock[0],stock[1]
    assert 4*mass(stock) >= units
    assert not c0 or c1
    short = max(0, units-u)
    low = 2*((short+1)//2)
    assert low <= 4*c0+2*c1 and low <= units, (stock, units, hm, low)
    z = int(c0 and low >= 4)
    o = (low-4*z)//2
    assert 0 <= o <= c1
    chosen = high_take(stock, units-low)
    chosen[0] = z
    chosen[1] = o
    residual = stock - chosen
    assert sum(chosen.values()) >= 0 and all(chosen[j]<=stock[j] for j in chosen)
    assert mass(chosen) == F(units,4)
    if low:
        assert 4*sum((F(n,2**j) for j,n in residual.items() if j>=2),F(0)) < 2
    return +chosen, +residual, low


def greedy_descending(stock, units):
    needed = F(units,4)
    chosen = Counter()
    for j in sorted(stock):
        if not needed:
            break
        n = min(stock[j], int(needed*2**j))
        if n:
            chosen[j] = n
            needed -= F(n,2**j)
    assert not needed, (stock, units, needed)
    return +chosen, stock-chosen


def hist(code):
    d,v = Counter(),Counter()
    marker=None
    for w in code:
        a,b = w.count('a'),w.count('b')
        assert 0 <= b <= 2
        if b==0:
            assert marker is None
            marker=a
        else:
            (d if b==1 else v)[a] += 1
    return d,v,marker

def pure_free(i, marker):
    return int(marker is None or i<marker)


def first_deficit(d,v,marker=None):
    hstock = 0
    for s in range(max(max(d,default=0),max(v,default=0),marker or 0)+sum(d.values())+3):
        r = hstock
        hstock += pure_free(s,marker)-d[s]
        f = hstock-v[s]
        if f:
            assert f>0
            return s, f, r
    # For a finite source with a pure-a word, f may vanish identically.
    assert marker is not None and hstock==0
    return None,0,0


def exact_norm(d,v,e,marker=None):
    # f_s=H(s)-v_s; after max support, f_s is nonnegative linear.
    stop=max(max(d,default=0),max(v,default=0),sum(d.values()),e,marker or 0)+1
    h=0
    norm=F(0)
    for s in range(stop+1):
        h += pure_free(s,marker)-d[s]
        f = h-v[s]
        if s>=e:
            norm += abs(f)*P**(s-e)
        else:
            assert not f
    # After support, f is constant if pure-a is present, linear otherwise.
    assert h>=0 or marker is not None
    if marker is not None:
        norm += P**(stop+1-e)*abs(h)/(1-P)
    else:
        norm += P**(stop+1-e)*(F(h+1,1)/(1-P)+P/(1-P)**2)
    return norm


def actual_gap(d,v,e,marker=None):
    return (1-(P**marker if marker is not None else 0)-sum((P**i*(Q*d[i]+Q**2*v[i]) for i in d.keys()|v.keys()),F(0)))/P**e


def reserve_same_rank(stock, delta, relative_depth):
    # For diagnostic cases choose a nonempty class with >=2 roots and enough
    # budget. The theorem's fixed L=128 guarantees such a class and proportional Q.
    candidates=[]
    for j,n in stock.items():
        mu=P**relative_depth/F(2**j)
        count=min(n//2, int(delta/(8*mu)))
        if count:
            candidates.append((count*mu,j,count))
    if not candidates:
        return stock, F(0), None
    cost,j,count=max(candidates)
    residual=stock.copy(); residual[j]-=count
    assert cost <= delta/8 and residual[j]>=1
    return +residual,cost,(j,count)


def run_relative(d,v,e,R,steps,reserve_at=None,marker=None):
    delta=actual_gap(d,v,e,marker)
    norm=exact_norm(d,v,e,marker)
    assert delta>0
    stock=Counter({0:pure_free(e,marker),1:R})
    stock=+stock
    h_ref=R
    h_source=R
    cumulative_clip=0
    # At s=1, rank-two demand is v_{e-1}=R (or v_{-1}=0).
    ref_prev_v=R if e else 0
    reference=F(pure_free(e,marker))+F(R,2)
    discrepancy_budget=F(0)
    removed_reserve=F(0)
    high_leaves=0
    all_leaves=0
    births=[]
    old_deficit=F(0)
    reserved=None
    for s in range(1,steps+1):
        i=e+s-1
        wanted_d=d[i]
        wanted_v=v[i-1] if i>=1 else 0
        c=max(0,wanted_d-h_ref-pure_free(i,marker))
        d_ref=wanted_d-c
        h_source+=pure_free(i,marker)-wanted_d
        h_ref+=pure_free(i,marker)-d_ref
        cumulative_clip+=c
        assert h_ref==h_source+cumulative_clip and h_ref>=0
        f=h_source-v[i]
        assert c<=max(0,-f)
        v_ref=ref_prev_v
        marker_units=4*int(marker==e+s)
        W=2*wanted_d+wanted_v+marker_units
        Wstar=2*d_ref+v_ref+marker_units
        ref_prev_v=h_ref
        discrepancy_budget += P**s*F(abs(W-Wstar),4)
        ref_new=F(pure_free(e+s,marker))+F(h_ref,2)
        assert ref_new==F(3,2)*reference-F(Wstar,4)
        assert ref_new-reference<=F(1,2)
        before=expand(stock)
        births.append(stock[2])
        if R:
            assert not stock[0] or stock[1]>=1
            chosen, stock, low = pay_low_stock_first(before,W)
            assert not stock[0] or stock[1]>=1
            lowmass=F(stock[0])+F(stock[1],2)
            if low:
                assert mass(stock)-lowmass<F(1,2)
            else:
                assert ref_new-lowmass<=old_deficit+F(1,2)
        else:
            chosen, stock = greedy_descending(before,W)
            lowmass=F(stock[0])+F(stock[1],2)
        high_leaves+=sum(n for j,n in chosen.items() if j>=3)
        all_leaves+=sum(chosen.values())
        if reserve_at==s:
            stock,removed_reserve,reserved=reserve_same_rank(stock,delta,s)
            lowmass=F(stock[0])+F(stock[1],2)
            if R:
                assert not stock[0] or stock[1]>=1
        S=mass(stock)
        # Scalar difference exactly bounded by weighted demand discrepancies.
        assert P**s*abs(S-ref_new) <= discrepancy_budget+removed_reserve
        if R:
            bound=(discrepancy_budget+removed_reserve)/P**s
            deficit=ref_new-lowmass
            assert deficit<=bound+F(s+1,2), (s,deficit,bound)
            assert S-lowmass<=2*bound+F(s+1,2)
            old_deficit=deficit
        reference=ref_new
        # Any rank>=3 selected leaf descends from a first rank-3 birth.
        assert high_leaves<=sum(n*2**(s-j-1) for j,n in enumerate(births))
    assert discrepancy_budget<=F(7,9)*norm
    return high_leaves,all_leaves,delta,norm,reserved


def check_constants():
    lam=Q**5; alpha=F(1,2)
    assert lam**2*alpha**2*Q**3/(128*P)>=C_GAP
    assert 2560*P*(1+P)**2/(lam**2*alpha**2*Q**3)<=NORM_K
    # Critic's explicit tag inequalities, with norm-insensitive X' =
    # max(2,ceil((R+1)/(c*h))) and reservoir mass Delta rather than c*h.
    # We use the same conservative c and adjust X by this factor if needed.
    L=128; H=L+2; kap=C_GAP/(16*H)
    assert P**L<=C_GAP/(64*H)
    A0=6*2**(L+3)/kap
    B0=6*2**(L+9)/kap
    M=2**64
    for t in range(1,5):
        v=(7*t+3)//4+1024
        s0=L+2+v
        assert F(3,2)**v/(v+1)>=2*A0*2**t*(s0+2)**2
    v=1024
    assert F(3**7,2**11)*F(v+1,v+8)*F(L+v+4,L+v+11)**2>=1
    assert B0*(F(4,M**5)+F(2,M**6))<=F(1,2**28)
    # Exact fixed-gap / asymptotic cost exponent comparisons.
    assert F(7,4)<2 and F(7,12)+F(1,2)<2
    assert F(7,12)+F(1,4)<1
    # Norm/pressure constants are rational, no numerical approximations.


def fixed_stock_tests():
    cases=0
    for c0 in (0,1):
      for c1 in range(5):
       if c0 and not c1: continue
       for c2 in range(5):
        for c3,c4 in product(range(4),repeat=2):
          stock=+Counter({0:c0,1:c1,2:c2,3:c3,4:c4})
          cap=int(4*mass(stock))
          for u in range(cap+1):
            # This is the exact expanded-stock feasibility gate used in the proof.
            if c1 and c2+F(c3,2)+F(c4,4)<1 and u%2 and u>c2+F(c3,2)+F(c4,4):
                continue
            chosen,residual,low=pay_low_stock_first(stock,u)
            # Independent subset-sum dynamic programming on integer sixteenths.
            opts={0:0}
            for j,n in stock.items():
                w=2**(4-j)
                for _ in range(n):
                    for old,cost in list(opts.items()):
                        t=old+w
                        v=cost+(w if j<2 else 0)
                        if t not in opts or v<opts[t]: opts[t]=v
            assert opts[4*u]==4*low
            assert mass(chosen)+mass(residual)==mass(stock)
            cases+=1
    return cases


def literal_tests():
    pool=[''.join(w) for k in range(1,7) for w in product('ab',repeat=k)
          if 0<=w.count('b')<=2]
    rng=random.Random(5872)
    examples=[['b','aba','bba','aaaabab','baabaa'],
              ['b','baab','aabaab','abaa'],
              ['b','ab','baab','aabb'],
              ['bb'],['b'],['ab'],['a'],['a','b'],['a','bb','ba'],['bb','aab','aabaab']]
    # Prefix-code-generated near-complete heads with one or more missing rank-two
    # cells, rank-one stock R. Reverse words to produce literal non-prefix UD.
    for r in range(1,22):
        C=['bb']
        # Remove bb from full tree at rank 2; all remaining rank-two words
        # with A<r are leaves, no rank-one leaves, hence exact low head.
        C=['a'*i+'b'+'a'*(a-i)+'b' for a in range(r) for i in range(a+1)]
        # Prefix-free, because these end at their second b.
        assert sp(C)
        examples.append(C)
        examples.append([w[::-1] for w in C])
        # Add sparse rank-two leaves at later A, still prefix.
        a=r+1
        examples.append(C+['a'*a+'bb'])
        # A pure-a marker can truncate the rank-zero spine at ANY length.
        for m in (1,max(1,r//2),r+1):
            truncated=[w for w in C if not w.startswith('a'*m)]
            examples.append(truncated+['a'*m])
            examples.append([w[::-1] for w in truncated]+['a'*m])
    examples.extend(rng.sample(pool,rng.randrange(1,11)) for _ in range(3500))
    count=nonprefix=positive_R=reserve_count=complete=markers=0
    maxR=0
    for C in examples:
        if not sp(C): continue
        assert all(0<=w.count('b')<=2 for w in C)
        d,v,marker=hist(C); e,h,R=first_deficit(d,v,marker)
        markers+=marker is not None
        if e is None:
            assert actual_gap(d,v,0,marker)==0
            complete+=1
            continue
        assert 1<=h<=R+pure_free(e,marker)
        assert len(C)>=R*(R+1)//2
        delta=actual_gap(d,v,e,marker)
        norm=exact_norm(d,v,e,marker)
        assert delta>=C_GAP*h and norm<=NORM_K*delta
        steps=max(8,max(map(len,C))-e+3)
        high,total,delta,norm,res=run_relative(d,v,e,R,steps,reserve_at=4 if R else None,marker=marker)
        count+=1
        nonprefix+=any(u!=v and v.startswith(u) for u in C for v in C)
        positive_R+=bool(R);maxR=max(maxR,R)
        reserve_count+=res is not None
    return count,nonprefix,positive_R,maxR,reserve_count,markers,complete


def synthetic_tests():
    """Arbitrary feasible numerical profiles; no claim that these are UD.

    Generate exact targets by choosing random payments in the invariant stock.
    They have rank-1/2 numerical source histograms and an exact initial head.
    Run independently from the reference and verify all scalar inequalities.
    """
    rng=random.Random(1805872)
    cases=reserve_cases=0;maxR=0;high_total=0
    for _ in range(1600):
        R=rng.randrange(1,75)
        e=R
        # Complete head v_i=i+1 for A<e, d_i=0. First post-head v_{e-1}=R.
        d=Counter();v=Counter({i:i+1 for i in range(e)})
        stock=Counter({0:1,1:R})
        horizon=rng.randrange(6,23)
        for s in range(1,horizon+1):
            before=expand(stock)
            cap=int(4*mass(before))
            if s==1:
                # d_e<=R+1; v_e later chosen so f_e>0.
                wanted_d=rng.randrange(R+1)
                W=R+2*wanted_d
                d[e]=wanted_d
            elif s==2:
                maxv=R-d[e]  # f_e >=1
                vv=rng.randrange(maxv+1)
                dd=rng.randrange((cap-vv)//2+1)
                v[e]=vv;d[e+1]=dd
                W=vv+2*dd
            else:
                # Leave a little slack by avoiding the absolute cap.
                W=rng.randrange(min(cap, 5*R+2*s)+1)
                dd=rng.randrange(W//2+1);vv=W-2*dd
                d[e+s-1]=dd;v[e+s-2]=vv
            _,stock,_=pay_low_stock_first(before,W)
            if not stock: break
        ee,h,rr=first_deficit(d,v)
        assert (ee,rr)==(e,R)
        delta=actual_gap(d,v,e)
        if delta<=0: continue
        high,total,delta,norm,res=run_relative(d,v,e,R,horizon+2,
                                               reserve_at=None)
        high_total+=high;cases+=1;maxR=max(maxR,R)
        # Reserve a small dyadic class if possible; total remaining scalar gap
        # ensures feasibility under the pure-axis invariant.
        high2,total2,delta,norm,res=run_relative(d,v,e,R,horizon+2,
                                               reserve_at=5)
        reserve_cases+=res is not None
    return cases,reserve_cases,maxR,high_total


if __name__=='__main__':
    check_constants()
    print('Exact pressure, norm and tag constants PASS',flush=True)
    print('Fixed-stock exact DP minimum low-mass checks:',fixed_stock_tests(),flush=True)
    print('Literal incomplete UD / non-prefix / R>0 / max R / reserve / pure-a / complete:',literal_tests(),flush=True)
    print('Synthetic feasible profiles / reserve / max R / high leaves:',synthetic_tests(),flush=True)
    print('PASS: all checks; finite diagnostics only, analytic proof is general.',flush=True)

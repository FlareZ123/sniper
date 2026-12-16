#!/usr/bin/env python3
"""Exact finite certificates for interval-quotient gluing (Agent 107).
No group-size bound, randomness or unproved optimization enters coverage.
The six cap templates are independently checked in SunInterval107.lean.
"""
from collections import Counter, defaultdict
from itertools import combinations

CAPS = (
    (7,0,1,2,3,4,5,6), (7,5,3,2,1,0,4,6),
    (7,5,3,0,1,2,4,6), (7,5,3,1,0,2,4,6),
    (7,0,5,3,1,2,4,6), (7,5,3,4,2,1,0,6),
)

# Base-36 digit encoding of the literal permutation bank.
BANK = {}
for row in """8 01234567 02467531 01234576 01356427 01243567 01234765 02176543 01234756 01235476 01235674
9 012345678 024687531 012345687 018765432 012345786 012348756 012456837 027543168 012467538 012468357 013287645 012346587 012348576 012346758 012346875 012348657 012864357 012876543 012345876 012357864 012346785 012348567 012354768
10 0123456789 0246897531 0123456897 0123459867 0123465987 0123457986 0123498765 0123579468 0123468597 0124689537 0123469875 0123578649 0123865794 0123987546 0123456987 0123475986 0123546789 0124567893 0123459876
11 0123456789a 02468a97531 012345678a9 01234576a98 01234568a97 0123456978a 01234579a68 01234a98765 01234578a69 0123546789a 01234a56897 01234567a98 012345687a9 0123654879a 012345689a7 0123468a579 0123457a968 012345789a6 01234569a87
12 0123456789ab 02468ab97531 0123456789ba 01234579a86b 012345678ab9 01234567ba89 012345687b9a 0123465987ba 012345679ab8 012345678b9a 0123465ba987 0123456b978a 01234579b68a 012345678ba9 012345679a8b 01234568ab97 0123456798ba 01234579ba86 012345689ab7 0123456798ab 012345789ab6 012345679ba8 01234568b97a 012345ba9867 012345689ba7 01234567ab98
13 0123456789abc 02468acb97531 0123456789bca 012345678cb9a 0123456798cba 012345678acb9 01234567cba98 01234567ca89b 01234568ac79b 0123456789cba 012345679cba8 01234567a8cb9 012345678bca9 01234576cba98 012345789b6ca 0123456789acb 0123456b987ca 0123456b98ac7 012345687bc9a 012345678ca9b 01234589b67ca 012345789abc6 0123456cba987
14 0123456789abcd 02468acdb97531 0123456789abdc 012345678a9dcb 0123456789acdb 012345678ba9dc 012345678acd9b 01234567bcd9a8 01234568acd97b 01234567dcba98 0123456789bdca 012345678b9dca 0123456b789dca 0123456789bcda 01234567dcb98a 012345679abcd8 012345678acdb9 01234567dca89b 0123456789adcb 012345678abc9d 012345679bd8ac 012345678abcd9 012345678a9bcd
15 0123456789abcde 02468acedb97531 0123456789abced 012345678acdb9e 0123456789abdec 0123456789aedbc 0123456789bcdea 01234567ce98dba 012345678ace9bd 0123456789acdeb 0123456789bcead 012345678abcde9 0123456789bceda 012345678cdeab9 01234567c89bdea 012345678edcb9a 0123456789abedc 0123456789acdbe 0123456789acedb 0123456789bdeca 0123456789ecabd 0123456789ecbad 0123456798cdeab 0123456789baedc 012345678eca9bd 012345678abce9d 012345679eca8db 012345678dba9ec 01234567c89aedb 012345678edcba9 012345678ecb9ad 012345679abcde8 0123456789acbed 0123456789aecbd 012345678edca9b 0123456789adecb
16 0123456789abcdef 02468acefdb97531 0123456789abcefd 0123456789abfecd 0123456789acbfed 0123456789abdfec 0123456789afedcb 0123456789afdbce 0123456789bdface 0123456789acebfd 0123456789abcfed 0123456789acfedb 0123456789abefdc 012345678abce9fd 0123456789acefbd 0123456789bafedc 0123456789abfdce 012345678acbfed9 012345678ce9bdfa 012345678a9fedcb 0123456789baefcd 0123456789abcdfe 012345678afdb9ec 012345678fedcba9 012345678aefb9cd 0123456789aefbcd 0123456789abfedc 0123456789abdefc 0123456789acbdef 012345678abcdef9 0123456789adefcb
17 0123456789abcdefg 02468acegfdb97531 0123456789abcdegf 0123456789abdcgfe 0123456789acdefbg 0123456789bdfgcae 0123456789agfedcb 0123456789abcegfd 0123456789abcdgfe 0123456789eabcgfd 0123456789abcefgd 0123456789abdfgce 0123456789acegbdf 0123456789agfecbd 0123456789acdefgb 0123456789bcdefga 0123456789abdfgec 0123456789abdefgc 0123456789abcgfed 0123456789abfecgd 0123456789abdefcg 0123456789abefgdc 0123456789abcdfge 0123456789abdegfc""".splitlines():
    k,*ps=row.split()
    BANK[int(k)] = [tuple(int(c,36) for c in p) for p in ps]

def active_windows(p, mask, cap=False):
    """List cross-window index triples, preserving multiplicities.
    A bit 1 denotes a singleton fiber; all nonsingletons are conservatively
    regarded as possibly contributing pure internal triple sums.
    For a cap, include only internal edges and singleton centers in the cap.
    External parity-edge windows are separated analytically.
    """
    big = lambda x: not ((mask >> x) & 1)
    seq = tuple(p) if cap else tuple(p) + (p[0],)
    out = []
    for a,b in zip(seq,seq[1:]):
        if big(a): out.append((a,a,b))
        if big(b): out.append((a,b,b))
    centers = ((9,) + tuple(p) + (8,)) if cap else ((p[-1],) + tuple(p) + (p[0],))
    for a,b,c in zip(centers,centers[1:],centers[2:]):
        if not big(b): out.append((a,b,c))
    return out

def collision_pairs(windows):
    buckets = defaultdict(list)
    for i,w in enumerate(windows): buckets[sum(w)].append(i)
    return [pair for ix in buckets.values() for pair in combinations(ix,2)]

def elimination(windows, mask, n):
    """Return reverse elimination (assignment) order, or None.
    Each selected witness occurs once in exactly one of the two windows of its
    constraint, and occurs in no still-unremoved other collision constraint.
    Only nonsingleton indices <n may be selected.
    """
    constraints = []
    for i,j in collision_pairs(windows):
        a,b = windows[i],windows[j]
        support = {x for x in a+b if x<n and not ((mask>>x)&1)}
        witnesses = {x for x in support if (a.count(x),b.count(x)) in ((1,0),(0,1))}
        if not witnesses: return None
        constraints.append((i,j,support,witnesses))
    out=[]
    while constraints:
        incidence=Counter(x for _,_,s,_ in constraints for x in s)
        found=None
        for k,(i,j,s,w) in enumerate(constraints):
            v=next((x for x in sorted(w) if incidence[x]==1),None)
            if v is not None:
                found=(k,i,j,v);break
        if found is None: return None
        k,i,j,v=found
        out.append((i,j,v));constraints.pop(k)
    return tuple(reversed(out))

def certificate(p,mask,cap=False):
    n=len(p)
    assert sorted(p)==list(range(n))
    if cap: assert n==8 and p[0]==7 and p[-1]==6
    w=active_windows(p,mask,cap)
    if any(sum(t)==3*x for t in w for x in range(n) if not ((mask>>x)&1)):
        return None
    if cap and any(sum(t)>21 or sum(t) in (20,22,23,25) for t in w):
        return None
    return elimination(w,mask,n)

def choose_template(k,mask):
    """Return a quotient cycle with a greedy certificate, for k>=8,
    except the two explicit k=9 exceptions (handled separately in manuscript).
    """
    if k<18:
        return next((p for p in BANK[k] if certificate(p,mask) is not None),None)
    lo=next(p for p in CAPS if certificate(p,mask&255,True) is not None)
    hi_mask=sum(((mask>>(k-1-i))&1)<<i for i in range(8))
    hi=tuple(k-1-x for x in next(p for p in CAPS if certificate(p,hi_mask,True) is not None))
    if k%2: hi=hi[::-1]
    mid=range(8,k-8)
    p=lo+tuple(x for x in mid if x%2==0)+hi+tuple(x for x in reversed(mid) if x%2==1)
    assert sorted(p)==list(range(k))
    return p

def main():
    cap_counts=Counter()
    for m in range(256):
        p=next(p for p in CAPS if certificate(p,m,True) is not None)
        cap_counts[CAPS.index(p)]+=1
    print('cap patterns:',sum(cap_counts.values()),'first-template counts:',[cap_counts[i] for i in range(6)])
    total=0
    for k in range(8,18):
        misses=[]
        for m in range(1<<k):
            if choose_template(k,m) is None:misses.append(m)
        assert misses==([259,385] if k==9 else []),(k,misses)
        total+=(1<<k)-len(misses)
        print('k=',k,'masks=',1<<k,'templates=',len(BANK[k]),'exceptions=',misses)
    # The two exceptional masks have exactly the three stated collisions, no pure clash.
    p=(0,1,3,5,6,7,8,4,2); w=active_windows(p,259)
    assert all(sum(t)!=3*x for t in w for x in range(9) if not ((259>>x)&1))
    assert sorted(sum(w[i]) for i,j in collision_pairs(w))==[4,16,19]
    assert sum(1<< (8-i) for i in (0,1,8))==385
    print('finite greedy patterns:',total,'plus two explicit k=9 exceptions')
    # Deterministic diagnostic of the analytic cap assembly for larger k.
    import random
    rng=random.Random(107)
    for k in (18,19,20,21,32,63):
        masks=[0,(1<<k)-1]+[rng.getrandbits(k) for _ in range(1000)]
        for m in masks:
            p=choose_template(k,m)
            assert certificate(p,m) is not None,(k,m,p)
        print('assembled quotient diagnostic PASS:',k,len(masks))

if __name__=='__main__':main()

from itertools import combinations
from collections import Counter
q=9
S=[{(s+2*i)%q for i in range(4)} for s in range(q)]
# Independent alternative to the original row-intersection enumeration.
# From C 1_T = 1 + 1_T, the cyclic difference identity forces
# p(T) = complement((T+1) union (T+2)), and T cyclic-independent.
T=[frozenset(t) for t in combinations(range(q),3) if all((x+1)%q not in t for x in t)]
R={t:frozenset(range(q))-{(x+d)%q for x in t for d in (1,2)} for t in T}
count=Counter(); patterns=Counter(); cover=Counter(); all_trans=Counter()
def rec(p,used):
    z=len(p)
    if z<q:
        for s in range(q):
            if s not in used and z in S[s]: rec(p+[s],used|{s})
        return
    count['p']+=1
    trans=[t for t in T if frozenset(p[x] for x in t)==R[t]]
    # Cross-check identity against full brute-force triples independently.
    full=[frozenset(t) for t in combinations(range(q),3) if all(sum(x in S[p[z]] and x!=z for z in t)==1 for x in range(q))]
    assert set(full)==set(trans), (p,full,trans)
    all_trans[len(trans)]+=1
    union=set().union(*trans)
    if len(union)<q:
        count['missing']+=1;cover[len(union)]+=1;return
    iso=[t for t in trans if all(t==s or not (t&s) for s in trans)]
    assert iso,(p,trans)
    count['isolated']+=1
    patterns[(len(trans),len(iso))]+=1
rec([],set())
print('independent triples',len(T));print('counts',count);print('transversal histogram',sorted(all_trans.items()));print('partial coverage',sorted(cover.items()));print('full coverage (number of transversals, number isolated)',sorted(patterns.items()))

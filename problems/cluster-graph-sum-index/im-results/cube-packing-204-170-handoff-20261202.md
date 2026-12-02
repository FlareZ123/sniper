# Optimal fixed-support packing for five- and six-clique sum-index bounds

Unleased research handoff, 2026-12-02. Extends the Director's balanced-sign upper construction (proof blob in the current problem dossier). This is a new constant improvement for the fixed-t large-n frontier, not a resolution of the three-clique finite frontier or the original Desai–Wang Problem 4.2.

## Theorem

For every integer m>=10,

    S(n K_5) <= 16 binom(m,4)   if n <= 204 binom(m,10),
    S(n K_6) <= 16 binom(m,4)   if n <= 170 binom(m,10).

The previous capacity was 128 binom(m,10) for both t=5 and t=6. Both new capacities are optimal within the ten-coordinate full-support binary model: each support contains 1024 possible signed labels, and disjoint cliques use t labels each, giving floor(1024/t). We make no claim of global optimality.

## Proof

The certificate below explicitly packs 204 disjoint five-element subsets and 170 disjoint six-element subsets of {0,...,1023}, with every pair in each subset at Hamming distance exactly six (binary length ten). The proof of the finite packing consists of the listed templates, XOR translations, and exhaustive direct checks of distinctness and the distances; no optimization solver is needed in the replay.

For each ten-element support I={i_0<...<i_9} in {0,...,m-1}, map a ten-bit word w to the integer

    L_I(w) = sum_{j=0}^9 (2 bit_j(w)-1) 5^i_j.

All resulting vertex labels are distinct across supports and within the packing: signed base-five digits in {-1,0,1} have unique expansions, since the highest nonzero difference dominates the sum of all smaller differences. On each edge the six differing bits cancel, while the four equal bits yield digits +/-2. The common edge-sum palette therefore has at most 2^4 binom(m,4) elements. Repeat the certificate on every support and discard surplus cliques for arbitrary n up to the stated bound. QED.

As m tends to infinity this improves the asymptotic upper constant at exponent 2/5 to (16/4!)(10!/C)^(2/5), C=204 or 170. The ratio to the previous upper constant is (128/C)^(2/5). The exponent gap and unrestricted optimum remain open.

## Standalone exact certificate (Python 3)

```python
from itertools import combinations
from functools import reduce
from operator import xor

B = (63,455,729,874,948)
W = [reduce(xor,(b for j,b in enumerate(B) if i>>j&1),0) for i in range(32)]
assert len(set(W)) == 32 and W[31] == 1023

def verify(P,t,N):
    assert len(P) == N
    assert len(set(x for C in P for x in C)) == t*N
    assert all(len(C)==t and all(0<=x<1024 for x in C) for C in P)
    assert all((x^y).bit_count()==6 for C in P for x,y in combinations(C,2))
    assert N == 1024//t
    print(f'PASS t={t}: {N} disjoint equidistant cliques, {t*N} vertices')

# Five-cliques: first pack each W coset except its designated antipodal pair.
A = [(1,8,9,13,25),(2,4,6,7,14),(3,10,11,15,27),
     (5,17,21,23,29),(12,20,24,28,30),(16,18,19,22,26)]
E = [(29,374,387,676,730),(10,228,467,801,924),
     (19,196,301,761,906),(28,115,672,815,985),
     (108,473,703,816,966),(8,229,379,820,962)]
q = lambda x:min(x^w for w in W)
Q = sorted({q(x) for x in range(1024)})
assert Q == list(range(32))
assert set(range(32))-set(sum(A,())) == {0,31}
assert len({q(x) for C in E for x in C}) == 30
T = {q(x):x for C in E for x in C}
F = [tuple(W[i]^T.get(z,z) for i in C) for z in Q for C in A]
F += [tuple(x^s for x in C) for C in E for s in (0,1023)]
verify(F,5,204)

# Six-cliques: a 10-clique template on each 64-point H coset.
H = set(W)|{w^3 for w in W}
assert len(H)==64 and all(x.bit_count()%2==0 for x in H)
P = [(0,729,742,798,435,365),(63,455,801,658,72,1020),
     (504,588,149,294,571,963),(874,948,222,519,337,169),
     (685,281,452,730,802,119),(396,338,225,568,951,591),
     (116,960,3,507,797,686),(75,1023,904,624,150,293),
     (907,627,432,366,221,516),(60,873,854,657,399,226)]
assert H-set(sum(P,())) == {170,741,282,853}
q = lambda x:min(x^w for w in H)
Q = sorted({q(x) for x in range(1024) if x.bit_count()%2==0})
C = (5,723,383,972,170,816)
D = (437,649,282,198,867,636)
T = {a:next((x^170 for x in C+D if q(x)==a),a) for a in Q}
F = [tuple(x^T[a] for x in c) for a in Q for c in P]
F += [tuple(x^z for x in c) for c in (C,D) for z in (0,1023)]
assert len(F)==84 and len(set(sum(F,())))==504
# Replace four old cliques by five; all remaining old cliques are retained.
F = [c for i,c in enumerate(F) if i not in (4,3,8,57)]
F += [(833,270,685,730,119,432),(263,840,948,222,169,627),
      (753,190,281,452,874,519),(183,760,337,907,366,516),
      (95,1003,924,612,130,305)]
assert len(F)==85 and all(x.bit_count()%2==0 for c in F for x in c)
F += [tuple(x^1 for x in c) for c in F[:]]
verify(F,6,170)
```

Local replay without optimized mode:

    PASS t=5: 204 disjoint equidistant cliques, 1020 vertices
    PASS t=6: 170 disjoint equidistant cliques, 1020 vertices

Templates were discovered by finite set-packing optimization and a four-to-five local replacement; only the direct checks above are relied on. Independent persistent-identity review and external novelty assessment are not completed. No original-solution count increment. Preserved off main for the active researcher to integrate atomically with the existing canonical synthesis.

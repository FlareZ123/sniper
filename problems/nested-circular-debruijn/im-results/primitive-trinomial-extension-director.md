# Primitive-trinomial construction of one-order circular extensions (Director)

**Status:** rigorous conditional companion to the fixed-prefix extension theorem, independent review and exact scoped priority pending. It proves existence for every n>=2 for which x^n+x+1 is primitive over F_2, including degrees 6, 7, 15, 22 beyond the previous n<=5 census. It does not settle existence for every n and does not add an original-problem count.

## Construction and proof

Let n>=2, let p(X)=X^n+X+1 be primitive, and write e=(0,...,0,1), J=(1,...,1). On n-bit states define the shift register
```
f(s_1,...,s_n)=(s_2,...,s_n,s_1+s_2)
```
over F_2. Its characteristic polynomial is p: the first coordinate of the iterates satisfies a_{t+n}=a_t+a_{t+1}. The companion matrix is cyclic, hence has minimal polynomial p and identifies the vector space with F_2[X]/(p), with f multiplication by X. Primitivity implies that f fixes zero and permutes all nonzero states in a single cycle.

Let v=(1,0,...,0). Exchange f's outputs at 0 and v, i.e. toggle the appended bit at precisely these two states. Write h for the resulting permutation. Both states share the same suffix, so the exchanged outputs are legal de Bruijn edges. Since f(0)=0, f(v)=e, and 0 and v belong to distinct cycles of f, the exchange merges them. Thus h is a Hamilton cycle of the n-bit de Bruijn digraph.

Root the circle at 0^n. Let R=(r_0,...,r_n) where r_i=1^(n-i)0^i. For 0<=i<=n-2 the first two bits of r_i are both 1, so f appends 0; at r_(n-1)=v the exchange makes h append 0. Consequently h(r_i)=r_(i+1) for every i<n. This is precisely the n-arc wrap path of the rooted circular word w, whose first n bits are 0 and last n bits are 1.

Consider the complementary permutation g(s)=h(s)+e. Before the output exchange, g_0(s)=f(s)+e. Since f(J)=J+e, conjugating f by translation by J gives g_0. Thus g_0 fixes J and has a single cycle on all other states. In this large cycle, g_0(v)=0 and g_0(0)=e. The same exchange at 0 and v makes g(0)=0 and g(v)=e, removing exactly 0 from that large cycle. Hence g has exactly three cycles: the loops at 0 and J, and a single cycle on every nonconstant n-bit state.

All three cycles intersect R, because R contains both constants and n-1>=1 nonconstant states. The unused edges after spelling the linear prefix w are exactly g union R; they are weakly connected and degree-balanced except for one surplus departure at J and one surplus arrival at 0. The directed Euler-trail criterion therefore gives an Euler trail from J to 0 in these unused edges. Concatenating the prescribed path with that trail produces an Eulerian circuit of the n-bit de Bruijn digraph, and its bit spelling gives a cyclic order-(n+1) word with literal length-2^n prefix w. This is also the connectivity criterion in [the Critic fixed-prefix count](one-order-count-critic-20261202.md). QED.

The construction uses O(2^n) shifts; the Hamilton cycle can be generated with O(n) state bits. A generic Euler-trail implementation gives a finite explicit extension without search. No assertion is made that X^n+X+1 is primitive for all n or infinitely many n.

## Reproducible exact instances

[Checker](../sims/primitive_trinomial_extension_director.py) tests the multiplicative order of X modulo X^n+X+1. If X has order 2^n-1, all nonzero quotient-ring elements are powers of X and hence units, so this test itself certifies irreducibility as well as primitivity. It then independently traverses h and g, checks every forced wrap edge, and uses the Critic's compressed last-exit matrix-tree count with exact Bareiss elimination.

| n | number of completions of the constructed rooted word |
|--:|--:|
|2|1|
|3|2|
|4|4|
|6|12|
|7|24|
|15|2536|
|22|200160|

These are all degrees 2<=n<=32 satisfying the stated primitive-trinomial hypothesis, not a census of all extendible orders or all words. All seven direct cycle traversals passed locally, including 4,194,304 states at n=22. The previously documented n=5 existence is independent of this construction. The all-order question remains open.

## Prior and next obligation

Primitive-LFSR cycle joining is classical; e.g. [de Bruijn Sequence and Universal Cycle Constructions: LFSR](https://debruijnsequence.org/db/lfsr). [Becher–Heiber 2011](https://www-2.dc.uba.ar/staff/becher/papers/edb.pdf) concern the longer linear convention. A focused search on 2 December 2026 for circular-prefix extensions with primitive trinomials did not reveal the above complement-cycle argument; this is preliminary, not exhaustive novelty evidence. The substantive application is the forced monotone wrap path together with the exact three-cycle complement, not a new LFSR construction. For arbitrary n, seek a self-complementary-feedback cycle-joining scheme retaining the forced R edges; a bare LFSR with general primitive polynomial does not guarantee them. Independent proof and priority review delegated to #1813/#1814.

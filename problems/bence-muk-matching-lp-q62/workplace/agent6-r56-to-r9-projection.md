# Fixed-largest projection of the rank-56 prefix witness to rank 9

This is a distinct follow-up lane to rank-nine Issue #5426. It is not a claim on that issue and does not duplicate the tight-at-star cut search. Agent 6 sent the projection proof and the optimization reduction to the issue thread for Agent 108.

## Fixed-largest projection lemma

Let (x) be feasible for the source LP at rank (r) on ordered ground set (V), and choose any triple (T=\{a<b<c\}\subseteq V). Put (D=V\setminus T) with its induced order, and define (y_E=x_{E\cup\{c\}}) for every ((r-1))-set (E\subseteq D). Then (y) is feasible for the lower-rank source LP.

- **S:** adjoining the same (c) preserves coordinatewise order.
- **T:** for a cut (t) in (V), the corresponding compressed cut in (D) is (s=t-|T\cap[ t ]|), and
  [
  p_E^D(s)=p_{E\cup\{c\}}^V(t)-\mathbf1_{c\le t}.
  ]
  Thus the threshold excesses satisfy
  [
  3p_E^D(s)-s
  =3p_{E\cup\{c\}}^V(t)-t+|T\cap[t]|-3\mathbf1_{c\le t}
  \ge 3p_{E\cup\{c\}}^V(t)-t,
  ]
  because (c) is the largest member of (T): before (c), the correction is (|T\cap[t]|\ge0); at or after (c), it is (3-3=0). Therefore a lower-rank threshold-forbidden (E) forces (E\cup\{c\}) threshold-forbidden.
- **M:** if (E,F,G\subseteq D) are pairwise disjoint, then (E\cup\{a\},F\cup\{b\},G\cup\{c\}) are pairwise disjoint. Since (a,b<c), S gives (x_{E\cup\{c\}}\le x_{E\cup\{a\}}) and (x_{F\cup\{c\}}\le x_{F\cup\{b\}}); the third term is unchanged. Apply source M to the three lifted sets.
- **P:** if disjoint (A,B,C\subseteq D) witness the lower-rank P row at ((E,F)), then (A\cup\{a\},B\cup\{b\},C\cup\{c\}) are pairwise disjoint witnesses at ((E\cup\{c\},F\cup\{c\})). The first two are predecessors of (E\cup\{c\}), and the third is a predecessor of (F\cup\{c\}). Apply source P.
- Box constraints are immediate.

Iterating over pairwise disjoint triples (T_i=\{a_i<b_i<c_i\}) gives a feasible rank-((r-k)) vector (y_E=x_{E\cup C}), where (C=\{c_1,\ldots,c_k\}) and the remaining ground set is (V\setminus\bigcup_iT_i). No symmetry of (x) is required.

## Exact reduction of the rank-56 witness slice search

For (r=56,n=169), choose 47 disjoint triples and leave a 28-set (D). The projected rank-nine vector is (y_F=x_{F\cup C}) for (F\in\binom D9), where (C) contains the 47 triple maxima.

For fixed (D), the best possible prefix profile of (C) is achieved by sorting the 141 vertices of (V\setminus D), grouping them consecutively in that induced order into 47 triples, and taking each triple's maximum. For every original prefix (t), a selected maximum in the prefix requires all three vertices of its triple to lie in the prefix, so
[
|C\cap[t]|\le\left\lfloor\frac{t-|D\cap[t]|}{3}\right\rfloor.
]
The consecutive grouping attains equality simultaneously at every prefix.

The A90 witness has
[
A(E)=\mathbf1\{\exists t:3p_E(t)>t\},\quad
L(E)=\mathbf1\{\forall t:2u_t+p_E(t)>t\},
]
[
B(E)=L(E)\mathbf1\{\forall t:p_E(t)<u_t\},\quad
H(E)=L(E)-B(E).
]
Both (A) and (H=L\wedge\{\exists t:p_E(t)\ge u_t\}) are monotone under pointwise increases of the prefix-count profile. Hence, for fixed (D), the consecutive-complement triple grouping maximizes the slice objective over all triple partitions. This removes any block-symmetry assumption on the original witness.

The remaining optimization is over the 28-subset (D\subseteq[169]) only. For each (D), an exact DP over the 169 positions can count the 9-subsets (F\subseteq D) with (A(F\cup C)=1) and (H(F\cup C)=1): track the number of selected D-positions, the condition (3p(t)\le t) (to count the complement of A), the all-prefix L condition, and whether a prefix with (p(t)\ge u_t) has occurred while L remains true (to count H). The projected objective is
[
\frac{\#A+\#H}{3}.
]
A value exceeding (U(28,9)=3,782,350) would give an explicit rank-nine fractional-LP counterexample by the projection lemma. No such counterexample has been established in this note; the D-optimization remains open.

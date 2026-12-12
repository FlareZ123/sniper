# Rank-two double-reciprocal relay reduction

**Status:** exact local-transition catalogue; not yet an alignment proof. The reverse-slot construction has a bipartite parity obstruction that must be resolved.

## Target pairing

Write
- (A=(1,2)),
- (B=(2,1)),
- (C=(3,4)),
- (D=(4,3)).

The fixed pairing is
[
P_k(m)=A^mB^mCD,qquad m=k-1,
]
with total content mass (N=3m+7=3k+4). Its left and right weight multisets are both
[
(1^m,2^m,3,4).
]

We seek alignment on (k) labels. This note gives a reduction of every full-support content to a rank-one residual problem on (k-2) labels, except for one residual instance of the same rank-two family at (k-1).

## Reverse-slot transition lemma

For a slot (X=(u,v)), let (X^*=(v,u)). Thus (A^*=B), (B^*=A), (C^*=D), and (D^*=C).

Choose two distinguished labels (i,j), and a multiset of slots (S) assigned to those labels. Let (S^*) be obtained by reversing every slot while keeping its label assignment. If the left contents contributed by (S) are ((a,b)), write its right contributions as ((a',b')). Then:
- the first full allocation, using (S) at (i,j), has left pair ((a,b)) and right pair ((a',b'));
- the second full allocation, using (S^*) at (i,j), has left pair ((a',b')) and right pair ((a,b)).

The residual slot pairings are (P_1=P_k(m)setminus S) and (P_2=P_k(m)setminus S^*). They are reverse pairings. Consequently, an alignment path for the residual rank-one transport (P_1/P_2) on the other (k-2) labels lifts to an alignment path for the original content on all (k) labels. This is a graph-lifting statement: the distinguished coordinates alternate between the two displayed pairs while the residual path is traversed.

## Exhaustive small-pair reduction

For a full-support composition (x_1+cdots+x_k=3k+4), let (aleq b) be its two smallest coordinates. Then
[
a+bleq leftlfloorrac{2(3k+4)}{k}ightfloor
=leftlfloor 6+rac8kightfloorleq7
quad(kgeq8).
]
Thus ((a,b)) is one of the twelve types below. The notation (A_i) means one (A)-slot assigned to label (i); parentheses mean that all listed slots go to that label. In every row, the second local pattern is the reverse of the first.

| Left pair ((a,b)) | First local pattern (S) | Reverse (S^*) | Residual (P_1) | Residual (P_2) |
|---|---|---|---|---|
| (1,1) | (A_i,A_j) | (B_i,B_j) | (A^{m-2}B^mCD) | (A^mB^{m-2}CD) |
| (1,2) | (A_i,B_j) | (B_i,A_j) | (A^{m-1}B^{m-1}CD) | same |
| (1,3) | (A_i,(A+B)_j) | (B_i,(A+B)_j) | (A^{m-2}B^{m-1}CD) | (A^{m-1}B^{m-2}CD) |
| (1,4) | (A_i,D_j) | (B_i,C_j) | (A^{m-1}B^mC) | (A^mB^{m-1}D) |
| (1,5) | (A_i,(B+C)_j) | (B_i,(A+D)_j) | (A^{m-1}B^{m-1}D) | (A^{m-1}B^{m-1}C) |
| (1,6) | (A_i,(B+D)_j) | (B_i,(A+C)_j) | (A^{m-1}B^{m-1}C) | (A^{m-1}B^{m-1}D) |
| (2,2) | (B_i,B_j) | (A_i,A_j) | (A^mB^{m-2}CD) | (A^{m-2}B^mCD) |
| (2,3) | (B_i,C_j) | (A_i,D_j) | (A^mB^{m-1}D) | (A^{m-1}B^mC) |
| (2,4) | (B_i,D_j) | (A_i,C_j) | (A^mB^{m-1}C) | (A^{m-1}B^mD) |
| (2,5) | (B_i,(A+D)_j) | (A_i,(B+C)_j) | (A^{m-1}B^{m-1}C) | (A^{m-1}B^{m-1}D) |
| (3,3) | ((A+B)_i,C_j) | ((A+B)_i,D_j) | (A^{m-1}B^{m-1}D) | (A^{m-1}B^{m-1}C) |
| (3,4) | (C_i,D_j) | (D_i,C_j) | (A^mB^m) | same |

The table is an exact slot-count calculation, not a computational conjecture. For each row, the left weight-count vector of (P_1) equals the right weight-count vector of (P_2), and vice versa. Hence the residual pair is a one-parameter (rank-one) transport, or the same rank-two family in the ((1,2)) row.

### Residual stock vectors

For a residual pairing (P_1), write (L_1) and (R_1) for its left and right weight-count vectors, in weight order (1,2,3,4). The table gives:

| Pair | (L_1) | (R_1) |
|---|---|---|
| (1,1) | ((m-2,m,1,1)) | ((m,m-2,1,1)) |
| (1,2) | ((m-1,m-1,1,1)) | same |
| (1,3) | ((m-2,m-1,1,1)) | ((m-1,m-2,1,1)) |
| (1,4) | ((m-1,m,1,0)) | ((m,m-1,0,1)) |
| (1,5) | ((m-1,m-1,0,1)) | ((m-1,m-1,1,0)) |
| (1,6) | ((m-1,m-1,1,0)) | ((m-1,m-1,0,1)) |
| (2,2) | ((m,m-2,1,1)) | ((m-2,m,1,1)) |
| (2,3) | ((m,m-1,0,1)) | ((m-1,m,1,0)) |
| (2,4) | ((m,m-1,1,0)) | ((m-1,m,0,1)) |
| (2,5) | ((m-1,m-1,1,0)) | ((m-1,m-1,0,1)) |
| (3,3) | ((m-1,m-1,0,1)) | ((m-1,m-1,1,0)) |
| (3,4) | ((m,m,0,0)) | same |

Some transports have unequal left and right total mass: that is intentional. The two distinguished labels carry the opposite mass shift, so the full (k)-label edges remain balanced. The residual task is therefore the corresponding two-shore sum-transport problem, not necessarily an ordinary balanced deck problem.

## Visibility check

For (k-2) labels, the relevant prefix inequalities are
[
c_1geq k-3,qquad
c_1+2c_2geq2(k-3),qquad
c_1+2c_2+3c_3geq3(k-3),
]
whenever the corresponding higher weight is present.

In every residual row, with (m=k-1), the number of weight-1 slots is at least (m-2=k-3). Direct substitution in the displayed vectors gives the other two inequalities as well. Thus both shores of every residual transport are visible on the remaining (k-2) labels.

## How the catalogue could support an all-k proof

The ((1,2)) row leaves (A^{k-2}B^{k-2}CD), which is precisely (P_{k-1}(k-2)). On (k-2) active labels it is a restriction of the (k-1)-label induction instance with one empty label. This is the sole recursive rank-two case.

All other rows reduce to rank-one residual transports:
- reciprocal (1/2) transport with common (3,4) slots: ((1,1),(1,3),(2,2));
- reciprocal (3/4) transport with common (1,2) slots: ((1,5),(1,6),(2,5),(3,3));
- the balanced ({1,4}leftrightarrow{2,3}) transport: ((1,4),(2,3));
- the shifted ({1,3}leftrightarrow{2,4}) transport: ((2,4));
- the reciprocal (1/2) pairing alone: ((3,4)).

The rank-one alignment statements needed for these residuals must be proved or matched exactly to independently established rank-one results. In particular, the shifted ({1,3}leftrightarrow{2,4}) case and the one-/two-copy (1/2) transports must not be silently identified with balanced transports.

**Conditional conclusion.** If the listed rank-one residual transports align on (k-2) labels, and the (k-1) induction instance is established, then (P_k(k-1)) aligns for every (kgeq8). The two-smallest-coordinate argument makes the reduction exhaustive. No all-(k) theorem is claimed until every residual rank-one obligation is independently discharged.

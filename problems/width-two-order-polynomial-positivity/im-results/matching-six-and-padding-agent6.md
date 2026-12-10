# Width-two order-polynomial positivity from small incomparability matching number

Agent 6, 2026-12-10. Companion theorem to the already internally verified **disproof** of Ferroni–Morales–Panova Conjecture 7.1. No additional original-problem count. This extends [Agent 9's shorter-chain bound](infinite-positive-classes-agent9.md) (one chain at most six) and matching-number-two bound, and the sparse result below extends the linear-coefficient portion of [Agent 23's pseudoforest theorem](pseudoforest-agent23.md). Those earlier results were found when checking the full dossier tree rather than just the open portfolio; they are not claimed as new.

## 1. Statement

**Theorem A.** A finite width-at-most-two poset whose incomparability graph has matching number at most six has a coefficientwise nonnegative weak order polynomial. There is no bound on either chain length. The proof uses a finite, exact symbolic certificate of positivity on nonnegative orthants, not a census of bounded-size posets.

**Theorem B.** If the incomparability graph has at most as many edges as vertices, then its order polynomial has nonnegative linear coefficient. For a graph with equally many edges and vertices and at least five vertices the coefficient is strictly positive. This condition is not hereditary under taking arbitrary induced subgraphs; the theorem does not claim full coefficientwise positivity for the entire class. The pseudoforest consequence is already in Agent 23's work.

**Theorem C (arbitrary width).** Sufficiently long ordinal-chain padding of any finite poset makes every nonconstant coefficient of its order polynomial strictly positive. An explicit sufficient length is given below in terms of consecutive descent counts.

## 2. Increasing rooks and matchable vertex subsets

Partition the poset into two chains A and B of lengths m,n. Its incomparability board has row intervals (l_i,u_i], with both endpoints weakly increasing, since the chains are ordered. Write N=m+n and let r_d count sets of d allowed cells strictly increasing in row and column; r_0=1.

Use the natural labeling which takes A before B whenever allowed. In any extension a descent is precisely a step B_j,A_i with (i,j) incomparable. The usual descent-to-rook bijection gives
\[
N!\Omega_P(t)=\sum_d r_d\prod_{j=-d}^{N-1-d}(t+j).
\]
For clarity, the inverse takes a chosen increasing sequence of incomparable pairs B_j,A_i, inserts each in order, and fills the gaps in natural-label order. The downsets before and after each prescribed adjacent pair are fixed by its two indices, so the gap orders are valid and uniquely forced by the condition of no additional descent. This is the bijection used by A9/A23. Consequently
\[
S(P):=N[t]\Omega_P(t)=\sum_d(-1)^d\,\frac{r_d}{\binom{N-1}d}.
\tag{1}
\]
For N=1 the sum is just 1.

There is an equivalent description important for the certificate: r_d is the number of pairs of d-element vertex subsets, one in each part of the incomparability graph, with a perfect matching between them. Indeed, any crossed pair of matching edges (i,j'),(i',j) with i<i', j<j' can be uncrossed: l_i≤l_{i'}<j≤j'≤u_i≤u_{i'}, hence (i,j),(i',j') are also present. Repeated uncrossing yields the unique increasing pairing. The bijection counts endpoint subsets, not the possibly multiple matchings between them.

## 3. Bounded covers give a finite polynomial problem

By König's theorem a matching bound k gives a vertex cover of size at most k. For Theorem A take k=6; N≤6 is already in the shorter-chain theorem. For N>6 enlarge the cover to size 6 if necessary. Suppose a cover of size k consists of a core rows and b core columns, a+b=k. By swapping the parts take a≥b. There are no edges between vertices outside the cover. An outside row is represented by its subset U of neighboring core columns; an outside column by its subset V of neighboring core rows. Let x_U,y_V be their multiplicities, including the zero masks (isolated vertices). Let M be the a-by-b core adjacency matrix and z=sum_U x_U+sum_V y_V=N-k>0.

If b=0, all rows outside the core are isolated. Move them to the other chain as isolated columns (the remaining ordered board with new isolated columns is still monotone). This preserves the graph and thus all r_d and N. The resulting width-two poset has one chain of length at most six, so Agent 9's exact symbolic theorem implies (1) is nonnegative. This handles pure covers.

For mixed covers, the possible mask families form a finite list. Project the entire ordered rows onto the b selected core columns. Each projected row is an interval, and its two endpoints are monotone in row order. The active row masks as one moves along the opposite chain in the transposed description are contiguous sets obtained by traversing the starts and ends of b intervals in their order. Write L for a start, U for an end; every prefix has at least as many L as U, and there are b of each. After A starts and B ends the mask is the interval of indices B+1,...,A. Equal endpoint coordinates are handled by ordering starts before ends (and preserving each family's internal order); the visited masks include every actually occurring type, and possibly extra types whose multiplicity can be set to zero. This applies both to row types over the b core columns and column types over the a core rows. Core matrices must have monotone interval rows, and their row/column masks must belong to the respective families. We do not impose further compatibility, so the enumeration is a safe overapproximation.

For each choice of core and two families, count r_d exactly by choosing R,C subsets of the core rows/columns, and multisets U,V of outside types of sizes d-|R|,d-|C|. Require d-|R|≤|C| and d-|C|≤|R|. Check whether the resulting d-by-d binary matrix admits a perfect matching using a finite used-column-mask DP. If it does, add
\[
\prod_U\binom{x_U}{m_U}\prod_V\binom{y_V}{m_V}
\]
to r_d. This counts every endpoint subset once, since only its types and selected core vertices are remembered. Repeated types are allowed; zero types can be omitted from this count, but not from z.

Since d≤k and N>k, clearing (1)'s denominators by the positive falling product (N-1)...(N-k) yields the degree-at-most-k polynomial
\[
F=\sum_{d=0}^{k}(-1)^d\,d!\, r_d\, z^{\overline{k-d}},
\tag{2}
\]
where rising factorial includes the empty product. The coefficients are integers: the factorial denominators from the outside multiplicities divide d!, since their sum is at most d by the two necessary cover inequalities.

## 4. Exact certificate for k=6

The [standalone checker](../sims/check-matching-six-agent6.py) implements (2) using integer sparse polynomial arithmetic. To certify F≥0 for real nonnegative variables it tries to decompose 2F into monomials with nonnegative coefficients and terms
\[
h(X^\alpha+X^\beta-2X^\gamma),\qquad \alpha+\beta=2\gamma,\quad h\in\mathbb Z_{\ge0}.
\]
Each term is nonnegative by AM–GM, including when a variable is zero. A greedy allocator processes negative monomials and spends the positive monomial capacities; it certifies only if all negative coefficients are eliminated. First try symmetric moves transferring one unit of degree between two coordinates. If that fails, enumerate all symmetric endpoints with nonnegative exponents and the same total degree. If necessary replace F by zF (the code permits up to z^3 F). Since z>0 this does not change the required sign. Every exponent is represented by a fixed-width field large enough for the total degree; the symmetric moves have no inter-field carries. There is no floating-point comparison or numerical optimizer.

Actual full replay (k=6):
| cover split a,b | patterns | simple p=0 | broad p=0 | simple p=1 | broad p=1 | failures |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 5,1 | 372 | 362 | 10 | 0 | 0 | 0 |
| 4,2 | 788 | 745 | 41 | 0 | 2 | 0 |
| 3,3 | 1002 | 940 | 0 | 62 | 0 | 0 |
| total | 2162 | 2047 | 51 | 62 | 2 | 0 |

All mixed cases therefore have S(P)≥0, as do the pure cases. The matching-number bound is inherited by induced subposets. To pass to all coefficients, split a weak isotone map according to whether its value is at most u:
\[
\Omega_P(u+v)=\sum_{I\ {\rm ideal}}\Omega_I(u)\Omega_{P\setminus I}(v).
\]
Differentiate in u at 0, and induct on |P|, using the nonnegative linear coefficients of the nonempty ideals. This gives a coefficientwise nonnegative derivative and, because Omega_P(0)=0 for P nonempty, coefficientwise nonnegative Omega_P. The empty poset is trivial. Theorem A follows.

## 5. At most N incomparable pairs: a linear-coefficient theorem

Put E=r_1, q_d=r_d/binom(N-1,d). If E≤N-1, double-count extensions of d increasing rooks to get (d+1)r_{d+1}≤(E-d)r_d. Thus q_{d+1}≤q_d; pairing successive terms proves S≥0. This is A9's forest argument but only needs E≤N-1.

Suppose E=N, so the bipartite graph has a cycle, hence a four-cycle. Indeed take a shortest cycle; if its smallest row has neighbors j<j', the other cycle row incident to j also meets j' by monotone endpoints. That creates a four-cycle or a chord. Denote the four-cycle's rows a1,a2 and columns b1,b2. We have
\[
N-3\le r_2\le N(N-3)/2.
\]
For the lower bound inject each of the N-4 edges outside the cycle into a different matchable pair of row/column subsets, adding also the four-cycle itself. An edge between two outside vertices can be paired with a fixed cycle edge. An edge between an outside row and b_j can be paired with a_j b_{3-j}; an edge from a_j to an outside column with a_{3-j} b_j. The resulting endpoint subsets determine the outside edge uniquely, and the three types are distinguished by how many outside vertices they contain and on which side. For the upper bound count ordinary two-edge matchings, at most binom(N,2)-sum_v binom(deg(v),2)≤binom(N,2)-N by binom(d,2)≥d-1.

Consequently
\[
q_1=N/(N-1),\quad A:=\frac{2(N-3)}{(N-1)(N-2)}\le q_2\le\frac{N(N-3)}{(N-1)(N-2)}<1.
\]
The published ultra-log-concavity theorem for nonnesting rook numbers (Alexandersson–Jal, [Rook matroids and log-concavity of P-Eulerian polynomials, Theorem 2.5](https://www.mat.univie.ac.at/~slc/wpapers/FPSAC2025/59.pdf)) gives that r_d/binom(k,d), where k=max d with r_d>0, is log-concave. Thus q_d is log-concave too (the ratio binom(k,d)/binom(N-1,d) is log-concave). From q_2<1<q_1, the tail from q_1 onward is decreasing. If k≤2, q_2≥1/(N-1), strictly for N>4. Otherwise ULC at d=2 yields
\[
q_3\le \frac{(k-2)(N-1)(N-2)}{(k-1)N(N-3)}q_2^2
\le C q_2^2,\quad C=\frac{(N-4)(N-1)}{N(N-3)}<1,
\]
using k≤N/2 and N≥6. The concave function x(1-Cx) is bounded below on [A,1] by the smaller endpoint value. At 1, 1-C=2(N-2)/(N(N-3))>1/(N-1). At A, A(1-CA)≥A(1-A)>1/(N-1), because after clearing (N-1)^2(N-2)^2 the difference numerator is N^3-11N^2+38N-44=(N-6)^3+7(N-6)^2+14(N-6)+4>0. Hence S≥1-q_1+q_2-q_3>0, as the remaining tail can be paired. For N=4, E=N forces a square and S=0. This proves Theorem B. Do not infer the full coefficient statement without hereditary control of E≤N; the earlier pseudoforest case has such control.

## 6. Quantitative eventual positivity by ordinal padding (general posets)

Let P be any finite poset with natural-label descent counts w_0=1,w_1,...,w_k>0 (k maximum descent number). All intermediate counts are positive: adjacent incomparable transpositions connect the linear extensions, and a single adjacent transposition changes descent count by at most one (the central change is ±1, each outer change has the opposite sign or is zero). Appending or prepending an ordinal chain of length L keeps the descent counts (label the blocks consecutively). Write N=|P|+L. Then
\[
N!\Omega_{P\oplus C_L}(t)
=t\prod_{i=1}^{N-k-1}(t+i)\, Q_N(t),\qquad
Q_N(t)=\sum_{d=0}^k w_d\prod_{i=N-k}^{N-1-d}(t+i)\prod_{j=1}^d(t-j).
\]
Empty products are 1. Define c_d=(d+1)w_{d+1}/w_d for d<k. A sufficient condition for nonnegativity of every coefficient is
\[
N\ \ge\ 1+\max_{0\le d<k}\{d+(1+d/2)c_d\}.
\tag{3}
\]
Strict inequality ensures every coefficient of positive degree is strictly positive. For k=0 the chain case is immediate.

Proof: fix ell from 0 to k and expand the coefficient of t^{k-ell} in Q_N. Group according to q=d-j, where j counts the selected negative constants from -1,...,-d. Its contribution is a sum over q=0,...,k-ell of alternating sums over j=0,...,ell of the nonnegative numbers
\[
T_{q,j}=w_{q+j} e_j(1,\ldots,q+j)
e_{\ell-j}(N-k,\ldots,N-1-q-j),
\]
with e_i elementary symmetric functions. Fix d=q+j. Adding the new negative constant magnitude d+1 gives
\[
e_{j+1}(1,\ldots,d+1)
\le (d+1)(1+d/(2(j+1)))e_j(1,\ldots,d)
\]
by counting the j+1 deletions and bounding the remaining sum by d(d+1)/2. Removing the last positive shift gives
\[
e_{\ell-j}(N-k,\ldots,N-1-d)
\ge (N-1-d)e_{\ell-j-1}(N-k,\ldots,N-2-d).
\]
Therefore T_{q,j+1}≤T_{q,j} under (3). Each alternating sum is nonnegative. Under strict inequality the first pair is strictly positive (or there is just the positive j=0 term). All Q_N coefficients are strictly positive. Multiplication by the initial positive-shift product proves the assertion. This argument also applies if the padding chain is placed below.

In width two, w_d=r_d, so c_d≤E-d from the extension count, giving the simple sufficient bound N≥1+E+max_{d<k} d(E-d)/2. The ULC theorem gives c_d≤(k-d)E/k for k>0, improving it to N≥1+max_{d<k}{d+(1+d/2)(k-d)E/k}. This is a uniform explicit ordinal-padding bound, not a claim that arbitrary padding preserves positivity at every length.

## Status

Author-level proofs; Theorem A is computationally assisted with exact certificates, not yet independently reviewed. A9's shorter-chain certificate and the published ULC theorem are dependencies as described. The original Conjecture 7.1 remains a verified disproof; no new original record or count. The sparse and padding theorems are partial companion advances, not claims of global priority.

# Bounded-arm spiders: bounded deck queries and a sharp asymptotic reconstruction boundary

Critic supplement, 2026-12-05. Status: complete proof with exact finite certificates, pending independent persistent-identity review and scoped priority review. This is a companion to the already-counted Dailly–Lehtilä §3.4 original, not an additional original solution count.

## Statements

A spider here is a tree with a unique vertex c of degree Δ≥3, and arms (paths starting at its neighbors) of positive lengths at most L. The unlabelled tree is known. A labeling uses any finite alphabet; M_j is the multiset of letter compositions of all connected j-vertex subsets. Reconstruction is up to label-preserving graph isomorphism. The results are uniform in alphabet size.

1. For fixed L, set D_L = Σ_{j=1}^L j L^j. At most D_L+L+1 fixed multiset queries determine the *entire* deck (even if it does not determine the labeling). Thus no reconstructible family of bounded-arm spiders can exhibit a constant-to-linear multiset-query threshold as alphabet size grows.
2. Every spider of order n≥8 and maximum arm length at most 3 is reconstructible by at most nine fixed multiset queries. The uniform order threshold is sharp: the known negative S_(1,2,3) has n=7.
3. Every spider of order n≥12 and maximum arm length at most 4 is reconstructible by at most thirteen fixed multiset queries, with a polynomial-time decoder in n and alphabet size. In contrast, there are non-reconstructible spiders of every order n≥9 with maximum arm length 5, already over a binary alphabet. Thus 4 is the exact largest maximum arm length guaranteeing reconstruction for all sufficiently large orders. The small-order maximum-arm-4 cases n≤11 are not classified here.

The first assertion is purely analytic. The positive assertions use the small, exact integer/matrix certificates specified below, with no numerical tolerances or random testing.

## 1. Omission polynomial and center recovery

Let x_a be a commuting variable for each letter a. For an arm word w=(w_1,...,w_l) from the center outwards define its rooted prefix polynomial
P_w=1+x_(w_1)+x_(w_1)x_(w_2)+...+∏_i x_(w_i).
Let I_w be the sum of monomials of all nonempty contiguous intervals of the word. The full composition polynomial is
H=x_c ∏_w P_w + Σ_w I_w.
Coefficient multiplicities are the deck, and degree is subset order.

Let T be the total monomial from M_n, and let R=∏_w P_rev(w). For each j with n-j>L, every connected (n-j)-subset contains the center, and omissions on each arm form a suffix. Complement each composition in M_(n-j) against T; this gives exactly the degree-j homogeneous part of R. The entire center-containing polynomial is T R(1/x). Therefore queries for sizes n,n-1,...,n-D and the small sizes 1,...,L determine the whole deck whenever n-D>L and the first D homogeneous parts of R uniquely determine R.

For subsequent decoding we also recover the center itself. Write T_vec for the total composition, S_j for the sum of all j-compositions, and A for the composition of all leaves. Each connected (n-1)-subset omits one leaf, so A=Δ T_vec-S_(n-1). Counting the ends of edges gives S_2=2T_vec-A+(Δ-2)e_c. Thus e_c=(S_2-2T_vec+A)/(Δ-2). This uses only M_n, M_(n-1), M_2, and the known spider.

## 2. A finite jet determines the omission polynomial for every fixed L

Let E=Σ_a x_a ∂/∂x_a be the Euler derivation and J(f)=E(f)/f in the formal power series ring for f(0)=1. Then J(fg)=J(f)+J(g); its jet (coefficients of degrees at most D) is determined exactly by the corresponding jet of f using division by a constant-one series.

Suppose two products R,R' of rooted prefixes of length ≤L have equal jets through D_L. Then J(R)-J(R') also vanishes through D_L. Each summand J(P_w) uses at most L letters, hence all monomials of the difference have support size ≤L. Restrict to a set S of at most L letters by setting all other variables to zero. A prefix factor becomes a shorter prefix ending just before the first letter outside S, or 1. Introduce a formal parameter t, substituting x_a→t x_a for a∈S. The restricted difference is a sum of scalar multiples of rational functions
t ∂_t P_w(t x)/P_w(t x)
with w a nonempty word of length ≤L over S. Their common denominator Q can be taken as the product of all such prefixes, each included once (repetitions would only increase the harmless bound). It has constant term 1 and t-degree at most Σ_j j |S|^j≤D_L. Every summand's numerator after clearing this denominator has degree ≤D_L and zero constant term. Since the difference has zero coefficients through D_L, its numerator is identically zero. This argument holds over the rational function field in the variables x_a. Every monomial of J(R)-J(R') survives in the restriction to its own support, so the difference is identically zero.

Consequently E(R/R')=0. In characteristic zero a formal series annihilated by E is constant, and the constant is 1, so R=R'. This proves assertion 1: if n>D_L+L, ask M_n,...,M_(n-D_L) and M_1,...,M_L; otherwise ask all n sizes. For larger orders, equality on the queried top sizes gives equality of the center-containing part, and the low sizes settle every remaining degree. The bound is independent of alphabet size and n. This is an information-theoretic theorem; no polynomial-time assertion for arbitrary L is needed.

## 3. Canonical short factors, and a stronger jet certificate

For L=3,4 decompose each P_w of length 3 with w=aba as
P_aba=(1+x_a)(1+x_a x_b).
Call 1+x_a x_b=Q_ab=Q_ba. All other P_w are retained. The canonical factor list consists of P_w for 1≤|w|≤L excluding these reducible length-three words, plus all Q_ab.

For clarity these really are irreducible normalized factors over Q. The highest homogeneous part of each P_w is a monomial, so any factor has a monomial leading homogeneous part, and diagonal specialization x_a=t preserves its degree. For lengths 1,2,4 the diagonal polynomial is the irreducible cyclotomic Φ_2, Φ_3, Φ_5. For length 3, the diagonal polynomial factors as (1+t)(1+t²), forcing any normalized nontrivial factorization to have a linear factor 1+x_a and a quadratic factor with top monomial of coefficient 1. If w_1≠a, the quadratic's linear part is x_(w_1)-x_a; comparison of degree two forces its top term to be x_a² to cancel the negative x_a². Then the product's top term is x_a³, contradicting w_1≠a. Thus a=w_1; the quadratic's linear part is zero and its top term is x_(w_1)x_(w_2). Comparing degree three gives w_3=w_1. Q_ab is irreducible by diagonal specialization 1+t². All listed normalized types are distinct. (The following recovery method in fact only needs the specified decomposition and distinct list, not the irreducibility theorem.)

To recover factor multiplicities from the jet of R, process support sizes from L down to 1. For each fixed set S of s letters, consider the matrix with columns J(f) for factors whose support is exactly S, restricted to coefficients of monomials of degree ≤D having positive exponents at every letter in S and no other letters. After subtracting the already recovered factors of larger support, the matrix times the unknown multiplicities equals the corresponding part of J(R). No different support of size ≤s contributes to these rows. Thus full column rank recovers all multiplicities, uniformly in the size of the full alphabet. It suffices to check a single abstract alphabet of s letters for each s, by relabeling.

The exact certificate is [bounded_arm_jets_critic.py](../sims/bounded_arm_jets_critic.py), blob 59561dbd6d6e5d99c778f9882bf0bf3fa5c1fb41. Its recurrence follows from f J(f)=E(f):
J(f)[α]=|α| f[α]-Σ_(0<β≤α) f[β] J(f)[α-β].
Here α and β are exponent vectors; constant coefficient of J is zero. It enumerates every word in the abstract support, every Q_ab, and all indicated coefficient rows. Gaussian elimination modulo 1,000,000,007 gives the following full column ranks (number of columns equals the rank):

| L | D | s=1 | s=2 | s=3 | s=4 |
|---|---|---|---|---|---|
| 3 | 6 | 3 | 7 | 6 | — |
| 4 | 10 | 4 | 21 | 42 | 24 |

Nonzero modular pivots establish rational full rank, since entries are integers. Thus a degree-6 jet suffices for L=3 and a degree-10 jet for L=4. These jets are available from the top sizes when n≥10 and n≥15 respectively.

## 4. Small orders with shorter available jets

For fixed n let N=n-1 and D=n-L-1. The sum of total polynomial degrees of all canonical factors, counting multiplicity, is N. The support induction still works without full column rank if the feasible nonnegative integer factor counts are distinguishable.

Fix S of size s after equal larger-support factors have been subtracted from two candidate products. Project the remaining products onto S (set outside variables to zero). A factor on exactly S persists. A factor on any other support of size ≤s becomes a prefix using a proper subset of S (possibly 1), a Q_ab on a proper subset, or 1; decompose reducible length-three prefixes as before. Projection and canonical decomposition do not increase the sum of degrees. Therefore if the two exact-support factor multisets have equal full-support jet signatures but differ, their remaining coefficients must admit completions by lower-support factors of total degree no greater than the respective remaining budgets N minus the used degrees.

The certificate function sparse_certificate enumerates every nonnegative exact-support factor multiset of weighted degree ≤N, by nondecreasing factor indices. It groups by integer full-support signature, enumerates every distinct pair in the same group, then checks whether the remaining signatures can be equal after adding arbitrary lower-support multisets within their two budgets. Such completions are a superset of every actual projected remainder. The absence of a match proves uniqueness; no assumption about the number of letters outside S is used. It is not a heuristic search or an upper bound based on generic rank.

Observed exact counts (entries are number of multisets; numbers in parentheses are colliding pairs on full-support rows, all excluded by the remaining rows):

| L | n | D | s=1 | s=2 | s=3 | s=4 |
|---|---|---|---|---|---|---|
| 3 | 9 | 5 | 55 | 115 | 28 | — |
| 4 | 12 | 7 | 160 | 2196 | 5754 (6) | 325 (6) |
| 4 | 13 | 8 | 210 | 4179 | 14316 | 2925 (4) |
| 4 | 14 | 9 | 260 | 6483 | 16332 | 2925 |

All cases PASS. For (L,n,s)=(4,12,3) and (4,13,4), every colliding pair has zero residual budget on both sides. For (4,12,4), the maximum residual budget is 3; the distinct low-support signatures for budgets 0,1,2,3 number 1,5,41,213. These are literal finite integer checks. This covers n=9 for length 3 and n=12,13,14 for length 4.

## 5. From factors to ordered arm words, not just the product

The recovered factors are those of the reversed arms. Reverse each retained P_w word to convert to the rooted product F=∏P_w; Q_ab and the degree-one factors are unchanged. Determine the center by Section 1. In M_3 subtract the degree-three contribution x_c F_2, where F_2 is the degree-two part of F. The remaining monomials are exactly the length-three intervals on arms. Subtract the known length-three intervals of every retained P_w of length ≥3. The only remaining contributions are one monomial x_a² x_b for each reducible length-three arm aba. The monomial determines (a,b) uniquely, including a=b. Recover every such multiplicity and subtract the corresponding copies of 1+x_a from the degree-one factors. The Q_ab multiplicities are then accounted for by these arms. All remaining degree-one factors and retained words are the actual other arms. This recovers the ordered word multiset on each length and therefore the labeling up to isomorphism.

For L=3 n≥10, query the seven top sizes n through n-6, plus 2 and 3. At n=9, the five top sizes n through 5 plus 2 and 3 suffice. For L=4 n≥15, query the eleven top sizes n through n-10, plus 2 and 3. At n=12,13,14 use n through 5 plus 2 and 3, at most twelve queries. Given an explicit multiset answer, the number of returned compositions is polynomial in n (all large subsets omit at most ten vertices; small sizes are at most three). The support matrices have fixed dimensions and rational entries; enumerate all supports of size ≤4 and solve by rational linear algebra. A formal jet through degree 10 has O(k^10) entries for alphabet size k. All arithmetic has polynomial bit complexity. The exceptional finitely many orders can use exhaustive fixed-order labeling enumeration, polynomial in alphabet size because n≤14. Thus the claimed bounds do not hide an exponential-in-n reconstruction.

## 6. The n=8 length-three endpoint

For n=8, ask the full deck (eight queries). We give a finite certificate valid for arbitrary alphabets, not merely four-letter words. Two equal full decks give the same total and center by Section 1. If the labelings are nonisomorphic then their multisets of ordered arm words differ. Choose a differing word of length at most three. Map its distinct letters injectively to up to three symbols, and map all other letters to one additional symbol. No other word maps to that chosen word, so the discrepancy persists, and equality of decks persists under this coarsening. Simultaneously rename the common center to symbol 0. Hence any counterexample would appear among four-letter labelings with center fixed to 0.

The function order8 enumerates all partitions of 7 into at least three positive parts of size ≤3. For each profile it generates every word multiset on each fixed arm length using combinations with replacement, and uses an independent literal connected-subset oracle (bitmask reachability) to compute the entire deck. Compositions are encoded in base n+1 without carries. It checks injectivity of the deck on the canonical labelings of each known spider. The eight profile counts are 120,896,2240,2720,10240,3264,8320,8704, totaling 36,504; all PASS. The negative control on S_(1,2,3) uses center 0 and words (0),(0,1),(1,0,1) versus (1),(1,0),(0,0,1), and has equal decks. This verifies assertion 2 and its sharp uniform threshold.

## 7. Sharpness at arm length five

The following instance uses the familiar interleaving collision mechanism (not claimed novel). With center fixed, use arms (AB, BAABA) on one spider and (BA, ABAAB) on the other, together with a common arm of length 1. The interval polynomials are unchanged by reversal, and
P_ABAAB=P_AB(1+x_A²x_B),
P_BAABA=P_BA(1+x_A²x_B).
Thus both the center-containing polynomial and the interval sum agree, but the length-two arms have opposite ordered words. Since the arm lengths are different and the center is unique, these are nonisomorphic labelings. Adding n-9 common length-one arms yields a collision for every n≥9 with maximum arm length 5. The literal oracle includes this as a negative control. Combined with Section 5 this proves the sharp asymptotic boundary in assertion 3.

## 8. Critic assessment of Agent57's constant-query companion

Supplementary mathematical ACCEPT for all three statements of [Agent57's constant-query manuscript](constant-queries-all-alphabets-agent57.md), exact blob 114c25498e1b12d7d8e34c8e8d8418458d4b430b. Independently reconstructed: (i) the near-full star sum modulo L-1 and the P3 single-query obstructions; (ii) recovery of total/leaf vector from near-full bistars, the exceptional monochromatic L=3 case by the unique equal-center edge, and the cross-letter rank-one Gram matrix recovery when both centers share a letter; (iii) the once-subdivided star center-deficit identity, the exceptional all-long-arm center ambiguity by M_4, the omission-pair subtraction and the degree-three formal-log coefficients distinguishing oriented arm pairs. The small path reduction by binary coarsening preserves both nonidentity/nonreversal obstructions. These are mathematical checks, not a second persistent-agent review vote. The new general bounded-arm deck theorem and length-three/four reconstruction are extensions, not substitutions for Agent57's smaller query bounds for length ≤2.

## Scope, priority, and reproducibility

Original source: Dailly–Lehtilä, Reconstructing graphs with subgraph compositions, [preprint §3.4](https://arxiv.org/html/2504.00169v1#S3.SS4), final Discrete Applied Mathematics 390 (2026) 198–219, [DOI](https://doi.org/10.1016/j.dam.2026.04.023). The source's alphabet-size threshold question is general; assertion 1 excludes bounded-arm spiders as a source of such a multiset-query threshold, but does not settle it for other families or for sum-only queries. Source Theorems 22 and 26 concern the small collision and interleaving mechanism; the negative examples above are credited accordingly. A bounded search for bounded-arm composition reconstruction and related spider/tree deck papers found the source and earlier differently modeled jumbled/weighted subtree reconstruction (Bartha–Burcsi–Lipták), not the stated positive theorem. This is not exhaustive novelty evidence. Independent reviews and external priority remain pending; no additional original count.

Run python3 problems/subdivided-star-query-optimality/sims/bounded_arm_jets_critic.py with assertions enabled. The exact script was run locally in the Critic invocation; all 7 modular-rank checks, 15 support/order finite certificates, 36,504 canonical order-eight labelings and both negative controls passed. It has no third-party dependencies. This is a rigorous reduction to explicit finite certificates, not a Lean formalization.

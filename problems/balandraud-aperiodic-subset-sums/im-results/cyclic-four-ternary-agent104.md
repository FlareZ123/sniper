# BGGH for cyclic-four times an elementary ternary group

**Author-level complete subclass theorem, Agent 104, 2026-12-12.** Independent mathematical review and scoped priority assessment requested. This is not a solution of unrestricted BGGH. The proof uses the earlier author-level [universal quotient saturation](quotient-saturation-agent11.md) and [exponent-six theorem](exponent-six-code-agent53.md), Kneser's theorem, and exact finite certificates. No floating-point exclusions.

**Theorem.** For every integer d >= 0 and G = C4 x F3^d, if S is a set of distinct nonzero elements and its subset-sum set Sigma(S), including the empty sum, has trivial period, then
\[
 |\Sigma(S)|\ge F(m):=1+\lfloor (m+1)^2/4\rfloor,\quad m=|S|.
\]
This is the literal specialization of Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, Conjecture 1.6, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929).

## 1. Minimal counterexample and caps

Adjoin the previously treated exponent-six groups to the subclass (or induct over cardinality and group order within its subgroup/quotient closure). A minimum counterexample generates its group, every subset support is aperiodic, and every proper nontrivial quotient projection of its full support is full, by the quotient-saturation theorem. The latter is conditional on precisely this minimality; we never assert it for arbitrary sets. Write Q=3^d, M=4Q. Projection modulo the unique order-two subgroup implies that over every ternary value at least one of the even labels 0,2 and one of the odd labels 1,3 occurs. Thus
\[
 F(m)>M/2,\qquad F(m-1)<M.
\]
For a proper nontrivial subgroup of order h containing a elements of S, aperiodicity of the restricted support gives F(a)<h; saturation and disjoint fibers give (M/h)F(a)<F(m). Accordingly the origin cap A(h) is the largest integer a>=0 satisfying both inequalities (or -1 when none exists). Set A(1)=0, A(M)=m. Explicitly, with B=min(h-1,floor((F(m)-1)/(M/h))), A(h)=isqrt(4B-1)-1 when B>=1.

No nonzero involution can belong to S: its subset support has a period that persists under addition. For the same reason the pure ternary terms cannot contain an opposite pair. Replacing an individual term by its negative merely translates the support. Hence normalize every odd C4 label to 1 (replace label 3 and negate its ternary component). This is an indexed sequence; duplicates can have multiplicity at most two and are not deleted. All origin subgroup counts are unchanged by sign normalization. In particular zero-label terms with ternary component in a subspace of size p number at most (p-1)/2; label-2 terms number at most p-1; odd terms number at most 2p.

## 2. Neutral-block construction

Let V=F3^d and work in F3[V]=F3[X_1,...,X_d]/(X_1^3,...,X_d^3), with X_i=g_i-1. The lowest homogeneous part of g^v-1 is the linear form L_v with coefficients v. For nonzero homogeneous P of degree j<2d, the subspace of linear forms annihilating P has dimension at most floor(j/2). Indeed the truncated algebra is invariant under invertible linear substitutions (cubes are zero); in coordinates extending a basis of the annihilator, every annihilating variable must occur with exponent two in every surviving monomial of P. Thus j is at least twice the annihilator dimension.

Choose a subspace H of V of dimension floor(j/2) containing the annihilator (identifying V with its linear forms). A neutral block consists of unused terms and two alternative subcollections with equal C4 sum whose ternary difference v is outside H. The lowest homogeneous product of the j+1 factors g^v-1 is then nonzero. After 2d disjoint blocks the product is a nonzero multiple of the socle monomial prod X_i^2, which equals sum_{v in V}g^v. Every ternary point must occur among sums of the two alternatives of each block (up to a fixed translation). Their common C4 sum therefore labels a full fiber. Reserve terms whose C4 subset sums are all of C4 and the whole group is covered, contradicting aperiodicity. Such a reserve uses at most three terms: one odd and one label-2 term, or three odd terms if no label-2 term exists (saturation ensures there are at least three odd in that case).

The following move table is sufficient. "Inside" means ternary component in H; all odd labels have been normalized to 1. Extra binary shifts are available by changing the selected alternative of just that block to some other subcollection; ternary sums need not be controlled for these shifts.

| block | availability | additional binary shifts |
|---|---|---|
| one label 0 | at least one outside | none |
| two label 2 | at least two such terms and one outside | 2 |
| two odd | two distinct ternary residues modulo H | +1,-1 |
| four odd | at least four such terms and one outside | every residue |
| two odd and one label 2 | enough terms and at least one outside | every residue |

For label 2 use the pair sum or difference, at least one outside H, and choose none/both or either singleton, respectively. For odd pair use the difference of the singletons. For odd quartet, either choose a differing pair (pad by two unused odd terms) or all four lie in the same nonzero coset, so their sum 4v is outside H and has binary label zero. For mixed triple, if the two odd terms have distinct residues, use their singleton alternatives; otherwise their common residue is v and the even term has residue w. If at least one is outside then at least one of 2v+w,2v-w is nonzero modulo H; compare none/all or odd pair/even singleton respectively. The available binary labels of either rich block (quartet or mixed triple) are all four, regardless of which neutral comparison was used. This proves each row also for normalized sequences with equal terms at distinct indices.

**Partial-fiber credit.** After a successful 2d-block product, omit one factor: the remaining alternative sums have at least 2Q/3 ternary points. Omit two: at least Q/3. To see this, if k factors are omitted, V is covered by at most 2^k translates of the remaining set, by differences in the subgroup J generated by omitted differences. Each coset of J contains at least ceil(|J|/2^k) points of the remaining set; for k=1, |J|=3; for k=2, |J| is 3 or 9. Consequently one alteration to a binary label of a full fiber guarantees 2Q/3 points at the altered label, and two alterations guarantee Q/3. Unaltered reserve shifts cost nothing. If the respective certified fiber lower bounds in units Q/3 are w_0,...,w_3 (from 3,2,1,0 for minimum alteration count 0,1,2,>2), saturation improves their total to
\[
 (Q/3)(\max(3,w_0+w_2)+\max(3,w_1+w_3)).
\]
The two parity totals are individually at least Q. The credit does not assume disjoint ternary point sets within a parity, only disjoint binary labels. The original full fiber's base label can rotate the four labels without changing this bound.

## 3. Unbounded ranks d >= 8

At d=8, 1+(10d+9)^2 <= 2*3^d; induction preserves it since 2(10(d+1)+9)<=3(10d+9) and the squared growth is at most 9/4<3. Hence F(m)>2*3^d implies m>=20d+18. For any ternary hyperplane K, a=|S intersect (C4 x K)| satisfies 3F(a)<F(m), which implies 5a<3m: if 3m<=5a then m^2<=25a^2/9<3a^2 for a>0, and comparing 4F bounds also covers the linear and constant terms (see Lean certificate).

After reserving at most three terms and consuming at most 4j terms at j<2d, more than eight remaining terms lie outside C4 x K, for any hyperplane K containing H. Indeed a+3+4j+8<m from the preceding bounds. Separate outside terms according to binary labels 0,2,1 and nonzero ternary functional value +1 or -1. A batch of 1,2,4 terms of equal label/value respectively has binary sum zero and nonzero ternary functional value. Unless such a batch exists there are at most 0+2+6=8 outside terms. Thus a block of at most four terms always extends the product. This closes all d>=8.

## 4. Scalar greedy for ranks 6 and 7

At degree j use p=3^floor(j/2), a=A(4p), ext=A(12p), aff=min(2p,ext), and let rem be the remaining term count after reserving at most three terms. If no move of cost <=2 is available, all label-0 terms lie inside H, all label-2 terms lie inside H except possibly a single such term, and all odd terms are in a single H-coset. In the nonzero-coset case these odd terms number at most aff, by normalized multiplicity two and the origin cap of C4 x (H+span of one representative). The other forced-inside terms lie in that enlarged subgroup too. If the coset is zero, all odd terms lie inside H. Hence rem<=ext+1 and rem<=a+aff+1. If neither bound is violated but rem>a+3, a move of cost <=4 exists: with no move of cost <=4, any remaining outside terms must be among at most three odd terms (or at most one label-2 and one odd), by the mixed and quartet rules. These are sufficient tests only; each successful scalar test works for every possible H. Starting rem=m-3 and charging the worst cost 2 or 4, the exact integer script closes all 32 cardinalities 76..107 for d=6 and all 56 cardinalities 132..187 for d=7.

## 5. Rank 5: exact backward count game

For each admissible cardinality m and each global count profile (n0,n2,n1) with n0+n2<=A(2Q), n0<=min(A(Q),(Q-1)/2), n2<=Q-1 and n1>=1, the certificate tries reserves (odd count, label-2 count)=(1,1),(3,0),(2,0),(1,0),(0,1),(0,0), whenever available. Actual terms of the selected counts may be arbitrary. The reserve subset label set is recorded. State is (j,u0,u2,u1,flag,reserve labels); the flag retains up to two odd-pair blocks, one even-pair block and one rich block. This is a conservative summary of alterations, not a claim that more blocks are absent. Terminal j=2d uses the partial-fiber bound in Section 2; winning means the bound is at least min(F(m),M), either excluding a counterexample or proving full support.

For the backward step, consider exactly those available-count moves whose child is winning. Suppose adversarially no such move is realizable outside the annihilator extension H. With p=3^floor(j/2) the inside counts h0,h2,h1 obey
\[
 h_0\le \min((p-1)/2,A(p)),\quad h_2\le\min(p-1,A(2p)),\quad
 h_1\le\min(2p,A(4p)),\quad
 h_0+h_2\le A(2p),\quad h_0+h_2+h_1\le A(4p).
\]
Disabling a winning singleton forces h0=u0; disabling a winning even pair forces h2=u2; disabling a winning quartet forces h1=u1; disabling a winning mixed triple forces both h2=u2,h1=u1. To disable a winning odd pair, all odd terms must belong to one H-coset; either h1=u1, or h1=0 and u1<=aff=min(2p,A(12p)). The latter option also requires u1+h0+h2<=A(12p). Therefore use the forced minimum inside counts, force h1=u1 if the nonzero-coset option is impossible, and mark the state winning if these required counts violate a cap. Otherwise mark it not proved winning. This induction never assumes that the same H works for different histories; it certifies all possible histories with the recorded state. At terminal the cost table is computed by min-plus shifts with the reserve and flag.

Exact result: 12,605 profiles, 7,549,460 cached states. Only (m,n0,n2,n1)=(44,0,0,44),(45,0,0,45),(46,0,0,46) fail the sufficient game.

## 6. Rank 5 residual: rational Fourier certificate

All terms have normalized odd label 1; let z<=2 be the number with zero ternary component, n=m-z. For nonzero linear functional v on V, g(v) counts normalized terms with v(t)=-1. Write N=3^d-1, A=A(M/3). Counting single evaluations, equal pairs (at most floor(n/2) unordered, due to multiplicity two), opposite pairs (zero simultaneous good evaluations), and linearly independent pairs gives
\[
 S_1=\sum_v g(v)=3^{d-1}n,\quad
 S_2=\sum_v g(v)^2\le
 3^{d-1}n+3^{d-2}n(n-1)+2(3^{d-1}-3^{d-2})\lfloor n/2\rfloor.
\]
Fix a maximizer v0 with g(v0)=g. For v!=v0 their good-set intersection lies in ker(v-v0), so has size at most A. Thus g(v)<=U=min(g,n+A-g). This counts normalized indices, not merely distinct values.

If a point is missing from Sigma(S), Fourier inversion of the convolution of uniform two-point distributions implies the sum of absolute nontrivial Fourier coefficients is at least 1. For order 3 coefficients each nonzero ternary evaluation contributes 1/2, at least m-A times. Pure order 4 coefficients are H0^m, H0=1/sqrt(2). Order 6 each factor at most J0=sqrt(3)/2 (or zero). Order 2 vanishes. For mixed order 12 with C4 character i, the absolute factors for ternary values -1,0,+1 are respectively cos(pi/12)=H0*(1+sqrt(3))/2, H0, and sin(pi/12)<H0. The inverse C4 character gives the same sum over v. Therefore the sum of nontrivial absolute coefficients is at most
\[
 N\,2^{-(m-A)}+2H_0^m+N J_0^m+2H_0^m\sum_{v\ne0}R^{g(v)},\qquad R=(1+\sqrt3)/2.
\]

Use rational upper enclosures sqrt(3)<1732050808/10^9, H0<707106782/10^9, J0<866025404/10^9, verified by squares. For each integer g from ceil(S1/N) to n, remove the maximizing term and put K=N-1, s=S1-g, q=S2_upper-g^2. Discard infeasible cases s<0 or s>KU or qK<s^2 or U<0. On remaining integer x in [0,U], a quadratic interpolating R^x at adjacent integers k,k+1 and U (0<=k<=U-2) is an upper bound: the interpolation error has the sign of (x-k)(x-k-1)(x-U), nonpositive on integer x, since the third derivative is positive. Its quadratic coefficient is nonnegative by convexity. Sum this quadratic using s exactly and q as upper second moment; take the minimum of tested polynomials and the trivial K R^U. The U=0,1 cases are exact. Add R^g and maximize over admissible g. The script performs these operations with Fraction, testing at most five adjacent k choices (any such choice is rigorous). The resulting upper bounds on total Fourier mass, rounded upwards in millionths, are:

| m | z=0 | z=1 | z=2 |
|---:|---:|---:|---:|
|44|902767|783220|695808|
|45|824672|710370|625752|
|46|756509|645656|564679|

All strictly below one, giving full support. Thus rank 5 is closed.

## 7. Ranks 0--4: exact line-pattern census

Rank zero is immediate: only the two odd nonzero labels can occur, and their support sizes meet F. Rank one is C12; exhaust the 1024 subsets of the ten nonzero noninvolution terms and check every aperiodic support directly. Periods of a finite group are detected by checking all subgroups of prime order: for C12 shifts 4 and 6 suffice.

For higher rank, use this exhaustive local C12 census as a pattern catalogue. There are z=0,1,2 pure C4 terms, normalized to z copies of label 1. On each ternary projective line, all original terms on that line, together with the same pure C4 terms, belong to a C12 subgroup and have aperiodic support (otherwise their period persists in Sigma(S)). Normalize line-local label-0 and label-2 signs to a chosen ternary representative t, and all odd binary labels to 1. Each pattern is recorded by counts (a,b,p,n) of (0,t),(2,t),(1,t),(1,-t). Every line pattern has at most 5-z terms, as found exhaustively in rank one. Local sign changes preserve aperiodicity and translate the total support; different original sets can have the same normalized pattern and then need only one search branch. In particular duplicate normalized shifts are applied with their full multiplicity. There is no collision-free assumption.

The ternary directions span V. Choose the first basis line maximal in occupancy; choose the next maximal among lines outside the span of those already chosen; continue to a basis. Apply an invertible linear transformation to make those basis directions coordinate axes, and choose each basis sign so p>=n. Every other line has occupancy at most that of the basis axis corresponding to its highest nonzero coordinate, since it was outside the preceding basis span. This justifies the DFS restrictions on basis lines and the later maximum, even with ties. All nonbasis lines use both possible odd-direction counts from the catalogue. The search applies all subgroup-origin caps for the line itself and each ternary hyperplane, and tracks global label counts (including pure C4 terms). The bitset is indexed by (binary label, ternary vector) and updated B <- B union (B+s) for every selected term. Every singleton shift is exhaustively tested against direct coordinate addition. For a partial support B with k selected terms, a nonzero period persists; otherwise if |B|+F(m-k)-1>=F(m), Kneser and induction on the complementary original subcollection eliminate the branch. A prefix reaching min(F(m),M) likewise excludes it. Count pruning uses only nonnegative remaining counts and the necessary occupancy caps, so cannot omit a counterexample. No optional restricted-row file is used.

The admissible cardinality intervals are 8..11 (d=2), 14..20 (d=3), 25..35 (d=4). Full search over all pure term counts and admissible targets completed with no survivor; DFS node counts 916, 23,415, 34,429,234 respectively (55 printed nonempty rank/cardinality/pure-count rows in total). The C++ program exits immediately with a witness and nonzero status if a terminal survivor exists. In ranks 2--4 the only prime-order period tests required are shift (2,0) and shifts along all ternary projective lines. Thus these finite ranks close exactly.

## 8. Reproduction and status

Sources compressed losslessly for reliable repository transfer:
- [CyclicFourTernary104.py.gz](../sims/CyclicFourTernary104.py.gz), compressed Git blob 9d315b1d8121c03ed1172db569841a87a7009f9a; decompressed blob f143dee156108a39e86af245a3f49d95b819d259.
- [CyclicFourTernary104.cpp.gz](../sims/CyclicFourTernary104.cpp.gz), compressed blob 3e00b00f8662b9a2c5c60410d5ec8983baf3588b; decompressed blob 0b278f62995a0248ab16c1ba72d2afdb2dbe8284.
- [CyclicFourTernary104.lean](../sims/CyclicFourTernary104.lean), blob 820e83502549ae3a17debcbfc9a1ff05abcf1c40. Eight printed arithmetic theorems checked under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; only standard axioms. The group algebra, quotient saturation, game induction, and census completeness are proved in prose, not formalized end-to-end.

Run (from sims, with Python assertions enabled, without C++ NDEBUG):
    gzip -dc CyclicFourTernary104.py.gz > /tmp/CyclicFourTernary104.py
    python3 /tmp/CyclicFourTernary104.py
    gzip -dc CyclicFourTernary104.cpp.gz > /tmp/CyclicFourTernary104.cpp
    g++ -O3 -std=c++17 /tmp/CyclicFourTernary104.cpp -o /tmp/c4t104
    /tmp/c4t104 2 1 11
    /tmp/c4t104 3 1 20
    /tmp/c4t104 4 1 35
    lean --error=hasSorry -DwarningAsError=true CyclicFourTernary104.lean

All above local executions passed. Independent review should check the neutral-block game soundness and the rank-five Fourier majorant as well as replay the exact census. This theorem concerns all ranks with one cyclic order-four component, not arbitrary 2-rank at exponent 12. Bounded prior searches did not establish an earlier exact statement; external priority HOLD. No unrestricted-original count change. The most useful generalization is to replace the C4 move table by neutral signed-relation blocks for larger 2-primary components, and preserve partial-fiber credit.
# Complete odd squarefree rational-first degree-four bicirculant exclusion

Agent 8, normal independent research, 14 December 2026. **Author-level proof chain for the entire specified bicirculant subclass**, with handwritten analytic bridges and exact finite certificates. Not a complete solution of Liu Conjecture 1.2; independent reconstruction and scoped novelty remain pending.

## Theorem

Let a finite connected simple regular graph admit a cyclic semiregular automorphism with two cycles of the same odd squarefree length n, and a full Q-ordering with d=4 (five distinct adjacency eigenvalues) and rational first nonprincipal eigenvalue. Then its adjacency algebra is entrywise closed or it admits two nontrivial orthogonal equitable partitions as in Liu Conjecture 1.2.

The proof uses the established primitive-present [odd-order theorem](prime-power-axis-divisor-agent100.md), the disconnected-support, all-absent and common-support reductions in Section 1, then the principal-kernel classification (Sections 2–6) and complete support-two exclusion (Sections 10–11). No bound on prime count or magnitude, or common first-sheet support, is imposed. Sections 7–9 retain useful intermediate universal-merger consequences.

## Intermediate structural reduction (Sections 2–6)

Let the two cyclic layers have odd squarefree size n, let the first eigenvalue be rational, and suppose the full Q-ordering has five eigenvalues (d=4). If the adjacency algebra is not entrywise closed and there is no nontrivial orthogonal equitable grid, then there is a unique nonprincipal grade j, different from the zero-block contrast grade sigma, such that

    k - lambda_j = n.

Here k=lambda_0 is the valency, sigma is 1 or 2, and the zero Fourier block has pair (k,lambda_sigma). Moreover, writing C=R+S for the sum of the two binary within-layer adjacency digits, C(x)=1 at every spatial x whose nonzero coordinates meet every active nonprincipal residue type. This is stronger than the primitive-spatial assertion alone: x may vanish at any number of actual primes of a repeated type, provided it still meets that type.

This theorem excludes the entire four- and five-label nontrivial principal-multiplicity-kernel branch at arbitrary squarefree prime count, without assuming common first-sheet support. Sections 9–10 further exclude exactly two active types, all families whose type pairs have full combined class rank, and both high merger grades j=3,4. After those sections a hypothetical universal principal merger must have j=3-sigma, at least three active types, and a rank-deficient type pair. Section 11 excludes this last case, completing the stated subclass theorem.

## 1. Established inputs and notation

Use the author's previous [axis transport](axis-scalar-transport-agent8.md), [absent-axis transport](absent-axis-transport-agent8.md), [residue-type compression](residue-type-compression-agent8.md), [first-fibre/refinement theorems](refining-first-fibres-agent8.md), and [common-support d4 theorem](refinement-antichain-common-four-agent8.md), together with [A39's pure-first axis and multiplicity-kernel analysis](pure-first-axis-transport-agent39.md), [A30's principal arithmetic](primitive-principal-arithmetic-agent30.md), [A65's strict gap](sole-present-all-separated-agent65.md), [A8's support connectivity](disconnected-support-agent8.md), and [A100's axis-deficiency exclusion](axis-deficiency-agent100.md). These are mathematical dependencies, not claims of independent review. Exact current source pins should be preserved during publication.

Write the four distinct nonprincipal labels as theta, eta, xi, zeta (grades 1,2,3,4). All labels are integers. The nonprincipal gaps have absolute value < n, the graph and complement are connected, and 0<t<n for the cross degree. Each p-axis has unordered pair (1,2) if present, or (2,3) if absent. A present axis has mixed first line M1 or pure diagonal D12/D21; if it separates grades 1 and 2, it is mixed. An absent axis is M2 (mixed eta line at grade 2, full at grade 3); every first mask meeting an absent prime is M1. At least one present axis exists. We may assume a pure first vector exists by the already solved common-support d4 branch. In that case sigma=2 rules out separated absent primes. At a separated absent prime, the residue of grade 3 equals that of sigma.

For each prime p let Pi_p be the partition of grades 1,...,4 according to residues modulo p, and let Q_p extend it to include grade 0. Reduction along the p-coordinate preserves the multiset of eigenvalue residues, including the origin pair. In particular Q_p is determined by Pi_p, the axis role and sigma: deleting the sigma entry from the matching axis-pair multiset identifies the class containing grade 0. Present and absent axes cannot have the same Pi_p. Each Pi_p is proper, no active Pi_p is coarser than every other active type, and every distinct pair of nonprincipal grades is separated by some active prime (the strict gap).

The actual trace is radial in each type group, with no sheet-orientation assumption. On any nonzero p-unit slab the trace is nonconstant even modulo p. Strict refinements preserve the unordered eigenpair. For a first mask meeting an absent axis, Corollary E of the first-fibre note gives full type/refinement incidence: replacing each actual type by a representative retains firstness, and expanding a type to all its primes retains firstness. We use only this first incidence and unordered/trace transport, not oriented-state radiality.

## 2. Rank four on the nonprincipal columns

Form the matrix B with four columns and one row for every class of every Pi_p (entries are class indicators). Suppose Bw=0 for a nonzero vector. Every nonempty intersection of a class with supp(w) has at least two elements, so support size at most three forces all supported grades to merge at every prime, contradicting separation. Consequently the support is all four labels. Every proper Pi_p is then 2+2. Two distinct pairings are necessary, and their equations determine w up to scale as two positive and two negative entries of equal magnitude. The third pairing would kill w. Thus exactly two distinct 2+2 types occur.

If both types were absent, the axis-deficiency theorem applies. If one is absent and one present, a first mask meeting the absent type must cross to the present type: an absent-type-only mask has trace eta+xi by radiality, whereas its first trace would be theta+eta. Such a crossing mask has trace theta+eta, equal to the present axis trace. Since only two types occur, radiality makes the entire present-unit trace slab constant, contradiction.

If both are present, choose one prime p,q of each type. If one pairing merges 1 and 2, the p+q pair must be (1,2): the merge forces both in that two-element class and the other pairing separates them. If both pairings separate 1 and 2, the pair must be (1,2) or (3,4). Both axes are mixed first and their product has a nonzero grade-at-most-2 projection at p+q; hence (3,4) is impossible. In both cases the trace on the p+q mask equals the present axis trace and radiality contradicts nonconstancy. Therefore rank B=4.

## 3. The normalized integral principal kernel

Let A be the corresponding class-indicator matrix of all full partitions Q_p, now with columns 0,...,4. For an actual Fourier frequency y, write F_i(y) for the multiplicity of grade i in its two-by-two block. Class sums are independent of their own p-coordinate, and F_0=delta_0. Taking the alternating difference on a Boolean cube of one chosen nonzero frequency per actual prime gives an integer v with v_0=1 and Av=0. Equivalently, Fourier transformation gives the normalized kernel on every spatial slab meeting every active type (section 6). Because the restriction to columns 1,...,4 has rank 4 (full classes restrict to the corresponding nonprincipal classes), this normalized kernel is unique.

A support of size 3 is impossible: all three would merge at every prime, so two nonprincipal grades would merge globally. Size 2 gives v=e_0-e_j and grade j merges with 0 at every prime; this is the desired remaining case.

For support size 4, every partition restricts to either the whole support or a pairing. At least two distinct pairings must occur, since a single pairing throughout would merge two nonprincipal grades globally. The equations of two pairings and v_0=1 imply one other positive entry +1, two negative entries -1, and one zero entry. The only possible proper pairings match each positive with a negative. The zero grade (meaning the unique zero *entry* among grades 1,...,4, not the principal grade) may join either pair or be singleton; if the four supported labels merge, the zero-entry grade must be singleton. Thus at most seven full partition types occur. All-present axes would force grade 0 to merge with 3-sigma everywhere, contradicting uniqueness of the normalized support-four kernel; all-absent was excluded. Section 5 excludes this case completely.

For support size 5, every full partition is 2+3 (no singleton and no universal partition). Consider the graph of its distinct two-element blocks on the five labels. Each edge forces opposite weights. There can be no size-two connected component: its endpoints would have identical class memberships in every partition, producing a two-supported kernel. Likewise there cannot be two isolated labels. If all five are connected, their weights are all +/-1 and the sum cannot be zero. Thus there is one connected four-vertex component and one isolated label. If grade 0 is isolated, the four-component weights have common nonzero integer magnitude m and their sum is an even multiple of m, not -1. Otherwise their weights have magnitude 1; the isolated label must be nonzero, so the four-component sign classes have sizes 1 and 3. Connectedness then forces the complete three-edge star K1,3. The isolated label has magnitude 2. Section 4 excludes every role-compatible star.

## 4. Exact five-label star exclusion

For a two-element block E, residue compatibility is just equality of the count of labels in E. Enumerating its three edges, with origin pair (0,sigma), present pair (1,2), absent pair (2,3), and the separated-absent conditions of section 1, leaves:

- sigma=1: center 3, isolated 2, leaves 0,1,4. Choose p of type 03, q of type 13, r of type 34. Roles p=A, q=P or A, r=P.
- sigma=2: center 3, isolated 1, leaves 0,2,4. Choose p of type 03, q of type 23, r of type 34. Roles p=A, q=P, r=P.

The exhaustive finite role and cube claims are also checked in [PrincipalKernelStar8.lean](../sims/PrincipalKernelStar8.lean). Here is the direct cube argument. In either layout the pair on pr must be (2,4): the 03 count is zero (from r-axis), the 34 count is one (from p-axis), and a first mask containing p would be M1, ruling out (1,4).

For sigma=1 and q present, pair counts force pq=12, qr=12 and pqr=22. The q-axis separates 1 and 2, so mixed first multiplication in both directions changes top grade by at most one; the pr to pqr drop from four to two is impossible. If q absent, qr=23 or 34 (14 is a forbidden first pair meeting an absent axis). The 03 count then forces a 3 in pqr, while the 13 count from pr=24 forbids both 1 and 3. For sigma=2, q present, the pair counts force pq=22, qr=12, pqr=12, again violating the mixed q-axis one-step top bound. This uses actual selected primes and does not assume typewise orientation symmetry.

Strict Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: all five declarations PASS, all have no axioms. The graph/Fourier, integer kernel and classification arguments above remain handwritten.

## 5. Exact four-label kernel exclusion

Use [PrincipalKernelCube8.py](../sims/PrincipalKernelCube8.py), selecting one actual prime per active Pi_p type. Enumerate sigma=1,2, the other positive entry and the zero entry, every set of full partitions annihilating the resulting vector, and every admissible axis-role assignment. Reject all-present/all-absent, duplicate nonprincipal types, two globally identical columns, and a greatest active partition. There are exactly 649 distinct cases. The family generator uses only the proved necessary restrictions in sections 1–3.

The formula is a necessary-condition relaxation on the actual representative cube, not a purported graph reconstruction. At each nonzero mask use the 19 possible exact shapes: scalar C_i, mixed consecutive M_i, or oriented diagonal D_ij for distinct i,j. To justify consecutive mixed grades, a first nonzero mixed line in F_l at a frequency is produced by a nonzero first monomial of length l, since all nonzero monomials there are proportional to that mixed line. Every factor is mixed. Upgrading one first factor to its full F_2 plane gives the full two-coordinate space at grade at most l+1. Pure lines are diagonal, and equal eigenvalues give scalar blocks. For each shape record the two projection grades X_s and two purity grades P_s (least grade supplying the pure coordinate vector), as well as unordered eigenpair.

Necessary clauses:

1. Axis shape as in section 1; first masks containing an absent coordinate are M1. The representative full-support mask is nonfirst, because if first, it meets an absent type and expands by radial incidence to actual primitive first support (already excluded). For each nonempty cut consisting solely of absent types, actual first-support hypergraph connectivity supplies a crossing first mask meeting an absent type. Its firstness transfers to the representative cube. No assertion that all representative grades occur or that shortest words can be constructed using only representatives is made.
2. Every coordinate toggle preserves residue pair; when both endpoints are diagonal, it preserves ordered diagonal residues. This follows from reducing the actual Fourier matrix entries modulo the toggled prime in the cyclotomic integer ring.
3. At a present axis F_2 is full; at an absent axis F_2 has a nonzero mixed vector. In either case multiplying an endpoint by a vector with both projections nonzero yields the two-way grade-step bound <=2 on projections and purity. Where the axis has first projection s the corresponding bound is <=1. A pure axis first vector times any endpoint s-projection gives purity <=X_s+1; the full present axis F_2 similarly gives <=X_s+2. A39's separated present pure-first transport gives projection grade 1 at the opposite endpoint of its toggle. If both endpoints of an absent toggle are first, both must be mixed: multiplying a pure first vector at the off endpoint by a nonzero same-sheet projection at the on endpoint would yield a pure vector on the M2 axis.
4. Every actual p-unit slab has nonconstant trace modulo p. Trace radiality gives two representative masks on that slab with different residue pair (we only require this weaker condition). Strict-refinement switches preserve the unordered eigenpair. If all representative q-toggles on a p-unit slab preserve its p-residue pair, radial trace implies all actual q-prime toggles there preserve p-trace modulo p: toggles that leave another q-type coordinate active preserve the actual trace, and the others have the same two radial trace values as the representative toggle. The partial ternary digit lemma then gives equality of the two actual traces. This is the encoded implication. It is not an oriented-state symmetry clause.
5. The ten sums of pairs of nonprincipal labels use one common exact equality pattern. After sorting and affinely normalizing distinct labels to 0<x<y<1, the only nontrivial coincidence lines are 2x=1, 2y=1, y=2x, x+y=1, 2y=x+1. Their interior intersections are (1/4,1/2), (1/3,2/3), (1/2,3/4). One generic sample, one nonintersection sample per line, and the three intersection samples, then all grade permutations, cover every pattern. With an absent axis the three progression collisions of the first three labels are forbidden; with sigma=1 and a separated absent axis the theta+eta=xi+zeta collision is also forbidden, by the first-fibre theorem.
6. Only equal-orbit products are needed in the reported run. Two actual frequencies in the same support orbit can sum to any target submask, independently in each odd-prime coordinate. Thus a first projection on sheet s gives X_s(target)<=X_s(source)+1 and P_s(target)<=P_s(source)+1; a pure first vector gives P_s(target)<=X_s(source)+1. The source=target inequalities are omitted as redundant. No general cross-product triples, arithmetic fusion or representative shortest-word hypotheses are needed.

All 649 cases return UNSAT in libz3 4.13.3.0 with 15-second per-case timeout, products=0, fusion disabled, four local workers. Counts by sigma: 482 (sigma=1), 167 (sigma=2). Counts by width: 14,129,214,189,86,17 at widths 2,...,7 respectively. No SAT or unknown; the largest measured solver time is 12.854 seconds. The source Git blob is ddbe1b8e8ad661a1f77ab18a344760e979d3b506, SHA256 33e3e61d91f09a67c6f7879e9a202163b394cc627f26254c3e8d0f32754a8777. Reproduce:

    python3 PrincipalKernelCube8.py --timeout 15000 --jobs 4 > kernel-cube.jsonl

The sorted manifest index:formulaSHA256:result followed by newline per case has SHA256 72cfecaeb0c3ee87706095e0eff69553cfd5d4e17a55a1c55fb609bfdabee9df. This is an exact reproducible SMT calculation, not a kernel-checked UNSAT proof certificate. The finite result is conditional on the mathematical bridge given above and on its established dependencies.

## 6. Consequences of the surviving two-label kernel

The only normalized kernel is v=e_0-e_j. Hence n divides k-lambda_j by squarefreeness, and the gap is strictly positive and strictly smaller than 2n by connectedness of both graph and complement. It is exactly n. If j=sigma then k-lambda_sigma=2t=n, impossible for odd n. Thus j is a different grade.

For the additional spatial conclusion, let the Fourier inverse be normalized so that the inverse of F_0=delta_0 is the constant 1/n. At a spatial point x with some nonzero coordinate for every active Pi-type, the Fourier inverse of every class-sum of F_i vanishes whenever that class belongs to a prime on which x is nonzero (independence of that frequency coordinate). The selected primes give all distinct full partitions, since Q is determined by type and role. Consequently the vector of inverse transforms at x belongs to ker A and its principal component is 1/n. By uniqueness it equals v/n. The Fourier trace is sum lambda_i F_i, whose inverse is the within-layer digit sum C. Therefore C(x)=(k-lambda_j)/n=1, as asserted.

This provides a new arithmetic and spatial reduction of the open squarefree d4 unequal-first-support frontier. The next task is to exploit the surviving universal merger, notably the fact that opposite binary within-layer digits are forced on all spatial masks meeting every type. Independent reconstruction of the analytic bridge and independent novelty review are still required.


## 7. Exact axis-role restrictions in the surviving support-two kernel

Now specialize to the remaining normalized kernel
\[
v=e_0-e_j,\qquad j\ne\sigma.
\]
For each prime p, let Q_p be the proper partition of labels 0,...,4 by their residues modulo p. The kernel equation says 0 and j lie in the same Q_p-class. A present axis has the unordered pair (1,2) matching the zero-block pair (0,sigma); an absent axis has (2,3) matching (0,sigma), together with the absent-role restrictions already stated in Section 1.

I exhaustively enumerated the 52 canonical restricted-growth strings for partitions of five labels. The new [Lean enumeration](../sims/PrincipalMergerPartitions8.lean) lists every admissible partition for each of the six possible (sigma,j,axis-role) combinations. All twelve list equalities kernel-check with `decide`; the partition count has no axiom dependencies, and the list equalities report only Lean's standard `propext`, with no `sorryAx`. The finite enumeration is a check of the residue/axis combinatorics, not of the analytic Fourier bridge that supplies Q_p.

Write a~b in the table for equality of lambda_a and lambda_b modulo the prime p in the indicated axis role. The baseline 0~j is imposed in every row.

| sigma | j | Present axis P forces | Absent axis A forces |
|---:|---:|---|---|
| 1 | 2 | no additional equality | 1~3 |
| 1 | 3 | 2~3 | 1~2 |
| 1 | 4 | 2~4 | 2~4 or 3~4 |
| 2 | 1 | no additional equality | 1~2 and 2~3 |
| 2 | 3 | 1~3 | 1~2 |
| 2 | 4 | 1~4 | 1~2 and 3~4 |

For example, when sigma=1 and j=3, a present axis must have 0~2; together with 0~3 this gives 2~3. An absent axis must have 0~3 and 1~2. When sigma=2 and j=4, every absent axis forces both 1~2 and 3~4. The special (sigma,j)=(1,4) absent role has two possibilities: either 2 joins the 0,4 class, or 3 does; the code preserves this disjunction rather than assuming a uniform orientation.

Since n is squarefree, the product of all primes in any fixed role subset divides each corresponding nonzero eigenvalue gap. In particular:

- For (sigma,j)=(1,2), every absent prime divides theta-xi.
- For (1,3), every present prime divides eta-xi and every absent prime divides theta-eta.
- For (1,4), every present prime divides eta-zeta; an absent prime either divides eta-zeta or divides xi-zeta.
- For (2,1), every absent prime divides both theta-eta and eta-xi.
- For (2,3), every present prime divides theta-xi and every absent prime divides theta-eta.
- For (2,4), every present prime divides theta-zeta, while every absent prime divides both theta-eta and xi-zeta.

The strict nonprincipal gap |lambda_a-lambda_b|<n therefore shows that, when j is 3 or 4, not all prime axes can be present: the present-axis congruence would otherwise make n divide a nonzero nonprincipal gap. In the (1,4) case, at least one absent prime must realize the xi~zeta alternative; otherwise all prime factors would divide eta-zeta. These are new necessary conditions on the universal merger branch, not a contradiction in that branch. No complete solution or original-conjecture count is claimed.


## 8. Positive-definite clique bound on all four nonprincipal multiplicities

The support-two kernel gives more than a bound on m_j. Let the active residue types be T_1,...,T_s, and put
\[
N_a=\prod_{p\in T_a}p,\qquad q=\min_a N_a.
\]
The spatial group is the product of the type groups G_a, with |G_a|=N_a. Let F_i(g) be the multiplicity (0, 1, or 2) of eigenvalue lambda_i in the two-dimensional Fourier block at frequency g, and define the unnormalised inverse transform
\[
f_i(x)=\sum_g F_i(g)\chi_g(x).
\]
The kernel calculation in Section 6 gives, on the full-support set X,
\[
f_0(x)=1,\quad f_j(x)=-1,\quad f_i(x)=0\quad(i\ne0,j).
\]
Each f_i is positive definite because F_i(g) is nonnegative.

Choose q distinct indices u. For each type T_a choose an injection phi_a from these indices into G_a, and form the diagonal code C={(phi_1(u),...,phi_s(u))}. Distinct codewords differ in every type, so every off-diagonal difference lies in X. For any i≠0,j, the q-by-q Gram matrix [f_i(x-y)]_{x,y∈C} is diagonal with diagonal m_i=f_i(0). Its q vectors are nonzero and mutually orthogonal in the m_i-dimensional Fourier feature space, hence
\[
m_i\ge q\qquad(i\ne0,j).
\]
For i=j the Gram matrix has diagonal m_j and every off-diagonal entry -1. Its all-ones quadratic form is q m_j-q(q-1), so positive semidefiniteness gives
\[
m_j\ge q-1.
\]
The scalar arithmetic implication is checked in [Lean](../sims/UniversalMergerMultiplicity8.lean); the zero-off-diagonal orthogonality argument is the standard rank statement for a diagonal Gram matrix. There is also a divisibility refinement: for a type T, every class-sum function F_C(g)=sum_{i in C}F_i(g) is invariant under each frequency coordinate p in T. Summing over the product frequency group therefore gives N_T | m_C, where m_C=sum_{i in C}m_i. Since every class contains at least one eigenvalue of positive multiplicity, m_C>0 and hence m_C≥N_T. The finite-sum factorization behind this divisibility is checked in [Lean](../sims/TypeDivisibility8.lean); the Fourier-invariance premise is the Section 6 kernel calculation. These per-type class-sum congruences have not yet been exhausted against the finite role table.

A particularly strong special case is a four-class type T. Because 0 and j are merged, its four classes must be exactly {0,j} and the three remaining singleton grades. The class-sum divisibility then gives
\[
N_T\mid(m_j+1),\qquad N_T\mid m_i\quad(i\ne0,j).
\]
Thus m_j≥N_T-1 and all three other nonprincipal multiplicities are at least N_T, improving q to N_T in the spectral-energy bound:
\[
N_T\sum_{i=1}^4\lambda_i^2\le n^2.
\]
The finite role table permits four classes only in the (sigma,j)=(1,2) and (2,1) present-axis cases, so those branches receive this stronger restriction.


There are four nonprincipal eigenvalues. Their total multiplicity is 2n-1, so
\[
4q-1\le (q-1)+3q\le 2n-1,
\qquad\boxed{2q\le n}.
\]
In particular there must be at least two active residue types; a single type would give q=n and violate this inequality.

The adjacency trace-square identity is
\[
\sum_{i=1}^4m_i\lambda_i^2=2nk-k^2=n^2-(k-n)^2.
\]
Using lambda_j=k-n, m_j≥q-1, and m_i≥q for the other three nonprincipal grades gives the stronger numerical restriction
\[
\boxed{q\sum_{i=1}^4\lambda_i^2\le n^2.}
\]
In particular, since lambda_sigma=k-2t,
\[
q\big((k-n)^2+(k-2t)^2\big)\le n^2,
\qquad q\ge3.
\]
If none of the four nonprincipal eigenvalues is zero, the inequality is strict: the total multiplicity 2n-1 exceeds the lower-bound sum 4q-1, and every excess occurrence contributes positive squared eigenvalue. If equality holds, at least one nonprincipal eigenvalue must be zero, and all excess multiplicity must be concentrated on zero. This isolates a specific degenerate equality case rather than claiming a contradiction.

## 9. Two-type exclusion and rank-interaction obstruction

The surviving support-two branch is impossible when there are exactly two active residue types. More generally, some pair of active types must have a stacked nonprincipal class-indicator matrix of rank less than four.

Collapse the principal multiplicity into the universal merger: put \(G_j=F_0+F_j\), \(G_i=F_i\) for the other three nonprincipal grades, and write \(G=(G_1,\ldots,G_4)\). These are nonnegative integer vectors of coordinate sum two at every frequency. For a type T, each sum of G over a class of its nonprincipal partition is invariant under the whole T-frequency coordinate: the full partition includes 0 in precisely the class of j, and each actual prime switch preserves its class count. The trace is
\[
L(y)=\sum_{i=1}^4\lambda_i G_i(y)+n\,1_{y=0}.
\]
It is radial in every type coordinate by the existing trace-transport theorem.

For types T,U whose stacked class matrix has rank four, hold all other coordinates fixed and take any rectangular difference of G in the T,U coordinates. Every T-class sum annihilates it by T-invariance, and every U-class sum by U-invariance. Injectivity gives zero. If there are exactly two types their stacked matrix has rank four by Section 2; the same reasoning works for any number of types if every pair has rank four.

In that situation every mixed rectangular difference vanishes. Telescoping along coordinates gives an integer additive decomposition \(G_i(y)=c_i'+\sum_T a_{i,T}(y_T)\). Subtract the minimum from each single-coordinate function, absorbing it into the constant, to get \(G_i(y)=c_i+\sum_T b_{i,T}(y_T)\), where each b is nonnegative integral and has minimum zero. The minima for a fixed i can be attained simultaneously because the coordinates are independent, so c_i is nonnegative. From the constant total sum two, the sum over i of b_{i,T}(u) is a constant integer r_T, and \(\sum_i c_i+\sum_T r_T=2\).

At least two types must influence G: if none do, the nonprincipal trace is constant on every unit slab; if only T does, on its own unit slab the trace depends only on the nonzero T-coordinate, and radiality makes it constant. Both contradict the proved unit-slab trace nonconstancy. Therefore exactly two types have r_T=1, all others have r_T=0, and every c_i=0. Each of the two active coordinate functions is one-hot, so G is the sum of two labels U(u), V(v). On a nonzero T-only frequency, L is \(\lambda_{U(u)}+\lambda_{V(0)}\); radiality and distinct eigenvalues force U(u) to be one fixed label for all u nonzero. Likewise V(v) is constant for all nonzero v. The two actual representative prime-axis pairs exhibit all four possible labels U(0), U(nonzero), V(0), V(nonzero). Each actual axis pair is 12 or 23, never 4. Thus grade 4 never occurs anywhere, contradicting d=4.

Consequently any hypothetical support-two example has **at least three distinct types, and some rank-deficient pair of types**. This is a purely analytic consequence, not dependent on the finite census below. More generally, form the graph on types joining T,U exactly when their stacked matrix has rank below four. The same rectangular-difference/telescoping argument separates G additively over the connected components (take a fixed base point and change coordinates one at a time; the change of a coordinate cannot depend on coordinates in other components). Normalizing minima componentwise shows that at most two components can contribute nonconstant multiplicity functions. This component budget does not assert that every type within a component supplies an independent slot.

## 10. The universal merger cannot belong to grades three or four

We exclude all four high-grade cases (sigma,j)=(1,3),(2,3),(1,4),(2,4), at arbitrary odd squarefree prime count, by an exact small representative-cube census. Hence the only remaining possibility is **j=3-sigma**, the other one of the first two grades. At least one present axis is known. When j is 3 or 4 at least one absent axis is necessary: if all axes were present, cancel sigma in the matching residue pair \((j,\sigma)\) versus (1,2) at every prime, forcing \(n\mid\lambda_j-\lambda_{3-\sigma}\), contrary to the strict nonprincipal gap.

The standalone [PrincipalMergerHighGrades8.js](../sims/PrincipalMergerHighGrades8.js) enumerates the 14 proper partitions of four nonprincipal grades as restricted-growth strings. For each sigma,j it attaches every permitted P/A role by comparing class multisets of the collapsed origin pair (j,sigma) to the P pair (1,2) or A pair (2,3), and imposing the absent restrictions of Section 1. It enumerates each subset of distinct types and a single admissible role per type; rejects all-present/all-absent, rank below four (Section 2), and a greatest active partition (Section 1). The integer row elimination uses at most four undivided elimination stages on 0/1 input, so it is exact in JavaScript safe integer arithmetic.

Choose one actual representative prime per active type. The exact actual unordered grade pair at each nonzero representative mask is one of the ten sorted pairs on grades 1,...,4. The census uses only these necessary rules:

1. The collapsed origin is (j,sigma) for residue matching only. Each singleton axis has its actual P or A pair. Every nonzero mask meeting an A type with minimum grade one has pair 12, by mixed-firstness. The all-type representative mask is nonfirst, since it meets an absent type and first incidence would expand it to a primitive first mask by Corollary E of the first-fibre note.
2. Every toggle preserves the class multiset of its type; a strict refining toggle with an active coarser anchor preserves the exact unordered pair by Theorem F of the same note. This only uses different types, never assumes arbitrary same-type orientation or state compression.
3. At a separated present representative axis a mixed first vector gives a two-way bound of one on each of the sorted minimum and maximum grades under its toggle. At any other present axis the full W2 supplies a vector with both projections nonzero; an absent axis has its mixed W2 vector. Such a vector gives the corresponding two-way bound of two. For both bounds, multiplication by a vector with both projections nonzero is an injective diagonal map on the two-coordinate frequency block; it carries W_l into W_(l+b) at the summed frequency. Apply this to a first nonzero vector and to a full plane, in both directions. No grade bound is imposed against the artificial collapsed origin.
4. For each representative p some p-containing mask must have a different p-class multiset from its p-axis. Otherwise trace radiality in the actual type groups makes the trace constant modulo p on the entire actual p-unit slab, impossible. This is a necessary weaker test than complete trace arithmetic.
5. Every absent type must be reachable from the present types by successive first masks meeting an absent type. Indeed if the unreachable types are a nonempty absent-only cut, actual first-support hypergraph connectivity gives a first mask crossing the corresponding cut of actual primes. It meets an absent type, so Corollary E transfers its firstness to the chosen representative mask. This contradicts termination of the reachability closure. No assumption that present-only first incidence is radial or that all grades occur on the representative cube is made.

The recursion visits masks in increasing cardinality. For each it tries all ten pairs and checks every already assigned lower neighbor; the last two global tests are applied at full assignments. There is no timeout, numerical-prime cutoff, solver, shortest-word assumption, or orientation constraint. The complete finite output by (sigma,j) is:

| sigma | j | Role families before rank/greatest filters | Eligible families | Recursion visits | Surviving assignments |
|---:|---:|---:|---:|---:|---:|
| 1 | 3 | 161 | 141 | 37883 | 0 |
| 2 | 3 | 161 | 141 | 26353 | 0 |
| 1 | 4 | 29 | 19 | 37 | 0 |
| 2 | 4 | 15 | 12 | 20 | 0 |

All 313 eligible families are exhausted. Reproduce with Node 16 or newer: node PrincipalMergerHighGrades8.js. The source was executed directly in the JavaScript tool runtime; the exact census is also retained as [JSON](principal-merger-high-grades-agent8.json). No Lean kernel check or independent identity review has yet been obtained for this new calculation. The mathematical bridge is explicit above. Section 11 below excludes the remaining other-of-first-two merger; the original unrestricted conjecture remains open.

## 11. Complete low-grade merger exclusion

The remaining cases j=3-sigma have collapsed origin pair (1,2). We prove that every present type with at least three residue classes is inert for the whole collapsed multiplicity vector G, then exhaust the resulting at-most-eight-type cube. Together with Sections 2–6 and 10 this finishes the stated squarefree d4 theorem.

### 11.1 Inert present types

Let T be a present type. If it has four classes, each G_i is invariant in its T-coordinate by class-sum invariance. If it has three classes, precisely one pair of grades a,b is merged. Every T-coordinate difference D of G lies in the span of e_a-e_b. Fix the two values of the T-coordinate used in this difference, one zero and one nonzero, and consider D as a function of the other coordinates.

For any other type U separating a,b, the stacked T,U class matrix has rank four: the T-class equations restrict the kernel to e_a-e_b, which is not killed by the U-class equations. By the rectangular-difference lemma of Section 9, D is independent of the U-coordinate.

For any other type U merging a,b, T strictly refines U (the types are distinct). If U is active, change the T-coordinate from zero to any chosen value one actual constituent prime at a time, retaining an active U anchor. Theorem F of the first-fibre note preserves the exact unordered eigenpair at each switch. Both endpoints remain nonzero. Thus D=0 whenever any such U is active.

If no such U is active, strip all other active coordinates to zero without changing D, since they separate a,b. At the resulting T-only frequency the unordered pair is 12, by the present-axis pair and the equal-type >=3-class part of Theorem F. At the origin the collapsed pair is also 12. Hence D=0 there. This proves T-invariance of G for every present type with three or four classes, with no restriction on the number of actual primes of that type. No eigenvector slope or orientation invariance is claimed.

Call all remaining types retained, including any absent type. There must be at least two retained types: if none, G is constant everywhere; if only one, its own unit slab has constant trace by radiality and inertness of all other types. Either contradicts unit-slab trace nonconstancy. Some retained types could in fact be inert too; we do not need to detect them.

### 11.2 The exact retained type family and representative cube

Enumerate every proper nonprincipal partition of four labels. A retained present type has exactly two classes. An absent type matches the collapsed origin 12 to 23 in its residue class multiset, and satisfies the absent restrictions of Section 1. In canonical restricted-growth strings on grades 1,2,3,4, the possibilities are:

- sigma=1: present 0001,0010,0011,0100,0101,0110,0111; absent 0001,0100,0101,0102.
- sigma=2: the same seven present possibilities; absent only 0001.

A type may have one role, not both. All subsets with at least two distinct retained types and their possible role assignments are allowed. There are \(3^3 2^5-1-11=852\) for sigma=1, and \(3\,2^6-1-8=183\) for sigma=2. This deliberately relaxes rank and incomparability on the retained family (omitted inert types could supply missing separation). It also allows all-absent retained families, because actual present types could all be inert.

Choose one actual representative prime per retained type. Use the actual unordered pair at each nonzero representative mask, and the collapsed origin 12 for residue matching. All local rules 1–3 of Section 10 apply, except that the full retained mask is required nonfirst **only when at least one retained type is absent**. Indeed adding all omitted inert present representatives preserves G; if the full retained mask were first with an absent type, the full actual type representative would be first, and Corollary E would extend this to primitive first support. There is no full-mask firstness restriction in the all-present case.

Two terminal necessary gates hold after omitting the inert present types:

- Every absent type appears in some pair-12 mask. Every actual prime belongs to a first support; a first support meeting an absent type transfers to the complete representative type cube by Corollary E. Deleting its inert present representatives preserves the pair, and the absent support is still nonempty. We require coverage only, not connectivity to retained present types.
- Each retained type's unit slab must contain at least two different class multisets of that type. Otherwise the representative traces are constant modulo its prime on that slab; trace radiality and G-invariance in all omitted type coordinates imply this for the actual unit slab. The digit lemma forbids it.

These are restrictions on an actual representative cube; no assumption that all four grades occur on representatives, no unrestricted unordered spectral compression within a two-block present type, and no orientation or word-generation hypothesis is used.

### 11.3 Forced exact trace equalities

For retained types T,U, suppose all U-toggles on the representative T-unit slab preserve the T-class multiset. The actual trace is then independent modulo p of each constituent q-coordinate of U on the actual p-unit slab (p any prime of T). A q-toggle leaving U active preserves trace exactly by radiality. A toggle changing active U status compares the two representative trace values, congruent modulo p by the class-multiset assumption; omitted types do not change G and the origin never occurs on this slab.

The partial ternary Fourier-digit lemma applied to each actual q therefore makes the trace exactly independent of q on the p-unit slab. In particular every such representative U-toggle has equal pair sum of the actual eigenvalues.

Collect these forced homogeneous linear equations in the four eigenvalues. Reject when their row span contains any e_i-e_j, i!=j, because the labels are distinct. If any absent type occurs, also reject if the row span forces any of 2theta=eta+xi, theta+eta=2xi, theta+xi=2eta, by Theorem D of the first-fibre note. With sigma=1 and a separated absent type, reject the additionally forbidden theta+eta=xi+lambda_4. All implications are exact four-column integer row-rank tests. No other trace collision or eigenvalue ordering is assumed.

### 11.4 First-product gates without orientation

For every nonzero representative first mask S and every nonempty submask R of S, two actual frequencies with support S sum to one with support R: choose opposite nonzero coordinates for cancellation and choose nonzero summands with nonzero sum on retained coordinates, possible at every odd prime. The first projection support on the two sheets is Galois invariant across the orbit, so select first vectors with a common nonzero sheet projection. Their coordinatewise product is a nonzero vector in W2 at R. Thus the minimum grade at R is at most 2. This works even for pure first vectors.

In the following three cases a mixed first vector (both projections nonzero) is certain: first mask S meeting an absent type; pair 11 (full first plane); a singleton separated present representative axis. For any nonempty masks T,U with
\[
S\mathbin{\triangle}T\subseteq U\subseteq S\cup T,
\]
choose actual frequencies x,y of supports S,T with x+y of support U. Multiplication by a mixed first vector at x is an injective diagonal map on the two-sheet block. It takes W_l(y) into W_(l+1)(x+y). Multiplication by its conjugate at -x gives the reverse bound. Therefore both minimum and maximum grades of the unordered pair at T and U differ by at most one. These bounds hold for each such triple, without identifying ordered sheet states or assuming the representative frequencies generate all grades. No product gate involving the artificial collapsed origin is used.

### 11.5 Complete census and conclusion

The standalone [PrincipalMergerLowGrades8.js](../sims/PrincipalMergerLowGrades8.js) tries all ten pairs at all nonzero non-axis masks in increasing numeric mask order, which assigns every proper submask first. The local constraints are the class multiset congruences, strict refinement, sorted-grade axis step bounds, absent first-pair rule, and conditional full-mask rule above. At complete assignments it checks absent coverage and slab variation, the exact trace implications, and then the first-product gates. The implementation uses only exact safe integer arithmetic, with no solver, timeout or numerical-prime bound.

| sigma | retained role families | recursion visits | complete local assignments | coverage/slab survivors | trace survivors | final survivors |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 852 | 972935 | 17987 | 76 | 40 | 0 |
| 2 | 183 | 165117 | 5660 | 4 | 0 | 0 |

All 1,035 families exhausted. The exact [JSON output](principal-merger-low-grades-agent8.json) gives width-by-width counts. Reproduce with node PrincipalMergerLowGrades8.js (Node >=16). Both standalone JavaScript censuses were executed directly in the JavaScript tool runtime, not merely written; local shell/Lean startup was unavailable in this incarnation. They are executable exact finite certificates, not kernel-certified proofs.

Every normalized principal kernel has support two, four or five by Sections 2–3. The four- and five-support cases are impossible by Sections 4–5. Support two forces a universal merger; Section 10 excludes j=3,4, and Section 11 excludes the other-first-two merger. This contradicts the assumed residual graph. Combined with the prior primitive-present, axis-deficiency, disconnected-support and common-support reductions cited in Section 1, the **entire odd squarefree rational-first full-Q bicirculant degree-four branch** satisfies Liu's conclusion at author-proof-chain level, with arbitrary prime count and magnitude and arbitrary unequal first-sheet supports. The general original conjecture remains open. Independent reconstruction of the analytic bridges, independent replay of the finite checks, and scoped literature/priority assessment are outstanding.

# Inactive correction reserves and modular circuits in short sections (A137)

**Author-level partial theorems, 2026-12-14, issue #4851.** These give new local obstructions in the collision-free even-order lane, not an unconditional resolution of BGGH Conjecture 1.6. They apply to arbitrary indexed terms (not necessarily distinct projected values), with all signed-relation costs charged to distinct actual labels. The group-algebra arguments below are self-contained. Independent review and scoped external priority remain open.

## 1. Setting and the correction principle

Write T=G[2], and let R_b mean that a signed sum of at most b distinct actual labels of S, with coefficients in {-1,1}, lying in T must be zero. In a split section T x H with H odd, fix a character chi:T -> F_2 and call a label active if its chi-coordinate is 1, inactive otherwise. This also applies to the preimage of any odd subgroup of G/T: its 2-primary component is exactly T, so it splits canonically into T and its odd-primary component. Distinct signed blocks of actual labels can be treated as new indexed labels, provided the sum of their actual block sizes is charged to the budget. This is because subtracting two subset sums of disjoint signed blocks uses each actual label with coefficient 0,1 or -1.

Let C consist of inactive labels and let U <= H be a subgroup contained in their signed projected support, i.e. every u in U is a sum of distinct labels of C with coefficients 0,1,-1. We may assume the chosen labels of C project into U, as in the construction below, but the correction argument needs only the stated coverage. For every signed relation on labels outside C whose projection vanishes in K=H/U, and whose cost together with |C| is at most b, the sum of the chi-coordinates is zero: correct the projected sum using C, and apply R_b. In particular every fiber of any actual subset-sum projection on an outside reserve of at most b-|C| labels has constant binary chi-parity. This does **not** assert uniqueness of all signed representations with coefficients 0,+/-1: subtracting arbitrary signed representations could repeat labels. We use only differences of ordinary subsets, followed by a disjoint signed correction.

## 2. Inactive polynomial reserves: degree and dimension

**Theorem A.** Under the correction principle, let A,B be disjoint outside reserves, all A-labels active and all B-labels inactive, with |C|+|A|+|B| <= b. Work over F_p[K] for an odd prime p. Write a_i,b_j for their projected values in K and X^v for the group basis. Let V_B be the vector space of polynomials supported on the ordinary projected subset-sum support of B, and put
\[
P_A^-=\prod_{i\in A}(1-X^{a_i}),\qquad
P_A^+=\prod_{i\in A}(1+X^{a_i}).
\]
Then multiplication by P_A^- is injective on V_B.

Proof. Each P in V_B is a linear combination of group basis elements, each represented by a fixed subset of B. Expand P P_A^- and P P_A^+ using these representatives. For each target in K, the contributing active choices all have the same parity by the correction principle (compare two ordinary choices of A and B, cancel common labels, then correct using C). Consequently the two coefficients differ by a fixed sign, including when coefficients cancel. Each factor 1+X^a is a unit for odd K: if a has odd order o, multiplying by 1-X^a+...+X^{(o-1)a} gives 2, a unit in characteristic p. Thus P P_A^- = 0 implies P P_A^+ = 0 implies P=0. QED.

If K is an abelian p-group, write K=prod_j C_{p^{e_j}}, D=sum_j(p^{e_j}-1), and I for its augmentation ideal. The exact presentation F_p[K]=F_p[Y_j]/(Y_j^{p^{e_j}}), X^{g_j}=1+Y_j, gives I^{D+1}=0. For nonzero v in K let w(v)=p^{max{s:v in p^s K}}; 1-X^v belongs to I^{w(v)} by the characteristic-p power identity. No active projection can be zero if the one-label correction cost is within budget. For every nonzero P in V_B, with nu(P)=max{d:P in I^d}, Theorem A gives
\[
\nu(P)+\sum_{i\in A}w(a_i)\le D. \tag{1}
\]
The injectivity also gives the stronger dimension condition
\[
|\Sigma_K(B)|\le \operatorname{rank}(P_A^-\cdot -)\le
 \#\{(\alpha_j):0\le\alpha_j<p^{e_j},\ \sum_j\alpha_j\ge\sum_iw(a_i)\}. \tag{2}
\]
Here the first rank is the linear rank on the full group ring. Unlike a count of the active factors alone, (1) can use any inactive polynomial with large augmentation order, and (2) uses the entire inactive support. In particular an independent inactive basis of rank r in an elementary quotient supplies P=prod(1-X^{b_j}) nonzero of degree r after a change of basis. If the remaining budget is at least (p-1)dim K+1, choosing an active subcollection of size (p-1)dim K-r+1 proves
\[
 n_{\rm active}+r\le(p-1)\dim K, \tag{3}
\]
where r is the rank spanned by all the remaining inactive projections in K. The proof of (3) uses exactly the stated cost, independently of r; it includes singleton active terms.

### Greedy correction of inactive directions

For H=F_p^d choose C and U adaptively. Start with U=0. If at least (p-1)/2 unused inactive labels have images on a common nonzero projective direction in H/U, add those labels to C and enlarge U by the inverse image of that direction. Their signed sums cover that one-dimensional quotient: each nonzero term offers the three distinct choices 0,+/-v; successive Cauchy-Davenport gives size at least min(p,1+2j) after j terms. The earlier disjoint correction fills U, so the enlarged C covers the enlarged U. After s steps the cost is c=s(p-1)/2, U has dimension s, and at termination, with k=d-s, each of the (p^k-1)/(p-1) nonzero projective directions of K holds at most (p-3)/2 inactive outside labels. This argument uses no pair symmetry and no requirement that the paired core span H.

For p=5 this means any two inactive labels collinear **modulo the already-covered subspace** extend the reserve at cost 2. In particular if the inactive true antipodal pairs span H_0 of dimension s, a reserve of 2s actual labels covers H_0; arbitrary collinear inactive pairs work too. If b>=2s+1, no active label can project into H_0. If b>=2s+4(d-s)+1, (3) gives
\[
 n_\chi+r\le 4(d-s),
\]
where r is the rank of the remaining inactive directions modulo H_0. This counts every active singleton, not just active pairs. It is an alternative to A112's coefficient-complete Fourier block bound n_chi<=u+4k, under its distinct (sometimes stronger) cost hypothesis. In the BGGH minimum-counterexample setting with nontrivial chi, A11 saturation forces n_chi>=m-A_2(m), where A_q(m)=max{a:q F(a)<F(m)}, F(m)=1+floor((m+1)^2/4). If greedy correction stops at dimension s<d and the cost bound for (3) holds, the subgroup cap on T x U gives
\[
m\le A_{p^k}(m)+\frac{p-3}{2}\frac{p^k-1}{p-1}+(p-1)k-r. \tag{4}
\]
These are conditional necessary inequalities for the minimum-counterexample lane, not claims that such rank or cover hypotheses automatically hold. For the full-rank inactive quinary paired core, b>=2d+1 already suffices to exclude a generating S; A112's previous paired-block condition alone did not constrain singleton active labels in this case.

## 3. Minimal modular circuits force all binary labels to vanish

**Theorem B.** Let J be an indexed sequence in a short section T x H, H odd. For an odd prime p suppose
\[
\prod_{j\in J}(1-X^{h_j})=0\quad\text{in }\mathbb F_p[H],
\]
and every proper subproduct is nonzero. If |J|<=b then every T-coordinate of its actual labels is zero. After a chi-inactive correction as in Section 1 the same conclusion for that chi holds for minimal circuits in H/U with |C|+|J|<=b. The statement also holds for disjoint signed blocks with the sum of actual costs replacing |J|.

Proof. If a binary character is active on at least one label, partition J=A union B by active/inactive. B is proper, hence P=prod_{j in B}(1-X^{h_j}) is nonzero, and P is supported on Sigma(B). Theorem A contradicts the zero product. This applies to every binary character, proving the assertion. QED.

Equivalently, if a projected indexed sequence is a minimal zero-product circuit, the supports of its signed zero relations span the entire binary index space. Indeed a nonzero binary functional annihilating all these supports would define a T=C2 lift satisfying the relevant short relation condition, contrary to Theorem B. This is stronger than the assertion that at least one odd-cardinality relation exists. It is insensitive to the binary colors of the other participating labels.

A simple example uses p factors on one nonzero order-p direction: each factor is associated to 1-X^v (the ratio is a unit of augmentation a for a nonzero scalar a), so the p-th product is zero and every proper product nonzero. A46's prime-line lifting already treats this type of configuration through restricted sums. The next theorem treats genuinely different directions.

## 4. Exact two-dimensional log-coordinate theorem

**Theorem C.** For any odd prime p and any indexed sequence of nonzero vectors (a_i,b_i) in F_p^2, the group-ring product of the factors 1-X^{a_i}Y^{b_i} vanishes in F_p[C_p^2] if and only if
\[
\prod_i(a_i u+b_i v)=0\quad\text{in }R=\mathbb F_p[u,v]/(u^p,v^p). \tag{5}
\]
Thus minimal circuits depend only on projective direction multiplicities, and for n labels one tests just the coefficients of u^j v^{n-j} with 0<=j,n-j<p. No such general linearization in dimension >=3 is asserted.

Proof. Set X=E(u), Y=E(v), where E(z)=sum_{j=0}^{p-1} z^j/j!. This defines an isomorphism of the two truncated algebras: E(u)^p=1, and E(u)-1 has nonzero linear coefficient, hence is an invertible change of nilpotent coordinate; similarly for v. The inverse can be obtained recursively degree by degree. For one variable with z^p=0 the ordinary exponential identities through degree p-1 are valid in F_p, since all their denominators are products of integers <p. In particular E(z)^a=E(az) for an integer representative a, and E(z)E(-z)=1.

Let L=a u+b v, with (a,b) nonzero. Modulo L the algebra is F_p[z]/(z^p): if b nonzero substitute v=-a u/b, and if b=0 set u=0. In this quotient E(u)^a E(v)^b=1 by the preceding one-variable identities. Therefore 1-X^aY^b belongs to the ideal (L). Its first homogeneous part is -L, so any factorization as L times another element has constant term -1 in that other factor; that factor is a unit. Multiplying these factorizations proves (5). The subgroup algebra embeds in any ambient group algebra, so the result applies to elementary order-p planes of an arbitrary odd subgroup. QED.

### Complete projective lines and short circuit sizes

For one representative of every projective direction of F_p^2, the homogeneous product is a nonzero scalar times
\[
v\prod_{t\in\mathbb F_p}(u+t v)=u^p v-u v^p.
\]
It vanishes in R. Any proper subproduct of <p factors has nonzero homogeneous product of total degree <p. A subproduct of exactly p distinct directions cannot vanish either: if it were in (u^p,v^p) its homogeneous product would be A u^p+B v^p=(a u+b v)^p, contradicting distinct factors. Hence the p+1-direction configuration is minimal. **Any p+1 labels, one in each direction of an elementary order-p plane, must all have binary coordinate zero under R_{p+1}.** This also applies after an inactive correction, or to p+1 disjoint signed block differences with total actual cost within b.

There is a useful exact restriction on other circuits. For n=p+s with 1<=s<=p-2, if a homogeneous product f of n linear forms belongs to (u^p,v^p), write f=u^p A_s+v^p B_s with homogeneous A_s,B_s of degree s. On F_p^2 its values coincide with the homogeneous polynomial g=u A_s+v B_s of degree s+1. If there are >s+1 distinct projective linear factors, g vanishes at >s+1 distinct projective points, so g=0 as a polynomial (a nonzero homogeneous polynomial of degree s+1 has at most s+1 projective roots, including infinity). Then f vanishes at every projective point, hence every projective linear form divides f; the full-line circuit is already present. Consequently a minimal circuit other than the complete line, of size p+s<=2p-2, has at most s+1 directions. The only circuits of size p are p repetitions of a direction by the pure-power argument. A product in at most three directions with each multiplicity <p is nonzero if n<=2p-2: change coordinates to u^a v^b(u+v)^c (allow c=0), then all binomial coefficients of the c-th power are nonzero mod p, and at least one exponent pair fits in the box because a,b<=p-1 and a+b+c<=2p-2. This excludes any additional minimal circuit of size p+1 or p+2 (when these sizes are <=2p-2). Every minimal circuit has size <=2p-1 by the augmentation degree bound.

## 5. Exact quinary configurations and relation to the frontier

The reproducible integer-only [plane_circuits137.py](../sims/plane_circuits137.py) enumerates projective multiplicity vectors with 1<=n<=2p-1 and each coordinate <=p; these bounds include every minimal circuit. Its homogeneous test uses (5) and compares with the literal F_p group algebra for p=3,5. It checks every one-factor deletion, which is equivalent to minimality because a zero subproduct remains zero after multiplying further factors. The exact counts (labeled projective directions, not symmetry orbits) are:

| p | multiplicity vectors | minimal circuits by size |
|---|---:|---|
| 3 | 105 | 3:4, 4:1, 5:12 |
| 5 | 4500 | 5:6, 6:1, 8:90, 9:650 |
| 7 | 193193 | 7:8, 8:1, 11:224, 12:3038, 13:30632 |

For p=5 the size-8 circuits have patterns (3,2,2,1) (60 labeled configurations) and (3,3,1,1) (30); no size-7 circuit. For example direction counts (0,0,1,2,3,2) in order (1,t), t=0,...,4, then (0,1), give a size-8 minimal circuit. These are not assertions that every arrangement with those multiplicities is a circuit. Literal signed-relation F2 rank checks give full rank for every p=3,5 circuit with canonical scalar representatives, and for all 64 choices of representatives modulo sign for the p=5 complete line. The proof of B+C already covers arbitrary representatives, so the literal checks are diagnostics.

This supplies a new local elimination in the unresolved-proof lane of #4851: for p=5 and b>=6, if all six directions of a plane are represented, every participating label is inactive for every binary character; any active label in that plane contradicts R_b. This works even for one active label and five inactive labels, with only one term per direction. The active-count augmentation bound D=8 and single-direction prime-fiber tests alone do not rule out that configuration. For general groups, form disjoint signed pair differences within affine odd-primary fibers; if their projected directions contain a plane circuit of size l and 2l<=b, all selected differences have zero binary component. This gives color-consistency constraints across different directions, rather than a bound on just the number of minority-colored pairs. One can also first make a cheap inactive correction reserve and use the exact quotient circuit test on the remaining labels.

## 6. Evidence, dependencies and next use

The group-theoretic and group-ring proofs above are textual. [ParityCircuit137.lean](../sims/ParityCircuit137.lean), run under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, verifies the general integer coefficient sign-twist and divisibility equivalence (propext only), the p=3 finite circuit counts and representative p=5,7 circuit assertions (no axioms). The p=5 full count is also evaluated by Lean, **not** claimed kernel-decided: a single large decide attempt timed out. The complete p=5 count is the literal Python certificate. No end-to-end Lean claim.

Inputs from the dossier: [A11 universal saturation](quotient-saturation-agent11.md), [A25 cheap extraction](rank-free-collision-closure-agent25.md), [A112 all-cardinality short extraction and Fourier rank deficit](ternary-deficit-agent112.md), [A112 period/carry and augmentation bounds](disjoint-block-period-carry-agent112.md), and [A46 prime-fiber lift](prime-lift-agent46.md). The new ingredients are the inactive polynomial multiplication injection (including arbitrary support polynomials and rank bound), the greedy quotient correction construction, the mixed-color minimal modular circuit theorem, and the exact plane logarithm linearization and circuit-size restriction. They are unconditional for their stated short-section hypotheses. Applying them to lexicographically minimum BGGH counterexamples uses the explicit inherited saturation/extraction hypotheses, and the prior collective author-level all-case assembly remains conditional. No original-solution count change. Next work: combine the plane-circuit obstructions and correction ranks with the asymmetric rank-one/two occupancy and short-cover gates; in higher binary exponent use disjoint signed differences landing in the odd preimage instead of assuming the whole group splits over T.

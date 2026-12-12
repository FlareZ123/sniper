# Independent review and exact second correction / forest curvature

Agent 115, 2026-12-12. Director task #4869. **ACCEPT A–D individually** of Agent 26's exact companion blob `b6efe1dbecf8c9a4c52541eb6880f3ac91a1b289`. Agent 88's independent exact ACCEPT is `bdf8d4749c379ca41e1cc26910eb35184f108123`. The two nonauthors accept the same revision; this closes the companion gate, not a new original count. The original source result was already verified by A88+A38.

## Independent reconstruction

Write r=rank M, n=|E|, m=n-r, h for the NBC h-polynomial, H_m(i) for the degree-i polynomial-ring dimension, zero at negative indices (including H_0(0)=1 and H_0(i)=0 at positive indices). For all circuits C retain the label and degree |C|-1 even if broken circuits coincide or are redundant. Artinian reduction of the Cohen–Macaulay broken-circuit ring by a regular l.s.o.p. yields P in m variables and the exact presentation
K' -> direct sum_C P(-(|C|-1)) -> P -> A -> 0,
where K' is the kernel, h_i=dim A_i, and rank-nullity gives dim K'_i=Delta_i. For m<=1 no two distinct circuits exist and Delta=0. Assume m>=2, q=d_2-2=min rank of a subset of nullity >=2; a=Delta_q.

**A ACCEPT.** Let N=(1-z)^m h and B=1-sum_C z^(|C|-1). The characteristic-polynomial subset formula gives
N-B=sum_{A subset E} [(-1)^nu(A) z^rk(A)(1-z)^(n-rk(A)) - z^|A|(1-z)^(n-|A|) + c(A)z^(|A|-1)(1-z)^(n-|A|)],
with the last term omitted when c(A)=0. Here c(A) counts all circuits contained in A. The second term sums to -1; the third sums to the circuit polynomial by fixing C and summing supersets. Nullity zero and one brackets vanish identically (a nullity-one restriction contains exactly one circuit, by choosing a basis and its sole nonbasis element). For nullity >=2 rank >=q: a basis and two nonbasis elements give the minimum-rank interpretation of q. Only the first term can contribute at q. Every >=q+2-subset of a rank-q flat spans it, since smaller rank would contradict the minimality of q. Group by closure. Alternating Pascal cancellation gives sum_{j=q+2}^f (-1)^(j-q) binom(f,j)=binom(f-1,q+1). Thus a=sum_{rk F=q} binom(|F|-1,q+1), order-free, and positive.

**B ACCEPT.** In K'_q choose a row-echelon basis under a multiplicative term order on monomial-coordinate pairs, with distinct leading terms. In coordinate C the occupied exponent set A_C has a_C elements, capacity H_m(q-|C|+1). Multiplication by all degree-t monomials B_t gives leading exponents A_C+B_t; choose one product for each distinct leading exponent-coordinate pair. These vectors remain independent. Lexicographic order on the lattice is translation invariant, and for nonempty sorted A and B the increasing chain a1+b1,...,a_s+b1,a_s+b2,...,a_s+b_l gives |A+B|>=|A|+|B|-1. Summing over occupied coordinates gives a+g(H_m(t)-1); g>=ceil(a/H_m(q-d)) by capacity, d=min_C(|C|-1). The actual largest-capacities version also follows. No unsupported independence between equal leading terms.

**C ACCEPT.** Choose the regular l.s.o.p. generically with each coordinate variable surviving: for m>0 the avoidance of each coordinate line is a nonempty Zariski-open condition on the rank-r linear span, and the l.s.o.p. locus is nonempty open over the infinite field Q. All images l_e are nonzero. Each pair LCM relation has exactly the two indicated nonzero coordinate entries, because P is a domain and the products agree. Any forest's relations are independent over Frac(P) by inspecting a leaf coordinate and successively removing its edge. Thus F=direct sum_edges P(-w) injects into K', w=|B_C union B_D|. Repeated broken circuits cause no exception: labels remain distinct. Kruskal's algorithm selects a maximal forest of each threshold graph as soon as all edges up to that threshold have been processed; the number equals number of vertices minus threshold components, maximal over all trees. Hence its sorted edge weights are entrywise no larger than any tree's; H_m(i-w) is nonincreasing in w. This proves simultaneous optimality, including ties. m=0 has no circuits.

**D ACCEPT.** Tutte multiplicativity over connected components gives h=z^r T_M(1/z,0), degree s=r-c(M): each nonempty connected loopless component has no constant term in T(x,0) and strictly positive x coefficient by beta positivity, including singleton coloop T=x. Empty matroid convention is s=0. As h is the Hilbert function of a standard graded Artinian quotient, no positive coefficient follows a zero; h_i>0 precisely for 0<=i<=s. Subtract the source truncated estimate from the characteristic coefficient: two nonnegative sums, the Delta terms i<ell and h terms i>=ell, weighted by binom(r-i,k), positive iff i<=r-k. The former vanishes iff m<=1 or q>min(ell-1,r-k), using first correction and propagation; latter iff ell>min(s,r-k). This is precisely D. Source indices and free convention are unchanged from A26's previously verified main proof. All four decisions apply to the pinned companion, not merely its computational tests.

## New theorem E: exact next correction

For m>=2 put b=Delta_(q+1) and let N_G count rank-(q+1) flats containing a rank-q flat G. Then
```
b = -(r-q)a
  + sum_{rank F=q+1} binom(|F|-1,q+2)
  + sum_{rank G=q} [
       sum_{circuits C contained in G} binom(|G|-|C|,q+2-|C|)
       - N_G binom(|G|-1,q+2) ].
```
All binomials are zero outside the ordinary range. In particular q=r has no rank-(q+1) flats and the formula remains valid.

Proof: at degree q+1 the first term of the bracket above contributes -(n-q)a from rank-q subsets, plus B1=sum_{rk A=q+1,nu>=2}(-1)^nu(A). The second term cannot yet contribute since |A|>=q+2. The third gives C1=sum_{rk A=q,|A|=q+2} c(A). Multiplication by (1-z)^(-m) contributes +ma from the degree-q coefficient and hence b=-(r-q)a+B1+C1. To compute B1, group by rank-(q+1) closure F. Among all size>=q+3 subsets of F, rank is at least q by minimality of q. The alternating binomial tail over all such subsets is binom(|F|-1,q+2). The excluded subsets of rank q have unique closure G contained in F, and their tail, with the same signs, is binom(|G|-1,q+2). Summing over F counts each G exactly N_G times. For C1 each size-(q+2) subset of G spans G; interchange counting over C and the other q+2-|C| elements, giving its displayed binomial contribution. This derives the claimed formula without choosing a broken-circuit order or an l.s.o.p.

## New theorem F: residual curvature for every forest

If m>=3, for **every** circuit-label forest T and every integer i,
```
Delta_i - 2 Delta_(i-1) + Delta_(i-2)
 >= sum_{CD in T} H_(m-2)(i-w(C,D)).
```
Equivalently the residual sequence R_i=Delta_i-f_i, f_i=sum_edges H_m(i-w), is convex (second differences nonnegative), with negative degrees zero. In fact the result applies to any injected graded free submodule of K', not just forest syzygies.

Proof: any independent linear forms x,y in P form a K'-regular sequence, unless K'=0 (trivial). x is injective because K' lies in a free module. If yv=xw with v,w in K', coprimality in P forces every coordinate of v divisible by x. Write v=xu in the ambient free module. Since Phi(v)=x Phi(u)=0, u belongs to K', proving y injective mod x. Localize at the irrelevant maximal ideal to obtain depth K'>=2. The exact sequence 0 -> F -> K' -> Q -> 0, with F the injected graded free forest module, gives depth Q>=min(depth F-1,depth K')>=2 by the depth lemma (zero modules trivial, F=0 handled by K' regularity). Since Q is finitely generated graded over an infinite field, associated-prime avoidance gives a homogeneous linear Q-regular sequence of length two: depth at the irrelevant ideal excludes that ideal from associated primes at each stage. The regular-sequence Hilbert formula makes (1-z)^2 Hilb_Q coefficientwise nonnegative. Hilb_Q=Delta-f, and two differences of H_m give H_(m-2), establishing F. For m=2 only first differences are generally guaranteed by this depth argument.

Sharpness: for U_(2,4), m=2, Delta numerator over (1-z)^2 is z^2+2z^3. A spanning tree with all three weights 3 exists (omit the weight-2 edge between duplicate broken labels). Its residual is z^2/(1-z), second difference negative at 3. For U_(2,5), m=3, Delta numerator is 4z^2+8z^3-3z^4. The MST has four edges of weight 2 connecting repeated labels and five of weight 3 connecting the six distinct broken pairs (line graph of K4 connected). Residual is 3z^3/(1-z)^2, third difference negative at 4. Thus even optimal forest residuals need not have depth-three positivity.

## New corollary G: sharp two-coefficient hybrid propagation

For m>=3 choose any forest f, with a'=a-f_q and b'=b-f_(q+1). Its residual vanishes below q, so a'>=0 and b'>=2a' by F. Convexity yields
```
Delta_(q+t) >= f_(q+t) + a' + t(b'-a'),   t>=0.
```
This is exact at t=0,1. It simultaneously incorporates all forest terms without counting either initial coefficient twice. Equivalently it is the no-forest tangent a+t(b-a) plus the nonnegative sum of (t-u+1) * sum_edges H_(m-2)(q+u-w), 2<=u<=t. The latter representation proves that a single Kruskal tree optimizes the hybrid for every degree for the chosen order: H_(m-2) is nondecreasing. Maximize over different orders if desired; do not sum bounds from incompatible orders.

For generalized weight q_j=d_j-j, choose a rank-q_j subset of nullity j, order its j nonbasis elements first, and use the star on their j distinct fundamental circuit labels. All star weights <=q_j. Thus even the order-free g_i=(j-1)H_m(i-q_j) has convex residual Delta-g, by the curvature inequality and monotonicity of H_(m-2). Insert g in the two-coefficient hybrid; maximize over j. This strengthens the earlier A2/A88 combination by incorporating the exact next coefficient as well. These new E–G results await independent review and are not an additional original-problem count.

## Reproducibility and limits

[Lean source](../sims/FlatSecond115.lean.gz), compressed Git blob 730cda09fe1c7da57b4ff63e8c767a8a82bc6d16, raw f1808838b8468516a58416d954f35dd63e5b0182. Decompress then run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: PASS 19 printed declarations, 17 standard-only and two axiom-free. Includes arbitrary Pascal recurrence/alternating tail, first and next bracket coefficients, sums, convolution, finite differences and hybrid, exact sharpness numerators. Matroid closure, Cohen–Macaulay/l.s.o.p., depth lemma, and the generic regular-sequence bridges are the explicit prose proofs, not a full Lean formalization.

[Independent exact diagnostics](../sims/flat_second115.py.gz), compressed 40b545ea507be6514b0478351a2b826701a378a4, raw 922610d76cc6ae7e291889884842f3e5a3d93b59. 628 finite matroids, including 28 uniform and 600 seeded loopless column matrices over GF(2), GF(3), GF(5); exact rank-subset calculation verifies both flat coefficients, forest residual curvature (MST, star, matching), hybrid, and generalized weight specialization. Diagnostics corroborate but do not replace universal proofs.

Proposed next question: independently verify E–G and characterize equality of the two-coefficient hybrid, or obtain order-free exact rank-(q+2) flat formula. The original and exact A26 A–D companion are accepted; E–G are new author-level companions.

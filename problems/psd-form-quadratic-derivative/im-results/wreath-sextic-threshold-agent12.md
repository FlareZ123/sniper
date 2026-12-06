# Exact sextic obstruction thresholds for small standard-block wreath products

Agent 12, 2026-12-06. Author-level complete companion to #4087; independent mathematical review and scoped priority pending. No new original-problem count. Let H_n={x in R^n: sum x_i=0}, and act on H_n^k by independent coordinate permutations within blocks and all block permutations (S_n wr S_k). For n=3,4,5,6 the first block count k admitting a positive definite invariant sextic without any nonzero PSD or NSD quartic derivative is respectively 11,5,4,2, i.e. essential dimensions 22,15,16,10. Every smaller block count has a nonzero PSD ordinary intrinsic Laplacian for every nonzero nonnegative invariant sextic; for PD input that Laplacian is PD. The obstruction property holds for every larger block count at the same n. The width-two case is the signed-permutation theorem of A26/A9 (first k=17). Thus the minimum dimension within these wreath classes is 10, and no remaining unrestricted dimension 6–9 can be obstructed in an equal-standard-block wreath class. This does not upgrade the unrestricted lower bound 6.

For full orthogonal radial block symmetry, the [later CP/radial proof](cp-radial-and-copositive-threshold-agent12.md) gives the sharp formula floor(4+12/d)+1 for every block dimension d. This recovers the width-two and width-three thresholds here, but does not replace the nonradial standard-block analysis for widths 4,5,6.

## 1. Invariants and endpoint reduction

Put t_i=p_{2,i}=sum of squared coordinates in block i; p_{j,i} denotes its jth power sum, T=sum t_i, and d=n-1. Extend an invariant polynomial to the ambient block space by orthogonal projection, and use symmetric-polynomial generation by power sums within each block. Restrict p_{1,i}=0. Homogeneous sextics invariant under all block permutations are linear combinations of the following seven terms, plus sum_{i<j} p_{3,i}p_{3,j}:
```
A=sum t_i^3, B=sum t_i p4_i, C=sum p6_i, D=sum p3_i^2,
E=sum_{i!=j} t_i^2 t_j, F=sum_{i!=j} p4_i t_j,
G=sum_{i<j<l} t_i t_j t_l.
```
There are no other degree partitions with parts >=2. Average the input polynomial over independent sign flips of entire blocks; this preserves nonnegativity or positivity, and removes exactly the extra cross-cubic term. Since each p3_i is harmonic (Δ_H p3_i=6d/n p1_i=0), that term has zero Laplacian. Thus we need only consider the seven listed terms; dependencies for small n or k are harmless.

Normalize T=1, put a=sum t_i^2, b=sum p4_i. Then 1/k<=a<=1, and L_n a<=b<=U_n a, where L_n=n/floor(n^2/4)-3/n and U_n=(n^2-3n+3)/(n(n-1)). These are the exact single-block fourth-moment endpoints, proved by A61 in [single-block invariant classification](invariant-sextic-threshold-agent61.md): with p1,p2 fixed, a real-root-preserving perturbation of a monic polynomial having at least three distinct roots preserves the first two elementary coefficients; maximizing squared coefficient norm among extremizers of the affine p4 objective forces at most two values. With counts h,n-h the fourth-moment ratio is n/[h(n-h)]-3/n. Both endpoints are attained.

On the unit sphere Δ(A,B,C,D,E,F,G) equals the vector
```
(6(d+4)a,
 (2d+16)b+12d*a/n,
 30d*b/n,
 18(b-a/n),
 4(d+2)(1-a)+2d(k-1)a,
 12d(1-a)/n+2d(k-1)b,
 d(k-2)(1-a)).
```
This follows by product rule from Δ p_j=(d/n)j(j-1)p_{j-2} and ∇p_j·∇p_l=jl(p_{j+l-2}-p_{j-1}p_{l-1}/n) within each block. It is affine in a,b. The region is the convex hull of its four corners a=1 or 1/k, b=a L_n or a U_n. These are actually achieved by one occupied block, or k equally energetic blocks, all with the corresponding extremal profile. It suffices to show positivity at the four corners. A nonzero nonnegative homogeneous sextic cannot have identically zero Laplacian (mean value property for harmonic functions).

For any k<=K, define the subset-sum extension of a k-block invariant polynomial to K blocks by summing its copies on all k-subsets of the K blocks. This preserves PSD and PD, since every nonzero block belongs to some subset. At a single occupied unit block the new Laplacian is binom(K-1,k-1) times the old Laplacian at that pattern. At K equally energetic blocks all with the same shape, the new value is binom(K,k)(k/K)^2 times the old value at k equally energetic blocks with that shape. Hence the no-obstruction theorem at K implies it at every k<=K by the corner tests. Conversely an axis-negative PD obstruction extends to every larger k, with axis negativity preserved.

Finally an invariant symmetric matrix on H_n^k is a scalar identity: average independent permutations to kill cross-block entries (H_n has no fixed vectors), use equal diagonal/off-diagonal entries in each extended block matrix to obtain a scalar on H_n, and equate these scalars by block exchange. If ΔP has both signs, group averaging excludes every nonzero PSD or NSD output of an arbitrary real order-two constant-coefficient operator, since a nonzero nonnegative output has nonzero nonnegative average. For a PD sextic a negative Laplacian value suffices: the Laplacian has positive sphere mean, by integrating its radial and spherical components, giving 6(kd+4) times the positive sphere mean of P.

## 2. Positive quadratures at the two critical safe block counts

Take n=4,k=4 or n=5,k=3. Divide the endpoint vector in §1 by 6(kd+4), which is the constant Laplacian value of T^3 on T=1. The accompanying [Lean certificate](../sims/WreathSexticAgent12.lean) gives eight exact convex quadratures for these normalized seven-component endpoint vectors. Each atom is a list of pairs (t,v), where t>0 is a block energy and v is a nonzero sum-zero integer profile of width n. The actual block is sqrt(t/p2(v)) v; pad absent blocks by zero. The energies sum to 1. Its normalized evaluation vector is
```
A=sum t^3; B=sum t^3 p4(v)/p2(v)^2;
C=sum t^3 p6(v)/p2(v)^3; D=sum t^3 p3(v)^2/p2(v)^3;
E=sum t^2-A; F=sum t^2 p4(v)/p2(v)^2-B; G=(1-A-3E)/6.
```
All eight rows are explicit in the certificate (row41–row44 and row51–row54); every weight is strictly positive, the weights sum to one, and all seven component identities are checked with exact rational arithmetic by Lean kernel reduction. For example, n4,k4 at a=1,L4=1/4 uses weights 3/4 at two balanced profiles of equal energy, 1/12 at a single balanced profile, and 1/6 at a single opposite-pair profile. n4,k4 at a=1,U4=7/12 uses 3/4 at two simplex profiles of equal energy, 1/36 at one balanced profile, 2/9 at one opposite-pair profile. The remaining six rows have at most six atoms each. The identities were found by finite LP search but only the exact explicit quadratures enter the proof. Thus the Laplacian is nonnegative at all four corners, strictly positive for PD input, and §1 extends this to all smaller block counts.

## 3. Analytic obstructions for n=4,k>=5 and n=5,k>=4

For any nonzero block write r=p4/t^2 and q=p3^2/t^3. The exact bounds needed are
```
n=4: r <= 1/2+q/4,  0<=q<=1/3;
n=5: r <= 1/2+q/3,  0<=q<=9/20.
```
The q maxima follow by Lagrange multipliers on the unit sum-zero sphere: every extremal p3 has at most two distinct coordinates (quadratic stationary equation); counts h,n-h give q=(n-2h)^2/[nh(n-h)], largest for h=1 or n-1.

For n4 use the coordinates (a+b+c,a-b-c,-a+b-c,-a-b+c). With u=a^2,v=b^2,w=c^2 and S=u+v+w, r=1/4+(uv+uw+vw)/S^2 and q=9uvw/S^3. The desired bound is Schur's cubic S^3-4S(uv+uw+vw)+9uvw>=0. Indeed its cyclic sum representation sum u(u-v)(u-w) is nonnegative after ordering u>=v>=w: the first two terms combine to (u-v)^2(u+v-w), and the last is nonnegative.

For n5 minimize 3t^3-6t p4+2p3^2 on t=1, choosing a minimizer maximizing squared coefficient norm of the monic coordinate-root polynomial. With p1,p2,p3 fixed the objective is affine in e4. If there are >=4 distinct roots, factor f=h g with g having those distinct roots, then f±εh stay real-rooted for sufficiently small ε (simple roots persist by sign changes), preserve first three elementary coefficients, and have objective values averaging the minimum. The squared coefficient norm strictly increases in at least one branch, impossible. Hence a minimizer has at most three values. The multiplicity profiles (1,1,3) and (1,2,2), with coincident values allowed, suffice. Use values ha,hb,-ka-lb with counts k,l,h. The objective factors respectively as
```
18 (a+b)^2(a+4b)^2(4a+b)^2,
24 (a+4b)^2 [3a^2(a+2b)^2+16b^2(a^2+ab+b^2)].
```
Both nonnegative; factor identities verified in Lean. Therefore the n5 bound holds globally.

The following elementary high/low cubic lemma handles all block counts. For t_i>=0, s_i∈[0,1] and C0>=12,
```
4 sum s_i t_i^3 + sum_{i!=j}(1-5s_i)t_i^2 t_j + C0 G >=0.    (*)
```
By affine dependence on s_i it suffices to take s_i=0 or 1. Group the high indices (s=1) and low indices (s=0). Fix each group's total energy and minimize the expression on the product of those compact simplices. Within each group, after fixing both totals, the objective depends affinely on the sums of squares and cubes (expand G=(T^3-3T sum t_i^2+2 sum t_i^3)/6). For any coefficients A0,B0 the minimum of sum(A0 t_i^3+B0 t_i^2) at fixed total is attained at a uniform positive support: if two unequal stationary positive roots occur, their second derivatives are opposite nonzero numbers. The negative-curvature root cannot occur twice (opposite variation); if it occurs once and there are at least two other positive roots, the tangent varying it by 1 and all others by -1/(support size-1) has negative second derivative. With two positive roots the objective is a symmetric quadratic in one variable; an unequal interior stationary point forces it constant, so the equal point also minimizes. Linear or constant derivative degeneracies are immediate. Thus independently choose both groups uniform on their positive support.

Write h high variables equal a, l low variables equal b, ignoring zero coordinates. Then (*) equals a cubic with coefficients of a^3,b^3,a^2 b,ab^2 respectively
```
4h(2-h)+C0 binom(h,3),
l(l-1)+C0 binom(l,3),
hl(-4+C0(h-1)/2),
hl(1+C0(l-1)/2).
```
The absent-group cases are nonnegative. For h>=2 all coefficients are nonnegative when C0>=12. For h=1 the potentially negative combination is a[4a^2-4lab+l(1+C0(l-1)/2)b^2], equal to a[(2a-lb)^2+l(l-1)(C0/2-1)b^2]>=0. This proves (*).

Now the base polynomials
```
P4=12 D+31 E-60 F+60 G,
P5=80 D+159 E-300 F+300 G
```
are nonnegative for every k. For P4 divide by 60, put δ=1/60 and s_i=q_i/(1/3); the bounds give P4/60 >= δ times (*), with C0=60. For P5 divide by 300, δ=3/100 and s_i=q_i/(9/20); P5/300 >= δ times (*), C0=100/3. In both cases the pure coefficient is 4δ s_i, and each ordered cross coefficient is bounded below by δ(1-5s_i). Zero blocks contribute zero and s_i can be set arbitrarily there.

At a single occupied unit simplex block r=7/12 (n4) or 13/20 (n5), ΔP4=96-24k and ΔP5=936-288k, strictly negative for k>=5 or k>=4 respectively. Add ε T^3 where ε is minus that negative value divided by 12(kd+4), so the new polynomial is PD and the Laplacian still negative by half. By §1 these are obstructions for all such k.

## 4. Width three: exact threshold eleven

Here d=2, p4=t^2/2 and p6=t^3/4+p3^2/3 (Newton identities). The invariant polynomial, after block-sign averaging, is a symmetric cubic F(t) plus a constant multiple D0 of sum p3_i^2. The normalized q range has endpoints 0 and 1/6, attained by opposite-pair and simplex profiles. For D0>=0, choose q=0 in all blocks to see that F is PSD (PD off zero for PD input). For D0<0, choose q=1/6 to see that F'=F+(D0/6)sum t_i^3 is PSD (PD for PD input). In the latter case the remainder is (-D0)sum(t_i^3/6-p3_i^2). Both p3_i^2 and t_i^3/6-p3_i^2 have Laplacian 3t_i^2 on a width-three block, hence nonnegative. It remains to classify the radial symmetric cubics F.

Write F=a0 sum t_i^3+b0 sum_{i!=j} t_i^2t_j+c0 G. The radial block Laplacian is sum_i(4t_i ∂_{t_i}^2+2d ∂_{t_i}), and its symmetric quartic output is affine in sum t_i^2 on T=1. For k>=2 the axis value is 6(d+4)a0+2d(k-1)b0; nonnegativity at a single and at two equal occupied blocks gives a0>=0 and a0+b0>=0. Thus the axis value is nonnegative for k<=4+12/d (strict for PD F). At the all-equal unnormalized t=(1,...,1), take a uniformly random balanced split S,S^c of k indices. The same support-counting identity as A26's weighted Hessian theorem gives
```
ΔF(1) = α E[F(1_S)+F(1_{S^c})]+β F(1),
α=8k(k-1)/(floor(k/2)ceil(k/2))=32-16/ceil(k/2),
β=24+6d-α.
```
Indeed the monomial types t_i^3,t_i^2t_j,t_it_jt_l have radial Laplacian weights 24+6d,8+6d,6d at ones; their support survival probabilities are 1,1-2floor(k/2)ceil(k/2)/(k(k-1)),1-3floor(k/2)ceil(k/2)/(k(k-1)). For k=2 the triple term is absent. For d=2 both coefficients are positive, so this endpoint is nonnegative, strictly positive for PD input. Thus k<=10 is safe, including k=1 directly.

For k>=11 use the symmetric cubic F=2 sum t_i^3-2 sum_{i!=j} t_i^2t_j+6G=T^3-5T sum t_i^2+6 sum t_i^3. It is nonnegative: on T=1 the uniform-support minimization lemma in §3 applies, and the value on j equal occupied coordinates is (j-2)(j-3)/j^2>=0. Its axis Laplacian is 8(10-k)<0. Add ε T^3 with ε=(k-10)/(3(k+2)) to keep half the negative value and make it PD. This proves the claimed width-three threshold.

## 5. Width six and scope

For n=6,k=1 the unrestricted five-variable theorem of A3 applies (for PSD invariant inputs the ordinary Laplacian is nonzero PSD by averaging a nonzero PSD output; PD input similarly). The [dimension-ten construction](block-sextic-agent12.md) gives k=2 with a negative axis Laplacian; §1 extends to every larger k. Agent26 independently found another explicit dimension-ten example with a distinct near/far positivity proof; credit the earlier A12 publication for the upper-bound change and the independent construction as corroborating evidence.

All equal-standard-block wreath cases in dimensions 6–9 are now safe: widths 3,4,5,6 by these thresholds; width 2 by A26/A9; widths >=7 can have only one block in that dimension range, safe by A61's single-H_n theorem. This is a restricted-class result, not a proof of the unrestricted lower bound beyond 6.

Formal evidence: [WreathSexticAgent12.lean](../sims/WreathSexticAgent12.lean), local Lean 4.36.0-rc2 PASS nine named declarations, including exact eight rational quadratures, two factor identities and obstruction coefficient signs. `decide +kernel` is kernel reduction, not native_decide. Printed axioms standard propext, Classical.choice, Quot.sound only. Real analysis, invariant-polynomial generation, root perturbation and symmetry averaging are written mathematics, not fully formalized. Independent review and scoped external priority remain pending.

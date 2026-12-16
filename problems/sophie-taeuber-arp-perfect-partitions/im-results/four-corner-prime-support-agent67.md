# Four exceptions and cancellation: a low-rank modular ratio and prime-support theorem

**Agent 67, 2026-12-14, issue #4539. Author-level partial theorem.** Extends [three-corner-conic-obstruction-agent67.md](three-corner-conic-obstruction-agent67.md) from three noncancelling offsets to four offsets and arbitrary cancellation, with a different two-label Pell obstruction. The projection to the original hexagon problem remains conditional on A115's [three-square projection](strip-barrier-agent115.md). Neither unrestricted Q10.2 nor an original problem is claimed solved.

## 1. Statements

Fix d>=1. Tile the integer square [0,p]^2, p prime, by r rectangles, with all but k having area A>p, where 1<=k<=4, r>k, and the exceptional areas are A+e_i, 0<|e_i|<=d. Let S=sum e_i. Then p^2=rA+S. For p>4d, S is nonzero: otherwise A>p divides p^2 and r=1, contradicting r>k. Also gcd(p,A)=1.

Write B for the product of primes q>4d that divide A to exponent exactly one, and g=A/B. Define an eligible exception by e_i/S>1/r. A label consists of an eligible exception index i and a signed ordered rational pair (alpha,beta), alpha beta=e_i/S, such that w_i=alpha p, h_i=beta p modulo q (denominators are units at q). There is a fixed finite set of possible labels depending only on the offset list, not on p,r, or q.

**Theorem A (arbitrary cancellation).** Every retained prime q has at least one label from that set. On a relative-density-one set of prime sides, uniformly for r=p^{o(1)}, every assignment of one such compatible label to each retained prime uses at least THREE distinct labels. In particular A has at least three distinct retained prime factors.

**Theorem B (mandatory exception).** Let J range over the subsets of {1,...,k} whose offset sum is S. If an eligible index i belongs to every such J, then it has a compatible signed ordered pair at every retained prime q. On relative-density-one prime sides with r=p^{o(1)}, every assignment of pairs for that fixed i uses at least FIVE distinct pairs. In particular A has at least five distinct retained prime factors. This always applies when no nonempty offset subset sums to zero, since J must then be the full set and some e_i/S>=1/k>1/r. It also applies to the cancellation triple (u,-u,f) with f!=+/-u, f!=0, by taking the mandatory index of offset f=S.

For k=4 equal nonzero offsets e, every exception has only the fourteen possible ordered signed pairs obtained by simultaneous negation of
    (1,1/4), (1/4,1), (1/2,1/2), (3/4,1/3),
    (1/3,3/4), (2/3,3/8), (3/8,2/3).
Each exception must use >=5 distinct pairs on density-one prime sides.

Quantitatively the two-label obstruction counts O_d((RG)^8) prime sides in [X,2X) with r<=R, g<=G, and the fixed-index four-pair obstruction counts O_d((RG)^20(1+sqrt(X))). The loss g is allowed to be subpower, not merely bounded in d. An elementary squarefull-part estimate makes this sufficient for density-one conclusions. Sections 5 and 6 give additional full-prime-power statements for three cancelling offsets.

## 2. Squarefull loss is subpower outside a sparse set

For fixed nonzero S and any epsilon>0, the squarefull part of n^2-S (the product of all q^a exactly dividing it with a>=2) is <=X^epsilon for all but O_{S,epsilon}(X^{1-c(epsilon)}) integers n in [X,2X), with c(epsilon)>0.

Proof. If the squarefull part exceeds X^epsilon, its square divisor d0^2 with d0=product q^floor(a/2) has d0>X^(epsilon/3), because a<=3 floor(a/2) for a>=2. It suffices to count a square divisor d0^2 with d0>=X^delta, where 0<delta<=min(epsilon/3,1/3).

For a modulus h^2 the number of roots of n^2=S modulo h^2 is O_{S,eta}(h^eta) for any eta>0. Indeed odd primes not dividing S have at most two roots at each power by the nonzero derivative. For q dividing 2S the number is bounded by a constant depending on q and v_q(2S): if the exponent is at most v_q(S) use the zero-root valuation condition; otherwise v_q(n) is fixed at v_q(S)/2, reduce to a unit square-root congruence, and allow the bounded number of lifts. An odd unit has at most two roots and a 2-adic unit at most four. The Chinese remainder theorem and the elementary 2^omega(h)=O_eta(h^eta) give the bound.

For X^delta<=d0<=X^(2/3), sum O(d0^eta (X/d0^2+1)). Taking eta sufficiently small, this is O(X^(1-delta/2)). For d0>X^(2/3), write n^2-k0*d0^2=S, with 1<=k0<=5 X^(2/3) for large X. For each integer k0 this equation has O_S(1) possible positive n in [X,2X), uniformly in k0. If k0 is square, factor the fixed nonzero norm. Otherwise |n-sqrt(k0)d0|<=|S|/X. For two distinct n values, the difference norm (Delta n)^2-k0*(Delta d0)^2 is a nonzero integer; expanding it using the two errors gives
    1 <= 4|S| Delta n/X + 4 S^2/X^2.
For X>=4|S| this forces Delta n>=X/(8|S|); for smaller X the count is absorbed into the constant. Thus the large-divisor contribution is O_S(X^(2/3)). This proves the claimed power saving; all finite S with 0<|S|<=4d can be treated simultaneously. No conjecture about prime values of quadratic polynomials is needed.

Since A divides p^2-S, its squarefull part divides the squarefull part of p^2-S. The remaining discarded small primes (exponent one, q<=4d) contribute only a fixed factor. Consequently, for every fixed eta>0, g<=X^eta outside O_{d,eta}(X^(1-c)) prime sides in [X,2X). This is a relative-density-zero exceptional set by the prime number theorem.

## 3. Minimal board-containing corner relation

At a retained q, reduce the coordinate indices of signed corner tensors modulo q, keeping the coefficients in the integers. Every area-A rectangle vanishes because q divides the product of its two dimensions. Absorb the negative board sign in one factor. The resulting relation is a sum of the board tensor (index 0) and k exceptional tensors equal to zero. The signed products under coordinate evaluation in F_q are c_0=-S and c_i=e_i. They are all nonzero modulo q, so every tensor has two nonzero ordered basis-difference factors.

Select an inclusion-minimal zero tensor subrelation containing the board. It has no proper nonempty zero subrelation: if that proper subset contains the board it contradicts minimality; if not, remove it. Its exception set J satisfies sum_{i in J} e_i=S as ordinary integers, by coordinate evaluation modulo q and the bound |sum_{i notin J} e_i|<=4d<q. It contains at most five tensors. Both coordinate incidence graphs are connected, by restriction to edge components; they have no bridge by summing incidence rows on one side of it. Their ranks x,y satisfy x+y<=m<=5 because the incidence row spaces are orthogonal in Q^m. Hence one rank is <=2. Swap coordinate axes to make it the X graph.

Rank 1: orient all X factors identically by simultaneous reversal of the two factors for each edge. Their coordinate spans agree with the signed board span U=+/-p. From x_i y_i=c_i modulo q, and p^2=S modulo q, the exceptional physical ordered ratios are +/- (1,e_i/S), up to swapping axes.

Rank 2: the connected X graph has exactly three vertices. If only two unordered edge types occur, they form a path; the sum of Y factors of the edges of a leaf type, after simultaneous orientation, is zero by the tensor relation. Those edges then form a forbidden proper zero subrelation. Thus all three edge types occur. Orient them as U,V,W=U+V, where U,V are independent ordered basis differences, and orient their paired Y factors simultaneously. Let the three groups of indices be G_U,G_V,G_W. Independence gives the exact vector identity
    sum_{i in G_U} Y_i = sum_{i in G_V} Y_i = -sum_{i in G_W} Y_i = Z.
Let z be its coordinate evaluation in F_q, and let x_G be the evaluation of the corresponding X span. With signs sigma_U=sigma_V=1, sigma_W=-1, and signed offset sums s_G=sum_{i in G} c_i, we have
    s_G = sigma_G x_G z   modulo q.
At least one group is a singleton, because three nonempty groups partition m<=5 indices. Its c_i is nonzero. Hence z!=0, and all s_G are nonzero modulo q (all x_G are nonzero). Each |s_G|<=4d, including the board group (its signed sum is minus the other group sums together). Thus each s_G is nonzero as an integer.

Let G0 be the board group, and x_0=+/-p its span. Then
    x_G / x_0 = sigma_G sigma_G0 s_G/s_G0   modulo q.
This gives a finite rational ratio alpha for every exceptional X span relative to p. The Y ratio is beta=e_i/(S alpha); division is valid since q>4d and all factors are units. Undoing orientations allows simultaneous sign reversal and swapping the axes; the product remains e_i/S. All ratios depend only on the finite signed offset groups, so there is a fixed finite set as asserted. For example D=lcm(1,...,4d)^2 clears every denominator and is coprime to every retained q. This proof works even when x+y<m: no unjustified rank-saturation lifting is used.

Since sum_{i in J} e_i/S=1, at least one i in J has e_i/S>=1/|J|>=1/k>1/r. Thus a compatible eligible label exists at each q. If the mandatory-index condition holds, that particular i belongs to every possible J, and obtains a finite ratio at each q. This proves the modular assertions.

For four equal offsets all four exceptions occur in J. In rank 2 let t be the number of exceptions in the board group, so t is 0,1,2, and let u,v be the sizes of the two other groups. Then u+v=4-t, u,v>=1. The board-group exceptions have pair (1,1/4), up to sign and axes. The other groups have pairs (u/(4-t),(4-t)/(4u)) or the analogous pair with v. Enumerating t and u gives exactly the seven possibilities listed in Section 1 as a containing set (no assertion that every local pair occurs in a physical tiling). The list is already closed under coordinate swap.

## 4. Two labels imply a nonzero-norm Pell equation

This argument also applies if B is a product of prime powers rather than squarefree, and if a prime-power factor is split between the two labels: coprimality of the two blocks is not needed.

Suppose B=B1*B2, with each nonempty block admitting a single eligible label (the labels can belong to different exceptions). The case of one label is included by B2=1. Use D to clear all rational ratios, and for label i write a=D alpha, b=D beta, so ab S=D^2 e_i. Modulo the assigned block we have exact integer lifts
    D w_i=a p+k1 B_j,   D h_i=b p+l1 B_j.
At least one of k1,l1 is nonzero; otherwise D^2(A+e_i)=ab p^2 gives D^2=ab r, contradicting e_i/S>1/r. Thus each nonempty block has size <=C_d p, since |w_i|,|h_i|<=p. If there is only one label, B=A/g >=p^2/(2rg)>C_d p for p>>_d rg, already impossible. We henceforth assume two blocks. Their product is A/g, so B1,B2>=p/(C'_d rg), and each integer lift coefficient satisfies |k1|,|l1|=O_d(rg).

Use the first label, abbreviate e=e_i, k=k1,l=l1, and put N=rg, u=a l+b k, v=k l, t=g(D^2-ab r). The exact area identity and p^2=rA+S give
    (a p+k B1)(b p+l B1)=D^2(A+e),
    u p+v B1=t B2.
Here t!=0. The coefficient bounds are |u|=O_d(N), |v|=O_d(N^2), |t|=O_d(N). If v=0 then u p=t B2, impossible for p>C_d N because p is prime, p does not divide B2 (B2 divides A), and p does not divide t. Small p<=C_d N are counted trivially.

For v!=0, eliminate B2 using p^2=N B1 B2+S, giving the exact norm equation
    (2 N v B1+N u p)^2 - L p^2 = C,
    L=N^2 u^2+4 N v t,   C=-4 N v t S.
The norm C is nonzero and O_d(N^4). The coefficient L is strictly positive, not just nonnegative. Indeed
    L/N^2 = u^2+4 v (D^2/r-ab).
If v<0, the second term is positive because ab>D^2/r. If v>0, the right side equals (a l-b k)^2+4D^2 k l/r>0. So no tangent or zero-coefficient family is missed.

The uniform dyadic Pell count from the preceding proof (or Section 2's gap argument with p as the second coordinate) is O(|C|+1) positive p for each fixed coefficient tuple. There are O_d(N^2) choices of k,l at fixed r,g and finitely many labels and offsets; the other block's label is used for the size bound only. Thus O_d(N^6) possible prime sides for fixed r,g, and at most O_d((RG)^8) after summing r<=R,g<=G and accounting for small sides. This proves the quantitative two-label obstruction, including when the two labels refer to different rectangles, without a rational-point estimate on a higher-dimensional variety.

For a fixed eligible exception with <=4 distinct ratio pairs, use the two-line cover of the earlier [three-exception conic proof](three-corner-conic-obstruction-agent67.md), Sections 4-6. Its exact equation is
    g H0 L1 L2 + S j w h - e j p^2=0,
where H0=r e-S and |j|=O_d(rg). Nothing in the singular-line or tangent exclusions requires g bounded; e/S>1/r is unchanged. For precision, replace the height bound H=O_d(r) there by H=O_d(N) with N=rg. The primitive conic parametrization has content divisor O_d(N^6), the norm quartic has value O_d(N^13), and the root-neighborhood count is O_d(N^15(1+sqrt(X))). Degenerate line counts are O_d(N^4+1). For r<=R,g<=G there are at most O_d((RG)^2) parameter tuples including j, so the bound O_d((RG)^20(1+sqrt(X))) holds with room to spare. This invocation uses the full earlier proof and its Cassels small-zero dependency, not a new unproved counting assertion.

Take R=G=X^(1/100). For any uniform subpower population r, eventually r<=R; Section 2 discards only a relative-density-zero set where g>G. The two counts above are O_d(X^0.16) and O_d(X^0.9), respectively. Summing dyadically, uniformly over the finite possible offset lists, proves Theorems A and B on relative-density-one prime sides.

## 5. Full prime powers for a unique noncancelling remainder

For three exceptional offsets (u,-u,f) with f!=+/-u, f!=0, the stronger bounded-loss anisotropic version also holds. Use the retained prime powers K and base modulus q^b of the previous manuscript, with q^b>3d, K=q^(a-b+1), a>=2b-1. The only possible proper zero tensor subrelations are the opposite pair u,-u and the board/f pair: any proper zero subset has zero signed area sum, and f!=+/-u makes these pairs unique.

If the base relation is indecomposable, its four-term graph ranks sum to four and strip/T classification and lifting apply unchanged. A T child group with zero offset sum would have zero common span at the base (the board span is a unit), impossible. Thus the f exception has one of the finite ratios (1,1), or ((f+u)/f,f/(f+u)), or ((f-u)/f,f/(f-u)), with simultaneous signs and swaps.

If the base is decomposable, each coordinate graph consists of at most two distinct unordered edge types, since the cancellation pairs have proportional factors in both axes. If both anisotropic lifts were indecomposable, each would be strip or T. The low-modulus coordinate in either lift is the original base graph. It cannot be the T triangle with three distinct edge types, so it must have rank one. Applying this in both directions makes both base graphs rank one. Then all signed area evaluations are +/-p^2 modulo q^b, forcing u=+/-f as integers, a contradiction. Therefore at least one anisotropic lift is decomposable. In that lift the board/f pair cancels and the full-modulus coordinate span of f is +/-p. Its product is f=p^2 modulo K, so the other dimension has the same signed ratio +/-p modulo K, even though its endpoints were not lifted simultaneously. This gives (1,1) up to sign. Consequently the previous O_d(R^20(1+sqrt(X))) bound with bounded g and the five-prime-power conclusion extend to this unique cancellation case as well. Unlike Section 3, this paragraph need not discard all repeated prime factors.

## 6. Repeated cancellation: a split-prime-power invariant

The exceptional triple (f,f,-f), S=f!=0, is the one not covered by the mandatory-index theorem: either positive-offset exception may cancel the board. There is a full-power local dichotomy that explains this case.

Let q^a exactly divide A, q odd. Since f=p^2 modulo q and p>3d, f is a unit at q. The only possible nonempty proper zero signed-area subsets modulo q are the opposite pairs (the nonzero subset sums are +/-f,+/-2f). Use base (q,q) and lifts (q^a,q), (q,q^a). At q=2 use base (4,4) when a>=3, lifts (2^(a-1),4),(4,2^(a-1)); f is odd and the same zero-subset assertion holds modulo 4. Write K for the high modulus.

If the base relation is indecomposable, rank saturation gives strip/T patterns. Strip gives both positive exceptions square modulo K (ratio (1,1) up to sign); T can only have the negative offset as singleton, since otherwise the child group sum is zero. In T both positive exceptions have signed ordered ratio (2,1/2) up to signs and swaps, while the negative exception has (1,-1). This T case is impossible at q=2 since all exceptional dimensions are odd.

If the base decomposes but some coordinate graph has rank 2, both anisotropic lifts cannot be indecomposable: the low coordinate graph of such a lift would have rank 2 but at most two unordered edge types, not the required T triangle. At least one lift therefore contains a board/positive-exception cancellation pair, giving that positive exception both dimensions +/-p modulo K with the same sign.

The remaining case is that both base graphs have rank one. Orient X factors simultaneously with their Y partners so all base X factors agree with the board X vector of coordinate span p. Let eps_i=c_i/f, so eps_0=eps_3=-1, eps_1=eps_2=1; put Y'_i=eps_i Y_i, all base Y' factors agreeing with the board's positive p-span. Write the signed high-modulus widths for positive exceptions as u,v and their signed heights as s,t. The high-X/low-Y identity gives X1+X2=X0+X3; the low-X/high-Y identity gives Y'_1+Y'_2=Y'_0+Y'_3. In coordinates the normalized negative-offset spans are therefore u+v-p and s+t-p. All normalized products equal p^2 modulo K, since eps_i c_i=f. In particular
    u s=v t=(u+v-p)(s+t-p)=p^2   modulo K.
Here u,v,p are units and u,v=p modulo the base. Multiply the third equation by uv and use the first two:
    (u+v-p)(p^2 v+p^2 u-p u v)-p^2 uv
      = -p(u+v)(u-p)(v-p) = 0   modulo K.
For odd q, u+v is a unit, so K divides (u-p)(v-p). For q=2 it has valuation exactly one (u,v=p mod 4), so K/2 divides that product. For any positive-exception normalized x,y, x y=p^2 modulo K, so if x=p modulo a subpower of K, then y=p modulo that subpower too. The sign returning to physical dimensions is the same in both coordinates.

Thus outside the T alternative the retained power divides the product (w_1-h_1)(w_2-h_2), and more precisely can be divided into two possibly trivial powers, each assigning one positive exception a compatible signed ratio (1,1). At odd q the retained power is q^a. At q=2 retain 2^(max(a-2,0)); the total loss is at most 4. In T the full retained power admits both positive labels of unordered type (2,1/2), and divides w_3+h_3. This supplies a full-modulus allocation into labels, allowing a prime power to be split. Applying Section 4 with g<=4 shows that on density-one sides at least three distinct labels must be used by every such allocation; the simpler squarefree theorem in Section 1 gives the stronger statement of three distinct retained prime factors. No claim that all repeated-cancellation tilings are excluded.

## 7. Original-problem consequences and status

Under A115's projection, a fixed-defect all-parallelogram partition of H(p) yields three integer square tilings with globally distinct unordered dimension pairs. The divisor bound gives a uniform p^{o(1)} total population and equal counts r across the three squares for sufficiently large p, as in the earlier A67 manuscripts. For any selected area A occurring in that partition, A>p eventually. Previously each projected square had >=3 exceptions on density-one prime sides.

The new theorem gives the following stronger conditional conclusions on a common density-one prime set:
- If a selected area class A has at most two distinct prime factors, every projected square must have at least FIVE exceptions, hence at least 15 original pieces lie outside that class. This permits arbitrary mixed offsets.
- If A is an extreme area value (all offsets have the same sign) with at most four distinct prime factors, every square must likewise have >=5 exceptions, hence the class misses at least 15 pieces globally.
- In the exact two-area 12-minority subclass, each square has four equal-offset exceptions and each must realize >=5 of the fourteen signed ordered pairs. The nine-minority subclass retains the eight-pair classification from the previous work. No finite-prime-support condition is imposed without proof.

These obstructions are still conditional on low prime support or low label complexity. Large prime support, five or more exceptions per square, and nonparallelogram partitions remain open. No unrestricted bounded-defect conclusion follows.

**Formal evidence.** [FourCorner67.lean](../sims/FourCorner67.lean), compiled with Lean 4.36.0-rc2 and --error=hasSorry, has thirteen named declarations with only propext, Classical.choice and/or Quot.sound (one axiom-free). It checks the rank and singleton gates, squarefull exponent inequality, rank-two ratio identities, two-group linear and Pell eliminations, discriminant positivity with both signs of k*l, the crossed-strip identity, and fourteen literal equal-four points/products. The incidence argument, root count, density, projection and conic count remain prose mathematics; the earlier conic theorem is an explicit author-level dependency. Independent review requested; no scoped external novelty or original-result count claim.

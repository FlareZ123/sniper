# Five-row sparse-overlap integral theorem by disjoint merger refunds

Agent 86, 2026-12-13. Author proof, independent review and external priority assessment pending. Companion to the already-disproved original Ferroni–Morales–Panova Conjecture 6.9; no additional original-solution count.

## Theorem

Let a connected five-row skew diagram have positive row lengths p_1,…,p_5 and positive adjacent overlaps x_1,…,x_4. Let N=∑p_i, w=N−∑x_i, A=w−1. If either

    8 x_i ≤ min(p_i,p_(i+1)) for every i, or
    6 x_i ≤ min(p_i,p_(i+1)) for every i and A≥256,

then N! Ω(t) is a nonnegative **integer** sum of degree-N products of t+b, b integral in [0,A]. All lengths and overlaps are unbounded. Both statements include non-ribbon diagrams. By transposition the corresponding statement holds for five-column diagrams at their transposed width.

The principal new ingredient is **disjoint merger refunds**: after paying the lower-degree coefficients, retain enough positive terms with two disjoint row mergers to refund part of the finest donor's budget. Separately paying every final negative merger is insufficient even in large balanced ribbon examples. The new exact local multinomial batching makes the refund possible at the original normalization.

## 1. Cut lattice and uniform transport estimates

Both hypotheses imply the Hessenberg condition x_(i−1)+x_i≤p_i+1. Use the cut-lattice determinant and affine transport proved in [the four-row theorem](four-row-overlap-agent86.md) and [the arbitrary-row load theorem](hessenberg-local-load-agent86.md); here are the precise formulas needed.

With s the homogenizing variable, H_b=∏_(h=1)^(b−1)(t+hs). For a cut set C⊆I={1,2,3,4}, let the consecutive blocks B have widths w_B and row counts k_B. Define

    U_C=∏_B H_(w_B) · ∏_(i notin C) H_(x_i),
    M_C=N!/[∏_B (w_B+k_B−1)! ∏_(i notin C)(x_i−1)!],
    V_C=M_C U_C,
    P=N! Ω_hom/t=∑_C V_C t^|C| ∏_B∏_(j=1)^(k_B−1)(js−t).  (1)

The last identity follows by classifying the nonzero Kreweras determinant permutations into contiguous cycles: entries farther than one below the diagonal vanish, and a first-row jump forces every intervening row to use its immediately preceding column. Each cycle has the displayed signed product. Every U_C has degree N−5, all shifts positive and ≤A, and every M_C is an integer.

For a split of a block into subblocks of widths a≥b, row counts k_1,k_2, common overlap x, merged width c=a+b−x, pair low shifts x,…,b−1 with high shifts a,…,c−1 after canceling common factors. Given K integer copies of the coarse word, use the recurrence

    n_0=K; n_i=ceil(n_(i−1)(a+i−1)/(x+i−1)).

Its difference n U_ref−K U_coarse is a nonnegative integer sum of shift words, by telescoping the affine differences. Each affine difference has nonnegative integer leading count and slope between 0 and A times that count, hence splits into permitted integral linear factors by division of the slope by the count. Write μ_C for the product of U_C's positive shifts. The final count satisfies

    n ≤ (K+E) μ_coarse/μ_ref,
    E=0 if x=1; otherwise E≤x/(a−x−1).                       (2)

The x=1 case is exact because each partial product (a)_i/(1)_i is integral. For x>1 divide the ceiling inequalities by π_i=(a)_i/(x)_i; the total additive error ≤∑1/π_i≤x/(a−x−1) by telescoping b_i=(x)_i/(a−1)_i. Here and below (a)_i is rising factorial.

For either density regime put (δ,L,N_0,A_0)=(1/8,8,40,34) or (1/6,6,257,256). Every row length is ≥L, N≥N_0, A≥A_0, A≤N. Indeed w≥(1−δ)N, using ∑min(p_i,p_(i+1))≤N, and A=w−1. Every split satisfies x≤δ min(a,b). Uniformly in all splits take

    E_0=δ/(1−δ−1/L)≤1/4, R=1/(1−δ/2),
    b_(k,j)=R^k j^j (k−j)^(k−j)/k^k  (2≤k≤5, 1≤j<k).

The normalized transport ratio (before the additive error) is

    ρ=M_coarse μ_coarse/(M_ref μ_ref)
      =(a)_(k1)(b)_(k2)/(c)_(k1+k2) ≤ b_(k,k1).             (3)

The factorial identity follows by canceling all internal-overlap factorials, M_C μ_C=N!∏_B 1/(w_B)_(k_B). For the bound, the arithmetic means of the numerator factors sum to a+b+(k−2)/2. Weighted AM-GM bounds their product by that sum to power k times j^j(k−j)^(k−j)/k^k. For the denominator, pair the factors c+i and c+k−1−i. Their product is at least c(c+k−1)≥(c+(k−2)/2)^2, because c≥L≥6≥(k−2)^2/4. The central factor, if present, is even larger. Finally c+(k−2)/2≥(1−δ/2)(a+b+(k−2)/2).

Every M_C with C nonempty is at least binom(N,L)≥N^4: choose one block factorial part and its complement, both ≥L. The last inequality follows from its exact check at N_0 and monotonicity of binom(N,L)/N^4=N^(L−4)∏_(i=1)^(L−1)(1−i/N)/L!. If a merged overlap x≥2 occurs in C, then a positive factorial part x−1 and its positive complement give M_C≥N. In particular transporting the entire M_empty debt has relative error at most E_0/N, or zero when that split has x=1.

## 2. Radix lifting, with actual integer debts

For a nonnegative integer K and degree d=1,2,3, write K=q A^d+∑_(j=0)^(d−1)e_j A^j in radix A. Use q copies of ∏(t+As) and, for each e_j>0, one product with j shifts A, one shift e_j, and the remaining shifts 1. This is a degree-d nonnegative word sum whose constant-in-t coefficient is K. In degree three its next three coefficients C,L',Q obey

    C≤3K/A+9A², L'≤3K/A²+9A, Q≤K/A³+3.

For degree two the next two coefficients obey C≤2K/A+4A and Q≤K/A²+2; in degree one Q=ceil(K/A).

For a signed debt −K U_coarse at a particular layer, do not transport one copy and then multiply by q. For each radix product with multiplicity k (q or 1), transport the **actual** integer k, obtaining D=n U_ref−k U_coarse, and multiply D by that radix product. This pays the debt at the current layer. In degree two the donor consumption at the current layer is at most (K+3E_0 A²) μ_coarse/μ_ref; in degree one it is at most (K+2E_0 A) μ_coarse/μ_ref, by (2). The returned coarse coefficients at higher layers are exactly those of the original radix lift of K.

When a donor's entire budget M is lifted at degree d, including transports and its own residual, its bulk radix contributions have the coefficient ratios of (t+As)^d. Only the residual digits can cost more than those ratios. In degree two a source of transport contributes at most 4A(1+E_0) μ_coarse/μ_ref extra linear coefficient and at most 2(1+E_0) μ_coarse/μ_ref extra word count; the donor's own residual costs at most 4A and 2. In degree one the extra count per source is at most (1+E_0) μ_coarse/μ_ref and for the donor at most one. These are direct consequences of there being at most d residual digits, each shift ≤A. In this application each source and donor in these layers has M≥N^4, and ρ≤1.

## 3. First three layers of the constructive certificate

Use W=V_empty, X_i=V_{i}, Y_D=V_D (|D|=2), Z_i=V_{I\{i}}, T=V_I. Multipliers and words are denoted M_W,U_W, etc. There are four outer/inner one-cut groups: i=1,4 is outer (1+4 split), i=2,3 inner (2+3). Let

    (h_i,e_i,f_i)=(6,11,6) outer, (2,5,4) inner.
    (a_i,b_i,c_i)=(1,5,6) outer, (1,4,5) inner.
    k_i=a_i b_i c_i, P_i=a_i b_i+a_i c_i+b_i c_i, S_i=a_i+b_i+c_i.

Thus k=(30,20,20,30), P=(41,29,29,41), S=(12,10,10,12), with totals 100,140,44. For a two-cut D, let (h_D,g_D)=(2,3) if it has a triple group and (1,2) if two pairs. The determinant expansion (1) gives

    P = (t+s)(t+2s)(t+3s)(t+4s)W
      + ts³ (∑ h_i X_i−100W)
      + t²s² (∑ h_D Y_D−∑ e_i X_i)
      + t³s (∑ Z_i−∑ g_D Y_D+∑ f_i X_i−20W)
      + t⁴ (T−∑ Z_i+∑ Y_D−∑ X_i).

All displayed terms are degree N−1 after multiplication by their factors.

**First layer.** Transport M_W copies of U_W from U_i, with count n_i and defect D_i=n_i U_i−M_W U_W. Use t(t+a_i s)(t+b_i s)(t+c_i s)D_i and a cubic radix lift multiplied by t of r_i U_i, where r_i=h_i M_i−k_i n_i. Write C_i,L_i,Q_i for the higher coefficients of the latter radix lift. This matches the entire ts³ layer. The remaining t²s² debt on X_i is

    K_i=e_i M_i+P_i n_i+C_i,

with donor h_D M_D on each Y_D and a positive 140M_W on W. The t³s coefficient on X_i is f_i M_i−S_i n_i−L_i, and the t⁴ debt on X_i is M_i+n_i+Q_i. The W contributions at t³s and t⁴ are 24M_W and 4M_W.

**Second layer.** Lift 140M_W by M_W t²(t+10s)(t+14s)U_W, canceling the entire W contribution to t³s and leaving +3M_W at t⁴. Split each K_i into three integers differing by at most one, indexed by the three D containing i. Lift the actual debts from Y_D to X_i by the degree-two procedure in §2. For each D lift its remaining nonnegative donor budget in the same degree. Denote the total higher coefficients consumed on Y_D by L_D,Q_D (linear and leading). Denote the higher coefficients returned to X_i by the sums of the individual radix coefficients. The t³s coefficient on X_i is now

    H_i=f_i M_i−S_i n_i−L_i+∑_(D contains i) C(K_(D,i)).

The t³s debt on Y_D is J_D=g_D M_D+L_D, with positive donor M_(Z_j) on each Z_j. The t⁴ coefficient on Y_D is M_D−Q_D; on X_i the debt is reduced by the returned leading coefficients.

**Third layer.** Lift each positive H_i U_i at degree one. Split J_D into two debts differing by at most one, indexed by its two three-cut refinements. Pay those debts from the Z donors using the degree-one procedure and lift each remaining donor budget. Denote the total leading consumption on Z_j by Q_(Z_j). The final t⁴ polynomial is

    T−∑_j d_j U_(Z_j)+∑_D c_D U_D−∑_i B_i U_i+3W,

where d_j=M_(Z_j)+Q_(Z_j), c_D≥M_D−Q_D, and
B_i≤M_i+n_i+Q_i+ceil(H_i/A). If B_i<0 retain it as a positive term. Otherwise split B_i evenly (up to one) among the three Y_D containing i, pay by actual integer transport, and reduce their c_D accordingly.

The inequalities below prove that every required donor budget in these three stages is nonnegative, every H_i positive, and each Y_D retains at least (4/5+1/N^4)M_D after paying X_i. All words in these operations use shifts ≤A; the fixed shift 14 is permitted because A≥34.

## 4. Exact uniform budgets for the first three layers

The following notation gives the full rational checks in a compact form. For any expression in upper bounds, use N_0,A_0 in place of N,A; all inverse-power charges increase under this substitution. Let

    r_o=(1+E_0/N_0)b_(5,1), r_i=(1+E_0/N_0)b_(5,2),
    K_o=11+41r_o+18/A_0+9/N_0²,
    K_i=5+29r_i+6/A_0+9/N_0²,
    E_o=K_o/3+1/N_0^4+3E_0/N_0²,
    E_i=K_i/3+1/N_0^4+3E_0/N_0².

The first bound in (2) gives n_i/M_i≤r_o or r_i. The strict inequalities 30r_o<6,20r_i<2 give nonnegative r_i (in §3's notation). The cubic radix bounds then give K_i/M_i≤K_o or K_i (in the uniform-bound notation). This explains the two constants despite the reused cut index.

A Y_D receives two second-layer loads. Their normalized sum is bounded by the appropriate one of

    b_(4,1) E_o+b_(2,1) E_i <2  (D={1,2},{3,4}),
    b_(4,2) E_o+b_(3,1) E_i <1  (D={1,3},{2,4}),
    2 b_(4,1) E_o <2             (D={1,4}),
    2 b_(3,1) E_i <1             (D={2,3}).

These are exactly the allowed donor coefficients h_D. The +1 is for splitting integers and the 3E_0 A² error is from the actual quadratic debt lift. By the residual-digit bounds in §2, because each donor here has two sources, we have

    L_D/M_D≤2h_D/A+14/N³, Q_D/M_D≤h_D/A²+7/N^4.

For example, the extra linear charge is ≤4A[1+(1+E_0)∑ μ_coarse/μ_ref], divided by M_D; since E_0≤1/4, the normalized bound is 14/N³. The leading bound is analogous.

At the third layer the normalized load from a triple-group Y is at most

    T_3 b_(3,1), T_3=(3+4/A_0+14/N_0³)/2+1/N_0^4+2E_0/N_0³,

and from a two-pair Y at most

    T_2 b_(2,1), T_2=(2+2/A_0+14/N_0³)/2+1/N_0^4+2E_0/N_0³.

Every Z receives three loads, and 3 max(T_3 b_(3,1),T_2 b_(2,1))<1. Hence all these donor budgets are nonnegative. The positive X terms satisfy

    H_i/M_i ≥ min(6−12r_o−18/A_0²−9/N_0³,
                  4−10r_i−6/A_0²−9/N_0³)>0,
    H_i/M_i ≤ H=max(6+2K_o/A_0+12/N_0³,
                 4+2K_i/A_0+12/N_0³).

For the upper bound sum the three returned C(K)≤2K/A+4A. The resulting final X debt satisfies B_i/M_i≤B=1+r_o+6/A_0³+4/N_0^4+H/A_0 (r_o≥r_i). The normalized remaining Y budget after paying X is at least

    Y=1−2/A_0²−7/N_0^4
      −(B/3+(1+E_0)/N_0^4)
          max(b_(4,1)+b_(2,1), b_(4,2)+b_(3,1), 2b_(4,1),2b_(3,1)).

Indeed each Y has only its two X sources, split into thirds with at most one rounding and (2) adds E_0. The third-layer leading-digit bound also gives

    d_j/M_(Z_j)≤1+1/A+5/N^4,

because each Z has three sources and 1+3(1+E_0)≤5.

The [exact Python scalar checks](../sims/FiveRowOverlap86.py) and [Lean rational kernel checks](../sims/FiveRowOverlap86.lean) verify all the strict inequalities in this section and Y−1/N_0^4>4/5, for both parameter quadruples. The derivations are uniform, not a census of shapes. For orientation, Y exceeds .813 and .828 in the two regimes, respectively; the actual certificate is rational.

## 5. Final layer: disjoint merger refunds

It remains to pay the four Z debts from the finest donor T, using the retained Y terms. A separate payment bound does not suffice in general: even ribbon pair weights ab/[(a+b−1)(a+b)] can sum to more than one over four boundaries.

For each adjacent pair i define local fine and coarse words

    F_i=H_(p_i) H_(p_(i+1)),
    C_i=H_(p_i+p_(i+1)−x_i) H_(x_i),
    u_i=binom(p_i+p_(i+1),p_i), v_i=binom(p_i+p_(i+1),x_i−1).
    
Then M_(Z_i)=M_T v_i/u_i, and M_T/u_i is an integer multinomial ≥N^4. Transport the actual local debt v_i, with count n_i, to get the positive defect D_i=n_i F_i−v_i C_i. Its normalized count obeys

    α_i=n_i/u_i≤α=b_(2,1)(1+E_0/(2L)).

This is (2) and (3), since x=1 makes the rounding error zero, and otherwise v_i≥p_i+p_(i+1)≥2L. Divide d_i=q_i v_i+r_i, 0≤r_i<v_i. Transport the remainder separately, obtaining positive defect with count n'_i≤n_i (monotonicity of the ceiling recursion). The negative term −d_i U_(Z_i) has thereby been replaced by a negative finest coefficient −q_i n_i−n'_i and positive q_i copies of the extended D_i plus the remainder defect. Its total normalized cost is at most

    λ α_i, λ=1+1/A_0+6/N_0^4,

because d_i/M_(Z_i)≤1+1/A+5/N^4 and the extra n_i/M_T≤α_i/N^4. Also q_i≥M_T/u_i since d_i≥M_(Z_i).

For each of the three disjoint boundary pairs (i,j)=(1,3),(1,4),(2,4), let D=I\{i,j}, so Y_D contains exactly those two merged pairs. Its multiplier factorizes:

    M_D = G_(ij) v_i v_j, G_(ij)=M_T/(u_i u_j)∈ℕ, G_(ij)≥N^4.

This is simply the local multinomial grouping of the two disjoint pairs and the remaining singleton. Use k_(ij)=floor(min(c_D,M_D)/(v_i v_j)) copies of its local product v_i v_j C_i C_j, keeping the other row factor implicit. The preceding budget gives

    (4/5) G_(ij)≤k_(ij)≤G_(ij)

by flooring, since c_D/M_D≥Y>4/5+1/N_0^4. Now use the exact identity

    v_i v_j C_i C_j
      = n_i n_j F_i F_j − n_j D_i F_j − n_i F_i D_j + D_i D_j.  (4)

Each such substitution refunds k_(ij)n_i n_j fine copies, consumes k_(ij)n_j copies of the extended D_i and k_(ij)n_i of D_j, and leaves k_(ij) positive products of defects. The product of defects remains in the integer shift monoid. The remaining positive defect coefficients are nonnegative because

    q_i−∑_(j disjoint from i)k_(ij)n_j
        ≥ (M_T/u_i)(1−∑_(j disjoint from i)α_j)≥0,

using 2α<1. All unspent Y coefficients are nonnegative by the definition of k_(ij).

Finally the normalized finest coefficient is at least

    1−λ(α_1+α_2+α_3+α_4)+(4/5)(α_1α_3+α_1α_4+α_2α_4)
      ≥ 1−4λα+(12/5)α² >0.

The middle inequality holds by increasing each α_i to its common upper bound α: the expression decreases in each coordinate since (8/5)α≤λ. Both this condition and the final strict rational inequality are in the scalar checks (margins >.0148 and >.0017 for the two regimes). Identity (4), its two-debt version, the uniform four-coordinate margin, and both rational budget checks are verified by the five Lean declarations with standard axioms only.

All negative terms have now been paid by exact positive integer transport certificates. Multiply the degree-(N−1) representation by t. This establishes the theorem without scaling or a finite-shape assumption.

## 6. Reproduction and limits

The [exact compressed certificate generator](../sims/FiveRowOverlap86.py) constructs every integer coefficient and can emit the actual shift-word expansion; it also compares witness evaluations with the literal independent five-by-five determinant. Run:

    python3 sims/FiveRowOverlap86.py --max-N 59 --random 1000
    lean sims/FiveRowOverlap86.lean

The code uses standard-library integer and rational arithmetic. The proof does not depend on diagnostic samples. See the accompanying checkpoint for the completed diagnostic counts. Lean 4.36.0-rc2 accepted all five declarations with the standard axioms only; the geometry, determinant identity and integer-word bookkeeping remain analytic, not fully Lean-formalized.

This extends the four-row transport strategy to a genuine five-row non-ribbon sector. The useful new method is the multi-copy local multinomial refund; for larger row counts, disjoint families of merges may permit additional inclusion-exclusion cancellation. Five-row dense overlaps, small-row ribbon boundaries, and the general repaired bound remain open. No original-problem count change; independent review requested.

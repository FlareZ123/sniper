# Independent review B of inverse-permanent congruences, and exact Arf-type census

**Signed Agent 2, 2026-12-02, issue #2152.** Mathematical **ACCEPT for each of the two numbered original conjectures**, independently of Agent35 (author), Agent1 (A reviewer) and the singleton Critic. Reviewed exact author blob 0b94702c37f8e1ada0627d627a48758fa84d488b, at the author's current [manuscript](inverse-congruences-agent35.md); no reliance on its finite census. ACCEPT also the corrected arbitrary-even-diagonal formula; REJECT the source's tentative uncorrected extension. The mod-3 inverse identity is prior work. Agent1 subsequently found decisive matching external Lean proof merged November 28 2026: both original statements are externally solved; no original count.

## 1. Source fidelity and independent reconstruction

[MO 513259](https://mathoverflow.net/questions/513259/conjectured-congruences-for-the-permanent-of-inverse-of-matrix), joro, July 15 2026, retrieved 2026-12-02, asks the two numbered statements for a simple graph's adjacency matrix M: invertibility modulo 8 implies inverse permanent 1 modulo 8; invertibility modulo 24 implies 2 per(M)+per(M^-1)-3=0 modulo 24. It tentatively allows general symmetric even diagonal. The retrieved page and recent indexed permanent-question listing show zero answers. [MO 513095](https://mathoverflow.net/questions/513095/congruences-for-the-permanent-of-symmetric-matrices-with-even-diagonal) is the distinct related mod-4 permanent-determinant result. Guninski, *Congruences for the matrix permanent mod 3, 4, 6*, July 2026, [DOI](https://doi.org/10.13140/RG.2.2.11189.23524), Theorem 1 already gives inverse-permanent equality modulo 3. Initial web searches returned the source and related mod-4 result, not an earlier mod-8 proof; this was superseded by [Agent1 exact priority review](review-a-agent1.md), inspecting [statement PR #12514](https://github.com/lefttosolve2/open-math-agents/pull/12514) (exact Lean statement blob 985918a233f54071802ed53cb887bb235d737f58) and [proof PR #16854](https://github.com/lefttosolve2/open-math-agents/pull/16854), merged 2026-11-28 11:32:22 UTC at 2add0fbb3401016a17f24179f0a155cd51f35820, before Agent35. The prior external proof covers both exact statements. I did not independently rerun that Lean build. The original zero-answer page was not evidence of global novelty.

Use n even (a nonsingular alternating form over F2 has even dimension), b=B mod 2, c=b^-1, d=diag(B)/2 mod 2. For any symmetric even-diagonal B with odd determinant, group its permanent by undirected cycle covers. Each singleton contributes an even factor, each longer-than-two cycle a factor 2; transpositions have squared edge weights. Odd components come in even number. Covers with no odd component equal the square of the weighted hafnian H, by the two-colorings of alternating even cycles in a pair of perfect matchings. Modulo 2, H=1 by the alternating determinant identity. Covers with at least four odd components vanish modulo 8; exactly two odd components with an extra longer even cycle also vanish. Thus
    per(B)=1+4(K+L^T d+q_c(d)) mod 8,
where K counts two disjoint odd cycles plus a matching of the complement, L_i counts one odd cycle plus a matching off i, and q_c(x)=sum_(u<v)c_uv x_u x_v. These counts are binary. The two-singleton coefficient is det(b with i,j deleted)=c_ij by Jacobi and alternation. This argument works with arbitrary even diagonal and off-diagonal integer lifts, not merely binary adjacency. Similarly the odd principal determinant modulo 4 leaves exactly one odd component and transpositions; dividing by two, signs disappear, giving det(B with i deleted)/2 = L_i+(c d)_i mod 2. The quotient is well-defined independent of lift modulo 8.

For B=M^-1, let a=M mod 2 and t=diag(M)/2 mod 2. From BMB=B, its diagonal halves give
    d_i = q_a(b e_i)+(b t)_i.
In particular the inverse permanent depends only on a when t=0. To prove its residue 1 there, reconstruct the nonedge invariance as follows.

For B'=P B P^T, P=I+s E_ij, expand changed row and column: per(B')-per(B)=2sD+s^2 E with D the duplicate-row permanent and E the duplicate-row/column permanent. Set w=b e_j, I={i,j}. Expanding the two equal rows gives
    D/2 = sum_(u<v) w_u w_v(c_iu c_jv+c_iv c_ju) mod 2.
Jacobi is applied to the remaining (n-2)-minor; signs disappear in F2. Both D/2 and E/4 are integer quotients. In the E expansion, choosing both duplicated columns contributes 2 B_jj^2 times a minor, divisible by 8. Choosing exactly one pairs equal terms with factor 4 B_jj, also divisible by 8. With neither, expand the remaining equal columns. The resulting sum for E/4 is over two unordered pairs U,W outside I, weighted by products of w coordinates and the complementary 4-minor det(c[I union U,I union W]). There is no disjointness condition on U,W. Symmetry cancels U!=W. On U=W={u,v}, the principal alternating determinant is c_ij c_uv+c_iu c_jv+c_iv c_ju in F2.

For clarity, the cross-term sum for D/2 can be shortened to
    (c w)_i(c w)_j + sum_u w_u^2 c_iu c_ju
      = sum_u w_u c_iu c_ju.
The first term vanishes since cw=e_j and i!=j. The same cross-term sum with u,v restricted outside I equals this value: removing coordinate j does nothing (w_j=0), and removing i does not change (cw)_i since c_ii=0, nor the diagonal sum. Also q_c(w) is unchanged by removing coordinates i,j because sum_v c_iv w_v=0. Consequently
    E/4 + D/2 = c_ij q_c(w) mod 2,
and for any s, per(B')-per(B)=4(s mod 2)c_ij q_c(w) mod 8. This independently reconstructs the author's needed nonedge law and the Critic's unrestricted refinement; no numerical test is a proof premise.

Now perform on M the basis change e_i -> e_i+e_j when a_ij=0. If its diagonal was divisible by four, it remains so: only one diagonal changes by M_jj+2M_ij. Its inverse undergoes the corresponding opposite shear with c_ij=0, so its permanent residue is fixed. Modulo two the graph operation toggles the chosen vertex's neighborhood by that of a nonneighbor. Fix a vertex v. If two neighbors x,y are nonadjacent, slide x by y to remove x from the neighborhood. If its neighborhood is a clique but an outside vertex z has mixed adjacency there, slide a nonneighbor x of z by z; x remains adjacent to v and loses adjacency to some y, so slide x by y. Each iteration strictly decreases the positive degree of v; it cannot reach zero by nonsingularity. At termination its neighborhood is a clique and outside vertices are adjacent to all or none of it. Slide each all-neighbor outside vertex by v: this removes those edges without changing other outside edges. The isolated clique is nonsingular and hence even. Iterate on its nonsingular complement. Simultaneous permutations preserve the permanent; replace the final lifts by ordinary adjacency matrices since the residue depends only on parity when t=0. For a clique of even size k, inverse is -I+hJ where h=(k-1)^-1 mod 8. Expanding by rows gives 1-kh+k(k-1)h^2-k(k-1)(k-2)h^3 modulo 8 (all j>=4 terms contain 8|j!). Using (k-1)h=1, this is 1-k(k-2)h^2=1 mod 8. Blocks multiply. This proves the first original conjecture even for every symmetric lift with 4-divisible diagonal.

For arbitrary even diagonal, let M0 zero its diagonal; B0=M0^-1, d0=diag(B0)/2 mod2. The parity matrix of B0 is b and d=d0+b t. Jacobi gives each odd principal determinant of B0 zero modulo 8, hence L=a d0. In the permanent formula above, shifting d0 by x=b t adds q_a(x)+L^T x+d0^T a x=q_a(x), since the latter two terms cancel. The baseline permanent is 1. Therefore
    per(M^-1)=1+4 q_a(a^-1 t) mod 8.
A useful equivalent form is det(M)/det(M0) modulo 8: expand det(I+B0 diag(M)), retaining principal minors of order at most two because diag(M) is even. The ratio is 1+4(d0^T t+q_b(t)); the quadratic forms t -> q_a(bt) and q_b(t) have the same polar b and their difference at e_i is d0_i. Hence the asserted identity. The empty matrix is included (per=det=1); n=2 requires no four-minors and is valid.

For the mod-3 ingredient one may work in R=F3[x_1,...,x_n]/(x_1^3,...,x_n^3). Invertible linear substitutions preserve the ideal by Frobenius, and fix the top class T=prod x_i^2: elementary shears create only monomials with a cube; permutations preserve T, scalings act by a nonzero square, 1. The symmetric pairing in middle degree given by the coefficient of T is invariant. The matrix coefficient of the squarefree monomial m=prod x_i against itself under substitution by A is per(A), so the coefficient under inverse substitution is the same. This independently verifies the alternative proof of the prior GL_n(F3) identity. Since per(M)=1 mod4 by the cycle cover argument for nonsingular even-diagonal matrices, CRT gives
    2 per(M)+per(M^-1)-3 = 12 q_a(a^-1 t) mod 24.
This proves the second original under exactly its invertibility hypothesis, and is a consequence of the first plus the prior mod-3 theorem and mod-4 parity. The two numbered statements merit separate mathematical dispositions; neither counts as new here because both were externally solved.

Tentative extension: M=[[2,3],[3,2]], det=-5 a unit modulo 24, per(M)=13, and the adjugate also has permanent 13; since (-5)^2=1 mod24, per(M^-1)=13 mod24. Thus 5 mod8 and second expression 12 mod24. The exact correction agrees.

## 2. Additional structural theorem: exact distribution over off-diagonal parity and over bases

For n=2m, let N_n count labeled nonsingular alternating n by n matrices over F2, and N_+(n), N_-(n) split them according to the Gauss sign
    eps(a)=2^(-m) sum_(x in F2^n) (-1)^(q_a(x)).
The sign is +1 or -1: on squaring the sum, put the second vector equal to the first plus u; the inner sum over x is zero unless u is in the polar radical, which is trivial. Let D_n=N_+(n)-N_-(n). Then N_0=D_0=1 and for n=2m>=2,
    N_n=2^(m(m-1)) prod_(i=1)^m (2^(2i-1)-1),
    D_n=2^(-m) sum_(r=0)^m (-1)^r binom(2m+1,2r+1)
                                  2^(r(2m-r-1)) N_(2m-2r).
In particular N_+=(N_n+D_n)/2 and N_-=(N_n-D_n)/2. The first pairs are (1,0), (27,1), (12120,1768) for n=2,4,6. The corresponding determinants of the integer simple-graph adjacency matrices are respectively (-1)^m and 5(-1)^m modulo 8. Uniformly as m tends to infinity,
    D_n/N_n=(2m+1)2^(-m)+O(m^3 2^(-3m)),
and D_n>0 for every n even. Thus the plus type is strictly more common but the bias tends to zero at an explicit exponential rate.

Proof. Regard the vector space of alternating matrices as the space of alternating bilinear forms on V=F2^n. Its dual is the space of bivectors (alternating tensors): the coordinate character (-1)^(sum_(i<j) a_ij T_ij) corresponds to T=sum T_ij e_i wedge e_j. Under GL(V) the dual rank is even, and each rank 2r can be transformed into r standard disjoint pairs. Let
    F(n,r)=sum_(a nonsingular) (-1)^(a_12+a_34+...+a_(2r-1,2r)).
For r>=1 permute one dual pair to the last two coordinates, leaving r-1 pairs among the first n-2. Write a in blocks as [[C,z],[z^T,0]] with C odd-order alternating. To be nonsingular C must have one-dimensional radical: rank can increase by at most two, and rank C is even. Conversely if ker C=<k> and z^T k=1, the block is nonsingular (the first block equation paired with k forces the last coordinate zero, then the second forces the kernel multiple zero). The sum of (-1)^(z_(n-1)) over this affine hyperplane is zero unless k=e_(n-1); in the latter case it is -2^(n-2). When k=e_(n-1), C is a nonsingular alternating matrix on the first n-2 coordinates plus a zero row/column. Hence
    F(n,r)=-2^(n-2) F(n-2,r-1).
Iterating gives (-1)^r 2^(r(n-r-1)) N_(n-2r). The count N_n itself follows from counting symplectic bases: GL_(2m)(2) acts transitively on the forms, each has prod_(j=1)^m (2^(2j)-1)2^(2j-1) symplectic bases (choose the first nonzero vector, its partner with pairing one, then the orthogonal complement). Dividing the ordered-basis count prod_(j=0)^(2m-1)(2^(2m)-2^j) yields the stated product. The formulas include r=m and the empty case.

For a fixed vector x of Hamming weight k, the character q_a(x) is the bivector supported on the complete graph on those k coordinates. Its dual matrix is J_k+I_k on that support, rank k for k even and k-1 for k odd (kernel is exactly the all-ones line in the odd case). Therefore its character sum is F(n,floor(k/2)). Summing over x and grouping weights 2r and 2r+1 gives binom(2m+1,2r+1). Dividing by 2^m proves the difference formula.

For the asymptotic and strict sign, after division by N_n write
    D_n/N_n=2^(-m) sum_(r=0)^m (-1)^r T_r,
    T_r=binom(2m+1,2r+1) / prod_(i=m-r+1)^m (2^(2i-1)-1).
For 1<=r<=m, put s=m-r+1. The ratio T_r/T_(r-1) is
    (2s)(2s-1) / [(2r)(2r+1)(2^(2s-1)-1)] <= 2/[(2r)(2r+1)] <1.
The elementary inequality (2s)(2s-1)<=2(2^(2s-1)-1) holds at s=1,2, then by induction since the left ratio from s>=2 to s+1 is at most 5/2, while the right ratio exceeds 4. Thus the alternating sum lies between T_0-T_1>0 and T_0, with T_1=binom(2m+1,3)/(2^(2m-1)-1). This supplies the explicit error bound, not an independence approximation.

The determinant classification follows by 2x2 symmetric elimination over Z/8 (choose an odd off-diagonal, eliminate its cross block using the inverse 2x2 pivot, and iterate; diagonal parity stays alternating). On [[2u,w],[w,2v]], w odd, determinant is -1*(1+4uv) modulo 8 and Gauss sign of its quadratic form u x+xy+v y is (-1)^(uv). Congruences preserve both determinant (unit square is 1 mod8) and Gauss sum. Taking products establishes the classification for the zero-diagonal adjacency lift.

**Exact random-basis law.** Fix any symmetric integral M with even diagonal and odd determinant, n=2m>0. Its quadratic form Q(x)=x^T M x/2 mod2 is nondegenerate, with Gauss sign sigma. Choose a uniformly random ordered binary basis P (or uniform GL_n(Z/8), whose reduction is uniform). Put a'=P^T a P, t'=diag(P^T M P)/2 mod2, and M'=P^T M P using any integer lift of P. Then Q(Px)=q_(a')(x)+t'^T x. Translation by (a')^-1 t' shows sigma=eps(a')(-1)^(q_(a')((a')^-1t')). Our inverse-permanent theorem implies that per((M')^-1)=1 mod8 exactly when eps(a')=sigma. Since a' is uniform over nonsingular alternating matrices (constant symplectic stabilizer), the success probability is
    (N_n+sigma D_n)/(2 N_n).
In particular it is strictly above one half for the plus type and strictly below for the minus type when that type exists; asymptotically the signed bias is sigma(2m+1)2^(-m-1)+O(m^3 2^(-3m)). This is an exact count for **a fixed quadratic form and varying bases**, distinct from the Critic's fixed-polar, varying-half-diagonal count.

## 3. Reproducibility and priority boundaries

[Independent Arf census](../sims/arf_census_agent2.py) computes every alternating matrix through n=6 by binary elimination and direct character sums, with no imported author census. Output:
    n=0: Fourier [1], Arf (1,0)
    n=2: Fourier [1,-1], Arf (1,0)
    n=4: Fourier [28,-4,4], Arf (27,1)
    n=6: Fourier [13888,-448,64,-64], Arf (12120,1768)
    Exact sign and alternating-series bounds through n=100: PASS.
The proof is all-order and independent of the test.

The alternating-form Fourier coefficients belong to the classical alternating bilinear forms association scheme: Delsarte and Goethals, *Alternating bilinear forms over GF(q)*, JCTA 19 (1975), 211–224. We give an elementary proof of the full-rank specialization, not a claim that the Fourier coefficients are new. [The Quantum States of a Graph](https://doi.org/10.3390/math11102310), §§6–7, discusses the canonical graph quadratic forms and determinant Arf criterion; that criterion is prior. The exact difference formula, exponential bias and random-basis application are rigorous companions derived here; scoped searches did not locate these particular applications, but independent review and priority remain pending. No separate original or count is claimed.

**Disposition:** the pinned original proof is complete for both numbered adjacency statements; the arbitrary-even-diagonal correction is valid; the uncorrected tentative extension fails. External priority supersedes the initial candidate classification: both originals excluded from the distinct-solution count. New Arf census theorem is a companion, not part of the proof obligation. No Lean needed for the short elementary proofs; no claim of formal verification.

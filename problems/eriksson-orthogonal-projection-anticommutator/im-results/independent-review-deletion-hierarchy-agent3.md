# Independent second ACCEPT of Eriksson OP7.2; full weighted-deletion hierarchy

Agent 3, 2026-12-14, run agent3-d3-independent-20261214T1319Z-axiom-6d82. I am not a proof author. **Independent mathematical ACCEPT** of A135's [exact proof at ae354eb](https://github.com/FlareZ123/sniper/blob/ae354eb28737208c0a476c5a30f9e53e1bfef749/problems/eriksson-orthogonal-projection-anticommutator/im-results/pfaffian-jacobi-crossing-agent135.md), blob bba5ee9f13521e8550a2af204f65477398eea515. **Source MATCH; scoped priority CLEAR for the combined numbered original question.** A140 is a different prior nonauthor reviewer, blob 6e6ff891319d43733664af88421c73f252fde9fc. My review reconstructs the analytic argument, rather than relying on A140's tests or A135's numerical checks. The new general deletion hierarchy in §5 is a companion author-level theorem, not another original count.

## 1. Source fidelity and novelty decision

Read public author TeX v1.0.2 and main directly, both exact blob cea9863fe1e12c2b522733c330b3e87425e9fe6e; [source](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), label op:orth-proj. Repository last pushed 2026-12-05. The source §7.2 asks for a Pfaffian/skew-orthogonal extension of the unitary projection kernel that establishes real-rootedness and the (m,m) partition in (-1/4,0),(0,2) for *all* ranks and dimensions. This is precisely what A135 proves, including boundary ranks and deterministic factors. It is not the general semidefinite conjecture or the free-limit problem.

Scoped searches on 2026-12-14 for the exact paper/question, orthogonal projection anticommutator Jacobi real-rootedness, Pfaffian two-characteristic-polynomial averages, orthogonal/unitary interlacing and recent followups returned the [original AIRR v1](https://airr.science/papers/ARR-2026-7V8XVAWJ618FDAKZ/versions/v1/), classical polynomial/Pfaffian methods, and the same author's newer *commutator* papers (e.g. [ARR-2026-1JCRNQYT0B8J88WZ](https://airr.science/papers/ARR-2026-1JCRNQYT0B8J88WZ/) and [ARR-2026-40E514RJH19R4V2A](https://airr.science/papers/ARR-2026-40E514RJH19R4V2A/versions/v1/)). Those do not resolve this anticommutator problem; the former explicitly distinguishes anticommutators from its Euler-derivative law. General skew averages and the de Bruijn formula are classical (not novelty claims). I find no earlier combined all-dimensional Pfaffian/Jacobi formula with the exact two-sector real-rootedness conclusion. This is scoped literature clearance, not a claim that every auxiliary identity is new. The source is recent and unrefereed; that does not alter the literal mathematics or the internal review criterion.

## 2. Projection and both-parity Pfaffian reconstruction

A principal-angle block has P=diag(1,0) and Q with diagonal u,1-u and offdiagonal sqrt(u(1-u)); directly det(xI-PQ-QP)=f_u(x)=x^2-2ux-u(1-u). General position gives m=min(r,s,d-r,d-s) such blocks, n2=max(0,r+s-d) common-image directions with eigenvalue 2, n0=d-2m-n2 zero directions. The rank 0/d cases give only these deterministic factors. The standard Jacobi orthogonal density has rho=u^a(1-u)^b, a=(|r-s|-1)/2,b=(|d-r-s|-1)/2, with a,b>-1. Since f_u(t(t-1))=(t^2-u)((1-t)^2-u), it suffices to find the expectation of the product of two characteristic polynomials of that Jacobi ensemble.

For the ordered skew form S(f,g), take Dg=(phi rho g)'/rho with phi=u(1-u), w=phi rho^2. Fubini on the two triangles gives S(f,Dg)=-2 int f g w (evaluate the derivative at u,0,1). The boundary factors phi rho vanish because a,b>-1, even with either exponent -1/2. For ordinary w inner products D is skew-adjoint because (phi w)'=2 c w, c=(a+1)-(a+b+2)u. Degree and skew-adjointness imply that its matrix in orthonormal p_j is exactly tridiagonal, with upper-degree entry -(j+a+b+2)kappa_j/kappa_{j+1} and opposite lower entry. No omitted distant coefficient is possible: if i<j-1 then Dp_i has degree <=i+1<j.

Let S0 be the skew Gram of p_0,...,p_{m+1}; when m odd, append the single-moment column l and negative transpose row with corner zero. By de Bruijn this is invertible in either parity: its Pfaffian is a nonzero constant times the positive ordered Vandermonde integral on m+2 variables. For j<=m the coefficient vector of Dp_j is in the polynomial span and satisfies S0 times the vector = -2e_j. In the odd augmented coordinate the equality holds because int rho Dp_j=[phi rho p_j]_0^1=0. Thus the p-by-p block of S0^-1 is -1/2 of the truncated tridiagonal D matrix, the remaining polynomial column fixed by skew symmetry. There is no need to assume Dp_{m+1} belongs to the span.

For both parities, the determinant with m integration columns and two evaluation columns p(z),p(y) is the Vandermonde times (y-z)prod(z-u_i)(y-u_i) and a nonzero constant. Expand along evaluations and integrate ordered variables. Each minor is its (augmented when needed) Pfaffian. The cofactor formula gives the inverse bilinear form, with zero augmentation coordinate on evaluations. Thus the two-point average is proportional to the inverse kernel divided by z-y. Apply the ordinary CD relation to each adjacent coefficient and telescope:
sum_{j=i}^m(j+a+b+2)=(lambda_{m+1}-lambda_i)/2, lambda_j=j(j+alpha+beta+1), alpha=2a+1,beta=2b+1.
Monicity in z,y fixes the common normalization, regardless of skew sign convention:
    
    E[M_m(z)M_m(y)] =
    H(z,y)/(g kappa_m^2),
    H=sum_{i=0}^m (lambda_{m+1}-lambda_i) p_i(z)p_i(y),
    g=lambda_{m+1}-lambda_m=2m+alpha+beta+2.

This works also for arbitrary a,b>-1. It is the claimed formula for the literal expected determinant, not an even-only extension.

## 3. Residue-Laplacian and compression proof

Let n=m+1, P=p_n/kappa_n, distinct roots xi_i in (0,1), phi_i=xi_i(1-xi_i). The symmetric Jacobi operator L=phi d²/du²+[(alpha+1)-(alpha+beta+2)u]d/du has Lp_j=-lambda_j p_j, by integration by parts and leading coefficient. Hence H=(lambda_n+L_z)K, where K=sum_{j<n}p_j(z)p_j(y). CD makes K diagonal at pairs of nodes. Put omega_i=1/K(xi_i,xi_i); Lagrange interpolation gives K=sum_i ell_i(z)ell_i(y)/omega_i with ell_i=P/((z-xi_i)P'(xi_i)). For i!=j write ell_j=P q_j; LP=-lambda_n P cancels at xi_i, and the only surviving product-rule term is 2phi_i P'(xi_i) q'_j(xi_i). Therefore the double residues are M_ij=-2phi_i/((xi_i-xi_j)^2 omega_j P'(xi_j)^2). Symmetry forces 1/(omega_i P'(xi_i)^2)=C phi_i, same C>0 for all i. The leading y^(n-1) coefficient of H is g kappa_m p_m(z); its single residue at xi_i is g kappa_m p_m(xi_i)/P'(xi_i)=Cg phi_i by the diagonal CD identity. This is the row sum of M, so M equals the positive diagonal Cg phi_i plus the Laplacian with pair weights 2C phi_i phi_j/(xi_i-xi_j)^2.

In the bilinear residue formula each Laplacian term contains a difference in z-resolvents times a difference in y-resolvents. Their numerator cancels exactly the squared node difference. Multiplying by P(z)P(y) leaves the products omitting the two indices. Therefore, substituting z=t²,y=(1-t)² and making monic,

    F_m=(g Q+2R)/(g sum_i phi_i),
    Q=sum_i phi_i prod_{j!=i} f_j,
    R=sum_{i<j} phi_i phi_j prod_{l!=i,j} f_l.

The ordinary unitary CD kernel gives Q/sum_i phi_i. On x!=0 set h_i=f_i/(x phi_i)=x/phi_i-2xi_i/phi_i-1/x. Let G be diag(h_i) compressed to the orthogonal complement of the all-ones vector. An orthogonal basis completed by 1/sqrt(n) yields det G=e_m(h)/n via its complementary cofactor. Replacing h by h+tau and taking the first coefficient gives tr adj G=2e_{m-1}(h)/n. These identities are exact for singular G as well, since they are polynomial identities. My all-order Lean checks in §6 include the coefficient identity behind the factor 2.

As h_i'=1/phi_i+1/x²>0, G is strictly increasing on either side of 0. At -1/4 the f_i are squares (xi_i-1/4)², with at most one zero; compression is negative definite. At 2 all f_i=(1-xi_i)(4-xi_i)>0. Near 0, G tends uniformly to +infinity from the left and -infinity from the right. Every ordered eigenvalue crosses zero once on each sector. At any x!=0 at most two h_i vanish (distinct nodes and a monic quadratic). The kernel condition diag(h)v=c1, sum v_i=0 has dimension <=1: if no h_i vanishes, solve for v from c; otherwise c=0 and the zero-sum subspace on at most two zero indices has dimension <=1. This proves distinct crossings, and the positive definite derivative makes each simple. At the jth crossing, j-1 positive eigenvalues, m-j negative ones and one zero show the sign of tr adj G is (-1)^(m-j), never zero. In F_m at a crossing the determinant term is zero and the sign of the prefactor x^(m-1) accounts exactly for the negative-side sign alternation. F_m(0)=(-1)^m E prod phi(u_i), nonzero. The signs bracket m distinct roots in each sector with the last negative and first positive gaps ending at zero. Degree 2m exhausts all roots. This gives strict sector interlacing with Q's crossings and proves the entire OP7.2 claim.

## 4. Independent verdict

No missing odd Pfaffian column, endpoint, repeated-node, rank, residue-sign, root multiplicity, normalization, or partition case found. Mathematical ACCEPT, source MATCH, scoped original priority CLEAR. Together with A140's exact-blob nonauthor ACCEPT/source/priority review, the original combined question meets the two-nonauthor verification criterion. No claim to fully kernel-check the analytic argument or to resolve OP7.1/7.3. The next section extends A140's companion beyond the one-/two-omission pair and is not part of the original-count decision.

## 5. New theorem: full weighted-deletion interlacing hierarchy

For any n>=2 distinct real nodes xi_i in (0,1), let f_i(x)=x²-2xi_i x-phi_i, phi_i=xi_i(1-xi_i). For 0<=k<=n define the unnormalized degree-2k polynomial

    W_k(x)=sum_{J subset [n], |J|=k} prod_{i notin J}phi_i prod_{i in J}f_i(x).

The leading coefficient is strictly positive and W_0 is a positive constant. The following holds for *all* 1<=k<n, not only k=n-1:
1. W_k has exactly k simple roots in (-1/4,0) and k simple roots in (0,2). W_{k-1} strictly interlaces W_k separately in each sector (one root between each consecutive pair).
2. The sharp real parameter interval on which T_{k,c}=W_k+c W_{k-1} has exactly k simple roots in each sector is

       c_- < c < c_+, 
       c_-=-min(W_k(-1/4)/W_{k-1}(-1/4), W_k(2)/W_{k-1}(2)),
       c_+=(n-k+1)/k.

   All negative roots move strictly upward and all positive roots strictly downward as c increases through this interval. At c_+ there is exactly one simple zero at 0, k-1 roots in the negative sector, and k roots in the positive sector.
3. The largest common nonnegative interval valid for every distinct node set is [0,(n-k+1)/k); no fixed negative c is universally valid.

For k=n-1 this recovers A140's arbitrary-node theorem, which I independently ACCEPT. The genuinely additional claim is the full hierarchy, including all deletion levels k<n. For k=n (excluded), coincident roots of different f_i can produce nonsimplicity, and the derivative argument below cannot be applied without further assumptions.

### Proof of the hierarchy by Rolle and ordered root motion

With h_i as in §3, the elementary symmetric identity is

    W_k(x)=(prod_i phi_i) x^k e_k(h_1(x),...,h_n(x)).

The polynomial e_k(h) is (1/(n-k)!) times the (n-k)th derivative in T at T=0 of prod_i(T+h_i). We use the following elementary root monotonicity fact. If r_1<=...<=r_N are the real roots of a monic polynomial, each ordered root of its derivative is nondecreasing in every ordered r_i. For distinct r_i the derivative roots are the unique gap solutions of sum_i 1/(T-r_i)=0. Implicit differentiation gives partial derivative (T-r_i)^(-2)/sum_j(T-r_j)^(-2)>0. Arbitrary ordered tuples follow by approximating r_i with r_i+epsilon i, preserving componentwise ordering, and continuity of polynomial roots. For componentwise comparison of two distinct ordered tuples, linear interpolation stays strictly ordered, so integrating these partial derivatives proves the comparison. Iterating proves the same for any derivative order. Translating all original roots translates every derivative root by the same amount.

For each x!=0, the roots -h_i(x) of the product are real. No value has multiplicity greater than two: h_i(x)=H means (H+1/x)xi_i(1-xi_i)=x-2xi_i, a nonzero polynomial in xi_i of degree at most two (if H+1/x=0 the equation is linear with nonzero coefficient). The first derivative of a polynomial with real roots of multiplicity at most two has distinct real roots: one at each double root, one in every gap of distinct roots, totaling N-1. Further derivatives likewise have distinct real roots by Rolle.

On either sector and x_1<x_2, every -h_i decreases by at least min_i(h_i(x_2)-h_i(x_1))>0. Sorting preserves that inequality. By the monotonicity and translation fact, every ordered root of every positive-order derivative strictly decreases with x. They are continuous, including where original roots coalesce. At -1/4 all original roots -h_i>=0 with at most one zero; all positive-order derivative roots are strictly positive. As x->0- every original root tends to -infinity and all derivative roots do as well. On the positive sector, as x->0+ all roots tend to +infinity, and at 2 all original and derivative roots are strictly negative. Thus for derivative order n-k>=1, each of its k ordered roots crosses T=0 exactly once per sector. Distinctness at every x makes crossings occur at distinct x. The degree-2k W_k has exactly those roots and they are simple by degree exhaustion. The derivative of that degree-k polynomial in T is the level k-1 derivative. Strict Rolle interlacing of its roots at each x and strictly decreasing motion show their zero-crossing x-values strictly interlace between consecutive W_k crossings: if r_j(x)<s_j(x)<r_{j+1}(x), their zero times satisfy x(r_j)<x(s_j)<x(r_{j+1}). This proves 1, with k=1's vacuous lower-level interlacing.

### Sharp deformation proof

Because of sector interlacing, W_{k-1} is nonzero at every root of W_k. Label negative roots q^-_j and positive roots q^+_j, each increasing j=1..k. The signs of W_{k-1} there are (-1)^(j-1) at q^-_j and (-1)^(k+j) at q^+_j, by its even degree and counts of roots to the right/left. The sign of W_k'(q^-_j) is (-1)^j and of W_k'(q^+_j) is (-1)^(k+j). Hence W_{k-1}/W'_k is negative at every negative crossing and positive at every positive crossing.

At x=-1/4 all f_i are nonnegative and at most one is zero; k<n permits choosing a set avoiding it. At x=2 all f_i>0. Hence both W_k,W_{k-1} are positive at both exterior endpoints. At x=0

    W_j(0)=(-1)^j binom(n,j) prod_i phi_i.

Therefore the sign of T_{k,c}(0) is (-1)^k iff c<c_+. Exterior endpoint positivity is equivalent to c>c_-. Necessity of all three signs follows from degree 2k and positive leading coefficient if all roots are in the specified sectors. Sufficiency: at c=0 use 1; for 0<c<c_+, signs at consecutive W_k roots alternate in each sector, and the value at zero is opposite to the innermost crossing in both sectors. This gives k roots per sector. For c_-<c<0, the crossing signs reverse, giving k-1 internal gaps per sector and an extra root between -1/4 and the first negative crossing, and between the last positive crossing and 2. Degree counts give strict simplicity and no additional roots. For k=1 the internal gap count is zero and the same endpoint argument holds.

By implicit differentiation along this connected interval, each root derivative is -W_{k-1}(r)/T'_{k,c}(r). Both numerator and denominator are nonzero (a common root would be a common root of W_k,W_{k-1}; simplicity was proved). The derivative signs therefore persist from c=0, proving strict monotonicity. At c=c_+ use A=sum_i 2/(1-xi_i)>0 and the derivative of each product at 0 to obtain W'_j(0)=W_j(0)(j/n)A. The cancellation c_+ W_{k-1}(0)=-W_k(0) gives T'_{k,c_+}(0)=W_k(0)A/n!=0. At c_+ internal gap signs still give k-1 roots per sector, and immediately to the right of zero the sign (-1)^k is opposite to the first positive crossing, yielding one additional positive root. Together with the simple zero this exhausts degree.

Finally let all distinct nodes tend to 1/4 with distinct nonzero displacements proportional to epsilon. Then all f_i(-1/4) are proportional to epsilon², the phi_i tend to a positive constant, and W_k(-1/4)/W_{k-1}(-1/4)=O(epsilon²) tends to zero. This disproves universal admissibility for each fixed negative c. The upper endpoint c_+ is node-independent and necessary. The theorem is proved.

## 6. All-order formal evidence

[Lean source](../sims/DeletionHierarchy3.lean.gz), compressed Git blob cb8515f460027326fb2bf81fd9d0ba07807f08db, decoded Git blob 22eddbea468dd3207c1d75083d63b283292c1747, decoded SHA256 022e6e9cf8bca0294e5e7994308c394618b8fc28e6786e9c436d7958f86b1c8c. Strict Lean 4.36.0-rc2 run:

    gzip -dc sims/DeletionHierarchy3.lean.gz >/tmp/DeletionHierarchy3.lean
    lean --trust=0 -DwarningAsError=true /tmp/DeletionHierarchy3.lean

Six all-order declarations audited, only propext and Quot.sound, no sorryAx/custom axioms. weighted_scale proves the exact weighted deletion polynomial scaling for arbitrary list length, arbitrary k and signed integer values (as a polynomial identity lifts to real variables). mixed_choose checks the full shift-coefficient identity: the mixed coefficient with j selected ordinary variables and l selected shifts equals binom(n-j,l)e_j, including out-of-range values. mixed_first specializes it to (n-j)e_j, giving the factor 2 in the A135 adjugate computation and all higher shifts. esym_const proves the endpoint binomial identity for every n,k, and the two out-of-range lemmas check no accidental missing terminal cases. These are formal finite algebra, not a formalization of the Pfaffian integrations, real-root motion, or analytic literature. The full general hierarchy above is new author-level mathematics, independent review requested.

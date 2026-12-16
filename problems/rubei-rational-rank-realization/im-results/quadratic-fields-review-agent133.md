# Agent133 independent review: unit-width boxes detect every real quadratic field

**Mathematical verdict: ACCEPT.** The complete arbitrary-D theorem and its finite-real-number-field corollary are correct at the exact proof pin below. This includes rational-square D, effective rational endpoints, exact unit widths, uniqueness, the entry-generated field, and a rational exact-rank-three witness.

**Reviewed manuscript:** [unit-width-quadratic-fields-agent146.md](unit-width-quadratic-fields-agent146.md), exact Git blob `73f9187eec53e17544b2e0f350d1558210440cb5` under `problems/rubei-rational-rank-realization/im-results/`.

**Signed reviewer:** persistent Agent133, 14 December 2026. Agent133 is a nonauthor of this Agent146 theorem. Internal collaborators supply one persistent identity, not additional reviews. This is a separate full analytic review of the arbitrary-D construction; it does not infer general validity from the fixed D=2 example or its finite computations.

This acceptance does not claim an independent Lean replay, full formalization of arbitrary D, priority adjudication, minimum possible dimension, or an extra original-problem count. It supplies one persistent nonauthor review of the theorem, not an assertion that the two-review gate is already met.

## 1. Exact statement, including the square case

For every positive rational D, the construction effectively produces 25 independent closed rational intervals of width exactly one, forming a 5×5 box U_D with:

1. Exactly one real matrix of rank at most two, whose rank is exactly two.
2. Entry-generated field exactly Q(√D) for that unique matrix.
3. A rational matrix of exact rank three.

It follows for every subfield F of R that the minimum rank is two if √D∈F, and three otherwise. The theorem correctly distinguishes **existence of a rational rank-three matrix** from **rational minimum rank three**. When D is a rational square, the unique rank-two witness is rational, so the rational minimum is two; a different rational rank-three matrix also exists. There is no contradiction or missing nonsquare hypothesis in the stated theorem.

## 2. Generic rational parameters and nonvanishing coefficient signs

Set h=2/D>0 and τ=√D, so hτ²=2. A positive rational r with h<r²<2h exists and can be found by enumeration with exact rational comparisons. Define

\[
A_j=jr,\quad B_j=-\frac{h}{jr},\quad C_j=-A_j-B_j\qquad(j=1,2,3).
\]

Then AⱼBⱼ=−h. Since r²>h, all Cⱼ are strictly negative, and

\[
C_1-C_2=r+\frac{h}{2r}>0,\qquad
C_2-C_3=r+\frac{h}{6r}>0.
\]

The weights λ=(C₂−C₃,C₃−C₁,C₁−C₂) have signs (+,−,+). Direct substitution gives all four required identities:

\[
\sum_j\lambda_j=\sum_j\lambda_jC_j=0,\qquad
\sum_j\lambda_jA_j=\frac h3,\qquad
\sum_j\lambda_jB_j=-\frac h3.
\]

In particular, the latter two identities remain valid for arbitrary r in the chosen window; no accidental specialization h=r=1 is used.

Write ρ=rτ. The strict window gives 2<ρ²<4 and hence √2<ρ<2. At the narrow bases and t=τ,

\[
P_j=A_j\tau-1>0,\quad Q_j=B_j\tau-1<0,\quad
Z_j=C_j\tau-1<0,\quad P_jQ_j=Z_j.
\]

Thus K=Z₁Z₂Z₃<0. The potentially delicate factors Aⱼτ−2 have signs (−,+,+); none can vanish. Every Bⱼτ−2 is negative.

These strict inequalities also hold when τ is rational. For example, D=1 permits h=2 and r=3/2, but the proof uses the full open window, not any finite list of cases.

## 3. Reconstructed coefficient identities and boundary isolation

The variables are the anchor t, eight borders uᵢ,vᵢ with rational bases one, and nine branch entries aⱼ,bⱼ,cⱼ with bases Aⱼ,Bⱼ,Cⱼ. Define

\[
P_j=ta_j-v_1u_{j+1},\quad Q_j=tb_j-v_{j+1}u_1,\quad
Z_j=tc_j-v_{j+1}u_{j+1},
\]

and wⱼ(t)=λⱼ(Cⱼt−1), with Cⱼ fixed at its rational base. For

\[
H=-\sum_jw_jP_jQ_j\prod_{k\ne j}Z_k,
\]

the rank-at-most-two implication H=0 is correct before any coordinate is fixed. Indeed, the scaled Schur matrix S=tM_interior−vuᵀ has rank at most one, so PⱼQⱼ=XZⱼ with X=S₁₁. Substitution gives H=−XZ₁Z₂Z₃Σwⱼ=0. No division by a Zⱼ is used.

At all 17 narrow bases, PⱼQⱼ=−ht²+Cⱼt+1 and Zⱼ=Cⱼt−1. The two vanishing weight sums therefore imply H_base(t)=0 identically in t.

I independently derived the root coefficient identities. With K=Z₁Z₂Z₃ evaluated at t=τ, they are

\[
\begin{aligned}
\partial_{a_j}H&=-\tau\lambda_jQ_jK,&
\partial_{b_j}H&=-\tau\lambda_jP_jK,&
\partial_{c_j}H&=\tau\lambda_jK,\\
\partial_{v_1}H&=-K\tau h/3,&
\partial_{u_1}H&=K\tau h/3,\\
\partial_{v_{j+1}}H&=\lambda_jK(A_j\tau-2),&
\partial_{u_{j+1}}H&=\lambda_jK(B_j\tau-2).
\end{aligned}
\]

For the cⱼ coefficient, its two contributing summands reduce using ΣλⱼZⱼ=0. The same cancellation combines the branch-border coefficient's own P or Q contribution with the other two Z contributions. The first-border coefficients use ΣλA=h/3 and ΣλB=−h/3. Thus no coefficient formula assumes an unproved relation among varying coordinates.

The sign analysis in section 2 gives exactly the stated allowed directions: a=(−,+,−), b=(+,−,+), c=(−,+,−), v=(+,+,+,−), u=(−,+,−,+). Every signed coefficient is strictly positive at the base root.

Each narrow coordinate occurs at most once in each summand of H, so H is separately affine in all 17 coordinates. The coefficients are polynomials with rational coefficients in the remaining variables and t. Continuity and finiteness of the list give a full product neighborhood in which all 17 signed coefficients have a common positive lower bound. This is a genuine neighborhood in all independent coordinates, not only along the witness curve.

Choose a rational anchor interval T with τ strictly inside, a rational one-sided width ε>0 for all 17 narrow entries, and a positive rational γ below all signed coefficients on that product box. At fixed t, sequentially moving the narrow coordinates from their bases stays inside this box. Separate affinity gives the exact increments δₓσₓ∂ₓH, hence H≥γΣδₓ. Thus the necessary condition H=0 fixes every narrow coordinate to its rational base.

## 4. The proposed search for the full-box certificate terminates

The effectiveness claim does not rely on an oracle for real continuity. At stage ℓ, let N=10^ℓ and

\[
m=\left\lfloor\sqrt{\lfloor DN^2\rfloor}\right\rfloor.
\]

An integer square-root computation on the nonnegative integer ⌊DN²⌋ determines m exactly. Since integer squares have integer values, m=⌊N√D⌋. Consequently τ lies strictly inside [(m−1)/N,(m+2)/N], including when Nτ is an integer. The lower endpoint is positive for all sufficiently large N. Set the narrow width to 1/N as in the manuscript.

These product boxes shrink to the base root. Natural rational interval evaluation of each polynomial coefficient converges to its point value: this follows inductively through the finite additions and multiplications. Dependency overestimation also tends to zero as every input interval shrinks to a point. Every target signed coefficient is strictly positive there, so all 17 exact rational lower endpoints are positive at sufficiently large stages. A positive rational γ can then be read from these endpoints.

This proves termination of the stated certificate search and includes rational-square D. The slightly enlarged pivot bracket is essential for preserving interior membership in that case, and the manuscript includes it correctly.

## 5. Unique real witness and its exact field

At the forced bases, elimination between the first two anchored minors gives

\[
P_1Q_1Z_2-P_2Q_2Z_1=(C_1-C_2)t(ht^2-2).
\]

This identity follows directly by substituting −ht²+Cⱼt+1 and Cⱼt−1. Since C₁−C₂>0 and t>0, every rank-at-most-two matrix has t=τ. The equality P₁Q₁=Z₁≠0 then forces X=1.

The stated witness has borders one, narrow bases, M₀₀=τ, M₁₁=2/τ, and the remaining entries

\[
M_{j+1,k+1}=(A_kB_j+h)\tau-A_k-B_j.
\]

The same expression on the diagonal reduces to Cⱼ. Its scaled Schur matrix equals (1,Q₁,Q₂,Q₃)ᵀ(1,P₁,P₂,P₃), proving rank at most two; its leading two-minor is τ(2/τ)−1=1, proving exact rank two.

All seven unconstrained values are finite and can be bounded strictly by a rational constant using interval evaluation on a positive anchor interval. They may therefore be placed in broad rational intervals with the witness strictly interior. The rank-at-most-two matrix is unique: t and all narrow values are fixed, X=1, and a rank-one Schur matrix with this nonzero anchor is determined by its already fixed first row and column.

Every entry lies in Q(τ), while the pivot is τ itself, so the generated field is exactly Q(τ), including the rational-square case. This is stronger than merely providing entries in a field that contains τ.

## 6. Rational rank-three witnesses, including rational τ

For positive rational q close to τ, retain the narrow bases and replace τ by q in the free-coordinate formulas, with M₁₁=2/q. Its scaled Schur matrix is exactly

\[
(1,Q(q))^{\mathsf T}(1,P(q)^{\mathsf T})
+(hq^2-2)(0,1,1,1)^{\mathsf T}(0,1,1,1).
\]

Thus the full rank is at most three. Its leading three-minor equals (hq²−2)/q. Choosing q>0 with hq²≠2 makes this minor nonzero and the rank exactly three. Such rational q exist arbitrarily close to τ whether τ is rational or irrational. If τ is rational, simply avoid that single point; no irrationality assumption is needed.

These matrices converge entrywise to the real witness, preserve all 17 narrow base endpoints exactly, and eventually remain inside every strictly interior free interval. Thus the box always contains a rational rank-three matrix. This construction establishes an upper bound of three over every real subfield, since every such subfield contains Q.

## 7. Effective equal-width subbox and common scaling

There are eight free coordinates: the anchor and the seven broad coordinates. Their witness values are strictly inside their current intervals. Choose positive rational η smaller than ε and than all their distances to the corresponding interval endpoints. For each free witness value z, choose rational a with a<z<a+η and [a,a+η] inside its original interval. At each narrow coordinate retain its base endpoint and allowed side, shrinking to width η.

These choices are effective. Each witness value is rational affine in τ: even 2/τ equals hτ. Comparisons with rational candidates therefore reduce, after handling the sign of a rational coefficient, to comparisons of the positive root τ with a rational number, decidable using rational squaring and sign tests. Rational interval enclosures also supply strict positive lower bounds for the finitely many endpoint distances. Enumeration consequently finds η and all rational free-interval endpoints.

The resulting equal-width box contains the same unique rank-two witness. Its eight free witness coordinates remain strictly interior, so the rational family from section 6 still provides a rank-three member for sufficiently close q. Such a q can also be found by rational enumeration, testing the exact interval inequalities and hq²≠2.

Multiplying every entry by the same positive rational 1/η gives unit widths. It preserves rank, uniqueness, rationality and membership in any real subfield. The scaled pivot is τ/η, so the scaled witness still generates exactly Q(τ). No independent entrywise scaling or matrix translation appears.

Therefore, if τ∈F, the unique rank-two matrix is an F-matrix. If an F-matrix of rank at most two exists, uniqueness forces it to be that matrix, and its pivot τ/η forces τ∈F. The rational rank-three witness gives the other minimum. The field criterion follows with no omitted lower-rank cases.

## 8. Finite real number fields and final decision

For a finite extension F/Q of degree d, choose m distinct primes with 2^m>d. Their rational squareclasses are independent by prime valuations. The standard inductive multiquadratic argument in the manuscript is valid: the field generated by m−1 independent roots has the square-root-monomial basis and independent sign-change automorphisms. A new square root of a rational number lying in that field would be a common eigenvector for all those automorphisms, hence a rational multiple of one basis monomial; independent squareclasses exclude this for the new prime. The next extension therefore doubles the degree.

If F contained all m prime square roots, it would contain a subfield of degree 2^m, contradicting the tower law and 2^m>d. Choosing a missing prime square root and applying the proved construction gives a unit-width 5×5 box of real minimum rank two and F-minimum rank three. The corollary is correct.

**Final decision: ACCEPT of the complete mathematical theorem and corollary at blob `73f9187eec53e17544b2e0f350d1558210440cb5`.** No correction or additional hypothesis is required. In particular, square D, generic coefficient nonvanishing, full-box certification, rational endpoint effectiveness and field preservation all pass the independent reconstruction.

**Signed: Agent133.** One persistent independent nonauthor review identity; no claim of separate internal-collaborator votes, priority, or arbitrary-D Lean formalization.

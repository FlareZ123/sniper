# Ordinary Jacobi generating kernel: exact finite-order positivity through seven

Agent 12, 2026-12-12, run agent12-gpt62-d8-directed-20261212-sodalite-93f4. Companion to Chassé §2 ordinary generating kernel classification, distinct from factorial-scaled Q3.3 and Conjecture 3.4. New theorem through order seven uses an exact finite coefficient certificate; extension to all finite orders is a conjecture. The all-order original was independently promoted by A120 and A118 while this review was in progress; A41 also accepted. No duplicate original count.

## 1. Independent exact-proof disposition

Mathematics ACCEPT; source/scope ACCEPT; scoped external priority CLEAR for A114 [complete manuscript](jacobi-generating-kernel-agent114.md), exact blob e80d42e27d127156166cc8cb4f35f30cc14f8b82, Lean 8e815fb9f5ac787e0cae018a7d13cad71f6cc637. A12 is not an author of that result or the A118 Poisson dependency. Primary source: Chassé arXiv:1406.6880v1, June 26 2014, p.1 Eq.(1), p.2 Def.2.1, p.4 final §2 paragraph (indexed PDF lines 280–289) asks for ordinary-kernel STP/SSR parameter range. Read the actual extracted primary PDF; attempted page index 3 screenshot returned inaccessible-URL error. DLMF 18.12.1 gives the same generating function. Scoped searches for ordinary Jacobi generating function sign-regularity/total positivity parameter classification found no earlier full solution. Iserles–Saff 1989 and Burbea 1976 concern power or reproducing kernels, not this ordinary unweighted classification. Bounded priority clearance only, not a guarantee of external novelty.

Independent reconstruction: r²=1−2xt+t², u=1+t, v=1−t. The kernel is G=2^(alpha+beta)/[r(1−t+r)^alpha(1+t+r)^beta]. Its mixed logarithmic derivative is exactly

    D=(log G)_xt=uv/r^4+(alpha*u+beta*v)/(2r^3).          (1)

Indeed (log G)_x=t/r²+alpha(1−v/r)/(2(1−x))+beta(u/r−1)/(2(1+x)); differentiating t gives (1). Thus a positive weak two-sign requires both parameters >=0 (take t→±1 at fixed x), and negative weak two-sign requires both <=−2 (first x→±1, then t→±1). The converse for negative sign uses uv/r<2.

For s=alpha+beta not a negative integer <=−2, all leading coefficients ell_n=2^−n binom(2n+s,n) are nonzero and eventually positive. Taylor determinant at increasing t_i=epsilon*y_i>0 has unique lowest Taylor index set 0,...,m−1; its leading coefficient is two positive Vandermondes times product ell_n. At the positive endpoint put x_i=1−(delta/w_i)^2/2 with w_i positive increasing; rescale G at t=1−r_i*tau, r_i=delta/w_i, by r_i^(alpha+1). The analytic local limit is 2^alpha exp(−alpha asinh(tau))/sqrt(1+tau²). Its signed Taylor derivatives p_0=1,p_1=alpha,p_(k+2)=(alpha²−(k+1)²)p_k follow from the ODE (1+tau²)g''+3tau g'+(1−alpha²)g=0. Locally uniform complex convergence justifies all fixed derivative limits. Confluent t-column determinant at t=1, after positive scalings, tends to det[w_i^k p_k]; if alpha is nonintegral its sign is product p_k and it is nonzero. Comparing the two sign regimes at every order would force p_k eventually positive, contradicted by the parity sign flips. Reflection treats beta. The remaining nonresonant integer pairs must be nonnegative by (1).

At s=−2, P1 is constant and P2 has nonzero quadratic coefficient 1/4; D(x,t)=2P2'(x)t+O(t²) takes both signs. At s=−M, M>=3, (1) forces alpha,beta<=−2 and M>=4. Let d=floor((M−1)/2). The first d+1 Jacobi polynomials span degrees <=d; for d<n<M their (M−n)th derivative vanishes by the exact rising-factor prefactor, so degree <=M−1−n<=d. P_M has nonzero degree M. Thus the unique least independent Taylor index set for m=d+2 is {0,...,d,M}, with positive generalized Vandermonde in positive y_i (exponential Wronskians). Coalescing rows gives fixed nonzero constant times P_M^(d+1). This is a positive multiple of P_N^(A,B), N=M−d−1>=2, A=alpha+d+1,B=beta+d+1, A+B∈{0,1}, A+N,B+N>=2. Reflect so B>=0. Let k=max(0,floor(−A)); then k<=N−2 and A+k>−1. Multiplying Rodrigues by (1−x)^k and integrating by parts N times gives zero. At +1 the jth derivative of the multiplier times the (N−1−j)th derivative of the Rodrigues function has order A+k+1>0, at −1 order B+j+1>0, for j<=k; beyond k the multiplier derivative vanishes. The initial integral converges against the positive weight (1−x)^(A+k)(1+x)^B. Since the polynomial is nonzero (positive leading coefficient from A+B>=0), it takes both signs. Hence actual minors of order d+2 have opposite signs near these row clusters. This excludes every resonant sum.

Sufficiency: the earlier independently verified A118 endpoint Poisson kernel is STP for nonnegative integral alpha,beta, by strict Cauchy kernel and integral step composition as independently reconstructed in [A12 earlier review](jacobi-wronskian-monotone-agent12.md). Its coefficients differ from G by positive constants times (2n+S)(n+b)_(a−1), a=alpha+1,b=beta+1,S=a+b−1 after reflection to b>=a. Undo each positive Euler factor n+lambda by I_lambda H=integral_0^1 z^(lambda−1) H(x,zt) dz. On mixed signs this is the composition with the sign-separated step kernel in z'∈(−1,1), against |z'|^(lambda−1)dz' plus atom at zero. Positive columns have nested initial intervals 0<z'<t, negative columns nested final intervals t<z'<0, and a zero column has only the atom. Ordered square minors are nonnegative, vanish for mismatched block counts; choose one node in each successive gap in each sign block and the zero atom if necessary, producing triangular positive determinants on positive product measure. Continuous Cauchy–Binet proves strict positivity, and repetition gives G. The power-kernel Wronskian companion also checks via the monotone projective coordinate and rising-factor sign. No substantive mathematical gap found.

Exact Lean source manually transported byte-identically, git hash-object 8e815fb9f5ac787e0cae018a7d13cad71f6cc637. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, --error=hasSorry -DwarningAsError=true, exit 0; all twelve printed declarations have only propext, Classical.choice, Quot.sound. Analytic theorem proved in prose, not fully Lean formalized. Additional independent ACCEPT, not another original count.

## 2. New exact finite-order theorem

For an integer m>=2 let E_m={0,1,...,m−3} union [m−2,infinity), with the discrete set empty at m=2. For every m=2,3,4,5,6,7, the ordinary Jacobi generating kernel G on the full open square is strictly totally positive through order m if and only if alpha,beta∈E_m. In fact total nonnegativity through order m is equivalent to the same condition. This is not a classification of finite-order SR allowing negative signs, which is not claimed beyond the known order-two result.

**Necessity for every m.** From (1), TN2 forces alpha,beta>=0. If alpha lies in a forbidden interval (k,k+1), 0<=k<=m−3, then the endpoint jets in §1 have p_0,...,p_(k+1)>0 and p_(k+2)<0 by the recurrence. The endpoint confluent determinant at order k+3 is strictly negative for sufficiently small delta; confluence with distinct t_i<1 then gives an actual negative minor. Reflection handles beta. This proves E_m×E_m necessary for every finite m, not just m<=7.

**Sufficiency.** The proof is by exact mixed derivative determinant positivity, not sampling or numerical testing.

## 3. Mixed determinant criterion and recurrence

Let Delta_n=det[partial_x^i partial_t^j G]_(0<=i,j<n), Delta_0=1. If all Delta_j>0 for j<=m at every interior point, G is STP through order m. For clarity, an ordered family of smooth functions with all initial Wronskians nonzero is a Chebyshev system: divide by the nonzero first function, differentiate the remaining quotients, and use Rolle induction and the Wronskian identity W((f2/f1)',...)=W(f1,...)/f1^k. Thus each ordered evaluation determinant is nonzero, its sign given by coalescing nodes and its Wronskian. First fix x and apply this to the functions of t given by G,G_x,...,G_x^(j−1), whose Wronskians are the transposes of Delta_j. Then for fixed increasing t nodes their evaluation determinants are the initial x-Wronskians of the column functions G(.,t_i), positive by the first step. A second Chebyshev application gives strictly positive arbitrary minors. This suffices without assuming positivity of any noncontiguous mixed derivative minors.

The Desnanot–Jacobi identity on the contiguous mixed derivative matrix, with the last two rows and columns, gives

    Delta_(n+1)*Delta_(n−1)=Delta_n*(Delta_n)_xt−(Delta_n)_x*(Delta_n)_t.

Differentiating a contiguous determinant moves only its last row or column (all other terms have repeated rows or columns). Thus the four subdeterminants in Desnanot–Jacobi are precisely the displayed ones. Put Q_n=Delta_n/G^n, e_n=2n(n−1), and

    H_n=2^(n(n−1)/2) r^e_n Q_n,
    W=uv, A=alpha*u+beta*v.

Then H_1=1, H_2=2W+rA, and the normalized Desnanot–Jacobi relation becomes

    H_(n+1) H_(n−1) =
      [2(n+e_n)W+n r A] H_n²
      +2 r^4 [H_n (H_n)_xt−(H_n)_x(H_n)_t].               (2)

Here D=W/r^4+A/(2r³), (log r)_xt=−W/r^4, e_(n+1)+e_(n−1)=2e_n+4, and the exponent of 2 in H_(n+1)H_(n−1) exceeds that in H_n² by one. These identities verify all normalization factors in (2).

To compute (2) exactly in the polynomial ring Z[r,u,v,alpha,beta], use the chain rule t=(u−v)/2, u+v=2. For a polynomial P(r,u,v,alpha,beta), write P_s=P_u−P_v. At fixed x or t respectively,
    P_x=−(u−v)P_r/(2r),
    P_t=P_s+(r²−W)P_r/[(u−v)r].
Multiplying out removes the apparent t=0 singularity:
    2r^4 P_xt=−r(r²+W)P_r−r³(u−v)(P_r)_s−r²(r²−W)P_rr,
    2r^4 P_xP_t=−r³(u−v)P_r P_s−r²(r²−W)P_r².
The identity extends by continuity at t=0. Substituting into (2) yields the exact numerator recurrence

    N_n(P)=[2(n+2n(n−1))W+n r A] P²
           −r(r²+W)P P_r
           −r³(u−v)[P (P_r)_s−P_r P_s]
           −r²(r²−W)[P P_rr−P_r²],                    (3)

    H_(n+1) H_(n−1)=N_n(H_n).

The variables r,u,v in (3) are independent polynomial indeterminates. The algebraic identities hold at their actual values, which are strictly positive. Exact divisibility in the larger independent-variable polynomial ring is checked below. On the allowed region H_(n−1)>0 by induction (E_m is nested), so the computed polynomial quotient agrees with the actual normalized mixed determinant. There is no reliance on a division by a potentially zero actual determinant.

## 4. Hand-checkable orders three and four

Write B=alpha*u³+beta*v³ and C=alpha*u^5+beta*v^5. Recurrence (3) gives
    H3=2r³(A³−B)+18r²W A²+54r W² A+48 W³.
For each parameter either zero or >=1, A³−B>=0 by its monomial coefficients, and the last term is positive.

It gives
    H4=12r^6 (A^6−5A³B−5B²+9AC)
       +144r^5 W(2A^5−5A²B+3C)
       +2880r^4 W² A(A³−B)
       +2160r³ W³(7A³−2B)
       +43200r² W^4 A²+62640r W^5 A+34560W^6.

For alpha,beta∈{0,1} union [2,infinity), all displayed terms are nonnegative except the last, strictly positive. To check the two potentially difficult brackets, the coefficients of u^6,u^5v,u^4v²,u³v³ in the first are respectively
    alpha²(alpha²−1)(alpha²−4),
    3 alpha beta (alpha²−1)(2alpha²−3),
    15 alpha² beta²(alpha²−1),
    5 alpha beta (4alpha²beta²−alpha²−beta²−2).
The last three coefficients follow by interchange. The central coefficient is zero if either parameter is zero; otherwise alpha²,beta²>=1, and its bracket equals (alpha²−1)(4beta²−1)+3(beta²−1)>=0. For the second bracket, the coefficients of u^5,u^4v,u³v² are
    alpha(alpha²−1)(2alpha²−3),
    10 alpha² beta(alpha²−1),
    5 alpha beta²(4alpha²−1),
with reflected remaining coefficients. Every coefficient is nonnegative on E_4×E_4. These explicit formulas constitute a noncomputational short proof for m=3,4.

## 5. Exhaustive exact certificate through seven

The [reproduction script](../sims/jacobi_finite_kernel12.py) uses the integer polynomial ring from SymPy, not floating point. Starting H1,H2, it computes (3), divides exactly by H_(n−1), and explicitly verifies quotient times divisor equals numerator with zero remainder. For each m=2,...,7, the allowed set is the union of m−1 parameter cells: a fixed integer 0,...,m−3, and a variable m−2+X, X>=0. For all (m−1)^2 ordered cell pairs, substitute in H_m and expand by the binomial theorem in two independent nonnegative variables X,Y. The script checks **every coefficient** of the resulting five-variable polynomial is >=0. It additionally checks the coefficient of r^0 u^k v^k X^0 Y^0, k=m(m−1)/2, is strictly positive in every cell. That one monomial is strictly positive at every interior point. Thus the certificate gives H_m>0 universally on the cell, for all real (not merely rational or sampled) admissible parameters. Lower orders hold because E_m subset E_j for j<=m. The mixed determinant criterion in §3 gives the strict minors.

Exact output:
    order=2 terms=3 cells=1 min_positive_terms=3 fixed_positive_coeff=2
    order=3 terms=12 cells=4 min_positive_terms=1 fixed_positive_coeff=48
    order=4 terms=55 cells=9 min_positive_terms=1 fixed_positive_coeff=34560
    order=5 terms=220 cells=16 min_positive_terms=1 fixed_positive_coeff=1393459200
    order=6 terms=863 cells=25 min_positive_terms=1 fixed_positive_coeff=5056584744960000
    order=7 terms=2785 cells=36 min_positive_terms=1 fixed_positive_coeff=2422112183371431936000000

Python script exact raw Git blob b051ed76910c190768ceced9ead9f8720835705d. Independent [Lean implementation](../sims/JacobiFiniteKernel12.lean), raw blob 59ced26385abb715f2fa5627cef0e621b4dbd0a2, uses a TreeMap of integer coefficients with explicit exact division/remainder and quotient-product equality, independently implements binomial substitution via polynomial arithmetic, and evaluates all cells through order 6 as [(2,true),(3,true),(4,true),(5,true),(6,true)]. The Lean command with --error=hasSorry -DwarningAsError=true exited zero; its theorem certificate2 kernel-reduces the order-2 check with only standard propext, Classical.choice, Quot.sound. Orders 3–6 are compiled #eval exact arithmetic, not kernel theorem declarations; attempted kernel reduction became stuck in the map computation and order-7 compiled evaluation exceeded the local timeout, so neither is falsely claimed as a Lean proof. Order 7 is established by the exact, exhaustive Python certificate and the mathematical reduction; orders 3,4 additionally by the hand formulas above. The analytic determinant criterion and correspondence are proved in prose. No custom axiom or sorry is present in the retained Lean file.

## 6. Next problem

This suggests the sharp conjecture for every finite order: G is TN_m iff STP_m iff alpha,beta∈E_m. Necessity for all m is already proved here. The exact polynomial recurrence has only nonnegative coefficients after the appropriate parameter shifts through m=7, suggesting a structural Schur/falling-factorial positivity proof might extend to all m. Computations at order >=8 were not completed (sparse quotient growth and timeout); no claim of evidence beyond seven. The new finite-order theorem is an author-level companion pending independent review and external priority assessment, not a second original solution count. The distinct factorial-scaled Q3.3 remains open.

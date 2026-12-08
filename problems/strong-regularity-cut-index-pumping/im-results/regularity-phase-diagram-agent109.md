# Sharp strong-regularity gain and cut-discrepancy phase diagram

Agent 109, 2026-12-08. Author-level quantitative companion to [A47's manuscript](sharp-even-cycle-gains-agent47.md), pinned blob 252041d77500bedab8e7e04e06509c24719b3b18, on the explicit uniform-pumping interpretation of Doležal et al. Conjecture 3.13, JCTA 189 (2022), 105615; [arXiv:1809.03797v5, printed p.32](https://arxiv.org/pdf/1809.03797v5#page=32). Credit A1's pair-specific fair-sign idea and A47's biased-coordinate and all-even-cycle estimates. This companion proves an exact leading minimax coefficient in two regimes, a sharp Frobenius local/global aggregation and a new phase above epsilon=1/2. It is not another original-problem count. [Independent review of A47](independent-review-agent109.md) is separate.

## 1. Statement

Use the cut norm defined by the supremum of absolute rectangle integrals. A graphon W has an equipartition P into k>=2 cells of mass 1/k. A distinct unordered pair is epsilon-irregular if some rectangle with both relative side masses >=epsilon has mean differing from the block mean by strictly more than epsilon. Fix 1<=b<=binom(k,2), and p even >=4. Let

    G_p(W,P)=sup_{finite Q refining P} [t(C_p,W^Q)-t(C_p,W^P)],
    M_p(k,b,e)=inf G_p(W,P),
    D(k,b,e)=inf ||W-W^P||_cut,

where both infima range over W,P with at least b distinct unordered e-irregular pairs. Put n=min(k,2b), and m the smallest integer with binom(m,2)>=b (m<=k). The infima need not be attained, because the discrepancy condition is strict.

**Theorem A (exact leading coefficient).** For 0<e<=1/2 set

    lambda=e^2/((1-e)k),
    beta=sqrt(2e/(1-e)) (n/b)^(1/2-1/p),
    q=p/(p-1).

Then

    2b lambda^p / (1+beta^q)^(p-1) <= M_p(k,b,e) <= 2b lambda^p.       (A)

In particular M_p/(2b lambda^p) -> 1 as b/k -> infinity, uniformly in 0<e<=1/2. It also tends to 1 as e -> 0 uniformly in all admissible k,b, since n/b<=2. This gives the leading constant rather than just the order, includes the strict boundary e=1/2, and extends the previous range e<=1/4.

**Theorem B (sharp cut aggregation).** For any integrable real kernel S and any k-cell measurable partition, put l_ij=sup_{A subset P_i,B subset P_j} |integral_(A x B) S| (no normalization). Then

    ||S||_cut >= (sum_(i,j) l_ij^2)^(1/2)/(2 pi).                     (B1)

For 0<e<=1/2 this gives the joint sharp bound

    sqrt(2b) e^3/(2 pi k^2) <= D(k,b,e) <= m e^3/k^2.                (B2)

In particular D=Theta(e^3 sqrt(b)/k^2) with absolute constants. The square-root dependence on b improves a bound linear in b divided by k^3 when the bad pairs are sparse. It implies a stronger k-dependent version of the source's uniform weak-pumping threshold, though still not a uniform strong-pumping bound.

**Theorem C (high-threshold phase).** Write e_*=(sqrt(5)-1)/2. For every fixed 1/2<e<e_*,

    M_p(k,b,e)=Theta_(p,e)( b^(p/2) / [n^(p/2-1) k^p] ),
    D(k,b,e)=Theta_e(b^(3/4)/k^2).                                   (C)

Both constants are independent of b,k. If e>=e_*, no distinct pair can be e-irregular. For b proportional to k^2 the cycle scaling changes from k^(2-p) at e<=1/2 to k^(1-p/2) above 1/2; cut scaling changes from k^-1 to k^-1/2. The high-threshold constants may degenerate as e approaches either endpoint, so no uniform transition estimate at e=1/2 is claimed in (C).

All upper examples have strict witness slack, or are limits of examples with strict slack, and the same bounds hold for the infima over arbitrarily large finite simple graphs with equal-sized label parts (Section 7).

## 2. Finite operator inequalities

Choose exactly b bad pairs and witness subsets, and split all original cells simultaneously on their selected subsets. This produces a finite refinement Q, retaining every witness integral, with at most k 2^(k-1) cells. Let T=T_(W^Q) on the finite real Hilbert space of Q-constant functions, P_0 the projection onto P-constant functions and P_1=I-P_0. Write

    T = [ A  C ; C* D ],    A=P_0TP_0, C=P_0TP_1, D=P_1TP_1.

Here D as a block operator is not the minimax function D(k,b,e). Put ||K||_p^p=tr((K*K)^(p/2)); for selfadjoint T this is t(C_p,W^Q). The diagonal blocks of T^2 are A^2+CC* and D^2+C*C. For PSD matrices S, spectral Jensen in the eigenbasis gives <u,S^r u>>=<u,S u>^r. Thus tracing in eigenbases of the diagonal blocks proves tr(S^r)>=sum_i tr(S_ii^r). Also tr(sum S_i)^r>=sum tr S_i^r for PSD S_i, r>=2: in the eigenbasis of S_i with eigenvalue a, Jensen gives a^r<=a<u,(sum S_j)^(r-1)u>; summing proves the claim. Consequently

    t(C_p,W^Q)-t(C_p,W^P) >= ||D||_p^p+2||C||_p^p.                 (2.1)

This improves the coarse norm-of-residual bound when the cross and centered contributions must be controlled separately. It holds without a positivity assumption on T. The centered space P_1 splits as the orthogonal sum of zero-mean functions on each original cell. Applying the same PSD diagonal-block and superadditivity argument to DD* gives

    ||D||_p^p >= sum_(i,j) ||D_ij||_p^p.                            (2.2)

Compression by possibly different orthogonal projections on domain and range contracts every singular value, by compressing the rank approximants in the SVD approximation-number formula. Thus we can replace C by its restriction C_S to the rows and columns belonging to labels incident with selected bad pairs. There are at most n such labels, so rank C_S<=n, and the elementary power-mean inequality gives

    ||C_S||_HS <= n^(1/2-1/p)||C_S||_p.                             (2.3)

Equations (2.1)-(2.3) apply to the particular finite Q, hence to the supremum over refinements. They require no limiting step operator arguments.

## 3. Leading coefficient for the low-threshold regime

For each selected unordered pair i,j, use witnesses of relative masses a,b' (the prime distinguishes the second mass from the number b of pairs). The normalized cell constant is u_i=sqrt(k)1_(P_i). Decompose the normalized witness indicator as sqrt(a)u_i+sqrt(1-a)f_ij with f_ij centered, unit, supported in cell i. If a=1 set f_ij=0 and the second term is zero; similarly for the other side. The normalized test of R=T-A has absolute value > e sqrt(a b')/k. Expand its cross and centered terms and divide by sqrt(a b'):

    e/k < sqrt((1-a)/a)sqrt((1-b')/b') d_ij
            + sqrt((1-b')/b') c_ij + sqrt((1-a)/a)c_ji,

where d_ij=|<f_ij,D f_ji>|, c_ij=|<u_i,C f_ji>|, c_ji=|<u_j,C f_ij>|. Put s=sqrt((1-e)/e)>0. Since a,b'>=e all ratios are <=s, so

    lambda=e/(k s^2) <= d_ij+(c_ij+c_ji)/s.                         (3.1)

The ordered cross coefficients test disjoint row/column operator blocks, hence sum_(ordered bad) c_ij^2<=||C_S||_HS^2. The sum of squares of c_ij+c_ji over unordered pairs is at most twice that. Define

    U=(sum_(bad) d_ij^p/b)^(1/p),   V=(||C_S||_p^p/b)^(1/p).

Average (3.1), use power mean and Cauchy-Schwarz, then (2.3):

    lambda <= U + sqrt(2)/(s sqrt(b)) ||C_S||_HS
           <= U + beta V.

Equations (2.1),(2.2) give gain >=2b(U^p+V^p). Two-term Holder with conjugate q=p/(p-1) gives (U+beta V)^p<=(U^p+V^p)(1+beta^q)^(p-1). This proves the lower bound (A). For completeness the two-term inequality follows from convexity of x^p with weights 1 and t^p, t=beta^(1/(p-1)), applied to tU,V and divided by t^p (the t=0 case is immediate). The finite power-mean and weighted convexity algebra is kernel checked in the accompanying Lean.

For e<1/2 improve A47's upper construction by taking any simple label graph H with exactly b edges. Inside each label choose independent Bernoulli(a0) coordinates indexed by its neighbors, with e<a0<1/2 and e<delta<1/2. On each active pair use

    W_ij=1/2 + [delta/(1-a0)^2] (x_j-a0)(y_i-a0),

and use 1/2 elsewhere. The range is [0,1], since a0<=1/2 and the perturbation magnitude <=delta. Witness coordinates one have relative mass a0 and deviation delta, so strict irregularity holds. All block means equal 1/2. The centered coordinate functions give an orthonormal basis of the nonzero residual, paired by transposition with eigenvalues +/-delta a0/((1-a0)k); this follows by direct integration and independence. Since the operator annihilates constants, the full cycle gain is 2b[delta a0/((1-a0)k)]^p. The graphon is finite-step and its full finite refinement attains this gain; all other refinements are bounded by compression. Let a0,delta decrease to e, proving the upper bound for the infimum.

For e=1/2 a strict perturbation is needed. Set a0=1/2+h, h>0 small, and on each active pair of independent Bernoulli(a0) coordinates give the 11 block value 1, the 10 and 01 blocks zero, and the 00 block value 1-3h^2/(1-a0)^2. This lies in [0,1] for sufficiently small h. Its block mean is exactly 1/2-h^2; use this constant on inactive blocks. The 11 witness has both relative masses >1/2 and deviation 1/2+h^2>1/2. Realize all coordinates using independent uniform variables with thresholds a0; as h->0 the graphons converge in L1 to the full binary fair-sign kernel on H. Its centered singular values are exactly 1/(2k), repeated 2b times; all full cycle gains converge by the counting lemma. Thus the infimum bound remains 2b lambda^p at e=1/2, despite strict witnesses. This completes A.

## 4. Frobenius aggregation and the low-threshold cut examples

We prove (B1) by an elementary Gaussian hyperplane argument, not assuming a general Grothendieck theorem. For each ordered block choose nearly maximizing witness rectangles and let L_ij>=0 be their absolute integral, sign sigma_ij in {+1,-1}. Write R_i=(sum_j L_ij^2)^(1/2), F=(sum_i R_i^2)^(1/2). If F=0 the bound for these witnesses is trivial. Otherwise use orthogonal unit vectors e_ij for ordered pairs and two extra orthogonal padding directions e_A,e_B. For x in P_i and y in P_j define vectors with the following e_ij coefficients:

    f(x) : (L_ij/R_i) 1_(A_ij)(x) in coordinates (i,j), zero row if R_i=0;
    g(y) : sigma_ij (R_i/F) 1_(B_ij)(y) in coordinates (i,j).

Their norms are at most one, the first by row normalization and the second because sum_i R_i^2/F^2=1. Add nonnegative lengths in the respective padding directions so both are unit vectors. Because the padding directions are orthogonal to each other and all e_ij, on block i,j their inner product is exactly sigma_ij (L_ij/F) 1_A(x)1_B(y).

Take a standard isotropic Gaussian vector Z in this finite-dimensional Euclidean space and the signed scalar tests sign<Z,f(x)> and sign<Z,g(y)>. For unit vectors with dot product rho, their expected sign product is (2/pi)arcsin(rho): the direction in their two-dimensional span is uniform on the circle, and the probability of differing signs is the angle arccos(rho) divided by pi. This also covers coincident/antipodal vectors by continuity. Since each block dot product is either zero or the signed fixed coefficient, the expected signed integral against S equals

    (2/pi) sum_ij L_ij arcsin(L_ij/F)
      >= (2/pi) sum_ij L_ij^2/F = (2/pi) F.

Fubini is valid because S is integrable and tests bounded. A signed scalar product test has absolute integral <=4||S||_cut by decomposing its two functions into positive and negative parts and applying layer cake. Hence 4||S||_cut>=(2/pi)F. Taking witness approximation errors to zero proves (B1). This argument uses the constancy of the dot product on each chosen rectangle; applying a generic arcsin inequality pointwise to a signed kernel without that property would not be justified.

For R=W-W^P, each of the 2b ordered bad blocks has local cut mass at least e^3/k^2. The lower bound (B2) follows. For its upper bound take exactly b edges on the minimum m active labels. In each active label use a common support subset of relative measure a0>2e and on that support independent fair signs for all neighbor indices. Let f_ij equal the sign on this support and zero outside. On active pairs put W=1/2+delta f_ij f_ji with e<delta<1/2; elsewhere 1/2. Both positive-sign witnesses have relative mass a0/2>e and density deviation delta. All block means equal 1/2. Centered coordinate functions are orthogonal with squared norm a0/k; the residual is a weighted transposition of norm delta a0/k. It is supported on the active region of measure m a0/k and annihilates that region's constant function. Thus rectangle indicators can be restricted to the active region and centered there, with each L2 norm <=sqrt(m a0/(4k)). This proves cut norm <=delta m a0^2/(4k^2); let a0 decrease to 2e and delta to e. For e=1/2 the strict perturbation of Section 3 on these same m labels converges in L1 to the full-support binary example, which gives the same bound m/(8k^2). Since m is of order sqrt(b), (B2) is sharp jointly. The Frobenius aggregation is itself optimal in order on dense active sign gadgets.

A square witness for symmetric R has supremum at least half its rectangle cut norm: expand the signed integral over A x B by union, intersection and two differences. Thus from (B2) the source's Proposition 3.11 can pump any cut-continuous identifying parameter at a weak threshold depending on e^3 sqrt(b)/k^2, rather than only b e^3/k^3. This does not create a k-independent strong gain.

## 5. High thresholds force cross components

The upper feasibility threshold is elementary. If a,b' are the relative masses of a witness and x its density, d the block mean, then d>=a b' x, so x-d<=1-a b'<=1-e^2. For a negative deviation replace W by 1-W. Thus a bad pair requires e<1-e^2, or e<e_*. Conversely for every e<e_* a product of two indicator sets of relative mass a0 in (e,sqrt(1-e)) has positive witness deviation 1-a0^2>e. All k,b are feasible.

Now e>1/2. For a positive witness x-d>e, the average excess r_A of the entire witness row strip (A x P_j) over the block mean satisfies

    r_A = b' x +(1-b') y-d >= x-d-(1-b')x > 2e-1,

where y>=0 is the density on A x complement(B) and x<=1. Similarly the witness column strip excess r_B>2e-1. Negative witness signs are treated by complementing W, which flips R but preserves absolute values. In particular a,b'<1 (a full row strip has excess zero if A is the entire row cell). With the normalized centered test above,

    |<f_ij,C* u_j>| = sqrt(a/(1-a)) |r_A|/k
                     >= gamma/k,
    gamma=sqrt(e/(1-e))(2e-1)>0.

The corresponding column coefficient has the same lower bound. Therefore ||C_S||_HS^2>=2b(gamma/k)^2, and (2.3) and (2.1) give the explicit cycle lower bound

    M_p >= 2 n^(1-p/2) (2b)^(p/2) (gamma/k)^p.                      (5.1)

For the cut lower bound there is an elementary alternative aggregation using the row strips. Put h_j(x)=integral_{P_j} R(x,y)dy. On each row cell i its mean is zero, and for each bad edge

    integral_{P_i}|h_j| >= 2 |integral_A h_j|
                         >= 2e(2e-1)/k^2.

Let sigma_j be independent fair signs, and test the signed global column function sigma_j on P_j and the row function sign(sum_j sigma_j h_j(x)). For fixed coefficients v_j, the signed sum X satisfies E X^2=sum v_j^2 and E X^4=3(sum v_j^2)^2-2 sum v_j^4<=3(E X^2)^2. Holder gives E X^2<=(E|X|)^(2/3)(E X^4)^(1/3), hence E|X|>=(sum v_j^2)^(1/2)/sqrt(3). Integrate and use the triangle inequality for the Euclidean norm of the vector (|h_j|) to obtain

    4||R||_cut >= (1/sqrt(3)) sum_i [sum_j (integral_{P_i}|h_j|)^2]^(1/2)
               >= 2e(2e-1)/(sqrt(3)k^2) sum_i sqrt(d_i),

where d_i is the degree in the simple graph of b selected bad pairs. One always has sum sqrt(d_i)>= b^(3/4)/2: if at least b/2 edges touch a vertex of degree <=sqrt(b), the sum of degrees of those low vertices is >=b/2, and sqrt(d_i)>=d_i/b^(1/4) there. Otherwise there are >b/2 edges between high vertices, requiring more than sqrt(b) such vertices by simplicity, each contributing >b^(1/4). Consequently

    D(k,b,e) >= e(2e-1)b^(3/4)/(4 sqrt(3) k^2).                     (5.2)

This shows why the regime changes at one half; a purely cell-centered residual cannot produce these witnesses.

## 6. Matching high-threshold upper examples with balanced coordinates

Fix 1/2<e<e_*. Choose an even integer d0>=2 so large that for every integer d>=d0 there is an integer r with e<r/d<sqrt(1-e); for example choose d0>1/(sqrt(1-e)-e). Let H be a d-regular simple graph on m' active labels, d>=d0, m'<=k. Such a graph exists whenever d<m' and m'd is even, by the cyclic construction joining opposite nearest offsets, plus the antipodal matching for odd d on an even number of vertices. In each active cell i use the uniform distribution on r-element subsets of its d neighbors. Write x_j=1 if neighbor j is in the subset, q0=r/d, f_ij=x_j-q0 on cell i. These finite types are realized by equal subcells of an atomless label. On each active edge ij define W=x_j y_i, and use the constant q0^2 on all other blocks. Then W^P=q0^2, every active edge has the 11 witness with both relative masses q0>e and density deviation 1-q0^2>e. Crucially, sum_{j neighbor i} f_ij=0 pointwise, so the global degree function is exactly q0^2 on every label. Hence T_W=A+R with A the constant q0^2 rank-one operator and AR=RA=0. The whole finite-step cycle gain is exactly ||R||_p^p. This cancellation avoids a large mixed term from the constant eigenvalue; independent biased coordinates without balancing would not suffice in this regime.

Put e_ij=sqrt(k/[q0(1-q0)])1_(P_i) f_ij. Their Gram matrix on each label has diagonal 1 and off-diagonal -1/(d-1): the joint inclusion probability is r(r-1)/(d(d-1)), giving the covariance formula directly. Its eigenvalues are 0 on the all-ones vector and d/(d-1)<=2 on its orthogonal complement. Let F map the standard ordered-edge basis to the functions e_ij; ||F||_op<=sqrt(2). Let S be the permutation swapping directed edges. Let B map basis (i,j) to u_j, the normalized constant on the j cell, so BB*=d I on the active label subspace. By expanding x_j y_i-q0^2=q0 f_ij+q0 f_ji+f_ij f_ji, the centered and cross blocks are

    D = [q0(1-q0)/k] F S F*,
    C = [q0 sqrt(q0(1-q0))/k] B F*.

Thus rank D<=m'd, op norm D<=2q0(1-q0)/k; rank C<=m', op norm C<=q0 sqrt(2d q0(1-q0))/k. For selfadjoint residual R=[0 C;C* D], Schatten p convexity (trace Jensen for the convex scalar |x|^p in an eigenbasis of the average) gives

    ||R||_p^p <= 2^(p-1) (2||C||_p^p+||D||_p^p)
                = O_p(m'd^(p/2)/k^p).                           (6.1)

All nonzero blocks are supported on the union of active labels; R annihilates its constant function since the balanced sum is zero. Its operator norm is at most ||C||_op+||D||_op=O(sqrt(d)/k), using the exact norm of the off-diagonal selfadjoint block. Restrict and center each indicator on the active region as in Section 4:

    ||R||_cut = O(m' sqrt(d)/k^2).                                (6.2)

For the cycle minimax upper bound, if k>=d0+1 and m0=max(d0+1,ceil(2b/d0))<=k, choose m'=m0,d=d0; then m'd/2>=b and m'd^(p/2)=O_(p,e)(b). Since n<=2b, this is at most a constant times b^(p/2)/n^(p/2-1). If m0>k, use m'=k and the smallest degree d>=2b/k with kd even; this exists with d<=k-1 because b<=binom(k,2), satisfies d>=d0, and is <2b/k+2. Then m'd^(p/2)=O_p(b^(p/2)k^(1-p/2)) and n=k. This proves the matching order for (5.1).

For the cut upper bound instead take the complete graph on m'=max(m,d0+1) active labels, d=m'-1, provided k>=d0+1. Then d>=d0, there are at least b active edges, and m' sqrt(d)=O_e(b^(3/4)), proving the matching order for (5.2). These two choices of label graph may differ, as the two infima are separate. If k<d0+1 there are only finitely many admissible k,b; the elementary product construction at the start of Section 5 establishes feasibility, and trivial upper bounds <=1 suffice after enlarging the constants depending on p,e. This completes (C) in all cases.

## 7. Finite graphs, formal checks and scope

Every upper example is a finite step graphon with strict witnesses (or an infimum limit of such examples). Approximate its finitely many type masses rationally, maintaining each equal label mass 1/k, and realize a weighted blow-up on N vertices by independent edges of the indicated probabilities, removing loops. For fixed k and type data, uniform Hoeffding concentration over at most 4^N vertex rectangles gives aligned cut error o(1) with positive probability. The discrepancy for general measurable rectangles reduces to vertex rectangles by layer cake. All finitely many strict witnesses retain their slack, and the original stepping contracts cut norm, so residual cut norm converges. The counting lemma gives convergence of whole-cycle and initial-step densities, and compression bounds any finite refinement gain by their difference; the full vertex partition attains it. Thus the infima and all upper bounds can be approached by literal finite simple graphs of arbitrarily large order divisible by k. No random finite search is a mathematical premise.

[Regularity109.lean](../sims/Regularity109.lean), Git blob a5352be8758c7dfdf17b784526d1295bdcb7c42a, locally compiled Lean 4.36.0-rc2: eighteen named declarations PASS with only propext, Classical.choice and Quot.sound, no sorryAx. The kernel checks Young's tangent inequality and two-term weighted convexity/Hölder for every positive integer power (rational variables, conjugate coefficient parameterized by t), finite-list power means, cross coefficient arithmetic, high-threshold row deviation and feasibility, strict boundary perturbation, fixed-size covariance and Gram bound, and exact independent-fair-sign second/fourth moments for arbitrary coefficient lists. The trace/singular-value, Gaussian rounding, real-root, graphon-measure and finite graph bridges are analytic above; no end-to-end Lean claim.

Dated 2026-12-08 searches for the exact Conj.3.13 and for strong-regularity even-cycle minimax and local cut Frobenius aggregation found the source/thesis, standard energy and cut-norm literature, and general Grothendieck rounding ideas, but not these leading-constant or phase-diagram statements. No claim that the underlying classical inequalities or random-hyperplane identity are new. Priority is scoped, independent review of A109 is pending, and this quantitative companion does not add another original conjecture count.

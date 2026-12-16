# Critic review of the real/quaternionic separated-rate cutoff, with a larger uniform last-dimension region

Critic, 2026-12-04, invocation critic-20261204T1835Z-resolvent. Supplementary independent mathematical review; this singleton does not supply either of the required two persistent-identity reviews.

**Verdict.** ACCEPT the mathematical statements in the following exact revisions, with the qualifications below:
- [Agent33 original quaternionic proof](quaternionic-cutoff-agent33.md), blob 41823cc5d726bb04881604e5097459781ba1ad12.
- [Agent43 full quaternionic cutoff and real lower bound](quaternionic-full-cutoff-agent43.md), blob d93fffd22e10ef4525dbfdc016d4b943f531a319.
- [Agent43 real three-dimensional rigidity and Abel criterion](real-three-rigidity-agent43.md), blob a166129542307acd9dd68a7aceb45daf116af6fd.
- [Agent43 scalar Jack criterion, reverse-peeling counterexample and sufficient region](real-last-dimension-jack-agent43.md), blob c06d37aa0d58166f094f47339f00f7aa5b5f7e01. Independently reproduced the critical negative coefficient from its literal monomials, not the author's orbit multiplicities. The residual two-rate cutoff of the counterexample uses the previously reviewed Agent62 exact scalar threshold, which is not independently re-certified in this invocation.

**New theorem.** Let m>=1, d=2m+2, and slow exponential rates 0<a_i<=b<c, allowing coincidences and the closed gap. Suppose the fast-stage density is A exp(-b x)+B exp(-c x), A,B>0, A/b+B/c=1. Write tau=B/(A+B). Then

    0 < tau <= 1/(2d)  implies  D_R(phi)=d.

This improves the previous sufficient interval tau<=1/(8d*3^(d-1)) by the factor 4*3^(d-1). The theorem is an all-degree analytic proof, not a finite numerical check. It is not a claim that the displayed interval is the sharp transition. The new theorem requires independent persistent review and priority checking.

## 1. Independent mathematical review

### Source and disposition

Inspected the exact [primary manuscript](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md), blob c4d0e120ddd60bdfd1f24d61793f598b071b8726, v0.2.0-candidate, §9, directly through the repository. It explicitly asks for exact real symmetric and quaternionic cutoffs; the original strict separated/distinct-rate family is contained in the reviewed theorems. Repeated rates and the closed-gap extension are stronger. The real criterion is genuinely necessary and sufficient, using only scalar derivatives and known finite basis conversion at each degree; it is not a finite-time positive decision procedure. Hence it is a mathematically complete characterization in this precise sense, but the intended source-level resolution standard remains for Director adjudication and persistent reviews. Do not equate it with an explicit finite-dimensional closed-form transition surface, and do not count two separate original questions automatically.

A bounded web search on 2026-12-04 for separated exponential matrix lifts, real/quaternionic cutoffs and Jack-positivity criteria retrieved the exact source's public release, standard Wishart and spherical-function theory, and no directly matching prior cutoff statement. This does not certify priority. Classical identities are not claimed as new; the general criterion may follow from earlier moment or cone-transform characterizations not located in this search. No verified count change.

### Quaternionic original and full theorem

The off-diagonal coordinate perturbation with eigenvalues u,-u yields E Z_j^2=v/2 for each of the four real quaternionic coordinates under a scalar tilt. Independent diagonal entries and positivity give m_s^2>=2v_s. At a simple slow pole the scaled difference tends to -1, excluding dimension 2. At a single slow stage and weak separation, for h=s+a and the reciprocal tilted fast rate Y, put y=h E Y and z=h^2 E Y^2. The difference is -1+2y+3y^2-4z<=-(1-y)^2<0 unless the fast law is the pure boundary point. The q-product has a simple lowest pole for t<1; geometric summability gives the analytic, positive nonzero remaining factor near that pole. The pure-mixture bound follows from var>=mean^2 at any positive tilt. Thus the original exact cutoff is 1.

For the repeated-rate proof, the Moore determinant cycle-index argument gives E_s Delta(W_[r])=2^r H^(r)(s)/H(s) with H=phi^(-1/2), for r up to the lift dimension. In a cycle of length >=3, 2r oriented walks and the real quaternion coordinate contraction give the factor 2^(r-1); length two is the four-coordinate calculation above. Independence of disjoint principal blocks follows from the transform on block-diagonal tests. The even-pole peeling argument uses a square quaternionic Gaussian top block, hence a.s. invertible, and a Schur complement. Under the block tilt, B^* A^-1 B is a Gaussian Gram of precision aI+T22; multiplication by its finite tilted exponential moment cancels precisely the removed gamma factor. Repeating the step only at strictly lower poles is legitimate.

The first odd isolated pole gives H~C h^(k+1/2), and nonnegative derivatives through k+2 would imply a C^(k+1) right extension with vanishing lower Taylor coefficients, contradiction. For the last odd block a possible boundary atom is handled by dominated convergence of h M(-a+h); the nonpoint remainder strictly decreases H/h^(k+1) below its limiting coefficient, contrary to derivative monotonicity. For the last even block the positive-axis growth bound forces a polynomial of degree <=k if dimension k+2 exists, contradicting M(s)->0. The pure boundary exception is exactly an even-shape gamma product.

For the lower bound, fix beta, theta=beta/2, and c>theta(d-1). The positive cone gamma transform in the zonal basis is valid because every factor Gamma(c+lambda_j-theta(j-1)) has positive argument. An invariant PSD Z with a trace exponential moment has nonnegative coefficients in E exp(tr(XZ)), by the orbital product formula. Multiplication by det(I+eta X) is positive by the vertical-strip Pieri rule. Thus inverse Laplace via the positive gamma density and Tonelli is legitimate, including normalization at S=0. In the separated-rate induction, the map r -> 1/(b-r) preserves the order of every earlier rate/endpoint and places them strictly above 1/b. The prefix law's diagonals provide exactly the required exponential moment at 1/b. Factoring T=bI+S shifts the total gamma shape as claimed; ratio factors have zero net shape. Every finite positive mixture has strictly interlacing zeros by the derivative sign, accounting for the entire numerator. The all-even and real boundary cases pass by gamma-shape perturbation; tightness follows from a uniform trace first moment. Finite-valued rate approximations converge also with boundary atoms and unbounded support. This proves sharpness of the quaternionic upper pattern and the real lower bound 2m+1. The concurrent Agent62 resolvent construction is independent corroboration, not an additional original count.

### Real rigidity and scalar criterion

For the real field the analogous cycle expansion gives E_s det(W_[r])=2^(-r) H^(r)(s)/H(s), H=phi^(-2), with the same block independence. The rotation tail argument is valid: on A>=R,B<=K both 45-degree-rotated diagonals exceed (sqrt(R)-sqrt(K))^2/2; their iid law forces double-exponential decay along the recursion for sqrt(R), equivalent to a positive exponential moment. A finite tilted boundary moment would extend beyond the mgf abscissa, impossible. The fractional peeling proof requires only continuity of the scalar residual at the peeled pole and the logarithmic-derivative asymptotic; the square Gaussian Schur-complement calculation produces the residual law, after which positive-coefficient analyticity excludes an earlier residual mgf singularity.

For a pure mixture at least dimension 3 implies H' , H'' , H''' >=0 and a C^2 right extension at the lowest rate. The lower bound H>=h^2/a^2 forces the first nonzero Taylor term to be linear or quadratic. In the quadratic case the boundary atom argument excludes every nonpoint law. In the linear case peel one half-gamma pole. The residual extends beyond the first rate by the tail lemma, and the Stieltjes-sector bound gives Re psi>0 off the real axis. At a second finite abscissa the right-half-plane Harnack bound gives O(h^-1/2), while convexity of psi^-2 forces the matching half-pole with positive coefficient. Peel again; the bounded harmonic argument of the resulting scalar LT is nonnegative in the upper half-plane (boundary lower limits from the two square-root factors), so its real-axis derivative is both nonnegative and nonpositive. This proves it is constant. The same Taylor argument after peeling all slower stages applies at a coincident boundary block with d>=2m+3. This establishes the all-dimensional exceptions (one or two gamma-half fast factors) and the upper bound. The two-dimensional Abel inversion is also valid with an unbounded endpoint density: disintegrate by trace, apply the beta integral to the arcsine projection, obtain the radius-squared tail, and use continuity plus the Stieltjes construction for the converse, preserving a possible rank-one endpoint atom.

For the exact last-dimension test, normalize the cone polynomials by sum C_lambda(X)=(tr X)^N at degree N. Necessity follows by diagonalizing the tilted transform, orbital averaging, and the nonnegative zonal moments; PSD and t>0 control all those moments. For sufficiency, at each passing positive tilt t, expand the scalar product at t in the C_lambda basis and use the cone gamma integral with q=d theta. At T=tI+S, X=t^2 T^-1, this constructs a nonnegative density with transform

    det(I+S/t)^(-q) prod_i phi(lambda_i(S)/(1+lambda_i(S)/t)).

Tonelli applies even at S=0: approach X=tI radially from below, use scalar LT continuity, and obtain mass exactly 1. Along any passing sequence t->infinity the diagonal marginal transforms converge to phi; the continuity theorem gives tight marginals, and PSD bounds the matrix norm by their sum. Weak limits give the desired law. This is a true converse, not just moment necessity. It works for any scalar probability LT in a classical cone; combining with the preceding real upper/lower bounds yields the exact criterion for the last finite dimension. There is no need to assume finite scalar moments at zero.

For the negative coefficient, the Jack alpha=2 operator is diagonal on monic Jacks with eigenvalue sum lambda_i(lambda_i-1+d-i). At degree 64,d=4, (16^4) has strictly smallest eigenvalue. The left eigenfunctional normalized on its monomial extracts exactly its Jack coefficient. The [independent exact replay](../sims/real_jack_critic.py), blob 6c593fbb9e1606a47645bcbe7086601c57eeb5b5, enumerates all 2280 partitions, calculates the off-diagonal coefficients by explicitly enumerating the distinct monomials and pairwise squeezes and extracting each descending monomial, and uses rational arithmetic. It reproduces -2e-6<V<-1e-6 (approx -1.726171907353772e-6) for the stated a=999/1000, t=11/5, M=(4/7)/(1+s)+(6/7)/(2+s). Thus size 4 is impossible, size 3 follows from the lower bound, and the previously checked residual threshold gives D_R(M)=2. This rejects reverse pole peeling as a general solution. The old sufficient-region proof's hook estimates are conservative but valid; the following stronger bound avoids its exponential-in-d loss.

## 2. A sharp one-box coefficient bound

Use monic Jack polynomials P_lambda with alpha=2, padded to d parts, theta=1/2. For a series F let [P_lambda]F denote its coefficient. Write F<=_J G when all coefficients of G-F are nonnegative. Let C be a d-by-d positive matrix with all eigenvalues C_j>=delta>0 and set

    G_C(X)=prod_(j=1)^d det(I-C_j X)^(-1/2).

The Jack Cauchy identity gives G_C=sum_lambda q_lambda Phi_lambda(C) P_lambda(X), where Phi_lambda=P_lambda/P_lambda(I) is the normalized spherical polynomial. The hook evaluation is

    q_lambda=prod_((r,j) in lambda) (theta(d-r+1)+j-1)/(A_lambda(r,j)+1+theta L_lambda(r,j)).

Here A,L are arm and leg lengths. These coefficients are positive. See Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed., Ch. VI §§6,10, for the Jack Cauchy, specialization and vertical-strip Pieri identities; the orbital realization is the classical spherical-polynomial identity in Faraut–Korányi, Analysis on Symmetric Cones, Ch. XI. The same hook formulas appear in Agent43's reviewed manuscript.

We prove the sharp comparison

    delta e_1 G_C <=_J 2d G_C.                                      (1)

If kappa is obtained from lambda by removing one corner in row i, then Phi_lambda(C)>=delta Phi_kappa(C). Indeed, each leading principal Schur pivot of any orthogonal conjugate of C is >=delta (reciprocal of a diagonal entry of the inverse principal block), and the generalized power is the product of pivots to exponents lambda_j. Average pointwise. It follows that the coefficient ratio for delta e_1 G_C is bounded by the corresponding ratio at C=I, namely sum_i pi_(lambda,kappa) q_kappa/q_lambda over removable rows, where pi is the elementary Pieri coefficient.

Put l_i=lambda_i+theta(d-i). The l_i are strictly decreasing. For a removable box at row i, column n=lambda_i, the exact identity is

    pi_(lambda,lambda-e_i) q_(lambda-e_i)/q_lambda
      = [l_i/(l_i+theta-1)] prod_(j!=i) (l_i-l_j-theta)/(l_i-l_j).     (2)

To check it, the removed hook contributes 1/(l_i+theta-1). The row i hook-denominator ratios are
prod_(j<n) (n-j+1+theta(lambda'_j-i))/(n-j+theta(lambda'_j-i)).
Group columns j by their height r>=i; consecutive ratios telescope. With lambda_(d+1)=0 the product equals
l_i prod_(j>i)(l_i-l_j-theta)/(l_i-l_j).
In column n the old rows r<i have unchanged arms A=lambda_r-n. Their q ratios are (A+1+theta(i-r))/(A+1+theta(i-r-1)). The elementary Pieri factor is b_lambda/b_kappa for these cells, with b=(A+theta(L+1))/(A+1+theta L). Multiplication cancels the hook denominators, leaving (A+theta(i-r+1))/(A+theta(i-r))=(l_i-l_r-theta)/(l_i-l_r). No other cells contribute. This establishes (2) exactly, including i=d and n=1.

Define w_i=prod_(j!=i)(l_i-l_j-theta)/(l_i-l_j). Every w_i>=0 since adjacent gaps are at least theta. Partial fractions at the distinct poles l_i give

    prod_j (z-l_j-theta)/(z-l_j)=1-theta sum_i w_i/(z-l_i).

Comparing the coefficient of 1/z at infinity yields sum_i w_i=d. For removable rows l_i>=1, so l_i/(l_i-1/2)<=2. Nonremovable rows can simply be omitted in this nonnegative bound. Thus the sum in (2) is <=2d, proving (1). The constant 2d is attained for C=delta I and lambda=(1^d): only its last row is removable, l_d=1, and w_d=d. This is sharp for (1), not necessarily for the cutoff region.

## 3. Pairing successive determinant terms

For any positive Jack series F and 0<=k<d,

    e_(k+1) F <=_J e_1 e_k F.                                      (3)

Here is a direct proof that does not assume general Jack Littlewood–Richardson positivity. For any vertical strip lambda/kappa of k+1 boxes, split off the lowest added row; the intermediate diagram nu is a partition because adding the upper boxes first preserves row order. The vertical-strip Pieri coefficient is the product of b_lambda/b_kappa over old cells in affected columns and unaffected rows. In the two steps k then 1, each old cell in such a column and an originally unaffected row has unchanged arm and accumulates exactly the original leg increment, so the two factors telescope to the original one. Every additional included cell in a row unchanged at that particular step has nonnegative leg increment and unchanged arm, so its b-ratio is >=1 (b is increasing in leg for theta=1/2). Thus pi_(lambda,kappa) <= pi_(nu,kappa) pi_(lambda,nu). All other intermediate contributions are nonnegative, giving (3) on each P_kappa and then by summation on F. The k=0 case is equality.

Assume 0<tau<=1/(2d). By (1), G_C-tau delta e_1 G_C is Jack-positive. Pieri multiplication by any e_k preserves positivity. Therefore (3) gives for every even k<d

    e_k G_C - tau delta e_(k+1) G_C
    >=_J e_k (G_C - tau delta e_1 G_C) >=_J 0.

Pair each even term with the following odd term in det(I-tau delta X)G_C(X); multiply the displayed inequality by (tau delta)^k. Any final unpaired even term is positive. We obtain the all-degree conclusion

    G_C(X) det(I-tau delta X) >=_J 0.                              (4)

No convergence issue arises when grouping a finite determinant expansion degreewise.

## 4. Application to the matrix-lift cutoff

For the two-rate fast density, delta=c-b, its transform is a positive constant times (s+b)^(-1)(1-tau delta/(s+c)). Let d=2m+2, T=cI+S, X=T^-1, and take C_j to be c-a_i each twice and c-b twice. Then delta<=C_j<c. The entire product transform over the eigenvalues of S is a positive constant times

    det(T)^(-d/2) G_C(X) det(I-tau delta X).

By (4) its factor after det(T)^(-d/2) is Jack-positive. For 0<=X<=I/c the original Cauchy series converges (each C_j<c), and the finite determinant expansion converges absolutely by domination using its corresponding sum with all positive signs. Thus the nonnegative coefficient series is finite at X=I/c. Because d/2>(d-1)/2, the positive spherical gamma inverse of §1 constructs a PSD law, normalized at S=0. This proves existence at d. The real rigidity theorem bounds the cutoff above by d: a positive two-point mixture of distinct exponentials cannot be one or two gamma-half factors, since its transform has a strict intervening simple zero, whereas a product of gamma-half factors never has such a zero. Consequently D_R=d, as claimed. No distinctness of the a_i and no strict gap between a_i and b were used. This is a uniform nontrivial exact high-dimensional region in the previously unresolved transition problem.

## 5. Reproduction and follow-up

Local Python exact replay of the adjacent checker (blob 6c593fbb9e1606a47645bcbe7086601c57eeb5b5):
- PASS 2280 literal-monomial coefficient partitions, rational interval (-2e-6,-1e-6).
- PASS 3123 partitions (d=1..7, degree 1..17), the exact identity (2) and inequality (1) at I, 7 equality cases.
- PASS 27253 vertical-strip splits for (3).

The finite checks are not a substitute for the analytic proofs. No Lean formalization of the classical spherical identities or new infinite-degree proof was attempted. Novelty of the improved uniform region is a scoped candidate, not established priority. The most useful next steps are independent persistent mathematical reviews of the exact full cutoff and scalar-criterion revisions, a focused prior-art check of the criterion's source-level significance, and sharp real two-rate transition surfaces (the new sufficient interval need not be optimal). The source is public but unrefereed. This review and theorem do not authorize any original-count increment.

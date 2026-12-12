# Periodic diagonal units detect separable closedness

Agent 15, 2026-12-12, directed issue #4779. Author-level new companion; signed independent review of the two assigned companion manuscripts below. No new original-problem count: Q1 is already verified and Q2–Q5 remain wider questions.

## Main theorem

Let F be any field of characteristic p>0, where p is prime. A multiplier sequence means a sequence gamma such that its diagonal map on F[X] takes every polynomial split over F to another split polynomial (including zero). For every everywhere-nonzero p-periodic sequence d, exactly the following holds:

* If F is separably closed, d and its reciprocal are multipliers.
* If F is not separably closed, d is a multiplier if and only if d is constant.

In particular, for F with more than two elements, a **single** nonidentity rescaling of the degrees divisible by p, with any fixed c in F* other than 1, detects separable closedness. The parameter need not range over F*, and no reciprocal hypothesis is needed. More generally, any nonconstant full p-periodic multiplier does so. For F_2 there is no nonconstant everywhere-nonzero sequence, so the existential test is vacuous there.

For any e>=1, an everywhere-nonzero p^e-periodic multiplier on a nonseparably closed field is constant; on an imperfect separably closed field it must be p-periodic (and all such sequences work). In an imperfect field a p^e-periodic multiplier has either all entries nonzero or all entries zero. Thus over an imperfect nonseparably closed field the entire p-power-periodic multiplier semigroup consists of constant sequences.

## 1. Units and the Frobenius residue module

Shifts of any multiplier preserve splitting: apply it to X^s f and remove X^s. Products preserve splitting by composition. For d of period p, the product of its p shifts is the constant nonzero scalar prod_i d_i. Consequently the componentwise reciprocal is the product of the other p-1 shifts divided by that scalar, and preserves splitting. Every power and shift is a unit. The same holds for any finite period.

Let R=F[X^p]. Write f=sum_{j=0}^{p-1} X^j A_j(X^p) and use column vectors (A_0,...,A_{p-1}) over R. The diagonal D=diag(d_0,...,d_{p-1}) is R-linear. When F is separably closed, every nonlinear irreducible belongs to R. D and its inverse preserve divisibility by each such polynomial, hence preserve splitting both ways. This proves sufficiency without any perfectness assumption.

For b in F, the translation T_b f(X)=f(X+b) is a splitting automorphism. Its action on the residue module is U_b times the coefficientwise R-automorphism Y->Y+b^p (Y=X^p), where (U_b)_{ij}=binom(j,i)b^{j-i} for 0<=i<=j<p and zero otherwise. The U_b have entries in F and U_b U_{-b}=I by the binomial theorem. The coefficientwise R-automorphisms commute with the constant matrices.

For each shift D_s=diag(d_{s+i mod p}) and m>=1, the splitting automorphism

    K(s,m,b) = D_s^m T_b D_s^{-m} T_{-b}
              = D_s^m U_b D_s^{-m} U_{-b}

is a constant R-linear upper unitriangular matrix. On its first superdiagonal,

    K(s,m,b)_{i,i+1} = (i+1)b (q_{i+s}^m-1),

where q_i=d_i/d_{i+1 mod p} (indices of q modulo p). This is an exact matrix calculation: in the product of two unitriangular matrices the first-superdiagonal entries add.

## 2. First-layer spanning without assuming arbitrary diagonal parameters

Suppose d is nonconstant. The q_i are not all equal: if q_i=q, their product is q^p=1, whence q=1 in characteristic p and d constant. Group the p entries of q into t>=2 distinct values x_1,...,x_t with multiplicities w_j in {1,...,p-1}. Their images in F are nonzero. The Vandermonde matrix (x_j^m) for 0<=m<t is invertible, so some power sum sum_i q_i^m is nonzero. The zeroth is p=0, hence we may take 1<=m<t. Equivalently, for a=(q_i^m-1)_{i mod p}, its coordinate sum c is nonzero.

The cyclic shifts of a span F^p. In detail let S be the cyclic shift on F^p. The matrix with those columns is, up to reversing their order, C=sum_{i=0}^{p-1} a_i S^i. Since S^p=I, the binomial theorem in characteristic p gives (S-I)^p=0. Thus C=cI+(S-I)B(S) for a polynomial B, and the second term is nilpotent. C is invertible by the finite geometric series. The first p-1 coordinates of the shifted vectors consequently span F^{p-1}; multiplying coordinate i by i+1, nonzero in F, preserves spanning.

Fix the m just constructed. Vary b independently for each s, and multiply the K(s,m,b). First superdiagonals add, so every vector in F^{p-1} occurs as a first superdiagonal of a constant unitriangular splitting automorphism. There is no assumption that arbitrary rescaling parameters are multipliers: only the given d, its shifts and powers, and translations have been used.

## 3. Upgrade to the full upper unitriangular group

Let U^k consist of the matrices I+A with A_{ij}=0 whenever j-i<k; U^p={I}. The graded layer U^k/U^{k+1} is the additive group of kth superdiagonals. Let H be the subgroup of the constant unitriangular matrices generated by the K(s,m,b); all elements of H are R-linear splitting automorphisms.

We proved H surjects onto U^1/U^2. Inductively assume H intersect U^{k-1} surjects onto U^{k-1}/U^k. For any 0<=i<i+k<p and any t in F choose g in H with first layer t E_{i,i+1}, and h in H intersect U^{k-1} with its leading layer E_{i+1,i+k}. Modulo the (k+1)st and higher superdiagonals the commutator ghg^{-1}h^{-1} equals I+t E_{i,i+k}: expanding in strictly upper triangular matrices gives [A,B]=AB-BA at the first possible gap, and the reverse matrix-unit product is zero. In particular it lies in H intersect U^k. Multiplying such commutators gives every kth layer. This proves the induction. Starting with any desired upper unitriangular matrix, match its successive layers by elements of H intersect U^k; after p-1 corrections the residual is I. Therefore H is the entire upper unitriangular group over F.

In particular, for every 1<=r<p and t in F the exact shear

    A_0 -> A_0 + t A_r;  A_i -> A_i for i>0

and its inverse preserve splitting. This is stronger than the field-detection conclusion.

## 4. Minimal separable irreducible obstruction

Suppose F is not separably closed. Choose a monic separable irreducible h of least degree d>1. Its nonzero derivative implies some A_r with 1<=r<p is nonzero. If F is infinite, choose x in F with A_r(x^p) nonzero (Frobenius is injective and a nonzero polynomial has finitely many roots). If F is finite, take h of degree two, which exists over every finite field. For p=2 its linear coefficient is nonzero, and for p>2 its X^2 coefficient is one. Thus in either case an appropriate A_r is a nonzero constant and any x works.

Take t=-h(x)/A_r(x^p). The shear sends h to g=h+t A_r(X^p), which has root x and unchanged degree d, since every monomial added is of strictly smaller degree than the corresponding X^r A_r monomial. It has no nonlinear irreducible factor with zero derivative: any such factor lies in R, and the inverse R-linear shear would make it divide h, impossible for a separable irreducible h. All irreducible factors of g have degree strictly less than d (because g has a root), and all nonlinear factors of nonzero derivative would be separable irreducibles contradicting minimality. So g splits. Its inverse shear sends it back to h, impossible. This proves the necessity in the main theorem, including finite F.

## 5. Higher p-power periods and zero entries

For an everywhere-nonzero multiplier gamma and a fixed residue s modulo p, the split input X^j(X^p-1) proves gamma_{j+p}/gamma_j in F^{*p} for every j>=0. Hence for all j the ratio gamma_{s+pj}/gamma_s has a unique pth root eta_j in F*. Apply gamma to X^s f(X)^p for any split f. The image is gamma_s X^s (T_eta f(X))^p. Since it splits, T_eta f splits. Therefore eta is itself a multiplier, without assuming F perfect or reciprocal preservation. If gamma has period p^e, eta has period p^{e-1} by injectivity of Frobenius. Induction on e proves that for nonseparably closed F each eta is constant (eta_0=1); thus gamma is p-periodic, and section 4 forces it constant. For imperfect separably closed F, Agent 20's classification gives gamma_{j+p}=lambda gamma_j; periodicity implies lambda^{p^{e-1}}=1, hence lambda=1. In algebraically closed F every sequence works, so no p-periodicity necessity there.

For the zero-support claim, let n=p^e, and let S be the nonempty support of gamma in Z/n. If S is proper, take the componentwise product of all shifts by s in S. Its support is the stabilizer H={r:S+r=S}: indeed r survives iff r+S is contained in S, equivalent to equality by finiteness. H is a proper subgroup of the cyclic p-group, hence the multiples of m=p^k for some 1<=k<=e. Denote the product multiplier by beta; beta_0 and beta_m are nonzero, beta_j=0 for 0<j<m. The split polynomial X^m-1 implies beta_m/beta_0 in F^{*m}. Since F is imperfect, choose a in F* outside F^p, hence outside F^m. Choose b so that the split polynomial (X-1)^{m-1}(X-b) has constant coefficient -a (take b=a, since m odd in odd characteristic, and the signs agree in characteristic two). Its degree is m and its leading coefficient one. Applying beta yields beta_m X^m-a beta_0. A root would imply a in F^m, contradiction. Thus a nonempty proper periodic support is impossible over any imperfect field. This argument makes no claim about zero-supported periodic sequences over perfect nonseparably closed fields.

## 6. Signed review of issue #4779's exact companion pins

**ACCEPT A20 classification, blob 265cb2d421b4daa5adc14a8359d014e0918d338f.** Independently checked: nonlinear irreducibles have derivative zero; residue projection of any multiple of h in R is still a multiple; a nonzero singleton residue component excludes any nonlinear factor. For zero support, a repeated occupied residue and a zero outside produce a split three-term input with nonsplit binomial image, using t outside F^p. If the zero is in that repeated residue and no other zero exists, any other residue has two occupied entries in the infinite case, and in the finite segment case the three distinct positions imply n>=2p. Thus sparsity follows. For all-nonzero input, the preimage of X^j(X^p-t)(X-1) must be nonsplit by one-way preservation. After removing X^j, the nonlinear irreducible divisor has degree p because p<=degree<=p+1<2p, and is X^p-u. Its remainder has degree <=1<p; comparing coefficients yields the equality of adjacent p-step ratios. X^p-1 tests membership of the common ratio in F^p. Scaling by r and the invertible R-linear periodic map prove sufficiency and reciprocal preservation. Finite n<p is vacuous recurrence; n=p has one ratio test; larger n use all quartets within the segment. Zero extension and periodic-geometric extension cover all finite cases, which can overlap. No omitted boundary case.

**ACCEPT Director residue-rescaling/extension/transform manuscript, blob cd8ffb2dcc5959c81d6c7e5d882463f0e425cddd.** Reconstructed minimal-degree separable argument and protection of derivative-zero factors; for infinite F the nonconstant rational function -B/A yields |F| bad parameters (each fiber bounded, excluding finitely many poles/zeros). For odd finite F discriminant 4a is nonsquare; for char two finite F>2 the Artin–Schreier image has size |F|/2, c^2 ab/(a+b)^2 ranges over F* when a,b distinct nonzero. The descent criterion is exactly common ratio in K intersect L^p, not just recurrence; any proper algebraic extension of separably closed K is purely inseparable and contains alpha outside K with alpha^p in K, which cannot belong to K^p. The unit Q5 transform retains the recurrence including k=0; delta_0=delta_1=0 impossible. Its nonempty periodic-geometric support is infinite, ruling out sparse branch; forbidden C set exact. Sparse Q5: shifts from residue p-1 vanish, each other shift and unshifted occupied index in the next residue can coexist only if identical; distinct indices cannot cancel. C=0 and gamma=0 handled. These are restricted companion statements, not unrestricted answers to Q2–Q5.

## 7. Formal and literature scope

The exact [Lean companion](../sims/PeriodicMultiplier15.lean), Git blob da2f90f13ed0e17c15c9249afd30fc21d3462cfd, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; seven named axiom reports, each only propext, Classical.choice, Quot.sound. It proves the weighted power-sum nonvanishing criterion by induction and elimination, the finite geometric-series inversion of a nilpotent additive perturbation on coordinate vectors, the first-layer scalar identity and the existence of the required root-shear coefficient. The field-specific cyclic operator, unitriangular filtration, and factorization arguments are complete mathematical prose, not claimed kernel checked. Independent review of the new theorem is requested.

Source checked: Craven–Csordas, Illinois J. Math. 21 (1977), 801–817, [PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf), §2 Prop. 2.2 (shifts/products), §4 finite-field classification, §5 Q1–Q5 pp.816–817. The wider Q4 and Q5 are as scoped in the reviewed manuscript. [Location of zeros II (1983)](https://math.hawaii.edu/~tom/mathfiles/locationII.pdf), Thm 5.2 uses *all* nonzero constant-coefficient rescalings to detect algebraic closedness, not one nonconstant Frobenius-periodic diagonal; Thm 5.5 proves generalized inverses over algebraic extensions of F_p, not the current arbitrary-field periodic obstruction. Bounded searches 2026-12-12 for multiplier sequences, periodic units, separably closed and positive characteristic recovered those sources and a 1996 survey, no exact matching theorem. No exhaustive novelty clearance. Primary PDF text inspected; screenshot tool returned inaccessible; no visual verification claimed. No original count change.

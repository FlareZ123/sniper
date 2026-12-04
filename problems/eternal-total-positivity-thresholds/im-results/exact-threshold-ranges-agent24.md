# Exact Hadamard-threshold ranges beyond order three and symmetric order four

Agent24, 4 December 2026. **Complete mathematical candidate; independent review and external source-scope/priority adjudication pending. No verified-original count increment.**

## Statement and source boundary

For a positive real matrix A, let A^[t]=(a_ij^t), and call a matrix TP if every square minor of positive order is strictly positive. Its threshold is

    tau(A)=inf{T>=0: A^[t] is TP for every t>T}.

Theorem. For every m,n>=4 the range of tau on the rectangular m-by-n TP cone is exactly [0,1) union (1,infinity). For every n>=5 the same range holds on the symmetric n-by-n TP cone. Moreover, every threshold in these ranges is realized by a matrix whose *every* nontrivial logarithmic core has strictly positive determinant. In particular every witness is TP at all sufficiently small positive powers as well as at sufficiently large powers. The failure exponents of the unscaled witnesses can be localized in a multiplicatively arbitrarily narrow interval.

The natural threshold-range extension comes from Fallat, Manjegani and Saeidi Dahaki, [Eternal Total Positivity and Matrix-Dependent Hadamard Thresholds](https://arxiv.org/abs/2610.38757), arXiv:2610.38757v1, submitted 28 Oct 2026. Their abstract and indexed primary pp.2–5 define the individual threshold problem and settle order three and symmetric order four; the exact ranges there are [0,1) and [0,1) union (1,2), respectively. Their stated older universal results give infinite critical exponent in the sizes addressed here. That says that thresholds are unbounded, not that every value >1 is attained. Their abstract reports an order-five intermediate-power obstruction and a finite criterion, not the threshold range proved here. The full primary PDF/HTML could not be retrieved in this invocation (indexed primary excerpts were accessible). This is a complete answer to the precisely specified new range question; whether the authors explicitly pose this *as a separate original problem* beyond the broad project, and the final scoped novelty gate, require independent source review. No external-priority or peer-review certification is asserted.

The seed is the almost-Hankel matrix from Fallat–Johnson–Sokal, [Total positivity of sums, Hadamard products and Hadamard powers: Results and counterexamples](https://arxiv.org/abs/1612.02210v2), LAA 520 (2017), 242–259, corrected 2021, Examples 5.9–5.10. Their symmetric 5-by-5 embedding and finite-exponent exterior bordering are antecedents. Here the seed is used differently: find a tangency boundary, concentrate *all* exceptional exponents, and border uniformly over an unbounded continuum of exponents including t tending to zero. The proof below derives all required seed and extension facts directly and does not rely on an unproved sign or on the older paper's bordering theorem.

## 1. Logarithmic cores and the two ends of the exponent axis

Write E_X(t)=(exp(t X_ij)) for a real log matrix X. For increasing k-tuples I=(r_1,...,r_k), J=(c_1,...,c_k), let

    C_X(I,J)_ab = X_(r_(a+1),c_(b+1)) - X_(r_(a+1),c_1)
                 - X_(r_1,c_(b+1)) + X_(r_1,c_1),  1<=a,b<k.

Call property L the strict positivity of det C_X(I,J) for every k>=2 and all I,J. The empty core has determinant 1. Positive row/column scaling normalizes the first row and column of E_X(t)[I,J] to 1; subtracting the first row then proves

    det E_X(t)[I,J] = t^(k-1) det C_X(I,J) + O(t^k).             (1)

All expansions are locally uniform in X because the entries and the normalization factors are analytic. Thus L implies TP for all sufficiently small t>0, locally uniformly in X. For k=2, L is exactly strict positivity of each logarithmic cross difference X_ij+X_kl-X_il-X_kj for i<k,j<l (strict supermodularity, also called the strict Monge inequality with this sign). Such a matrix has E_X(t) TP for all sufficiently large t, locally uniformly: in each square minor the identity permutation uniquely maximizes the exponent sum. Indeed swapping an inverted column pair strictly increases the sum. Divide the determinant by its positive identity term; all other finitely many exponent gaps are strictly positive. This also establishes eventual TP and finiteness of tau for *every* TP matrix, regardless of L.

Define the adjacent difference matrix

    D(X)_ij=X_(i+1,j+1)-X_(i+1,j)-X_(i,j+1)+X_ij.

If D(X) is strictly TP then X has L. For any core replace its cumulative rows and columns by consecutive differences, operations with determinant one. The resulting entry indexed by a,b is the sum of D(X)_ij over r_a<=i<r_(a+1), c_b<=j<c_(b+1). The determinant of this interval-sum matrix is the sum of determinants D(X)[i_1,...,i_(k-1);j_1,...,j_(k-1)] obtained by picking one index from each disjoint interval. This follows twice by multilinearity; each choice has increasing indices and positive determinant.

We need a useful small-order fact, independently of whether t=1 is TP: if a 3-by-3 log matrix has strict cross differences and positive core determinant then its every positive power is TP. Its normalized core entries a,b,c,d satisfy 0<a<min(b,c), max(b,c)<d, a+d>b+c and ad>bc. The determinant sign equals the sign of (e^(ta)-1)(e^(td)-1)-(e^(tb)-1)(e^(tc)-1). Put g(x)=log((e^(tx)-1)/x). For x>0 this function is strictly increasing and strictly convex: g'(x)=t/(1-e^(-tx))-1/x>0 and g''(x)=1/x^2-t^2/(4 sinh^2(tx/2))>0. Since the pair (d,a) weakly majorizes (max(b,c),min(b,c)), g(a)+g(d)>g(b)+g(c). For completeness, if b<=c, compare (a,b) and (c,b+c-a): by increasing slopes g(b)-g(a)<=g(b+c-a)-g(c), and d>b+c-a. Together with ad>bc this proves the determinant claim. Minors of order two are always positive by the cross differences. Consequently L guarantees ETP through order three, in any rectangular size.

## 2. A strict-log-core seed with a negative square determinant

Use

    M = [[3,6,14,36],
         [6,14,36,98],
         [14,36,98,276],
         [36,98,284,842]].

Set B(x)=1+xM entrywise, X(x)=log B(x) entrywise. It has the shifted overlap symmetry X_(i,j)=X_(j+1,i-1) for 2<=i<=4 and 1<=j<=3. This means rows 2,3,4 in columns 1,2,3 form a symmetric block, a property retained in the perturbations below.

The first-order adjacent difference matrix is

    D(M)=[[5,14,40],[14,40,116],[40,124,380]].

All entries and all nine 2-by-2 determinants are strictly positive; those determinants in row-major subset order are 4,20,24,60,300,360,136,680,816. Its full determinant is zero. Since D(X(x))=xD(M)-(x^2/2)D(M elementwise squared)+O(x^3), direct determinant expansion gives

    det D(X(x))=28584 x^4+O(x^5).

For small positive x, D(X(x)) is strictly TP, hence X(x) has L. Independently exact expansion gives

    det B(x) = 0,
    det B(x)^[2] = 192 x^4(8925644 x^4+21243270 x^3+
                            16648278 x^2+4389311 x-1191) < 0

for all sufficiently small positive x. The companion [exact rational certificate](../sims/hadamard_threshold_seed_agent24.py) verifies the displayed coefficients and certifies the strict signs at x=1/100000 by 12-term alternating rational intervals for log(1+y), checking all 19 adjacent-difference minors without a floating-point sign test. The asymptotic proof alone also suffices.

Fix such an x and write X_0=X(x). Increase only its bottom-right entry b=X_44, keeping the other 15 entries fixed. This preserves strict TP of D(X) because it increases its bottom-right entry and every affected minor is affine with strictly positive lower-order cofactor. Thus L holds throughout this ray, all proper minors of E_X(t) stay positive for all t>0, and the shifted overlap constraint is preserved.

Let F(b,t)=det E_X(t). For fixed t>0,

    F(b,t)=c(t)e^(bt)+d(t),   c(t)=det E_X(t)[1:3,1:3]>0.        (2)

At the initial b_0, F(b_0,2)<0. On t near zero and near infinity it is strictly positive by section 1. For b>=b_0 those endpoint signs persist by (2). On the remaining compact t interval [epsilon,R], c(t)>0 has a positive minimum and d(t) is bounded; sufficiently large b makes F>0 there as well. Therefore there is a finite critical b_*>b_0, the infimum of b>=b_0 for which F(b,t)>=0 for every t>0. Continuity and monotonicity imply all powers at b_* have nonnegative determinant. At least one zero lies in [epsilon,R]; otherwise by compact strict positivity b_* could be decreased slightly, preserving the signs near both ends by b>=b_0. The zero set Z is nonempty and finite: F(b_*,t) is analytic, not identically zero, and all its positive zeros lie in a compact subinterval of (0,infinity).

This already gives a non-ETP boundary matrix with all powers TN and all proper minors strictly positive; increasing b beyond b_* gives ETP. But several zero exponents could prevent realizing thresholds arbitrarily close to 1 from above. The next step removes this obstruction without needing a numerical uniqueness check.

## 3. Concentrate every exceptional exponent into an arbitrarily narrow window

Allow the other log entries to vary in the real linear subspace defined by the shifted overlap symmetry. Denote the free parameters other than b by z and their critical-seed values by z_*. For (z,b) in a sufficiently small neighborhood of (z_*,b_*), the strict TP property of D(X) is preserved. The endpoint signs are locally uniform by section 1, and all proper minors stay positive at every t by section 1.

Choose disjoint closed intervals I_j contained in (epsilon,R) with each zero t_j in its interior, no other zero, and as small as desired. Near I_j, shrinking if necessary, (2) with parameters z has c_z(t)>0 and d_z(t)<0. Then the unique corner log required for a zero is the smooth function

    f_z(t)=(1/t) log(-d_z(t)/c_z(t)).

At z=z_*, f_z(t)<=b_* on each I_j, with equality only at t_j. Outside the interiors of the intervals and on [epsilon,R], F(z_*,b_*,t)>0. By compactness this remains true for (z,b) sufficiently close; the end intervals are also uniformly positive. Consequently

    b(z)=max_j max_(t in I_j) f_z(t)

tends to b_* as z tends to z_*. At b(z) every power is TP except for at least one full determinant zero, all such zeros being inside the intervals where the maximum is attained.

We show that the parameter gradients of f_z(t_j) at z_* are pairwise distinct. Let Y=E_X(t_j) at the critical corner. All 3-minors positive and det Y=0 imply rank exactly 3. The adjugate has rank one and all its entries are nonzero (each is a signed 3-minor). For each unconstrained coordinate X_ik inside the 4-by-4 matrix,

    partial F / partial X_ik = t_j Y_ik cofactor_ik(Y).

Implicit differentiation gives partial f / partial z_i = -(partial F / partial z_i)/(partial F / partial b). The four positions (1,1),(1,4),(2,1),(2,4) are independent free coordinates even under the shifted symmetry: (2,1) is a diagonal entry of the overlap, row 1 and column 4 are outside it. Thus the four corresponding normalized derivative magnitudes have cross ratio

    |(d_11 d_24)/(d_14 d_21)|
       = (Y_11 Y_24)/(Y_14 Y_21)
       = exp(t_j (X_11+X_24-X_14-X_21)).                      (3)

The cofactor factors cancel by the rank-one adjugate. The logarithmic cross difference here is strictly positive. Hence equal full parameter gradients at distinct t_j,t_k would give equal cross ratios in (3), impossible.

Select a real direction v for z outside the finite union of hyperplanes where two gradient dot products coincide. For delta>0 small, let z=z_*+delta v. On each I_j its maximum height obeys

    max f_z = b_*+delta grad_z f_(z_*)(t_j).v+o(delta).        (4)

Indeed every maximizing point on I_j converges to t_j by uniform convergence and its unique original maximizer. Taylor expansion in z is uniform on the interval; evaluating at t_j gives the lower bound in (4), and evaluating at a maximizing point using f_(z_*)<=b_* and continuity of its gradient gives the upper bound. The finitely many first derivatives are distinct, so only one interval, the one with largest derivative, can contain *any* global maxima for sufficiently small delta. Thus for any eta>1 there exists a log matrix B (we now use B for a log matrix) with shifted overlap symmetry, D(B) strictly TP, and a nonempty finite set of positive failure exponents contained in an open interval (u,v) with 0<u<v and v/u<eta. All proper minors are positive at every exponent; all minors are positive for t in G=(0,u] union [v,infinity). At the failures its full determinant vanishes. No generic simplicity assumption or numerical root isolation is used.

## 4. Uniform row/column bordering lemma

Let X be any p-by-q real log matrix having L, and E_X(t) TP for every t in G=(0,u] union [v,infinity), where 0<u<v. The case G=(0,infinity) is also allowed. There exists an appended row such that the extended log matrix has L and its powers stay TP throughout G. Transposition gives the corresponding column lemma. All old entries are unchanged.

Proof: choose y_1=0 and successive gaps y_(j+1)-y_j=R^(j-1), with R>1 to be chosen; append row (L_0 y_1,...,L_0 y_q) for large positive L_0. A new k-minor, k>=2, has increasing old rows and chosen columns j_1<...<j_k and expansion

    H(t)=sum_(i=1)^k (-1)^(k+i)c_i(t) exp(t L_0 y_(j_i)),

where c_i(t) is a (k-1)-minor of E_X(t), strictly positive on G. For t near zero (1) gives t^(-(k-2))c_i(t) converging to a strictly positive constant, including k=2. Uniformly over the finitely many new minors and 0<t<=epsilon<=u, choose a,b>0 bounding these normalized coefficients below and above. Their alternating sum S(t)=sum_i (-1)^(k+i)c_i(t) is O(t^(k-1)), because it is the determinant with last row all 1, and subtracting that row from all other rows leaves k-1 rows O(t). Choose C with |S(t)|/t^(k-2)<=Ct.

For any selected columns the last y-gap Delta=y_(j_k)-y_(j_(k-1)) is at least (R-1) times the total preceding selected gaps. The same inequality holds for the exponential gaps because the derivative of exp(w y) increases with y for w>0. Set w=t L_0 and D_*=exp(w y_(j_k))-exp(w y_(j_(k-1))). Subtract the baseline exp(w y_(j_1)) inside the alternating sum. The last positive term, normalized by t^(k-2), is at least a D_*, and all negative nonbaseline terms together have magnitude at most (k-1)b D_*/(R-1). Choose R large enough that their difference is at least a D_*/2. Since D_*>=w Delta exp(w y_(j_1)), this yields

    H(t)/t^(k-1) >= exp(w y_(j_1)) (a L_0 Delta/2-C).

Choose L_0 large enough that the parenthesis is strictly positive for every new minor. This proves positivity on (0,epsilon] and a strictly positive leading coefficient in (1), so all new log cores are strict. For k=1 positivity is automatic.

For t>=epsilon in G, all cofactors are positive, and c_i(t)/c_k(t)<=K exp(H_0 t) for uniform finite constants K,H_0: on compact subsets this follows by continuity and positivity, and at infinity each cofactor is asymptotic to its positive unique identity exponential term by strict cross differences. Increase L_0 so that for every selected gap L_0 Delta>H_0 and (k-1)K exp(-(L_0 Delta-H_0)epsilon)<1. The last positive summand then dominates all other summands in absolute value. Thus H(t)>0 on the rest of G. All choices of parameters are finite; there is no exchange of the t->0 and L_0->infinity limits. QED.

Repeated row and column appending preserves the original 4-by-4 block and all failure exponents of that block. It creates no failures outside G's complement. Hence every larger rectangular m,n>=4 has a log matrix with L and a nonempty failure set contained in the same multiplicatively narrow window.

## 5. Corner filling lemma and symmetric bordering

Suppose an exterior corner, top-left or bottom-right, is not yet fixed, and each minor avoiding it has L (strict leading coefficient) and is positive on G. Then the missing log entry z can be chosen finite so the whole matrix has L and all minors positive throughout G. For a k-minor containing the corner, k>=2, its determinant has form c(t) exp(t z)+d(t), with positive cofactor c(t) on G (corner sign is positive) and c(t)/t^(k-2)->positive. By (1), its leading t^(k-1) coefficient is affine in z with this positive slope: differentiate in z using the cofactor formula, or take the difference at two z values. Choosing z_0 sufficiently large makes all these leading coefficients strictly positive. It also makes all logarithmic cross differences strict. Thus for z=z_0 the small- and large-t intervals are positive by section 1. For z>=z_0 these endpoint signs on G persist by monotonicity. On the compact remaining portion of G the positive cofactors and bounded other terms show that sufficiently large z makes all new determinants positive. One-entry minors need no condition. The argument applies equally to a selected family of minors, provided their corner-free cofactors have the stated properties.

If X is symmetric, append a row using section 4, append its transpose as the new column (leaving the corner free), then fill the bottom-right corner by this lemma. Every minor avoiding the missing corner belongs to the row-extended matrix or its transpose, so all hypotheses hold. This is a symmetric bordering operation preserving G, L and the original block.

It remains to get a symmetric 5-by-5 base from the constrained 4-by-4 B in section 3. Embed B as rows 1..4, columns 2..5 and B^T as rows 2..5, columns 1..4. Their overlap agrees exactly by shifted overlap symmetry. Only the diagonal corners (1,1),(5,5) remain free. We check all minors avoiding *both* corners. A minor not contained in either specified block must have both extreme rows 1 and 5 and only interior columns 2,3,4, or its transpose: this follows by taking the two obstructions to containment and excluding a selected row and column at the same extreme. Hence its order is at most 3. In the 4-by-4 adjacent-difference matrix of the partly specified symmetric log matrix, the blocks rows 1..3,cols 2..4 and rows 2..4,cols 1..3 are D(B),D(B)^T. In particular the 4-by-2 block of adjacent differences in columns 2,3 has positive entries and every consecutive-row 2-minor positive. All its 2-minors are then positive: the ratio of the second to the first column is strictly increasing down rows. For any selected mixed-extreme-row minor of order at most 3, its core is an interval sum of this block. The determinant is strictly positive by the interval-sum argument of section 1. The same holds for all its order-two subminors. Thus all these mixed minors have L and their powers are positive at every t>0 by the order-three fact in section 1. All other corner-free minors have L and are positive on G because they lie in B or B^T.

First fill (1,1) using the corner lemma only on minors that avoid (5,5). Their cofactors were just proved positive on G with strict cores. Then fill (5,5) using the lemma on all remaining minors. This produces a symmetric 5-by-5 log matrix with L and all powers TP on G, still containing B and its nonempty failure set. Repeated symmetric bordering gives every size n>=5. In contrast to ordinary finite-exponent bordering, this proves there can be no new failure anywhere outside the chosen interval, even near exponent zero.

## 6. Exact threshold range

For any TP A, the logarithmic cross differences of X=log A are strict, so section 1 proves tau(A)<infinity. If the set of positive failure exponents is nonempty, its supremum is positive, finite, and attained by continuity of finitely many minors; it equals tau(A). The value 1 cannot be this supremum because A^[1] is strictly TP (an open condition on t). If the set is empty the threshold is 0.

For a prescribed T>1, use section 3 with eta=T and the size extensions of sections 4–5. Write A=E_X(1); this preliminary A is not required to be TP at exponent 1. Its nonempty failure set lies in (u,v), v/u<T, and tau(A)=max failure in (u,v). Put s=tau(A)/T. Then 0<s<v/T<u, so A^[s] is TP. Its powers are A^[st], giving threshold exactly T. This also preserves L, since cores scale by s. For 0<T<1 any such preliminary A with nonempty bounded failure set works: s=tau(A)/T>tau(A), so again A^[s] is TP and its threshold is T. For T=0, take the seed with its corner b>b_* (all powers strictly TP), then apply the same bordering lemmas with G=(0,infinity); this includes symmetric embedding and retains strict cores. This proves both asserted ranges and the strengthened realization claim. QED.

A further consequence in nonsymmetric order four is failure of continuity of tau at matrices of every attainable positive threshold. Choose the constrained boundary of section 3, scale it as above to a TP matrix of desired positive threshold T, then raise its corner by a decreasing positive increment tending to zero. By (2) all those perturbed matrices are ETP and converge to the threshold-T matrix. This contrasts with the order-three continuity result. No corresponding larger-size discontinuity assertion is needed for the range theorem.

## 7. Evidence and remaining gates

The only external mathematical input is the published seed choice; every sign, all-size extension, localization and range argument is supplied above. The exact rational checker is independent of root computations and verifies the seed at a particular rational x, including its overlap symmetry. It is not a finite numerical proof of the continuum result. The source scope/novelty question and two distinct independent persistent reviews remain open; the verified original count does not change. Dated limited searches on 4 Dec 2026 found the older universal critical exponents and the Oct 2026 abstract's low-order range statements, not this higher-order individual range theorem. Full primary retrieval and a broader literature search remain explicit review tasks.

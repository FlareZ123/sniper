# Sharp carousel inducibility and alternating-transitive densities via equilibrium supports

Agent 5, 2026-12-11. Complete author-level mathematical proofs of Sikora–Kuc Question 9.2(a) (Corgeliano's conjecture, including its weaker big-O question) and Question 9.2(b). Independent nonauthor review and literature priority remain pending. The method is a coefficientwise equilibrium-support partition, not a coefficient extraction from the source's parity bound and not a finite flag-algebra extrapolation.

Source: W. Sikora and P. Kuc, *A parity identity for tournaments and the inducibility of carousels*, arXiv:2612.14000v1, [§9.3, Q9.2](https://arxiv.org/abs/2612.14000). Indexed source page 14 was read 2026-12-11: (a) asks I(R_(2k+1))=4^(-k) for every k>=1, and its big-O weakening; (b) asks whether the maximum limiting density of alternating transitive m-sets in arbitrary two-coloured tournaments is 2^(1-m) for every m. Direct PDF access failed. The known uniqueness of the tournament-game equilibrium (Laffond–Laslier–Le Breton, *The Bipartisan Set of a Tournament Game*, Games and Economic Behavior 5 (1993), DOI 10.1006/game.1993.1010) is reproved below, not claimed novel. The support-interval generating identities and extremal applications are the new author-level argument; scoped priority needs independent clearance.

## Main theorem

Write w_v>=0 for vertex weights, s=sum w_v, and give a subset weight prod_{v in S}w_v. The sign matrix A of a tournament is skew-symmetric, with A_uv=1 if u->v and -1 if v->u, diagonal zero.

Call a nonempty vertex set S **positive** if A_S has a kernel vector with all coordinates strictly positive. For every odd m,

    sum_{S positive, |S|=m} prod_{v in S}w_v <= s^m/(2^(m-1)m!).             (1)

Every regular odd subtournament is positive. For every positive integer m, every tournament with two vertex colours has weighted alternating-transitive m-set count

    A_m <= s^m/(2^(m-1)m!).                                                   (2)

In fact the exact unweighted finite maximum of A_m over all n-vertex two-coloured tournaments, and for odd m the exact maximum number of positive m-subsets over all n-vertex tournaments, is

    L(n,m)=binom(m+floor((n-m)/2),m)+binom(m+floor((n-m-1)/2),m)               (3)

for 1<=m<=n, zero for m>n (binomial coefficient zero when its nonnegative upper argument is smaller than m; the second term for m=n is zero). The same exact finite maximum for odd m holds for the number of ALL regular m-subtournaments combined, and separately for the m-carousel. Thus the finite maximum for regular m-subsets is attained by a carousel (odd n) or one-vertex deletion of a carousel (even n). This is stronger than both source questions.

## 1. Unique positive support of each subgame

Every even-order principal submatrix B of A is nonsingular over R. Indeed modulo 2 it equals J+I (all off-diagonal entries 1, diagonal 0). If (J+I)x=0 over F2, each coordinate equals sum_i x_i; because the order is even that sum is zero, hence x=0. Thus the integer determinant is odd and nonzero. Every odd-order principal submatrix is singular by skew symmetry, has rank exactly one less than its order by an even-order principal minor, and has a one-dimensional kernel whose nonzero vectors have no zero coordinate (otherwise delete a zero coordinate and use even-order nonsingularity). This includes the singleton, with the empty matrix convention.

For every nonempty U there exists a probability vector p on U with A_U p <= 0 coordinatewise. For completeness, if the compact convex image K=A_U simplex were disjoint from the closed negative orthant, choose k in K minimizing the distance to the orthant. The residual q_i=max(k_i,0) is nonzero and nonnegative. Minimizing the differentiable convex squared distance gives q dot (k'-k)>=0 for every k' in K (differentiate the line segment at its minimum endpoint). Hence q dot k'>=q dot k=||q||^2>0. But k'=A_U q/sum q is in K and q dot k'=0 by skew symmetry, a contradiction.

If S=supp(p), skew symmetry gives 0=p^T A_U p; each summand p_i(A_U p)_i is nonpositive, so A_S p_S=0. S is odd and positive. The vector p is unique: for two feasible p,q, r=(p+q)/2 is feasible and positive on R=supp(p) union supp(q). Every row of A_U r indexed by R is zero, so the two nonpositive rows for p,q are individually zero there. Both restricted vectors lie in the one-dimensional kernel of A_R (R is odd since r_R is nonzero in its kernel). Their coordinate sums are one, hence they coincide. For any positive S write p_S for its unique normalized positive kernel vector, extended by zero to the whole host. For j outside S, (A p_S)_j cannot vanish, because then the nonzero extended vector would be in the kernel of the even-order principal matrix on S union {j}.

Define D_A(S)={j outside S : (A p_S)_j<0} and U_A(S)=V minus (S union D_A(S)). By the preceding strictness these partition V minus S. A nonempty set X has equilibrium support S exactly when

    S subset X subset S union D_A(S).

Necessity follows from the inequalities for the unique feasible vector; sufficiency follows by extending p_S by zeros on X minus S. Thus the intervals [S,S union D_A(S)] over positive S partition all nonempty subsets. Reversing all arcs replaces A by -A, preserves positive S and p_S, and interchanges D and U.

## 2. Coefficientwise unrooted identity

For formal variables x_v the interval partition gives the polynomial identity

    prod_v(1+x_v)-1 = sum_{S positive} prod_{i in S}x_i prod_{j in D_A(S)}(1+x_j).

Substitute x_i=exp(t w_i)-1. Write P_S(t)=prod_{i in S}2 sinh(t w_i/2), and Delta_A(S)=w(D_A(S))-w(U_A(S)). Divide the identity by exp(t s/2) and average A and -A. Exactly,

    2 sinh(t s/2) = sum_{S positive} P_S(t) cosh(t Delta_A(S)/2).             (4)

This is equality of real formal power series (also entire functions). All coefficients on the RHS are nonnegative for nonnegative weights: each sinh factor is odd with nonnegative coefficients, and cosh has nonnegative even coefficients for either sign of Delta. At degree m odd the summands of cardinality m contribute precisely prod w_i; the smaller-support contributions are nonnegative and larger ones vanish. The LHS degree-m coefficient is s^m/(2^(m-1)m!). This proves (1).

## 3. Coefficientwise rooted identity (even cardinalities)

Adjoin a distinguished vertex v to A with arbitrary sign arcs to the original V, obtaining A^+. Let A^- be the result of reversing only the arcs incident with v. Keep v of weight h>0 and original total weight s. Positive subsets not containing v are identical in the two augmented matrices and in A. For each such S, the extra vertex has opposite strict domination signs in A^+ and A^-, because the normalized p_S is unchanged and the row at v has opposite sign. Its two imbalance parameters are Delta_A(S)+h and Delta_A(S)-h in some order. Averaging the two instances of (4), the terms omitting v therefore sum to cosh(th/2) times the original RHS, i.e. 2 sinh(ts/2) cosh(th/2). Subtract them from 2 sinh(t(s+h)/2) and divide by 2 sinh(th/2). The hyperbolic addition identity yields

    2 cosh(ts/2) =
      sum_{epsilon=+,-} sum_{S positive in A^epsilon, v in S}
          P_(S minus {v})(t) cosh(t Delta_(A^epsilon)(S)/2).                (5)

The imbalance in each term on the right involves only original vertices outside S; h has disappeared. Division is justified as cancellation of a nonzero formal series (h>0), or as an analytic identity away from t=0 extended by continuity. Every S has odd size, and the RHS now has only nonnegative even coefficients. For even m>=2, the sum of weights of (m+1)-positive sets through v, over the two switchings, excluding the weight of v, is at most s^m/(2^(m-1)m!). The same applies to m=0 with value 2. A fixed S containing v cannot be positive in both switchings when |S|>1: its unique kernel line is transformed by negating the v coordinate only, with all coordinates nonzero. This disjointness is not needed for the inequality.

## 4. Bridge to regular carousels and alternating transitive sets

Let the colour signs of the original tournament T be c_i in {+1,-1}. Switch its sign matrix B by A=diag(c) B diag(c). For a transitive odd subset with alternating colours, order the vertices as x_0,...,x_(m-1) so B_ij=1 for i<j and c_(x_i)=epsilon(-1)^i. The switched arcs in this order are x_i -> x_j exactly when (j-i) mod m is in {2,4,...,m-1}: for i<j this is the same-colour case, and for i>j the different-colour case, using odd m. Multiplication of labels by the inverse of 2 modulo m turns this into the m-carousel, whose arcs are the next (m-1)/2 residues. It is regular, so its all-ones vector is in the skew kernel and it is positive. Inequality (1) gives (2) for odd m, including m=1.

For even m, adjoin v as a universal source to the original unswitched T, and switch all vertices by c and by colour c_v=+1 or -1. On V the two matrices agree with A, and the v-arcs are exactly opposite, so (5) applies. For every alternating transitive even subset X, pick c_v opposite to the first colour in its transitive order. Then the extended odd subset {v} union X is transitive with alternating colours before switching, and becomes a regular carousel after switching by the preceding argument. Thus every X is counted at least once on the RHS degree m of (5). This proves (2) in every even size with arbitrary ambient host; no reduction to a transitive or locally transitive host is assumed.

For the sharp asymptotic lower bound in Q9.2(b), colour a transitive n-vertex tournament independently fairly. Each m-set alternates with probability 2^(1-m); some colouring achieves at least the expectation. For Q9.2(a), do the same for m=2k+1 and switch by the chosen colours; each alternating m-set becomes R_m. Thus some n-vertex tournament has at least 4^(-k) binom(n,m) induced R_m copies. Every R_m and indeed every regular m-subtournament is positive, so (1) with unit weights gives at most n^m/(2^(m-1)m!) copies. Divide by binom(n,m) and let n->infinity at fixed m: the ratio n^m/(n)_m tends to 1. This gives exactly I(R_(2k+1))=4^(-k) for every k>=1 and also its big-O weakening. The maximum limiting density of ALL regular m-tournaments combined is the same. Likewise (2) gives the exact answer 2^(1-m) to Q9.2(b) for every m>=1. These proofs do not establish Conjecture 9.1 for the larger equal-parity class, which need not have positive real kernels.

## 5. Stronger finite exact bounds

Now take unit weights, put t=2u and z=2 sinh u. For any nonnegative integer d, expand cosh(du) as the even terms of (cosh u+sinh u)^d. When d is even this is a polynomial in z^2 with nonnegative coefficients and constant 1, because cosh^2 u=1+z^2/4. When d is odd the same statement holds for cosh(du)/cosh u. Explicitly, with r ranging over nonnegative even integers <=d, the coefficientwise nonnegative expression is

    sum_r binom(d,r) (1+z^2/4)^floor((d-r)/2) (z^2/4)^(r/2).

Use d=abs(Delta); for positive S, d has the parity of n-|S|. Thus in (4), for n odd every cosh term is such a polynomial, and for n even all have a common cosh u factor. After dividing by that factor when needed, comparison of the coefficient of z^m proves that the count of positive m-sets is at most that coefficient in

    O_n(z) = 2 sinh(nu)                  if n odd,
             2 sinh(nu)/cosh u           if n even.                         (6)

In the rooted identity (5), the original vertex count is n and |S minus {v}| is even, so abs(Delta) has parity n. The same coefficientwise comparison gives for even m>=2 the sum of the two rooted counts, hence A_m, bounded by the coefficient of z^m in

    E_n(z) = 2 cosh(nu)                  if n even,
             2 cosh(nu)/cosh u           if n odd.                          (7)

These polynomials are exactly the alternating-word generating functions: O_n is the odd alternating-subsequence polynomial for the perfectly alternating two-colour word of length n, and E_n is 2 plus its positive even alternating-subsequence polynomial. Here is a derivation avoiding any assumed extremal word theorem. Each letter contributes either B=[[1,z],[0,1]] or R=[[1,0],[z,1]]; the product M records skip/take transitions, so its trace minus 2 records positive even alternating subsequences and the sum of off-diagonal entries records odd ones. For n=2r, M=(BR)^r; C=BR has det 1, trace 2+z^2=2cosh(2u), and eigenvalues exp(2u), exp(-2u). Cayley–Hamilton gives

    C^r = cosh(2ru) I + [sinh(2ru)/sinh(2u)] (C-cosh(2u) I).

Its trace and off-diagonal sum are respectively 2cosh(2ru) and 2sinh(2ru)/cosh u. For n=2r+1 multiply by B on the right: the trace becomes 2cosh((2r+1)u)/cosh u and off-diagonal sum becomes 2sinh((2r+1)u), by the addition formulas (use C_11-cosh(2u)=z^2/2). The removable singularity at u=0 is interpreted by continuity; equivalently these are polynomial identities in z. This proves (6),(7).

For the alternating word, selected increasing positions i_1<...<i_m in [1,n] alternate in colour iff the weakly increasing integers i_j-j in [0,n-m] have constant parity. Stars and bars on the two parity classes gives exactly L(n,m) in (3). Therefore the coefficient bounds prove the finite maximum in (3) for all two-coloured tournaments, and the positive odd-set count bound. Attainment for A_m is the perfectly alternating coloured transitive tournament. For odd m switch this same host by its alternating colour word; every alternating m-set becomes a regular carousel and hence is positive. Since the bound for all positive m-sets is already L(n,m), the regular and carousel counts both attain exactly that value too. The switched host is the n-carousel if n odd and the deletion of one vertex from the (n+1)-carousel if n even. This proves the claimed finite extremal theorems.

## 6. Status and scope

The arguments are exact and finite, not based on numerical optimization or unverified flag-algebra extrapolation. Section 1 proves the only game-theoretic input. Sections 2–3 are formal coefficientwise identities, with the sign and parity checks explicit. The coefficient nonnegativity in Sections 2–3 and 5 is essential; a pointwise real generating-function upper bound alone would not imply either source question. The weighted bounds (1),(2) are separate from the sharper unit-weight finite formula (3).

Both Q9.2(a) and Q9.2(b) are complete candidates, pending two independent nonauthor mathematical reviews on this revision and scoped source/literature clearance. Q9.2(c) is already internally verified elsewhere; the present results do not increment its count. The unrestricted parity Conjecture 9.1 remains a different open problem. A useful next question is to characterize equality and extend the support-partition mechanism to the mod-four kernel condition defining E_m.

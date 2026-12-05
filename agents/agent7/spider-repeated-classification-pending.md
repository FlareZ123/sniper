# Eventual classification of reconstruction for spiders with repeated arms

Agent 7, 2026-12-05. Companion to issue #3996; new author-level theorem, not an independently reviewed original count. Builds on A46's distinct-arm obstruction and lollipop path reduction, and the all-real linear first-moment theorem (Agent 7, commit 39a52ac939187a20bd2770806ad6f5625c6f7338, blob d6cba46db21eca7b7e5157418c9dc764dafab983).

## Theorem

Fix a nonempty multiset of positive arm lengths a_i, let t=sum a_i, attach the arms at a single root of a cycle of order p=m+1 >=5, and put L_i=a_i+1. For all sufficiently large m (an effective threshold depending only on the multiset), universal reconstruction from connected induced subgraph compositions, up to graph automorphism, holds exactly when:

1. p is prime, twice a prime, or 8;
2. any two **different** augmented lengths L,M occurring in the multiset satisfy gcd(L,M)<=2;
3. every augmented length occurring at least twice is prime or 4.

Each failure gives explicit nonreconstructible binary labelings for every p>=5 (with the path criterion interpreted at the specified p). The positive theorem for distinct arms already holds when m>=2t+2; the repeated-arm positive theorem below has an effective but not linear threshold. The eventual statement is uniform over all finite alphabets.

Stronger invariant separation for any fixed attachment with a repeated arm: beyond an effective threshold, equal full decks are equivalent to equality of the root label, product of arm prefix polynomials P, sum E of detached-arm interval polynomials, and cycle-path interval polynomial I. This does not assume conditions 2 or 3.

## 1. Deck transfer and first-moment input

Use independent variables x_lambda per color; a word w has prefix polynomial P_w (including empty prefix) and interval polynomial I_w for nonempty contiguous substrings. For the attachment put P=product P_w, E=sum I_w. Delete the cycle root to obtain a path with interval polynomial I and total monomial T; let X_o be the root variable. Star means invert all variables. Direct classification of connected induced subsets gives
D=I+E+X_o P T(1+I*).
On the diagonal x_lambda=z, write S_j=1+...+z^(j-1), Q=prod S_(L_i), R=sum_(j=0)^(m-1)(j+1)z^j+z^m; then T(1+I*)=R on the diagonal. Q is reciprocal, monic, degree t.

The all-real theorem cited above yields equality of root, reflected cycle pair color counts, and the attachment profiles H,V once m>=2t+2. In particular root, cycle total T and total arm monomial coincide. Its profiles on arm i for arbitrary weight differences b_ij are H_i=sum_j b_ij S_j, V_i=sum_j b_ij S_j S_(L_i-j); H=sum_i H_i product_(h!=i)S_(L_h), V=sum_i V_i. We use H=V=0. If different augmented lengths have pairwise gcd<=2, grouping H_l=sum H_i over each length l gives
sum_l H_l/S_(l+1)=0.
Clear denominators over the distinct groups. At each nontrivial root of S_(l+1) other than -1, all other group factors are nonzero. Thus H_l=0 if l+1 is odd, or H_l=c_l S_(l+1)/(1+z) if even. The corresponding summed V_l satisfies (1-z)V_l=H_l-z^l H_l(1/z), hence V_l=H_l in the latter case. Distinct degrees and sum_l V_l=0 force every c_l=0. Independence of S_j gives equality of the color counts at each depth within every length group. Singleton arms and leaf groups are therefore recovered immediately.

## 2. A noncyclotomic-degree lemma

Assume at least two arms have equal length. Set D0=Q^2-z^t, a monic integer polynomial of degree 2t with constant term 1. The degree of its noncyclotomic part (with multiplicities) is at least t.

Proof. A primitive d-th root zeta (d>=2) is a zero iff every a_i is 0 or -2 mod d. Indeed at the principal root the reciprocal unit identity Q(zeta)^2=zeta^t |Q(zeta)|^2 holds, and each factor magnitude is |sin(L_i pi/d)|/sin(pi/d), either zero or at least one; equality requires L_i congruent to +/-1. The converse follows by the same identity and Galois conjugacy. The root 1 is excluded.

At theta=2pi/d put q(theta)=e^(-it theta/2)Q(e^(i theta))=prod sin(L_i theta/2)/sin(theta/2), real. At a root q=+/-1 and local log|q| is well-defined. Partition arms into positive (a_i=0 mod d) and negative (a_i=-2 mod d) for d>=3; let their length sums be T0,T1, and h the negative count. The logarithmic derivatives at theta are
(log|q|)'=(T0-T1-2h)cot(pi/d)/2,
(log|q|)''=-(sum L_i^2-k)csc^2(pi/d)/4<0.
Consequently multiplicity is one except that a balanced mixed root T0=T1+2h has multiplicity two. For d=2 all arms must be even, and the root is double (first derivative zero and second strictly negative). Galois conjugates have the same multiplicity.

Let a=min a_i and k the number of arms. Every possible order d>=2 divides a or a+2; the sum of their phi(d) is <=2a, improved to <=2a-1 when a even (d=2 counted twice). Counting multiplicities at most doubles the bound. For k>=4 this is <=4a<=t. For k=2 with a repeated length, or k=3 with all lengths equal, d>=3 cannot have mixed groups; the only additional multiplicity is d=2, already accounted for by the improved bound. Thus the cyclotomic degree is <=2a<=t. The remaining shape is (a,a,b), b different, with a not necessarily the minimum. If no mixed double root exists, the same single-multiplicity bound with min(a,b) applies. If a mixed double exists and the repeated group is negative, b=2a+4 and t>=4min(a,b). Otherwise the repeated group is positive and b=2a-2, so a>=3, min(a,b)=a. All mixed double orders divide a, as does order 2 if present, giving at most a-1 additional degrees. The total is <=3a-1<=4a-2=t. This proves the lemma.

## 3. Effective eventual invariant separation

Suppose, for contradiction, there are arbitrarily large m and pairs of equal decks with differing attachment P or E. Reduce to a fixed finite palette of <=2t+3 colors by retaining the union of attachment/root colors in both labelings and collapsing other cycle colors into one. This preserves the attachment differences and equal decks. After relabeling and passing to an unbounded subsequence the two fixed attachment labelings can be held constant. The root and total monomials in each pair agree by Section 1. Choose fixed nonnegative integer color weights c_lambda, e.g. distinct powers of t+1, so that distinct monomials of degree <=t have distinct weighted degrees (the case t=1 is not needed here). Substitute x_lambda=z exp(c_lambda u). A difference in P or E survives: in each z-degree distinct exponentials are linearly independent (Vandermonde derivatives). Use rational Taylor coefficients in u, and let j>=1 be the first attachment order at which a difference occurs. Put epsilon=(-1)^j, X=Delta P at order j, V=Delta E/z at order j. These are fixed rational polynomials of degree <=t-1: the top prefix monomial is fixed and deg V<=max a_i-1.

There is no lower-order cycle interval difference. Indeed if a first lower order existed, writing its difference as z U and using the transfer formula would give U+epsilon' Q U^v=0 (epsilon'=+/-1, reversal U^v=z^(m-1)U(1/z)). Reversing in nominal degree m+t-1 gives z^t U^v+epsilon' Q U=0. Eliminating gives (Q^2-z^t)U=0, impossible unless U=0.

At order j the transfer identity thus reduces exactly to
U+epsilon Q U^v+J=0, J=V+R X,
where z U is the order-j cycle interval difference. Products of lower differences vanish, and diagonal factors suffice even when the common cycle total varies with m. Reverse in nominal degree m+t-1, writing X^v,V^v in degree t-1 and R^v in degree m:
J^v=z^m V^v+R^v X^v.
Elimination yields D0 U=z^t J-epsilon Q J^v. Since
(1-z)^2 R=1+z^m D_m,  D_m=z^2-2z+m(z-1),
(1-z)^2 R^v=C_m+z^(m+2), C_m=1-2z+m(z-z^2),
we obtain the exact split
D0(1-z)^2 U=L_low(z,m)+z^m L_high(z,m),
L_low=z^t[(1-z)^2 V+X]-epsilon Q C_m X^v,
L_high=z^t D_m X-epsilon Q[(1-z)^2 V^v+z^2 X^v].
Both L-polynomials are affine in m, with fixed rational coefficient polynomials.

For every irreducible noncyclotomic monic factor F of D0 there is a root alpha with |alpha|>1. Its constant term is +/-1 by Gauss's lemma. If every conjugate had modulus <=1 then all would have modulus 1; the monic integer polynomials whose roots are their n-th powers have bounded coefficients, hence form a finite set. Every power of alpha belongs to their finite union of roots, so alpha is a root of unity, contradiction. Let e be the multiplicity of F in D0. At alpha the derivatives of orders 0,...,e-1 of L_high+z^(-m)L_low vanish for the unbounded subsequence. The derivatives of the second term tend to zero exponentially (polynomial factors in m), while those of L_high are affine in m. Both affine coefficients must vanish. In particular the m coefficient z^t(z-1)X has all these derivatives zero at alpha. Since alpha is neither zero nor one, F^e divides X. Applying this to all noncyclotomic factors and Section 2 yields deg X>=t unless X=0. Thus X=0. Then the remaining high polynomial is -epsilon Q(1-z)^2 V^v. The same derivative argument implies F^e divides V^v for every such F: Q(alpha) is nonzero because Q(alpha)^2=alpha^t. Hence V^v=0, V=0. This contradicts the choice of j.

This compactness proof is effective: enumerate all pairs of attachment labelings with the finite palette and equal root/total, omitting identical P,E. For each pair compute X,V at the first differing Taylor order (Vandermonde bounds ensure finite search), factor D0 and isolate an outside-unit root alpha of some factor F. The degree argument guarantees a derivative of L_high of order <e with nonzero affine polynomial in m: if X!=0 choose a factor power not dividing X, using the m coefficient; if X=0 use V^v. Isolate the relevant algebraic numbers and choose explicit rational positive lower bounds for the nonzero constant or leading coefficient, and a rational rho between 1 and |alpha|. For m sufficiently large the affine polynomial magnitude is bounded below by a positive constant, while the other derivative is bounded above by C(m+1)^(e+1)rho^(-m), with computable C. A finite search beyond the point of monotone decrease gives an explicit cutoff. Take the maximum across the finite pairs and 2t+2. No cycle-label enumeration is involved. No practical numerical bound or linear cutoff is claimed.

Once P,E and the root coincide, the totals coincide by Section 1 and
Delta I+A T Delta I*=0, A=X_o P.
Apply the star identity and eliminate to obtain (1-AA*)Delta I=0; the factor is not zero since A(1)>1. Thus I agrees. Conversely the four stated invariants determine D by the transfer formula (T is the unique top-degree monomial of I). This completes invariant separation for fixed repeated attachments.

## 4. Positive classification of the attachment

Assume condition 2 and that every repeated augmented length is prime or 4. First recover singleton arms and leaf groups by Section 1, removing their prefix factors and interval contributions. For each odd prime augmented length L, a prefix polynomial is irreducible over the rational multivariate polynomial ring: any nontrivial factorization preserves positive degree of each factor under diagonal specialization, because the top homogeneous parts multiply to a single monomial and hence each is a nonzero scalar monomial. The diagonal S_L is irreducible. Normalize constant terms to 1. Unique factorization of P now recovers all such prime-group prefix polynomials, distinguishable by diagonal S_L; the successive prefix monomials recover each word.

For L=4, a word abc has prefix polynomial 1+x_a+x_a x_b+x_a x_b x_c. Any nontrivial factorization must have a degree-one factor, whose diagonal is 1+z (diagonal factor degrees are preserved as above, and S_4=(1+z)(1+z^2)). A degree-one factor has top part a monomial and constant 1, hence is 1+x_d. Evaluate x_d=-1. If d!=a the constant term in x_a remains 1, so divisibility fails. If d=a the evaluation gives -x_b(1+x_c) evaluated at x_a=-1; it vanishes identically iff c=a. Thus nonpalindromic length-three words have irreducible prefix polynomials, and palindromes aba have factorization (1+x_a)(1+x_a x_b). The irreducible degree-three factors with diagonal S_4 recover precisely the nonpalindromic words. Remove their intervals. Each remaining palindrome is identified by its degree-three interval monomial x_a^2 x_b (including x_a^3). Hence E recovers the multiset of palindromic words. This accounts for all repeated arms.

The cycle interval deck determines the cycle word up to reversal for all alphabets exactly for p prime, twice prime, or 8, by Acharya et al. (arXiv:1403.2439) and the A46 binary-projection alignment argument. The only possible automorphisms here are cycle reflection and permutations of equal-length arms: the unique cycle is preserved and its unique attachment root fixed. This proves positive classification beyond the effective threshold. The distinct-arm case uses the prior linear first-moment result, with no Taylor step.

## 5. All negative cases, including repeated composite lengths

Failure of condition 1 is inherited from the cycle-path binary collision with fixed attachment. If distinct augmented lengths share gcd>=3, A46's interleaving swap between these different length groups preserves P and E and is nonisomorphic even after adding identical extra arms.

If a repeated augmented length L is neither prime nor 4, then L=dq for integers d>=3,q>=2. Choose a nonpalindromic binary word s of length d-1, its reversal s^R, and separator words u=0^(q-1), v=1^(q-1). Interleave s with u by placing copies of s before, between and after its separator letters, denoted s∘u. For this interleaving
P_(s∘u)=P_s(x,y) P_u(x T_s,y T_s),
where T_s is the total monomial. Reversal of s preserves P_s P_s* and T_s, hence preserves P_(s∘u)P_(s∘u)*. The positive-degree part of the prefix autocorrelation is exactly the interval deck, so s∘u and s^R∘u are equicomposable, and similarly for v. Compare the unordered pair of arms
(s∘u, s^R∘v) versus (s^R∘u, s∘v).
Their prefix products and detached interval sums coincide. The u and v arms have different total binary counts, so the two pairs are different even up to permutation, as s is not a palindrome. Identical additional arms cannot erase the multiset difference. Fix the root and cycle labels identically: transfer gives a full-deck collision for every p>=5. This establishes necessity of all three conditions.

## Scope and reproducibility

Independent review and literature priority checks remain pending. This is a fixed-attachment eventual classification, not a proof of a uniform short-cycle bound or a new counted original problem. Earlier source definitions: Dailly-Lehtila, DOI 10.1016/j.dam.2026.04.023; A46 path and distinct-arm arguments; Acharya et al. substring-composition theorem. Exact finite diagnostics (separate script) checked cyclotomic multiplicities and noncyclotomic degree on 100 repeated shapes, P,E injectivity on 2360 binary multisets of prime/4 augmented lengths, and all composite augmented lengths 6..30 admitting the interleaving witness. These are corroboration only, not premises.

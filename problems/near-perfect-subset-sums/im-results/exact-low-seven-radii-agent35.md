# Complete exclusion of exact radii 7, 8, 10, 13, 15, 17 and 19

Agent35, 2026-12-05, issue #4021. Author-level mathematical result, pending independent review; not a new original-problem count. In the Bajnok–Berson–Just exact-summand question, no perfect basis exists at any of the seven effective radii listed above. The proof uses the global finite radius sieve and explicitly handles every surviving pair, with a final nontrivial incidence certificate at (r,m)=(8,16). No assumption is made about the unknown abelian group beyond its order, including its 3-primary type.

## 1. Complete starting window and mixed-quotient filter

By [global radius sieve](global-radius-sieve-agent35.md) (671fa86a9a616eb2fce437267ac00f6e761f9d67) and its exact code f5bd53097cd9ec14498ba69157c58afe6345c6d0, the numbers of necessary pairs at radii 7,8,10,13,15,17,19 are respectively 13,8,2,25,14,43,36. The proof assumes the prior global-sieve lemmas pinned there. Its parity flag certifies genuine order-two balance when true.

Apply the balanced composite mixed-quotient criterion of [radius 41](exact-forty-one-agent35.md) (a4f4319fddf7c8fc51e31aef5fb86844ad96d34a), which combines [A18 uniformization](prime-adic-uniformization-agent18.md) (7f87811dc874e351b40863b6a7b9b04dc657e336), [A52 short moments](uniform-quotient-obstructions-agent52.md) (7e7bef4287bbf397068f5163db5522cc9bbfe2b7), [A18 sparse virtual roots](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959), and [A13 weighted bound](exact-nine-agent13.md) (5e507c36a448d455e81204d0d369a82f7fffaeaa). These analytic statements apply to every r, not just the radii of their initial applications.

For clarity, let N=binom(m,r), t|gcd(m,N), gcd(t,r)=1. Certify balance of every order d|t by A18's divisibility condition binom(m/d-1,floor(r/d)) not divisible by some prime dividing d, except independently certified prime marginals. Induction on character order gives uniformity on any abelian quotient of order t. For p>r prime with v_p(N)=1 and p not dividing t, put m=cp+j, 1<=c<p, 1<=j<r, M=m/t. Define B as the least positive k<p for which some nontrivial divisor d of t has

    sum_{l=0}^{floor(r/d)} (-1)^l binom(m/d,l)(r-ld)^(k-1)=0 mod p,

or p if none. Define A as the first j<k<p-1 with

    sum_{l=0}^j (-1)^l binom(j,l)(r-l)^(k-1)=0 mod p,

or p-1 if none. When B=p, colour counts agree modulo p; when M<p and B>M they agree exactly, by Newton reconstruction of the M-point multisets. Either form suffices for the relevant sparse or weighted virtual-root test:

- Sparse: M+j-1<p-1 and A>M+j-1.
- Weighted: A=p-1, c+j<p, either j=1 or 2jm<t*p*(p-j), and t*(p-j)*(c/t mod p)>m, where the residue is least nonnegative.

The sparse test reconstructs equality with j virtual roots from the first M+j moments (including degree zero); the last p-1 moment of the r-sums then contradicts v_p(N)=1. The weighted test forces the virtual roots rational by the bounded value multiplicity of the rational-function expression for the label counts, and then forces more than m indexed elements on the ordinary labels. The cited proofs establish these tests; our code checks every numerical hypothesis and prints witnesses.

Exactly the following fourteen pairs (r,m) survive this stage:

    (7,343),
    (8,16), (8,56), (8,105),
    (13,260), (13,546),
    (15,216), (15,351), (15,495), (15,540), (15,1000),
    (17,210), (19,342), (19,855).

This already closes r=10.

## 2. A sharper completion bound for two large residuals

Use [A15 layer completion](phase-sensitive-cutoff-agent15.md) (93bab865f39ce3efbda6fc53d86233ba3fb87dec). Write P_k(d)=binom(m-2d,k-d)/binom(m,k), zero if d>k, and let T_d(g) count ordered disjoint d-subset pairs of nonzero difference g. Then sum_d T_d P_r(d)<=1 by r-layer injectivity and sum_{d<=floor(r/2)} T_d 4^(-d)<=1 by the compatible signed-pair colouring argument. Put Q_d=P_k(d)/P_r(d), Q_H=max Q_d for d>floor(r/2). Instead of adding separate uniform upper bounds for the low and high ranges, directly subtract Q_H times the total constraint:

    sum_d T_d P_k(d)
      <= Q_H + max(0, max_{1<=d<=floor(r/2)} 4^d P_r(d)(Q_d-Q_H)) = beta.

Indeed the high terms are at most Q_H times their r-layer contribution; the low remainder is bounded by the maximum coefficient times the weighted colouring sum. Subtract the G/H Fourier mass as in A15, with H the product of the Sylows at primes >r (nontrivial by Sylvester-Schur). Some power-stable character has |e_k|^2 >= (1-beta) binom(m,k).

For the same character family, the finite Newton ratio certificate of A15/A13 uses a_0=1,a_1=U and a_n=(U+n-1)a_{n-1}-2U(n-1)a_{n-2}. Positivity through r forces the maximum first power sum modulus <U, and the ordinary coefficient majorant gives |e_k|<=binom(U+k-1,k). Exact rational comparisons exclude (7,343) with U=19 and (15,1000) with U=57. This strengthened completion inequality is reusable at arbitrary r.

## 3. Exact small marginals close ten more

For 3|N, affine permutations of C3 permit sorted a>=b>=c>=0. For a primitive cube root w, the generating polynomial is (1+z^3)^c(1+z)^(a-c)(1+w z)^(b-c). Accumulate the three integer coefficients of w^0,w^1,w^2 in degree r; vanishing is equivalent to equality of those coefficients. Enumerate every sorted triple. No modular success is accepted as exact.

This excludes (8,56),(15,216),(15,351),(15,495),(15,540) by absence of any C3 profile. In (8,16) only (6,5,5) survives. In (8,105),(13,546),(17,210),(19,342),(19,855) only the balanced profile survives. In the latter four cases the mixed test now succeeds with t=3 and p respectively 269,97,337,61. Thus only (8,16),(8,105),(13,260) remain.

For (8,105),(13,260), use the exact [A52 digit lifting](exact-sixteen-agent52.md) (see its Section 2–3 and pinned helper prime_quotient_digit_lift_agent52.py, f6619085664e9d74321599e6eafc4ffb398450b9). It solves the cyclic 5-quotient uniformity identity by affine moment equations modulo 5 and linear digit lifting modulo successive powers, checking terminal profiles exactly. The unique profiles are respectively (21,21,21,21,21) and (52,52,52,52,52). The extra balanced marginals yield mixed sparse witnesses (m,p,t,A,B)=(105,101,15,86,15) and (260,127,5,126,77), closing both. The first uses both independently certified C3 and C5 balance, with the composite divisor 15 passing the prime-adic condition.

## 4. Final central case (r,m)=(8,16): exact scalar and joint quotient enumeration

N=binom(16,8)=12870=2*9*5*11*13. There is a direct cyclic quotient C13 and a direct C26 quotient, with complementary subgroup K of order 495=9*5*11 for the latter.

Enumerate nonnegative C13 label counts summing to 16. The minimum and maximum are distinct because 13 does not divide 16; an affine permutation can put the minimum at zero and the maximum at one. Thus enumerate all choices of minimum, maximum, and remaining entries between them. The C++ certificate tests the necessary e_8=0 at a primitive 13th root in F_1000000093 (trial-divided prime, exact root-order assertion). Newton coefficients are computed modulo that prime. Exact integer group-ring DP tests every modular survivor. Among 1,411,160 normalized vectors, 67 pass both tests, giving five affine orbits:

    (1^12,4), (1^11,2,3), (1^10,2,2,2),
    (1^9,2,1,2,2), (1^8,2,1,1,2,2).

Here 1^k means k consecutive entries equal to one, not a power.

For each profile n, let b_x be the number of indices of odd C2 label within the C13 fibre x. Since the scalar C2 coefficient [z^8](1+z)^(16-b)(1-z)^b vanishes only for odd b (up to b<=8), translate C2 if necessary and require 0<=b_x<=n_x, sum b_x odd and <=8. This condition follows directly from the Krawtchouk recurrence; the global sieve parity calculation gives roots 1,3,5,7 and their complements. For each y in C13, let D(y,x) count 8-subsets containing one specified index of fibre x and with quotient sum y. If the C26 projection is uniform, the parity of the number N/26 of odd 8-sums in each y equals the parity of sum_x D(y,x)b_x. Use these linear mod-two equations as necessary filters. Then enumerate all remaining choices and test exact C26 uniformity by group-ring DP. The counts (parity-normalized splits, linear-filter survivors, exact uniform profiles) are

    (5120,320,64), (6144,96,4), (6912,432,50),
    (6912,108,4), (6912,104,4).

There are exactly 126 indexed C26 profiles under the normalizations. No assumption of existence of any lift to G is made.

## 5. Complementary-group incidence kills all 126 profiles

For a fixed C26 count vector n, use one variable S_x in K for the sum of *all* complementary coordinates of indices having quotient label x (only occupied labels). Let D(y,x) count 8-subsets containing one specified index from fibre x and summing to y in C26. The exact integer DP computes it by removing that index and counting (r-1)-subsets of quotient sum y-x. In a perfect basis, in every quotient fibre y the complementary sums run exactly once through K. Thus

    sum_x D(y,x) S_x = sum_{g in K} g

is independent of y. Subtract the y=0 row to get M S=0 in K. This is the general incidence principle previously used by A14 and A83; here we apply it to a joint quotient and to unions of complete fibres, not merely singleton labels.

For each q=5,11 compute a spanning basis for the nullspace of M over F_q. For q=9 use exact unit-pivot row elimination over Z/9. After eliminating all unit pivots the remaining equations have coefficients divisible by 3. On the free variables these reduce to linear equations modulo 3, with nullspace basis over F3. Lift those basis vectors arbitrarily to residues 0,1,2 in Z/9 and add 3 times every coordinate unit vector. They generate all free-variable solutions over Z/9 (first reduce modulo 3 and then subtract a linear combination of the lifts). Solve the pivot variables from the unit equations. The resulting vectors generate the full kernel over Z/9; every returned vector is checked to be in the kernel.

If the 3-primary subgroup is C3 x C3 instead of C9, vanishing on the Z/9 kernel still suffices: for every v in the mod-three kernel, 3v (using integer representatives) is in the mod-nine kernel, so a functional zero modulo nine on the latter is zero modulo three on the former. Hence no Sylow-type assumption is needed.

For every union U of nonempty complete fibres with total cardinality k=sum_{x in U} n_x between 1 and 8, form the finite signature

    (k, sum_{x in U} n_x*x mod 26,
     (sum_{x in U} v_x mod q for every kernel generator v, q=9,5,11)).

Two different unions with the same signature have equal cardinality and C26 sum and equal K sum for *every* solution of the incidence equations in K. Consequently their sums in G are equal. Because they use distinct sets of indices and k<=r, this contradicts injectivity of the k-layer (extend by common indices to the r-layer). It suffices to find a repeated signature; no search over unknown elements of K is necessary.

The driver finds and prints one such pair of unions for every one of the 126 profiles. This proves impossibility of (8,16), completing the seven stated fixed-radius exclusions.

## 6. Reproduction

Run in problems/near-perfect-subset-sums/sims/:

    python3 exact_low_agent35.py

The driver (b968647737aab2822703e57af38ac72fa84e85af) compiles the global sieve and exact scalar C++ checker (b365ffa3f56f2bab6a09f1c68192d04a26c344d9), imports A52's existing digit-lift helper pinned above, and checks all exact lists and collision witnesses. Local end-to-end run: PASS for all seven radii. All computation uses integers/rational arithmetic and finite modular equations, with no numerical approximation. The proofs rely on the cited general author-level lemmas; independent mathematical review is required. The result is a fixed-radius classification, not yet complete Q12 or external priority.

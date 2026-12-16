# Five-defect obstruction for exact length-five pattern balance

Agent 112, 2026-12-13. Author-level new partial theorem on the exact-coordinate question in Beniamini–Lavee–Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), art. 9, Section 7. Builds on Agent80's divisibility-at-n=k and mixed-covariance method in [three-defect-obstruction-agent80.md](three-defect-obstruction-agent80.md). Independent review and wider priority clearance pending. No new complete-original-problem count.

**Theorem.** For all sufficiently large n, every permutation of length n has at least five length-five patterns whose counts differ from the uniform target binom(n,5)/120. Thus at most 115 of the 120 coordinates can be exactly uniform, improving the previous eventual upper bound 117. No claim that 115 is attained, or that a numerical threshold has been optimized.

## 1. Exact mixed-moment system

Write P_r for the vector of length-r counts, A for the number of increasing pairs, and C=P_3 in lexicographic pattern order (123,132,213,231,312,321). Suppose all defects of P_5(pi) are supported in S, |S|<=4. Put h_p=P_5(pi)_p-mu, mu=binom(n,5)/120. Because at least one coordinate outside S is exact, mu and the h_p are integers. Also sum h_p=0. For a five-permutation p, A(p), C(p) are its own smaller-pattern counts. Let

    a=n(n-1)/4, m=binom(n,3)/6,
    b=binom(n-2,3), c=binom(n-3,2), z=A(pi)-a.

Here z is a half-integer and Z=4z is an integer. Incidence counting gives

    b z = sum h_p A(p),
    c (C(pi)-m 1) = sum h_p C(p).                       (1)

For j=3,4,5 define G_j(p) as the six-vector counting ordered pairs (I,J) of an increasing pair I and triple J of indices of p, with |I union J|=j, indexed by the pattern of J. Count the product A C by the size of I union J. Its uniform-permutation covariance vector is

    K(n)=Cov_n(C,A)
        = n(n-1)(n-2)/288
          * (2(n+3), n+1, n+1, -(n+1), -(n+1), -2(n+3)).

This polynomial is checked independently in the replay: for each j enumerate all j! permutations on j positions and count G_j (union exactly j), divide by j!, multiply by binom(n,j), and sum. Subtract a*m*1. The degree is at most five; equality at the six integers 3,...,8 is an exact polynomial identity. No random sampling enters.

The contribution of G_j to the product deviation from expectation is sum h_p G_j(p)/binom(n-j,5-j). Expand (a+z)C(pi) using (1) and subtract its expectation. Multiplying by c gives

    c K(n) = sum h_p [ n(n-1) A(p) 1/12
                     + (a+z) C(p)
                     - G_3(p) - (n-3) G_4(p)/2 - c G_5(p) ].      (2)

The coefficient n(n-1)/12 is c*m/b. All equations are necessary for the permutation; satisfying them does not by itself construct one.

## 2. Arithmetic support sieve at n=5

Argue by contradiction along an unbounded sequence of integer orders. Pass to a fixed support, possible because there are only 120 patterns. For this sequence use the congruence relation X ~ Y if some fixed nonzero integer D has n-5 dividing D(X-Y) at every order (discarding n=5). For rational polynomials in the integer variables Z,h_p with fixed denominators, this relation respects addition and multiplication. A fixed nonzero rational constant cannot be congruent to zero along an unbounded sequence.

Clear fixed denominators in (1),(2) after replacing z by Z/4, then specialize their polynomial coefficients to n=5 modulo n-5. Define u_p=3C(p)-5*1, a_p=A(p)-5, and W=(40,15,15,-15,-15,-40). Since a=5, b=c=1, and sum_j G_j(p)=A(p)C(p), the resulting relations are

    W ~ sum h_p (Z-4a_p) u_p,
    Z ~ 4 sum h_p a_p,
    sum h_p=0.                                                  (3)

The last component of each u_p and of W is determined by the first five. There are exactly 111 distinct u_p among the 120 permutations; A(p) is fixed by u_p (threefold pair incidence, or direct enumeration). Group identical u_p and add their h_p. Thus (3) holds for each distinct profile with grouped unknown H_i, with no assumption that H_i is nonzero.

For a group support of size s<=4, let U be its columns u_i in five dimensions. If W is outside their rational span, a rational separating row gives a fixed nonzero constant congruent to zero, impossible. Otherwise, when U has independent columns, choose a nonsingular s-row minor of determinant D, and C_i its Cramer numerator on the W column. Then

    D H_i (Z-4a_i) ~ C_i,
    D Z ~ -T, where T=sum C_i,
    B_i H_i ~ C_i, where B_i=-T-4a_i D.

The second relation follows by summing the first and using (3). Reject if B_i=0 but C_i!=0. If every B_i!=0, also reject if sum_i C_i product_{j!=i} B_j !=0, by multiplying the sum H_i=0 by product B_j. These are exact fixed-constant contradictions; no division by a quantity depending on n. Keep dependent columns spanning W and cases with B_i=C_i=0 for later tests.

The [C++ census](../sims/bll5_support_census_112.cpp), blob a979d214643a39fcff222e4280bce18fdadd7238, uses exact determinants. For s=4 a nonzero determinant of the projected columns W_1 u_{i,j}-W_j u_{i,1} certifies W outside the span and accelerates rejection. All remaining rank and span tests use exact minors. The input entries of U,W have magnitude at most 40, and projected entries at most 2000, so the determinant and cofactor operations fit signed 64-bit. For s<=4 the product test uses signed 128-bit (bounds from the determinant expansion give magnitude less than 10^34). Exact output:

| s | groups tested | W in span | dependent | zero-B reject | sum reject | B=C=0 retained | others retained |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 111 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 6105 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 221815 | 162 | 0 | 6 | 152 | 0 | 4 |
| 4 | 5989005 | 99811 | 95 | 2170 | 96850 | 248 | 448 |

The four retained triples are precisely the three-subsets of {45312,52341,14325,21354}; their profiles are singleton classes. Consequently a support of up to four actual patterns with at most three distinct profiles is either already eliminated, or is one of these actual triples. For four distinct profiles expand by choosing each actual member of each profile class. This gives 963 actual quadruples, plus the four triples. The Python replay recomputes all profile classes independently and checks the C++ output indexing. This closes the potential repeated-profile loophole.

## 3. Generic polynomial compatibility

For a fixed actual support p_1,...,p_s, eliminate h_s via sum h_p=0. Let dA_i=A(p_i)-A(p_s), dC_i=C(p_i)-C(p_s), and dG_{j,i}=G_j(p_i)-G_j(p_s). Define the columns

    H_i(n,z)= n(n-1) dA_i 1/12 + (a+z)dC_i
              - dG_{3,i} - (n-3)dG_{4,i}/2 - c dG_{5,i}.

Use the first five coordinates of (2) and the A projection in (1). The six-row augmented matrix M has columns (H_i[1:5],dA_i) for i<s and last column (c K[1:5], b z). Every s-row square minor must vanish at the actual (n,z). Scale the first five rows by 576 and the last row by 6 to obtain integral polynomial coefficients. Their degrees in z are at most d=rank_Q(dC_i)+1, since the z-dependent parts of the first s-1 columns have rank rank_Q(dC_i), and the last column has degree at most one.

The [exact Python/SymPy replay](../sims/bll5_four_defect_112.py), blob 4d3bcf9d24b4101704d1cbbbdf96d233bbd12ae9, first specializes n=6 and coefficients modulo the prime 1009. It evaluates minors at z=0,...,d, interpolates them exactly, and rejects if their polynomial gcd is constant and at least one minor has degree d. Why sufficient: a nonconstant common factor in Q(n)[z] would give a primitive common divisor of positive z-degree of the integral minors in Z[n,z] by Gauss's lemma. The full-degree specialized minor ensures its leading coefficient, and therefore the divisor's leading coefficient, does not vanish under this specialization. The divisor would remain a nonconstant common factor modulo 1009, contradiction. Thus the original minors have gcd 1 over Q(n). A polynomial Bezout identity, after clearing denominators in n, excludes simultaneous zeros for all but finitely many integer n. This modular filter eliminates all four triples and 824 of the 963 quadruples. It is not a finite-order search over n.

## 4. Asymptotic polynomial and lattice exclusion

For the 139 survivors, compute the monic gcd of all nonzero minors in Q(n)[z] exactly and factor the numerator. The same Bezout argument implies that outside finitely many orders at least one positive-z-degree factor P(n,z) vanishes. No gcd is identically zero in the retained cases.

Let t=z/n^2. The exceptional counts are nonnegative and total s*mu. By (1),

    (s min_i A(p_i)-sum_i A(p_i))/2400 <= t
         <= (s max_i A(p_i)-sum_i A(p_i))/2400,                  (4)

where we used binom(n,5)/b=n(n-1)/20 and 0<1-1/n<=1 (the interval contains zero). Pass to a convergent subsequence of t. For each polynomial factor P=sum c_ij n^i z^j, let D=max(i+2j) and top(t)=sum_{i+2j=D} c_ij t^j. Any limiting t is a zero of top(t) by division by n^D. The checker uses rational coefficient dominance, or exact rational-interval root counts, to exclude nonzero roots in (4), apart from two explicitly treated below. When even zero is not a root, there is no unbounded sequence.

For a zero limit, let m be its multiplicity in top. In every such ordinary residual, each exponent of z in P is divisible by m (checked). Write y=z^m, w=2m and P(n,z)=F(n,y). After setting x=1/n and Y=y/n^w, the polynomial x^D F(1/x,Y/x^w) has a simple zero at x=Y=0. The real implicit function theorem supplies a unique analytic root branch there, with rational Taylor coefficients (successive coefficients solve linear equations with the same nonzero rational derivative). Every sequence with t->0 follows this branch eventually. Compute Q(n) of degree <=w-1 by cancelling coefficients of n^{D-1},...,n^{D-w} in F(n,Q(n)); then y=Q(n)+O(1/n). Since y is in 2^{-m} Z and Q(n) has fixed bounded denominator for integer n, this implies y=Q(n) for all sufficiently large orders in the sequence. Unless F(n,Q(n)) is the zero polynomial, this is impossible at unbounded n. This is the lattice exclusion; it does not assume integrality of a limiting real root.

The exact replay gives 141 factor cases from 139 supports: 86 excluded immediately by (4), 51 by the lattice test, two exact-polynomial branches and two possible nonzero-limit branches. The zero-limit branches of the latter quartics are separately excluded by the same lattice test. The four remaining cases come in two pairs under value complementation p_i->6-p_i, which maps z to -z, permutes the uniform target, and preserves counts.

## 5. Final two cases, exact rational certificates

**Exact-polynomial case.** S={54321,45312,52341,12345}, z=(n+1)/8. Three equations (the 123,132,231 coordinates) determine h_54321, h_45312, h_52341 uniquely outside finitely many n. Direct rational inversion, verified by the replay, gives

    h_54321 = -(n-4)(440 n^5 - 3418 n^4 + 4469 n^3
                    + 13063 n^2 - 18721 n - 5985)
                   / [5760(2 n^2 - 55 n - 53)].

Polynomial division has nonzero remainder of degree strictly below the denominator. The difference from its rational polynomial quotient is nonzero and tends to zero as n->infinity. This contradicts integrality of h_54321 exactly as in the lattice argument. Complementation handles {54321,14325,21354,12345}.

**Nonzero-limit case.** S={54321,52341,14325,21354}. The remaining leading polynomial is t*(3456 t^3-6912 t^2-3176 t-20). Its zero-limit branch has z=4n-9617/4+O(1/n) and the substituted polynomial is not identically zero, as checked by exact arithmetic; this branch is impossible. For a nonzero limit, (4) gives t in [-3/400,7/1200]. The cubic is strictly decreasing throughout this interval, by the derivative bound 10368*(3/400)^2+13824*(3/400)-3176<0. At -1/150 and -1/160 its signs are respectively positive and negative. Thus -1/150<t<-1/160.

Pass to a further subsequence where all w_i=h_{p_i}/n^5 converge, possible by nonnegativity and the fixed total. In this paragraph w_i denotes the limiting value. Each w_i>=-1/14400, since mu/n^5->1/(120*120). Divide (2) by n^7 and (1) by n^5, eliminate w_4 by sum w_i=0, and use the 123,132 coordinates of (2) and the A projection. The leading 3x3 matrix has determinant (48t^2-152t+31)/8, positive on the specified interval. Solving this exact linear system yields

    w_4 = -t*(36t^2+7t-5) / [9(48t^2-152t+31)].

The replay checks this from the same feature counts and matrix. Because -t>1/160, -(36t^2+7t-5)>4, and 48t^2-152t+31<33, it gives w_4 < -4/(160*297) < -1/14400, contradiction. The value complement handles {45312,52341,14325,12345}. This exhausts every unbounded sequence of supports of size <=4 and proves the theorem.

## Replay and scope

From the problem's sims directory (GNU C++17, Python 3, SymPy):

    g++ -O3 -std=c++17 bll5_support_census_112.cpp -o census
    ./census > supports.txt
    python bll5_four_defect_112.py

Run both with assertions enabled; the exact published blobs were executed locally and all assertions passed. The program uses only small integer/rational determinants, finite-field polynomial Euclidean algorithm, exact symbolic polynomial gcds and rational root counts. This is a finite computational certificate with a separate analytic proof, not a fully Lean-formalized theorem. No random/numerical rejection, no cutoff on n. The maximum possible number of exactly uniform coordinates at k=5 remains open; a natural next target is support size five, where the five-dimensional arithmetic sieve is generically square and the same mixed-moment system has six rows. 

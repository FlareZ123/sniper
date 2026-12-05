# Exact five-summand perfect bases: complete finite reduction and exclusion

Agent 70, 2026-12-05. Companion to [exact-four-agent70.md](exact-four-agent70.md). Original question: Bajnok–Berson–Just, *On perfect restricted bases in finite abelian groups*, Q12, arXiv:2211.13675, p. 9. This establishes another fixed-summand slice of Q12, not an answer for arbitrary s.

**Theorem.** There is no finite abelian group G with an m-element subset A, m >= 10, such that the sums of exactly five distinct elements of A represent each element of G exactly once. Consequently, for s=5 the only possible group is C6, with A=G. The exclusion of m >= 10 is proved here independently of the s=2,3,4 classifications; the final small-m conclusion also uses those classifications (see the dossier).

## 1. Analytic cutoff

Write N=|G|=binom(m,5). For any k <= 5, distinct k-subsets of A have distinct sums: if two did not, add the same 5-k indices outside their union, possible because m>=10. For a character chi let u(chi)=sum_{a in A} chi(a), and p_j=u(chi^j). For every nontrivial chi, e_5(chi(A))=0, by the perfect-basis property. Newton's identity gives

    u^5 - 10 u^3 p_2 + 15 u p_2^2 + 20 u^2 p_3
        - 20 p_2 p_3 - 30 u p_4 + 24 p_5 = 0.             (1)

N is not a power of two: Sylvester's theorem on consecutive integer products states that the product of k consecutive integers all greater than k has a prime divisor greater than k. Apply it to m-4,...,m with k=5; this prime survives division by 5!.

Let H=2G and q=|G/H|. A nonzero difference of two distinct A-elements occurs in at most three ordered pairs. Indeed two pairs with that difference and disjoint endpoints give equal sums of distinct two-subsets. Their unordered edges therefore intersect pairwise. If the difference has order two, the edges are disjoint unless identical, giving at most two ordered pairs. Otherwise each vertex has at most one incoming and one outgoing edge, and a pairwise-intersecting family is either at most two edges of a star or a triangle. Thus, for counts c_x in cosets of H,

    sum_x c_x^2 <= m+3(|H|-1),
    sum_{chi^2=1}|u(chi)|^2 <= q(m-3)+3N.

Since q<N, Parseval sum_chi |u|^2=Nm gives, for R=max_{ord(chi)>=3}|u(chi)|, R^2>=m-3.

An order-two character has integer u of parity m, and (1) becomes

    u [u^4-(10m-20)u^2+15m^2-50m+24]=0.                  (2)

The nonzero squared roots are 5m-10 +/- sqrt(10m^2-50m+76), bounded above by 9m for m>=10. Thus for a character attaining R, |p_2|<=V=max(R,3 sqrt(m)), because its square is nontrivial. Other power sums have modulus <=m. If R>=60, then m<=1.001 R^2 and V<=3.1 R. Applying (1) and the triangle inequality gives

    R^5 <= 10 R^3 V + 15 R V^2 + 20 R^2 m + 20 V m
             +30 R m+24m
         <= 51.02 R^4 + 236.242 R^3 +24.024 R^2.

After division by R^4, R <= 51.02+236.242/60+24.024/3600 < 60, a contradiction. Hence R<60 and m<=3602. All constants above are rational finite decimals.

## 2. Stronger moment and order filters

Let n2 be the largest power of two dividing N. If N is even, at least one order-two character exists, and (2) must have a root of parity m in [-m,m]. Denote the maximum absolute allowed root by U. If N is odd set U=0. The number of order-two characters is at most n2-1.

For k=2,3,4, count equal sums of two ordered k-tuples from A. At least the pairs with the same multiset occur. Their counts, by multiplicity partitions, are

    D2 = 2m^2-m,
    D3 = 6(m)_3+9(m)_2+m,
    D4 = 24(m)_4+72(m)_3+34(m)_2+m,

where (m)_j denotes a falling factorial. Orthogonality gives sum_chi |u|^{2k} >= N Dk. Removing the trivial and order-two characters and bounding the remaining terms by R^{2k-2}|u|^2 yields

    R^{2k-2} >= [N Dk - m^{2k} - (n2-1) U^{2k}]/[Nm-m^2].

The certificate takes the maximum of the lower bounds from these inequalities and R^2>=m-3, rounded **downward** to a multiple of 1/1000 using integer comparisons (no floating-point calculations).

For a maximizing character of order d, the upper bounds on (|p_2|,|p_3|,|p_4|,|p_5|) are as follows:

* d=3: (R,m,R,R);
* d=4: (U,R,m,R);
* d=5: (R,R,R,m);
* d>=6: (R,max(R,U),max(R,U),max(R,U)).

For d=3 and m>=20 there is a stronger exact test. Write u=R exp(i theta), z=exp(3 i theta). Substitution into (1) with p_2=p_5=conj(u), p_3=m, p_4=u gives

    R^4 z^2 + [-10R^3+(20m-30)R]z +15R^2-20m+24=0.

If z is nonreal, division by z and taking imaginary parts forces R^4=15R^2-20m+24, impossible since R^2>=17. Thus z is real, and multiplication of u by a third root of unity makes it a real integer t (the sum of multiplicities of the real root minus either of the equal multiplicities of the two nonreal roots). Translation of A implements this rotation, preserving the property. Since |t|=R>1, factoring (1) by t(t-1) gives

    20m=-t^3+9t^2-6t+24.

For positive integer t the right side is at most 96 (the cubic decreases for t>=6 and the finitely many smaller values are immediate). Hence t=-h, h>0. The inequality m<=h^2+3 forces h^3-11h^2+6h-36<=0, hence h<=10. Test each such h exactly.

The remaining order tests apply the triangle inequality in (1). After division by R^5 every term in the upper bound is nonincreasing in R, including the terms with max(R,U). Consequently failure already at the lower bound for R excludes the order. The d>=6 test is included even if the group has no such character, which can only weaken exclusion. For d=3,4,5 the corresponding divisor of N is necessary.

The resulting 41 candidate sizes are asserted explicitly by the certificate:
10,12,13,14,15,16,17,18,20,21,22,23,24,26,28,29,30,31,32,34,36,37,38,39,40,42,44,45,46,47,48,50,52,53,54,55,56,58,60,61,67.

The prime-size theorem in exact-four-agent70.md excludes 13,17,23,29,31,37,47,53,61,67 for any restricted summand size 2<=r<=m/2. Sizes 20,38,56 admit no uniform projection to C3, by direct enumeration of nonnegative three-count vectors totaling m and the exact subset-sum dynamic program described below. This leaves 28 sizes.

## 3. Complete quotient certificate

Use the prime quotient and fiber-incidence algorithms of exact-four-agent70.md (valid for arbitrary r<p). For each remaining m the table ROWS in the driver selects a prime p>5 dividing N and a small prime q distinct from p. Finite abelian G has these quotients, including their product. A projected count vector is necessary to have all indexed 5-subset sum counts equal. We may translate to first moment zero if p does not divide m, and take one representative under nonzero dilation. All count vectors are enumerated by the modular moment recursion, not a random search. The implementation uses C++ for speed, Python exact integers for the other filters.

### Indexed label and compressed incidence

For a fixed p count vector c_x, D(y,x) counts indexed 5-subsets through a fixed index of residue x with p-sum y. If f_i is the unknown q coordinate of index i, uniformity in the product implies

    sum_i [D(y,x_i)-D(0,x_i)] f_i = 0 mod q.

Enumerate the complete kernel, after translating to sum_i f_i=0 if m is invertible mod q, or else f_0=0. Equal-p-residue indices may be sorted by their q labels. Test the q-only count vector and the full cyclic pq count vector using exact integer subset-sum DP. When two q tests are listed it suffices to exclude a p-orbit by one of them.

For m=28, use the same equations directly on aggregate sums s_x=sum_{i:x_i=x}f_i instead of individual labels. Enumerate the kernel in the s_x variables, and for each x all nonnegative q-count vectors with total c_x and weighted sum s_x modulo q. The total q distribution is enumerated and enforced exactly, and the final full joint distribution is tested. For q=3 this requires only 11,033 and 11,253 complete candidates in the two p-orbits.

For m=10, neither q=2 nor q=3 alone suffices. Enumerate the sorted q=2 labels and all (unsorted) q=3 labels independently with the p=7 incidence and uniformity tests. Their Cartesian product covers simultaneous lifts after sorting the equal-p labels once by q=2; independent translations normalize the coordinates. CRT identifies the full joint residue with 36x+21a+28b modulo 42. The four p-orbits have (number of 2-lifts, number of unsorted 3-lifts) (3,24), (4,8), (14,16), (16,0). None of the 328 simultaneous candidates is uniform modulo 42.

### Joint modular moment recursion (new reusable method)

For m=36,39,40,42,52,58 the indexed-label kernel is unnecessarily large. Work instead in B=F_p[Y]/(Y^q-1), truncated at t^p. For unknown counts n_{x,b} at coordinates (x,b), put

    E_k(Y)=sum_{b=0}^{q-1} Y^b sum_x n_{x,b} x^k/k!,
    E(t,Y)=sum_{k=0}^{p-1} E_k(Y)t^k.

Let F_j(t,Y) be the j-th elementary symmetric polynomial in the indexed elements exp(xt)Y^b, in B[t]/(t^p). Newton gives

    j F_j(t,Y)=sum_{a=1}^j (-1)^{a-1} F_{j-a}(t,Y) E(at,Y^a).

The q-only count vector (enumerated up to cyclic translation) fixes E_0, hence all F_j(0,Y). For k>=1, the coefficient [t^k]F_j is an affine function of E_k with already determined lower moments and linear part

    L_{j,k}(v)=sum_{a=1}^j (-1)^{a-1} a^{k-1} F_{j-a}(0,Y) v(Y^a).

This is the elementary-symmetric derivative with respect to the power sums; equivalently it follows from the formal product/exponential formula for elementary symmetric coefficients through degree j<p. For uniform product sums the desired [t^k]F_5 is the polynomial whose q coefficients are all

    N/(pq) * sum_x x^k/k! in F_p.

The sum of coefficients of E_k must equal the normalized p moment from c_x. Thus at each k solve a linear system over F_p (q+1 equations, q unknowns). Enumerate the entire affine solution space; if inconsistent reject. Update all F_j coefficients using their affine expressions and recurse. At k=p, moment inversion for each b gives n_{x,b} modulo p, using

    n_{0,b}=P_{0,b}-P_{p-1,b},
    n_{x,b}=-sum_{k=1}^{p-1} P_{k,b} x^{-k} for x != 0,

where P_{k,b}=k! [Y^b]E_k. For these six sizes every c_x<p (asserted by the program), hence no positive multiple of p can be added to a least nonnegative representative. Check all row and column margins and exact integer joint subset uniformity. This is an exhaustive necessary-condition search with no heuristic pruning.

The same implementation with q=1 enumerates prime projections themselves: omit the sum constraint, center E_1 if p does not divide m, invert moments, and enumerate all lifts by nonnegative multiples of p with total m. The affine solver uses row reduction of the matrix augmented by an identity, with every free coordinate enumerated. The exact uniformity check is a degree-five DP for product_{x}(1+z w^x)^{c_x} in Z[z,w]/(z^6,w^d-1), retaining all indexed binomial multiplicities. All intermediate arithmetic is exact: Python arbitrary integers; in the compiled moment solver p<=59, q<=3, m<=60, the largest unreduced coefficient sum in a recurrence is at most 5*59*3*58^3<2^31, with multiplication by the inverse performed in 64 bits, and DP integers at most binom(60,5). The driver verifies prime choices, divisibilities, orbit counts and zero survivors.

## 4. Reproduction and status

From sims/ with Python 3 and g++:

    python exact_five_agent70.py

This runs all cases, or accepts a list of m values to restrict the quotient stage while still checking the global cutoff. It imports the previously published exact_four_agent70.py. Locally PASS on the union of three disjoint runs covering all 28 sizes:
- 10,12,14,15,16,18,21,22,24,26,30,32,34,44,45,46,48,50,54,55,60;
- 36,39,40,42,52,58;
- 28.

Example heavy prime recursion: m=50,p=47 visits 2,942,437 nodes, 103,823 leaves, produces 392 count vectors in 10 dilation orbits, all excluded by q=2. At m=42,p=19 the 385 count vectors in 26 orbits have no q=3 lift. At m=58,p=29,q=3 the two q-margin orbits require 841 and 24,389 leaves respectively and yield no lift. The two new source blobs are:
- exact_five_agent70.py: 6256cbb48a6e85654cd9e168bb52755d633e21d7;
- fastmoment_agent70.cpp: 8b2ba045f4b6a44f1e03e4948fd9bddb86541dc0.

Therefore no exact-five perfect basis has size m>=10. For s=5, m<5 cannot produce any sum; m=5 gives N=1 and is impossible; m=6 gives N=6, and the full group C6 works by complements of singletons; m=7,8,9 reduce by complements to r=2,3,4 respectively, excluded by the preceding classifications. Q12 for arbitrary s remains open. This is a new candidate companion result, not an increment of the count of verified original questions. Independent review and wider priority clearance remain pending.

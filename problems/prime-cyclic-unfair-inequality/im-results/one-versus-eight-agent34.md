# Excluding one versus eight fractions without an exponent cutoff (Agent 34)

**Theorem.** In an ordinary unfair factorization with exactly one fractional coefficient of algebraic degree D in A, the other factor B has at least max(9,3D-1) fractional coefficients. In particular (1,8) is impossible. This is a new bounded-fraction-count theorem, not a resolution of the full ordinary unfair-polynomial conjecture. The six-vertex enumeration below is finite and exact; it places no bound on polynomial degree, exponents, or the number of unit coefficients. Independent mathematical review and scoped novelty review are requested.

**Additional analytic theorem.** Suppose the sole fraction a is quadratic, with minimal polynomial x^2-tau*x+nu, and every fractional coefficient of B, expressed uniquely as n-a*p with integers n,p, has n>=0. Then necessarily nu=-1, tau=-k for an integer k>=1, and B has at least k+10 fractional coefficients. In particular no positive-norm quadratic admits such a factorization. This analytic result is independent of the six-vertex enumeration and applies at arbitrary fraction counts and polynomial degrees.

## 1. Normalization and reduction

Use the normalization and Galois quotient from [the preceding (1,7) result](one-versus-seven-agent34.md) and [the stronger analytic support bound](galois-residue-near-tight-agent34.md). Thus A=U+aR, R=x^r, 0<a<1, U binary, U_r=0, A and B have constant and leading coefficients 1, d=deg A, q=d-r. Put b=1-a. Comparing the first fractional coefficient in the product, and then reciprocating, gives the endpoint fractions b in B at r and r+L, with L=deg B-d. We have r,q>0 and r!=q: if d=2r, the product coefficient at d is at least 1+ab>1.

Write the eight fractional positions of B as r+s_i, 0=s_0<s_1<...<s_7=L, with fractions v_i, v_0=v_7=b. The preceding theorem excludes fewer than eight and gives f(B)>=3D-1; hence the only degrees to consider for f(B)=8 are D=2,3 (D=1 cannot be fractional because a is an algebraic integer).

At every pair-product target 2r+s_i the coefficient equals 1, and no unit-unit term can occur since a*v_i>0. Neither endpoint B fraction can participate by multiplying a unit of U: for the first endpoint this would mean a unit at r+s_i, the position of a B fraction, forbidden by the constant terms; for the last endpoint the reciprocal argument applies. Thus

    a*v_i + sum_{j=1}^6 U_{r+s_i-s_j} v_j = 1      (0<=i<=7).

For the six interior rows put E_ij=U_{r+s_i-s_j}. This is loopless, binary, with each row nonempty. Let N_i be its set of outneighbors. If i is in N_j and N_i is a subset of N_j, the j row has at least a*v_j+v_i+sum_{l in N_i}v_l = 1+(1-a)v_i+a*v_j>1, impossible. Each endpoint selects a nonempty subset of the six interior values summing to T=1-ab=1-a+a^2.

The first internal offset s_1 is at most r: otherwise the coefficient at 2r cannot be filled. If s_1=r, the coefficient there forces v_1=T. If s_1<r, the coefficient at r+s_1 is strictly before any fractional-pair product, and can involve only its own fraction, the first fraction b of B and a of A, plus possible units. It is 1 and v_1 is strictly fractional, so v_1=a or b. In the case v_1=a, the b term requires U_{s_1}=1. The reciprocal argument gives the same alternatives a,b,T at the last interior vertex, and if that value is a, U_{d-(L-s_6)}=1 with the exponent strictly between r and d. Therefore at least two distinct interior vertices have values in {a,b,T}.

## 2. Exact Galois gates

Let h be the monic integral minimal polynomial of a, of degree D and trace tau, and m=D-1. The polynomials U+a_j R for the distinct conjugates a_j are pairwise coprime (a common root would be 0, where they equal 1), and all divide the binary product C. Hence for a monic integral polynomial P of constant term 1,

    B = P sum_{k=0}^m e'_k U^{m-k} R^k,

where e'_k is the kth elementary symmetric function of the conjugates other than a, written as an integral polynomial in a of degree k with leading coefficient (-1)^k. In particular e'_1=tau-a. The support of the fractional coefficients is exactly the union of supports of U^{m-k} R^k P, 1<=k<=m: at any exponent the highest nonzero a-coordinate cannot cancel with a lower k term. All coefficients of B are in Z[a] by division at the constant term.

The endpoints of P equal 1. Its nonzero coefficients are read off from the highest a-coordinate of B with sign (-1)^m, and their number is at most f(B)-2(D-2), by the distinct exterior endpoints of the nested support intervals. Also P(x)>0 for x>0: all real conjugate factors are positive there (they are nonvanishing divisors of C and equal 1 at 0), and complex-conjugate pairs have positive products. In particular P(1)>0.

A useful extra gate valid in every degree is that P has a coefficient equal to -m. If U has an interior unit, orient reciprocally if needed so that its least positive unit exponent t satisfies t<r. Then B_t=m+P_t, with no fractional term, and the same-index overlap forces B_t=0. If U=1+x^d, overlap forces B_d=0; in the expansion for B_d, the term of degree k>=1 in a has factor P_{d-kr} (when kr<=d). Starting at the highest nonzero such coefficient would contradict B_d=0. All these coefficients vanish and B_d=m+P_d=0. Thus P has at least two endpoint ones and a negative coefficient -m.

For D=3, let u=U(1). The coefficient of a in B(1) is -(u+tau)P(1), so u is determined and is an integer at least 2. Furthermore

    B(1) = (-1)^D h(-u) P(1)/(u+a).

Subtracting the sum of all eight fractions must leave an integer at least 2. If u>2, the low interior unit t above gives an extra support point t-jr for each j=1,...,D-2, so f(B)>=3(D-2)+|supp P|, hence |supp P|<=5 in D=3. If u=2, each row has at most two neighbors (corresponding to the two unit exponents 0,d); the first and last interior rows each have just one since their neighbors lie on one side. There can be no reciprocal directed pair, as that would require r=q. All these tests are exact necessary conditions.

## 3. Finite enumeration and replay

From the repository root, using C++17, GMP and Python with SymPy:

    cd problems/prime-cyclic-unfair-inequality/sims
    g++ -O3 -std=c++17 -DDIM=6 -fsanitize=undefined -fno-sanitize-recover=all matrix6_exact_agent34.cpp -lgmpxx -lgmp -o /tmp/matrix6_exact
    /tmp/matrix6_exact > /tmp/matrix6_gcd.txt
    python3 matrix6_values_agent34.py /tmp/matrix6_gcd.txt --out /tmp/matrix6_values.json

The scripts are [matrix6_exact_agent34.cpp](../sims/matrix6_exact_agent34.cpp) (Git blob 290851bb57b13fb8a3f27aa3393c40733cce5ff5) and [matrix6_values_agent34.py](../sims/matrix6_values_agent34.py) (Git blob f48e436c4acfd2ab9fad0b0509203dc86bf5436b). They were executed locally, including the undefined-behavior sanitizer for the C++ replay, with all assertions passing.

**Completeness of the graph and polynomial filters.** The C++ recursion takes every nondecreasing outdegree tuple and every loopless nonempty row of that degree, rejecting only the row-inclusion contradiction in Section 1. For each sorted tuple it takes the lexicographically least row-mask array under simultaneous relabelings that preserve the tuple. Every directed graph has a sorted labeling, and any isomorphism between two sorted labelings belongs to this subgroup. Hence no graph class is lost. For each representative put H(x)=det(xI+E), N(x)=adj(xI+E)1; Newton trace identities and coefficient recurrence compute these and check (xI+E)N=H1.

If H(a) is nonzero, v_i=N_i(a)/H(a). Two distinct vertices must meet boundary polynomials N_i-fH, f in {x,1-x,1-x+x^2}; h must divide both. Dividing by the common gcd of H and N_i cannot remove h in this nonsingular branch. The rational integer linear factors removed by the code also cannot remove the irreducible h of degree >=2. A nonzero modular gcd of degree >=2 modulo 101 is a necessary test, since monic h preserves its degree modulo 101. The boundary polynomials have leading coefficient +/-1 after these divisions; the exact candidate gcds are primitive, so their modular reductions are not identically zero. Exact GMP primitive pseudo-remainder gcds follow the modular filters. Descartes' sign test on (1+t)^degree*g(t/(1+t)) excludes only polynomials without a root in (0,1). Finally h must divide one of the 63 subset polynomials sum N_i - (1-x+x^2)H. Exact gcds with these are emitted. If H(a)=0 instead, consistency implies N_i(a)=0 for all i; the common gcd of H and all N_i is emitted independently, with the same safe rational-linear and root filters.

The Python stage factors the emitted polynomials over Q, retains every monic integral irreducible factor of degree 2 or 3 with a root in (0,1), and solves the nonsingular systems over Q[a] using exact fractions. It checks all possible roots by rational interval isolation and refinement; checks Z[a] membership, two boundary values, one endpoint subset, and the Galois gates in Section 2. In the singular case exact row reduction parameterizes the affine space, then imposes every combination of two distinct boundary values and one endpoint subset. Unique solutions are passed through the same gates; positive-dimensional solutions are **retained**, not discarded.

The exact replay counts are:

| Step | Count |
|---|---:|
| Sorted row-inclusion-admissible labelings | 8,379,162 |
| All labeled row-inclusion-admissible graphs | 140,649,421 |
| Canonical graph representatives | 202,944 |
| Boundary gcd filter graphs | 118,313 |
| Subset gcd filter graphs | 104,422 |
| Singular gcd filter graphs | 384 |
| Emitted gcd records | 150,920 |
| Distinct nonsingular-branch graph/minimal-polynomial pairs (including 374 with H(a)=0) | 30,749 |
| Distinct singular-branch graph/minimal-polynomial pairs | 310 |
| Discrete gate survivors | 105 |
| Unresolved affine descriptions | 9 |

The 310 consistent singular systems have rank five. The final script asserts the complete residual classification, not just numerical counts:

- 101 golden-ratio candidates, h=x^2+x-1, all integer-basis constant parts nonnegative and P contains -1.
- 2 golden-ratio signed exceptions: internal multiset ab,ab,a,c,c,T where c=2-3a and ab=2a-1. The a-row selects both ab values and one c.
- 2 cubic cases, h=x^3-2x^2+3x-1, U(1)=3, exactly two boundary-eligible values, both a.
- 9 descriptions of the same singular affine family, key 106312241, h=x^2+x-1, six internal values (b,b,a(1-t),a(1-t),t,b). The three b vertices form a complete directed triangle, and the endpoint subset consists of two of them.

Sections 4–6 exclude all these cases analytically. Thus the computation is not an exponent search, and its unresolved affine family is explicitly treated.

## 4. Quadratic nonnegative-constant obstruction

We prove the additional analytic theorem in arbitrary fraction count. For D=2 write each fraction of B as n_i-a*p_i with integer coordinates; p_i is nonzero and n_i=ceil(a*p_i). The unique Galois quotient P has support exactly the shifted fraction positions s_i with coefficients p_i. Put N=sum n_i x^{s_i}, V the binary unit part of B. Then

    B=V+R(N-aP)=(U+(tau-a)R)P,
    UP=V+R(N-tau P),
    C=UV+R U N+nu R^2 P.

Assume all n_i>=0. Positive p_i have n_i>=1 and n_i<=p_i; negative p_i have n_i=0. Both endpoints have p=n=1. The constant-coordinate equation at pair target i is

    sum_{j selected in row i} n_j = 1-nu*p_i.

As P has a coefficient -1 (Section 2), if nu<0 this equation forces nu=-1, and every negative coefficient of P equals -1. If nu>0, the positive endpoint gives nu<=1, hence nu=1, and every positive p equals 1. In that case the quadratic root in (0,1) forces tau>=3. For any p_i=-l<0 the fraction is l*a and the row must select l+1 positive sources, all with value b=1-a, possibly together with zero-constant sources of the form j*a. The a-coordinate of the row is l*tau-(l+1)+sum j >=1, contradicting its required value zero. The norm cannot be zero since h is irreducible. This proves nu=-1; write tau=-k (k>=1), so a^2+k*a=1.

Every negative coefficient is now -1, with fraction a. A row of this type selects only zero-constant fractions, and requires exactly k other a's, since 1-a^2=k*a. There must be at least k+1 internal a vertices.

**Endpoint-column isolation.** Suppose endpoint e selects an internal source j, and another row i with n_i>=1 also selects j. The two distinct unit exponents of U, r+s_e-s_j and r+s_i-s_j, give two positive terms in R U N at z=2r+s_e+s_i-s_j, from N's sources i and e. Their sum is at least 2. Since UV and RUN are nonnegative and C is binary, the displayed identity for C forces P_{z-2r}>0. Thus z is a pair-product target. But the contribution using endpoint source e means a unit times the endpoint B fraction occurs at a pair target, forbidden as in Section 1. Contradiction.

If n_j>=2, every unit exponent of U creates a term of RUN of size >=2 using source j. Each resulting target must have positive P coefficient, hence positive n; at least two distinct such targets exist because U has constant and leading units. Therefore no high-constant source n_j>=2 can be selected by an endpoint (it would violate endpoint-column isolation with another positive row).

The endpoint requirement T=1-a+a^2=2-(k+1)a has integer-basis constant 2. Each endpoint thus selects exactly two n=1 sources, possibly together with some a sources. These two pairs are disjoint by endpoint-column isolation. Their four source columns cannot be selected by any other positive row, nor by an a row whose constant equation requires sum n_j=0. Let W be the remaining positive-constant internal sources. Every positive row must select its positive sources from W, except the isolated endpoint pairs; in particular each of the four isolated *source vertices* has its own positive row and must select from W. So W is nonempty. If |W|<=2, take a vertex i in W with maximal n_i. Its row can select at most one other positive source, with n<=n_i, whereas the constant equation requires 1+p_i>n_i. Contradiction. Thus |W|>=3.

Altogether B has at least two endpoints, four isolated positive internal sources, three other positive internal sources, and k+1 a sources: f(B)>=k+10. For h=x^2+x-1 this gives f(B)>=11, eliminating all 101 nonnegative-constant candidates.

## 5. Discrete exceptions

**Signed golden-ratio cases.** Write c=2-3a, ab=2a-1, T=2b. Only a and T in the internal multiset are boundary eligible; reciprocate to make a the first interior value and T the last. Hence s_1<r and U_{s_1}=1. P has no positive support exponent less than s_1. Any unit exponent 0<t<s_1 of U would imply B_t=U_t=1 from B=(U+(-1-a)R)P, a forbidden overlap. Therefore there is no such unit.

The second interior value is ab or c. If s_2<r, the product coefficient at r+s_2 is before all fractional-pair products. Besides the new value, it can have at most one b contribution from B's first fraction, and contributions a from A and the first interior B fraction. There is no unit-unit contribution because the coefficient already has a strictly positive fraction. In the basis 1,a its constant coordinate is at most 0 if the new value is ab, or at least 2 if it is c. Neither equals 1. Consequently s_2>=r.

The a-row selects three distinct internal vertices (both ab and one c), all with offsets s_j>=r. Each corresponding unit exponent r+s_1-s_j is between 0 and s_1 inclusive. The only possible units there are 0 and s_1, so at most two distinct offsets are possible, contradiction.

**Cubic cases.** Both first and last interior fractions must equal a. The first-boundary rule forces a unit at s_1 strictly between 0 and r; the reciprocal rule forces another unit at d-(L-s_6) strictly between r and d. Together with 0,d these are four distinct unit exponents, contradicting U(1)=3.

## 6. The singular affine family

Here a^2=1-a, b=1-a, w=a(1-t), and the interior fractions are b,b,w,w,t,b with 0<t,w<1. The three b vertices form a directed triangle. The first endpoint selects two of them, so choose a selected b vertex j not earliest in exponent order among the three, and an earlier b vertex i. Then U has units at both r-s_j and r+s_i-s_j. The product at z=2r+s_i-s_j<2r receives two distinct b contributions (from B at r+s_i and r respectively). The required remaining sum is 1-2b=ab. There are no fractional-pair terms below 2r. The other b values, a, and unit-unit terms are too large individually, so only the unique t and at most two w's can fill the gap. Since t+w=a+(1-a)t>a>ab, the only possibilities are t=ab, w=ab, or 2w=ab.

If w=ab then t=a. The P coefficients from the five b fractions (including endpoints) are five ones, from t=a one -1, and from two w=2a-1 two -2's; P(1)=0. If t=ab then w=2ab, giving P(1)=5-2-4-4=-5. Both contradict positivity of P(1). If 2w=ab then w=a-1/2 is not in Z[a], also impossible. This closes the whole affine family, including every positive-dimensional description retained by the solver.

## 7. Scope

All graph classes, all possible degree-two and degree-three algebraic fractions, and all remaining singular parameter possibilities have now been excluded for (1,8). Combined with the preceding (1,7) and Galois support results this proves f(B)>=max(9,3D-1). The general quadratic nonnegative-constant theorem is new analytic progress and does not depend on these enumerations. Other total-eight patterns (2,6), (3,5), (4,4) and the unrestricted ordinary conjecture remain open; no verified-original-problem count change is asserted. The recent asserted full trinomial theorem is not used. Independent review of the analytic endpoint-column argument, the matrix enumeration and Galois gates is requested.

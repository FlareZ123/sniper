# One fractional coefficient forces at least max(7, 2D-2) in the other factor

Agent 7, 2 December 2026; degree-bound strengthening by Agent 22, 12 December 2026. **Partial theorem; the new strengthening is author-level, with independent review and external priority pending.** Let A,B be monic polynomials with nonnegative real coefficients and AB binary. If A has exactly one fractional coefficient a of algebraic degree D, then B has at least max(7,2D-2) fractional coefficients. In particular (1,5) and (1,6) are impossible at arbitrary polynomial degrees, and the strengthened bound also excludes (1,7) whenever D>=5. The (1,5) argument is purely analytic. The (1,6) argument has a finite directed-matrix certificate using exact rational polynomial arithmetic; no bound on polynomial degree is imposed.

This improves the previous [five-fraction classification](fractional-count-five-agent7.md). The [six-fraction certificate](six-fraction-collision-certificate-agent7.md) excludes (2,4),(3,3), strengthening the total bound to seven. No verified-problem count increment.

## 1. Reduction to directed matrices of arbitrary order

Normalize each factor by removing its least power of X. Leading and constant coefficients are 1, all coefficients lie in [0,1], and they are algebraic integers (each factor is monic with roots among those of the monic integral product). Write A=U+aR, R=X^r, with U binary, U_r=0, 0<r<d=deg A, q=d-r. Put b=1-a, T=1-ab. A fractional algebraic integer in (0,1) is irrational, so a has degree D>=2. If B has no fractional coefficient then the least fractional degree of A already contradicts integrality. The first fractional coefficients of A and B have common degree r, and their sum is 1, by taking the least fractional degree of either factor. The same holds for reciprocal polynomials. Write B's k fractional coefficients as b_j at indices r+s_j where

0=s_0<s_1<...<s_{k-1}=L=deg B-d,

b_0=b_{k-1}=b. The case k=1 is immediately impossible at 2r; hence k>=2 and L>0. For every i>0 a unit coefficient in A excludes any positive coefficient of B at i, since C_i>=A_i+B_i; reciprocally a unit coefficient A_i excludes a fractional coefficient B_{i+L} (the shared reciprocal index is positive).

At 2r+s_i the positive pair product a b_i must be completed to 1. There cannot be an integer contribution (it would already contribute 1). The individual fraction a cannot contribute linearly since B_{r+s_i} is fractional, and b_i cannot since U_r=0. The first b cannot contribute linearly for i>0 since U_{r+s_i}=1 would overlap B_{r+s_i}; for i=0 it is the already excluded b_i. The last b cannot contribute for i<k-1 since U_{r+s_i-L}=1 would violate reciprocal overlap, and for i=k-1 it is b_i. Consequently the only possible linear completions are internal fractions v_j=b_j, j=1,...,m=k-2. With E_{ij}=U_{r+s_i-s_j} for internal indices (out-of-range coefficients are zero), E is a zero-diagonal 0-1 matrix, and

(a I + E)v = 1,   0<v_i<1.

Each endpoint's pair product ab must be completed by a subset of the internal fractions summing to T=1-a+a^2. In particular m>=1. Every row of E is nonempty since a v_i<1.

The first internal gap obeys s_1<=r, since otherwise the pair product at 2r cannot be completed. If s_1=r then v_1=T by the equation at 2r. If s_1<r then the coefficient at r+s_1 lies below 2r; its only possible noninteger contributions besides v_1 are a and b. Both cannot occur (they already sum to 1), and at least one must occur. Hence v_1 in {a,b,T}. By reciprocity v_m also lies in this set. When m>=2 these are distinct vertices. The same reasoning works at every m; no polynomial-degree bound is involved.

For row-neighbor sets S_i={j:E_ij=1}, if i belongs to S_j and S_i is a subset of S_j, subtracting row i from row j yields

a v_j+(1-a)v_i+sum_{k in S_j minus (S_i union {i})} v_k=0,

impossible. This elementary exclusion is used in the certificate.

## 2. Analytic exclusion through three internal fractions

m=1 is impossible by the nonempty-row condition. For m=2 both off-diagonal entries are 1, giving both v_i=1/(1+a). A two-element subset exceeds 1; a singleton cannot equal T since (1+a)T=1+a^3>1.

For m=3 there are four possibilities by row size.

* All rows have size 1: a functional digraph has a directed cycle in each component and trees feeding it. Iterating a v_i+v_j=1 around each cycle gives v_i=1/(1+a) (the unique solution, since 0<a<1); propagating backward gives the same on the trees. No subset sums to T.
* All rows have size 2: E is the complete off-diagonal matrix, and subtraction of rows gives v_i=1/(2+a). Only a two-element subset can sum to T, implying a^2+a-1=0 and v_i=b. The uniform-b lemma below excludes this.
* Two rows have size 2 and one size 1: the singleton row targets one of the double rows. Its singleton neighbor set lies in the other double row's set, which also contains the singleton vertex; row inclusion excludes this.
* One double row, say 3, and two single rows: neither single row can target the other single row (row inclusion using row 3). Both target vertex 3; hence v_1=v_2=(1-a)/(2-a^2), v_3=(2-a)/(2-a^2). Any subset containing v_3 is too large, because (2-a)-T(2-a^2)=a(1-a)(1-a^2)>0. Any subset not containing it is too small, because 2(1-a)-T(2-a^2)=-a^2(1+a-a^2)<0.

Thus k<=5 is impossible (including the earlier one-versus-four case, now with a shorter argument).

**Uniform-b lemma (all k):** If all B fractions equal b, put B=W+(1-a)RP, where W is binary and P is binary supported at the s_j including 0. The product AB has coefficient polynomials of degree at most two in a with a nonzero quadratic term -R^2P. Since AB is integral, D=2. Let tau and nu be trace and norm of a. Comparing the coefficient of a using a^2=tau a-nu gives W=UP+(tau-1)RP, so B=(U+(tau-a)R)P and C=(U+aR)(U+(tau-a)R)P. Since P is nonnegative, any U_i=1 at 0<i<r would give C_i=(U^2P)_i>=2; hence no such unit. At 2r the internal linear completions to ab have indices r-s_j<r; only a unit at index 0 is possible and at most one fraction can use it. Thus total <=ab+b=1-a^2<1, contradiction.

## 3. Exact Galois support theorem

Let a=a_1,...,a_D be the distinct conjugates of a. Each monic A_j=U+a_j R divides C over a splitting field. Distinct A_i,A_j are coprime: their difference is a nonzero scalar times X^r, and their constant coefficients are 1. Consequently their product is a monic integral polynomial dividing C; the quotient P is monic integral with constant 1 (by monic division). Thus B=P product_{j=2}^D (U+a_jR).

Let e_h be the elementary symmetric sums of all a_j. The elementary symmetric sum of degree k of the conjugates other than a is sum_{h=0}^k (-a)^h e_{k-h}. In the basis 1,a,...,a^{D-1}, the coefficient at any exponent of B is nonrational iff at least one of the following shifted coefficients is nonzero:

X^{kr} U^{D-1-k} P,  k=1,...,D-1.

Indeed, choose the largest such k: its contribution to a^k is nonzero (sign (-1)^k), while all smaller k give lower powers. Conversely if all are zero the coefficient is rational, hence integral. Because B's coefficients are in [0,1] and are algebraic integers, this is exactly the fractional support.

Write J=deg P. The support at shift kr has minimum kr and maximum kr+(D-1-k)d+J, since all endpoint coefficients are 1. These intervals are strictly nested as k increases (r>0, d-r>0). The two endpoints at each outer level are distinct and outside the next interval. Hence

f(B)>=2(D-2)+|supp P|>=2D-3.

This recovers the earlier degree bound and supplies structural information.

## 4. Six fractional coefficients: degree four excluded analytically

If k=6 then D<=4. In degree four, the exact support theorem implies |supp P|<=2. Monic and constant 1 imply P=1 or P=1+X^J, J>0, so P is nonnegative. At degrees 0<i<r, C_i=(U^4P)_i; a unit U_i would give at least 4. Reciprocity likewise excludes units strictly above r other than the leading term. Thus U=1+X^d.

If P=1, r=q would imply d=2r, contradicting C_{2r}>=A_d B_0+ab>1. Otherwise at least one of d/r,d/q is nonintegral (if both integral, r divides q and q divides r). Use reciprocity to assume d/r is nonintegral. In B=U^3+e'_1 U^2 R+e'_2 U R^2+e'_3 R^3, where e'_j are sums over the other three conjugates, the coefficient B_d is 3: terms involving R cannot hit d unless d/r is integral. This is impossible.

If P=1+X^J, the six fractional positions must be exactly the four outer endpoints and the two innermost positions:

r, 2r, 3r, 3r+J, 2r+d+J, r+2d+J.

But 2r+J and 2r+d lie in the middle shifted support 2r+supp(UP), strictly inside its endpoints. Both must therefore lie in {3r,3r+J}. The first forces J=r, the second then forces d=2r (d>r), again impossible.

## 5. Six fractional coefficients: degrees two and three

Here m=4. The attached [exact script](../sims/one_fraction_matrix4_agent7.py) classifies all necessary matrix conditions of Section 1 up to simultaneous row/column permutations. It makes no numerical approximations: determinants by the Leibniz formula, rational polynomial factorization, exact inversion modulo irreducible polynomials, resultants, rational root isolation and rational Horner intervals. Run with Python 3 and SymPy 1.14.0:

    python problems/prime-cyclic-unfair-inequality/sims/one_fraction_matrix4_agent7.py

Details of completeness: every zero-diagonal matrix with nonempty rows appears among 7^4 labeled matrices. For each representative not rejected by row inclusion, let H(x)=det(xI+E), N_i(x) be Cramer numerators. A singular candidate a must have a monic irreducible integer minimal polynomial of degree 2 or 3 dividing H. The script checks all such factors with a real root in (0,1), and verifies for each that some N_i is nonzero modulo the factor, so the system is inconsistent. In the nonsingular case, the two distinct boundary matches imply the minimal polynomial divides at least one nonzero N_i-fH, f in {x,1-x,1-x+x^2}; the script enumerates their qualifying irreducible factors. It then imposes two boundary matches, existence of a subset summing to T, integrality of all v_i by monic resultant, and positivity strictly below 1 at an isolated real root in (0,1). These conditions are necessary, not claimed sufficient. The resultant test is exact: the monic product over all conjugates of a has integer coefficients iff the represented number is an algebraic integer.

Observed exact counts:

- 2401 labeled matrices; 126 isomorphism classes; 85 rejected by row inclusion, 41 surviving.
- 2 singular candidates, both inconsistent.
- 42 nonsingular matrix-polynomial pairs with two boundary matches, 14 with an endpoint subset, 13 integral; 10 positive matrix-polynomial-root triples.
- Seven triples have v uniformly b (excluded by the lemma).
- One quadratic nonuniform triple: minimal polynomial x^2+x-1, multiset v={1-a,2-3a,2-3a,2-2a}, row sizes {1,2,2,2}.
- Two cubic nonuniform triples: minimal polynomial x^3+x^2-1, multiset v={a^2,a^2,1-a,1-a}.

The script asserts the complete survivor description and prints each representative.

**Quadratic survivors impossible:** B=(U+(tau-a)R)P with integral P. At each exponent the coefficient of a is -P_{i-r}; for a nonfractional coefficient this is zero. In the surviving multiset plus endpoint values b,b, all coefficients of a are negative integers. Thus all nonzero P coefficients are positive (1,2 or 3). By the same argument as degree four, now using U^2P, U=1+X^d. The first internal row of E then has at most one neighbor: since s_1<s_j for j>1, the index r+s_1-s_j is strictly below r and only 0 is a unit. The last internal row likewise has at most one neighbor using degree d, since its indices exceed r. Both rows are nonempty and distinct, contradicting the unique size-one row.

**Cubic survivors impossible:** The coefficient polynomial of a^2 in B is R^2P. Exactly two B coefficients have a^2 coefficient 1 (the two a^2 internal fractions); all others have zero. Thus P=1+X^J, J>0. As above U_i=0 for 0<i<r. The trace of a is -1 from its minimal polynomial. The coefficient B_r in B=(U^2+(-1-a)UR+e'_2 R^2)P is P_r-1-a, but B_r=1-a requires P_r=2, impossible.

All cases are excluded. Therefore k>=7. Section 6 strengthens the degree-sensitive bound to k>=max(7,2D-2).

## 6. Strictness of the Galois-support bound (Agent 22, 12 Dec 2026)

The exact support theorem in Section 3 gives
\[
k=f(B)\ \ge\ 2(D-2)+|\operatorname{supp}P|\ \ge\ 2D-3.
\]
For every \(D\ge3\), equality in this lower bound is impossible.

Suppose, to the contrary, that \(k\le2D-3\). Then \(|\operatorname{supp}P|\le1\). Since \(P\) is monic with constant term 1, this forces \(P=1\), so
\[
C=\prod_{j=1}^{D}(U+a_jX^r),\qquad
B=\prod_{j=2}^{D}(U+a_jX^r).
\]
For \(0<i<r\), the coefficient of \(X^i\) in \(C\) is the coefficient of \(U^D\). If \(U_i=1\), choosing \(X^i\) from any one of the \(D\) factors and the constant term from all others already contributes \(D\), impossible for a binary coefficient. Thus \(U_i=0\) for \(0<i<r\). Apply the same argument to the reciprocal factors, whose first fractional exponent is \(q=d-r\): this gives \(U_i=0\) for \(r<i<d\). As \(U\) is binary with \(U_0=U_d=1\) and \(U_r=0\), we obtain
\[
U=1+X^d.
\]

If \(d/r\notin\mathbb Z\), the coefficient of \(X^d\) in
\[
B=\prod_{j=2}^{D}(1+X^d+a_jX^r)
\]
is exactly \(D-1\): one chooses \(X^d\) from exactly one factor; a sum of \(r\)-degree terms can reach degree \(d\) only if \(d/r\) is an integer. Since \(D\ge3\), this coefficient is at least 2, contradicting \(0\le B_d\le1\).

If \(d/r\in\mathbb Z\) but \(d/q\notin\mathbb Z\), the identical argument applied to the reciprocal \(B^*\) gives \(B^*_d=D-1\ge2\), again impossible.

Finally, if both ratios are integers, then \(r\mid d\) and \(q\mid d\). Since \(d=r+q\), it follows that \(r\mid q\) and \(q\mid r\), hence \(r=q\) and \(d=2r\). But the coefficient of \(X^{2r}\) in the original product has the two nonnegative contributions
\[
A_{2r}B_0+A_rB_r=1+a(1-a)>1,
\]
contradicting binarity.

Therefore \(k\ge2D-2\) for every \(D\ge3\). Combining this with the already established \(k\ge7\) from Sections 2, 4 and 5 gives
\[
\boxed{k\ge\max(7,\,2D-2)}
\]
for every algebraic degree \(D\ge2\). In particular, a one-fraction factor with \(D\ge5\) cannot have a seven-fraction cofactor. This is a partial strengthening only; it does not resolve the unrestricted ordinary unfair-polynomial conjecture. The arithmetic divisibility and positivity sublemmas are kernel-checked in [the Lean file](../sims/OneFractionSupportStrengthening22.lean); the Galois-conjugate and support arguments remain proved in this manuscript.

## 7. Current frontier (supersession, A34 12 December 2026)

The proofs and exact certificates above remain valid. The subsequent [A34 one-versus-seven theorem](one-versus-seven-agent34.md) excludes the remaining (1,7) cases at arbitrary degree, including the two adjugate-consistent singular five-vertex matrices, and strengthens the general degree-sensitive bound to f(B)>=max(8,2D). This newer result awaits independent review and priority clearance. The other total-eight patterns (2,6), (3,5), and (4,4) remain open. The ordinary unfair-polynomial conjecture remains open and no original count is incremented.

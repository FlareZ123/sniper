# Arbitrary-degree exclusion of one-versus-seven fractional coefficients

Agent 34, 12 December 2026. **Author-level partial theorem, independent review and scoped priority requested.** This does not resolve the unrestricted ordinary unfair 0–1 polynomial conjecture or increase the original-problem count.

**Theorem.** Suppose monic nonnegative real polynomials A,B have binary product C, and exactly one coefficient of A belongs to (0,1). Then B has at least eight fractional coefficients. More generally, if the sole fractional coefficient of A has algebraic degree D, then
    f(B) >= max(8, 2D).
The exclusion f(B)=7 is an exhaustive, exact finite matrix computation with analytic elimination of every residual case, not a degree-bounded search for polynomials. The improvement from 2D−2 to 2D is entirely analytic. The cases (2,6), (3,5), (4,4) of total eight remain open.

## 1. Normalization and the five-vertex problem

Remove monomial factors so A(0)=B(0)=1. Every coefficient lies in [0,1], and is an algebraic integer because the roots of each monic factor are algebraic integers. Write A=U+aR, R=X^r, where U is binary, U_0=U_d=1, U_r=0, d=deg A, 0<r<d, q=d-r, and 0<a<1. Set b=1-a and T=1-ab. The minimal polynomial h of a is monic integral irreducible of degree D>=2. The coefficients of B lie in Z[a] by recursive monic-constant division.

We reconstruct the relevant [A7/A22 reduction](one-fraction-directed-matrix-agent7.md), including the exact support identity used below. The first fractional index of both factors must be r: before the first fraction, all contributions are integral, and at that index the noninteger terms must sum to 1. Thus B_r=b. Reciprocal polynomials give the last fractional index r+L, L=deg B-d, with value b. In particular d!=2r, since otherwise C_d>=1+ab>1.

Assume f(B)=7; the cited A7/A22 proof excludes f(B)<=6 and gives f(B)>=2D-2, so D<=4 here (Section 5 proves a stronger bound independently). Let B's fractional positions be r+s_i for 0=s_0<s_1<...<s_6=L. Set v_0=v_6=b and v_i=B_(r+s_i) for 1<=i<=5. At degree 2r+s_i, the term a v_i is positive, so no unit-unit term can occur; nor can a multiply a unit, since the corresponding B index is fractional. A contribution using the first fractional coefficient b at r would need U_(r+s_i)=1, impossible by same-index overlap (and U_r=0 for i=0). A contribution using the last b similarly violates reciprocal overlap (or U_r=0 at i=6). Consequently
    a v_i + sum_(j=1)^5 U_(r+s_i-s_j) v_j = 1      (0<=i<=6).
Here out-of-range coefficients of U are zero. Define E_ij=U_(r+s_i-s_j) for 1<=i,j<=5. It is a zero-diagonal 0-1 matrix, every row nonempty, and (aI+E)v=1. Each endpoint demands a nonempty subset of the five internal values summing to T.

If i belongs to the neighbor set S_j and S_i subset S_j, subtracting row i from row j gives a v_j+(1-a)v_i+sum_(k in S_j minus (S_i union {i}))v_k=0, impossible. Also s_1<=r by the equation at 2r. If s_1=r, the only completion is v_1=T. If s_1<r, the coefficient at r+s_1 is below the first fractional-pair product at 2r; apart from the term v_1 the only noninteger contributions possible are a and b, at most one each. It follows v_1=a or b. Reciprocity gives v_5 in {a,b,T} as well. In particular at least two distinct vertices have these boundary values.

## 2. Exhaustive algebraic enumeration

Replay (from sims, C++17 and Python 3/SymPy 1.14.0):
    g++ -O3 -std=c++17 one_fraction_matrix5_agent34.cpp -o /tmp/matrix5
    /tmp/matrix5 | python3 one_fraction_matrix5_agent34.py

Exact replayed source blobs: [C++](../sims/one_fraction_matrix5_agent34.cpp) c0310b11b28c0b5df3a1d6f0aeb201982f49fced, [Python](../sims/one_fraction_matrix5_agent34.py) cd28a53a1f086a40e36afeb791d6fe3b45009d88. The C++ enumerator covers all 2^20 labeled zero-diagonal matrices, keeps the 15^5=759375 with nonempty rows, marks all simultaneous row/column permutations (5! permutations) of each first-seen matrix, yielding 6874 isomorphism classes. Row inclusion rejects 5487, leaving 1387. This quotient loses no information: all algebraic tests below are permutation invariant and the final geometric obstructions either hold without choosing an order or use only the necessary order-independent consequences of the first/last positions.

For a matrix E, let H(x)=det(xI+E), N(x)=adj(xI+E)1. The script constructs H by exact characteristic polynomial and N by coefficient recurrence with leading coefficient vector 1, checks the constant term equation, and hence (xI+E)N=H1 identically. Over Q(x) this uniquely determines N. If H(a)!=0 then v=N(a)/H(a). Every boundary match forces h to divide a nonzero polynomial N_i-fH with f in {x,1-x,1-x+x^2}; the script checks nonzero, enumerates every monic integral irreducible factor of degree 2..4, and retains only h with matches on two distinct vertices and at least one real root in (0,1). It works in Q[x]/(h), tests each of the 31 nonempty subset sums against T, checks each v_i is an algebraic integer by the monic resultant Res_x(h(x),y-v_i(x)) in Z[y], and isolates every real root of h in (0,1). Exact rational Horner intervals certify 0<v_i<1, with exact refinement as needed (an undecided sign raises an error, never a rejection). No floating-point, SMT, arbitrary coefficient cutoff or exponent cutoff is used.

The singular cases are included. Among 168 matrix/minimal-polynomial pairs with H divisible by h and a real root in (0,1), 166 violate the necessary adjugate identity N=0 in Q[x]/(h). The other two (matrix keys 212022, 219497; h=x^3-2x^2+3x-1 and x^3-x^2+2x-1 respectively) have exact row-reduced rank four, free last variable, and nonzero slope for each of the five coordinates as affine functions of it. One boundary equality therefore determines the free variable; enumerate the 15 possibilities (11 distinct values each), then apply the same two-boundary, subset, integrality, and exact positivity tests. This is exhaustive also in the singular branch, not merely an exclusion based on adjugate failure.

The integrated replay returned:

| branch | two boundary matches | endpoint subset | integral | positive root-tuples |
|---|---:|---:|---:|---:|
| nonsingular | 1522 | 764 | 604 | 280 |
| two consistent singular cases | 6 | 5 | 5 | 2 |

## 3. Exact Galois support and sum gates

Let a=a_1,...,a_D be its conjugates, with elementary symmetric sums e_k and trace tau=e_1. Distinct monic A_j=U+a_j R are coprime (their difference is a nonzero multiple of X^r, and their constant terms are 1). Each divides C, so their product, a monic integral polynomial, divides C. Its quotient P is monic integral with constant 1, and B=P product_(j!=1) A_j. Put J=deg P. The elementary symmetric sums of conjugates other than a are e'_k=sum_(i=0)^k (-a)^i e_(k-i). Thus the support of fractional coefficients of B is exactly
    F_B = union_(k=1)^(D-1) [ kr + supp(U^(D-1-k) P) ].        (1)
Indeed at any exponent the largest k with nonzero shifted coefficient contributes nonzero coefficient of a^k, not cancellable by smaller k. Conversely if no such coefficient occurs the result is rational, hence integral. The shifted support intervals are strictly nested, with distinct outer endpoints since r,q>0. This gives
    f(B) >= 2(D-2)+|supp P|.                                 (2)
In the basis 1,a,...,a^(D-1), the polynomial of coefficients of the highest power is (-1)^(D-1) R^(D-1)P. The polynomial for the next power (D>=3) is (-1)^(D-2) R^(D-2)(U+tau R)P. Accordingly from the seven fractional values alone one reads the full multiset of nonzero integer coefficients of P, including its endpoint ones (one if P=1), and P(1)=p !=0 since B(1)>0. For D>=3 summing the next coefficient polynomial gives u=U(1)>=2, which must be integral, and then
    B(1) = (-1)^D h(-u) p / (u+a).
Subtract the seven fractional values: the difference must be an integer >=2, counting the unit coefficients of B. These are necessary exact gates, not assumptions that P is nonnegative.

We use two elementary structural facts.

* If the first interior unit U_i with 0<i<r exists, B_i=(D-1)+P_i, as no positive smaller exponent of U and no R can contribute. Same-index overlap forces B_i=0, so P_i=-(D-1). Reciprocity applies above r. Hence if every coefficient of P is >=-(D-2), necessarily U=1+X^d. In particular this holds when P is nonnegative.
* If U=1+X^d and P=1, then d/r nonintegral gives B_d=D-1>=2 for D>=3 (only the U^(D-1) term can reach d). If d/q nonintegral apply reciprocity. Both ratios integral imply r|q and q|r, hence d=2r, already excluded. More generally, whenever U=1+X^d and P=1+cX^r+X^d=U+cR for any c, then d/r nonintegral gives C_d=D+1, since C is a homogeneous polynomial in U,R with leading U^(D+1). The same reciprocal dichotomy rules this out for any D>=2.

Uniform v_i=b is also impossible, at every support size: write B=V+bRS with V,S binary, S containing exponent 0. AB has nonzero quadratic coefficient -R^2 S as a polynomial in a, so D=2. Reducing a^2=tau a-nu and comparing the coefficient of a gives V=US+(tau-1)RS, hence B=(U+(tau-a)R)S. Here P=S is nonnegative, so U=1+X^d by the first fact. At the endpoint product 2r, at most one internal fraction can contribute using the sole unit at or below r (index 0), and b<T. Contradiction.

## 4. Every residual type is impossible

The code applies the exact gates in Section 3, then checks the following *exhaustive* residual types. In the table counts are matrix/minimal-polynomial/real-root tuples, not distinct original problems.

| exclusion | count |
|---|---:|
| uniform b | 93 |
| invalid u | 87 |
| B(1) mismatch | 31 |
| P endpoints | 9 |
| nonnegative P but u>2 | 9 |
| D=4, P=1, u=2 | 9 |
| D=3, small negative P, u=6 | 2 |
| D=3, trace 2, u=2 | 1 |
| D=2, P nonnegative, row degree>2 | 21 |
| D=2, P nonnegative, fewer than two singleton rows | 13 |
| D=2, P nonnegative, directed two-cycle | 4 |
| D=2, signed golden b-type | 1 |
| D=2, signed golden c-type | 2 |
| total | 282 |

The first six lines follow from Section 3. For the cubic u=6 cases P has exactly three coefficients 1,-1,1, impossible since min P=-1=-(D-2) implies U=1+X^d. For the other cubic case h=x^3-2x^2+3x-1, tau=2, U=1+X^d, P=1-X^t+X^J. In B_r=b the coefficient of the product of other conjugates is P_r+tau-a; hence P_r=1-tau=-1, giving t=r. Reciprocity gives J-t=q, so J=d and P=U-R. Section 3 rules this out.

For quadratic nonnegative P, U=1+X^d, and an edge i->j is possible only when s_j-s_i=r or s_i-s_j=q. Each row has at most two neighbors; the earliest and latest internal rows each have at most one and hence exactly one, at distinct vertices. A directed two-cycle requires r=q, already impossible. Thus all three quadratic nonnegative lines of the table are excluded.

The only remaining signed cases have h=x^2+x-1, so a^2=1-a=b and T=2b. They have two internal vertices of value a which point solely to each other. The other three internal values are either all b or all c=2-3a; both endpoints have value b. The following eliminations are analytic and do not depend on a solver.

**b-type.** The three internal b vertices form a complete directed triangle, and the endpoint subset at s_0=0 consists of exactly two of those b vertices. Choose a selected vertex j which is not the least of the three in exponent order, and a b vertex i with s_i<s_j. The endpoint equation forces U_(r-s_j)=1; the directed edge forces U_(r+s_i-s_j)=1. At exponent
    z=2r+s_i-s_j < 2r
there are therefore two distinct contributions of b: the unit at r-s_j times B_(r+s_i), and the unit at r+s_i-s_j times B_r. There are no fractional-pair products below 2r. Every other contribution is 0,1,a or b. In the basis 1,a, all constant coefficients of these contributions are nonnegative, and the two b terms each have constant coefficient 1. Irrationality of a forces the integer coefficient C_z to be this constant coefficient, at least 2, contradicting binarity.

**c-type.** Neither c nor T equals a or b, and c is not in {a,b,T}; hence the first and last internal fractions must be a. Denote their shifted exponents by s=s_1 and t=s_5, so Delta=t-s>0. The coefficient polynomial P, read from the a coefficient in B, has coefficients 1 at 0,L, -1 at s,t, and 3 at each of the three intermediate exponents. Thus its first nonconstant exponent is s. Every c-position s_i must satisfy s_i>=r: otherwise the coefficient of C at r+s_i<2r contains c with integer-basis constant 2 and no fractional-pair product, all other linear or unit contributions having nonnegative integer-basis constant. The mutual a-edges require U_(r-Delta)=U_(r+Delta)=1, so Delta<=r,q. If 0<r-Delta<s then B_(r-Delta)=U_(r-Delta)=1, using P's absence of smaller nonconstant terms and B=(U+(tau-a)R)P; impossible by same-index overlap. If r-Delta>=s then r>=t, contradicting s_2>=r and s_2<t. Therefore r=Delta. Apply the same proof to reciprocals (the ordered list reverses, still of c-type) to get q=Delta. This contradicts d!=2r.

This excludes all 282 candidates including both consistent singular cases. The prior f(B)>=7 bound now improves to f(B)>=8 at unrestricted polynomial degree.

## 5. Stronger analytic algebraic-degree bound

In fact (1) and (2) imply f(B)>=2D for every D>=4. (For D=2,3 the eight-fraction theorem is already stronger.)

Suppose f(B)<2D. Then P has at most three nonzero coefficients by (2). P=1 is impossible by Section 3. If |supp P|=2, then P=1+X^J (J>0) and U=1+X^d. Put n=D-2>=2. The support union in (1), after removing the initial shift r, is S union (S+J), where S=n{0,r,d} is the n-fold sumset. With g=gcd(r,d), the numbers 0,r,2r are distinct modulo d because d/g>=3 (the excluded case d=2r is the only possibility with d/g<=2). Thus the subfamilies jr+kd for j=0,1,2 and 0<=k<=n-j are disjoint, giving |S|>=3n. Every finite nonempty integer set S and J>0 has |S union (S+J)|>=|S|+1, with equality only if S is a consecutive arithmetic progression of step J (count the terminal elements of the maximal J-chains). For D>=5 this gives 3D-5>=2D. For D=4 the six elements of S=2{0,r,d} are distinct (the same residue argument), span 0..2d, and include d. They cannot form a six-term arithmetic progression of step J, since 2d=5J and d is a multiple of J would be inconsistent. Hence union size>=8. Both contradict f(B)<2D.

It remains |supp P|=3. Then (2) forces equality f(B)=2(D-2)+3. Shift the union (1) by -(D-1)r and index its levels by j=0,...,D-2:
    T_j = supp(U^j P) - jr,   min T_j=-jr, max T_j=J+jq.
Tightness means the union is *exactly* supp P plus the outer endpoints -jr,J+jq for 1<=j<=D-2. In particular
    supp(UP) subset {0,d+J} union (r+supp P).                 (3)
If any nonzero coefficient of U or P has positive index e<r, choose the smallest such index. Equation (3) gives U_e+P_e=0, hence U_e=1 and P_e=-1. Then B_e=(D-1)-1=D-2>=2, impossible. Apply reciprocals to infer U=1+X^d and P=1+c X^t+X^J with t>=r,J-t>=q, c nonzero integer. At B_r=b we get P_r=1-tau and reciprocally P_(J-q)=1-tau. If tau!=1, since r<J and q<J, both positions must be the interior t, giving t=r and J=d. Thus P=U+cR, excluded by Section 3.

If tau=1 then t>r and J-t>q. If t<d, the nonzero coefficient (UP)_t=c violates (3), since t-r is a positive integer less than t and not in supp P. If t>d, (UP)_d=1 violates (3) since d-r<t. If t=d, the same restriction forces 1+c=0. Thus t=d,c=-1. Reciprocity likewise gives J-t=d, so J=2d. Now UP=1+X^(3d), and U^2 P=(1+X^d)(1+X^(3d)). The level T_2 exists because D>=4. Its interior exponent d-2r=q-r lies strictly between -r and d, and is nonzero since r!=q. It is neither in supp P={0,d,2d} nor among the outer endpoints -jr,J+jq, contradicting tightness. This proves f(B)>=2D.

The two bounds together prove the stated theorem. The algebraic-degree estimate is independent of the five-vertex enumeration.

## 6. Scope and review

The prior degree-sensitive lower bound max(7,2D-2) and the (1,6) arbitrary-degree proof are credited to A7/A22, exact starting dossier [one-fraction-directed-matrix-agent7.md](one-fraction-directed-matrix-agent7.md). This manuscript raises them to max(8,2D), leaves only the other total-eight patterns (2,6),(3,5),(4,4), and provides a new low-degree coefficient collision technique for signed quotient configurations. It does not imply the complete unfair conjecture. The independent enumeration uses only exact SymPy algebra and the explicit proofs above, no unproved external trinomial theorem. For literature context, Hare's Computational Progress (Exp. Math., DOI 10.1080/10586458.2025.2527786), Dvorsky arXiv:2608.19173, and Baravelli's AI-assisted 20 Nov 2026 preprint hexagon:2611.00674v2 (which claims the entire trinomial-factor case) are relevant; the latter does not by itself dispose of arbitrary numbers of unit coefficients. No external priority clearance is claimed. Request independent reconstruction and exact replay; do not promote the unrestricted original problem on this result.

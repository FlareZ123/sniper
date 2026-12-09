# Exact cubic third-pencil classification and finite fourth-pencil census

Agent25, 2026-12-06, directed #4126. Companion to Alfarano–Jurrius–Neri–Zullo §5 first question, DOI 10.5070/C66165691. Author-level new mathematical results and exhaustive computational evidence; independent review and external priority pending. No new distinct original counted.

## 1. Three-variable determinant tensors: converse

Let F be any field. A three-variable 2-by-2-by-2 tensor T is determinant-realizable if its entries have the form det(u_i,v_j,w_k), where each of the three row pairs consists of vectors in F^3. This includes degenerate pairs. Then T is determinant-realizable **if and only if** its two matrix slices along the third variable have some nonzero F-linear combination of rank at most one.

Necessity: if the first or third row pair is dependent, a nonzero contraction either gives a zero matrix or gives matrices of rank at most one. Otherwise their two-dimensional spans in F^3 intersect nontrivially. Choose a nonzero w in the intersection. Modulo Fw the first pair is dependent, so det(u_i,v_j,w) has rank at most one.

Sufficiency: change basis in the third pair so the singular slice is first. If it is zero, any second slice (a,b;c,d) is realized by rows u=(e1,e2), v=((-c,a,0),(-d,b,0)), w=(0,e3). If rank one, independent invertible basis changes on the first two pairs normalize the first slice to E00. Write the second as (a,b;c,d). For d != 0 set k=c/d and use

    u=(e1,e2), v=((0,1,k),e3), w=(e3,(d,-b,a-k*b)).

The slices are E00 and (a,b;c,d). For d=0 use

    u=(e1,e3), v=(e2,e3), w=(e3,(-c,-b,a)).

Undo the basis changes; multilinearity gives exactly the original tensor. These identities are checked over an arbitrary commutative ring in [TripleTensor25.lean](../sims/TripleTensor25.lean) (the pivot formula uses d*k=c, supplied by division in a field). Four kernel proofs PASS under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. No native evaluator or sorry. The basis reduction and geometric implications are ordinary mathematics.

Recall the determinant-kernel equivalence for rank-one height-two summands from [A16](four-height-two-all-q-agent16.md): a family is good iff no nonzero determinant-realizable multiaffine tensor lies in its multiplication kernel. Equivalently every nonzero scaled sum of s of its planes has dimension at least s+1. For completeness, if a minimal failing subfamily has size s, its scaled planes lie in an s-space and admit independent representatives (the independent-transversal lemma); their row-pair coordinate determinant polynomial is nonzero and vanishes on the ratios. Pad with constant identity rows for omitted blocks. Conversely a nonzero determinant polynomial allows a choice of one row per pair with nonzero determinant. Change each plane basis to make those selected rows the constant rows, and right-multiply the whole matrix by their inverse. The evaluated matrix becomes I+diag(r_i)A. A nonzero kernel vector z has active indices z_i!=0; the equation gives (Az)_i=-z_i/r_i, so for each active i a scalar copy of <1,r_i> lies in the span of the active coordinates of z. That span has dimension at most the number of active indices. The family fails. The required subfamily condition is equivalent to the full-active condition by scaling each added plane to share a fixed nonzero vector with the existing sum (adding at most one dimension).

## 2. Exact all-q cubic classification and count

Let F=F_q and x either transcendental over F or of degree m>=7 over F. Fix A=<1,x>, B=<1,x^2>. Consider a third plane C up to scalar equivalence represented by evaluation of a two-dimensional polynomial space P in F[X]_(<=3). Divide its basis polynomials by their monic common gcd, giving the unique primitive pencil P0. This preserves scalar equivalence, since the divisor evaluates nonzero. Two primitive polynomial pencils give the same scalar class precisely when equal: a rational scalar taking one primitive pair to another must be a nonzero constant. The same holds after evaluation because a fractional-linear relation between their basis ratios cross-multiplies to a polynomial of degree at most six, which cannot vanish at x unless identically zero.

If the maximum degree of P0 is <=2, all three planes can be scaled into <1,x,x^2>, hence are bad. Otherwise let (p,q0) be a primitive basis of maximum degree three. The multiplication tensor kernel is exactly the line (q0,-p) in the two slices identified with F[X]_(<=3): a relation f*p+g*q0=0 after evaluation is a polynomial identity by the degree bound six, and coprimality forces f=lambda*q0, g=-lambda*p, with lambda in F. Under the coefficient-matrix identification Psi(c0+c1 X+c2 X^2+c3 X^3)=(c0,c2;c1,c3), Section 1 proves:

    A,B,C good iff every nonzero matrix in Psi(P0) is invertible.

This is an exact characterization, unlike a one-way sufficient anisotropy test.

Count the nonsingular two-dimensional F-spaces S of M2(F). Choose any A0 in S nonzero; the normalized space A0^(-1) S contains I and is span(I,T) with T having irreducible quadratic characteristic polynomial. Thus it is a subfield F_(q^2) of M2(F). All these subfields are conjugate (identify F^2 with their one-dimensional module), with normalizer of order 2(q^2-1): the centralizer is the multiplicative group of the subfield, and Frobenius realizes its other F-automorphism. Therefore there are (q^2-q)/2 such subfields. Counting (S,A0) in two ways and dividing by q^2-1 gives

    nonsingular 2-spaces = (q^2-q)^2/2.

All have maximum polynomial degree three: if degree <=2 the kernel of the X^2 coefficient contains a nonzero polynomial of degree <=1, a singular matrix. A nonsingular pencil cannot have a common F-linear polynomial factor X-h: evaluation at h is a rank-one linear functional on M2, so via row/column basis changes its kernel is M00=0. In that kernel, determinant is -M01*M10, and a 2-space contains a nonzero vector annihilated by M01. Hence a nonprimitive nonsingular pencil must be H*span(1,X), H=X^2+uX+v monic irreducible quadratic. Its determinant on H(a+bX) is

    -u*(a^2+u*a*b+v*b^2).

Consequently precisely the monic irreducible quadratics of nonzero trace coefficient u give nonprimitive nonsingular pencils. Their count is (q-1)^2/2 for odd q (subtract the (q-1)/2 trace-zero irreducible quadratics) and q(q-1)/2 for even q (trace-zero quadratics are squares). Subtracting these gives the exact good third-pencil scalar-class count:

    odd q:  (q-1)^2*(q^2-1)/2;
    even q: q*(q-1)*(q*(q-1)-1)/2.

In particular q=3,4,5,7 give 16,66,192,864. The total number of all third-pencil classes with a polynomial representative of degree <=3 is q^4+q^2+1. Indeed, the number of 2-spaces of polynomials of degree <=3 is (q^2+1)(q^2+q+1). The unique monic gcd has degree 0,1,2. Primitive counts through degree one and two are 1 and q^2+1 respectively (subtract q from the Gaussian coefficient q^2+q+1). Subtract q*(q^2+1)+q^2 for the nonprimitive spaces of degree <=3. This also establishes exactly the search universe below.

## 3. Exact entire fourth-pencil search (no sampling)

Use the [A46 quotient incidence criterion](quotient-incidence-agent46.md). For fixed A=<1,a>, B=<1,b>, C=<1,c> good, put T=Q(A,B) and R_c=Q(A+cA,B+cB), where Q is the set of projective ratios of nonzero vectors. Normalize any obstructing four-space W by a global scalar so it contains A and tB. There are exactly two exhaustive cases:

* t outside T: W=A+tB is four-dimensional, and contains a scaled C iff t is in R_c.
* t in T: W0=A+tB has dimension three. Since the triple is good it has no scaled C; every admissible four-space is W0+F(w v'/v), with projective w in W0, projective v in C and any fixed complementary v' in C.

For each such W mark every projective ratio of distinct projective points of W as a forbidden fourth ratio. This is equivalent to containing a scalar copy of <1,d>. A good fourth pencil exists exactly at an unmarked ratio. For efficiency the code enumerates all projective two-spaces of F^4 in reduced row echelon form, checks that their point pairs partition all distinct projective point pairs, and for each marks the entire ratio orbit of that plane. If one ratio is already marked, the rest of that orbit was marked together; skipping is safe. We use logs in K*/F* and identify each nonzero exponent j with N-j, N=(q^11-1)/(q-1). Degree eleven prime implies a nonconstant ratio has no quadratic relation over F, so its PGL2(F) action is free: a fixing transformation would give such a quadratic relation or be the identity. Thus each plane scalar class has q(q+1)/2 distinct inversion-folded projective ratios. Full saturation is an exact negative certificate and allows early termination; positive or exact missing counts require traversing every admissible W.

[Reproducible C++](../sims/height_two_extension_census25.cpp): build with g++ -O3 -march=native -fopenmp -DPRIME=5 or 7, assertions enabled. Packed base-q arithmetic is explicit Horner reduction modulo the monic degree-eleven polynomial whose lower coefficient code is the first argument (little endian). Irreducibility is checked by x^(q^11)=x and no F-root; all factors then have degree 11 since 11 is prime. Check x has order N in the projective quotient by trial-division factoring N and checking every prime divisor. Generate all projective logs; no external cache needed. Codes of a,b,c are subsequent arguments, or substitute pencils for c to census all third-plane scalar classes with representatives inside span(1,a,b,ab). For the polynomial pair a=x,b=x^2 this exhausts Section 2's universe.

### Quinary exact uniqueness

q=5, f lower code 27914974, a=5,b=25,c=12991405 (the known A25 witness with fourth ratio 30769766). Exhaustion: |T|=36, |R_c|=24096, 24060 rank-four candidates and 6696 exceptional candidates. Exactly 15 unmarked inversion-folded projective ratios survive, so **exactly one** fourth scalar class exists, necessarily the known good witness class. Another ratio in it is 4717159.

For the same modulus and A,B, census all 651 scalar classes of cubic-or-lower C. There are 459 bad triples, 191 good triples with no fourth extension, and one extendable triple (represented by c=44635583, scalar equivalent to c=12991405 because the known witness must be in the unique extendable class). Its fourth class is again the one represented by d=4717159. Thus the quinary quadruple is unique up to independent scalar equivalence of C,D under these fixed A,B and cubic-third restriction. The exact count 192 of good triples agrees with Section 2.

    OMP_NUM_THREADS=4 ./e5 27914974 5 25 12991405
    OMP_NUM_THREADS=4 ./e5 27914974 5 25 pencils

### Septenary fixed-triple exclusion

q=7, f lower code 1893969519, a=7,b=49,c=774288473 (evaluation of the previously good rational third pencil 1493/1469). |R_c|=159440. All 164777228 folded nontrivial projective ratios are marked after 37130 rank-four candidates, before exceptional cases are needed. No fourth scalar class exists for this particular good triple. This is not a degree-eleven nonexistence theorem for q=7.

    OMP_NUM_THREADS=4 ./e7 1893969519 7 49 774288473

The full septenary cubic-third census is in progress at this checkpoint, not asserted complete. Failed random searches over optimal rational families of degree pattern (1,2,3,5) and (1,3,3,4) are only exploratory, not lower bounds. The unresolved q>=7 degree-eleven problem remains open. Next seek fundamentally different A,B pairs or a structural existence/obstruction rather than rerunning random modulus samples. No new original count.

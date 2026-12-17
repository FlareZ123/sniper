# Cyclotomic four-cycle/clique construction for q = 1 mod 4

Author-level theorem, 2026-12-15. This extends the four-vertex real-Fourier mechanism to a different prime-power congruence class. It does not settle all odd dimensions.

## Theorem

Let q be an odd prime power with q = 1 mod 4. Suppose d divides q-1, d is a multiple of 4 with d >= 8, and (q-1)/d is odd. Put

    B_d = 3d^4 - 4d^3 + 1.

If q >= (B_d+4)^2, then the complex symmetric q-by-q matrices admit an orthogonal basis of symmetric unitary matrices.

More generally, the explicit difference-family certificate in Section 3 suffices without the size restriction. The exact regression constructs 110 single-block certificates (d=8 or 12) among prime powers below 3000, and five further two-block certificates, including q=101,113,241. The six failures of this particular single-block search are q=9,13,25,37,41,61, all within the previously reported odd-dimensional range; q=61 has a two-block certificate here. No nonexistence conclusion follows from a failed template search.

Any certificate over F_q lifts to F_(q^r) for positive r coprime to d (and hence odd). In particular there are infinite families 73^r and 89^r for every odd r, 109^r and 157^r for r coprime to 12, and further families from the regression. These families complement the q=3 mod 4 and Hadamard-based constructions.

## 1. Symmetric Paley diagonal phase matrix

Index rows and columns by F_q. Write chi for the quadratic character, including chi(0)=0, A_(v,k)=chi(v-k), J for the all-ones matrix. Since chi(-1)=1, A is real symmetric. The elementary quadratic correlation identity gives A^2=qI-J and AJ=JA=0. (For distinct shifts, sum_x chi(x-a)chi(x-b)=-1, by the substitution (x-a)/(x-b) and the sum of chi over the field; equal shifts give q-1.)

Set x=q+sqrt(2q(q+1)), z=sqrt(2x+q), and

    D=(xI+J+i z A)/(x+1).
    a=1/sqrt(q+1), b=sqrt(q/(q+1)).

We have x^2-2qx=q(q+2), hence (x+1)^2=(q+1)(1+z^2). Diagonal entries of D are 1, all others have modulus a. Commutativity of the real matrices cancels the imaginary part of DD*, and

    (xI+J)^2+z^2 A^2 = (x^2+q z^2)I
    x^2+q z^2=2q(1+z^2).

Thus DD*=2b^2 I, so the columns are orthogonal with squared norm 2b^2. The two off-diagonal phases depend only on chi(v-k). For each label k choose diagonal unitary E_k with entry 1 at k and, at v != k, a fixed square root of D_(v,k)/a for the sign chi(v-k). Use the same choice for every occurrence of each sign.

## 2. A labeled four-vertex criterion

Suppose K_q is decomposed into C4 and K4 blocks (edge sets, not necessarily vertex-disjoint). Assign to every C4 two distinct labels outside its four vertices, one pure positive and one pure negative: all four chi(v-k) equal +1 for the first label, -1 for the second. Assign to every K4 three distinct external labels, one pure positive, one pure negative, and one balanced (two +1 and two -1). Require every ordered pair (v,k), v!=k, to occur exactly once as a vertex-label incidence of a block. Then for each label k the blocks carrying k partition F_q minus {k} into four-sets.

For a matching M of two disjoint edges on a four-set let P(M,s) be the real symmetric signed permutation matrix with signs +1 and s on its two edges, in either fixed order. Its parity is s. Two distinct perfect matchings on four vertices give anticommuting signed involutions precisely when their parities are opposite: compare the two paths from any vertex to its opposite in the alternating four-cycle. Their supports are disjoint.

For C4, write its two matchings M1,M2. Give its positive label the pair (M1+,M2-), negative label (M2+,M1-). For K4, let M0 pair the vertices with the same balanced-label sign, and M1,M2 be the two crossing matchings. Give positive label (M0+,M1-), negative label (M2+,M0-), balanced label (M1+,M2-). Here +/- denotes parity. Each label has two anticommuting involutions on its four-set. Each matching is shared by exactly two labels with opposite parities.

For labels k,l sharing a matching, let the two edges be e,e'. The phase products from E_k and E_l on each edge agree if

    sum_(v in e) [chi(v-k)-chi(v-l)]
      = sum_(v in e') [chi(v-k)-chi(v-l)].

Indeed the two fixed unit square roots have exponents determined by the sign counts. For C4 both labels are pure, so the condition holds on both matchings. For K4 the pure labels share M0; the mixed label shares a crossing matching with each pure label, and each crossing edge has one vertex of each sign. The condition holds in every case. The signed edge products on the two matching edges are opposite because the two parities are opposite, giving exact cancellation after diagonal congruence. Different blocks have disjoint edges by hypothesis.

Let h=(q+1)/2, odd, and enumerate the (h-1)/2 four-sets of each label k as j=1,...,(h-1)/2. For r=0,...,h-1 form a symmetric block-diagonal matrix with singleton 1 at k, and on four-set j the block

    aI + i b [ cos(2 pi r j/h) P_j + sin(2 pi r j/h) Q_j ].

The real symmetric matrix in brackets squares to I, by anticommutation, and each block is unitary. Congruence by E_k preserves symmetry and unitarity, and the diagonal is column k of D. Within a label, the Hilbert-Schmidt inner product between rows r,s is

    2 b^2 + 4 b^2 sum_(j=1)^((h-1)/2) cos(2 pi (r-s)j/h)
      = 2 b^2 h delta_(r,s) = q delta_(r,s),

by the finite geometric sum. Across labels, diagonal contributions vanish by D*D=2b^2 I. Each shared matching's off-diagonal contribution vanishes independently by the previous parity/phase calculation, with all other contributions zero. There are qh=q(q+1)/2 such matrices, proving they are a basis.

## 3. Cyclotomic difference-family certificate

Fix a primitive g in F_q. Write C(w) in Z/d for the exponent of nonzero w modulo d, and S=<g^d>. Since |S| is odd, -1 has class d/2 and each element of S is a square. A base block consists of four distinct vertices, a cycle or clique on them, and respectively two or three distinct labels outside them, satisfying the sign conditions of Section 2.

A collection of base blocks is a certificate when:

* Across all base edges, the differences (in either orientation) have each class in Z/(d/2) exactly once.
* Across all base vertex-label incidences, the oriented differences v-k have each class in Z/d exactly once.

Develop every block by all affine maps v -> sv+t, k -> sk+t, for s in S and t in F_q. For an unordered target edge, its difference class modulo d/2 selects a unique base edge; precisely one choice of sign places its difference ratio in S since -1 is not in S. Then the scale and translation are unique. Thus every edge occurs once. For an ordered pair (v,k), v!=k, its difference class modulo d selects a unique base vertex-label incidence, and there is a unique scale and translation. Thus every such pair occurs once. Signs are unchanged under translation and scaling by squares. The criterion in Section 2 applies.

The certificate is unchanged under a field extension of degree r coprime to d. In fact for the embedded F_q the classes in F_(q^r) relative to a primitive generator are multiplied by a unit times (q^r-1)/(q-1), which is r modulo d. This permutes the classes modulo d and modulo d/2, preserves their parity, and the new S still has odd order. This proves the claimed lifting statement.

## 4. Existence of certificates for sufficiently large fields

We use the standard multiplicative character form of Weil's bound: for a multiplicative character of order d, and a product of t distinct linear factors raised to exponents between 1 and d-1, the absolute value of the complete character sum is at most (t-1)sqrt(q). The polynomial is not a d-th power, as seen from any of its distinct root multiplicities. This is the general multiplicative-character version of the quadratic bound used in the distributed construction.

For k<=4 distinct shifts r_i and arbitrary classes c_i modulo d, count x satisfying C(x-r_i)=c_i for all i. Expand the product of k character indicators, each multiplied by d, treating the exponent-zero term as 1 even at zero and other terms as 0 at zero. Away from the k roots the product is either d^k or 0, and at each root it lies between 0 and d^(k-1). The constant term sums to q; terms with one nonzero exponent sum to zero. The bound gives

    N >= [q - B(d,k) sqrt(q) - k d^(k-1)] / d^k,
    B(d,k) = sum_(t=2)^k binom(k,t) (d-1)^t(t-1).

For k=4 the sum is 3d^4-4d^3+1=B_d. For k<4 the same lower bound with k=4 is valid when the numerator is positive (or simply add arbitrary distinct shifts and classes). If sqrt(q)>=B_d+4, then q-B_d sqrt(q)>=4(B_d+4), and

    N >= [4(B_d+4)-4d^3]/d^4 > 7

for d>=8. Hence all these simultaneous specifications have at least eight solutions. The k=0 case is unconstrained.

Since d/2 is even and >=4, write d/2=4a+6b with nonnegative integers a,b (take a=d/8,b=0 when d is divisible by 8; otherwise b=1,a=(d-12)/8). Use a C4 base blocks and b K4 base blocks. Prescribe each of the d/2 edge classes exactly once, choosing an arbitrary oriented representative modulo d. Separately allocate all d flag classes, with each cycle receiving four even classes for its positive label and four odd for its negative; each clique receives four even for positive, four odd for negative, and two even/two odd for balanced. These allocations consume exactly d/2 classes of each parity.

For each block choose its four vertices in order, enforcing prescribed difference classes to previously chosen adjacent vertices. At most three simultaneous shifted class conditions occur at a step; avoid previously chosen vertices not already excluded by these conditions. Then choose each label using the four prescribed differences to the fixed vertices (negate the shifts/classes as necessary), avoiding the at most two other labels. The lower bound ensures a choice every time. The flag prescriptions ensure labels are outside the vertices. All required sign conditions follow because chi(w)=(-1)^C(w). The resulting base collection is a certificate, completing the proof.

## 5. Exact finite certificates and limitations

Run from the dossier's sims directory:

    python verify_cyclotomic.py

The verifier uses exact finite-field arithmetic, checks primitive generators and class coverage, develops selected complete edge/vertex-label designs, and verifies signed involution anticommutation and phase-count cancellation for each shared matching. It searches all prime powers below 3000 satisfying the d=8 or d=12 odd-quotient condition, finding 110 certificates. The six missed small orders do not count as negative results. Five explicit multi-block certificates are also fully developed, for q=49,61,101,113,241. For example q=73, d=8, primitive g=5, cycle (0,1,4,17), labels (36,60); q=109, d=12, primitive g=6, clique (0,1,6,42), labels (26,24,75). These are entirely constructive.

The large-field theorem is a sufficient condition, not a proof for every q=1 mod 4: d may be large relative to q or no small divisor with odd quotient may be available. The finite searches and field lifting fill only part of that gap. The original all-odd-dimension conjecture remains open in this dossier. Independent mathematical review (especially the general character-sum dependency) and literature priority review are needed. No original-problem verified count change.

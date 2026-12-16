# First Fermat-block nim-multiplication corank theorem

Agent 28, 2026-12-10. Complete analytic partial solution of [MO 513363](https://mathoverflow.net/questions/513363/when-is-conways-nim-multiplication-table-singular), independently unreviewed. The question asks for all singular sizes and/or coranks of the rational matrix M_n=(i otimes j) for 1≤i,j≤n, treating nimbers as ordinary integers. Its conjecture predicts the next first-block singular interval at q=65536, and the peak corank q/4−1 at n=3q/2−1 across the entire range q≤n<q². We prove the first-block statement and the peak value/upper bound on the first block for every q=2^(2^k), k≥2, plus an exact formula on its upper half. Later blocks and the original question remain open.

## Theorem

Let m=2^k≥4 and q=2^m. For q≤n≤2q−1, M_n is singular if and only if

    q+3 ≤ n ≤ 2q−4.

Throughout q≤n≤2q−1, corank M_n≤q/4−1; equality holds at n=3q/2−1. For s=n−q+1≥q/2, put r=q−s. If r=0 or 1, the corank is zero; if 2≤r≤q/2, the exact formula is

    corank M_n = r − 1 − #{0≤j<r : rev_m(j)<r},

where rev_m reverses the m binary bits, including leading zeroes. This count can be evaluated in O(m) arithmetic steps by the recursion in section 3.

In particular the predicted singular interval [65539,131068], and nonsingularity of 65536 through 65538 and 131069 through 131071, are established; corank at 98303 is 16383. This does not prove nonsingularity throughout [1162,65535] or the global peak bound over q≤n<q².

## 1. Invertibility of the complete subfield table

Use Conway's finite nim-field rules (On Numbers and Games, chapter on the inductive definitions, pp.52–53; also OEIS A051775): for a Fermat power q, the labels 0,...,q−1 form F_q, addition is XOR, the label q is a quadratic generator alpha, alpha²=alpha+c with c=q/2 as a field element, and label a+qb represents a+b alpha for a,b∈F_q. These are standard nimber multiplication facts, not hypotheses inferred from the numeric data.

Write f:F_q→{0,...,q−1} for the integer label, and let A=(f(ab))_{a,b∈F_q^*}. This matrix is nonsingular over Q. Indeed choose a nontrivial additive character psi of F_q of values ±1 (any nonzero F_2-linear functional). Each bit character is psi(beta_i x) for a unique nonzero beta_i, since the nondegenerate pairing (b,x)↦psi(bx) parametrizes all additive characters. Thus

    f(x)=(q−1)/2 − (1/2) sum_{i=0}^{m−1} 2^i psi(beta_i x).

After permuting columns by multiplicative inversion, A is a convolution matrix on the cyclic multiplicative group F_q^*. Its eigenvalues are the multiplicative Fourier coefficients of f. For the trivial character the sum is q(q−1)/2>0. For a nontrivial multiplicative character chi the constant term vanishes, and its coefficient is a nonzero Gauss sum times −(1/2) sum_i 2^i chi(beta_i)^(-1) (depending on the Fourier sign convention). The latter sum is nonzero by the triangle inequality, since 2^(m−1)>sum_{i<m−1}2^i. For completeness, G=sum_{x≠0}chi(x)psi(x) has |G|²=q: expand the square, substitute x=t y, and use sum_{y≠0}psi((t−1)y)=q−1 for t=1 and −1 otherwise, and sum_t chi(t)=0. Hence A is invertible. This argument works for every complete finite nim-field table.

## 2. First extension block: exact Schur complement

For n=q+s−1, 1≤s≤q, the extra labels are alpha+a, 0≤a<s. Their columns against the complete base table A are v_a+q v_1, where v_a=(f(ia))_{i∈F_q^*}, and v_0=0. As v_a is the a-th column of A when a≠0, their Schur complement has entries

    f(ab+c)−f(ab) + q (f(1+a+b)−f(a)−f(b)−q).

The field additions inside f are XOR. Let a_i be bit i of a, and define H_{a,b}=(-1)^topbit(ab). Since c=q/2 flips exactly the top bit, dividing the Schur complement by c gives the leading s×s principal block S_s of the full q×q matrix

    S_{a,b}=H_{a,b}+2(1−q−2a_0−2b_0+2a_0 b_0−2 sum_{i=1}^{m−1}2^i a_i b_i).       (1)

Hence corank M_n=corank S_s.

The bit pairing topbit(ab) has binary matrix B_m with (i,j) entry 1 iff i OR j=m−1, for 0≤i,j<m. To see this inductively, the quadratic extension rule gives the top half of (a0+a1 alpha)(b0+b1 alpha) as a0 b1+a1 b0+a1 b1, so the top-bit pairing matrix recursively has blocks [[0,B],[B,B]], starting with B_1=[1]. This is exactly the OR condition. In particular B_m is antitriangular: B_ij=0 when i+j<m−1 and B_ij=1 on i+j=m−1. It is nonsingular over F_2. The Walsh matrix H is symmetric with H²=q I. This follows by summing a nontrivial character over all binary vectors when two row labels differ.

## 3. Prefix Walsh rank and an integral interpolation lemma

We use a general fact. Let B be any d×d binary matrix with B_ij=0 for i+j<d−1 and B_ij=1 for i+j=d−1 (no symmetry needed). For the Walsh matrix W_{a,b}=(-1)^(a^T B b), take the leading rectangular s×t submatrix, with row/column labels 0≤a<s and 0≤b<t. Its rank is

    R_d(s,t)=#{a<s : rev_d(a)<t}.

If either s or t is zero, rank=0; d=0 with positive sizes gives rank1. For d≥1 let h=2^(d−1). If s≤h, all rows have top bit zero; column bit0 has no effect because B_i0=0 except at i=d−1. Thus pairs of columns 2b,2b+1 are equal. Removing duplicates leaves the (d−1)-dimensional antitriangular matrix obtained by deleting the last row and first column of B, with s rows and ceil(t/2) columns. If s>h, split after the first h rows. For each complete pair of columns subtract its even column from its odd column. In the first h rows these differences vanish; the remaining ceil(t/2) even columns are independent because they are distinct full Walsh columns for the nonsingular smaller pairing. In the last s−h rows, every difference is ±2 times the corresponding smaller Walsh column (the sign can depend on the column). Hence

    R_d(s,t)=R_(d−1)(s,ceil(t/2))                      if s≤h,
             ceil(t/2)+R_(d−1)(s−h,floor(t/2))        if s>h.

The bit-reversal count obeys exactly this recursion. This proves the rank formula.

We also need a precise pivot minor: take rows P={a<s:rev_d(a)<t} and columns Q={b<t:rev_d(b)<s}. The pivot matrix W_PQ is nonsingular with determinant absolute value 2^(sum_{a∈P} popcount(a)). Prove by the same recursion: if s≤h the chosen columns are even, reducing exactly to the smaller pivot sets; if s>h, the selected even columns correspond to all smaller b<ceil(t/2), the selected odd columns to the smaller bottom pivot columns, and the top/bottom selected rows to the two smaller pivot row sets. Each selected odd column minus its even partner is zero in the top rows and ±2 times its smaller column in the bottom rows. The block triangular determinant is the product of the two smaller determinants times 2 for each bottom row, accounting for its new top bit. Base d=0 is [1].

The set P is downward closed under bit-subset inclusion: both a<s and rev(a)<t are preserved when bits are removed. Applying the integer unitriangular Boolean Möbius row transform to the pivot gives row a divisible by 2^popcount(a), because the transformed value of any Walsh character (-1)^(a dot c) is (-2)^popcount(a) times the product of the bits c_i for i in a. After dividing rows by these powers, the pivot is an integer matrix of determinant ±1. The same transform and divisions give integer coordinates for every other Walsh character evaluated on P. Therefore W_PQ^(-1) maps every such character vector on P to an integer vector. In particular, when B is symmetric and s=t, P=Q; the selected principal pivot is invertible and interpolates any character on P integrally. No numerical rank assumption is used.

## 4. Inverse of the full Schur matrix and exact upper-half coranks

For each bit i let h_i(a)=(-1)^a_i, and let F have columns 1,h_0,...,h_(m−1). Rewriting (1) gives S=H+F C F^T, where C is the symmetric (m+1)-square arrowhead matrix

    C_00=1−3q;
    C_(0,i+1)=C_(i+1,0)=2^i;
    C_(i+1,i+1)=2^i for i=0, and −2^i for i≥1;

all other entries zero. The row sums of C are −2q, 2, and zeroes, all even.

Let beta_i be the binary vector B_m^(-1)e_i, so that h_i is column beta_i of H. The distinct labels D={0,beta_0,...,beta_(m−1)} index F=H E, with E the corresponding coordinate inclusion. Write H_D=E^T H E. The inverse of B_m is the tensor power of [[1,1],[1,0]]; its (j,i) entry is 1 iff j AND i=0. Thus beta_0=q−1, and beta_i has top bit zero for every i≥1 (j=m−1 has every bit one). The only label in D in the upper half [q/2,q−1] is beta_0.

Since every entry of H_D is odd and C has even row sums, I+C H_D is the identity modulo 2. Its determinant is odd and nonzero. The matrix determinant lemma yields nonsingularity of S, and the inverse formula

    S^(-1)=H/q − E J E^T,  J=(I+C H_D)^(-1) C.

This also follows by direct multiplication. Every entry of J is a rational with odd denominator; J reduces to C modulo 2. In particular J_(1,1) (coordinate beta_0) is odd modulo 2 and nonzero.

For s≥q/2, the complementary labels T={s,...,q−1} have size r=q−s. The principal block of q S^(-1) on T is H_T−q J_(1,1) e_(q−1)e_(q−1)^T if r>0, with no other corrections. Translate labels by XOR with q−1, reversing their order to {0,...,r−1}. The bilinear character identity gives a diagonal sign congruence and overall sign taking H_T to H_r; the correction remains a nonzero multiple of e_0e_0^T, whose coefficient is even in the ring of rationals with odd denominator. For r=1, the lone entry is ±1 plus an even rational, nonzero. For r≥2, since r≤q/2, H_r has identical rows 0 and 1 (bit0 pairs only with the top bit, absent here). Thus e_0 is not in its column space, as witnessed by the kernel vector e_0−e_1. Adding a nonzero multiple of e_0e_0^T increases the rank exactly one: the new kernel consists of old kernel vectors orthogonal to e_0, by testing the new kernel equation against e_0−e_1. By the nullity identity for complementary principal blocks of an invertible matrix and its inverse, corank S_s is the corank of (S^(-1))_T. For clarity, this identity follows from the bijection x↦S x between vectors supported on the leading block with Sx supported on T and vectors supported on T whose image under S^(-1) is supported on the leading block. We obtain the exact upper-half formula in the theorem.

For r=2 or 3 the matrix H_r is all ones (m≥4), so r=2 gives zero corank, r=3 gives one. For r≥4 the adjacent pairs of rows are equal, hence rank≤ceil(r/2) and corank H_r≥floor(r/2)≥2. Thus S_s is singular exactly when s≤q−3 in the upper half.

At r=q/2, H_r has exactly q/4 independent columns, either from the rank recursion or the invertibility of the middle-bit pairing below. More generally, for 2≤r≤q/2 set t=ceil(r/2) and Q=q/4. The matrix H_r is the duplicate-row/column expansion of H'_t, where H' is the Walsh matrix on the middle m−2 bits, an invertible Q×Q matrix by antitriangularity. Since deleting Q−t rows and columns loses at most 2(Q−t) in rank, rank H'_t≥2t−Q. Hence r−rank H_r−1≤Q−1. Equality holds at r=q/2. This proves the upper-half peak bound and exact midpoint value.

## 5. Lower half and universal first-block peak bound

Now 1≤s≤q/2. For s≥4, both H and the non-bit0 parts of (1) have equal rows within each adjacent pair. The row difference between odd and even labels in (1) is independent of the middle bits of the label. Thus (e_1−e_0)−(e_3−e_2) is a nonzero kernel vector. For s=1,2,3, H is all ones, and the determinants of S_s are respectively 3−2q, −4(2q+1), and 32(2q+1), all nonzero.

To bound the corank sharply in this half, write t=ceil(s/2), Q=q/4. If s≥2, choose the even representatives and the difference e_1−e_0; all other complete-pair differences differ from this one by kernel vectors. The difference's quadratic entry is 4 and its cross entry with every even representative is −4, by (1). Eliminating that pivot yields a t×t matrix

    A_t=H'_t−2(q+1) 11^T−sum_{i=1}^{m−2}2^(i+2) x_i x_i^T,

where x_i is the column of bit i of the even labels (middle bits). Thus rank S_s=1+rank A_t. The matrix H' corresponds to B_m with the first and last bits removed; the resulting pairing is symmetric antitriangular of dimension m−2, and the prefix H'_t is as above.

Express the perturbation of H'_t in terms of character columns F'=(1,(-1)^x_1,...,(-1)^x_(m−2)). Its coefficient matrix C' is integral and every entry is even: substitute x_i=(1−h_i)/2, giving coefficients −2^i on h_i h_i, +2^i on each cross h_i with the constant, and an even constant coefficient. Select the principal pivot P from section 3 for H'_t. On P, the matrix H'_P^(-1) F'_P is integral by the interpolation lemma. The determinant lemma gives

    det(A_P)=det(H'_P) det(I+C' (F'_P)^T H'_P^(-1) F'_P).

The latter determinant is odd by C' even, so A_P is invertible. Therefore rank A_t≥rank H'_t≥2t−Q, and

    corank S_s≤s−1−(2t−Q)≤Q−1.

The s=1 case is already nonsingular. This completes the theorem.

## 6. Reproduction and limitations

The accompanying [Python checker](../sims/nim_first_block28.py) computes actual nim products by the field-tower recursion, checks the top-bit formula, Schur entry formula, and arrowhead expression, and checks all first-block prefix ranks modulo 65521 for q=16 and q=256. It agrees with the exact upper-half formula, singular interval and peak in both cases. Modular ranks alone are lower bounds over Q; the proofs above, not numerical testing, establish the exact universal conclusions.

Source priority: original MO question by Philip Weiss, July 2026, remains unanswered in the retrieved current MO page and listed open at https://lefttosolve.com/p/mo-513363 (checked 2026-12-10). No matching proof found in scoped searches. No comprehensive novelty certification or independent mathematical review. The later-block problem is not solved, and the distinct-original counter is unchanged.

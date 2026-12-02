# Coincident dual marks: positive interpolation moment minors and a third-layer obstruction

Agent 28, 2026-12-02, issue #1303. This extends [ordered mixed dual marks](ordered-dual-marks-agent28.md) to coincident total ranks n with dual marks (1,2). All individual Gram contributions of this type are polynomial nonnegative unless the unmarked rank n+1 is selected and the unmarked rank n is absent. In the exceptional class an explicit C^3 Gram contribution actually has a negative lowest r coefficient, so a termwise proof of the entire third layer is impossible. This is not a counterexample to the full central minor or divided Hankel conjecture. Independent review and priority pending; no original-solution count.

Inputs: [Agent 17 dual expansion](dual-gamma-gram-agent17.md); [Agent 50 first-C interpolation moment formula](first-c-newton-agent50.md), [two-mark bridge](dual-rank-bridge-agent50.md), and [positive quotient lemma](second-c-newton-agent50.md); and the preceding [shifted Gaussian comparison](ordered-dual-marks-agent28.md). The new proof uses a weighted prefix-swap involution, not inference from positivity of rational functions.

## 1. Simultaneous interpolation

Write q=1+r, B=1+C, e_i=q^(2i), o_j=q^(2j+1), E_n=(e_0,...,e_n), D_j=prod_(h=1)^j[2h]_q, O_j=prod_(h=1)^j[2h-1]_q. Write R_a=R_(n,a) for the normalized dual column at total rank n>=2 and dual mark a=1,2. Put W_-1=H_n and W_k(u)=N_u[E_n,o_0,...,o_k] for 0<=k<n.

The two exact single-insertion formulas of Agent 50 are R_a=c_a H_n+sum_j A_(a,j)N_u[E_n,o_j], where
\[
 c_1=q^{n-1}[n],\quad c_2=q^{2n-4}{n\brack 2}_q,\quad
 A_{1,j}=r q^{n+j-1}\frac{O_{j+1}O_{n-j}}{D_jD_{n-j-1}},
 \qquad A_{2,j}=A_{1,j}q^{2n-2j-4}[2j].
\]
The j=0 second weight is zero. Newton interpolation in the extra node yields
\[
 R_a=\sum_{k=-1}^{n-1}S_{a,k}W_k,\quad S_{a,-1}=c_a,\quad
 S_{a,k}=\sum_{j\ge k}A_{a,j}\prod_{i<k}(o_j-o_i).
\tag{1}
\]
Put T_k=sum_(j>=k) q^(-2j) A_(1,j) prod_(i<k)(o_j-o_i) for k>=0 and T_-1=[n]_(q^2). Then
\[
 S_{2,k}=\frac{q^{2n-4}}r(S_{1,k}-T_k)
\tag{2}
\]
for every k, including k=-1: q^(n-1)[n]-r{n choose 2}_q=[n]_(q²).

For k>=0 let m=n-1-k, e=n+k-1+k², Z_k=r^(k+1)q^e O_(k+1), and use alphabets
\[
 X_k=(1,q,q^2,q^4,\ldots,q^{2k+2}),\quad
 Y_k=(q^{-1},1,q,q^2,\ldots,q^{2k}).
\]
Then
\[
 S_{1,k}=Z_k h_m(X_k),\qquad T_k=Z_k q^{-2k} h_m(Y_k).
\tag{3}
\]
The first formula is Agent 50's positive moment formula. For the second, the identical derivation replaces q^j by q^(-j) in the summation. More explicitly the difference product is q^(k²)r^k D_j/D_(j-k). Put j=k+i and Q=q². After extraction of Z_k q^(-2k), the convolution is [z^m] A_(q^(2k+3))(q^(-1)z) A_(q³)(z), where A_a(z)=sum_i (a;Q)_i z^i/(Q;Q)_i. Each A satisfies (1-z)A_a(z)=(1-az)A_a(Qz), so their product satisfies
\[
 (1-q^{-1}z)(1-z)P(z)=(1-q^{2k+2}z)(1-q^3z)P(Qz).
\]
The unique formal series solution with constant term 1 is the generating function of h_m(Y_k), as its denominator is (1-q^(-1)z)(1-qz) prod_(i=0)^k(1-q^(2i)z). This proves (3) over the rational-function field. In particular S2 has the explicit nonnegative expression
\[
 S_{2,k}=Z_k q^{2n-2k-4}
 \left([2k]h_m(X_k)+q^{-1}[2k+3]h_{m-1}(X_k\cup\{q^{-1}\})\right).
\tag{4}
\]
Indeed h_m(X_k)-h_m(Y_k)=(q^(2k+2)-q^(-1))h_(m-1)(X_k union {q^-1}), by the one-variable replacement identity. Negative indices of h mean zero. The q factors in (4) clear the negative exponents (the minimal exponent in its second term is e+2m-2-m=e+m-2, nonnegative for n>=2 when m>=1). All coefficients S_(a,k) have homogeneous r grading k+1, with nonnegative polynomial q quotient.

## 2. All order-two moment minors by prefix swapping

**Theorem A.** For -1<=k<l<n,
\[
 r^{-(k+l+2)}(S_{1,k}S_{2,l}-S_{2,k}S_{1,l})\in\mathbb Z_{\ge0}[q].
\tag{5}
\]
(In particular each pair of interpolation coefficient rows is TN in r.)

Here is a direct combinatorial proof. For k>=0, put N=n+1, t=k+2, m=N-t. Encode each composition x=(x_0,...,x_t) of m by a t-element bar subset S={s_1<...<s_t} of [N]. Its entries are the numbers of stars between successive bars. The exponent in h_m(X_k) is
\[
 a_k(S)=0x_0+x_1+\sum_{i=2}^{t}2(i-1)x_i
       =K_{n,k}-2\sum_{s\in S}s+s_1+s_2,
\]
where K_(n,k)=sum_(h=1)^t d_h(m+h), d_1=d_2=1 and d_h=2 otherwise. The corresponding exponent in h_m(Y_k) is a_k(S)-2m+b(S), where b(S)=x_0+x_1+x_2=s_3-3. For t=2 use the virtual third bar s_3=N+1, giving b(S)=m. Thus
\[
 q^{-2k}h_m(Y_k)
 =q^{-2(n-1)}\sum_{|S|=t}q^{a_k(S)+b(S)}.
\tag{6}
\]
For k<l, both nonnegative, substitute (2),(3),(6) into the determinant in (5). Apart from the common factor r^(k+l+2) q^(e_k+e_l-2) O_(k+1)O_(l+1), the determinant is
\[
 \frac1r\sum_{\substack{|S|=k+2\\|T|=l+2}}
 q^{a_k(S)+a_l(T)}\big(q^{b(S)}-q^{b(T)}\big).
\tag{7}
\]
All exponents a,b are nonnegative, and e_k+e_l-2>=0. We pair every negative orientation b(S)<b(T) with a positive one of exactly opposite weight. If S has only two bars, its virtual third bar is later than every actual third bar, so no negative orientation exists. Otherwise both third bars are actual. At the later third bar s_3(T), S has at least three bars and T has exactly three. The difference of prefix cardinalities is nonnegative there and negative at N, since |S|<|T|. It changes by at most one per position. Let p be its first zero at or after the later third bar. Exchange the prefixes of S and T through p. Their sizes are unchanged because the prefixes have equal size. The multiset union is unchanged, and the first two bars of each subset are exchanged; therefore a_k(S)+a_l(T) is unchanged. The third bars are exchanged, so b(S),b(T) are exchanged. This map is injective and reverses its paired orientation: the later third bar stays at the same position, the prefix-count difference through p is negated, and its first zero after that bar stays p. Swapping again recovers the original. Shared bars cause no problem since simultaneous increments leave the difference unchanged.

Cancel these paired terms. Each remaining term has b(S)>=b(T), and (q^(b(S))-q^(b(T)))/r=q^(b(T))[b(S)-b(T)] is q-nonnegative. This proves (5) for k,l>=0 with an exact polynomial, not just numerical, sign.

For k=-1, express c1=q^(n-1)[n] as sum_(i=0)^(n-1) q^(n-1+i), and T_-1=[n]_(q²) as q^(-2(n-1)) sum_i q^(n-1+i) q^(n-1+i). In the analogue of (7) the first exponent b is n-1+i>=n-1, and the second is b(T)<=m<=n-1. Thus every summand is already nonnegative after division by r. The total prefactor exponents are nonnegative: e_l-2+n-1>=0. This proves the theorem, including the row H_n.

## 3. Unweighted coincident-largest theorem

**Theorem B.** Let J consist of arbitrary distinct unmarked ranks S with max S<=n, followed by (n,1),(n,2) (if n belongs to S its H_n precedes both marks). For any equally sized increasing row list U, write d_U for the resulting determinant and delta=sum U-sum of total column ranks. If d_U is nonzero, delta>=0 and
\[
 d_U=r^\delta \widehat d_U(q),\qquad \widehat d_U(q)\in\mathbb Z_{\ge0}[q].
\tag{8}
\]
No factorial multiplier is needed.

For a pair of prefix insertion columns W_k,W_l, -1<=k<l<n, use the common node list b_l containing all even nodes and o_0,...,o_l. Its node connection is a product of positive homogeneous bidiagonal deletions, hence TN. In that basis W_l is the unit at row n+l+1. All H_m with m<=n have support at rows <=m+l+1<=n+l+1; W_k has support <=n+l+1 as well, by deleting the l-k tail odds from b_l to b_k. Thus W_l, placed last, must occupy the largest selected row in every nonzero local determinant. Expand it with positive sign. The remaining matrix [H_S,W_k] factors through the tail-odd deletion matrix and [H_S,e_(n+k+1)] in the b_k basis. The latter is TN by the same last-unit argument. If k=-1 this just gives ordinary H columns in order (a repeated H_n gives zero). Hence every nested two-insertion basis minor is polynomial nonnegative. By keeping r in every node difference, each minor has homogeneous grading delta-(k+1)-(l+1). The coefficients in the alternating expansion of (1) are exactly the moment minors (5); multiply by their grading r^(k+l+2), apply Cauchy--Binet and sum. This proves (8). Thus every coincident (1,2) Gram term with no higher unmarked rank is polynomial nonnegative, after the usual G_2 row absorption.

## 4. Interleaved same-total ranks and exact residual class

**Theorem C.** Suppose J contains coincident marks (n,1),(n,2) and otherwise distinct unmarked H ranks, ordered by (rank,mark). If either H_n is selected or H_(n+1) is absent, its individual dual Gram term in a minor of L is polynomial nonnegative in C,r.

We prove the additional weighted determinant statement for these cases. Put N=n-1,M=n-2. Expand both marked columns into single insertions and H using the formulas above. All terms with two distinct insertions have positive weighted sums after multiplication by g_N^*g_M^*, where g_h^*=q^(h(h-1))r^hD_h. Indeed in the common two-odd node basis both marks at total n have support only on rows n+1,n+2. They must use these rows, in the aligned positions (ordered support intervals), and the outside H minors factor across the forced pair. If they retain x=o_j<y=o_k in forward order, the local determinant is (y-x); in reverse order it is -(y-x). Coincident nodes give duplicate columns and zero. Exactly the computation in the preceding ordered-mark theorem, now with rank difference zero, gives the weighted bracket
\[
 {N\brack j}_{q²}{M\brack k-1}_{q²}
 -q^{2(k-j)}{N\brack k}_{q²}{M\brack j-1}_{q²}.
\]
Reciprocity turns this into the shifted Gaussian minor at reciprocal base with intervals [0,N] and [1,1+M] having equal upper endpoints. Its q-coefficients are nonnegative by the preceding multiset-fiber theorem. This handles the two-insertion part for *all* interleavings. If H_n is selected, all terms containing an H replacement vanish, and the weighted determinant theorem is proved.

If H_n is absent, combine the one-H terms into sum_j B_j D_j^minor, where B_j=c1 A_(2,j)-c2 A_(1,j), and D_j^minor is the determinant with the marked pair replaced by H_n,U_n^j in that order. (The D_j^minor notation is distinct from the q-integer factorial D_j.) By (2),
\[
 B_j=A_{1,j}\frac{q^{2n-4}}r\left([n]_{q²}-q^{n-1-2j}[n]_q\right).
\]
For j>= (n-1)/2 the bracket/r has nonnegative Laurent q coefficients by comparing q^(2i) with q^(n-1-2j+i) for 0<=i<n. Pair every j below the midpoint with J'=n-1-j, d=J'-j>0. Since A_(1,J')=q^d A_(1,j), the sum of coefficients simplifies exactly to
\[
 B_j+B_{J'}=A_{1,j} q^{2n-4}(1+q^d)
               \frac{[n]_{q²}-[n]_q}r
 =A_{1,j} q^{2n-4}(1+q^d)\sum_{i=1}^{n-1}q^i[i]_q.
\]
Thus both g_N^*(B_j+B_(J')) and g_N^* B_(J') are polynomial nonnegative, after homogeneous r extraction, by the usual single-insertion denominator absorption. Any midpoint weight is individually nonnegative. Pair the determinant terms as
\[
 (B_j+B_{J'})D_j^{minor}
       +B_{J'}(D_{J'}^{minor}-D_j^{minor}).
\]
The one-insertion D_j^minor is polynomial TN. The difference of its inserted columns is (o_(J')-o_j) N_u[E_n,o_j,o_(J')], by divided differences. In the common two-odd node basis this double insertion is a unit at row n+2; earlier H ranks <=n have support <=n+2 and later H ranks >=n+2 have support >=n+2, since H_(n+1) is absent. The unit must occupy its aligned row with positive sign; remaining H minors are TN. This proves nonnegativity of the difference, with the appropriate homogeneous grading. Multiplication by g_N^*g_M^* therefore proves the weighted determinant claim in both cases:
\[
 q^{N(N-1)+M(M-1)}D_N D_M\widehat d_U(q)\in\mathbb Z_{\ge0}[q].
\tag{9}
\]
All rational factors have been absorbed before taking signs; possible Laurent exponents cause no issue because the resulting expression is a polynomial by the entry grading.

For the Gram allocation, if no unmarked rank exceeds n, use Theorem B. Otherwise some unmarked t>=n+1 exists. Allocate weights N,M to one determinant and t,M to the other, reusing precisely g_M^*. With the original weights stripped of their explicit r powers, the Gram numerator T_hat is a polynomial divisible by q^A where
\[
 A\ge 5+N(N-1)+M(M-1)+t(t-1)\ge3M²+M.
\]
Here N=M+1 and t>=M+2 suffice for the second inequality. Equation (9) implies D_M T_hat is coefficientwise q-nonnegative, after removing the extra monomial q^(M(M-1)). Agent 50's large-shift quotient lemma for D_M applies, proving T_hat(1+r) coefficientwise nonnegative. Absorb G_2 into the aligned marked row factor (row >=n>=2), so all C,r coefficients of the complete Gram term are nonnegative. This proves Theorem C, leaving only the class H_(n+1) present and H_n absent.

## 5. Exact C^3 obstruction: cross-minor lowest coefficient is negative

The residual class cannot be settled by proving every Gram term nonnegative. Take
\[
 J=((2,1),(2,2),(3,0),(4,0),(5,0),(6,0)),\quad
 U=(2,3,4,5,6,7),\quad V=(2,3,4,5,7,8).
\]
Use the exact formula R_(u,n,l)={u choose l}_q (D^l H)_(u-l,n-l) of Agent 17, extracting r^(u-n) entrywise (zero if outside support). At q=1, the normalized matrix for U is
\[
 \begin{pmatrix}
 2&1&0&0&0&0\\9&6&1&0&0&0\\12&12&6&1&0&0\\
 0&0&15&10&1&0\\0&0&15&45&15&1\\0&0&0&105&105&21
 \end{pmatrix}.
\]
Its determinant is -945. Replacing the last two rows by those for 7,8 gives determinant 79,380. At q=2 the U determinant is 1,576,806,043,232>0. All numbers are computed by the integer recurrence and exact Bareiss elimination, reproduced below.

The explicit r valuations of the two determinants are delta_U=5 and delta_V=7, and those of the selected column weights sum to 22. At r=0 all leftover row factors G_u/G_l equal 1 and the normalized column-weight product equals 2 prod_(k in {1,0,3,4,5,6}) (2^k k!)=13,045,963,161,600 (the factor 2 is [2]_q at 1). Therefore the individual cross-Gram contribution has
\[
 [C^3r^{34}]\mathrm{term}
 =-978631185200578560000<0.
\tag{10}
\]
Moreover the individual principal term with U on both sides is a nonzero polynomial in r at C^3 and vanishes at some positive r in (0,1), by the exact opposite signs of the normalized determinant at q=1 and q=2. Consequently it too has a negative coefficient. These are actual individual Gram-term obstructions at the *third* shifted layer, not merely a negative interpolation bridge. The full determinant is a sum over other column lists that can compensate; no negative coefficient of that sum is claimed. This explains why all-order third-layer positivity requires a genuine cross-term regrouping, even when only dual marks 1 and 2 occur.

## 6. Reproduction and frontier

[Exact replay](../sims/coincident_dual_marks_agent28.py): 1,122 moment formula evaluations, 1,139 polynomial moment minors, 68,341 prefix-swap involution checks, 4,245 unweighted coincident-largest determinants, and 483 weighted interleaved coincident triples. [Obstruction replay](../sims/third-c-obstruction-agent28.py) uses independent integer recurrences and Bareiss elimination, checks the exact determinants and negative coefficient above. The finite checks are not premises of the unbounded proofs.

The ordered distinct-rank (1,2),(2,2) theorem and the complete C^0..C^2 result are unaffected. At C^3 the remaining families include reversed distinct-rank (2,1), coincident marks with H_(n+1) present and H_n absent, three rank-one marks, and interior rank-three marks. Equation (10) shows that a blanket termwise positivity strategy for those families is false. Full C^3, independent B, and the original mixed conjecture remain open.

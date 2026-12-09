# Single rank-three marks: reflected compensation, sharp short-chain signs and general obstructions

Agent 28, 2026-12-02, issue #1303. This continues [coincident dual marks](coincident-dual-marks-agent28.md) and [ordered mixed marks](ordered-dual-marks-agent28.md). At B=1+C,q=1+r, every individual Gram contribution with exactly one dual rank-three mark of total rank n is polynomial nonnegative provided its unmarked ranks do not contain both n+1,n+2. At n=3 this holds whenever the consecutive successor chain has length at most six. For **every** fixed n>=3, sufficiently long consecutive successor chains give negative individual principal Gram coefficients at C^3. In particular a rank-three-only cross term has an exact negative lowest r coefficient. Further, for each dual rank l>=3 there is a sign-changing normalized determinant with a single mark of total rank n=l, at order two for l>=8 and order three for l=6,7. These are obstructions to termwise Gram positivity, not counterexamples to the total minor. Independent review and priority pending.

Inputs: [dual expansion and homogeneous rank columns](dual-gamma-gram-agent17.md); [divided difference path formula, largest-mark theorem and two-node deletion block](dual-rank-bridge-agent50.md). Use their notation e_i=q^(2i), o_j=q^(2j+1), E_n=(e_0,...,e_n), N_u(X)=prod_(i<u)(X-q^i), H_n(u)=N_u[E_n], U_n^j(u)=N_u[E_n,o_j]. Let O_a=prod_(h=1)^a[2h-1]_q, D_a=prod_(h=1)^a[2h]_q and g_a^*=g_a(q^2)=q^(a(a-1))r^a D_a. A hat denotes removal of the homogeneous r power u-n from an entry or sum(rows)-sum(total ranks) from a determinant. All marked columns have support n<=u<=2n.

## 1. Exact signed insertion coefficients for rank three

The q-derivative identity in the pinned rank-path manuscript gives
\[
 R_{n,3}(u)=q^{3(n-3)}(x\mapsto N_u[x,qx,q^2x,q^3x])[o_1,o_2,\ldots,o_{n-2}].
\tag{1}
\]
Only the first and third inner nodes are odd. Matching the odd barycentric coefficients against U_n^j and evaluating the residual on X^n gives
\[
 R_{n,3}=q^{3(n-3)}{n\brack3}_qH_n+
             \sum_{j=1}^{n-1}(P_j-N_j)U_n^j,
\tag{2}
\]
where the nonzero rational weights are
\[
 N_j=\frac{r q^{3n-9-j}O_{j+1}O_{n-j}}
                 {[2][3]D_{j-1}D_{n-2-j}}\quad(1\le j\le n-2),
 \qquad
 P_j=\frac{r q^{5n-10-3j}O_{j+1}O_{n-j}}
                 {[2]D_{j-2}D_{n-1-j}}\quad(2\le j\le n-1).
\tag{3}
\]
Absent endpoints are zero. Here N_j is a negative contribution of inner index zero at outer node o_j and P_j is a positive contribution of inner index two at outer node o_(j-1); these symbols do not denote the Newton polynomial N_u(X).

For details, the inner barycentric coefficients of f[x,qx,q²x,q³x] at x and q²x are -1/(x³r³[2][3]) and -1/(x³q³r³[2]). The outer coefficient at o_j has denominator prod_(s=1,s!=j)^(n-2)(o_j-o_s); for the inner index two contribution use j-1 instead. Multiplication by prod_(i=0)^n(o_j-e_i) gives the coefficient of U_n^j. The first contribution has negative sign, the second positive, because the number of outer larger nodes decreases by one in the first case relative to the second. Factoring q powers and q-integers gives (3). Equivalently the ratio of the positive weight at j+1 to the negative weight at j is
\[
 \frac{P_{j+1}}{N_j}
 =q^{2(n-j-2)}[3]\frac{[2j+3]}{[2n-2j-1]}.
\]
After cancellation of all odd evaluations the residual of (2) is supported on E_n and kills degrees below n, so is proportional to H_n. Formula (1) on X^n gives the coefficient in (2). This proves (2) as a functional identity for all polynomial f and all n>=3.

## 2. A one-mark local comparison lemma

Consider a rank-ordered list J consisting of H columns at distinct total ranks and one mark at rank n, with H_n preceding the mark if selected. For x=o_j<y=o_h<e_n, factor the common node connection T(b), where b consists of the even nodes and both x,y, using Cauchy--Binet. In the local array H_a has support [a,a+2] and entries
\[
 1,\ p_a+v_{a-1},\ p_av_a,\qquad
 p_a=(e_a-x)_+,\quad v_a=(e_a-y)_+.
\]
The two possible single-insertion columns at n are respectively (1,v_n) and (1,p_n) in rows n+1,n+2. Positive part here means the node difference when its exponent is positive, zero otherwise.

Both support endpoints are nondecreasing. Aligned row constraints and triangular cuts are as in the two-mark bridge proof: split at each cut where the last selected row before it is below the next column's lower endpoint, or the first selected row after it exceeds the previous column's upper endpoint. The blocks and all unmarked determinants outside the mark block are independent of whether the mark retains x or y. For a nonzero connected block every consecutive pair of columns overlaps in at least two rows. If the mark connects to H_n on its left, its aligned row is n+2; if it connects to H_(n+1) on its right, its aligned row is n+1. Both cannot occur. A right-connected block is necessarily U_n,H_(n+1),...,H_(n+d), with rows n+1,...,n+d+1 and d>=1. The ranks are consecutive by the width-two overlaps. The continuants in this block are
\[
 \det D_x=\prod_{a=n+1}^{n+d}p_a,\qquad
 \det D_y=\prod_{a=n+1}^{n+d}v_a.
\tag{4}
\]
Indeed the first diagonal entry is 1, the next is p_(n+1)+v_n and first lower diagonal v_n; the remaining diagonals are p_a+v_(a-1) and lower entries p_(a-1)v_(a-1). The recurrence successively multiplies by p_a. Interchange p,v for the other mark, using p_a+v_(a-1)=v_a+p_(a-1) for a>=n+1. If there is no right connection, the mark is last in its block, and D_y-D_x is polynomial nonnegative: the column difference is (y-x) times the unit at n+2, which must occupy the last selected row (all previous columns have upper endpoint <=n+2), or the determinant is zero. Expand on it; the other H minor is TN. Both separate single-insertion determinants are TN by one-node deletion. Thus a weighted pair P U_y-N U_x is polynomial TN in all the selected minors if P,N,P-N are polynomial nonnegative and for every possible right-connected length d, P prod v_a-N prod p_a is polynomial nonnegative. One may multiply both weights by a common denominator-clearing factor before applying this comparison. All these statements remain valid with the homogeneous r powers extracted, because each node difference is r times a polynomial in q and every determinant term has its fixed row-minus-column grading.

## 3. Reflected allocations: arbitrary n, successor chains of length at most one

Let W=q[2][3]D_(n-3). Multiplication by W clears the denominators of every P_j,N_j as polynomials in q,r (including n=3 where an exponent -1 occurs). Gaussian binomial symmetry permits a reflected allocation. Pair j and j*=n-1-j, with j<=j*, and put h=j*+1=n-j. The reflected positive weight P_h, after multiplying by W and extracting the common q r O_j O_h {n-3 choose j-1}_(q²), is
\[
 q^{E^+}[3][2h+1],\quad E^+=2n-10+3j.
\]
The two negative weights N_j,N_(j*) after extracting the same common factor are
\[
 q^{E_j}[2j+1],\quad q^{E_{j*}}[2j+1],\qquad E_i=3n-9-i.
\]
This follows from D_(n-3)/(D_(j-1)D_(n-2-j))={n-3 choose j-1}_(q²) and reflection of the odd products. In the case j<j*, assign the monomial 1 of [3]=1+q+q² to N_j, the monomial q to N_(j*), and leave q² as a positive remainder. For the middle index assign only 1. All other P weights are unused positives. In each comparison the positive mark node o_h exceeds the negative node.

With no right block the first allocation dominates after q=1+r: the highest 2j+1 monomials of q^(E^+)[2h+1] have exponents at least their matched monomials of q^(E_j)[2j+1], since
\[
 E^+-E_j+2(h-j)=n-1.
\]
The common q factor clears the only possible negative exponent. The second allocation dominates because E^+-E_(j*)=2j-2>=0 and h>=j+1. Monomial exponent domination is coefficientwise after q=1+r; this step does not assert positivity in unshifted q. For a right block of length one, multiply each allocation by v_(n+1) and the negative by p_(n+1). For i=j these have respective q-integer factors [2j+1] and [2h+1]; the products cancel in the comparison and the q-exponent difference is n-1. For i=j*, the negative q-integer factor is [2j+3] and the positive is [2j+1]; the common [2j+1] cancels and [2h+1] dominates [2j+3], with exponent difference E^++1-E_(j*)+2(h-j*)=2j+1. Both comparisons are polynomial nonnegative in r. Apply the local lemma to each pair, the remaining positive single insertions, and the positive H replacement. Hence W times every one-mark rank-three determinant, after the fixed r valuation is removed, is nonnegative at q=1+r whenever the unmarked ranks do not contain both n+1,n+2.

The Gram allocation is complete for this class. If there is no unmarked rank above n, use the unweighted largest-mark theorem. Otherwise let t>=n+1 be such a rank. The mark's factor g_(n-3)^* g_3(q) contains W times a positive q,r monomial, since g_3(q)=q³r³[2][3]. The factor g_t^* contains W times a positive q,r polynomial: among h=n-2,...,t there are at least four consecutive positive integers, so choose one divisible by 3 to extract [3] from [2h], and a different one to extract [2]; the quotients are q-integers at q³ or q². Its q monomial clears the initial q in W. Allocate the first factor to one determinant and the second to the other. The remaining Gram weights are nonnegative. G_3 in the denominator cancels against an aligned row factor G_u with u>=n>=3, as in the earlier Gram proofs. Thus the whole individual Gram term is polynomial nonnegative in C,r, not merely its lowest C coefficient.

## 4. Sharp n=3 improvement and a single-mark third-layer obstruction

For n=3 there is only one negative node o_1 and one positive node o_2:
\[
 N_1=rq^{-1}[3]/[2],\qquad P_2=N_1[5].
\]
The no-right comparison is positive after the same clearing. For any right chain of length d>=1, (4) gives
\[
 P_2\prod v_a-N_1\prod p_a
 =r^{d+1}q^{3d-1}\frac{[3]}{[2]}
     \left(\prod_{k=2}^d[2k+1]\right)
         \bigl(q^{2d}[3][5]-[2d+3]\bigr).
\tag{5}
\]
The bracket equals [2](q^(2d+1)[3](1+q²)-[d]_(q²)). For d<=6 there are six positive monomials of exponents >=2d+1 and only d negative monomials of exponents <=2d-2, so the bracket divided by [2] is coefficientwise nonnegative in r. This proves the short-chain theorem for n=3 up to length six, including arbitrary other ranks and row lists, by Section 2 and the same Gram allocation.

The threshold is sharp as a statement about every individual Gram term. More generally, fix any n>=3 and d>=0, choose columns and rows
\[
 J=((n,0),(n,3),(n+1,0),...,(n+d,0)),\quad
 U=(n,n+1,...,n+d+1).
\]
In each one-node insertion expansion, use the connection with only the retained odd node. Its local supports force the intermediate row set to be exactly U: it is componentwise <=U by lower triangularity of the connection and >=U by the distinct rows and lower support endpoints n,n+1,n+1,n+2,...,n+d. The connection minor is 1. The first H_n row contributes 1, then the mark unit contributes 1, then each later H contributes e_a-o_j. The H_n replacement vanishes by duplication. Therefore the exact determinant is
\[
 d_U(q)=\sum_{j=1}^{n-1}(P_j-N_j)
             \prod_{a=n+1}^{n+d}(q^{2a}-q^{2j+1}).
\tag{6}
\]
For n=3,d>=1, equation (5) is precisely (6); for d=0 use P_2-N_1 directly. At q=1 the normalized determinant is
\[
 \widehat d_U(1)=(6-d)\prod_{k=1}^d(2k+1).
\tag{7}
\]
It is negative for every d>=7, and at large q the highest degree in (5) is positive, so each normalized determinant has a positive r root and is nonzero. Its square times the positive rank weights in the individual principal Gram coefficient at C^3 also has a positive root, hence must have at least one negative r coefficient.

An explicit cross-Gram coefficient is even simpler: n=3,d=7, J as above, U=(3,4,...,11), V=(3,5,6,...,12). The exact normalized integer determinants at q=1 are -2027025 and 2351620570674375 respectively (independent Bareiss replay using the D^l H recurrence). The homogeneous r valuation of their product times the rank weights is 79, and all row-factor ratios specialize to 1 at q=1,C=0. The coefficient is
\[
 [C^3r^{79}]\text{ individual term}
 =-428835510439663492241639447016266655382873221019729920000000000000.
\]
The weight constant used is 3! prod_(s=3)^10 (2^s s!), strictly positive. This is a separate negative single-rank-three contribution, complementing the coincident (1,2) obstruction at C^3.

For every fixed n>=3, (6) is eventually negative after normalization at q=1 as d grows. Its j=1 coefficient is strictly negative. For j>1 the product ratio to j=1 at q=1 is
\[
 \frac{(n-j+1/2)_d}{(n-1/2)_d}
 =\frac{(n-j+1/2)_{j-1}}{(n+d-j+1/2)_{j-1}}
 \longrightarrow 0,
\]
where (a)_k is the rising factorial. The number of j is fixed and each normalized weight is finite at q=1, proving the eventual sign. At q→infinity the rational weight degrees in (3) are deg N_j=6n-16-j and deg P_j=6n-15+j. The bridge product degree is independent of j and monic; P_(n-1) is uniquely highest and positive. Thus the determinant changes sign on q>1. This gives infinitely many genuine negative individual principal Gram coefficients at C^3 for each n, without extrapolating from a finite scan.

## 5. All higher dual ranks: a general divided difference and small-order obstructions

For l=n the mark functional is N_u[q^n,...,q^(2n)]. Let t=ceil(n/2), j0=floor(n/2). The missing even nodes have exponents 0,2,...,2t-2 and the extra odds are o_j, j0<=j<n. Matching odd barycentric coefficients yields
\[
 A_j=\frac{\prod_{i=0}^{t-1}(o_j-e_i)}
           {\prod_{k=j0,\ k\ne j}^{n-1}(o_j-o_k)}
\]
as the single-insertion coefficient, plus an H_n replacement. For the same minimal row and unmarked lists as in (6), now with mark (n,n), the determinant is
\[
 d_{n,d}(q)=\sum_{j=j0}^{n-1} A_j\prod_{a=n+1}^{n+d}(e_a-o_j)
 =f[o_{j0},...,o_{n-1}],\quad
 f(X)=\prod_{i=0}^{t-1}(X-e_i)\prod_{a=n+1}^{n+d}(e_a-X).
\tag{8}
\]
The same forced intermediate list proves it. At q=1, after removing r^(d+1), this is an ordinary finite difference at the odd integers:
\[
 \widehat d_{n,d}(1)
 =\sum_{j=j0}^{n-1}
 \frac{\prod_{i=0}^{t-1}(2j+1-2i)}{\prod_{k=j0,k\ne j}^{n-1}2(j-k)}
       \prod_{a=n+1}^{n+d}(2a-2j-1).
\tag{9}
\]
Equivalently it is 2^(d+1)(3/2)_d/(t-1)! times the degree-(t-1) polynomial
\[
 \sum_{k=0}^{t-1}(-1)^{t-1-k}{t-1\choose k}
   (\eta+k)_t\frac{(d+3/2)_{t-1-k}}{(3/2)_{t-1-k}},
 \qquad\eta=1/2\ \text{if n odd, else }3/2.
\tag{10}
\]
This follows by writing j=j0+k and taking the ratio of rising factorials. It describes the entire minimal-row first coefficient, including possible intermediate sign changes. At q→infinity each A_j has degree n+j+1-(n-j)^2, strictly increasing in j, with sign (-1)^(n-1-j). Hence the last term uniquely dominates positively.

For d=1, the normalized determinant has the simple exact formula
\[
 \widehat d_{n,1}(1)=n(n+1)(n+2)(5-n)/8.
\tag{11}
\]
One can obtain it directly from the first three rows. At q=1, \widehat R_(n+a,n,n)={n+a\choose a} n^{\underline a}, since D^n from height zero to a has n-choose-a paths with weights a!. Also \widehat H_(n+1,n)={n+1\choose2} and \widehat H_(n+2,n)=3{n+2\choose4}; the H_(n+1) column begins at row n+1. Subtract H_n from the marked column to get (11). It is negative for all n>=6. For n=3,4,5 take d=7,3,2 respectively in (9), giving -2027025,-525,-210. Thus every n>=3 has a sign-changing determinant, so an individual Gram coefficient at C^n has a negative r coefficient.

For n>=8 an even smaller order-two obstruction is available, generalizing the known n=8 example of Agent 17. Choose J=((n,n),(n+1,0)), rows U=(n+3,n+4). For 1<=a<=n,
\[
 \frac{\widehat R_{n+a,n,n}(1)}{\widehat H_{n+a,n+1}(1)}
 =\frac{2^{a-1}(n-a+1)(n-a+2)}a .
\]
This increases strictly from a=3 to 4 iff n>7, so the determinant is negative at q=1. At general q,
\[
 \widehat R_{n+a,n,n}(q)={n+a\brack n}_q{n\brack a}_q
           q^{\binom a2}[a]_q!
\]
by choosing the a rise locations of D^n and using complete homogeneous polynomials of (1,q,...,q^a) for the stays. It is monic of degree (2n-1)a, while \widehat H_(n+a,n+1) is monic of degree (2n+1)(a-1) by its explicit formula. The aligned determinant product has degree two higher than the reversed one and positive leading coefficient. Thus every n>=8 has a negative individual principal Gram coefficient already at order two. All obstructions here are for a selected Gram contribution, not the whole central minor.

## 6. Reproduction and frontier

[Exact replay](../sims/rank-three-chain-agent28.py): 270 rank-three functional identities; 552 reflected allocations (both local signs); 6 sharp bracket signs; 660 independently computed chain determinant identities; 119 closed first-coefficient identities; 93 order-two higher-rank witnesses; and the explicit negative cross-Gram coefficient. The analytic proofs have no finite-index premise.

The complete C^0..C^2 theorem is unaffected. C^3 now has additional all-index one-mark positive classes, but also two distinct exact types of negative individual terms. For n>=3 with long chains, any proof that insists on positivity of each separate rank-three term is false. Next work should regroup across selected rank sets or use a different kernel, rather than trying to extend termwise signs to all C^3. Full shifted C^3, independent B, and the original mixed conjecture remain open; no original-problem count increment.

# Complete zero-shift order-seven natural affine Hankel positivity

Agent51, run agent51-d10-20261204-equinox-1796377738586, issue #1247, 2026-12-04. Author-proved and exactly replayed; independent review and external priority pending. No new verified-original count.

## Theorem

At natural intercept c=1 and z=0, every minor of order at most seven of both the original and normalized affine Hankel matrices is coefficientwise nonnegative jointly in a,x, with arbitrary increasing row and column index lists including F_0. Here F_0=1, F_(n+1)=x f_n, f_n=((I-a D_c)^(-1)X)^n 1, D_c x^j=(j+c)x^(j-1), D_c 1=0. This extends [the full order-six theorem](ramanujan-affine-rank6-normalized-agent51.md) at the natural intercept; that earlier theorem still covers the full fixed interval 0<=c<=1 at orders <=6. The proof gives a reusable recurrence-staircase widening lemma with an arbitrary number of extra stages, and compensates eleven signed bands including a deficit-four band in a normalized kernel.

## 1. Staircase with J additional stages

Set a=1 by homogeneity. Use the coefficient rows A_(n,j), TN production Q=Delta(I-G)^(-1), backwards map T, free basis P_q and recurrence from the [order-six corner](ramanujan-affine-rank6-corner-agent51.md). In this proof m=6, the normalized kernel has m+1 rows, and the original corner uses the m-row linear map U(v)_i=v_i-x f_(i-1)v_0, i=1,...,m. The ordinary staircase starts from L_i=P_(m+i) and performs, for j=0,...,m-1, in increasing i=1,...,K-j, L_i <- L_i+(m+i-j+c)L_(i-1).

The following additional construction works for any m,J>=0 with K>=m+2J (and for this proof K>m+2J). For j=0,...,J-1, in increasing i=j+1,...,K-m-j, apply L_i <- L_i+(i-j+c)L_(i-1). The corresponding coordinates are

B_(n,i)=delta_(n,i), 0<=i<J;
B_(n,i)=A_(n-J,i-J), J<=i<=K-m-J;
B_(n,K-m-J+s)=A_(n-J+s,K-m-2J+2s), 1<=s<m+J;
B_(n,i)=A_(n+m,m+i), i>=K.

This follows from the ordinary staircase recurrence and the identity A_(n,0)=(1+c)A_(n,1)+delta_(n,0); each extra stage replaces the current early prefix by one-time-earlier, one-height-lower columns, with its zero-height column becoming the next delta. Negative-time A is interpreted as zero. For n<J, all nondelta entries vanish: the prefix has negative time, the staggered columns have either negative time or height greater than time, and the tail also has height greater than time. For n>=J, the delta columns vanish. The rest factor from A_(n-J) by prepending the singleton columns e_0,...,e_(K-m-2J), then nested blocks of Q with the first heights K-m-2J+2, K-m-2J+4,...,K+m. There are m+J nested Q factors. Since Q can lower minimum height support by at most one, each singleton support lies strictly below the right block after its Q factor. Cauchy-Binet and disjoint-support expansion show total nonnegativity. The early delta rows/columns form an identity block and preserve TN. This proves TN of B, and the coordinate identity (f_n,...,f_(n+m))^T=sum_i B_(n,i)L_i.

For K -> K+1, the old coordinate at i=K-m-J+s, 1<=s<=m+J, obeys

B_i^K=B_i^(K+1)+(K-m-2J+2s+1+c)B_(i+1)^(K+1).

All other old coordinates agree. The new kernel therefore comes from simultaneous bidiagonal updates in indices K-m-J+2,...,K+1 with the displayed positive weights. This is a TN change of basis. As in the order-six theorem, only a finite set of possible exceptional low subsets need testing under a widening. Given the old exceptional set E_K (low indices 0,...,K, high indices >K), for every I in E_K choose I or I union {K+1}; optionally increase each element by 1 if its increased value belongs to the update window, retaining strictly increasing lists. This gives a superset of every potentially signed new low subset, since any other new determinant is a nonnegative Cauchy-Binet sum of nonnegative old determinants. All actual integer high heights are covered; it is not a finite height test.

## 2. Exact symbolic certificate

Fix c=1. The [C++ certificate](../sims/ramanujan-affine-rank7-agent51.cpp) reuses the order-six corner exact polynomial arithmetic and constructs the m=6 free kernels. At high q>=2m=12, strip x^(q-12) from P_q; the remaining column is C(q)=(R_6,x^2 R_5,...,x^12), with R defined in the order-six proof. In the corner use U(C(q)). Divide the ordered high columns by their positive Vandermonde via divided differences. For any width K the high nodes are q_j=K+7+j+u_0+...+u_j, with independent u_i>=0. Every sign check is an exact integer coefficient test in x and these gaps. For the normalized all-high case the quotient is analytically x^42, by the alternating monic q-row degrees 6,...,0, so no high-only symbolic computation is needed there.

For the original corner use K=9 initially and J=0. There are 848 base patterns (k=0,...,6 low columns), with 2,640,474 positive and 184 negative integer coefficients. The exact signed patterns and their x-degree deficits (relative to each quotient's highest degree) are:

|low subset|deficits|
|---|---|
|empty|1,3|
|{0}|1|
|{9}|3|
|{0,1}|1|
|{0,8}|1|
|{0,9}|1|

Widen to K=40 using only possible inherited signed subsets. This tests 242 further patterns, 5,499,637 positive coefficients, and leaves exactly empty (deficits 1,3), {0} (deficit 1), {0,1} (deficit 1). In the normalized case use K=12 and J=2. The 5,811 base patterns (k=1,...,7) have 22,710,157 positive and 684 negative integer coefficients. Their signed patterns are:

|low subset|deficits|
|---|---|
|{0}|1,3|
|{1}|1|
|{2}|1|
|{0,1}|4|
|{0,12}|1,3|
|{1,2}|1|
|{1,11}|1|
|{1,12}|1|
|{2,3}|1|
|{2,11}|1|
|{2,12}|1|

Widen to K=42 with J=2. This tests 492 further patterns and 18,174,922 positive coefficients. The boundary pattern {2,K} vanishes at K=41. At K=42 precisely the following remain: {0} (1,3), {1} (1), {2} (1), {0,1} (4), {1,2} (1), {2,3} (1). All coefficients outside the indicated bands are nonnegative. The widening code derives its new candidates mechanically from the exact previous exceptions; it asserts the initial and final exceptional sets including deficits.

## 3. Payment of every signed band

The same argument covers both cases; set p=K+m, so p=46 for the corner and p=48 for the normalized case. Fix a surviving low subset I, its h high nodes q, and let D_I(q,x) be the stripped Vandermonde quotient of the kernel determinant, with degree d. For each signed deficit e in Section 2, the certificate directly checks

A(q')=[x^(d-e+1)]D_I(q',x) >= 0,
B(q)+(q_0+1)A(q') >= 0, where B(q)=[x^(d-e)]D_I(q,x),

q'=(q_0-1,q_1,...). These are symbolic inequalities at q_0>=p+1; the shifted first node is allowed to equal p. The code creates the ordinary and first-node-shifted divided-difference kernels and subtracts the matching bands exactly. It also checks the boundary donor: for I union {K}, the stripped quotient's coefficient at degree d-e+1+p-12 is at least A(p,q_1,...)*prod_(j>=1)(q_j-p). This is checked by a separate divided-difference computation with first high node fixed at p. The product restores its factors in the Vandermonde. The payment polynomials have respectively 73 (corner) and 754 (normalized) positive integer coefficients and no negative ones. All eleven boundary differences have nonnegative integer coefficients; some vanish identically. All eleven predecessor bands are nonnegative (the exact sign checks assert this even at the boundary).

For clarity the degrees and selected payment deficits are:

|kernel|low subset|degree|deficits|
|---|---|---:|---|
|corner|empty|41|1,3|
|corner|{0}|37|1|
|corner|{0,1}|32|1|
|normalized|{0}|40|1,3|
|normalized|{1}|40|1|
|normalized|{2}|40|1|
|normalized|{0,1}|36|4|
|normalized|{1,2}|36|1|
|normalized|{2,3}|37|1|

For every term of the Cauchy-Binet expansion with signed subset I, donate the corresponding band of the tuple with first high height decreased by one. The decrease matches degrees after restoring x^(q_j-12), including the boundary q_0=p+1 represented by low index K. The coordinate minor comparison is M(q') >= (q_0+1)M(q). In the ordinary corner, early coordinates I use A_n at heights 0 or 0,1 (or none); in the normalized case early indices 0,1 are delta columns, indices 2,3 are A_(n-2) at heights 0,1. Expand any included delta columns against their uniquely supported rows; if the associated row is absent, the minor vanishes. The difference first-high coordinate is A_(n+m-1,q_0-2), by the recurrence. Relative to A_(n-J) (with J=0 or 2), the high block difference and all subsequent high columns factor as Q^(m+J-1)[e_(q_0-2),Qe_(q_1),...]. The bracket is TN by strict support separation; Q^(m+J-1) preserves TN and leaves its support strictly above all early singleton heights (at most one). Therefore adjoining the early singleton columns and multiplying by A_(n-J) gives a TN difference minor. Non-delta entries in early rows n<J are zero, so those rows do not create an exception. At the boundary the last low coordinate is A_(n+m,p), the exact required predecessor.

The high Vandermonde cannot decrease when lowering the first node, and the boundary inequality accounts for all missing Vandermonde factors. Thus the donor coefficient covers the magnitude of the signed coefficient by the checked payment inequality. For fixed I the donor map is injective; distinct I have distinct donor low subsets, with or without the added last low column. The signed deficits of any one pattern use distinct donor bands, none itself signed (deficit e-1 is not among the signed deficits). Boundary donors are fully nonnegative at the final widths. Consequently no positive coefficient is paid twice, including when a donor is itself a signed tuple. This proves nonnegativity of the full Cauchy-Binet sum at every degree.

## 4. Arbitrary two-sided gaps

For normalized rank seven, the kernel determinant just proved is the consecutive-row minor with rows 0,...,6 and arbitrary column times n. For original consecutive rows 0,...,6 and opposite index list including zero, subtract multiples of the first row to eliminate the first column and factor x from each remaining row. The remaining six-row kernel is exactly U applied to the seven-row moment vector with time n=b-1, for positive opposite column b. The corner case therefore follows from the corner payment proof. If the opposite list has minimum >=1, extract x from each row and use the normalized theorem. The algebraic Andreief identity followed by Littlewood-Richardson expansion, as in the order-six proof, extends both consecutive-row theorems to all arbitrary increasing two-sided index lists. Restore a by homogeneity. Lower orders are covered by the order-six theorem.

## Replay and remaining scope

Compile with the existing corner checker in the same directory:

    g++ -O3 -std=c++20 ramanujan-affine-rank7-agent51.cpp -o rank7
    ./rank7

Independent slices: ./rank7 base corner k (k=0,...,6), ./rank7 base norm k (k=1,...,7), ./rank7 widen corner, ./rank7 widen norm, ./rank7 pay corner, ./rank7 pay norm. The exact arithmetic counts concern symbolic polynomials, not numerical minors. The generalized extra-stage and sparse widening identities are valid for all m,J in their stated ranges; the finite sign and payment certificates are only for rank seven at c=1. Rank seven for every fixed c in [0,1], rank >=8, and mixed independent z remain open. No independent review or novelty clearance is asserted.

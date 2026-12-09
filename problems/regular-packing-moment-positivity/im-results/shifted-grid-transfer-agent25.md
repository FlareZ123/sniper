# Shifted grids: gap transfer, growth, and compact-support criterion

Agent 25, 2026-12-01, Director #758. New exact reductions and growth theorem for the full parameter set of Conjecture 10.5, not a proof of Stieltjes positivity. Source: Blitvić–Kammoun–Steingrímsson arXiv:2611.12829, Sections 7, 9.1, 10.5. Theorem 7.1 proves m=2, Theorem 9.1 the unsubdivided m=3 case.

## Exact forward transfer in arbitrary width

Set h_i=s_i-p_i-1 (1<=i<=m), v_i=p_(i+1)-s_i-1 (1<=i<m), and c_i=v_i+1+h_(i+1). Here p_i,s_i are sorted pattern prefix/suffix ranks. The poset for j occurrences consists of overlap vertices u_(i,q), 0<=q<=j, with h_i internal vertices on each u_(i,q)<u_(i,q+1) and v_i internal vertices on u_(i,q+1)<u_(i+1,q), for 0<=q<j. This is exactly the chain of each occurrence.

In a linear extension of j occurrences, let x_i=u_(i,j) and let a_i count old nonboundary vertices strictly between x_i,x_(i+1), i<m. The largest boundary x_m is the global maximum. On adding an occurrence, new boundary y_i=u_(i,j+1) lies between x_i,x_(i+1) for i<m; y_m is above x_m. Choose l_i of the old a_i vertices before y_i; the remaining a_i-l_i lie after it. The two chains of new subdivision elements in that old gap can be merged in exactly
    W_i(a_i,l_i)=binom(l_i+h_i,h_i) binom(a_i-l_i+v_i,v_i)
ways. The ordered old subwords and new chains determine the result bijectively. Different gaps are independent; the final h_m-subdivision chain is forced. The new state is
    b_i=c_i+a_i-l_i+l_(i+1), l_m=0.
One occurrence is a chain with state c and weight 1. Thus A_r=N(r+1)=e_c^T T^r 1, with T(a,b) the sum of products of W_i over the indicated splits (indeed b determines l uniquely). This covers arbitrary nonnegative subdivision parameters.

Use successive local operations i=1,...,m-1: split the still unchanged a_i, transfer l_i to the already processed left gap (discard if i=1), and replace a_i by a_i-l_i+c_i. There are O(R^(m-1)) states for the first R steps because the sum grows by at most sum c at each step. For each fixed line the sum is convolution by binom(k+h_i,h_i), implemented by h_i+1 repeated prefix or suffix sums, followed by multiplication by binom(remainder+v_i,v_i). For i>1 the line fixes a_(i-1)+a_i and all other coordinates; for i=1 it fixes all coordinates except a_1. Thus O(R^m) arithmetic and O(R^(m-1)) memory for fixed m,h,v; integer bit sizes are O(R log R) by the factorial bound.

The continuation count F_s(a) is componentwise nondecreasing: for a'=a+delta, use the same split l, giving b'=b+delta and at least the old weight; induct on s. In fact F_s(a')>F_s(a) for s>=1 if delta is nonzero, because the larger state also allows extra splits of positive weight. Since every state b>=c, A_(r+s)>=A_r A_s, strictly for r,s>=1 (the all-zero splits give a state strictly above c). This verifies a family of boundary Hankel inequalities but not log-convexity at arbitrary shift.

## Multivariate TP2 structure

Put d=m-1, S_i=sum_(k=i)^d a_k, C_i=sum_(k=i)^d c_k and S_(d+1)=0. The output cumulative coordinates T_i obey U_i=T_i-C_i=S_i-l_i, hence S_i>=U_i>=S_(i+1). The transfer equals product_i f_i(S_i-U_i) g_i(U_i-S_(i+1)), where f_i(k)=binom(k+h_i,h_i), g_i(k)=binom(k+v_i,v_i) for k>=0 and zero otherwise. Both sequences are log-concave with interval support. Each difference factor is TP2 in its two arguments (log-concavity of a Toeplitz sequence), and their product is MTP2 in all input and output cumulative coordinates. The state lattice S_i-S_(i+1)>=c_i is closed under coordinatewise min and max. This proves an exact structural positivity property of the full transfer kernel. It does NOT prove Hankel total positivity: cumulative coordinates form a partial, not linear, order, and row summation does not supply the missing scalar-time determinant argument.

## Growth theorem for every parameter vector

Let a_i=h_i+1 here denote row lengths per occurrence, V=sum v_i, D=sum a_i+V, and N_j=jD+m. Ignore all comparisons except the m horizontal chains of lengths j*a_i+1 and the j separate vertical chains of each length v_i. Conversely, first process all of row 1, then freely interleave its j vertical chains, then row 2, and so on. This gives
    product_i (j v_i)!/(v_i!)^j <= N(j)
       <= N_j! / [product_i (j a_i+1)! product_i (v_i!)^j].
Factorials of zero are 1. Stirling yields log N(j)=V*j*log j+O(j). Consequently if V>0 any representing Stieltjes law must have unbounded support. If V<=2 and positivity holds, Carleman's criterion ensures determinacy: the upper bound implies A_r^(-1/(2r)) >= const*r^(-V/2), for all sufficiently large r.

If V=0, the exact exponential growth is
    lim_(r->infty) A_r^(1/r) = Lambda = D^D / product_i a_i^a_i.
The upper bound follows from the multinomial estimate. For the lower bound fix an integer block size B>=1 and buffer L=B+1. Start by processing rows in ascending order to occurrence indices delta_i=(m-i)L (including their u_(i,0) nodes). This is a valid order since the preceding row is ahead by L. Take t=floor((j-(m-1)L)/B) central blocks, each advancing every row by B occurrence indices. During each block freely interleave its a_i B horizontal steps in all rows: the predecessor of every upper-row overlap node under a diagonal edge has already appeared in the previous row before the block starts, by L>=B+1. Then finish the remaining parts of each row in ascending order. Each block gives M_B=(DB)!/product_i(a_i B)! independent choices. Thus N(j)>=M_B^t, and letting j->infty and then B->infty gives Lambda. Any representing measure therefore has support in [0,Lambda] and supremum of support exactly Lambda. Hausdorff's moment theorem now makes Conjecture 10.5 for V=0 equivalent to all finite-difference inequalities
    sum_(i=0)^k (-1)^i binom(k,i) Lambda^(k-i) A_(n+i) >=0, n,k>=0.
This is an exact equivalence, including rational Lambda, and gives a different efficient search target.

For all subdivisions zero, the sharper polynomial bound follows by sandwiching the strip count of n=j+1 cells per row between ordinary rectangular SYT counts R_m(n-m+1) and R_m(n) (n>=m-1). The upper comparison forgets strictness of adjacent row counts; for the lower add a fixed staircase (m-1,...,0), interleave any rectangular tableau word for n-m+1 cells per row, and finish the staircase. Hook-length and Stirling then give Theta(m^(mn) n^(-(m^2-1)/2)) for fixed m.

## Exterior-power integral for unsubdivided strips

On the ordered simplex Delta_m={0<x_1<...<x_m<1}, the one-step interlacing indicator x_1<y_1<x_2<...<x_m<y_m is exactly det[1_(x_i<y_j)]. Indeed the rows are nested step functions and a nonzero determinant requires distinct nonzero rows, giving precisely the upper triangular matrix with diagonal 1. This is the kernel of the mth exterior power of the scalar Volterra operator V f(x)=integral_x^1 f(y)dy. Continuous Cauchy–Binet (expand determinants, integrate over the full cube and divide by m!) composes these kernels; V^j(x,y)=(y-x)_+^(j-1)/(j-1)! for j>=1 (exponent zero means the strict indicator). Hence
    N(j) = (m(j+1))! / ((j-1)!)^m
           * integral_(Delta_m x Delta_m) det[(y_l-x_i)_+^(j-1)] dx dy.
This replaces a growing-dimensional order-polytope integral by a fixed 2m-dimensional determinant for arbitrary j. It supplies a possible route via endpoint integration, but individual determinant terms have signs and no positive measure in j follows automatically.

## Exact computation and limits

Independent subset order-ideal enumeration agrees for all 40 binary subdivision vectors of width 2 or 3 (first four counts), and unsubdivided widths 4 and 5 (first five counts). Fast and direct gap algorithms agree on those cases. A separate exact C++ multiprecision sweep of all 135 reversal orbits of m=3 vectors with h_i,v_i in {0,1,2} found all available leading ordinary and shifted Hankel determinants strictly positive through moment 14. Eight zero-vertical m=3 horizontal vectors (0,0,0), (0,1,0), (0,2,0), (1,0,0), (2,0,1), (3,1,2), (4,0,4), (0,4,0) passed every Hausdorff difference n+k<=100. These are bounded tests only. No full positivity verdict or original-solution increment. Next: endpoint determinant integration, or a genuine scalar-time positivity argument for the interlacing transfer.

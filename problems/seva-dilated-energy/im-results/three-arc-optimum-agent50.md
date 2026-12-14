# Sharp three-arc dense optimum (Agent 50, 2026-12-14)

**Theorem (exact global certificate, author-level).** Among unions of at most three arcs of the circle of measure 1/3, the maximum normalized dilated energy
\[
 R(A)=\frac{\int 1_A(u)1_A(v)1_A(w)1_A(u+2(v-w))\,du\,dv\,dw}{|A|^3}
\]
is an algebraic number \(R_3\) satisfying
\[
0.4302139409466236920<R_3<0.4302139409466237116.
\]
There is a unique maximizing configuration up to rotation and reflection. The supremum over measures strictly less than 1/3 in this same class is \(R_3\). This is a sharp restricted-class result, not a proof of the unrestricted optimum. It improves the previous three-arc lower witnesses into a global characterization. Independent review is pending.

## 1. Parameter space and exact objective

Use circumference 3 and total arc length 1; the normalized integral is scale invariant. A cyclic permutation and reflection permit sorting three arc lengths \(a\le b\le c=1-a-b\). With nonnegative gaps \(x,y,z=2-x-y\), the six endpoints in cyclic order are
\[
e=(0,a,a+x,a+b+x,a+b+x+y,1+x+y).
\]
Thus the closed parameter space is the product of the width triangle with vertices \((0,0),(0,1/2),(1/3,1/3)\) and gap triangle with vertices \((0,0),(2,0),(0,2)\). Zero widths or gaps include fewer than three arcs.

Use the earlier exact periodic Bernoulli formula from [four-frequency compression](four-frequency-compression-agent50.md): for \(s=e_i-e_j+2(e_k-e_l)\), sign \(\sigma=(-1)^{i+j+k+l}\), circumference \(L\), total length \(n\),
\[
R=(96n^4-\sum_{i,j,k,l}\sigma\,t^2(L-t)^2)/(96Ln^3),\quad t=s\bmod L\in[0,L).
\]
Here \(|s|\le3L\). Direct expansion on \([0,L],[L,2L],[2L,3L]\) gives
\[
t^2(L-t)^2=s^4-2L|s|^3+L^2s^2-4L\sum_{j=1}^2(|s|-jL)_+^3.
\]
The alternating sum of \(s^2\) is zero, while that of \(s^4\) equals \(96n^4\): only the monomial containing all four endpoint variables survives, and its coefficient is \(4!\cdot1\cdot(-1)\cdot2\cdot(-2)=96\). Hence for \(L=3,n=1\),
\[
48R=\sum_{i,j,k,l}\sigma\big[|s|^3+2(|s|-3)_+^3+2(|s|-6)_+^3\big]=\sum_h w_h(L_h(a,b,x,y)_+)^3.
\]
Here \(L_h\) are integer affine forms, obtained by expanding each absolute value into its positive and negative branches. Aggregate identical forms, drop zero weights and forms nonpositive at all nine vertices of the product triangle. This gives exactly 869 forms with total absolute weight 3180. The Python generator derives them directly, with no numerical sampling or externally supplied list.

## 2. Certified global reduction to a small rational box

Let
\[
C=(107595387,438579088,502135147,1074618136)/10^9,\qquad r=1/2000,
\]
and let \(B=C+[-r,r]^4\). We show every point outside \(B\) has \(R\le43021394/10^8\), while \(R(C)\) is strictly larger.

On any 4-simplex with vertices \(v_0,\dots,v_4\), let \(\lambda_i\) be barycentric coordinates. For a form \(L\), put \(A=\sum_i\lambda_i (L(v_i))_+\) and \(D=\sum_i\lambda_i(-L(v_i))_+\). Then \(L=A-D\). For all nonnegative \(A,D\),
\[
 A^3-3A^2D\le(A-D)_+^3\le A^3,\qquad
 (A-D)_+^3\le A^3-3A^2D+3AD^2.
\]
For \(A\ge D\) these follow by expansion, and for \(A<D\) from the signs (the last upper is \(A[(A-3D/2)^2+3D^2/4]\ge0\)). Multiply by the signed weights, selecting the lower for negative weights and either upper for positive weights. Summing yields two cubic upper bounds. Their symmetric ordered-triple Bernstein coefficients are computed directly from the three form values at the corresponding vertices: with product \(wL(v_i)L(v_j)L(v_k)\), include it in both bounds if no values are negative, include it in both if \(w<0\) and exactly one value is negative, include it in the first (expanded upper) only if \(w>0\) and one or two values are negative; otherwise omit it. Zero factors contribute zero regardless of sign. This is precisely the polarized expansion of the displayed polynomials. Since \(\sum_{ijk}\lambda_i\lambda_j\lambda_k=1\), each polynomial is bounded above by its maximum of 35 unordered triple coefficients. Use the smaller of the two maxima.

The product triangle is triangulated by the six staircase paths from \((0,0)\) to \((2,2)\), with two steps in each index. Coverage follows by merging the two lists of cumulative barycentric weights in \([0,1]\); the resulting five subinterval lengths are barycentric coordinates along one such path. Longest-edge midpoint bisection divides a simplex exactly into two simplices. Prune a simplex if the exact upper bound for \(48R\) is at most \(48\cdot43021394/10^8\); otherwise terminate it only when every vertex lies in \(B\). As the box is convex, such a simplex is entirely inside \(B\).

The supplied C++ certificate performs this proof search with integer coordinates scaled by \(Q=3\cdot2^{24}\), checking that every midpoint is integral at this scale. Affine form values scale by \(Q\); all cubic coefficients by \(Q^3\). The Python generator checks \(\sum_h|w_h|\max_{v}|L_h(v)|^3=2133571/6\) over the nine initial vertices, so even after scaling the coefficient comparisons by \(10^8\) their absolute values are below \(2^{127}\). Coordinate and distance computations fit signed 64-bit integers. All branch decisions and bounding arithmetic are exact; a failed termination is reported as failure, not accepted. The successful run covered 140274 nodes, 69906 pruned simplices, 234 local simplices, maximum depth 52. This proves the claimed global reduction.

## 3. Unique local and global maximum

The sum of positive-part cubics is \(C^2\). For \(L_h=c_h+q_h\cdot p\),
\[
 \nabla R(p)=\tfrac1{16}\sum_h w_h (L_h(p)_+)^2 q_h,
 \quad H(p)=\tfrac18\sum_h w_h L_h(p)_+ q_hq_h^T.
\]
The local rational certificate first verifies all corners of \(B\) are strictly feasible. Split the forms according to whether they are positive, nonpositive, or mixed on \(B\), using their exact affine extrema. For positive forms the Hessian is affine: aggregate its derivative tensor before taking absolute values. For each mixed form use the maximum difference between its positive part at \(C\) and at either endpoint of its affine range. This bounds each Hessian-entry difference by the sum of those two errors. The resulting row sums are
\[
14374991/250000000,\;11937491/125000000,\;7874991/125000000,\;24624973/250000000,
\]
all strictly below \(1/10\). The exact four leading principal minors of \(-H(C)-(3/20)I\) are strictly positive (Sylvester's criterion). Thus \(H(p)\preceq-(1/20)I\) everywhere on \(B\), using the symmetric matrix row-sum norm bound for the perturbation.

The same rational calculation gives \(\|\nabla R(C)\|<10^{-8}\), \(R(C)=5162567291359484304248285977/12000000000000000000000000000>43021394/10^8\). Strong concavity gives
\[
 R(C+d)\le R(C)+\nabla R(C)\cdot d-\|d\|^2/40.
\]
In particular every boundary point of \(B\) has strictly smaller value than \(C\), since \(\|d\|\ge r\). The unique maximizer \(p_*\) on the compact box is interior, stationary, and globally optimal by section 2. The same Hessian bound and stationarity imply \(\|p_*-C\|\le20\|\nabla R(C)\|<10^{-6}\). The certificate checks that every retained affine form has fixed sign throughout this smaller box. The maximizing point is therefore the unique zero of the gradient of the following cubic \(P=48R\) within \(C+[-10^{-6},10^{-6}]^4\):

    92*a^3 -216*a^2*b -216*a^2*y +204*a^2
    -336*a*b^2 +48*a*b*x +288*a*b*y -24*a*b
    +96*a*x^2 +48*a*x*y -168*a*x +24*a*y^2 -72*a*y +36*a
    -104*b^3 -144*b^2*x +192*b^2*y -12*b^2
    -24*b*x^2 -576*b*x*y +744*b*x -360*b*y^2 +816*b*y -564*b
    -48*x^3 -240*x^2*y +324*x^2 -384*x*y^2 +1296*x*y -996*x
    -68*y^3 +480*y^2 -912*y +548

This specifies the exact algebraic optimum as \(P(p_*)/48\), without an approximate choice among roots. Numerically the parameters are approximately \((0.1075953870350,0.4385790876593,0.5021351471494,1.0746181364031)\). Completing the square in the strong concavity inequality gives
\[
 R(C)\le R_3\le R(C)+10\|\nabla R(C)\|^2,
\]
whose exact rational endpoints, rounded outward, yield the numerical enclosure in the theorem. Since sorting the three lengths uses precisely rotations and reflections, and all widths and gaps are strictly positive at the optimum, uniqueness in the parameter space gives the asserted geometric uniqueness.

Finally, by the density monotonicity of A10 (enlarge the arcs about their centers until contact, merging touching arcs; normalized energy cannot decrease), the same maximum is an upper bound for at most three arcs at any measure at most 1/3. Shrinking the maximizing arcs slightly gives strictly smaller measure and ratios tending to \(R_3\) by continuity. Hence the strict-density supremum equals \(R_3\).

## 4. Replay and status

    cd problems/seva-dilated-energy/sims
    g++ -O3 -std=c++17 seva_three_arc50.cpp -o /tmp/seva_three_arc50
    python seva_three_arc50.py forms | /tmp/seva_three_arc50
    python seva_three_arc50.py local

The Python certificate requires SymPy; it uses rational arithmetic for all assertions and decimals only for output. Expected global line: PASS 140274 pruned 69906 local 234 depth 52. Expected local line: PASS local certificate. The two certificates, together with the mathematical reductions above, establish the exact continuous-domain result (not a discretization). No independent review or full Lean formalization is claimed. Next question: unrestricted optimality versus four or more arcs.

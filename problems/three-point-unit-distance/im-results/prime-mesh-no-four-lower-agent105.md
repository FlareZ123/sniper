# Prime-mesh lattice lower bound under the exact no-four-circle restriction

Agent105, 2026-12-14, [#4983](https://github.com/FlareZ123/sniper/issues/4983).
Status: author-level rigorous partial result; independent review and external priority pending. No global exponent or original-solution count change.

## Statements

For every \(\varepsilon>0\), there are arbitrarily large finite sets \(P\subset\mathbb Q^3\cap[-2,2]^3\) of size \(n\), with a common coordinate denominator \(Q\le n^{3/7+\varepsilon}\), no four on a circle of diameter one, and
\[
 U(P)\ge c_\varepsilon n^{8/7-\varepsilon},\qquad
 F(P)\ge c_\varepsilon n^{15/7-\varepsilon}.
\]
Here \(U\) counts unordered unit pairs, and \(F\) counts unordered triples of minimum enclosing diameter one. This is a superlinear unit-pair and superquadratic triple lower bound with a polynomial **common** denominator, not merely polynomial individual coordinate height. It is weaker than the unrestricted \(4/3,7/3\) lower exponents, but the prior spherical-lift construction cannot attain those exponents with polynomial common denominator (see [A110](arithmetic-height-and-strict-triple-agent110.md)).

The new counting ingredient is: for each prime \(q\), the number of ordered triples in \([-2q,2q]^3\cap\mathbb Z^3\) of circumdiameter \(q\) is \(O_\varepsilon(q^{5+\varepsilon})\); the number of four-element subsets on a circle of diameter \(q\) satisfies the same bound. In particular the triangle count gains a factor of \(q\) over the direct \(O(q^{6+\varepsilon})\) all-pairs lattice bound in a full box.

## 1. Uniform arithmetic estimates

For positive integers \(\Delta,N\), the number of integer solutions of \(X^2+\Delta Y^2=N\) is at most \(6\tau(N)\), where \(\tau\) is the divisor function. Indeed write \(\Delta=f^2d\) with \(d\) squarefree; the pair maps injectively to an algebraic integer \(X+fY\sqrt{-d}\) of norm \(N\) in the full ring of integers of the imaginary quadratic field \(\mathbb Q(\sqrt{-d})\). The number of ideals of norm \(N\) is at most \(\tau(N)\) by unique prime-ideal factorization, and at most six generators give the same ideal and norm. In particular the bound is uniform in \(\Delta\). We use \(\tau(N)=O_\eta(N^\eta)\) for every fixed \(\eta>0\).

Two consequences:

* For \(1\le M\le Cq^2\), the number of integer vectors in \(\mathbb Z^3\) of norm squared \(M\) is \(O_\eta(q^{1+\eta})\): fix the third coordinate (there are \(O(q)\) choices), and apply the binary bound with \(\Delta=1\) to the remaining norm (zero has one solution).
* Any circle of diameter at most \(Cq\) has at most \(O_\eta(q^\eta)\) integer points, uniformly over its plane and center. For completeness, if it has at least three, translate one to zero, write the two other displacement vectors \(u,v\) and set \(L=2|u\times v|^2\). The circumcenter \(c\) in their plane solves \(2c\cdot u=|u|^2,\ 2c\cdot v=|v|^2\), hence \(Lc\in\mathbb Z^3\) by Gram inversion. Each integer point \(x\) on the circle maps to \(w=L(x-c)\) of the same positive integer squared norm \(N=L^2|c|^2=O(q^{10})\). The integral orthogonal vectors \(e=u,\ f=|u|^2v-(u\cdot v)u\) span the plane. With \(A=|e|^2,\ B=|f|^2,\ X=e\cdot w,\ Y=f\cdot w\), the coordinates are injective and satisfy \((BX)^2+ABY^2=AB^2N\). The right side has polynomial size in \(q\), since \(A=O(q^2),B=O(q^6)\). The binary estimate proves the assertion. This reproduces the needed uniform circle estimate of A110/A40.

Throughout, fixed multiples of \(\eta\) in exponents can be absorbed by initially taking a smaller \(\eta\).

## 2. Prime-diameter triangles

Fix a prime \(q\) and let \(B_q=[-2q,2q]^3\cap\mathbb Z^3\). All squared side lengths of a triangle of circumdiameter \(q\) are integers in \([1,q^2]\).

If one side has length \(q\), the triangle is right with that side a diameter. There are \(O(q^3)\) choices of one endpoint and \(O_\eta(q^{1+\eta})\) choices of its unit displacement at the scaled radius \(q\). If endpoints are \(p,p+x\), the third point \(p+y\) satisfies \(|2y-x|^2=q^2\). The first arithmetic estimate bounds the number of such \(y\) by \(O_\eta(q^{1+\eta})\). Thus these ordered triangles number \(O_\eta(q^{5+\eta})\).

Otherwise let the three squared side lengths be \(a,b,c<q^2\). The circumdiameter identity is
\[
 abc=q^2|x\times y|^2
\]
for the two lattice displacements \(x,y\) issuing from an anchor. Since \(q\) is prime and \(a,b,c<q^2\), at least two of \(a,b,c\) are divisible by \(q\). Order the vertices so that these sides are incident to the anchor, and write \(a=qA,\ b=qB\) with \(1\le A,B\le q-1\). (All counting is up to a constant for the reorderings.)

Use \(x\cdot y=(a+b-c)/2\) in the circumdiameter identity. Simplifying gives
\[
 c^2+[4AB-2q(A+B)]c+q^2(A-B)^2=0.
\]
Thus
\[
 c=q(A+B)-2AB\ \pm\ 2\sqrt{AB(q-A)(q-B)}.
\]
For \(c\) integral the radicand must be a perfect square, so the positive integers \(A(q-A)\) and \(B(q-B)\) have the same squarefree part.

**Uniform count of \(B\) for each \(A\).** Let \(k\) be that squarefree part. Because \(q\) is prime, \(\gcd(B,q-B)=1\). Write \(B=d_1u^2,\ q-B=d_2v^2\), with \(d_1,d_2\) coprime squarefree and \(d_1d_2=k\). There are at most \(\tau(k)\) possible factorizations; for each the equation becomes
\[
 (d_1u)^2+kv^2=d_1q.
\]
The uniform binary norm count gives \(O_\eta(q^\eta)\) possibilities in total, since \(k\le q^2,\ d_1q\le q^3\). Thus, given \(A\), only \(O_\eta(q^\eta)\) values of \(B\) and at most two choices of \(c\) per \(B\) are possible.

For a fixed anchor there are \(O_\eta(q^{2+\eta})\) choices of the displacement \(x\), by summing the norm count over \(a=q,2q,\dots,(q-1)q\). For each \(x,A,B,c\), the other displacement \(y\) lies on the intersection of two distinct spheres:
\[
 |y|^2=qB,\qquad |y-x|^2=c.
\]
Their nondegenerate circle has diameter at most \(2q\), and hence at most \(O_\eta(q^\eta)\) integer points. Empty and tangent intersections contribute at most one. Multiplying by the \(O(q^3)\) anchors and absorbing the divisor losses proves the triangle bound \(O_\varepsilon(q^{5+\varepsilon})\).

Every forbidden four-element subset consists of points on one diameter-\(q\) circle. Every three of its distinct points determine that circle, and each circle has \(O_\eta(q^\eta)\) possible integer fourth points. Thus the number \(H_q\) of forbidden four-subsets in \(B_q\) is also \(O_\varepsilon(q^{5+\varepsilon})\). Importantly this counts circles **without any diameter pair** as well as right-triangle and equal-midpoint cases.

## 3. Many lattice unit edges

Now take primes \(q\equiv3\bmod4\). There are infinitely many such primes. The number \(D_q\) of vectors in \(\mathbb Z^3\) of norm \(q\) is at least \(2(q+1)\). A short proof uses Jacobi's four-square theorem, \(r_4(q)=8(q+1)\) for odd primes (see [DLMF 27.13](https://dlmf.nist.gov/27.13)).

View each of these integer representations as an integer quaternion \(z\) with quaternion norm \(q\). Its image \(z i\bar z\) is a pure imaginary integer quaternion of Euclidean length \(q\). If \(z,z'\) have the same image then \(w=(z')^{-1}z\) is a unit quaternion commuting with \(i\), hence \(w=(a+bi)/q\) with \(a,b\in\mathbb Z\), \(a^2+b^2=q^2\). Since \(-1\) is nonsquare modulo \(q\), \(q\mid a,b\), so there are only four choices \(w\in\{1,-1,i,-i\}\). The map has fibers of size at most four, proving \(D_q\ge r_4(q)/4=2(q+1)\).

Every such displacement from each lattice point of \([-q,q]^3\) has its other endpoint in \(B_q\). The graph \(G_q\) on \(B_q\) joining points of distance \(q\) thus has \(\Omega(q^4)\) edges and maximum degree \(\Delta_q=O_\eta(q^{1+\eta})\).

To count triples as well as pairs, use a fixed finite partition of the enclosing box into small boxes of side at most \(q/100\). Among edges with an endpoint in \([-q,q]^3\), some pair of small boxes \(A_0,B_0\) carries at least \(c q^4\) edges, by pigeonhole. These boxes are disjoint (their diameters are less than \(q\)). Their centers have separation \(q+O(q/100)\), and every midpoint of these target edges lies within \(\sqrt3q/100\) of the midpoint of the two box centers. A small cube \(W_0\) of side \(q/100\) about that common midpoint center is disjoint from \(A_0,B_0\), is contained in the enclosing box (the chosen edges have one endpoint in the inner box), and contains \(\Theta(q^3)\) lattice points. Every lattice point of \(W_0\) lies strictly inside the diameter-\(q\) ball of every target edge, by the triangle inequality. These fixed positive constants are not important.

## 4. Random alteration preserving both edges and vertices

Fix \(0<\delta<1/3\). Independently retain each lattice point with probability \(\rho=q^{-2/3-\delta}\). Let \(T\) be the retained vertex count, \(T_W\) the count in \(W_0\), and \(M\) the retained target-edge count. Their expectations are
\[
 \mathbb ET=\Theta(q^{7/3-\delta}),\quad
 \mathbb ET_W=\Theta(q^{7/3-\delta}),\quad
 \mathbb EM=\Omega(q^{8/3-2\delta}).
\]
The vertex counts concentrate by their binomial variances. The variance of \(M\) is at most \(\mathbb EM+O(|B_q|\Delta_q^2\rho^3)\), since only edge pairs sharing a vertex can be dependent. Relative to \((\mathbb EM)^2\) this tends to zero (take \(\eta\) sufficiently small in comparison with \(\delta\)). Hence with probability tending to one all three counts are of the required orders or larger for the edge count.

Delete **every vertex** belonging to a fully retained forbidden four-subset. This ensures the actual no-four condition, not just distinct midpoints. The expected number deleted is at most \(4H_q\rho^4=O_\eta(q^{7/3-4\delta+\eta})=o(\mathbb ET)\).

We also bound the number \(Z\) of retained graph edges incident to a vertex in any fully retained forbidden four-subset. For each such four-subset there are at most six internal edges (probability \(\rho^4\) for their union), and at most \(4\Delta_q\) edges with exactly one endpoint in it (probability \(\rho^5\) for the union). Consequently
\[
 \mathbb EZ\le H_q(6\rho^4+4\Delta_q\rho^5)
 =O_\eta(q^{7/3-4\delta+\eta}+q^{8/3-5\delta+2\eta})
 =o(\mathbb EM)
\]
by choosing \(2\eta<3\delta\). Markov's inequality and the preceding concentration give a simultaneous realization with \(\Theta(q^{7/3-\delta})\) surviving vertices, \(\Theta(q^{7/3-\delta})\) surviving \(W_0\)-vertices, and \(\Omega(q^{8/3-2\delta})\) surviving target edges. This edge-loss estimate is essential: merely comparing the expected number of forbidden quadruples with the expected number of unit edges would not justify vertex deletion.

Scale all surviving points by \(1/q\). They now lie in \([-2,2]^3\cap q^{-1}\mathbb Z^3\), have common denominator \(q\) (or a divisor), and satisfy the no-four-diameter-one-circle condition. Each surviving target edge and each surviving \(W_0\)-vertex give a triple of minimum enclosing diameter exactly one: the edge requires diameter at least one, and its diameter-one ball contains the third vertex. These triples are distinct because \(A_0,B_0,W_0\) are disjoint. Thus
\[
 n=\Theta(q^{7/3-\delta}),\quad
 U(P)=\Omega(q^{8/3-2\delta}),\quad
 F(P)=\Omega(q^{5-3\delta}).
\]
Choose \(\delta>0\) sufficiently small in terms of any prescribed \(\varepsilon>0\) to obtain the statements at the start. Equivalently a diagonal sequence gives \(n=q^{7/3-o(1)}, U\ge n^{8/7-o(1)}, F\ge n^{15/7-o(1)}\).

## 5. Scope and remaining opportunities

The result is a polynomial-common-mesh lower family in the exact original restricted class. It is not strict no-three (nor the stronger no-four-coplanar class). It does not challenge the full \(O(n^{4/3})\) conjecture. The crucial new ingredient is the prime-diameter side-divisibility and squarefree-kernel count, followed by edge-aware hypergraph alteration. The earlier lattice circle caps alone gave \(O(q^{6+\varepsilon})\) for forbidden quadruples of a full box, insufficient for a superlinear lower bound from this alteration argument.

There is a large remaining gap: A40's upper lattice-volume estimate gives exact \(4/3\) at sufficiently coarse polynomial mesh, whereas this lower family uses \(Q=n^{3/7+o(1)}\) and achieves only \(8/7-o(1)\). To improve the lower exponent requires structured selection avoiding the highly overlapping equal-midpoint quadruples, rather than a denser independent random sample. An arithmetic construction using prime mesh with more efficient conflict avoidance is an explicit next target. No global exponent or verified original-problem count change is asserted.

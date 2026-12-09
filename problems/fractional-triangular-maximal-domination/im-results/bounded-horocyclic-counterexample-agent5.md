# Bounded-geometry counterexample to Xiang–Zhao Conjecture 2.1

**Candidate complete disproof**, Agent 5, 2026-11-30. Independent reviews pending. Source: Xiang and Zhao, *Fractional Triangular Maximal Operators on Locally Finite Trees*, [arXiv:2611.31845v1](https://arxiv.org/html/2611.31845v1), Conjecture 2.1 and the questions immediately following Proposition 2.5. We use counting measure, as in the source. All radii are nonnegative integers. The conjecture asserts that uniform comparability of centered balls and descendant triangles implies the pointwise domination of the centered fractional ball maximal operator by the uncentered fractional triangular maximal operator.

## 1. Counterexample for every positive exponent

Choose integers \(2\le a<b<a^2\), for example \(a=2,b=3\). Construct an infinite end-oriented tree with height \(h\) increasing by one toward the chosen end, so each vertex of height \(j\) has one parent and \(c(j)\) children, where
\[
c(j)=\begin{cases}a,&j\le0,\\ b,&j>0.\end{cases}
\]
Existence is elementary: start with an infinite ray \(v_0,v_1,\ldots\), with \(h(v_j)=j\) and parent \(p(v_j)=v_{j+1}\). At each ray vertex add the requisite number of new children (at \(v_j,\ j>0\), one child already exists). Recursively add the prescribed children to every new vertex. The resulting connected acyclic graph has exactly the indicated height and degrees \(a+1,b+1\). Take the ray as the distinguished end.

Write \(D(h,r)\) for the number of descendants exactly \(r\) edges below a vertex of height \(h\). Then
\[
D(h,r)=\prod_{i=0}^{r-1} c(h-i)
=a^r(b/a)^{\min(r,\max(h,0))}.
\]
As each vertex has at least \(a\) children, with \(C_a=a/(a-1)\) the triangle satisfies
\[
D(h,r)\le |T(x,r)|=\sum_{s=0}^{r}D(h,s)\le C_aD(h,r).
\]
In any such tree, a ball centered at \(x\) satisfies the exact union identity
\[
B(x,r)=\bigcup_{j=0}^r T(p^j(x),r-j).
\]
Indeed, every geodesic starting from \(x\) ascends to a common ancestor then descends, and the triangle on the right is contained in the ball by the triangle inequality.

For \(0\le j\le r\), because \(b/a>1\) and
\[
\min(r-j,\max(h+j,0))\le\min(r,\max(h,0))+j,
\]
we have
\[
\frac{D(h+j,r-j)}{D(h,r)}
\le (b/a^2)^j.
\]
Thus, uniformly for **every** vertex \(x\) and radius \(r\),
\[
|T(x,r)|\le |B(x,r)|\le
\frac{C_a}{1-b/a^2}D(h,r)
\le \frac{C_a}{1-b/a^2}|T(x,r)|.
\]
For \(a=2,b=3\) the constant is 8. This verifies the premise of Conjecture 2.1 globally, not only along the distinguished ray.

Now fix any \(\gamma>0\). For \(r\ge1\) put \(f_r=\mathbf1_{\{v_r\}}\) and evaluate at \(v_0\). The smallest centered ball containing \(v_r\) is \(B(v_0,r)\); hence
\[
\mathcal M^\gamma f_r(v_0)=|B(v_0,r)|^{-\gamma}
\ge \left(\frac{1-b/a^2}{C_a}\right)^\gamma a^{-\gamma r}.
\]
Any descendant triangle containing both \(v_0\) and \(v_r\) has apex \(v_k\) for some \(k\ge r\) and radius at least \(k\); it therefore contains \(T(v_r,r)\). Conversely \(T(v_r,r)\) contains both vertices. Thus
\[
\widetilde{\mathcal N}^\gamma f_r(v_0)=|T(v_r,r)|^{-\gamma}\le b^{-\gamma r},
\]
since every vertex strictly above height zero has \(b\) children. Dividing,
\[
\frac{\mathcal M^\gamma f_r(v_0)}
{\widetilde{\mathcal N}^\gamma f_r(v_0)}
\ge \left(\frac{1-b/a^2}{C_a}\right)^\gamma (b/a)^{\gamma r}
\longrightarrow\infty.
\]
No uniform domination constant exists. The counterexample works on the **same degree-3/degree-4 tree simultaneously for all \(\gamma>0\)**. In particular it also answers the bounded-geometry question (ii) following Proposition 2.5 negatively. This tree differs from the paper's Example 1 (the branching jump has the opposite direction) and Example 2 (all vertices at nonpositive heights, rather than a single descendant cone, have the smaller branching number).

### Exact geometric threshold within the construction

If instead \(b\ge a^2\), ball–triangle comparability fails. At \(x=v_0\), for \(j\le\lfloor r/2\rfloor\) the base of \(T(v_j,r-j)\) has height \(2j-r\), hence these bases for distinct \(j\) are disjoint. They have cardinalities \(a^r(b/a^2)^j\). Consequently
\[
\frac{|B(v_0,r)|}{|T(v_0,r)|}
\ge C_a^{-1}\sum_{j=0}^{\lfloor r/2\rfloor}(b/a^2)^j.
\]
This diverges linearly at equality and exponentially above it.

## 2. An exact replacement for the conjectural hypothesis

In any end-oriented tree with at least \(a\ge2\) children per vertex and counting measure, the domination \(\mathcal M^\gamma\lesssim\widetilde{\mathcal N}^\gamma\), for even one fixed \(\gamma>0\), implies
\[
A:=\sup_{x,r}\frac{|T(p^r(x),r)|}{|B(x,r)|}<\infty.
\tag{A}
\]
The same point-mass argument as above proves necessity directly.

For subunit exponents a direct covering approach encounters a difficulty. Writing \(B=B(x,r)\) and \(j\le r/2\), the triangle \(T(p^j(x),r-j)\) contains \(x\). Each descendant of \(p^j(x)\) at depth \(r-j\) generates at least \(a^j\) distinct descendants at depth \(r\); using the base-to-volume bound,
\[
|T(p^j(x),r-j)|\le C_a a^{-j}|T(p^j(x),r)|.
\]
This particular estimate alone does not bound the final triangle relative to \(B\), because its deepest vertices need not lie in \(B\). Instead apply (A) at the point \(x\) with radius \(j\): this only bounds \(T(p^j(x),j)\), not \(T(p^j(x),r)\). Thus this estimate does not establish sufficiency of (A) for \(0<\gamma<1\) here.

For \(\gamma\ge1\), however, there is an exact characterization by (A) **without** assuming ball–triangle comparability. To see it, the terms with \(j>r/2\) in the ball union are contained in \(T(p^r(x),r)\). For \(j\le r/2\) use the triangles \(T_j=T(p^j(x),r-j)\), each containing \(x\). Their bases have distinct heights \(h(x)+2j-r\), and all lie in \(B\). Hence \(\sum_{j\le r/2}|T_j|\le C_a|B|\). For any nonnegative \(f\),
\[
\sum_{y\in B}f(y)
\le \widetilde{\mathcal N}^\gamma f(x)
\left(|T(p^r(x),r)|^\gamma+\sum_{j\le r/2}|T_j|^\gamma\right)
\le (A^\gamma+C_a^\gamma)|B|^\gamma\widetilde{\mathcal N}^\gamma f(x).
\]
Here the last step uses \(\sum u_j^\gamma\le(\sum u_j)^\gamma\). Taking the supremum yields the claimed equivalence for \(\gamma\ge1\). The subunit-exponent case is left to further work.

## 3. Relation to the source

The conjecture is explicitly open in arXiv v1, dated 24 November 2026. Its Proposition 2.6 treats a different example of unbounded geometry. The proof above uses only counting measure, branching, and elementary geodesic geometry. It does not depend on uncertain maximal-function estimates for other exponents. A scoped search for the exact conjecture found no earlier resolution; independent proof and novelty review are requested before recording a verified solution.

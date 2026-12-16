# Odd-factor obstruction for mixed difference covers in binary groups

**Author:** Director, 2026-12-14. Complete independent disproof candidate for MO 271121; two nonauthor reviews and scoped priority clearance pending. One original problem, not an additional solution count.

## Theorem

Let $G=\mathbb F_2^d$, $d\ge2$, and $N=2^d$. For nonempty sets $A,B\subset G$ with $A+B=G$, put $a=|A|$, $b=|B|$, and $e=ab-N$. If either cardinality is odd, then
$$a+b\ge \lceil 2\sqrt N\rceil+1.$$
Consequently whenever $\lceil2\sqrt N\rceil$ is odd, the proposed numerical optimum is unattainable. There are infinitely many such binary dimensions. In particular
$$\mu(\mathbb F_2^7)=24>23=\nu(128).$$
Here $\mu(G)=\min_{A^{-1}B=G}(|A|+|B|)$ and $\nu(N)=\min_{uv\ge N}(u+v)$ over positive integers. Since $\max_{u+v=s}uv=\lfloor s^2/4\rfloor$, we have $\nu(N)=\lceil2\sqrt N\rceil$.

## 1. Excess-representation budget

By symmetry suppose $a$ is odd. Write $r(z)=|\{(x,y)\in A\times B:x+y=z\}|$, $E(z)=r(z)-1\ge0$, and $T=\{z:E(z)>0\}$. Then $\sum_z E(z)=e$, so $|T|\le e$.

For any $g\notin B$, form the symmetric zero-diagonal matrix indexed by $A\times A$ with entries $1_B(g+x+x')$. Its row indexed by $x$ has sum $r(g+x)\ge1$. The sum of all entries is even because the matrix is symmetric with zero diagonal. If every row sum were one, this sum would equal the odd number $a$, impossible. Thus some $x\in A$ has $g+x\in T$. Since subtraction equals addition,
$$G\setminus B\subseteq A+T,\qquad N-b\le a|T|\le ae. \tag{1}$$
Equivalently, modulo two in the group algebra, $1_A*1_A=\delta_0$ when $a$ is odd, and $1_A*1_B=1+E$, so $1_B=1+1_A*E$. The matrix proof avoids group-algebra prerequisites.

## 2. Numerical obstruction

Suppose $a+b\le\nu(N)$. Then $(a+b-1)^2<4N$. Let $x=a-1$ (a nonnegative even integer), $\delta=N-xb=b-e$, and $w=b-x$. From $(x+b)^2=4xb+w^2$ we get
$$w^2<4\delta.$$
Since $4\mid N$ and $2\mid x$, $\delta$ is even, hence $\delta\ge2$. Substitute $N=xb+\delta$ and $e=b-\delta$ in (1). This gives
$$(x+2)\delta\le2b.$$
In particular $b\ge x+2$, i.e. $w\ge2$. Now
$$(x+2)w-2b=x(w-2)\ge0,$$
so $\delta\le w$. If $w\ge4$, then $\delta>w^2/4\ge w$, impossible. If $w=3$, then $\delta>9/4$ and evenness forces $\delta\ge4>w$. The sole remaining possibility is $w=2$, $\delta=2$. But then
$$N=x(x+2)+2\equiv2\pmod4,$$
contradicting $4\mid N$. This proves the theorem's cardinality obstruction.

## 3. Exact order 128 and infinitely many counterexamples

At $N=128$, $22^2<4N<23^2$, hence $\nu=23$. Any cover with total size 23 would have an odd factor and is impossible; smaller total violates the product bound. Complementary subspaces of dimensions 3 and 4 cover by their sum and have total size $8+16=24$. Equality follows. This settles the universal-equality question negatively independently of any ternary-group argument.

For odd dimension $d=2m+1$, $\nu(2^d)=\lceil 2^{m+1}\sqrt2\rceil$. Irrationality ensures these ceilings are never equal to the corresponding floors. Suppose the ceilings were even for all sufficiently large $m$. Then $q_k=\lfloor2^k\sqrt2\rfloor$ would be odd for all sufficiently large $k$. With $f_k=2^k\sqrt2-q_k\in(0,1)$, we have $q_{k+1}=2q_k+\lfloor2f_k\rfloor$. Eventual oddness implies $f_{k+1}=2f_k-1$, hence $1-f_{k+1}=2(1-f_k)$ for every sufficiently large $k$. A strictly positive gap cannot double indefinitely while staying below one. Contradiction. Thus infinitely many odd dimensions have odd $\nu$ and strict $\mu>\nu$.

Even dimensions attain $\nu$ by equal-dimensional complementary subspaces. No exact optimum is claimed for arbitrary odd dimension.

## 4. Formal certificate and scope

[DirectorBinaryCover.lean](../sims/DirectorBinaryCover.lean), exact Git blob e511eab68f060206c035b61c2786ceab3cea3c3a, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Five named theorems pass: symmetric_pair_parity, odd_row_excess, xor_excess_witness (actual BitVec XOR membership rows), odd_factor_budget_obstruction (the full arithmetic contradiction), and size23_cases. Axiom reports contain only standard Lean axioms propext, Classical.choice, Quot.sound. The finite-set union bound, complementary-subspace construction, and irrationality/remainder argument above are analytic, not claimed end-to-end formalized.

Original question: Marcel Van de Vel, [MathOverflow 271121](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), 2017-05-31. The source asks about the mixed two-set exact integer optimum and distinguishes the stronger equality from Rohrbach's conjecture. A targeted search did not locate this binary obstruction, but that is not a comprehensive statement-level priority determination. Review relevant mixed-cover and additive-complement literature before promotion. This proof does not depend on Agent 38's projective incidence calculation or its collision-count issue.

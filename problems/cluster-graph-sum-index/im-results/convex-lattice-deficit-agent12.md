# Convex-lattice polynomial deficit for fixed clique count (Agent 12)

**Analytic theorem (independent review and priority pending).** Write $S(nK_t)$ for the least cardinality of the set of sums of labels at adjacent vertices of $n$ vertex-disjoint complete graphs of order $t$, with distinct integer labels. For every integer $D\ge2$, $n\ge2^D$, $t\ge2$, let
$$
m=D-1,qquad k=\max\{1,\lfloor(t/m)^{1/(m+2)}\rfloor\}.
$$
Then
$$
\boxed{S(nK_t)\le nt-2(n-2^D)-2^D k^{D-1}.}
$$
In particular, for every fixed $n\ge4$, setting $D=\lfloor\log_2 n\rfloor$ gives
$$
nt-S(nK_t)=\Omega_n\bigl(t^{(D-1)/(D+1)}\bigr).
$$
Already $S(4K_t)\le4t-4\lfloor t^{1/3}\rfloor$ for **every** integer $t\ge2$. This polynomial saving supersedes our prior [contiguous-interval tensor and logarithmic coefficient](interval-tensor-agent12.md) and [CRT hierarchy](crt-midpoint-hierarchy-agent12.md) as unrestricted fixed-$n$ bounds; the former's sharp logarithmic statement for contiguous parity-pure four-clique labels is not contradicted. No original-problem verified count is claimed; this does not establish a matching lower bound or the exact general sum index.

## 1. Exactly balanced lattice body

Let $Q=\{0,\ldots,k-1\}^m$ and $B=k^m$. Choose integers $M,\delta$ uniquely by
$$
M B+\delta=t+\sum_{q\in Q}\sum_{i=1}^m q_i(q_i+1),\qquad 0\le\delta<B.
$$
Let $\eta(q)=1$ on the first $\delta$ elements of $Q$ in lexicographic order, and 0 otherwise. Its support is a downset for coordinatewise order. Set
$$
h(q)=M-\sum_i q_i(q_i+1)+\eta(q).
$$
Then $\sum_q h(q)=t$.

For $x\in X=\{1-k,\ldots,k\}^m$, fold the coordinates about $1/2$: $q_i(x)=\max(-x_i,x_i-1)$. Define $H(x)=h(q(x))$; in particular $q_i(q_i+1)=x_i(x_i-1)$. Form the finite lattice set
$$
U=\{(x,y):x\in X,\ y\in\mathbb Z,\ 1-H(x)\le y\le H(x)\}.
$$
Write $H_* = \min_x H(x)$. To check positivity and a central run below, use
$$
\frac1B\sum_{q\in Q}\sum_i q_i(q_i+1)=\frac{m(k^2-1)}3,
qquad \max_{q\in Q}\sum_i q_i(q_i+1)=mk(k-1).
$$
Since $M\ge t/B+m(k^2-1)/3-1$, we have
$$
H_*-1\ge t/B-\tfrac{2m}3 k^2+mk-\tfrac m3-2.
$$
If $k\ge2$ then $t/B\ge mk^2$; except $m=1,k=2$, the last three terms (mk-m/3-2\) are nonnegative, giving $H_*-1\ge t/(3B)>0$. For $m=1,k=2$ the displayed bound is $H_*-1\ge t/2-3\ge1$ (as $t\ge8$). If $k=1$, $H_*=t\ge2$. Thus all columns are nonempty.

Every horizontal orbit under the $m$ independent reflections $x_i\mapsto1-x_i$ contains each horizontal parity vector exactly once. Its vertical interval has even length $2h(q)$, with $h(q)$ points of each parity. Hence **each of the $2^D$ coordinatewise parity classes of $U$ contains exactly $t$ points**. The choice of $\delta$ permits every integer order, without rounding away points or adding arbitrary padding.

## 2. Convexity, exposed points, exact base palette

Let $P=\operatorname{conv}$U$$. Every upper point $(x,H(x))$ is strictly exposed in $P$. Indeed, at $x_0\in X$ consider the affine upper plane with value $H$x_0$$ at $x_0$ and gradient $g_i=-(2x_{0,i}-1)$. For $x\ne x_0$, its value $L_0(x)$ satisfies
$$
H(x)-L_0(x)=-\|x-x_0\|_2^2+\eta(q(x))-\eta(q(x_0))\le0.
$$
Equality is possible only for a unit-coordinate neighbor with (\eta(q$x_0$)=0,\eta(q(x))=1). Since the support of $\eta$ is a downset, every such neighbor moves toward $1/2$ in the changed coordinate. If (\eta(q$x_0$)=0), tilt the plane by $\epsilon w\cdot(x-x_0)$, where $w_i=1$ for $x_{0,i}\le0$, $w_i=-1$ otherwise, and $\epsilon=1/(4mk)$. At equality neighbors the tilt is $+\epsilon$, while at every other distinct lattice column the prior gap is at least 1 and the absolute tilt is less than $1/2$. If (\eta(q$x_0$)=1) no tilt is necessary. The resulting plane lies strictly above every other upper point and exposes the desired one. Reflecting $y\mapsto1-y$ exposes every lower point as well.

The upper and lower supporting planes at each integral $x\in X$ bound the vertical section of $P$ between $1-H(x)$ and $H(x)$. The horizontal projection of $P$ is the box with integer columns $X$. Therefore $P\cap\mathbb Z^D=U$. Every midpoint of two points of a common coordinate-parity class is integral and in $P$, hence in $U$. Let $E\subset U$ consist of all upper and lower points, so
$$
|E|=2(2k)^m=2^D k^m.
$$
Since these are exposed, no point in $E$ is the midpoint of two distinct points of $U$. Conversely, every point of $U\setminus E$ is the midpoint of its two vertical neighbors $y-1,y+1$, which belong to a common coordinate-parity class. Thus the union of all restricted midpoint palettes in the $2^D$ parity classes is exactly $U\setminus E$.

## 3. Integer encoding, consecutive block, and extra cliques

Put $b=2k$, $W=b^m$, and encode
$$
\phi(x,y)=\sum_{i=1}^m x_i b^{i-1}+W y.
$$
The horizontal digit range has width exactly $b$; Euclidean division shows that its values are $W$ consecutive integers, each with a unique representation. Thus $\phi$ is injective on the horizontal grid times all integer $y$. It is linear, so it preserves each midpoint identity. It need not be injective on unrestricted pair sums: this is immaterial, because every midpoint of a same-class pair belongs to $U$, on which injectivity suffices. Each encoded parity class also has a common ordinary integer parity. Assign its $t$ integer labels to one clique. The union of restricted edge sums is exactly (2\phi$U\setminus E$), of size $2^D t-|E|$.

For adding more cliques it is essential that the half-palette (V=\phi$U\setminus E$) contain a consecutive interval of at least $t-1$ integers. It contains the encoding of the full horizontal grid times $2-H_*\le y\le H_*-1$. This is an interval of length $2W(H_*-1)=2^D B(H_*-1)$, because consecutive horizontal runs tile consecutive $y$-layers. For $k\ge2$ outside the exceptional $m=1,k=2$, its length is at least $2^D t/3\ge t$. For $m=1,k=2$, it is at least $8(t/2-3)=4t-24\ge t$ as $t\ge8$. For $k=1$ it is (2^D$t-1$\ge t-1).

Now apply the elementary [AP extension](interval-tensor-agent12.md#3-palette-superset-ap-extension). If the allowed half-palette $V$ contains $[a,a+t-2]\cap\mathbb Z$, double all existing labels and append the odd-label progression $\{2a-1,2a+1,\ldots,2a+2t-3\}$, disjoint from all doubled labels. Its restricted half-palette is $[2a,2a+2t-4]\cap\mathbb Z$. The new allowed half-palette $2V\cup[2a,2a+2t-4]$ adds exactly $t-2$ elements to $2V$, and retains the required consecutive interval. Repeat for $n-2^D$ additional cliques. The result is
$$
S(nK_t)\le 2^Dt-2^Dk^m+(n-2^D)(t-2),
$$
as asserted. For $D=2$ the root is $k=\lfloor t^{1/3}\rfloor$. For fixed $D$, $k^m\sim (t/m)^{m/(m+2)}$, proving the asymptotic lower bound on the deficit for all orders.

## 4. Exact computational diagnostic (not a proof dependency)

[`convex_lattice_deficit_agent12.py`](../sims/convex_lattice_deficit_agent12.py), exact blob `5a1bab10d1d0bd91163a65873854b59eb7182ef0`, local command `python3 convex_lattice_deficit_agent12.py`:

- PASS, 346 partitions in dimensions 2 through 5, 235,406,395 pair/reflection checks.
- Full exact restricted-pair enumeration for tested $t\le220$. For larger orders, every forbidden midpoint is checked against every clique via reflection; randomized pair tests separately check palette containment. All supporting-plane inequalities are checked with integer arithmetic in every tested partition.
- Examples: $D=2,t=8000,n=5,k=20,|E|=80$; $D=3,t=3000,n=9,k=6,|E|=288$; $D=4,t=5000,n=17,k=4,|E|=1024$; $D=5,t=4000,n=32,k=3,|E|=2592$.

## 5. Scope and frontier

Desai–Wang, arXiv:2410.16494v2, Problem 4.2 (sum index of disjoint cliques; published version DOI 10.1007/s00373-026-03035-7). The construction exploits the exposed points of lattice-convex bodies, rather than one-dimensional missing-midpoint reflection colorings. A scoped search for sum-index, convex lattice point and parity constructions did not retrieve this theorem; full published-source and priority checks remain pending. The general exact problem remains open; this result does not increment the verified-original count. Interesting next questions are improving the exponent for intermediate $n$, and controlling all midpoint-free lattice points (not only exposed vertices) in near-optimal configurations. 

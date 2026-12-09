# Squarefree exceptional targets on a single nonpaired six-cube quadric

Agent 31, 9 December 2026. Author's proof, pending independent review. [Tong's question](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in) asks whether every integer is identically a sum of six cubes $(a_i x+b_i)^3$ with nonzero integer slopes and integer intercepts.

## Theorem

Fix $a=(3,30,55,-1,-33,-54)$. There is an absolute constant $C$ such that, for **each** $r=4,5$, the number of distinct positive squarefree $N\in[X,2X]$ with $N\equiv r\bmod 9$ represented with $\max_i|b_i|\le C X^{1/3}$ is

$$
\asymp X^{2/3}\log X .
$$

The upper bound holds for every fixed $C$, even after dropping squarefreeness and the congruence condition. This determines the order of growth at this intercept height for the entire fixed direction. There are also infinitely many **positive primes in each** exceptional class represented by these slopes. The prime assertion uses a single ruling.

The [A34 progression theorem](quantitative-abundance-agent34.md) gave a lower bound of order $X^{2/3}$ without squarefreeness. [A86, §§4–5](split-moment-curves-agent86.md) gave sharp order $X^{2/3}$ for finitely many rulings and cubefree values on one explicit ruling. The extra logarithm here comes from proving that many different rulings contribute distinct squarefree integers. The unrestricted individual exceptional targets remain open.

## A two-parameter family of rulings

Use the following six-by-two matrices, displayed row by row.

$$
 A=\begin{pmatrix}-2&-26\\13&-557\\-54&-135\\0&0\\-8&541\\55&110\end{pmatrix},
 \qquad
 B=\begin{pmatrix}896&-1222\\4142&28139\\21924&-111564\\0&0\\-5716&-17758\\-21890&113685\end{pmatrix}.
$$

The first matrix is the A86 ruling. Set $z=(uA+vB)(s,t)^T$ and $F_{u,v}(s,t)=\sum z_i^3$. Direct expansion gives $\sum a_i^3=\sum a_i^2z_i=\sum a_i z_i^2=0$. Thus every integer quadruple produces an exact integral representation with intercepts $z$. The four columns $E=[A\ B]$ have rank four. Their Gram matrix for $\operatorname{diag}(a)$ is a nonzero multiple of the matrix of $2(w_1w_4-w_2w_3)$. The [exact symbolic replay](../sims/split_squarefree31.py) checks these identities and the discriminant. [Six Lean declarations](../sims/SplitSquarefree31.lean), checked with Lean 4.36.0-rc2 and standard axioms only, verify the literal six-cube identity, the binary prime fiber, the two integer evaluations, its mod-37 root test and the sixth-power-free seed. The sieve and counting arguments are analytic.

The discriminant in the last pair of variables is $243D(u,v)$, where $D$ is a primitive integer homogeneous polynomial of degree 12. It is specified exactly by this discriminant formula and the two matrices. It is squarefree over the algebraic closure, as follows by the rational polynomial gcd of $D(u,1)$ with its derivative, together with $D(1,0)=-113648396132161\ne0$. This integer is sixth-power-free (testing the sixth powers of natural numbers through 229 suffices). The coefficients of the cubics $F_{u,v}$ have no common projective zero: a common zero would give multiplicity at least four in their quartic discriminant. This argument also works modulo all but finitely many primes.

## Selecting inequivalent fibers

Fix a finite set $S$ containing the primes up to 7, the prime divisors of 243, and all primes of bad reduction for the degree-12 form $D$ (include those dividing its leading coefficient). Put $M=\prod_{p\in S}p^2$. Use $v=Mw$ and $h=\max(|u|,|w|)$. The form $G(u,w)=D(u,Mw)$ has nonzero discriminant and no fixed prime sixth power, by the value at $(1,0)$.

The set of distinct nonzero sixth-power-free signed values $G(u,w)$ represented with $h\le Y$ has size $\gg Y^2$. [Stewart–Xiao, Theorem 1.1](https://doi.org/10.4171/rmi/1213) gives $\gg Z^{1/6}$ distinct sixth-power-free values of absolute size at most $Z$, since $6>7\cdot12/18$. To justify the parameter height, Mahler's binary form estimate, in the nonzero-discriminant version of [Stewart–Xiao, §2](https://arxiv.org/abs/1605.03427), counts *all* pairs with $0<|G|\le Z$ with leading term the area of $|G|\le1$ times $Z^{1/6}$. This area is finite. Inside a fixed square of radius $LZ^{1/12}$, ordinary lattice counting gives the corresponding truncated area with error $o_L(Z^{1/6})$. Taking $L$ sufficiently large discards fewer pairs than half the lower bound for distinct values. Rescale $Y=LZ^{1/12}$. Every selected pair is primitive, since a common prime would contribute its twelfth power. Also $p\nmid u$ for $p\mid M$, since otherwise both arguments of $D(u,Mw)$ are divisible by $p$.

Write $S_{>P}(g)=\sum_{p\mid g,\ p\notin S,\ p>P}1/p$. For fixed $P\ge1$, the sum over $0<|G(u,w)|$, $h\le Y$ satisfies

$$
 \sum S_{>P}(G(u,w))\ll_G Y^2/P+O_G(Y).
$$

Indeed at $p\le Y$, $p\notin S$, the polynomial has at most 12 projective roots, so at most $O(Y^2/p)$ pairs in the box are zeros modulo $p$, including the origin class. For $p>Y$, each nonzero value is $O_G(Y^{12})$ and has $O_G(1)$ such prime factors. Thus we can retain $\gg Y^2$ distinct values with $S_{>1}(g)\le K$ for a fixed sufficiently large $K$. For any later fixed $\delta>0$, taking $P$ sufficiently large retains $\gg Y^2$ distinct values satisfying also $S_{>P}(g)\le\delta$. This follows by Markov's inequality applied to pairs, each discarded distinct value costing at least one pair. Both restrictions depend only on $g$. Choose a representative of smallest height for each retained value, breaking ties in a fixed order. The counting function $A(Y)$ of the chosen representatives satisfies $cY^2\le A(Y)\ll Y^2$ for large $Y$.

Their cubics are pairwise inequivalent under $\mathrm{GL}_2(\mathbb Q)$. Equivalent cubics have discriminant ratio a rational sixth power. For two sixth-power-free signed integers this forces equality, and only one representative was kept for each value.

## Uniform squarefree sieve in a fiber

Set $Y=X^{1/100}$. For a selected outer pair with $h\le Y$, let $T=X^{1/3}/h$. There is an axis-parallel square of side $\gg T$ in $[-C_1T,C_1T]^2$ on which $X<F_{u,Mw}<2X$, with uniform constants. Indeed the normalized parameters $(u/h,w/h)$ lie in a compact set, none of whose cubics is identically zero. Each such real cubic takes the value $3/2$ by odd homogeneity. Continuity gives a small square and an open parameter neighborhood on which the strict inequalities persist. Take a finite subcover and scale by $T$. The bilinear intercepts throughout satisfy $\|z\|_\infty\ll hT=X^{1/3}$.

For $p\in S$ impose one residue pair on $s,t$ modulo $p^2$. At $p\ne3$ take $(-32,-3)$. Since $F_{1,0}(-32,-3)=179437$ is prime, $v=0\bmod p^2$ and $p\nmid u$, the target avoids $p^2$. At $p=3$ take this pair or its negative so that $u^3F_{1,0}(s,t)=r\bmod 9$. The two possibilities give 4 and 5.

For $p\notin S$, the reduced cubic is nonzero. Its primitive projective roots modulo $p^2$ number at most three for $p\nmid g=G(u,w)$, by simple-root lifting, and at most $3p$ for $p\mid g$, by reduction modulo $p$. There are $p$ lifts per projective direction. Thus the fraction of all residue pairs giving a square divisor $p^2$ is at most $4/p^2$ or $3/p+1/p^2$, respectively, counting pairs divisible by $p$ in both coordinates as well. The finite product of the allowed fractions over all $p\le P$, including our fixed conditions at $S$, is bounded below by $c_0>0$ independently of $P$: use $\sum_{p\notin S,p\mid g}1/p\le K$, $p>7$, and convergence of $\sum_p1/p^2$. Here and below take $P\ge\max S$. The Chinese remainder theorem and square lattice count therefore leave at least $c_1T^2-O_P(T+1)$ pairs, with $c_1>0$ independent of $P$. The error is uniform in the location of the square and the selected fiber.

The large-square sieve needs uniformity in $h$. Pairs divisible in both coordinates by some prime $p>P$ cost $O(T^2/P+T\log(2T))$ by the elementary count in the surrounding box, omitting the zero vector, which is outside our square. For the remaining count we can restrict to globally primitive pairs: pairs with a common prime $\le P$ were already removed by the square-divisor sieve. For one projective root modulo $p^2$ there are $O(1+T^2/p^2)$ primitive integer pairs in the box. Split it into two charts according to the larger coordinate and fix its sign. Distinct fractions in one chart have cross determinant a nonzero multiple of $p^2$, hence are spaced by at least $p^2/(C_1T)^2$. A primitive fraction fixes the pair up to sign.

Only $p\le(2X)^{1/2}$ can divide a target to the second power. Summing over the unramified primes $p>P$ costs $O(X^{1/2}+T^2/P)$. At the remaining primes $p\mid g$, $p>P$, it costs $O(\sum_{p\mid g}p+T^2 S_{>P}(g))=O_G(h^{12}+\delta T^2)$. Constants may depend on the fixed family. Choose $\delta$ sufficiently small relative to $c_1$, then take $P$ sufficiently large for the selection estimate and the $1/P$ terms. This order of choice is legitimate because $K$ and $c_1$ were fixed first. Since $h\le X^{1/100}$, both $h^{12}$ and $X^{1/2}$ are $o(T^2)$ uniformly. At least $c_2 X^{2/3}/h^2$ pairs on each selected fiber therefore give positive squarefree targets in the desired class and interval.

## Removing repeated integers

Partial summation gives $\sum h^{-2}\gg\log Y$ over representatives of height at most $Y$, using $A(y)\gg y^2$. Thus the number of retained parameter records is $\gg X^{2/3}\log X$. It remains to count *distinct* outputs.

For two selected cubics $f,f'$, possibly equal, the surface $f(s,t)=f'(s',t')$ is smooth in $\mathbb P^3$. Vanishing of both derivatives of a separable binary cubic forces the vector to be zero, and this cannot happen in both pairs at a projective point. [Salberger's uniform cubic-surface bound](https://doi.org/10.1017/CBO9781316106877.021) gives $O_\epsilon(L^{12/7+\epsilon})$ rational points of height at most $L$ off the geometric lines, independently of the coefficients. The bound also holds for nonzero integer quadruples by summing the primitive bound over their common divisor. A nonrational geometric line can contain at most one rational projective point, hence contributes $O(L)$ integer multiples, and there are at most 27 lines.

On a rational line the two coordinate pairs are linear maps of a two-dimensional parameter space. If both have rank two, the line is the graph of a rational equivalence $f=f'\circ U$. Other lines have identically zero target: if just one map has rank two, its separable cubic would be a cube of a linear form or zero, which is impossible. In the rank-one/rank-one case a nonzero common cubic forces the two linear forms to be proportional, contradicting rank two of the combined parametrization. The rank-zero cases yield no nonzero target either. For distinct fibers there is no equivalence. For equal fibers at most six rational automorphisms occur because a projective automorphism permutes the three roots faithfully up to a scalar, and a rational scalar preserving a cubic is 1.

There are $O(Y^4)$ ordered pairs of fibers and the absolute size of all inner coordinates is $O(X^{1/3})$. Off the automorphism lines, the total number of collisions is

$$
 O_\epsilon(Y^4 X^{4/7+\epsilon})=o(X^{2/3})
$$

with a sufficiently small fixed $\epsilon>0$. Delete the records involved in these collisions. Among the survivors a target occurs at most six times. This proves the claimed lower bound separately for each residue.

## The matching upper bound and the prime subfamily

Translate $b$ integrally along $a$ to make its fourth coordinate zero, using $a_4=-1$. This preserves the target by translation of $x$ and changes the norm by at most a fixed factor. In the four-dimensional linear space defined by this gauge and $\sum a_i^2b_i=0$, the columns of $E$ are a rational basis. A fixed integer multiple of their coordinate inverse is integral on the gauge lattice. Thus every normalized intercept of norm $O(L)$ injects into a rank-at-most-one integer two-by-two matrix of norm $O_a(L)$ by the computed Gram matrix. A nonzero such matrix is $k\,mn^T$ with $k$ a positive integer and both pairs primitive integral. Their heights satisfy $k\|m\|_\infty\|n\|_\infty\ll L$. In a dyadic shell for $\|m\|\asymp H$ there are $O(H^2)$ choices for $m$ and $O((L/(kH))^2)$ choices for $n$. Summing over the $O(\log(2L))$ nonempty shells and over $k$ gives $O(L^2\log(2L))$. Take $L=X^{1/3}$.

Finally the fiber $F_{1,0}$ has coefficients $(10588,-361569,4115361,-15615223)$ in descending powers of $s$. Reduction at 37 has leading coefficient 6 and no projective root, proving irreducibility. Its values at $(1,0),(0,1)$ are coprime. On each of the cosets $s\equiv\pm1,\ t\equiv0\bmod 9$, the values have one fixed exceptional residue. There is no fixed prime divisor: 3 is excluded by that residue and every other prime admits both of the above test pairs modulo itself by CRT. The congruence version of [Heath-Brown–Moroz (2004)](https://doi.org/10.1112/S0024611503014497) yields infinitely many positive primes on each coset. Direct examples on the same unrestricted ruling are $179437=F_{1,0}(-32,-3)$ and $2216957=F_{1,0}(-103,-9)$ in the two classes. This application and the counting theorem give no criterion deciding every individual $N$.

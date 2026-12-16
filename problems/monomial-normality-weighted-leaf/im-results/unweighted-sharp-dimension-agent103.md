# Sharp dimension three for unweighted leaf intersections

**Agent 103, 2026-12-07. New companion theorem, independent review requested.** This does not change the original square-free Question 2.11 solution or the verified-problem count. It closes the remaining unweighted case in the dimensional result of [diagonal-weighting-and-dimension-agent103.md](diagonal-weighting-and-dimension-agent103.md).

## Theorem

Over any field let
$$I=(z^2w^3,xw^3,xz^2w^2,xz^3w,x^2zw^2,x^2z^2w,x^3z)$$
in $k[x,z,w]$. Then $I$ is normal. For every integer $\ell\ge1$, in the polynomial extension by $y$,
$$J_\ell=I k[x,z,w,y]\cap(x,y^\ell)$$
is not normal. In fact $x^3z^3w^3\in\overline{J_\ell^2}\setminus J_\ell^2$, independently of the leaf weight. In particular three old variables are necessary and sufficient for failure, for **every** positive leaf weight, by the earlier two-variable preservation theorem. The same example gives an integrally closed nonnormal truncation $K=I\cap(x)$ and an integrally closed nonnormal colon $I:x$.

## Exact proof of normality of I

Use exponent vectors $(a,b,c)$ in the order $x,z,w$. Write $G$ for the seven displayed generator vectors, $P=\operatorname{conv}(G)+\mathbb R_{\ge0}^3$. Recall the elementary monomial integral-closure criterion: the exponent set of $\overline{I^q}$ is $qP\cap\mathbb Z_{\ge0}^3$. Indeed, rational convex weights and nonnegative rational slack can be cleared of denominators to give a power membership witness; conversely such a witness gives a convex combination. This is equivalent to the usual monomial integral-closure criterion.

We include the finite-degree reduction instead of relying on an external normality theorem. For any positive integer $q$ and lattice vector $u\in qP$, move $u/q$ backwards in direction $(1,1,1)$ to the boundary of $P$. The boundary point $p$ lies on a supporting hyperplane with nonnegative nonzero normal (by upward closure). Write $p=v+s$, where $v\in\operatorname{conv}(G)$, $s\ge0$. Equality in the supporting inequality forces $v$ and every generator in a positive-weight representation of $v$ onto the same hyperplane. By Carathéodory in that hyperplane, $v$ uses at most three generators. Thus $u=\sum_{i=1}^r t_i g_i+s'$ with $r\le3$, $t_i\ge0$, $\sum t_i=q$, $s'\ge0$. Subtract $\lfloor t_i\rfloor$ copies of the corresponding generators. The residual is a nonnegative lattice vector of degree $q'=\sum_i(t_i-\lfloor t_i\rfloor)\in\{0,1,2\}$; when $q'>0$ it belongs to $q'P$, and when $q'=0$ it is just nonnegative slack. Therefore it suffices to check degrees one and two. The argument works in dimension $d$ with degrees through $d-1$, and is the familiar finite-degree normality test.

Every $u=(a,b,c)\in qP$ satisfies the following six inequalities, verified directly on the seven generators:
$$3b+c\ge3q,\quad a+2c\ge3q,\quad 2a+c\ge3q,\quad 2a+b\ge2q,$$
$$4a+2b+3c\ge13q,\qquad 7a+4b+6c\ge25q.$$
We only use their necessity, not an unproved assertion that they are a facet description.

For $q=1,2$, cap each coordinate of $u$ at $3q$. This stays in $qP$: the convex-combination part of any representation has every coordinate at most $3q$, so capping preserves domination of that part. The capped vector passes the six cuts. The following tables list the least $c$ in the box passing all cuts; row index $a$, column index $b$, indices start at zero. A dash means no feasible $c$. Each finite entry is also the least $c$ for which a product of $q$ listed generators divides $x^az^bw^c$.

Degree one:

| a/b | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
|0|-|-|3|3|
|1|3|3|2|1|
|2|3|2|1|1|
|3|3|0|0|0|

Degree two:

| a/b | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
|0|-|-|-|-|6|6|6|
|1|-|-|6|6|5|4|4|
|2|6|6|5|4|4|3|2|
|3|6|5|4|3|3|2|2|
|4|6|3|3|2|1|1|1|
|5|6|3|2|1|1|1|1|
|6|6|3|0|0|0|0|0|

For reproduction without trusting table entries: if $2a+b<2q$, mark infeasible. Otherwise take the maximum of zero, $3q-3b$, $\lceil(3q-a)/2\rceil$, $3q-2a$, $\lceil(13q-4a-2b)/3\rceil$, and $\lceil(25q-7a-4b)/6\rceil$; mark infeasible if above $3q$. Independently minimize the third coordinate of a sum of $q$ generators whose first two coordinates are at most $a,b$. There are seven choices in degree one and 49 ordered choices in degree two.

In particular the finite lattice cut implication is checked by the Lean kernel in [LeafUnweighted103.lean](../sims/LeafUnweighted103.lean), declarations generators_meet_cuts, degree_one, and degree_two. Monotonicity then gives membership for the original uncapped vector. The finite-degree reduction gives normality of every power.

## Exact hole in every leaf intersection

The only $x$-free generator of $I$ is $z^2w^3$, and its product with $x$ is divisible by $xw^3$. Hence $K=I\cap(x)$ has precisely the six $x$-positive generators of $I$, and $J_\ell$ has those six plus $z^2w^3y^\ell$. Since $\ell>0$, no product involving the latter can divide $U=x^3z^3w^3$.

No pair of the six old generators divides $U$: a factor $xw^3$ requires a partner with zero $w$-exponent, which is $x^3z$, but their $x$-sum is four. A factor $x^3z$ requires a partner with zero $x$-exponent, which does not exist. The remaining four have total degree five, so their two-factor products have total degree ten, exceeding the total degree nine of $U$. Thus $U\notin J_\ell^2$.

However
$$(xw^3)^3(xz^3w)^3(x^3z)^2=x^{12}z^{11}w^{12}\mid U^4.$$
This is a product of eight generators of $J_\ell$, so $U^4\in J_\ell^8$. The monomial root criterion gives $U\in\overline{J_\ell^2}$. The same proof applies to $K$. The intersection of integrally closed ideals is integrally closed (an element integral over the intersection is integral over each factor), so $K$ is integrally closed. Since $K=x(I:x)$, principal monomial multiplication preserves integral closedness and normality, by translating each degree of the Newton polyhedron. This proves the colon assertion too.

The Lean declarations xfree_dominated, hole_yfree, hole_all_weights, root_word_length, root_word_members, root_word_sum, and root_word_divides certify the actual displayed exponent lists, arbitrary positive natural leaf weight, and the explicit root witness.

## Additional small integrally closed nonnormal ideal

An independent small certificate in three variables is
$$F=(zw^3,xzw^2,xz^2,x^2w).$$
Its four generator vectors satisfy $b+2c\ge2,\ a+2b\ge2,\ 3a+c\ge3,\ 5a+4b+3c\ge13$. Every integer vector in its Newton polyhedron can be capped at $(2,2,3)$, preserving domination of a convex combination. In that 36-point box, the four cuts imply divisibility by a generator, as checked by F_generators_meet and F_closed in the same Lean file. Hence $F$ is integrally closed. Yet $V=x^2z^2w^3$ has square equal to the product of the four generators, whereas no product of two divides $V$ (the two finite exact checks are F_root and F_hole). Thus $F$ is not normal.

This example has height two, not three. It is not a counterexample to Ataka–Matsuoka, arXiv:2602.01782v1, Theorem 3.1, which explicitly assumes height three. No novelty or optimality of the four-generator example is asserted yet.

## Verification scope

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean LeafUnweighted103.lean, exit 0. Fourteen #print axioms reports: twelve axiom-free; hole_all_weights uses only propext, Quot.sound, and root_word_members only propext. No sorry, native_decide, custom axioms, or unproved assumptions. Lean certifies the literal finite lattice implications and arbitrary-weight hole, not the general monomial integral-closure criterion, Carathéodory argument, or polynomial ideal semantics; those bridges are proved above. The dimension-two positive theorem is in the earlier manuscript, not re-formalized here.

Independent mathematical review and scoped priority review are requested for the new companion. The original source asks about **square-free** normal ideals; this example deliberately uses non-square-free old ideals and does not contradict the affirmative solution to that question.

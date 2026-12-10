# All odd rational-first four-eigenvalue bicirculants

**Agent 100, 2026-12-10.** This is an author proof, pending independent review and external novelty checking. It settles the four-eigenvalue subcase of the odd rational-first cyclic bicirculant lane, including arbitrary prime powers; it is not a new complete solution of Liu's original general conjecture.

## Theorem

Let \(X\) be a connected regular graph on two cyclic layers of the same odd length \(n\), with a cyclic group acting regularly on each layer. Suppose its full Q-filtration has exactly four adjacency eigenvalues and its first nontrivial eigenvalue is rational. Then either its adjacency algebra is Schur closed, or \(X\) has two equitable partitions whose intersections are singletons.

The primitive-first-support-present case is the earlier arbitrary-odd primitive-present theorem. We prove the complementary case, with no first support at a primitive character. This proof works for arbitrary prime exponents; no finite census is required.

## Setup and basic facts

Write \(R,S\subseteq\mathbb Z_n\setminus\{0\}\) for the symmetric within-layer connection sets, \(T\subseteq\mathbb Z_n\) for the cross connection set, \(r=|R|=|S|\), \(t=|T|\). Regularity gives degree \(k=r+t\). The nonprincipal eigenvalues in filtration order are \(\theta,\eta,\xi\), all distinct integers: rationality of the first eigenvalue gives a rational first eigenspace; the successive monomial spans and orthogonal differences are rational, and their scalar adjacency eigenvalues are rational algebraic integers.

The Fourier block at frequency \(j\) is
\[
H_j=\begin{pmatrix}r_j&t_j\\\overline{t_j}&s_j\end{pmatrix}.
\]
Let \(W_i(j)\) be the two-coordinate frequency subspace of the full Q-filtration \(F_i\). Products add frequencies and multiply coordinates. At nonzero frequency the two eigenvalue labels specify the first two grades of the two dimensions, with multiplicity. A one-dimensional line is pure if only one coordinate is nonzero, mixed otherwise; mixed is balanced if the two absolute coordinates agree. A balanced eigenline in a Hermitian \(2\times2\) block forces its diagonals equal.

Use CRT coordinates indexed by prime powers \(P=p^e\Vert n\). A primary axis means frequencies supported on that single coordinate. A primitive frequency has all coordinates units. Galois conjugacy preserves grade pairs, dimensions and pure/mixed shape. Each layer projection of the first space must generate the whole frequency group (otherwise the full algebra of monomials cannot separate vertices). In particular, for each prime and each sheet, a first frequency with nonzero sheet projection and unit primary coordinate exists.

Every nonzero frequency on any primary axis has both coordinate projections in \(W_2\). Indeed, for each sheet select such a first orbit and choose two members summing to the desired axis frequency. Other coordinates can be canceled and any target in an odd primary factor is a sum of two units.

If the two diagonals agree throughout one primary axis, the quotient by the complementary CRT group has identical within-layer connection counts. Inversion combined with sheet interchange is an automorphism of that weighted quotient. Pull back its pair-orbit partition to the graph, and take as the other partition the orbits of translations by the primary factor. Both are equitable and all intersections are singletons. (When the complementary group is trivial the same argument applies directly.) Thus a no-grid example must have unequal diagonals somewhere on every primary axis.

A mixed first line which remains one-dimensional at grade 2 is balanced: writing its slope as \(z_j\), its square implies \(z_{2j}=z_j^2\), and doubling is a permutation of the finite orbit since \(n\) is odd. The resulting equality of absolute values under iteration gives \(|z_j|=1\).

We may pass to the complement, which changes each nonprincipal label \(\lambda\) to \(-1-\lambda\) and preserves the eigenspaces and filtration. If the complement is disconnected, its component-constant nonprincipal eigenspace cannot be first (it does not separate within a component). A first vector supported in a component, squared, has a nonzero component-constant nonprincipal projection, so this eigenspace is grade 2. Component indicators then preserve each first space, and the second monomial space is closed under products by the first space. Indeed products of two first vectors supported in one component have their component-constant and first parts there; their grade-2 remainder is in the component-constant space as well. Hence \(F_2\) is terminal, contrary to four eigenvalues. Alternatively this is the earlier disconnected-complement lemma.

## 1. The prime-unit slab lemma

Write \(n=P Q\) with \(P=p^e\Vert n\). Let \(C=1_R+1_S\), with digits in \(\{0,1,2\}\) and \(C(0)=0\), and \(L_j=r_j+s_j\). For any unit \(u\) of the \(P\)-frequency coordinate, \(L(u,v)=L_p(v)\) is independent of \(u\), since it is an integer and Galois automorphisms can vary that coordinate alone.

For a spatial element \(x_p\) of order \(p\) in \(\mathbb Z_P\), Fourier inversion gives
\[
 C(x_p,y)-C(0,y)=-\frac1Q\sum_{v\in\mathbb Z_Q}L_p(v)\chi_v(-y).
\]
In fact nonunit primary frequencies contribute no difference, and the sum of unit characters at \(x_p\) differs from its value at zero by \(-P\).

If all \(L_p(v)\) are congruent modulo \(p\), the common residue term cancels at each \(y\ne0\). The displayed integer is then \(p/Q\) times an algebraic integer, hence is divisible by \(p\) as an ordinary integer (rational algebraic integers are integral, and \(p\nmid Q\)). Its absolute value is at most 2, so it is zero. Inverting in \(v\) proves \(L_p(v)\) constant. If that constant is \(L_*\), taking \(y=0\) gives \(-L_*=C(x_p,0)\in\{0,1,2\}\). The same congruence-to-constancy argument applies to the Fourier coefficients of either individual binary indicator \(1_R,1_S\), provided the coefficients on the unit slab are integers; no integrality assumption outside that slab is needed.

Separately, changing any single primary frequency coordinate preserves the multiset of the two integer eigenvalue residues modulo \(p\): reduce the characteristic polynomial of \(H_j\) modulo a prime ideal above \(p\), where all \(p\)-power roots of unity reduce to 1.

## 2. A constant trace slab is impossible

Suppose \(L_p\) is constant for some prime. There is first support on the \(p\)-unit slab by coverage, and also a primitive frequency there without first support. The possible constant trace pairs, since the three labels are distinct, are exactly one of the following three cases.

### 2a. Primitive pair \(\xi,\xi\); first-containing pair \(\theta,\eta\)

Necessarily \(\theta+\eta=2\xi\); every slab block is one of these two types. Its grade-2 space is nonzero exactly when it has first support.

Choose a maximal unit-coordinate mask among the slab's first frequencies. It misses some prime \(q\), by primitive absence. On a sheet where this first frequency projects nontrivially, choose a first orbit with unit \(q\)-coordinate projecting on that sheet. Independent CRT unit scalings can make the sum retain all the unit coordinates of both summands (at a coordinate where both are units, avoid cancellation modulo the odd prime). Their product is nonzero on that sheet. The resulting \(p\)-unit frequency is in \(F_2\), hence has first support, with a strictly larger unit mask. Contradiction.

### 2b. Primitive pair \(\eta,\xi\); first-containing pair \(\theta,\theta\)

Here \(2\theta=\eta+\xi\). The constant trace is even, so is 0 or -2. Complement if needed to make it 0. Thus \(\theta=0,\{\eta,\xi\}=\{a,-a\}\) for an integer \(a>0\).

All slab first blocks are full already in grade 1. Pairing two members of one such orbit gives full \(W_2\) on the whole \(p\)-axis, so its unit blocks are scalar 0. On a nonfirst slab block the grade-2 line is pure: any product giving a unit \(p\)-coordinate must use a unit \(p\)-coordinate first factor, which is full. Multiplication by a mixed or full factor would give full grade 2, impossible there, so all nonzero products are pure. In particular both individual diagonal Fourier coefficients on the slab are integers in \(\{0,a,-a\}\), with values \(\pm a\) in a nonfirst block.

The unit masks of slab first blocks are closed under union: two full first factors give full grade 2 at a frequency preserving all unit coordinates. Such a slab block must be scalar first. Thus a maximal union mask misses a prime \(q\). Choose any first orbit having unit \(q\)-coordinate. It must have nonunit \(p\)-coordinate. Changing just its \(p\)-coordinate to a unit produces a slab block without first support, having pair \(\eta,\xi\). Residue matching with the original first block gives \(p\mid a\). Apply the individual binary slab lemma to \(r_j\). It must be constant, zero on the unit axis, yet nonzero at a primitive block. Contradiction.

### 2c. Primitive pair \(\eta,\eta\); first-containing pair \(\theta,\xi\)

Here \(\theta+\xi=2\eta\); complement as above so \(\eta=0,\{\theta,\xi\}=\{a,-a\}\), \(a>0\).

Suppose some slab first line \(h\) is mixed, hence balanced by the doubling observation. At any nonzero nonunit \(p\)-axis frequency \(j\) with first support, the sum \(h+j\) belongs to the same Galois orbit as \(h\): the unit primary coordinate remains a unit and the others are unchanged. Multiplication by the balanced mixed vector at \(h\) forces every first vector at \(j\) to be in a balanced mixed line, since its product belongs to the balanced deficient first line at \(h+j\). Thus the diagonals at \(j\) agree. If \(j\) has no first support, products of two orbit members at \(h\) supply a balanced mixed vector at \(j\); \(W_2(j)\) is either that line or the entire block, the latter scalar \(\eta\). Again diagonals agree. On unit axis blocks, first lines are mixed because \(W_2\) projects on both coordinates but is one-dimensional; these are balanced, and nonfirst blocks are scalar. This gives the entire primary-axis grid.

Otherwise every slab first line is pure. By coverage there is such a unit orbit for each sheet, so their two-factor products give full \(W_2\) throughout the primary axis. Its unit blocks must be scalar \(\eta=0\). All slab \(r_j\) are integers in \(\{0,\pm a\}\). If \(p\nmid a\), the three labels have distinct residues (odd \(p\)), so changing the unit axis frequency to any other nonzero axis frequency forces its pair to remain scalar 0, yielding a grid. If \(p\mid a\), the individual binary slab lemma forces \(r_j\) constant on the slab, hence zero, contradicting a pure first block. This finishes all three cases.

## 3. Grouping primes by isolated label

The slab lemma and section 2 rule out triple congruence of the three nonprincipal labels modulo any prime. If changing a primary coordinate never changes the eigenvalue pair between nonzero frequencies, put that factor into group \(E\). Otherwise exactly two labels coincide modulo its prime and the remaining label is isolated. Assign the factor to the group for its isolated label. The isolated multiplicity is invariant under changes of that coordinate, and must be nonconstant on its unit slab (a constant isolated multiplicity makes the trace residue constant).

Write \(A_\theta,A_\eta,A_\xi\) for the grouped CRT factors. The nonzero frequency domain is connected under single-coordinate changes, and, when some coordinates are fixed, the same statement holds on the unfixed product with at most its origin removed. Consequently each isolated multiplicity depends only on the other isolated-group coordinates, not its own group or \(E\). Values at zero of the other coordinates are defined by choosing a nonzero coordinate in its own group. All multiplicities belong to \(\{0,1,2\}\) and sum to 2 on every nonzero tuple.

If no isolated group exists, all pairs are constant on the nonzero domain. If exactly one exists, its multiplicity is constant. Both contradict nonconstancy of slabs.

If three exist, with coordinates \(a,b,c\), their multiplicities have forms \(T(b,c),U(a,c),V(a,b)\). Fixing a nonzero value of the omitted coordinate and taking a rectangular difference in the other two shows each of these functions additively separated. The sum 2 gives representations
\[
 T=t_0+u(b)+v(c),\quad U=u_0+w(a)-v(c),\quad V=v_0-w(a)-u(b),\qquad t_0+u_0+v_0=2.
\]
To see the last equality even at the formal origin, after separation each coordinate's contribution to the sum must be constant by varying it while another coordinate is nonzero. Each of \(u,v,w\) is nonconstant because the corresponding group contains a coordinate with actual pair change. Their integer ranges \(R_u,R_v,R_w\) are all at least 1. Independent minimization in the two coordinates of each function gives
\[
 \min T+\min U+\min V=2-R_u-R_v-R_w\le -1,
\]
contradicting nonnegative multiplicities.

Thus exactly two groups \(A,B\) remain, isolating labels \(\alpha,\beta\); let \(\gamma\) be the third label. Write
\[
 m_\alpha=f(b),\quad m_\beta=g(a),\quad m_\gamma=2-f(b)-g(a),
\]
where \(f,g\) are nonconstant. Both must be binary. For if \(f(b)=2\) and \(g(a)>0\), that tuple must be zero, so \(E\) is trivial, \(f(0)=2\), and \(g(a)=0\) at all nonzero \(a\). Then every nonzero frequency supported in \(A\) is scalar \(\alpha\), giving a primary-axis grid. Symmetrically for \(g\).

## 4. Binary trace separation and prime-power periodicity

For nonzero frequencies the trace is \(2\gamma+u f(b)+v g(a)\), with \(u=\alpha-\gamma\ne0\), \(v=\beta-\gamma\ne0\). Extend this formula at the origin formally; let \(K\) be actual trace there minus the formal value. Fourier inversion shows that \(C(x)=h=K/n\in\{0,1,2\}\) outside the spatial subgroups supported solely in \(A\) or solely in \(B\) (use a point with both coordinates nonzero). On the nonzero spatial \(B\)-axis,
\[
 C(x)=h+\frac{u}{B_0}F(x),\qquad
 B_0=|B|,\quad F(x)=\sum_{b\in B}f(b)\chi_b(-x)\in\mathbb Z.
\]
Integrality follows from unit invariance of \(f\) and the Ramanujan sums.

Choose the groups' names so that \(\alpha=\theta\) if \(\theta\ne\gamma\). Then \(f\)'s support generates \(B\) by first-space coverage, and excludes its primitive frequencies by primitive first absence. If \(\theta=\gamma\), choose \(\alpha=\eta\). We then have \(f(0)=1\): otherwise all nonzero \(A\)-axis pairs are \(\theta\theta,\theta\xi,\xi\xi\); the last is impossible by the grade-2 axis coverage, and the first is scalar while the second is a balanced mixed deficient line. That would give a grid. At primitive \(b\), \(f(b)=1\), because the primitive pair has no \(\theta\) and both binary multiplicities must be one.

If \(h=0\), all nonzero \(F(x)\) have the sign of \(u\). When \(u>0\), \(f\) has nonnegative Fourier coefficients; when \(u<0\), \(1-f\) does. A nonzero binary positive-definite function is a subgroup indicator: normalize its nonnegative Fourier coefficients to a probability measure (its zero value is necessarily 1); a value 1 at a point requires all characters in that measure's support to be trivial there. Thus \(f\) is a subgroup or its complement. For \(\alpha=\theta\), subgroup support generating \(B\) is the whole group, and a complementary subgroup excluding primitive frequencies must also be the whole group. Both contradict nonconstancy. For \(\alpha=\eta\), \(f(0)=1\) excludes a subgroup complement, and primitive inclusion forces the subgroup to be all of \(B\). The case \(h=2\) reduces to \(h=0\) by complement, negating \(u\).

It remains to consider \(h=1\). The digit equality gives \(B_0\mid u F(x)\) for every \(x\ne0\), and also \(x=0\) since \(\sum_x F(x)=B_0 f(0)\). Put \(D=B_0/\gcd(B_0,|u|)\). Then \(D\mid F(x)\) everywhere.

**Periodicity lemma.** If the integer Fourier coefficients of a unit-invariant binary function on a cyclic group of order \(B_0\) are all divisible by a divisor \(D\) of \(B_0\), it descends to the quotient by the subgroup of order \(D\).

Proof: choose \(p\mid D\) and split \(B_0=P Q\), \(P=p^e\), \(p\nmid Q\). At a spatial \(p\)-unit \(x_p\), the Ramanujan sums over frequency shells of exact order \(p^j\) are \(1,-1,0\) for \(j=0,1,\ge2\), respectively. Thus
\[
 F(x_p,y)=\sum_{b\in\mathbb Z_Q}\bigl(f(0,b)-f(a_p,b)\bigr)\chi_b(-y),
\]
where \(a_p\) has order \(p\). If all these sums are divisible by \(p\), inversion and the coprime denominator \(Q\) show the binary differences divisible by \(p\), hence zero. Therefore \(f\) is constant under addition by the subgroup of order \(p\): on the order-\(p\) subgroup it has the same value as at zero, and each higher-order shell is unchanged by such additions. It descends to the cyclic quotient of order \(B_0/p\), where the induced function is still unit invariant (units surject to units of this quotient). Its Fourier sums are the original sums on the annihilator divided by \(p\), hence divisible by \(D/p\). Induction proves the lemma.

Apply it to \(f\). The induced nonconstant binary function \(f'\) is on the cyclic quotient of order \(B'=B_0/D=\gcd(B_0,|u|)\). On nonzero characters of this quotient the digit formula becomes \(C(x)=1+q F'(x')\), with nonzero integer \(q=u/B'\) and \(F'\) integral. Nonconstancy makes at least one such coefficient nonzero; \(|qF'(x')|\le1\) then forces \(|q|=1\). Parseval, with \(m\) the size of the support of \(f'\), gives
\[
 m(B'-m)=\sum_{x'\ne0}|F'(x')|^2\le B'-1.
\]
Since \(0<m<B'\), this forces \(m=1\) or \(B'-1\). In an odd cyclic group the only inversion-invariant singleton is the origin. Hence \(f'\) is the singleton indicator or its complement, and \(f\) is the subgroup of order \(D\) or its complement. These are precisely the impossible alternatives already excluded above.

This completes the proof for all odd \(n\) in the primitive-absent case. Together with the earlier primitive-present result, every odd rational-first cyclic bicirculant with four eigenvalues has Liu's conclusion. The remaining rational-first odd cases require at least five eigenvalues.

## Verification scope

Companion `sims/FourEigenvalueOdd100.lean` was checked with Lean 4.36.0-rc2: all seven named scalar declarations pass kernel checking, with standard axioms only. These cover the three-range rank budget, Parseval endpoint inequality, binary and ternary prime divisibility, coprime cancellation, even slab trace, and unit product. They are not a formalization of the entire graph/Fourier theorem. The mathematical proof above is analytic and uses no finite-census assumptions. Independent review and priority checking remain open.

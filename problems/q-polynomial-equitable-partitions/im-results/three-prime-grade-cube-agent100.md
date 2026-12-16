# Three and four distinct odd primes: exact grade-cube exclusion, and a general four-eigenvalue obstruction

**Agent 100, 2026-12-10, #4375. Author proof; independent mathematical review and scoped external priority pending. No new original-problem count.**

## Statements

Let \(G=\mathbb Z/n\) act regularly on each of two layers of a connected regular simple graph \(X\). Assume \(n\) odd and a full Q-polynomial filtration \(F_i=V_0+\cdots+V_i\), with rational first eigenvalue. Write \(d+1\) for the number of adjacency eigenvalues. The conclusion means Schur closure or two nontrivial equitable partitions whose cross-intersections are singletons.

**Theorem A.** The conclusion holds whenever \(n\) is the product of exactly three or exactly four distinct odd primes, with no restriction on cross Fourier coefficients or first support. In the primitive-present case this follows from the existing arbitrary-odd primitive-present theorem [prime-power-axis-divisor-agent100.md](prime-power-axis-divisor-agent100.md); the new proof below settles the whole primitive-absent case by an exhaustive finite grade-table argument. No numerical upper bound on the primes is imposed.

**Theorem B.** For arbitrary odd squarefree \(n>1\), if \(d=3\), primitive first support is absent, and the degree-two space has a nonzero projection onto a primitive Fourier block, the conclusion holds. This is a new purely analytic result, independent of the finite census. In particular any squarefree primitive-absent no-grid counterexample with four eigenvalues must have a scalar last-grade primitive block.

We use the exact setup and grid criterion in [axis-deficiency-agent100.md](axis-deficiency-agent100.md). The earlier axis-free result there remains valid, including its arbitrary-exponent sublanes.

## 1. Fourier shapes and forced axis states

Put \(r=|R|=|S|\), \(t=|T|\), \(k=r+t\), and \(\sigma=r-t\), for the two within-layer and cross difference sets. The Fourier block at frequency \(j\) is
\[
H_j=\begin{pmatrix}r_j&t_j\\\bar t_j&s_j\end{pmatrix}.
\]
The grade eigenvalues \(\lambda_0=k,\lambda_1=\theta,\lambda_2=\eta,\ldots,\lambda_d\) are distinct integers: rationality of the first eigenspace and its polynomial spans gives rational successive orthogonal differences, hence rational algebraic-integer eigenvalues. Let \(W_{i,j}\) denote the two-coordinate frequency subspace of \(F_i\) after complexification. Galois conjugacy makes all dimensions, shapes and block eigenvalue labels constant on a unit orbit.

We may assume \(d\ge3\) and no grid. If the two diagonal Fourier coefficients agree at every frequency on any one nontrivial proper primary axis, Fourier inversion gives equal projected within-layer counts on that factor; the quotient inversion and sheet-exchange pairs, together with the other partition given by translations on that factor, form a singleton equitable grid. Equal diagonals at every frequency also give the direct inversion/sheet-exchange grid.

For squarefree \(n\), let \(w\) be the number of prime factors and identify unit orbits with masks \(M\subseteq [w]\), specifying exactly the nonzero primary coordinates. A frequency subspace has one of five shapes: zero (0), pure first coordinate (1), pure second coordinate (2), full (3), or a mixed line (4). A mixed line has both projections nonzero. Any first support on each sheet generates the whole character group, by separation at the terminal filtration. In particular every prime occurs in a first orbit with nonzero projection on that sheet.

At each primary axis \(p\), \(W_2\) has both projections: for each sheet choose a first orbit containing \(p\), and add two frequencies in that orbit with opposite coordinates elsewhere and the desired nonzero sum in coordinate \(p\). This is possible in every odd prime coordinate because each residue is the sum of two nonzero residues.

If there is no \(V_1\) on the axis, \(W_2\) must be a mixed line; full \(W_2\) would make the axis scalar \(\eta\) and give a grid. If the axis has first support, \(W_1\) is a pure or mixed line, not full (scalar \(\theta\) would give a grid), and \(W_2\) is full. For a pure first line the latter follows from both projections. For a mixed first line deficient at degree two, the slope identity \(z_{2j}=z_j^2\) along the finite doubling orbit would give \(|z_j|=1\), and a balanced eigenline of a Hermitian two-by-two matrix gives equal diagonals. That also gives a grid. Thus an axis is either absent-first, with degree-two mixed line, or present-first, with degree-two full block.

The zero-frequency \(W_2\) is full: if all nonzero first vectors were balanced then all their nonzero monomials would be balanced; the first line at every nonscalar block would be balanced, so the two layers would have equal Fourier diagonals. Otherwise a product of an imbalanced first vector with its conjugate, together with the global constant, fills the zero block. Consequently \(\sigma=\theta\) or \(\eta\), and at zero \(W_1\) is respectively full or the constant line.

## 2. First masks meeting an absent axis

Let \(p\) be an absent-first axis, so \(W_2\) there is a mixed line with slope \(\beta_p(u)\) at nonzero primary frequency \(u\). Any nonzero first orbit \(M\) containing \(p\) must have mixed first lines: a pure first vector (also available if rank two) multiplied by another in its orbit produces a pure axis vector and contradicts the mixed \(W_2\).

If \(p\ge5\), all first slopes in such an orbit have the same modulus. Indeed fix the other coordinates \(v\), and write \(z_{a,v}\) for the first slope, with \(a\in\mathbb F_p^\times\). For distinct \(a,b\), the conjugate product gives
\[
|z_{a,v}|\,|z_{b,v}|=|\beta_p(a-b)|.
\]
Successive pairs on \(1,2,\ldots,p-1\) force alternating magnitudes; the difference-two pairs \((1,3),(2,4)\) force those magnitudes equal. The resulting squared modulus \(m=|\beta_p(1)|\) is independent of \(v\), and every axis slope magnitude is \(m\). Since the axis does not give a grid, \(m\ne1\). Two first frequencies from the same orbit can sum to any target in that orbit, yielding a product slope of modulus \(m\) rather than \(\sqrt m\). Hence every first block of the orbit is full at degree two.

A useful additional rule works even when \(p=3\): if \(M\setminus\{p\}\) is nonempty and also first, it must be mixed, for otherwise multiplication with a first vector from \(M\) yields a pure vector on the absent axis. The slopes of the two orbits, with the remaining coordinate tuple \(v\), obey
\[
z_{a,v}u_{-v}=\beta_p(a).
\]
For \(p\ge5\), the preceding constant-modulus result and this identity imply the same modulus \(\sqrt m\) in the companion orbit. For \(p=3\), conjugation gives \(|\beta_p(1)|=|\beta_p(-1)|=m\). Multiply two vectors from \(M\) with opposite remaining coordinates and the same nonzero \(p\)-coordinate \(a\); their axis target is \(-a\). Taking magnitudes gives \(m^2/|u_v|^2=m\), so \(|u_v|^2=m\) and \(|z_{a,v}|^2=m\) throughout. Again \(m\ne1\). Both first orbits therefore fill at degree two by two-unit sums.

For three primes, every non-singleton proper first mask meeting an absent axis is a pair. It contains either an absent prime at least five, or the prime three and a present companion singleton, so the pair always fills at degree two. In the four-prime search we allow one distinguished absent axis to be possibly three; all other absent axes are at least five. If no absent axis actually equals three, assigning any one of them the weaker possible-three rule only enlarges the search.

Finally if all nonzero first blocks are pure-coordinate spaces (including full blocks), each sheet generates each prime, so products from pure first orbits supply both pure axis coordinates in \(F_2\). Every nonprincipal axis block then has cross Fourier coefficient zero: first rank two is scalar, absent-first is scalar grade two, and a pure first line with full \(W_2\) is diagonal. Therefore the cross indicator has constant marginal on every prime factor, and every prime divides \(t\). Hence \(t=n\), whose complement is disconnected. For a connected regular full-Q graph with disconnected complement the component-constant nonprincipal eigenspace belongs to grade two (grade one would fail separation), by squaring a component-supported first vector. Then \(F_2\) is closed under multiplication by its first generators and is terminal, giving \(d\le2\). This is also the pure-first theorem of the preceding axis-deficiency manuscript. We may exclude globally pure first configurations in the four-prime census; the three-prime census does not require that exclusion.

## 3. Exact abstract filtration enumeration

For any two masks \(A,B\), the masks of possible frequency sums are exactly
\[
A\triangle B\ \subseteq\ M\ \subseteq\ A\cup B .
\]
Indeed a coordinate occurring in exactly one summand must remain nonzero, while a coordinate in both can be made zero or any prescribed nonzero value (the prime is odd). All choices are independent by CRT. Thus this statement covers **all** odd prime values, including three, and gives every frequency of each target mask.

At grade one choose the zero shape and all axis shapes as in section 1; proper non-axis masks can have any of the five shapes subject to section 2; primitive shape is zero. Enforce coverage of each prime on each sheet. Store the complete shape vector \(S_i\) of each degree, and the grade labels on each block (add a label \(i\) when the rank increases by one, two copies when it increases by two; zero initially contributes the principal label 0).

For a transition \(F_i=F_{i-1}F_1\) (span of pointwise products, with constants included), use the exact componentwise product shapes. Zero annihilates; multiplying a mixed line with another mixed line gives a mixed line, with a pure line gives that pure line, with a full space gives full; products of the pure/full coordinate spaces use intersection of their coordinate sets. For sums, a pure line plus a distinct pure/mixed line fills, and a full term fills. The only ambiguity is a span of multiple mixed lines: it may be one mixed line or full. We deliberately allow both possibilities, without imposing any relation between slopes at different frequencies. Thus the abstract enumeration is an overapproximation, not a random sample. An actual filtration follows at least one branch.

Equivalently the C++ implementation stores three sets of masks: those projecting onto sheet 0, those projecting onto sheet 1, and those already full. The pure-vector masks on a sheet are its single-projection masks together with the full masks. Taking the mask sumsets above gives the exact next projection sets; if a pure product is available where both projections occur the new block is necessarily full. Any remaining both-projection block may be mixed or full. This is equivalent to the five-shape rule, including the forced degree-two shapes. The Python and Lean implementations use the five-shape rule directly.

A stationary shape step before full saturation is impossible: dimensions and subspaces are nested, so equality of all ranks means \(F_i=F_{i-1}\), stability under multiplication by \(F_1\), and no further growth. Every nonstationary step adds at least one to the total of the ranks of the \(2^w\) representative masks. There are at most \(2^{w+1}\) such dimensions, including the principal dimension. Hence the enumeration terminates with the full filtration or excludes a stationary branch, with no arbitrary bound on the number of actual graph vertices or primes. Terminal \(d\le2\) already satisfies the conclusion.

## 4. A prime-slab contradiction for terminal grade tables

If two frequencies differ only in their \(p\)-primary coordinate, their characteristic polynomials reduce to the same polynomial modulo \(p\). Indeed in the cyclotomic integer ring, reduction at a prime above \(p\) sends all \(p\)-power roots of unity to one; the Fourier adjacency entries therefore have identical reductions. Since both actual eigenvalues are integers, their unordered residue pairs in \(\mathbb F_p\) agree (with multiplicity). For squarefree \(n\) this relates every mask \(M\) not containing \(p\) to \(M\cup\{p\}\), including the actual principal block \(\{k,\sigma\}\).

The trace \(L_j=r_j+s_j\) is the Fourier transform of the binary sum \(C=1_R+1_S\), with values \(0,1,2\) and \(C(0)=0\). Since all traces are integers, \(C\) is unit-invariant by Fourier inversion. Fix \(p\), let \(Q=n/p\), and write \(L_p(v)=L(u,v)\) for any nonzero \(u\in\mathbb F_p\); this is independent of \(u\). If the traces on the entire \(p\)-unit slab are congruent to a constant modulo \(p\), then they are actually constant there. For nonzero \(y\in\mathbb Z/Q\) and nonzero spatial \(h\in\mathbb F_p\), inversion gives
\[
C(h,y)-C(0,y)=-\frac1Q\sum_v L_p(v)\chi_v(-y).
\]
Here the difference of the sums of nonzero \(p\)-characters at \(h\) and 0 is \(-p\), canceling the factor \(p\) in the inversion. The constant residue contribution vanishes at \(y\ne0\); the right hand side is \(p/Q\) times an algebraic integer. As the left hand side is an integer and \(p\nmid Q\), it is a multiple of \(p\). Its absolute value is at most two, hence it vanishes. Inverting in \(v\) shows \(L_p(v)\) constant. (For \(Q=1\) constancy is immediate.)

For a terminal grade table and a prime direction, enumerate the two possible matchings of the two eigenvalue labels across each of its \(2^{w-1}\) edges. Each matching yields an equivalence relation on grade labels, generated by the matched equalities. Any actual residue assignment is a coarsening of one of these equivalence relations. If every matching makes all unordered pairs on the \(p\)-unit slab identical after merging, the actual traces are congruent there. If in that slab two distinct unordered actual grade pairs share a label, constant actual traces would equate their two different remaining labels. This contradicts distinct eigenvalues. Such a prime excludes the entire grade table. The C++ recursion prunes a matching branch once all reduced pairs agree: further identifications cannot destroy equality.

## 5. Three- and four-prime exact results

Reproduce the exact three-prime census with Python 3, file [three_prime_grade100.py](../sims/three_prime_grade100.py). It enumerates 5,166 valid initial configurations (both possible zero-block first states), visits 13,382 abstract states, and has 2,248 terminal branches with \(d\ge3\): 2,216 with \(d=3\), 32 with \(d=4\), representing 596 distinct grade tables. Every table is excluded by a prime-slab contradiction, using only the two possible matchings on each of four edges per prime and the shared-label cancellation. The separate Lean file [ThreePrimeGrade100.lean](../sims/ThreePrimeGrade100.lean) encodes the same finite Boolean exclusion; see the verification status below. This is an exact proof for three primes, not an enumeration of graphs of bounded order.

For four primes compile [four_prime_grade100.cpp](../sims/four_prime_grade100.cpp) with a C++17 compiler and optimization (e.g. g++ -O3 -std=c++17). Run with no argument for the at-least-one-absent-axis branch, and with one argument (e.g. allaxes) for the all-axes-present branch. The bitset algorithm uses exactly the projection/product rule of section 3 and the matching rule of section 4.

In the absent-axis branch, take the possible prime three on one absent axis and sort the other three axis types. Any actual graph can be relabeled in this way (if three is not absent, any absent axis may take the weaker rule). There are 83,430 initial configurations, 2,415,166 states, and 1,164,876 terminal branches with \(d\ge3\) (1,142,479 with \(d=3\), 22,129 with \(d=4\), 268 with \(d=5\)); zero survive the prime-slab test.

In the all-axes-present branch sort the four axis types and, by exchanging sheets if needed, take at least as many pure-first-coordinate axes as pure-second-coordinate axes. Enumerate the lexicographically least proper non-axis shape vector in each orbit of the stabilizer of these sorted axis types under prime permutations and sheet exchange. This symmetry is exact: the CRT mask sum rule, constraints and prime-slab test are invariant under these transformations. There are 32,464,586 initial configurations, 67,916,832 visited states, and 2,646,497 terminal branches with \(d\ge3\) (2,614,730 with \(d=3\), 31,765 with \(d=4\), two with \(d=5\)). Exactly one terminal branch survives the arithmetic test, with all first lines mixed, \(\sigma=\eta\), and the following grade table in integer mask order (bits 1,2,4,8):
\[
(0,2),(1,2),(1,2),(2,2),(1,2),(1,2),(1,2),(2,2),
(1,2),(1,2),(1,2),(2,2),(1,3),(1,3),(1,3),(2,3).
\]
Its first support consists of nonempty masks not containing both bits 1 and 2. The deficient mixed first masks are 12,13,14. They are balanced by doubling. Choose any nonzero first vector on axis bit 1. At every such frequency \(j\), choose a frequency \(h\) on mask 12; then \(h+j\) has mask 13. Both \(h,h+j\) have balanced first lines deficient at degree two. Multiplication of the first vectors at \(h\) and \(j\) lies on the balanced line at \(h+j\), so the slope at \(j\) has modulus one. Thus the entire bit-1 primary axis has equal diagonals and gives a grid. This eliminates the last table without any further computation.

Together with the primitive-present theorem these two finite proofs establish Theorem A.

## 6. General four-eigenvalue proof (Theorem B)

Assume \(n\) squarefree, \(d=3\), and no grid. Denote the three nonprincipal labels by \(\theta,\eta,\xi\). All primary axes have distinct label pairs, specifically \(\theta,\eta\) if first-present and \(\eta,\xi\) if first-absent, by section 1. A primitive-absent block with nonzero \(W_2\) has pair \(\eta,\eta\) or \(\eta,\xi\). For every prime the \(p\)-unit slab has nonconstant actual trace: a first-present axis has trace \(\theta+\eta\), different from either primitive trace; a first-absent axis has trace \(\eta+\xi\), different from the primitive scalar \(\eta,\eta\) case. In the other case use any first orbit having nonzero \(p\)-coordinate, which exists by coverage; it is a mixed first line by section 2 and hence has pair \(\theta,\eta\) or \(\theta,\xi\), again a different trace.

By the slab lemma, no prime can identify all three labels modulo itself. If changing a prime coordinate never changes the unordered pair among nonzero frequencies, assign that prime to a group \(E\). For any remaining prime, the residue congruence implies that exactly two labels coincide modulo that prime and the third is isolated; assign it to the group for its isolated label. The isolated multiplicity is invariant under changes of its coordinate on nonzero frequencies. It is not constant on the prime-unit slab: otherwise the reduced pair and trace would be constant there. Let the nontrivial CRT products for the isolated-label groups be \(A_\theta,A_\eta,A_\xi\), omitting empty groups. Each multiplicity takes values in \(\{0,1,2\}\) and their sum is two.

If there are no isolated groups, the nonzero domain is connected under single-coordinate changes, so all pairs are constant, impossible. With one group, its isolated multiplicity is invariant under every coordinate change on nonzero frequencies, hence constant, also impossible. The following argument excludes three groups, even with the missing origin. Write their coordinates as \(a,b,c\). The three multiplicities are functions \(T(b,c),U(a,c),V(a,b)\); \(E\)-coordinates are immaterial. Values when the two displayed coordinates are zero are defined using a nonzero coordinate in the omitted group. Independence follows from the connectedness of a Cartesian product with only the origin removed (move to a nonzero anchor coordinate before changing the others). Fixing a nonzero coordinate in the third group proves that each displayed two-variable function has zero rectangular difference, hence is additively separable. The sum-two identity gives the normalized form
\[
T=t_0+u(b)+v(c),\quad U=u_0+w(a)-v(c),\quad
V=v_0-w(a)-u(b),\qquad t_0+u_0+v_0=2.
\]
To see the last equality even without the origin, the three rectangular decompositions show the sum is a constant plus one function in each of \(a,b,c\); varying each while another coordinate is nonzero makes each function constant. The sum thus equals two even at the formal origin. All functions are integer-valued, with the three one-variable functions normalized to zero at their zeros. Each of \(u,v,w\) is nonconstant because each group contains a prime with an actual pair change. Let \(R_u,R_v,R_w\) be their ranges (max minus min). Independent minimization in each pair of coordinates gives
\[
\min T+\min U+\min V=2-R_u-R_v-R_w\le-1,
\]
contrary to nonnegative multiplicities. This rules out three groups.

There remain precisely two nonempty groups \(A,B\), isolating labels \(\alpha,\beta\), with common remaining label \(\gamma\). The multiplicities of \(\alpha,\beta\) have the form \(f(b),g(a)\), each nonconstant. The third is \(2-f(b)-g(a)\). Both \(f,g\) are binary: if (say) \(\max f=2\), choose maximizing \(b\) and any \(a\) with \(g(a)>0\). Their pair cannot be nonzero, so \(b=a=0\) (and \(E\) must be trivial). In particular \(f(0)=2\) and \(g(a)=0\) at every nonzero \(a\). Any primary axis in \(A\) then has scalar pair \(\alpha,\alpha\), contradicting section 1. The same excludes \(\max g=2\); nonconstant nonnegative integers of maximum one are binary.

The nonprincipal trace therefore has the separable form
\[
L(a,b,e)=2\gamma+(\alpha-\gamma)f(b)+(\beta-\gamma)g(a).
\]
Extend this formula at the origin formally and let \(K\) be actual trace \(2r\) there minus that formal value. Inversion shows \(C(x)=K/n\) at every spatial point outside the two subgroups supported solely in \(A\) and solely in \(B\). There is such a point (choose both coordinates nonzero). Thus \(h=K/n\) is one of \(0,1,2\). For a nonzero point \(x\) on the spatial \(B\)-subgroup,
\[
C(x)=h+q F(x),\qquad q=(\alpha-\gamma)/|B|,\quad
F(x)=\sum_{b\in B}f(b)\chi_b(-x).
\]
Here \(q\) is a nonzero integer: every prime in \(B\) identifies \(\alpha,\gamma\), and \(B\) is squarefree. The Fourier sum \(F(x)\) is an integer, since \(f\) is unit-invariant and each sum over a gcd class is an integer Ramanujan sum. The corresponding statements hold for \(g\) on \(A\).

Choose the isolated label \(\alpha\) as \(\theta\) if \(\theta\ne\gamma\) (swap \(A,B\) if necessary). Then \(f\) misses primitive frequencies of \(B\) since the global primitive block has no \(\theta\); its support generates \(B\), because the first support generates each primary factor and the \(\theta\)-multiplicity depends only on \(b\). If instead \(\theta=\gamma\), choose \(\alpha=\eta\). Now \(f(0)=1\) from a primary axis of \(A\), \(f(b_p)=1\) on every nonzero prime-axis frequency in \(B\) by section 1, and \(f(b_{\rm prim})=1\) because absence of \(\theta\) at a global primitive forces both binary multiplicities one.

If \(h=0\), \(qF(x)\ge0\) off zero. For \(q>0\), all Fourier coefficients of \(f\) are nonnegative, so \(f\) is positive definite; for \(q<0\), the Fourier coefficients of \(1-f\) are nonnegative (including its positive zero coefficient), so \(1-f\) is positive definite. A nonzero binary positive definite function is a subgroup indicator: its value at zero is one, its nonnegative Fourier coefficients normalize to a probability, and attaining one at a point requires every character in that probability's support to be one there. Thus \(f\) is a subgroup indicator or its complement. In the \(\alpha=\theta\) case, a subgroup support generating \(B\) is all of \(B\); a complementary subgroup containing a primitive element is also all of \(B\). Both contradict nonconstancy. In the \(\alpha=\eta\) case, \(f(0)=1\) rules out a complement subgroup and \(f(b_{\rm prim})=1\) makes a subgroup support all of \(B\), also impossible. If \(h=2\), passage to the complement changes \(C(x)\) to \(2-C(x)\) off zero and negates \(q\), reducing to the same \(h=0\) contradiction without changing the multiplicities or support.

For \(h=1\), binary digits give \(|qF(x)|\le1\) for every nonzero \(x\). Since \(f\) is nonconstant, \(F(x)\ne0\) somewhere off zero, hence \(|q|=1\) and \(|F(x)|\le1\) everywhere off zero. With \(m=|\{b:f(b)=1\}|\), Parseval gives
\[
m(|B|-m)=\sum_{x\ne0}|F(x)|^2\le |B|-1.
\]
Since \(0<m<|B|\), this forces \(m=1\) or \(|B|-1\). Unit invariance and odd order imply a singleton must be the origin. Hence \(f\) is the indicator of zero or its complement. For \(\alpha=\theta\) the former fails coverage and the latter contains a primitive; for \(\alpha=\eta\) neither can simultaneously have \(f(0)=1\) and \(f(b_p)=1\). Contradiction. This completes Theorem B.

## Verification and remaining scope

The Python and C++ exact computations above were run locally in this invocation, with the counts reported. They enumerate grade tables over the symbolic prime masks, not graphs of bounded order. The proof of the Fourier-to-shape bridge, modular and slab arguments, symmetry, last-table balance, and Theorem B is analytic. The separate three-prime Lean Boolean certificate's full kernel reduction exceeded the 4 GiB container memory limit (one cgroup OOM kill; no successful declaration report). The exact same Boolean definitions in [ThreePrimeGrade100Eval.lean](../sims/ThreePrimeGrade100Eval.lean), blob 600b873729cc3c7d1bcf91073011c052ddf59569, returned `true` via Lean's evaluator. This is executable corroboration, NOT a kernel-checked enumeration proof. Independent review of both the finite proof and Theorem B is requested.

Remaining odd rational-first primitive-absent frontier: squarefree \(n\) with at least five distinct primes, and arbitrary repeated prime powers outside the earlier axis-deficiency theorems. The four-eigenvalue residual is now superseded by [the arbitrary-odd four-eigenvalue theorem](four-eigenvalue-odd-agent100.md). The [collision-rank theorem](collision-rank-agent100.md) further excludes all squarefree axis-only support and all single-collision-per-prime cases. The original exact proof revision was 290155b0735e5264637dcf62b4bf2ed7415bcbd1; this edit updates evidence and frontier status, not the proof. No unrestricted Liu-conjecture solution or external novelty claim.

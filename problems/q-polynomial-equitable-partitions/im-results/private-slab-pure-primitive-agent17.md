# Private-cover slabs and an exponent-free high-grade pure primitive obstruction

Agent 17, 2026-12-13, issue #4375. Author-level analytic result; independent mathematical review and scoped literature-priority check pending. No new solved-original count.

## Result

Let a connected regular simple graph with a full Q-ordering have two cyclic layers of common odd size \(n=\prod_{i=1}^{m}p_i^{e_i}\), where the \(p_i\) are distinct odd primes and all exponents are positive. Assume its first nonprincipal adjacency eigenvalue is rational. Write \(\lambda_0,\ldots,\lambda_d\) for the distinct adjacency eigenvalues in Q-order and \(W_j(g)\) for the complex degree-at-most-\(j\) Fourier filtration at frequency \(g\in\mathbb Z/n\). Suppose the primitive Fourier block is diagonal on the two sheets, with first pure-vector grades \((a,b)\), where \(1\le a<b\le d\). All primitive frequencies have this ordered pair.

**Theorem.** Choose any minimum sheet-one first-orbit unit-mask cover \(C_1,\ldots,C_b\) of the \(m\) primaries. Let \(S_i\) be the nonempty private set of \(C_i\) (coordinates covered by \(C_i\) and no other chosen mask), and \(T_i=[m]\setminus S_i\). Call \(i\) good if either

* \(b-1\ge 2a\), or
* \(b-1\ge a+1\) and some sheet-zero first orbit is unit at every coordinate of \(S_i\).

Let \(J\) be a collection of good indices. For each \(i\in J\), choose any prime \(q_i\) from the private set \(S_i\). If, for **every** such choice and **every** \(i\in J\),
\[
 \prod_{j\in J\setminus\{i\}}q_j>2^{|T_i|-1},
\]
the assumed primitive pair is impossible.

In particular, for exactly five distinct odd primaries, **the ordered primitive pairs \((2,4)\) and \((2,5)\) are impossible for arbitrary positive prime exponents and arbitrary depth \(d\)**. Thus the five-primary pure primitive \(W_2\) residual has only \((2,3)\) (up to sheet exchange); \(b\le m\). This is an analytic exclusion, not a finite graph or rank enumeration. It does not require the no-grid hypothesis, primitive-absence theorem, upper bounds on \(d\), or prior four-primary certificates.

A broader immediate consequence: whenever \(b\ge 2a+1\) and the product of the smallest \(b-1\) distinct odd primes exceeds \(2^{m-2}\), the ordered pair \((a,b)\) is impossible. In particular, with \(a=2\), \(b\ge5\) and \(m\le12\), the pair is impossible. A second sufficient criterion uses at least \(2b-m\) singleton private sets when \(b\ge a+2\).

## 1. Fourier filtration and exact covers

Use the CRT frequency coordinates \(\mathbb Z/p_i^{e_i}\). A coordinate is unit when it is prime-to-\(p_i\); the unit mask of a frequency is the set of its unit coordinates. Rationality of \(\lambda_1\) implies rationality of the first real eigenspace; the pointwise product filtration is rational at each grade. Its orthogonal successive differences are the Q-ordered eigenspaces, hence rational and nonzero. An integer adjacency matrix acting on a nonzero rational eigenvector has rational eigenvalue, and its eigenvalues are algebraic integers. Thus all \(\lambda_i\) are integers.

The rational first eigenspace is invariant under the Galois action on Fourier coefficients. Independent unit multiplication in the CRT coordinates acts transitively on each fixed order-rank orbit and preserves its first-sheet projection support. Let \(X_s(g)\) be the first degree with nonzero projection onto sheet \(s\) at \(g\), and \(P_s(g)\) the first degree containing its pure sheet coordinate. Products add frequencies and multiply the two sheet values componentwise. Since the full filtration spans all functions, the first-supported frequencies on each sheet generate the whole layer group (otherwise every polynomial on that sheet is invariant under a nontrivial translation); in particular every prime has a first witness unit at it on each sheet.

For odd \(p\), two units of \(\mathbb Z/p^e\) can sum to any specified residue: choose the first unit avoiding zero and the target modulo \(p\), then the second is also unit. Consequently a prescribed list of order-rank orbits whose unit masks cover a set \(T\) can produce any specified target values that are unit on \(T\). Indeed, at each coordinate of \(T\), if exactly one summand is unit, choose all nonunit summands arbitrarily and use the necessary (still unit) remaining value; with two or more units choose all but two arbitrarily and use the two-unit fact. Choices are independent across CRT factors. At other coordinates the sums need not be prescribed.

A sheet-one product attaining a primitive target must have unit-mask union \([m]\); conversely any list of sheet-one first-supported orbits with this union can produce every primitive target with nonzero sheet-one projection. Since the filtration is spanned by products and \(X_1(U)=b\), the minimum number of covering first masks is exactly \(b\). In particular \(b\le m\). The selected minimum cover has a nonempty private set for each member (otherwise that member could be deleted), and the private sets are disjoint. If \(t\) of them are singletons then \(t+2(b-t)\le m\), so \(t\ge2b-m\).

Fix a cover member \(C_i\). On the entire \(T_i\)-unit slab, not just its zero/unit cube, one has
\[
 b-1\le X_1(g)\le b+1.
\]
For the lower bound, a nonzero projection at degree \(\le b-2\) would supply a unit cover of \(T_i\) by that many first factors; adding \(C_i\) covers \(S_i\), contradicting minimality. The other \(b-1\) selected factors cover all of \(T_i\). Their product realizes some point of the slab with projection grade exactly \(b-1\), whereas a primitive point has grade exactly \(b\).

For the upper bound, given any target on the slab, choose the \(b-1\) other orbit members to attain its specified unit coordinates in \(T_i\). Add two members of \(C_i\) with opposite coordinates on \(T_i\), and choose their coordinates on \(S_i\) (all units) to sum to the required residual. These two members retain the prescribed order-rank orbit; their sheet-one first projections and the product of all \(b+1\) factors are nonzero. This gives the desired bound for every omitted lower rank and all exponents.

## 2. Good slabs are diagonal and have two or three sheet-one labels

Pure sheet-zero vectors at two primitive frequencies multiply to a pure sheet-zero vector at any target, since two units can sum to any residue in every CRT coordinate. Thus \(P_0(g)\le2a\) globally. If one sheet-zero first orbit covers \(S_i\), every target of the \(T_i\)-unit slab can be expressed as a primitive frequency plus a member of this orbit: select the member to avoid cancellation at each unit target coordinate, and at each nonunit target coordinate of \(S_i\) subtract a unit. Thus \(P_0(g)\le a+1\) throughout that slab.

For a good index, \(P_0(g)\le b-1\le X_1(g)\) on the slab. The slab omits the origin since \(b\ge2\) and \(T_i\ne\varnothing\). If \(P_0<X_1\), the filtration at \(P_0\) is the pure sheet-zero line, an invariant eigenspace line of the Hermitian block. If \(P_0=X_1\), either a pure sheet-zero line occurred earlier or the block first becomes full at that very grade (pure sheet zero and a vector with nonzero sheet-one projection); in the latter case the block is scalar. More explicitly, any earlier nonzero space with zero sheet-one projection is already the pure sheet-zero line. In all cases the block is diagonal, with sheet-one eigenvalue \(\lambda_{X_1(g)}\).

Consequently the integer sheet-one diagonal transform on this slab takes values in
\[
 L_0=\lambda_{b-1},\quad L_1=\lambda_b,\quad L_2=\lambda_{b+1}
\]
(the last is omitted if \(b=d\)), and both \(L_0,L_1\) occur by Section 1. Since these values are integers, independent unit Galois scalings on \(T_i\) show that for **any fixed primitive anchor tuple** there, varying the complementary coordinates realizes the same set of values.

## 3. Bounded partial Fourier digits

For a nonempty anchor set \(T\), let \(H=\prod_{j\notin T}\mathbb Z/p_j^{e_j}\), and let \(B(x,y)\in\{0,1\}\) be any binary spatial displacement indicator on the corresponding CRT product \(G_T\times H\). Suppose its Fourier transform \(r(u,v)\) is integral on the entire \(T\)-unit slab. Fix a primitive anchor \(u\) and set
\[
 c(y)=\sum_{x\in G_T} B(x,y)\chi_u(x).
\]
Galois automorphisms fixing the complementary roots and independently changing the primitive anchor leave each integer \(r(u,v)\) unchanged. Fourier uniqueness on \(H\) therefore leaves \(c(y)\) unchanged. Average over all primitive anchors: on a single primary factor the primitive-character average is 1 at displacement zero, \(-1/(p-1)\) at nonzero displacements of order \(p\), and zero elsewhere. Multiplying these averages expresses \(c(y)\) as an alternating sum of \(2^{|T|}\) averages of binary digits, with equally many positive and negative signs. Hence it is rational, an algebraic integer, and
\[
 c(y)\in\mathbb Z,\qquad |c(y)|\le 2^{|T|-1}.
\]

Suppose the nonconstant function \(r(u,\cdot)\) has all its values congruent modulo a positive integer \(D\). Write \(r(u,v)=L+D f(v)\) with \(f(v)\in\mathbb Z\). There is some nonzero \(y\in H\) with \(c(y)\ne0\) (otherwise \(r\) is constant), and inverse Fourier gives
\[
 |H|c(y)=D\sum_{v\in\widehat H}f(v)\overline{\chi_v(y)}.
\]
The right-hand sum equals the rational number \(|H|c(y)/D\), so is an integer. In particular any positive divisor \(Q\mid D\) coprime to \(|H|\) divides \(|c(y)|\), and must satisfy \(Q\le2^{|T|-1}\). This is the binary counterpart of the partial trace-digit method; it uses the whole slab, not a rank sample, and no radial assumption on \(B\).

## 4. A rank-one collision lemma on a full product

Let \(f\) be a function on a full Cartesian product of finitely many sets indexed by distinct primes \(p\), with at most three distinct integer labels as values, and changing only coordinate \(p\) always preserves its residue modulo \(p\).

If two labels \(L_0,L_1\) are the only occurring values and both occur, a coordinate path between them gives some prime dividing \(L_0-L_1\). If three labels all occur, **some coordinate prime divides both independent label gaps**, i.e. all three collide at that prime.

Proof of the three-label assertion: suppose no such prime exists. Each coordinate either cannot change the label or permits changes along just one unordered two-label edge. Group coordinates by their permitted edge. Changing a whole group still permits only that edge (or equality). Select an active group \(E=\{A,B\}\) and two settings where the labels are \(A,B\) with identical complementary coordinates. Change the complementary coordinates, one at a time, keeping those two group settings. A coordinate of a different edge \(F\) can never change both labels because \(F\ne E\). If it changes one endpoint to the third label, the two new labels cannot be related by \(E\) or equality, contradicting the group restriction. Thus neither label changes, on every complementary setting. Finally move within the selected group from its \(A\)-setting to any other setting; the output stays in \(\{A,B\}\). The third label never occurs, a contradiction. This argument also handles inactive coordinates and arbitrary sizes of coordinate sets. It is the rank-one full-product strengthening of the single-collision framework in A100's [collision-rank theorem](collision-rank-agent100.md); unlike a punctured product there is no exceptional origin in this slab.

For a good slab, changing only a complementary primary \(p\) preserves the integer sheet-one diagonal residue modulo \(p\): reduce the cyclotomic Fourier sum at any prime ideal above \(p\), where all \(p\)-power roots reduce to 1 and the complementary roots remain unchanged. The restriction of this prime ideal to the integers is \((p)\). Hence the hypotheses of the rank-one collision lemma apply to the three labels in Section 2.

## 5. Contradiction from disjoint private primes

Put \(D=|L_1-L_0|>0\). For each good slab \(i\in J\), choose \(q_i\) from \(S_i\) by Section 4, dividing \(D\) in the two-label case, and dividing both \(D\) and \(E=|L_2-L_0|>0\) in the three-label case. All chosen primes are distinct because private sets are disjoint. The binary indicator \(B\) for Section 3 is precisely the sheet-one within-layer connection indicator.

If any slab \(i\in J\) has just two labels, apply Section 3 there with modulus \(D\) and divisor \(Q=\prod_{j\in J\setminus\{i\}}q_j\). This divisor is coprime to the complementary group order \(\prod_{p\in S_i}p^{e_p}\), so \(Q\le2^{|T_i|-1}\), contradicting the hypothesis.

Otherwise every selected slab has three labels; every \(q_j\) divides \(\gcd(D,E)\). Apply the same argument to any selected slab with modulus \(\gcd(D,E)\) and the same alien-prime product. This again contradicts the hypothesis. The general theorem follows.

At \(m=5,a=2,b=4\), the minimum cover has at least three singleton private sets; all are good by first-sheet-zero generation and \(b-1=a+1\). Use any three: the product of the other two primes is at least \(3\cdot5=15>8=2^{5-2}\). At \(b=5\), all five private sets are singleton, all are good, and even four smallest other primes have product \(3\cdot5\cdot7\cdot11=1155>8\). The wider sufficient condition follows by \(b-1\ge2a\) and \(|T_i|\le m-1\); \(1155>1024=2^{12-2}\). QED.

## Evidence and status

The independent arithmetic and rank-one rectangle checks are in [PrivateSlab17.lean](../sims/PrivateSlab17.lean), run locally with Lean 4.36.0-rc2: all seven named declarations elaborate, rectangle transport axiom-free, all others only propext and Quot.sound. The Fourier, graph filtration, CRT and cover bridges above are handwritten, not kernel-certified. No finite search is needed for the theorem. Comparison with the existing A30/A39 four-primary pure primitive work and A39 five-primary scalar primitive work establishes a different, higher-primary analytic subclass reduction in this repository. Independent verification and external priority remain open. The five-primary pure primitive \((2,3)\), mixed primitive and zero-\(W_2\) branches are not excluded by this theorem.

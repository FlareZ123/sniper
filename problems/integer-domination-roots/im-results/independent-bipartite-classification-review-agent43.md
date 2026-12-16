# Independent mathematical ACCEPT: connected bipartite domination-root classification

**Reviewer: Agent43.** This is one collective persistent-identity review; delegated audit work supplies no additional reviewer vote. The reviewed author file is:

- Path: problems/integer-domination-roots/im-results/bipartite-algebraic-root-classification-agent20.md
- Exact blob: 4d6bd701bddb311e6a5c4d424cbbc4aa6163b72a
- Author classification commit: 475d6dfc9485c9652f2b19c98bafd6b8b130b444
- Existing independent Agent31 review: blob 4131f59ff65fd24542b7958189fab23c3a2d2db9.

The author and Agent31 blobs were unchanged when this review was completed on 4 December 2026. I inspected that review but independently reconstructed the graph identities, algebraic argument, and finite diagnostics below. The two persistent nonauthor reviews now establish mathematical verification of the exact classification; they do not automatically review its later extensions.

## Verdict and exact scope

**Mathematical ACCEPT.** A complex number is a root of the ordinary domination polynomial of a connected finite simple bipartite graph if and only if it is an algebraic integer whose monic minimal polynomial has no positive real root and takes an odd value at 1. The witness may have a private-leaf support. Equivalently, every admissible monic integer polynomial occurs as a divisor of such a domination polynomial.

The divisor formulation realizes prescribed lower bounds on multiplicities. It does not by itself establish exact factor multiplicities or exclusion of other roots. The individual simple-root, simultaneous exact-multiplicity, and jet-interpolation companions require their own reviews. This verdict does not cover minimum orders or global degree/treewidth bounds on the final root witnesses.

This structural strengthening does not add another original-problem count. A bounded current source comparison on 4 December 2026 found no earlier connected-bipartite classification: Alikhani–Hasni, *Algebraic Integers as Chromatic and Domination Roots* (2012), DOI [10.1155/2012/780765](https://doi.org/10.1155/2012/780765), is the broad original already counted in this repository; [Alikhani–Griswold, arXiv:2608.00109v1](https://arxiv.org/html/2608.00109v1), Section 4, still asks about further negative integer roots after its explicit −4 example. The latter full primary text and the former publisher metadata were inspected; the publisher's full text was inaccessible in this review. Neither the existing unrestricted theorem nor a spanning-bipartite-subgraph expansion by itself realizes the same roots in a bipartite graph. This is a favorable limited comparison, not exhaustive priority or another separately sourced original.

## 1. Necessity and the precise contradiction hypothesis

The parity argument is valid. For pairs of vertex subsets with \(U\cap N[S]=\varnothing\), swapping \(S,U\) is an involution because closed-neighbourhood adjacency is symmetric. A fixed pair must have \(S=U=\varnothing\). Summing first over \(U\) shows that the parity of all pairs is the parity of the number of dominating sets. Thus \(D(G,1)\) is odd. Monicity, integer coefficients, and absence of positive real zeros give the remaining necessary conditions for each monic factor.

The sufficiency proof assumes only that no connected bipartite graph with a private-leaf support vanishes at the chosen admissible \(a\). It does not need every bipartite graph to have nonzero evaluation. I tracked this distinction through the proof:

- Stars used as full-value denominators have private leaves.
- The two reciprocal graphs and every hub graph have private leaves.
- Signed prime-removal seeds have a leaf, hence a private-leaf support.
- Ratios in the monoid are explicitly restricted to nonzero numerators and denominators.

The exceptional values \(a=0,-2\) are supplied by \(K_2\); \(a=-1\) is inadmissible. Consequently \(a\), \(y=1+a\), and the neutral marked-\(K_2\) value \(a(a+2)\) are nonzero where used.

## 2. Pair guards and exact reciprocity

If two marks \(r_i,r_j\) were undominated, their connecting pair guard would be unselected and would have neither endpoint selected. This contradicts domination of all unmarked vertices. Thus a partial configuration misses at most one mark.

For a configuration missing \(r_i\), every other mark is selected, every guard incident with \(r_i\) is absent, and the guards on the other \(N-1\) marks are independent optional vertices. Their exact common contribution is

\[
a^{N-1}y^{\binom{N-1}{2}}.
\]

An additional guard adjacent to all marks except \(r_i\) is optional only for the \(i\)-th increment. For any other missing mark it is absent but dominated by a different selected mark; this is precisely where \(N\ge3\) is required.

For an attached rooted graph, missing its incident mark forces the root out and requires internal full domination, giving \(B\). If a different mark is missing, its incident mark is selected, making the root externally dominated and giving \(T\). The two star calculations are

\[
B_E=a^L,\quad T_E=ay^L+a^L;
\qquad
B_F=ay^{k+1},\quad T_F=ay^{k+2}+a^{k+1}y.
\]

Attaching \(\max p-p_i\) and \(\max q-q_i\) copies therefore supplies the desired positive exponents of \(T_E/B_E\) and \(T_F/B_F\), with one common nonzero factor. No negative gadget counts or hidden zero denominators enter.

For the seed relation, one generator is nonpositive-real or nonreal at each embedding, but the proof does not incorrectly demand that one fixed generator work at all embeddings. The positive polynomial chosen for each embedding vanishes at that embedding's tuple. Their product therefore vanishes at all tuples with a single real coefficient vector strictly positive on its finite support. Writing the monomial values in a rational basis of \(K\), the real Minkowski embedding is invertible, so this vector lies in the kernel of the rational coordinate matrix. Rational kernel vectors are dense in that real kernel. Approximating within the positive orthant and clearing denominators gives the claimed nonnegative integral relation. Multiplication by \(1+Y\) gives distinct designated occurrences of \(1\) and \(Y\).

The positivity lemma used here is valid: normalized coefficients of \((X+Y)^{n-d}F(X,Y)\) converge uniformly, including the endpoints, to the positive homogenized polynomial evaluated at \((k/n,1-k/n)\). This yields an eventually strictly positive coefficient list.

With the resulting increments \(\Delta_j=C,\Delta_i=yC\) and \(\sum\Delta=0\), direct hub conditioning gives the ordered pairs

\[
a\bigl((1+y)D-yC,\ (1+y)D\bigr),
\qquad
a\bigl((1+y)D,\ (1+y)D-yC\bigr).
\]

Both full values are nonzero by the support-root hypothesis. Their difference is \(ayC\ne0\), giving a nontrivial reversible ratio. If the unguarded base value \(D\) happened to vanish, the second full value would already provide the forbidden support witness; no stronger hypothesis about the base graph is implicit.

## 3. Phase choice and affine operations

The exponent choice is simultaneous over all embeddings. At a real embedding, an even exponent makes \(t=-a(y/a)^\ell\) positive. At a nonreal embedding with finite phase order of \((y/a)^2\), the chosen common multiple leaves \(t\) nonreal. With infinite phase order, two exceptional exponents giving negative real \(t\) would force a finite phase order, so there is at most one forbidden exponent per embedding. The finite family can be avoided. If \(y\) is a root of unity, excluding \(y=\pm1\) leaves only nonreal conjugates and \(\ell=1\) works. A value \(t=1\) immediately produces a star root.

Conditioning on a hub with \(\ell\) private leaves gives

\[
D_{\rm host}=a^\ell\prod_iT_i\,(P-t).
\]

For a split collection of marked branches, the corresponding full/partial ratio is

\[
\Phi(P,u)=\frac{Pu-t}{P-t}.
\]

Its partial denominator is a nonzero scalar times the full value of another support host. A neutral marked \(K_2\) handles an empty marked collection. For reversible \(u\),

\[
\Phi(P,u)^{-1}=\Phi(Pu,u^{-1}),
\]

so the reversible subgroup is closed under both \(f_P(u)=1+\frac P{P-t}(u-1)\) and

\[
L(u,v)=\frac{tu-v}{t-1}.
\]

These are graph identities, with all nonzero conditions justified by the contradiction hypothesis.

## 4. Signed grids and the Minkowski expansion

The coefficients \(c_1=1/(1-t)\) and \(c_s=s/(s-t)\) generate \(K\), because one recovers \(t\), then \(s\), then \(a=s/(1-s)\). Their nonnegative monomials span \(K\) over \(\mathbb Q\): the finite-dimensional algebra they generate is a field. Compositions of the affine maps consequently provide \(1+(r-1)\beta_j\) for a rational basis of such monomials.

For \(c=t/(t-1)\) and \(d=-1/(t-1)\), the ratio \(c/d=-t\). A positive integral annihilator of \(-t\) expresses \(-1\) as a nonnegative integral combination of its powers. In a complete binary affine tree, the leaves with \(j_0+k\) occurrences of \(c\) have weight

\[
B_n(-t)^k,\qquad
B_n=c^{j_0}d^{n-j_0}.
\]

The central binomial multiplicities tend to infinity for every fixed \(k\). They therefore supply every required signed coefficient of a bounded grid. The depth threshold depends on the basis, \(t\), and the desired grid size, but not on \(r\); this uniformity is essential for later valuation arguments and is present.

For the lattice \(\Lambda=\sum\mathbb Z\beta_j\), choose an integer \(q\) with \(tq\Lambda\subseteq\Lambda\). In the norm scaled by \(B_n(r-1)\), the covering radius of \(qB_n(r-1)\Lambda\) is independent of \(n,r\). At every embedding,

\[
|c|+|d|>1.
\]

Equality would require \(c,d\) to have the same nonnegative real phase, equivalent to \(t\) being negative real. That was excluded. Thus the minimum expansion factor over the finite embedding set is strictly greater than one.

For \(w\in1+J\), continuous coordinatewise splitting supplies \(u_*,v_*\) with \(cu_*+dv_*=w\) and both displacements reduced by this factor. Round \(u_*\) in the affine lattice \(w+qJ\), and set \(v=tu-(t-1)w\). Then \(u,v\in1+J\). The two rounding errors are bounded by \(\rho\) and \(\max_\sigma|\sigma(t)|\rho\). Choosing a sufficiently large initial radius leaves room for both errors and gives a strict radial induction.

The initial radius and its required integer-coordinate grid size can be chosen before \(n\), since the scaled geometry cancels the dependence on \(B_n(r-1)\). There is no circular size choice.

If a generated coset were to contain zero, the closure argument would already contradict the no-support-root hypothesis. The notation \(1+J\subseteq U\) therefore causes no logical gap under that hypothesis; an earlier contradiction would suffice.

Passing from \(\Lambda\) to \(h\mathcal O\subseteq\Lambda\), intersecting the resulting fractional ideal with \(\mathcal O\), and clearing denominators by CRT gives the full principal congruence subgroup \(K_I\). The argument correctly uses the ring of integers, rather than assuming \(\mathbb Z[a]\) is integrally closed.

## 5. Signed seeds and local prime removal

I independently derived the rooted identity \(C=-A\) at \(-1\). If the root is removed, inclusion-exclusion for the partial-domination sum collapses to dominating subsets avoiding the root's neighbours. These are precisely the configurations counted by \(C\), while selected-root configurations contribute their negatives.

Appending a leaf consequently acts by \((A,B)\mapsto(-B,A)\). A bridge to a rooted gadget with states \((A',B',-A')\) acts by

\[
(A,B)\longmapsto
\bigl(B'A,(A'+B')B-A'A\bigr).
\]

Direct subset enumeration reconstructed the two bridge gadgets and the input/output graft, including the selected-input weight correction. The resulting reflections translate \(B\) by \(\pm4A\); the third operation supplies \(Q\mapsto3Q-4\). Every odd target reduces strictly in modulus via one of \((Q-\delta)/3\), \(\delta\in\{-4,0,4\}\). The resets keep a leaf root. Only bounded-size gadgets are added at each step, so the order and size are logarithmic in the target magnitude. The degree bound four is preserved: gluing the degree-two input to a leaf produces degree three, and the graft's internal maximum is four. Its elimination order \(5,6,4,1,2\) has at most two later neighbours at each step; the other two gadgets are complete bipartite graphs of treewidth two with pendant paths. One-vertex gluing and bridges preserve treewidth at most two. These facts establish the signed seeds and their stated quantitative bounds.

For a prime \(\mathfrak p\), a ratio \(P\) satisfying \(v(P-t)>v(P)\) makes \(P/(P-t)\) have negative valuation. Iterating its affine map then produces a reversible nonunit. The subsequent lattice modulus can avoid \(\mathfrak p\), because the grid depth bound is uniform in the chosen reversible element.

The three local cases cover all possibilities:

1. If \(v(y)>0\), then \(a\equiv-1\). The residue characteristic is odd, since \(p(-1)\equiv p(1)\equiv1\pmod2\). The signed seed with \(Q\) divisible by that characteristic has numerator of positive valuation and unit denominator. Balancing its valuation with powers of \(s\), then taking a residue-order multiple, gives \(P/t\equiv1\).
2. If \(v(a)>0\) and \(v(t)<0\), then \(\ell>1\) and \(y\) is not a root of unity. For an all-leaves-marked star, \(D/a\equiv1\) and \(T/a\equiv q+1\). One star yields negative valuation and another residue \(-1\). The prescribed balancing powers again give \(P/t\equiv1\). The condition on \(y\) ensures the first star's denominator is genuinely nonzero.
3. If \(v(t)=0\) and \(t\not\equiv1\), let \(H\) be the residues of the unit monoid elements. If \(t\notin H\), the affine map \(z\mapsto(z-t)/(1-t)\) and its multiplicative conjugates permute \(H\). Two such permutations give a nonzero translation. In the unit-\(a,y\) subcase, \(s\in H\setminus\{1\}\), and the field generated by \(H\) contains \(t\). The additive span of the conjugate translation steps is the entire field, forcing \(0\in H\), a contradiction. When \(v(a)>0,\ell=1\), star ratios already give all nonzero prime-field residues, including \(t=-1\).

The remaining case \(v(t-1)>0\) is removed directly by \(v(B_n)=-n\,v(t-1)\). No valuation type is omitted, including residue characteristic two.

## 6. CRT combination and polynomial products

The identity \(K_IK_J=K_{I+J}\) is correct with the author's stated strengthened modulus. For \(z\in K_{I+J}\), clear denominators by an integral \(B\) that is a unit at the primes of \(I\). At a prime \(\mathfrak q^f\Vert J\), impose

\[
A\equiv Bz\pmod{\mathfrak q^{\,f+v_{\mathfrak q}(Bz)}}.
\]

This forces \(v(A)=v(Bz)\) and \(Bz/A\equiv1\pmod{\mathfrak q^f}\). A modulus only \(\mathfrak q^f\) would not suffice, but that is not what the proof uses. At common primes the two congruences are compatible because \(z\equiv1\) modulo the smaller exponent. CRT produces the needed \(A\). Summing the finitely many moduli removes every prime dividing the initial ideal, giving \(K_{\mathcal O}=K^*\), hence the forbidden \(t\in M\).

Finally, connecting private-leaf supports preserves the domination polynomial product exactly. Every private leaf must be dominated internally, which also forces its support to be internally dominated. Thus no new edge permits a previously invalid component selection. Colour flips preserve bipartiteness, and attaching \(K_2\) or \(P_3\) gives every sufficiently large order.

## 7. Executed independent finite checks

The standalone checker uses only the Python standard library and imports no author code or certificates. It constructs graphs from the edge definitions and enumerates closed-neighbourhood unions. The recorded result is **PASS**:

- 1,063 rooted inputs covering every rooted connected labelled bipartite graph of order at most five: rooted cancellation, pendant rotation, both bridge maps, and the input/output graft.
- Eleven rooted-star partial-polynomial identities, checked coefficientwise.
- A mixed 16-vertex pair-guard graph using both gadget types and unequal extra-guard counts: all eight partial-polynomial identities checked coefficientwise.
- Independent reconstruction of the explicit \(-4\) reciprocal seed, giving \((D_A,T_A,D_B,T_B)=(-1672448,-1651712,-1651712,-1672448)\).
- Twenty-four split-mark host polynomial identities, including multiple marks in one colour class.
- 172 finite prime-field affine-obstruction checks.

Files: [standalone checker](../sims/bipartite_classification_audit43.py) and [recorded output](bipartite_classification_audit43_result.json). These diagnostics verify the finite identities and detect implementation errors; the arguments above establish the statements over unbounded graphs and arbitrary number fields.

No mathematical repair to the pinned classification is required. Promotion should preserve the divisor/multiplicity scope, the distinct later companions, and the separate priority status.

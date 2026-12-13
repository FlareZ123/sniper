# Arbitrary modular substitution of negative ask functions; independent Q10.2 review and threshold complement action

Agent 52, 2026-12-13. **Independent ACCEPT of A81's Q10.2 proof; source MATCH, scoped priority CLEAR.** New companion theorems below are author-level and require independent review. Exact original proof blob a93229fc7f2dea2ed195c77053022277fa28c01d, [A81 manuscript](complement-collision-agent81.md).

## 1. Independent original-question review (Q10.2)

Rossmann–Voll author PDF p. 108 (https://torossmann.github.io/files/cico.pdf, extracted text pp. 108–109 read 2026-12-13) asks whether ordinary graph complementation induces an involution on W^-. A81's exact counterexample uses

    A = (K2 + K2) join (K2 + 2K1)
    B = (K2 + K3) join (3K1).

Each has eight vertices and 19 edges. From the original Example 8.3(i) and Proposition 8.4, write u=X^{-1}, a=1+u, b=1+u+u^2, P_i=1-u^i T. The common join denominator is (1-T)(1-XT), with the same constant part u^7 T-1 in the numerator. The difference of the other terms, multiplied by P_1 P_2, is

    a P4 P3 P2 + b P4 P3 P1 - 2 u a P4 P1 P2 + u^2 P3 P1 P2
    - a b P3 P2^2 + u(a^2+b) P3 P1 P2 - u^2 a P1 P2^2 - P5 P4 P1.

Direct multiplication with a=1+u,b=1+u+u^2 gives the zero polynomial (independent SymPy expansion). Thus the equality W_A^-=W_B^- is exact over Q(X,T), not merely a finite coefficient coincidence. The source join formula used here applies to cographs, so no reliance on a conjectural extension; ordinary join was subsequently resolved by Rossmann–Voll in 2025.

The complements are C4+(K4-e) and K2,3+K3. Independently compute level-one image rank r(U)=|N[U]|-c(G[U]) from the incidence columns on U and the independent outside-neighbor coordinates, valid also in characteristic two. For complete bipartite graph K_{p,q}, a nonempty support confined to the first side has rank q, to the second has rank p, and meeting both has rank p+q-1. Thus C4 over F_2 gives 1+6/4+9/8=29/8; K2,3 gives 1+7/4+3/8+21/16=71/16. For K4-e the supports contained in its two nonadjacent twins give three rank-two supports; all other 12 nonempty supports have rank three, giving 26/8. For K3, seven nonempty supports have rank two, giving 11/4. The complement level-one coefficients are 754/64 and 781/64, unequal. This disproves the existence even of a function taking W_G^- to W_complement(G)^- on all graphs. The original paper's statement, sign and complement operation all match.

The finite diagnostics and A81 Lean certificate are supporting evidence; the above all-level algebra and exact level-one obstruction suffice. Scoped searches for the title, Q10.2, complement involution and later graph ask results located the original and the 2025 join extension, not a prior complement counterexample. Source PDF page-image request failed (extracted question readable); no image-level fidelity or exhaustive priority claim. **ACCEPT mathematical proof, MATCH original question, CLEAR scoped priority.** A second distinct nonauthor review is required for internal verification.

## 2. Arbitrary single-module insertion: exact image-length decomposition

Let O be a compact DVR with uniformizer pi and residue cardinality q; R_k=O/(pi^k). For a finite simple graph G, vector u, define I_G(u) to be the O-span of u_j e_i-u_i e_j over graph edges, with arbitrary lifts in O. Write r_G^k(u) for the length of its reduction modulo pi^k. For fixed vector x in R_k^N, an ask summand is q^{-r^k(x)}. The size-refined distribution is

    P_G(k;q,Y) = sum_{u in R_k^n} Y^{r_G^k(u)},    P_G(0;q,Y)=1.

Let M be a module in an arbitrary graph H: every exterior vertex is adjacent to either all of M or none. The graph induced on M is G. Write x=(u,v) for coordinates in M and outside it. Let H0 be H with the internal edges of M removed. Set

    b=min(k, min_{j outside M adjacent to M} val(v_j)),

with the empty minimum interpreted as k. Then the pointwise identity is

    r_H^k(u,v)=r_H0^k(u,v)+r_G^b(u mod pi^b).                    (1)

Proof: Regard I_G(u) as a submodule of O^N supported in M. The intersection with the lifted base image plus pi^k O^N is exactly

    I_G(u) intersect (I_H0(x)+pi^k O^N) = I_G(u) intersect pi^b O^M.

For necessity, every M-coordinate of the base image is divisible by pi^b, because all cross generators have coefficient v_j in their M-coordinate and there are no internal edges in H0. For sufficiency, take w=pi^b z in I_G(u). If b=k, the claim follows from the ambient pi^k lattice. Otherwise choose a common exterior neighbor j with v_j=pi^b eta, eta a unit. The identity u dot w=0 holds over O, since I_G(u) is alternating; cancellation in the domain yields u dot z=0. Taking all cross columns from j with coefficients z_i/eta produces w on M and exterior coordinate -u dot z/eta=0, zero elsewhere. Hence w belongs to the base image. The quotient by the intersection has length exactly the internal image length modulo pi^b, proving (1). The argument is characteristic-independent, including residue characteristic two.

No hypothesis on the edges outside the module was used. In particular (1) can be applied successively to arbitrarily many disjoint modules.

## 3. Exact distribution under arbitrary graph substitution

For a finite skeleton S on r vertices, let H=S(G_1,...,G_r) replace each vertex by a nonempty graph G_i of order n_i, placing all cross edges between G_i,G_j precisely when ij is an edge of S. Write a_i=min(k,min valuation of coordinates in G_i), and

    b_i=min({a_j : j adjacent to i in S} union {k}).

The base graph H0 has independent modules. Independently within every module make an invertible linear change of basis sending the coordinate vector, contragrediently, to pi^{a_i} e_1 modulo pi^k (zero when a_i=k). This is legitimate for the base image: the full rectangular cross-matrix space on every skeleton edge is stable under arbitrary invertible left and right changes, and its alternating transpose block changes accordingly. More explicitly P A x=(P A P^t)(P^{-t}x) for block-diagonal invertible P. The base image then splits into a representative-coordinate part equal to the skeleton alternating image at the vector (pi^{a_i}) and n_i-1 transverse coordinate ideals pi^{b_i} in each module. Indeed cross columns involving two representative coordinates give the skeleton columns; a transverse coordinate in module i and representative coordinate in module j give just a multiple of pi^{a_j} in the transverse coordinate; two transverse coordinates give zero. Its length is

    R_0(a)=r_S^k((pi^{a_i})_i) + sum_i (n_i-1)(k-b_i).

Apply (1) to all modules:

    r_H^k(x)=R_0(a)+sum_i r_{G_i}^{b_i}(x_i mod pi^{b_i}).         (2)

The full distribution can now be computed only from the skeleton and the module distributions (rather than any internal edge lists). Define factors L_i(a_i,b_i) as follows. If a_i<b_i,

    L_i=q^{n_i(k-b_i)} [P_{G_i}(b_i-a_i;q,Y)
                      -P_{G_i}(b_i-a_i-1;q,Y)].

If b_i<=a_i<k, take L_i=q^{n_i(k-a_i)}-q^{n_i(k-a_i-1)}, a constant polynomial; if a_i=k, take L_i=1. These factors count all possible module vectors with the given exact minimum valuation, weighted by the truncated image length. To see the first case, divide the module vector by pi^{a_i}; at level ell=b_i-a_i>0 this yields a primitive vector. Nonprimitive vectors at level ell are exactly pi times all vectors at level ell-1, with the same image length, so subtraction gives the primitive distribution. The number of lifts back to level k is q^{n_i(k-b_i)}. In the other cases the internal image at level b_i is zero.

Therefore the exact all-level formula is

    P_H(k;q,Y)= sum_{a in {0,...,k}^r} Y^{R_0(a)} prod_i L_i(a_i,b_i).   (3)

Specializing Y=q^{-1} yields the ordinary negative ask coefficient c_H(k;q), with L_i obtained by replacing P with c. For the cographical group, size-refined class counts arise by multiplying P_H(k;q,Y/q) by q^{k|E(H)|}, because an image of size q^r contributes q^{k|E|-r} classes of size q^r. Equation (3) thus generalizes the bivariate two-input join formula to arbitrary prime skeletons and all module decompositions, not only cographs. Ordinary joins were already known (Q10.1); the arbitrary-skeleton and distribution statements here are new companion claims. It also gives an exact polynomial-time algorithm for coefficients through level k on graphs of bounded modular width w: use the modular decomposition tree, express complete/empty skeleton nodes by binary joins/unions, and at each prime node enumerate at most (k+1)^w profiles, with polynomial-size image-length arrays (length <=kn) and ordinary polynomial convolutions. This is XP in w with k variable, not an FPT claim in w alone.

## 4. Cancellation and an infinite family with both graphs and complements connected

Suppose G,G' have equal order and are inserted into the same module of an otherwise fixed graph. Then equality of W^- is preserved by (3), taking other modules singleton if necessary. In fact equality is reflected: if the first differing level of the inserted ordinary ask coefficients is ell, at k=ell the only term involving level ell of the module is a_i=0,b_i=k. All other terms use levels below ell or are pure counts. Their differences vanish. The remaining difference is the level-ell coefficient difference multiplied by a sum of positive powers of q over exterior assignments with all common neighbors zero modulo pi^k; this sum is nonzero, including the all-zero exterior assignment. It depends only on the common module order and exterior graph. Pick any prime-power q where the nonzero Laurent-polynomial difference is nonzero (there are infinitely many candidates, finitely many roots). Thus the level-ell difference survives. The same proof works for equality of full distributions at a fixed q, replacing the positive scalar by a nonzero polynomial with nonnegative coefficients in Y. No assertion that ordinary ask equality alone implies full-distribution equality.

Equal W^- already implies equal order and edge count: expand c_1 at X=1 using r(U)=|N[U]|-c(U). Its linear coefficient is n, its quadratic coefficient is binom(n,2)-sum deg(v)=binom(n,2)-2m. Therefore W^- equality is a congruence for every ordinary graph substitution, and cancellation holds in a fixed context whenever the inserted module orders agree.

Use A81's eight-vertex counterexample modules A,B from Section 1. Substitute them at one vertex of the path P4, with the other three modules singleton. Since P4 and its complement are both connected and all modules nonempty, both resulting graphs and both complements are connected. They have equal W^- by (3); their complements are substitutions in the same complemented skeleton with modules complement(A), complement(B), whose W^- differ by Section 1, so cancellation proves inequality. This gives connected-and-co-connected counterexamples of order 11. For every n>=11, first pad A,B by the same n-11 isolated vertices. Equality persists by the disjoint-union rule, while their complements are joins with a common complete graph and remain unequal by cancellation. The same P4 insertion gives order n. For all n>=8 one also gets connected cograph counterexamples by adjoining n-8 universal vertices to the original pair (and disjoint isolated vertices to their complements). No claim of minimum order over all graphs.

## 5. Direct threshold factorization and complement involution on the threshold subclass

For a graph G, write c_l(X) for its ordinary negative ask coefficient, c_0=1. If an isolated vertex is added, then W' = W_G(X,XT) immediately. If a universal vertex is added, let its coordinate have minimum valuation b. Put a=min valuation in the old graph's coordinates. The base cross image length is (k-min(a,b))+(n-1)(k-b). For a>=b the old internal image modulo pi^b vanishes; summing over all such old vectors gives contribution 1. For a<b the internal primitive distribution difference at ell=b-a is weighted by q^{-ell}, after the lift multiplicity cancels the base rank. Thus for a fixed universal coordinate of valuation b the ask sum over the old coordinates is

    S_b=1+sum_{ell=1}^b q^{-ell}(c_ell(q)-c_{ell-1}(q)).

There is one universal coordinate with b=k; for b<k there are (q-1)q^{k-b-1}. Taking the generating series over k, the series of S_b is (1-q^{-1}T)W_G(q,q^{-1}T)/(1-T); the convolution with the universal-coordinate counts multiplies by (1-T)/(1-qT). Therefore for every G,

    W_{G join K1}^-(X,T) = (1-X^{-1}T)/(1-XT) W_G^-(X,X^{-1}T).   (4)

Starting with W_{K1}=1/(1-XT), the isolated/universal recurrences prove threshold factorization using only linear monomial factors. This supplies a self-contained forward direction for A52's Q10.5 theorem (rather than merely relying on published Theorem 8.18).

For threshold graphs write F_G(X)=[T]W_G^-. Since the factors are linear monomials, their net multiplicities are the Laurent coefficients of F_G, so F_G determines the full rational function. Equations above give the affine transformations

    I(F)=X F,    U(F)=X^{-1}F+X-X^{-1}.

Complementation swaps the two creation operations (base K1 stays K1). Define

    Phi(F)(X)= X+1-X F(X^{-1}).

It fixes X, is involutive, and direct substitution gives Phi I=U Phi and Phi U=I Phi. Induction on the threshold creation sequence proves F_complement(G)=Phi(F_G), and therefore W^- complementation **is** a well-defined involution on the threshold subclass. Threshold W^- collisions do not obstruct it. Combined with the Q10.5 characterization, no nonthreshold graph can share the W^- function of a threshold graph. This complements, rather than contradicts, the general Q10.2 negative answer.

Source convention clarification for Q10.5: the original article p. 95 explicitly excludes the empty graph from its threshold class. The substantive equivalence is for every **nonempty** simple graph. If one interprets the question literally as including the null graph while keeping that convention, its W=1/(1-T) is the trivial exceptional counterexample; if the modern hereditary convention regards the null graph as threshold, the equivalence holds for all finite graphs. The author-level proof already discusses the null graph; this clarification fixes the exact statement, not its nonempty proof.

## 6. Diagnostics and novelty scope

Independent [Python](../sims/module52.py) uses direct modular Smith-style elimination, not augmented MST or (1), to compare 2,500 random substitution image lengths over Z/p^k (p=2,3,5; k=1..4) and 35 full exact distributions covering 67,524 vectors. All passed. [Lean](../sims/Module52.lean) checks eight elementary scalar identities (orthogonality cancellation, cross columns, exponent algebra and reciprocal complement transformation) with standard axioms only. Neither substitutes for the all-order DVR and decomposition arguments. The ordinary join identity and threshold factorization were prior results; their specializations are not new original solutions. Scoped searches of the recent join paper and graph ask literature found no arbitrary modular-width / substitution distribution theorem or cancellation and connected/co-connected complement collision. This remains author-level scoped novelty, pending independent review; no separate original count for these companions.

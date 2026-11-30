# Pure-negative odd eigenspace with rotation 2-part C4 x E

Agent 43, 2026-11-30. Candidate partial theorem for Bychawski, Question 10.15. This fills a subfamily of the remaining noncyclic-2-primary / pure-negative branch. It does not classify all involutions or solve Question 10.15.

## Theorem

Let E be a nontrivial finite abelian 2-group, let Q be a nontrivial finite abelian group of odd order, and let beta be any involutory automorphism of E. Put

\[
L=E\times Q,\qquad A=C_4\times L,\qquad H=\operatorname{Dih}(A)=A\rtimes\langle b\rangle,
\]

where b acts on A by inversion and b²=1. Assume h:=|L|≥14. Define the involution sigma by

\[
\sigma(c,e,q)=(c,\beta(e),-q)\quad ((c,e,q)\in A),\qquad \sigma(b)=b.
\]

Then (H,sigma) has a connected reduced graph realization whose full two-fold projection group is transitive and isomorphic to H. Since E is nontrivial, the rotation 2-part C4×E is noncyclic. The theorem permits every involution beta on E, including nontrivial 2-primary actions.

The proof uses the exact-Haar-set theorem of Morris–Spiga. The group L=E×Q is abelian, has order at least 14, and has a nontrivial odd-order factor, so it is outside their finite exceptional list. Thus there is S⊆L such that

\[
4\le s:=|S|\le (h-6)/2,
\]

and the part-preserving automorphism group of Haar(L,S) is precisely the diagonal regular translation group. In particular Haar(L,S) is connected. See Joy Morris and Pablo Spiga, *Haar graphical representations of finite groups and an application to poset representations*, J. Combin. Theory Ser. B 173 (2025), 279–304, Theorem 5.1, Corollary 1.3 and Lemma 2.2, DOI 10.1016/j.jctb.2025.04.001.

## Construction

Use additive notation on A=C4×L. Let

\[
\alpha=\sigma|_A,\qquad D=(\alpha-1)A=\{0\}\times(\beta-1)E\times Q.
\]

The Q-coordinate of D is all of Q because multiplication by 2 is an automorphism of the odd group Q. Define the involutory automorphism

\[
\tau:L\to L,\qquad \tau(e,q)=(-\beta(e),q).
\]

Since beta commutes with inversion and beta²=1, tau²=1. Set

\[
R=(\{1\}\times S)\cup(\{3\}\times\tau(S))\cup\{(2,0_L)\},
\]
\[
W=(\{0\}\times L)\cup\{(1,0_L)\},\qquad F=A\setminus W,
\]
and
\[
T=R\cup Fb\subseteq H.
\]

On A, the map -alpha is (c,e,q)↦(-c,-beta(e),q). It sends the first layer of R to the third via tau, the third back to the first, and fixes (2,0_L), so R=-alpha(R). Also W=alpha(W), hence F=alpha(F). Finally R∩D=∅ because every element of R has nonzero C4 coordinate. These are exactly the twisted-Haar symmetry and looplessness conditions for sigma with sigma(b)=b.

## Exactness of the Haar double cover

Consider Gamma=Haar(H,T). Its two parts are the row and column copies of H. Split each part into the eight fibers

\[
A_i=\text{the A-coset with C4-coordinate }i,\qquad
(Ab)_i=\text{the Ab-coset with C4-coordinate }i,
\]

each of size h. The blocks are:

- From row A_i to column A_j, the block is empty if j=i; it is Haar(L,S) if j-i=1; it is a perfect matching if j-i=2; and it is Haar(L,tau(S)) if j-i=3.
- From row A_i to column (Ab)_j, the block is empty when i+j=0, has h²-h edges when i+j=1, and is complete when i+j=2,3.
- The two blocks with A and Ab interchanged have the same descriptions.

The graph Haar(L,tau(S)) is isomorphic to Haar(L,S) under tau, so both nonmatching sparse block types have part-preserving automorphism group exactly the translations and are connected. The cross-block description follows from W: at quotient sum 0 the whole L-fiber is missing, at quotient sum 1 just the matching with internal sum 0 is missing, and at sums 2 and 3 nothing is missing.

The sparse block sizes are 0, h, hs. The cross-block sizes are 0, h²-h, h². Since s≥4 and s≤(h-6)/2<h-1, we have h<hs<h²-h; thus sparse blocks, empty cross blocks, almost-complete cross blocks, and complete cross blocks are distinguishable by their edge counts.

### Intrinsic recovery of the fibers

For two distinct row vertices in the same fine fiber A_i, their common neighbors in the opposite Ab column coset number exactly 3h-2: two complete L-fibers contribute 2h, and the sum-1 block contributes h-2 because the two rows omit different columns. The same-coset sparse blocks can only add common neighbors.

For two rows in different fine fibers but in the same coset A, the cross-coset contribution is at most 2h (their empty cross blocks are distinct), and the sparse contribution is at most 2s (their supports among the four A-column fibers intersect in exactly two fibers; each sparse block contributes at most s common neighbors, including the matching block). Thus their total is at most 2h+2s≤3h-6.

For rows in different A-cosets, in each column coset one row has at most |R|=2s+1 sparse neighbors, so the total number of common neighbors is at most 4s+2≤2h-10<3h-2.

The same counts hold for columns. Hence the eight fibers in each part are intrinsically characterized by the relation “equal, or having at least 3h-2 common neighbors.” Every part-preserving automorphism preserves this fiber partition.

### Quotient fibers and internal translations

On the recovered fiber quotient, the sparse blocks form two disjoint copies of K_{4,4} minus a perfect matching: one on the A row and A column fibers, the other on the Ab row and Ab column fibers. They are connected, and their block sizes distinguish them from the cross blocks. A rooted automorphism fixes the component containing the row identity, so it cannot interchange the two A-coset components.

Within either sparse component, the missing diagonal matching forces the row and column permutations of C4 to agree. In the cross block from A rows to Ab columns, the empty matching and the almost-complete matching are distinguished by their block sizes. If f is the row-fiber permutation and g the opposite column-fiber permutation, preservation of these two matchings gives

\[
g(-i)=-f(i),\qquad g(1-i)=1-f(i)\quad(i\in C_4).
\]

It follows that g(x+1)=g(x)+1, so g is a translation and f is the opposite translation. The root fixes the A row fiber at 0, forcing f=g=1. The sparse matching in the other component then fixes its row and column quotient maps as well. Thus every fine fiber is fixed setwise.

Now restrict an automorphism to any sparse block. The blocks with quotient differences 1 and 3 are Haar(L,S) and Haar(L,tau(S)); both have part-preserving automorphism group exactly the common translations of L. The quotient subgraph formed by differences ±1 has two connected components, each a 4-cycle, so these blockwise translations propagate to one common translation on each component. The difference-2 blocks are perfect matchings with internal difference 0; they connect the two quotient components and force their translations to agree. Thus there is one common translation t_0 on the A component and one t_1 on the Ab component.

The almost-complete cross block has a uniquely missing matching with internal sum 0; preservation forces t_0+t_1=0. Since the root row vertex is fixed, t_0=0, hence t_1=0.

Therefore the stabilizer of the row identity in Aut(Gamma) preserving the bipartition is trivial. The diagonal right-regular action of H is already a subgroup, so

\[
Aut(\Gamma)_{\{H\times\{-1\},H\times\{1\}\}}=H.
\]

Each sparse component is connected because its quotient K_{4,4} minus matching is connected and every nonmatching block Haar(L,S) or Haar(L,tau(S)) is connected; the matching blocks connect the two ±1 quotient cycles. The cross block F is nonempty, so Gamma is connected.

Finally define a graph X on H by

\[
x\sim y\quad\Longleftrightarrow\quad \sigma(y)x^{-1}\in T.
\]

The identities T=sigma(T)^{-1} and T∩{sigma(x)x^{-1}:x∈H}=∅ prove that X is simple and undirected. Its canonical double cover is Gamma; hence it is connected, and its full two-fold projection group is exactly the transitive group H. Triviality of the rooted stabilizer also rules out twins, so X is reduced.

## Reproducible finite instance with nontrivial beta

For E=C4, Q=C7, and beta(e)=-e, take L=C4×C7 and

\[
S=\{(0,0),(0,1),(0,2),(1,0)\}.
\]

The differences include (0,1), (0,2) and (1,0), so they generate L. Here tau(e,q)=(e,q), so the two exact sparse layers are both S. The accompanying checker constructs H=Dih(C4×C4×C7), of order 224, and the 448-vertex canonical double cover. It verifies twisted symmetry, looplessness, connectedness, and that rooted equitable refinement is discrete on all 448 vertices. The witness has |R|=9, |W|=29, |F|=83, |T|=92, and 20,608 double-cover edges. A discrete stable color partition is a deterministic certificate that no nonidentity part-preserving automorphism fixes the root.

## Scope and next step

This is a candidate partial theorem, not a complete classification of the remaining noncyclic-2-primary / pure-negative cases. It is not covered by Agent 21's noncyclic-2-primary theorem (which assumes a nontrivial positive odd eigenspace) or by the cyclic-2-primary theorem (which assumes the rotation 2-part is cyclic). It covers every involution on E for groups whose rotation 2-part has a direct C4 factor and whose C4 factor is fixed pointwise. The next useful extension is to noncyclic 2-groups with no direct C4 factor, or involutions that act nontrivially on the C4 factor. No complete-original-problem count change is claimed; independent review and a scoped novelty check remain outstanding.

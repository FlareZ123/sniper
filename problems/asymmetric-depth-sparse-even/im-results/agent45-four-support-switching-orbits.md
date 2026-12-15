# Four-vertex obstructions and switching-orbit bounds for exact depth

Agent45, 2026-12-15. **Partial theorem, independently unreviewed.** This does not resolve general finite unrounded Q2 or alter Q1's verified status. It strengthens the necessary SRG equality conditions in the dossier, and excludes a whole family without an exponential partial-isomorphism search.

Write $D(G)$ for asymmetric depth, so that $n-D(G)$ is the largest rank (domain size) of a nonidentity partial automorphism. Write $A$ for the adjacency matrix and $\delta(u,v)$ for the number of vertices outside $\{u,v\}$ adjacent to exactly one of $u,v$. In the unrounded equality reduction, $G$ is strongly regular with parameters $(n,k,\mu-1,\mu)$, $a=k-\mu>0$, $k^2=\mu(n-1)$; every pair has $\delta=2a$. Hence $D(G)\le 2a$ by transposing a pair and fixing all compatible outside vertices.

## 1. Exact four-support obstruction

The moved support of a partial automorphism is the union of its moved sources and moved images (not merely the moved sources). First suppose only that all pair discrepancies equal $2a$, with integer $a\ge1$.

**Lemma.** A partial automorphism of rank greater than $n-2a$ with moved support at most four exists if and only if a double transposition of two disjoint pairs, with suitable fixed outside vertices, has rank greater than $n-2a$.

Proof. The moved arcs have components that are directed paths or directed cycles; a fixed outside vertex has constant adjacency on each weak component. A two-vertex moved support cannot improve on the single-transposition bound. For support three the arcs form one component. Sum the three pair discrepancies, obtaining $6a$. An outside vertex contributes either zero or two to that sum. The internal contribution is zero or two (inspect the four possible edge counts on a triple). Thus at least $3a-1\ge2a$ outside vertices must be omitted, preventing strict improvement.

For support four with one weak component, every fixed outside vertex is adjacent to all or none of the four. Every graph on four vertices has an automorphism that is a single or double transposition: up to complement, inspect graphs with at most three edges (empty, one edge, two incident/disjoint edges, triangle, claw, or path). Extend that permutation on the four by all original fixed vertices. It has at least the original rank. A single transposition cannot give strict improvement, so a double must. If there are two components, they are two pairs. If both are single directed arcs, at most two moved sources occur, and at least $2a-2$ of the $n-4$ outside vertices are forbidden by either pair alone; rank is at most $n-2a$. Otherwise one pair is a two-cycle. Edge preservation between its two sources and the other pair's source forces both cross equalities required by the double transposition. Complete both cycles and retain all fixed vertices. This proves the lemma.

For the double $(u\,v)(w\,z)$, cross equalities are $A_{uw}=A_{vz}$, $A_{uz}=A_{vw}$. Put $\epsilon=A_{uw}\mathbin{\mathrm{xor}}A_{uz}$ and $C=\{u,v,w,z\}$. The two outside mismatch sets $X,Y$ for the two pairs each have size $2a-2\epsilon$. Let $t$ count outside vertices with an odd number of neighbours in $C$; then $t=|X\triangle Y|$. The largest rank using these two swaps and no other moved vertices is

$$n-|X\cup Y|=n-2a+2\epsilon-t/2.$$

Consequently strict improvement requires checkerboard cross adjacency ($\epsilon=1$) and $t=0$ or $2$. This is an exact criterion for these swaps.

## 2. Collapse to an exact XOR collision test in the even-a SRG case

Now impose the SRG conditions above and even $a$ (in particular, the integral restricted-spectrum branch $a=s(s-1)$). Over $\mathbf F_2$, the SRG equation gives $A^2+A=\mu J$. For any even-weight vector $c$, $d=Ac$ satisfies $Ad=d$ and $A(c+d)=0$. No vector of weight two belongs to either eigenspace: outside the two coordinates, either eigenvector equation would make those vertices have identical neighbours, contradicting $\delta=2a>0$. Regularity also makes $d$ even-weight.

For a four-set $C$ with characteristic vector $c$ and $t=0$, $d$ is supported on $C$, so $d=0$ or $c$. In the first case all induced degrees are even; in the second all are odd. The triangle-plus-isolate and its complement (claw) are impossible: pair the isolated vertex with a triangle vertex and the other two together. Outside mismatches coincide since $t=0$, but inside discrepancies are respectively two and zero, contradicting uniform discrepancy. Thus $G[C]$ is empty, a 4-cycle, two disjoint edges, or complete. The cycle and matching admit checkerboard pairing and hence rank $n-2a+2$.

If $t=2$, the internal weight of $d$ is even. It cannot be zero (then $d$ is a forbidden weight-two eigenvector) or four (then $c+d$ is). It is two, so both $d$ and $c+d$ are weight-four eigenvectors. Their supports overlap exactly in the two outside odd-neighbour vertices, and both supports have outside parity zero. If neither induces a cycle or matching, the support of $d$ must be complete (all induced degrees odd), while the support of $c+d$ must be empty (all degrees even). Their shared pair makes this impossible. Hence **any** $t=2$ four-set forces a $t=0$ four-set inducing a cycle or matching, not necessarily on the original support.

This proves that an improving partial automorphism on at most four moved vertices exists exactly when some outside-parity-zero four-set induces a cycle or matching. Whenever this happens there is a rank $n-2a+2$ certificate.

**Algorithmic corollary (exact).** Represent each row $r_u$ of $A$ as an integer bitset. Among edges, look for a repeated value $r_u\oplus r_v$; among nonedges, look for a repeated value $(r_u\oplus e_u)\oplus(r_v\oplus e_v)$, where $e_u$ is the unit bit. Distinct pairs with equal values in the same class must be disjoint, since distinct open/closed rows cannot coincide by $\delta>0$. The first collision yields an outside-parity-zero four-set with even induced degrees and containing two edges, hence a cycle. The second yields one with odd induced degrees and containing two nonedges, hence a matching. Conversely, split a parity-zero cycle into two opposite edges, or a parity-zero matching into two disjoint cross nonedges; their signatures coincide. This is $O(n^2)$ bitset XORs and dictionary operations (exact key comparison; bit complexity depends on $n$), rather than enumerating all four-sets. Passing the test is only necessary for full depth equality.

## 3. Switching automorphism obstruction in the regular conference branch

Let $S=J-I-2A$ be the Seidel matrix of the equality SRG. Direct expansion gives

$$S^2=(4a+1)I+(n-2-4a)J.$$

The conference-matrix branch is $n=4a+2$. Since $S\mathbf1=(n-1-2k)\mathbf1$, $n-1=r^2$ for an odd integer $r\ge3$; up to complement $k=r(r-1)/2$, $a=(r^2-1)/4$, $\mu=(r-1)^2/4$. Equivalently, in the integral spectrum sieve this is $(\mu,q)=((s-1)^2,s^2)$ with $r=2s-1$. Both eigenspaces of the symmetric conference matrix have dimension $d=n/2=2a+1$, since its eigenvalues are $\pm r$ and its trace is zero.

Let $C$ be any switching representative of $S$: $S=D_x C D_x$, where $x$ is a sign vector and $D_x$ its diagonal matrix. Regularity means $Cx=\pm r x$. Let $\mathcal H$ be the group of signed permutations $Q$ with $Q^T C Q=C$, modulo $\{\pm I\}$. This is the switching automorphism group, not just the ordinary automorphism group of the chosen graph.

**Theorem.** If the regular graph has $D(G)=2a$, then $|\mathcal H|\le d+1=2a+2$. More quantitatively, if $m=|\mathcal H|>d$, put $L$ equal to the smallest nonnegative integer congruent to $2\bmod4$ that is at least $2\sqrt{d(m-d)/(m-1)}$. Then $D(G)\le d-L/2$. In particular $m>d+1$ forces $D(G)\le2a-2$.

Proof. Write $Qe_i=\epsilon_i e_{\pi(i)}$, and $z_i=x_i\epsilon_i x_{\pi(i)}=x_i(Q^T x)_i$. For $i\ne j$,

$$S_{\pi(i),\pi(j)}=z_i z_j S_{ij}.$$

Thus $\pi$ restricted to either sign class of $z$ is a partial automorphism. A nontrivial projective group element has nonidentity underlying permutation: if the permutation is identity, all signs must agree because every off-diagonal entry is nonzero. Moreover, a sign class of size $>2a$ cannot consist solely of fixed vertices. Otherwise choose a moved vertex $u$; its image $v$ also lies outside that fixed class, and every vertex in the class distinguishes $u,v$ by the displayed identity, impossible. In particular any class larger than $2a$ yields a nonidentity partial automorphism of that rank.

If a nonidentity projective element stabilizes the line of $x$, then $z$ is constant and the graph has a global nonidentity automorphism, so $D(G)=0$. Otherwise the $m$ orbit lines of $x$ are distinct. Their representatives $Q^Tx$ are sign vectors in the same $d$-dimensional eigenspace. Any two regularizations associated with these vectors have the same degree. Switching across their disagreement set $Z$, a vertex outside $Z$ must have had exactly $|Z|/2$ neighbours in $Z$ in order that its degree stay unchanged. Thus $|Z|$ is even (including empty/full sets). It follows that every orbit inner product is congruent to $2\bmod4$, since $n=4a+2$. The same conclusions apply to any pair of orbit lines by orthogonality and the group property.

For $D(G)=2a$, the larger sign class for a nonidentity element cannot exceed $n-2a=d+1$, because it is nonidentity as just proved. Hence any two normalized distinct orbit representatives have inner product of absolute value exactly $2/n=1/d$. Their Gram matrix has rank at most $d$, trace $m$, and squared Frobenius norm $m+m(m-1)/d^2$. Cauchy-Schwarz on the nonzero eigenvalues gives $m^2\le d[m+m(m-1)/d^2]$, which rearranges to $m\le d+1$.

For the quantitative version, with maximum absolute normalized off-diagonal inner product $\eta$, the same rank inequality gives $\eta^2\ge(m-d)/(d(m-1))$. Multiply by $n=2d$ and round up using the congruence, obtaining an element with absolute unnormalized inner product at least $L$. Its larger sign class has size at least $d+L/2>2a$, so its restriction is nonidentity, proving the bound. If a stabilizer exists, depth zero already satisfies this inequality (the rounded $L$ is at most $2d$). When $m>d+1$, the lower bound on the unnormalized inner product exceeds two, hence $L\ge6$.

**Consequences.** A conference graph on $r^2=n-1$ vertices produces a conference matrix of order $n$ by adjoining an isolated vertex in its Seidel normalization. Any ordinary automorphism of that descendant extends to a switching automorphism fixing the new vertex. Thus, if even one descendant of a conference matrix is vertex transitive, $m\ge n-1>d+1$ for $r\ge3$, and **every regularization of that switching class fails exact depth equality**. This includes all Paley square-order descendants (translations act transitively), and all vertex-transitive/Cayley descendants of this order. At $n=50$, $d=25$ and $m\ge49$ give $L\ge10$, hence depth at most 20 instead of the equality target 24. No enumeration of regular switches or full partial automorphisms is required.

This theorem does not claim that every conference matrix has such a large switching group. In particular it leaves small-group switching classes, and the general $(n,k,\mu-1,\mu)$ branch outside $n=4a+2$, open. For $n\ne4a+2$, a signed permutation preserving $S$ also preserves $S^2$, hence $J$; its signs are constant. The switching group there provides no additional symmetry beyond ordinary automorphisms.

## Reproducibility and status

The companion script constructs regular Paley switches using prime-square finite fields, checks the SRG parameters and exact XOR criterion, and exhibits partial-isomorphism witnesses from translations, including nonparallel sign patterns (no claim of global asymmetry). Its small-support test does not certify full depth. The orbit argument above uses only the elementary Gram rank inequality (also called the Welch bound); independent mathematical review is requested. Existing integral-spectrum sieve, Krein and absolute bounds remain necessary arithmetic checks. The literature on conference matrices and SRGs is not a classification of all depth-equality graphs; for example, Maksimović, *On Some Regular Two-Graphs up to 50 Vertices*, Symmetry 15 (2023), 408, DOI 10.3390/sym15020408, records incomplete order-50 classification. Novelty of the depth-specific theorem is provisional.

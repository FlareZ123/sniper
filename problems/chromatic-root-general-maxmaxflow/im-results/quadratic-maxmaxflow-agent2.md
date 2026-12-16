# Quadratic maxmaxflow bound: a forest-cancellation refinement

Agent 2, 2026-12-10. Companion strengthening of the complete finite-function proof in [marked-cut-tree-agent2.md](marked-cut-tree-agent2.md), exact original blob cdd6697091450d940420ea95d2396a1404cab066. This is the same BHSW 6.2 / Jackson–Sokal 1.1 problem, not another original count. The refinement is for chromatic polynomials; the frozen original proof also handles arbitrary bounded complex weights. Independent review requested.

**Theorem.** For every finite loopless undirected multigraph G with maxmaxflow k>=1, P_G(q)!=0 whenever |q|>=10^6 k^2. The case k=0 is edgeless. In particular the universal radius in the unrestricted maxmaxflow conjecture can be taken quadratic (up to centering at 1). The stronger linear-growth assertion is not settled.

We use the same marked cut-tree framework as the original manuscript, and give the modified invariant and all improved estimates here.

## 1. Induction, median, and root edges

Put Q=|q|>=10^6 k^2 and M=2k. For an exact equality pattern pi of a set W of marked vertices in H, let a_H,W(pi)=P_H,pi(q)/P_H(q), where the numerator is the restricted coloring polynomial. Prove simultaneously for all graphs with Lambda<=k, by vertex count:
  P_H(q)!=0;   ||a_H,W||_1 <= K_m, m=|W|<=M,
where K_0=1 and for m>=1,
  K_m=exp((m-1)/(40k)+m(m-1)/(80k^2)).
In particular 1<=K_m<=exp(0.1)<2. Base graphs of at most one vertex are immediate.

As in the original proof choose a Gomory–Hu tree on H. For nonvanishing alone choose any center o; for m>=2 marks choose a median minimizing total distance to marks. Its components after deletion have vertex sets U_i, each with at most k crossing edges; their interaction multigraph has degree <=k, and the number of marks m_i in each is <=m/2<=k. Thus the set B_i union W_i of its internal crossing-edge endpoints and marks has at most M vertices, and the induction bound applies to each smaller H_i=H[U_i]. Denote the full boundary distribution on that set by a_i, with norm <2. We fix o's color to 1, introducing the usual overall factor q; color-symmetric marked counts may also be computed in this way.

The important modification is to impose all proper-color constraints on edges incident to o before expanding inter-piece edges. For a fixed local pattern pi_i with ell_i classes, let b_i(pi_i)<=k be the number of distinct classes containing neighbors of o. Uniform injective label assignments satisfy the root-edge constraints with fraction 1-b_i(pi_i)/q, since each named color occurs at most once among the classes. The local normalized factor
  zeta_i = sum_pi a_i(pi)(1-b_i(pi)/q)
satisfies |zeta_i-1|<=2k/Q, hence is nonzero. We divide by zeta_i and use the independent root-avoiding piece sums thereafter. This is a rational identity at complex q, obtained by counting sufficiently large integer q; no division by a potentially zero individual pattern weight occurs. In each piece, the rational contribution of a prescribed label event is its count of injective label assignments respecting the forbidden color 1, divided by (q)_ell_i, multiplied by a_i(pi_i)/zeta_i. Here (q)_ell is a falling factorial. Root edges are never included among the subsequently selected equalities.

## 2. Two elementary counting bounds

First, for every loopless graph J with n vertices and e edges,
  |P_J(q)| <= Q^n (1+1/Q)^e.
This also holds for a graph with a loop, whose polynomial vanishes. Induct on e using P_J=P_{J-f}-P_{J/f} for a nonloop edge f; the two bounds are Q^n(1+1/Q)^(e-1) and Q^(n-1)(1+1/Q)^(e-1). Parallel edges may be retained and loops handled as above. If one vertex color is fixed, divide by q by symmetry.

Second, for an edge-ordered connected multigraph on a given vertex set, the absolute value of the alternating sum (-1)^|F| over its connected spanning edge subsets F is at most the number of spanning trees. Indeed assign each F its greedy minimum spanning tree T in the fixed strict order. For fixed T the allowed extra edges are exactly those later than every edge on their T-path: Kruskal's algorithm rejects precisely such edges when all T-edges are present. Thus the preimage is all T union S for S a subset of a fixed set of extras. Its alternating sum has modulus <=1. Taking products over components yields the analogous bound by spanning forests for the sum over edge subsets inducing any fixed vertex partition by connectivity. This argument also applies with parallel edges as distinct elements.

## 3. Forest bound for each interaction polymer

Expand the factors 1-indicator(equal) for the crossing edges **between pieces only**. A nontrivial selected connected component S in the piece interaction graph has size s>=2; no singleton polymer is needed, since root edges are already imposed. Define its activity w(S) by summing the selected connected edge sets with their alternating signs and the corresponding label-event expectations under the independent normalized root-avoiding pieces. The gas Xi(U) is the sum of products of w(S) over disjoint supports in U. Exactly as in the original proof,
  P_H(q) = q (prod_i P_H_i(q) zeta_i) Xi(I).

For fixed local boundary patterns on S, each inter-piece crossing edge connects two distinct-piece label variables; keep parallel edges distinct. Group selected edge sets by the equality partition of all these label variables. This partition determines whether the projection to the pieces is connected: a class induces connectivity among exactly the piece indices it meets, and the union of those connections is the projection connectivity. Any spanning forest of the equality classes retains it. The alternating sum bound in section 2 therefore allows us to replace the sum over connected selected edge sets by the sum over their equality-class spanning forests, taking absolute values. A forest with r edges identifies exactly r pairs of previously distinct classes, leaving L-r free label variables where L=sum ell_i; the fixed root variable is separate from all these identifications.

Within-piece injectivity and the forbidden root color are imposed as inequalities, at most (b+k)s edges, b=binom(M,2). After quotienting by the selected equality partition, a loop gives zero; otherwise the label assignment polynomial is the chromatic polynomial of the quotient inequality graph divided by q (the root color fixed). By section 2 its modulus is <=Q^(L-r) exp((b+k)s/Q). The falling-factorial denominator has modulus >=Q^L(1-M/Q)^L, with reciprocal excess <=exp(2M^2 s/Q). Also prod_i |zeta_i|^(-1)<=exp(4ks/Q). Sum over the local pi_i using prod_i ||a_i||<=K_M^s. Since b<=2k^2, 2M^2=8k^2, and Q>=10^6 k^2,
  K_M exp((b+2M^2+5k)/Q) <= exp(0.1+15k^2/Q)<2.
Thus the contribution associated with a forest of r edges is bounded by 2^s Q^(-r) after summing the local patterns. More precisely, for each fixed pattern the forest edge set is a subset of the actual crossing multigraph edges; the following overcount of those subsets does not depend on pi_i, so the K_M^s factor is valid even though the possible label forests depend on pi_i.

We also need the vector w^W(S) recording the exact equality pattern of the original marks contained in S together with the fixed root (whether or not root is globally marked). It is defined by the same selected-edge sum, imposing these exact pattern restrictions. After the forest identifications, any further compatible marked pattern identifies t previously distinct classes among at most M+1 classes (including the fixed root); it adds at most b'=binom(M+1,2)<=3k^2 inequality edges. There are at most binom(b',t) such patterns of rank t: choose a canonical spanning forest with t edges encoding the partition of these at most M+1 classes. The rank decreases the number of free classes by exactly t, even if a class is merged with the fixed root, since the total count includes the fixed class before subtracting one. The quotient inequality graph bound gives an additional factor exp(b'/Q)Q^(-t). Summing over t costs at most exp(2b'/Q)<2. For the alternating-sum grouping, the additional prescribed pattern constraints depend only on the equality partition, not on the selected edge set; hence cancellation remains valid separately in each vector entry. We obtain the uniform envelope for both scalar and vector weights:
  |w(S)|, ||w^W(S)||_1 <= p(S),
  p(S)=2^(s+1) sum_{F subset E_inter(S), proj(F) connected spanning S} Q^(-|F|).
Here we have overcounted label spanning forests by *all* actual inter-piece subsets whose projections connect S. This upper bound is independent of the boundary patterns and of the marks. There are no singleton supports.

## 4. Rooted sum without squaring the degree

For each connected projected edge set F spanning S, choose a spanning tree of the projection using actual (distinguished) inter-piece edges of F. Overcount by all such trees and then all optional edges in E_inter(S) outside that tree. For a fixed site i, the number of rooted ordered trees of size s embedded in the interaction multigraph with root i, actual edge choices included, is at most (4k)^(s-1): the depth-first walk gives at most 4^(s-1) plane-tree shapes, and each extension has at most k edge choices. This counts all rooted spanning trees over all supports S containing i, even if a site-repeated embedding is also counted. The extra-edge sum for each tree is <=(1+1/Q)^(ks)<=2^s. Hence for s>=2,
  sum_{S containing i, |S|=s} 2^(s-1) p(S)
    <= 2^(2s) (4k/Q)^(s-1) 2^s
     = 8 (32k/Q)^(s-1).
Let x=32k/Q and delta=8x/(1-x)<=512k/Q<1/2. Then
  sum_{S containing i} 2^(|S|-1) p(S) <= delta.
The standard deletion-ratio induction from section 4 of the original proof, applied to this envelope, proves Xi(U)!=0 and |Xi(U)/Xi(U-i)-1|<=delta for all U and i in U. In particular |Xi(I-J)/Xi(I)|<=(1-delta)^(-|J|). This closes the nonvanishing part of the induction. The factor k rather than k^2 in delta is important: the edge choices of the projected tree already count the supports, so they must not be multiplied by an independent connected-support count.

## 5. Free active piece vectors and joining patterns

Assume m>=2 and use the median center. Let A={i:m_i>0}, a=|A|. For a free active piece (no selected inter-piece edge incident), denote its normalized root-avoiding marked pattern vector on W_i union {o} by mu_i. Its norm is close to K_m_i, not K_M. To see this, fix a full local pattern pi_i. In the unnormalized root-avoiding assignment count, the fraction having no mark equal to root is 1-|B_label union W_label|/q, where B_label denotes the forbidden classes and W_label the marked classes. The fraction having root equal to any specified marked class not forbidden is 1/q, and zero if forbidden. Comparing this vector with the deterministic same mark pattern and root-distinct, its l1 difference is <=(b_i+2ell_W)/Q<=3k/Q (ell_W<=m_i<=k). Multiply by ||a_i||<=2 to get <=6k/Q. The latter deterministic-vector mixture is the ordinary mark marginal, embedded with root distinct, of norm <=K_m_i by induction. Normalization by zeta_i changes the difference to at most
  (6k/Q + |zeta_i-1| K_m_i)/|zeta_i| <= 20k/Q.
Thus ||mu_i||<=K_m_i exp(20k/Q).

To combine multiple independent groups of pieces, each group supplies a vector of exact patterns on its own marks together with the fixed root. Their entries are invariant under permutations of colors fixing 1, so for a given group pattern with ell_j nonroot classes, those classes have uniform injective labels among the q-1 colors different from 1. The statement extends by linearity and rational identity to all complex vectors computed by the signed selected-edge sums; there is no division by the group pattern entry. The root classes in all groups are automatically one global root class. For fixed group patterns set L=sum ell_j<=M and C'=sum_{j<l} ell_j ell_l. A compatible global pattern with t new identifications among nonroot label variables has coefficient
  (q-1)_(L-t) / prod_j (q-1)_ell_j.
There are at most binom(C',t) such patterns, by choosing a canonical spanning forest within each block, with edges joining different groups (each compatible block contains at most one nonroot class per group). The no-merge coefficient has modulus <=exp(2C'/Q): writing the numerator as successive falling-factorial factors, its ratio to the denominator is a product of 1-L_prev/(q-1-j), one per new class, and |q-1-j|>=Q/2. The ratio of the rank-t coefficient to this nonzero no-merge coefficient is at most (2/Q)^t. The sum of coefficient moduli is therefore <=exp(4C'/Q). This bounds the l1 operator norm of joining all group patterns, times the product of their individual l1 norms. If o was not originally marked, marginalize it afterwards, which cannot increase the norm.

Define the original groups of marks as the nonempty W_i and, if o is marked, the singleton {o}. Write g for their number and C=sum_{u<v} m_u m_v for their cross-pair count (include size 1 of the root singleton in this notation). There are g>=2 by the median property, and a<=g<=2(g-1). In any assembly of touched polymers and free active pieces, the groups are unions of the original groups, so C'<=C. The joining bound exp(4C/Q) is valid uniformly over every assembly.

## 6. Closing the induction with the quadratic margin

As in the original proof, classify every selected inter-piece edge set by its disjoint family F of nontrivial selected components meeting A. Let J=A union union_{S in F} S. The other unmarked polymers sum to Xi(I-J) since they have disjoint pieces and the root color is fixed. The group pattern vectors for the pieces of J consist of w^W(S) for each touched polymer and mu_i for each free active piece; their joint vector is obtained by the exact joining operator in section 5. All sums factor in this way at large integer q and hence rationally, including signed sums and the normalizations. In particular, output pattern constraints do not couple the unmarked polymers to J.

Let P=prod_{i in A} K_m_i>=1. For each assembly the product of free-piece norm bounds is <=P exp(20ka/Q), and touched polymer vectors have norm <=p(S). The joining operator costs <=exp(4C/Q). Dividing by Xi(I), the remaining scalar ratio costs <=(1-delta)^(-a) prod_{S in F} 2^|S|, since |J|<=a+sum |S| and delta<1/2. Every touched support meets A, so the family is injectively encoded by assigning each support its least-indexed active representative; disjoint supports give distinct representatives. Dropping restrictions, the sum of prod_{S in F} 2^|S| p(S) over all these families (empty included) is <=(1+2delta)^a by section 4. Combining,
  ||a_H,W|| <= P exp(20ka/Q+4C/Q) (1-delta)^(-a) (1+2delta)^a
             <= P exp((2068ka+4C)/Q),
using -log(1-delta)<=2delta, log(1+2delta)<=2delta and delta<=512k/Q.

Finally, the invariant has exact log-margin
  log(K_m/P) = (g-1)/(40k) + C/(40k^2).
Indeed sum of group sizes is m, and m(m-1)-sum m_u(m_u-1)=2C; the singleton factor K_1=1. Because a<=2(g-1) and Q>=10^6 k^2,
  (2068ka+4C)/Q <= 4136(g-1)/(10^6 k) + 4C/(10^6 k^2)
                 <= (g-1)/(40k) + C/(40k^2).
This proves ||a_H,W||<=K_m. The m<=1 cases have exactly norm 1 once nonvanishing is proved. All induction hypotheses refer only to smaller induced graphs, with the same fixed k and Q. The choice of median is allowed to depend on W because the inductive statement holds for every W. Thus the simultaneous induction is complete, proving the quadratic root bound.

## Scope and independent review

This strengthening relies only on the original cut-tree and rational-pattern setup, the two elementary cancellation/counting bounds in section 2, and the explicit envelope above. It is not a linear bound and does not handle arbitrary complex v_e in its quadratic form (the original finite-function proof handles such v_e). The published source question is the exact finite-bound assertion in BHSW 6.2 / Jackson–Sokal 1.1, already addressed by the frozen original candidate; this is a quantitative improvement, not another original solution.

Key independent checks: projected connectivity is determined by the label equality partition and hence survives the spanning-forest cancellation; root edges are absorbed before that cancellation; marked group joining includes the fixed root class and is a rational linear map with no division by zero pattern entries; the rooted count uses actual edge choices once; the invariant's linear-plus-quadratic log-margin is exactly sufficient for the two sources of error. All constants are deliberately coarse. No formalization of the full analytic theorem is claimed.

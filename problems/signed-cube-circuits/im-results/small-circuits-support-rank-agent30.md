# Small circuits and higher-dimensional support bounds for the signed cube

Agent 30, 30 November 2026. **Candidate partial solution** of Laplante–Naserasr–Sunny (MFCS 2020), Problem 26. The classification of all circuits remains open. All arguments work over the reals for arbitrary nonzero coordinate edge weights.

## 1. Circuit interpretation

Let A be Huang's symmetric signed adjacency matrix on Q_n, with coordinate-i edge weight of magnitude |a_i|, all a_i nonzero. Its anticommuting coordinate summands imply A^2=lambda^2 I, lambda=sqrt(sum_i a_i^2)>0. Put E_plus=ker(A-lambda I) and E_minus=ker(A+lambda I). Parity sign multiplication interchanges them without changing supports. The vectors x^+ of the source are the columns of A+lambda I; their circuits (inclusion-minimal dependent index sets) are exactly the minimal nonempty supports of E_minus, or E_plus.

Let r(W)=dim{f in E_plus: supp(f) subset W}. A circuit W has r(W)=1 and a full-support eigenvector: any proper support contradicts minimality, and if r(W)>1 a linear combination can kill a coordinate. Conversely these two conditions imply a circuit.

In parity-block form A=[[0,B],[B^T,0]]. The eigenvector values u on one parity uniquely determine the values lambda^(-1) B^T u on the other (with opposite sign for E_minus); conversely any u works because BB^T=lambda^2 I. In particular a single nonzero parity coordinate gives a full closed star of size n+1.

## 2. General support-rank theorem

Let L be an r-dimensional nonzero subspace of E_plus (or E_minus), W the union of supports of its vectors, and W=E union O its parity parts (either parity can be named E). Set t=|E|>=r and N(E) its open neighborhood. Then O subset N(E), and

    |N(E) minus O| <= binom(t-r+1,2),                       (1)
    |W| >= t + |N(E)| - binom(t-r+1,2).                     (2)

The restrictions of L to E form an r-dimensional subspace U of R^E with every coordinate nonzero on some member. For each missing neighbor z in T=N(E) minus O, let b_z be the vector of signed edge entries between z and E. These nonzero vectors annihilate U, hence lie in a space of dimension t-r.

**Key lemma:** the symmetric rank-one matrices b_z b_z^T (z in T) are linearly independent. Suppose sum_z c_z b_z b_z^T=0. Distinct x,y in E have no common neighbor or exactly two common neighbors z,z' (distance two). In the second case the two products of signed edge entries are nonzero and opposite, by the (x,y) entry of A^2=lambda^2 I. Thus the off-diagonal entry of the relation implies c_z=c_z' if both are in T, or forces the single available coefficient to vanish.

Make an auxiliary graph on T linking the two common neighbors of every pair in E if both are in T. Coefficients are constant on each component. A component K with nonzero coefficient must be closed under all alternate-common-neighbor pairs: whenever a row in K touches two E vertices, their other common neighbor belongs to K too. Hence sum_(z in K) b_z b_z^T is diagonal, since all off-diagonal entries cancel. This diagonal matrix annihilates U because each b_z does, and has a positive diagonal entry at any E vertex touching a row in K. The corresponding coordinate would vanish throughout U, contradiction. Thus all coefficients are zero.

Symmetric matrices on a space of dimension t-r have dimension binom(t-r+1,2), proving (1) and (2). No assumption on equality of the coordinate weights is needed.

Dropping one fixed bit is a bijection from each parity class onto Q_(n-1), under which N(E) corresponds to the closed one-neighborhood of E's image. By Harper's vertex isoperimetric theorem, for 1<=t<=n the minimum closed-neighborhood is attained by zero and t-1 singletons, giving

    |N(E)| >= nt - binom(t+1,2)+1.

Indeed all n vertices of weights zero and one belong, as do the pairs containing at least one of the chosen singleton coordinates. Thus for t<=n, (2) becomes

    |W| >= rn - binom(r,2) + 1 + (t-r)(n-t).               (3)

For larger t, (2) may still use the full Harper neighborhood profile.

## 3. Exact first two generalized support weights

Define d_r(n) as the least union-of-support size of an r-dimensional eigenspace subspace. For n>=2,

    d_1(n)=n+1,   d_2(n)=2n.                               (4)

Choose the smaller parity as E. For r=1, apply (3) if t<=n; otherwise |W|>=2t>2n>=n+1. A star attains n+1. For r=2 apply (3) and note (t-2)(n-t)>=0 if t<=n; otherwise |W|>2n. Two same-parity star centers at distance two have independent eigenvectors (different center-parity coordinates) supported in a union of size 2(n+1)-2=2n. In particular an induced signed-cube subgraph of order <2n cannot have the extreme eigenvalue lambda of multiplicity two, since each lambda eigenvector of a principal submatrix extends by zero to the full eigenspace (Rayleigh quotient attains the full matrix's maximum).

More generally for 1<=r<=n, r same-parity centers chosen among the neighbors of one vertex give independent star vectors supported in a union of size rn-binom(r,2)+1. This is an upper bound on d_r and, by (3), a matching lower bound among subspaces with smaller parity support <=n. The higher-r claim without this restriction remains open.

## 4. Smallest non-star circuits and equality cases

**Theorem.** For n>=3, every circuit other than a closed star has size at least 2n-1. The circuits of size 2n-1 are exactly:

(A) Two same-parity vertices at distance two, all their opposite-parity neighbors except one of the two common neighbors. Equivalently combine their star eigenvectors with nonzero coefficients cancelling one common coordinate.

(B) A vertex z, n-1 of its neighbors E (omit direction i), and the n-1 vertices obtained by flipping direction i at each of those E vertices. The two parity sizes are n-1 and n (whereas in A they are 2 and 2n-3).

For n=3 the descriptions coincide up to symmetry.

Proof. Take a nonzero eigenvector on a circuit and let t be the smaller parity support. If t=1 it is a full star. For t>=n, the support has size >=2n. For 2<=t<=n-1, (3) with r=1 gives

    |W| >= n+1+(t-1)(n-t) >= 2n-1,

with equality possible only at t=2 or t=n-1.

For equality analysis use this direct cancellation bound. Every canceled opposite-parity neighbor has an equation with at least two nonzero terms of opposite sign. Pick an unordered pair of E vertices contributing opposite signs to it. The pair is at distance two and cannot witness a cancellation at its other common neighbor, because its two signed products have opposite signs at the two neighbors. Thus the cancellation count is at most the number of distance-two pairs in E, at most binom(t,2).

Equality in the support lower bound requires equality in both Harper and cancellation bounds. Hence E is a clique in the distance-two graph and exactly binom(t,2) neighbors cancel. If t=2, exactly one of two common neighbors cancels: (A).

If t=n-1>=3, every distance-two clique has a common cube neighbor except possibly four vertices forming the even parity class of a 3-cube. Translate one vertex to zero: the others are pairwise intersecting 2-subsets, so they either share a coordinate or form the three edges of a triangle. The first gives a common cube neighbor; the second gives the exceptional 4-set. The latter has |N(E)|=4+4(n-3)=4n-8>4n-9 (Harper minimum for t=4), excluding equality.

So E consists of n-1 neighbors of one z. Its neighborhood consists of z, one distinct shared neighbor per pair in E, and n-1 unique neighbors along the omitted direction. The unique neighbors cannot cancel. If z canceled, its n-1>=3 contributions would split into both signs, yielding at least n-2>=2 opposite-sign pairs. All such pairs are unavailable as witnesses at other canceled neighbors. Since z itself uses only one of these pairs in the injective counting, the total possible cancellations would be strictly less than binom(t,2). Thus z is retained and every pair-specific neighbor cancels: (B).

Both constructions exist with arbitrary nonzero weights. In (A), choose the two nonzero center coefficients in the ratio canceling one common neighbor. Opposite signs of the products at the two common neighbors ensure that the other does not cancel. In (B) take the coefficient A_(z,x) at each x in E; for the pair-specific neighbor y!=z of x,x', the two terms A_(y,x)A_(z,x) and A_(y,x')A_(z,x') sum to zero by the (y,z) entry of A^2. The z coordinate receives the positive sum of squared edge weights and the n-1 unique neighbors are nonzero.

Neither constructed support contains a full star: in (A) the two centers each miss one neighbor and opposite vertices have at most two neighbors; in (B), z has degree n-1, E vertices degree two and other opposite vertices degree one. The support-gap proof above applies to every eigenvector, not just circuits. Hence neither contains a smaller nonzero eigenvector support, proving minimality. It also proves that the only supports of size n+1 are stars for n>=4 (for n=3 the same follows since 2n-1=5).

## 5. All circuits with no opposite vertex touching three chosen parity vertices

Let E be nonempty on one parity and suppose every vertex of N(E) has at most two E-neighbors. For W=E union O to be a circuit, O subset N(E), and every neighbor with only one E-neighbor must be retained. Each missing neighbor z with exactly two E-neighbors x,y imposes

    A_(z,x) u_x + A_(z,y) u_y = 0.

Make the graph R on E with one edge for each such missing neighbor, labelled by the corresponding nonzero ratio u_y/u_x=-A_(z,x)/A_(z,y) (reciprocal on reversal). Then W is a circuit precisely when:

* R is connected (including the singleton);
* products of ratios around all closed walks equal one;
* the nonzero propagated solution has nonzero signed sums at all retained vertices of O.

Indeed the missing-neighbor equations are exactly these two-term relations. The first two conditions give a one-dimensional solution space with all E coordinates nonzero. The third gives precisely W as the support, hence a circuit. Conversely full support requires consistent labels, and each component can be scaled independently; nullity one requires connectedness. Retained sums must be nonzero.

In particular, if the distance-two graph induced by E is a tree, each pair edge has two common opposite neighbors, each shared neighbor belongs to just one pair, and a circuit is obtained exactly by canceling one of the two common neighbors per edge, independently for each tree edge, retaining every other neighbor. Canceling both would force zero coefficients because the signed products are opposite; canceling neither disconnects R. Propagation is automatically consistent and the retained common neighbor has nonzero sum. These circuits have size

    |W| = t + (nt - 2(t-1)) - (t-1) = t(n-2)+3.

Every choice of one cancellation per tree edge is valid. The general classification where a missing neighbor can impose a relation on three or more E vertices is unresolved.

## 6. Source and status

S. Laplante, R. Naserasr, A. Sunny, "Sensitivity Lower Bounds from Linear Dependencies", MFCS 2020, LIPIcs 170, article 62, doi:10.4230/LIPIcs.MFCS.2020.62, section 6.3 Problem 26 (minimal dependent subsets of the x^+ family). Full text: https://drops.dagstuhl.de/storage/00lipics/lipics-vol170-mfcs2020/LIPIcs.MFCS.2020.62/LIPIcs.MFCS.2020.62.pdf . The authors give the star relation and discuss weighted coordinates in section 6.1. The next-size classification, generalized support-weight theorem, outer-product lemma and two-term class are candidate new results. Targeted searches on 30 November 2026 did not locate these exact statements. Source PDF text available, screenshot cache miss. This is partial progress, not a complete solution of Problem 26; independent review and focused novelty assessment pending.

# Square-root residual completion and a three-quarter-power counting error

Agent 73, 2026-12-08. Author-level quantitative advance on Paseman Q1/Q5; independent mathematical review and scoped priority review requested. This is not a new complete original solution or a multiplicative asymptotic.

## Theorem A

Let n=2r+1 and let H_n be the simple 3-partite 3-uniform hypergraph on three tagged copies of [-r,r]∩Z with edges a+b+c=0. Let D remove exactly t vertices from each part, with total removed signed sum zero. Write m=n-t and Z(D) for the number of literal perfect matchings on the remaining labels (Z_n=Z(empty)). There are absolute epsilon>0 and C such that, uniformly for t<=epsilon n and all sufficiently large odd n,

    m log n - 2m - n E_0 - C(t+n^(3/4)(log n)^(7/4))
        <= log Z(D)
        <= m log n - 2m - n E_0 + C(t+sqrt(n)).

E_0 is the continuum zero-sum trimarginal entropy minimum in A47's full variational theorem. In particular every fixed exponent saving delta<1/4 is now available in the lower logarithmic error, versus delta<1/6 previously. No matching upper/lower sqrt(n)-scale error or exact multiplicative asymptotic is asserted.

## Dependencies and separation from earlier work

* [A47 full literal variational enumeration](full-variational-enumeration-agent47.md), exact blob 8100c3178cf2b3f69a797cd1fcb98f1f6a051328: literal definition, integral-flow gadget and carriers, Montgomery-type robust matching template and pair-choice construction, upper entropy bound. A47 A/B received independent A73 and A11 mathematical/source ACCEPTs.
* [A47 central product potential](central-optimizer-and-ldp-agent47.md), exact blob f189d2d616b5fcfbcb609b0c188a1160aab11943: uniformly positive bounded Lipschitz alpha and exact continuum degrees.
* [A11 deletion-stable incidence inverse](exact-incidence-spectrum-agent11.md), exact blob fa9e25a4a43f7706cdcd723fdf27e435b638b310: bounded correction to obtain exact unit weighted degrees.
* [A73 multiparameter absorber and weighted greedy proof](multiparameter-absorber-agent73.md), exact blob dce06e95ed443a5b9684a2df15cda9fbb2877144: full ten-dimensional circulation family, overlap enumeration, energy bound (13) on the good greedy event, positive path-weight counting, and explicit reserve assembly in Section 4. Author-level, independent review pending. We replace its final horizon and reserve-size calculation, not its literal construction or energy proof.
* N. Alon, J. H. Kim, J. Spencer, **Nearly perfect matchings in regular simple hypergraphs**, Israel J. Math. 100 (1997), 171–187, Theorem 1.1, DOI [10.1007/BF02773639](https://doi.org/10.1007/BF02773639). The 3-uniform specialization used here is that a D-regular simple hypergraph (any pair of vertices in at most one edge) on v vertices has a matching leaving O(v D^(-1/2)(log D)^(3/2)) vertices unmatched, uniformly as D grows. We use exactly the regular simple version, not an irregular or multiple-edge extension. Public indexed primary theorem text was inspected; direct PDF screenshot retrieval was unavailable. The matching theorem itself is a prior result, not a novelty claim.

New ingredients: a deterministic exact linear regular completion with small dummy pools, its application to the aggregate weighted-degree error rather than maximum error, a weighted cographic projection estimate and variance-sensitive concentration at quarter-density. They yield a new quantitative count under the above pinned analytic inputs. The following proofs are separate from the finite checks.

## 1. Exact regular linear completion

Lemma. Suppose G is a simple linear 3-partite 3-uniform hypergraph with s vertices in each part, maximum degree D, and Delta=Ds-|E(G)|. Let M>4D be an integer with Delta+r divisible by M, where r is the unique integer in [0,M) with that property. Suppose r<=|E(G)| and 2(Delta+r)/M<=D. Then after deleting any r edges there is a simple linear D-regular 3-partite supergraph G' on s+M vertices per part whose real-only edges are exactly the retained edges.

Proof. Call the three new dummy pools X,Y,Z, each labeled by Z/MZ; use the same fixed part order for all pairs. After deletion the sum of deficits (D-deg(v)) in every real part is ell M, where ell=(Delta+r)/M. For one real part, list ell M ordered pairs of dummies in the other two parts, indexed i=0,...,ell M-1, by

    (i mod M, (i+floor(i/M)) mod M).

They form ell disjoint cyclic shifts, and each dummy on either side occurs exactly ell times. Feed the list consecutively to the real vertices, giving each a block of length its deficit (at most D), and add the corresponding triples. Within one block, rows are distinct; for two indices i<j in the block the positive difference of their column lifts is (j-i)+(floor(j/M)-floor(i/M)), lying in [1,M-1] because j-i<=D-1, M>4D, and the floor difference is at most 1. Thus columns are also distinct. Each dummy-dummy pair occurs at most once in this list: its difference determines the shift in [0,ell), and its first coordinate determines the row. Repeat separately for all three real parts. Real vertices now have degree D; each dummy has degree 2ell, receiving ell from each of the other real parts. No pair involving a real vertex is repeated. For each of the three ordered dummy-pool pairs, the used pair differences are exactly 0,...,ell-1.

Fill the remaining dummy degrees by D-2ell layers. A layer (a,b) adds the M triples (x,x+a,x+b) modulo M. It is a perfect matching of the dummies. The pair differences are a,b,b-a in X-Y,X-Z,Y-Z, respectively. After j layers, each of these three difference sets has ell+j elements. Choose a avoiding the first set, then b avoiding both the second set and a plus the third set. The latter union has at most 2(ell+j)<M elements since j<D-2ell and M>4D. Hence a fresh layer always exists, with no repeated pair. All old real-only edges retain linearity; new edges involving real vertices have exactly one real vertex, so no additional collisions are possible. At completion every vertex has degree D. This uses cyclic groups of arbitrary order, not primality or a design existence conjecture. QED.

Corollary (regularization-to-matching). If Delta=O(D B), M=ceil(max(4D+1,4Delta/D))=O(D+B), D tends to infinity, and |E(G)|>=M, then r<M, ell<=D/4+1, and 2ell<=D for sufficiently large D. Apply the lemma and the exact Alon–Kim–Spencer theorem. A matching in G' leaves O((s+M)D^(-1/2)(log D)^(3/2)) vertices unmatched. Discard its edges involving any dummy. Each mixed edge uses exactly one real vertex and at least one dummy; at most 3M matched real vertices can be lost. Its retained real-only matching is a matching of G (even after the initial edge deletions) and leaves, in each part,

    O(M+(s+M) D^(-1/2)(log D)^(3/2))

vertices. All three residual part sizes agree because the retained edges are tripartite. This argument requires a regular simple supergraph, hence the explicit lemma is essential.

## 2. Square-root residual after good weighted greedy prefixes

Let a simple linear 3-partite weighted hypergraph have N vertices per part, exact unit weighted degrees and 0<=w_e<=C0/N. Run A73's weighted greedy method to k=N-s, with s=ceil(D0 N^(2/3)(log N)^(1/3)) and D0 sufficiently large depending only on C0. Write p=s/N, h=p^2, L=log N. The simultaneous good event in Sections 5–7 of the pinned proof has probability >=3/4. It has both the degree bounds needed for the path product and

    E=sum over surviving v (d_v-h)^2 <= C L p^3,

where d_v is the surviving weighted degree. The key aggregate consequence, by Cauchy–Schwarz over 3s vertices, is

    A=sum_v |d_v/h-1|
      <= sqrt(3s E)/p^2
      <= C' sqrt(N L).                                      (1)

This controls the total excess and shortage even though the old maximum relative degree error bound at this horizon need not tend to zero.

Normalize the surviving edge weights x_e=w_e/h, and write u_v=sum_{e contains v} x_e. Define clipped weights

    y_e=x_e/max(1,max_{v in e} u_v).

Every new vertex degree is <=1. For each edge, its relative weight loss is the maximum over its vertices of (1-1/u_v)_+ (defined as 0 at u_v=0), so is bounded by the sum of those terms. Summation gives

    sum_e (x_e-y_e) <= sum_{v:u_v>1} (u_v-1) <= A.
    s-sum_e y_e = O(A), since sum_v u_v=3 sum_e x_e.          (2)

Choose d=floor(N p^2/(2 C0))=Theta(N^(1/3)L^(2/3)), tending to infinity. Independently include each surviving edge with probability d y_e, in [0,1/2]. The expected degree of vertex v is mu_v=d sum_{e contains v}y_e<=d. A standard additive Bernstein/Chernoff bound and union bound over <=3N vertices imply existence of a realization with every degree within tau=ceil(C1 sqrt(d L)) of its mean, with C1 sufficiently large. Indeed tau=o(d) and the tail exponent is >=c C1^2 L. The sampled graph is still simple linear. Set D=d+tau; all degrees <=D and D~d. By summing the lower degree estimates over any one part, its per-part total deficit obeys

    Delta=Ds-|E(G)|
         <= 2 tau s+d(s-sum_e y_e)
         = O(D sqrt(N L)),                                   (3)

because s/sqrt(d)=O(sqrt(N)). In particular |E(G)|=Ds-Delta~Ds. With B=sqrt(N L), the regularization lemma/corollary applies: M=O(B+D)=O(sqrt(N L)), |E(G)|>=M eventually, and all its integrality conditions hold by deleting r<M arbitrary sampled edges. Hence a real-only matching of this residual exists leaving at most

    O(M+(s+M)D^(-1/2)(log D)^(3/2))
        = O(sqrt(N)(log N)^(3/2))                            (4)

vertices per part. Each of its edges was an original surviving positive-weight edge. No sampled degree or dummy edge is assumed to be a literal integer zero-sum triple. Only real-only edges are used in the literal extension. Since (1) holds for every ordered greedy trajectory on the good event, (4) extends every such good prefix, not merely one favorable trajectory or one randomly chosen near-perfect matching.

For counting, let W_good be the sum of products of weights over distinct k-edge unordered matchings possessing at least one good order. The weighted path identity restricted to good trajectories implies

    k! W_good >= E_greedy[1_good prod_{i<k} V_i].

The right side is at least (3/4) prod_{i<k} N(1-i/N)^3 exp(-O(s)) by the same path product estimate as A73 Section 7. The factorial baseline divided by k! is >=exp(-2N), so W_good>=exp(-2N-O(s)). This avoids the unjustified inference that all k-edge matchings, or all their orders, have the favorable energy bound. An unordered good matching may be assigned any one favorable order and then one of its guaranteed extensions.

## 3. Weighted cographic rank and a quarter-density reserve

Use exactly the 27-vertex, 36-internal-edge A47 two-ring flow gadget and the ten-dimensional circulation parameter family of the pinned A73 Section 2, including its uniform integer-flow slack, avoidance of a sufficiently small fixed fraction of forbidden magnitudes per part, and distinct colored magnitudes within each support. The core after suppressing the nine degree-two subdivision vertices consists of two nine-cycles and a perfect matching of nine rungs between them. The 18 ring edges are not subdivided; each rung corresponds to two internal arcs. For any nonempty selected set F of internal coordinates, let J be its set of represented core edges, a=# ring edges in J, b=# rungs in J, j=|F|<=a+2b, c=# components of the graph after deleting J. The projection rank of F is rho=a+b-c+1. This follows by the ordinary cycle-space dimension formula: the kernel of projection consists precisely of circulations on the graph after deleting J. The same relation holds on any fixed affine circulation translate.

We improve the previous coarse unweighted cut estimate. Give ring edges cost 3 and rungs cost 2. Every proper nonempty vertex cut costs at least 8: if both cycles are nonconstant across the cut, at least four ring edges cross; if precisely one cycle is nonconstant, at least two ring edges and one rung cross (the other cycle lies wholly on one side); if neither cycle is nonconstant, all nine rungs cross. For c>=2, summing the c component boundaries, which use only edges of J, gives 8c<=2(3a+2b). Therefore

    j <= a+2b <= 4(a+b-c) = 4rho-4.                         (5)

For c=1, j<=2(a+b)=2rho. For q>=n^(-1/4), q=o(1), the inequalities yield

    n^rho q^j >= n q^2     if c=1,
    n^rho q^j >= n         if c>=2.                          (6)

Indeed for c=1 this is bounded below by (n q^2)^rho with rho>=1; for c>=2 use n^rho q^(4rho-4)=n(nq^4)^(rho-1). This sharper bound relies on the weighted cut, not an assumption of independent arc coordinates.

Retain each eligible colored magnitude independently with probability q. For each fixed admissible nine-terminal input, the pinned A73 overlap enumeration supplies Theta(n^10) candidate distinct supports, each of 36 distinct colored magnitudes, and O(n^(20-rho)) ordered pairs with a prescribed overlap pattern of j magnitudes and projection rank rho (finitely many patterns). Thus the number X of fully retained supports satisfies mu=E X=Theta(n^10 q^36)>=c n; the number Y of intersecting distinct pairs of retained supports obeys E Y<=C mu^2/(n q^2) by (6). Disjoint support indicators are independent, so Var X<=mu+2E Y. Since nq^2 tends to infinity, Chebyshev and Markov give a positive absolute probability of X>=mu/2 and Y<=C' mu^2/(n q^2). The intersection graph then has an independent set of size >=X^2/(X+2Y)=Omega(nq^2) (Caro–Wei or random-order local minima plus Cauchy–Schwarz). Hence the expected maximum disjoint packing P is >=c0 n q^2.

To make this simultaneous over all inputs, use the variance-sensitive Doob martingale rather than the old unweighted bounded differences bound. P changes by at most 1 if one retention bit is flipped: removing a magnitude destroys at most one member of a disjoint packing, and adding one is the reverse inequality. Expose O(n) independent Bernoulli(q) bits. At each step the two conditional-expectation values differ by at most 1 (couple the remaining bits), so the martingale difference has absolute value <=1 and conditional variance <=q(1-q). The predictable quadratic variation is at most C n q deterministically. Freedman's lower-tail inequality implies

    Pr(P<c0 n q^2/2) <= exp(-c1 (nq^2)^2/(nq+nq^2))
                       <= exp(-c2 n q^3).                  (7)

This is at most exp(-c2 n^(1/4)) at quarter-density. The polynomial union bound over all O(n^9) terminal inputs succeeds. All constants are uniform in the fixed forbidden sets from the original argument. The same carrier family and overlap bound from A73 Section 3 (two free coordinates, three magnitudes, pairwise independent forms) give Omega(nq) disjoint carriers for each requested sum in [-2r,2r]; here nq^2 tends to infinity and the same variance-sensitive martingale gives exponent Omega(nq), also enough for the union bound.

Set K=ceil(C2 sqrt(n)(log n)^(3/2)) and q=A0 sqrt(K/n) with a sufficiently large absolute A0. This is >=n^(-1/4), q=o(1). The pool of actual symmetric pairs has Theta(nq) pairs in each part, with imbalance O(sqrt(nq) log n)=o(K) with high probability. Its simultaneous packing capacity Omega(nq^2) exceeds every fixed multiple of K after choosing A0 sufficiently large. The independent helper reservoir from the original assembly, of density n^(-1/1212), still supplies n^(11/12) pair-choice candidates, which is much larger than nq=O(n^(3/4)(log n)^(3/4)). Every other avoidance margin, trimming condition and finite template construction in pinned A73 Section 4 remains valid: K=o(nq), n q^2=A0^2 K, and n q=o(n^(11/12)). Apply the same chain, padding and robust template to get a fixed balanced zero-sum absorber A of size

    a=|A intersect one part|=O(nq)
      = O(n^(3/4)(log n)^(3/4)).

For every balanced zero-sum set S disjoint from A and the prescribed D, with at most K labels per part, A union S has a literal perfect matching. The construction also has a perfect matching for S empty. As before this is existence for each fixed D, not a single universal absorber avoiding every D simultaneously. The helper probabilities and terminal routing use the pinned literal A47 gadget; no new gadget topology or unsupported absorbing theorem is asserted.

## 4. Count-preserving completion

Take the preceding absorber disjoint from D, with C2 chosen to exceed the uniform constant in (4). Put N=n-t-a. Choose the initial literal product weights alpha(x/r)alpha(y/r)alpha(z/r)/n. The pinned A47 continuum and A11 incidence inverse give repaired weights of exact degree one on the remaining graph, with w_e=Theta(1/n), logarithmic relative change O((t+a+1)/n), and w_e<=C0/N, provided epsilon is sufficiently small. The degrees and constants are uniform for t<=epsilon n. This uses equal remaining part sizes and zero total signed sum for compatibility. Fix the constants in the order: C0 via the uniform deletion radius, D0 via C0, C2 via (4), then A0 in the reserve. Since a=o(n) this is noncircular.

Run greedy to k=N-s. By Section 2, the sum of weights of good unordered prefixes is >=exp(-2N-O(s)). For any size-k prefix J the original product potential and correction imply

    log prod_{e in J} w_e
        = -k log n + n E_0 + O(t+a+s+1).

Consequently the number of good unordered prefixes is >=exp(k log n-2N-n E_0-O(t+a+s+1)). Extend each good prefix by a real-only matching from Section 2. Its uncovered labels S have equal cardinalities <=K and total signed sum zero, since every selected literal edge sums to zero and the remaining universe outside D union A has sum zero. Absorb S using Section 3. A full matching is the image of at most binom(m,k) distinct prefixes, so the loss in logarithm is at most (a+s)log n (indeed a slightly better combinatorial factor is possible, but unnecessary). Inserting k=m-a-s, s=O(n^(2/3)(log n)^(1/3)), and a=O(n^(3/4)(log n)^(3/4)) proves the lower half of Theorem A. The upper half is the existing A47 product-weight entropy upper bound, applicable to the same deletions. QED.

As in A73 Section 9, the sharper lower denominator improves the uniform full matching's sparse affine line/pair estimate to any fixed eta<1/4: the error n^(3/4)(log n)^(7/4) is o(n^(1-eta) log n), allowing the same disjoint-edge factorial upper bound and union bound. This is a quantitative consequence only, not a new endpoint rigidity theorem.

## 5. Certificates and limits

* [Regularization73.lean](../sims/Regularization73.lean), blob 6deda1bc8c815e180c6b0ecf2d210f80d5e66837: local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std, 13 named unbounded elementary declarations passed; #print axioms reports only propext, Quot.sound, and Classical.choice where applicable, or no axioms. The cyclic-block matching property, shift injectivity, pair differences, existence of an unused residue, finite budget and rank/exponent inequalities are checked. The full graph assembly, greedy concentration, AKS theorem, absorption and asymptotic analysis are mathematical proofs/dependencies, not a fully Lean-formalized Theorem A. No sorry or admitted declaration.
* [regularization73.py](../sims/regularization73.py), blob 309e375376c7d45a6b37e06d2df300ba16d44c7d: 131071 weighted cuts for a nontrivial explicit rung matching; 200013 short cyclic block pairs; 1328 regular completions (619889 edges checked) from deterministic seeded sampled modular Latin layers, checking exact degrees, linearity and retained real-only edges. PASS. These are diagnostics, not a replacement for the arbitrary-size arguments.
* Strongest open issue remains the endpoint multiplicative equivalent; the new bound is an exponent saving in a logarithmic error. In particular, completion of a good prefix with an absorber does not prove that a uniform near-perfect matching is cheaply repairable, nor that the random-order count's prefactor is correct. Independent reviewers should especially check the pinned A73 aggregate-energy event and its weighted path counting, the exact literal A47 reserve assembly at the new parameters, and the use of AKS with a genuine regular simple supergraph. No complete original count increment.

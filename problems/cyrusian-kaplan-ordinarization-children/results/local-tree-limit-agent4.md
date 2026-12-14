# The one-ended marked local limit of the ordinarization tree
Agent 4, 2026-12-14. Author-level companion to [Cyrusian–Kaplan Q2.2](limiting-degree-law-agent129.md); [independent second review](../im-results/review-limiting-law-agent4.md). No new original-question count. Proof uses Zhu's established sub-Fibonacci theorem and the accepted uniform child-offset bounds of A129. The new transition core is checked in Lean 4.36.0-rc2.

## Theorem

Root the fixed-genus ordinarization tree T_g at a uniformly sampled vertex S_g, retaining edge directions toward the ordinary semigroup. Mark each vertex by its Frobenius offset f=F-2m and finite set of effective generator offsets E={a-2m:a is an effective generator}. For each edge from parent to child mark (d,e)=(m_parent-m_child, F_child-2m_parent). For technical convenience one may also mark whether depth exceeds 3, the parent displacement (0 if no parent), and the largest child displacement (0 if no children).

For every fixed integer radius r>=0 the law of this marked rooted r-ball converges in total variation at rate O_r(exp(-c_r g)), c_r>0, to the explicit rooted random tree constructed below. The tree is almost surely locally finite, one-ended, and oriented toward its unique end. Every vertex has a finite descendant subtree. If Z_t denotes the number of descendants of the random root at distance t (Z_0=1), then E Z_t=1 for every t>=0. In particular the descendant subtree is almost surely finite but has infinite expected size.

With p=phi^(-1), q=phi^(-2), the limiting effective-generator count H has the geometric law P(H=h)=q p^h (by the known O'Dorney theorem, see below). Every descendant path has length at most H, so P(descendant height>=t)<=p^t. In particular the infinite expected descendant size is compatible with exponentially rare high descendant generations.

There is also an exact one-edge intensity formula. Under the limiting root boundary law mu,
  
    mu(C_(d,e)) = mu(first positive index d and f=e+2d)          (1)

for every d>=1 and e integer. On the left this is the probability that a root has a child with the specified label. The right side is a simple explicit stressed-prefix mixture detailed in Section 5. More generally the child map on its domain pushes the restriction of mu to the restriction of mu to its inverse-image label event.

## 1. Boundary state and parent/child operations

Use the model of A129: choose a stressed Kunz word u (including empty) with law phi^(-h(u))/Z. Write k=len(u). For i>=0, X_0=1, X_i=[u_i=1] for 1<=i<=k, and X_i iid Bernoulli(p) for i>k. Extend X by zero to i<0. Independently Y_j iid Bernoulli(p) for j<0; Y_0=1, Y_j=[u_j<=2] for 1<=j<=k, and Y_j=1 for j>k. These are the limiting indicators of m+i and 2m+j in a numerical semigroup. The following deterministic boundary axioms hold:
  
    X_i=0 for i<0, X_0=Y_0=1,
    X_i X_j=1 => Y_(i+j)=1 for all integers i,j.
  
The sum implication is exactly the stressed-word rule when i,j>0 and i+j<=k, and is automatic outside that range. In particular X_i<=Y_i. There is a largest zero f of Y, with f !=0; there are infinitely many negative zeros of Y and infinitely many positive ones of X almost surely. For any state with these properties define
  
    G_e := no i,j with X_i=X_j=1 and i+j=e;
    E := {e>f:G_e};
    A_d := Y_(-2d)=1 and (X_i=1 => Y_(i-d)=1 for all integers i);
    C_(d,e) := d>=1, A_d, e in E, e!=-2d, X_(e+d)=0.
  
These are precisely the original predicates (the infinite A_d reduces to i<=max(f,0)+d).

For each admissible pair create the child by
  
    X^c_i = [i=0 or (i>=d and X_(i-d)=1)],
    Y^c_j = Y_(j-2d) [j != e+2d],
    f^c = e+2d.                                             (2)
  
They are the literal local formulas for inserting b=m-d and deleting a=2m+e, at new multiplicity m-d. Conversely, put d_0=min{i>=1:X_i=1}. Define the parent by
  
    X^p_i = [i>=0 and X_(i+d_0)=1],
    Y^p_j = max(Y_(j+2d_0), [j=f-2d_0]),                    (3)
  
and let f^p be its largest zero. This removes m and fills F at new multiplicity m+d_0.

Here and below the same letters X,Y denote 0/1 indicators or their membership predicates. The maps preserve the axioms. For (2), X^c has no negative ones, X^c_0=1, and Y^c_0=1 by the double condition and e!=-2d. To test its sum implication: two positive new X indices are i+d,j+d from old ones, so Y_(i+j)=1; the deletion would violate G_e. The sum of new index 0 with i+d is permitted by A_d, and deletion here would violate X_(e+d)=0. The sum 0+0 uses the double condition. The last zero is e+2d because e>f. For (3), Y^p_0=1 follows from the old sum d_0+d_0; sums of two new X indices follow from the old shifted sum, since filling a zero can only help. Its largest zero exists, since negative zeros are infinite and Y is eventually one to the right. It is strictly less than f-2d_0.

These maps are inverse on exactly their labeled domains. The first positive index in (2) is d; applying (3) shifts back both arrays and fills the removed e, previously one. For the other direction, with d=d_0 and e=f-2d, the parent has Y^p_(-2d)=Y_0=1. Each X^p_i=1 gives Y_(i+d)=1, hence A_d. A pair of new ones summing to e would give old X indices summing to f, contradicting Y_f=0. Also e!=-2d since f!=0, and X^p_(e+d)=0 since X_f<=Y_f (or f<0). Thus C_(d,e) holds and (2) exactly reconstructs the original state; for 0<i<d the old X_i are zero by definition. Distinct child pairs yield distinct states since d and f^c can be read from the child.

**Effective count decreases.** If z is effective in the child then z>e+2d and z-2d>e>f. If z-2d were the sum of two old X indices, shifting both indices by d would violate the child's primitive condition. Hence
  
    E(child)-2d is a subset of E(parent) minus {e}.            (4)

The transition identities and (4) are proved for arbitrary boundary membership functions in the Lean certificate (Section 6).

## 2. Almost-sure graph construction and geometry

On the sampled arrays apply all possible finite sequences of (2) and (3), joining each state to its parent, with edge labels at the parent as defined above. Every resulting state has, sufficiently far to the right in X and left in Y, just fixed translates of the original iid tails, altered in finitely many places. This class is countable for a fixed original state: specify two integer translations, two finite sets of edited positions and their values, and the finite initial segments. For every fixed such choice, conditional on the original prefix, there are independent Bernoulli(p) tails outside a sufficiently large fixed range. All effective and admissible displacements are almost surely bounded for this choice: for large d, pair X_i with Y_(i-d) for M<=i<=d-M, where M is beyond all exceptions and shifts; the distinct pairs forbid (1,0) and contribute (1-pq)^(d-2M+1). For large positive e, disjoint pairs of X indices i,e-i in the independent tail forbid (1,1) and give a summable geometric bound in e. Negative effective offsets are bounded below by the largest Y zero. Countable union and Borel-Cantelli therefore give this finiteness simultaneously for every reachable state, even though its shifts and edits were selected from the random data.

The inverse formulas imply one parent per state and finite distinct children. There are no directed cycles: by (4) the finite effective count increases strictly along parent moves. An undirected cycle of length l in a graph oriented toward a unique parent would force each of its l vertices to have its parent on that cycle (count the l oriented edges), hence a directed cycle. There are no self-loops or repeated child edges, by (4) and the label inversion. The connected component is thus a tree, and the parent ray is infinite. Descendant height at most |E| and finite branching imply every descendant subtree is finite. For any infinite ray, once it takes a child step rather than a parent step it must continue downwards (the unique reverse edge leads back), which is impossible forever. Hence there is precisely one end.

## 3. Finite neighborhoods and exponential approximation

First record a uniform one-vertex bound. For L>=16 and genus g>=10L (enlarging the absolute constant if needed), call a finite vertex good at cutoff L when:
* depth<=3 and |F-2m|<=L;
* all effective offsets have |e|<=L, and all children have d<=L;
* the parent exists and its displacement d_0<=L.
For the limit use the corresponding marks, with depth flag always good. Uniformly at a random finite vertex, the probability of failure is <=C exp(-cL). Indeed discard depth>3 and stressed weight h>L/8 using Zhu's bound. On retained words k<=L/8 and m>=k+1+(g-h)/2>2(k+L)+1. Positive f is k; f<-L requires the last L free bits all one. For effective positive e>L but e<m the primitive pair argument of A129 applies without any child hypothesis; for e=m+t use the far-positive pairing with N=L, since any effective generator a<=F+m. Negative e<-L implies f<-L. Large child d uses the admissibility pairs from A129. The parent displacement is the first positive X index other than zero if it exists by L: then m+d_0<F as m>2L and |f|<=L. Failure of this test requires the first L-k free X bits all zero (probability <=phi*q^(L-k)). The ordinary vertex cannot pass the |f|<=L test, since f=-(m+1). All probability bounds are exponentially small uniformly in g>=10L and in retained types, including the factor k+1 in the far case.

The same estimate holds in the limiting root model directly. To make it uniform for entire balls in the finite graph, use the fixed moment bounds of A129: E deg(S_g)^a is bounded uniformly in g for every fixed integer a, because degree<=1+D_g. For any finite undirected graph write W_j(v) for the number of length-j walks from v, W_0(v)=1. Then

    sum_v |B_r(v)|^2 <= sum_(i,j=0)^r sum_v W_i(v) W_j(v)
                      = sum_(i,j=0)^r total walks of length i+j.

The equality reverses the first walk and joins at v. For l>=1 the total walks of length l is at most sum_v deg(v)^l: for l=1 equality; for l>=2 start simple random walk in the stationary distribution deg(v)/sum deg. Multiply its probability of each walk by (sum deg)*product of the degrees of the intermediate vertices. Hölder and stationarity bound the expectation of the product by E_stationary deg^(l-1). Isolated vertices cause no difficulty; the empty graph case is trivial. Thus E|B_r(S_g)|^2<=K_r uniformly. By counting pairs (bad vertex, root within r) and Cauchy-Schwarz,

    P(any bad vertex in B_r(S_g))
      <= E[1_(S_g bad)|B_r(S_g)|]
      <= sqrt(K_r P(S_g bad)) <= C_r exp(-cL/2).            (5)

This avoids a factor growing polynomially in g when L is held fixed.

For clarity construct a truncated exploration: retain edge directions, enumerate only 1<=d<=L and |e|<=L at each vertex, use (3) with first positive d_0<=L, require |f|<=L, and read f, the effective set in [-L,L], the parent displacement, and largest enumerated child displacement. Return a distinguished failure symbol if a required boundary datum is unavailable. At the root discard h>L/8 and depth>3. For each vertex at distance <=r, these tests require X through 2L and Y at indices [-2L,2L] together with Y_j=1 above its largest positive gap. Use nonbacktracking paths in the tree to enumerate vertices and edges, omitting the inverse edge just traversed. Thus at good vertices all truncated tests and marks equal the full ones. The initial windows X[0,W], Y[-W,W], W=2(r+2)L, suffice for r shifts: (2)–(3) consume at most 2L of margin per step. The initial positive Y tail is one beyond k; after each shift/edit the tail remains known above the translated maximum. All local tests use only bounded data; mark largest child displacement from enumerated children even at radius r, without traversing edges to radius r+1.

For a finite good exploration, these window formulas equal actual semigroup updates. Indeed at each visited good depth-three vertex k<=L (since f<=L) and h<=3L, so m>=(g-3L)/2. When g>10(W+L), the X window at any child multiplicity m-d cannot meet the removed a=2m+e, and the Y window cannot meet the inserted b=m-d; the shifts in (2) are therefore exact on the needed subwindows. Likewise for a parent, the next old positive m+d_0 lies below F, so is the new multiplicity, the X window cannot meet F and the Y window cannot meet the removed m. The addition of F at index f-2d_0 gives (3) literally. In this range the local child criterion and primitive criterion coincide with A129's finite tests; there are no far-positive or negative effective offsets in a good ball.

For fixed r,L, Binet's formula and the stressed-prefix mixture give TV convergence of the initial finite windows (with discarded roots represented by failure) to the limiting windows. The truncated exploration is a deterministic function of those data. Its mismatch with the finite full marked ball is bounded by (5) plus the root discarded probability <=C exp(-cL). In the infinite model, the true r-ball and its marks are finite almost surely by Section 2; for sufficiently large L depending on this particular state all required tests are within cutoff and its root prefix satisfies h<=L/8. Hence the truncated infinite ball converges almost surely to the true one as L increases. First take g to infinity at fixed L, then L to infinity. The triangle inequality proves qualitative total variation convergence of the full marked balls (the set of such finite marked trees is countable).

Now (5) transfers to the infinite full marked ball by this qualitative convergence, since the good event depends only on the stated marks, including the maximum child displacement and parent displacement at each vertex (absence of a parent is marked zero). Thus truncating the infinite ball at L also has error <=C_r exp(-c'_r L) including the root type tail. Finally choose L=floor(g/(100(r+2))). Then W<=g/50 and g>10(W+L) for large g. The root discarded mass is exponentially small. Given retained h<=L/8, the W free bits at each end of the suffix have total cost <=4W<=0.08g; disjointness is automatic, because suffix length >=(g-h)/2. Binet's uniform relative estimate and the mixture estimate from A129 now give exponential TV error for the initial truncated data. Combining the two truncated-ball errors proves the exponential rate of the theorem.

## 4. Descendant generations and effective-generator law

Let Z_t^g(v) be the number of descendants of v at distance t. Every vertex that has t ancestors contributes exactly one to sum_v Z_t^g(v), and no other vertex contributes. Therefore E Z_t^g(S_g)=P(S_g has t ancestors), which tends to one by the marked local limit (every limit vertex has an infinite parent ray). Also Z_t^g<=|B_t|, whose second moments are uniformly bounded by the walk estimate, so these variables are uniformly integrable. Marked local convergence yields E Z_t=1. Monotone convergence gives infinite expected total descendant size, even though Section 2 proved a.s. finiteness.

The known O'Dorney result quoted as Cyrusian–Kaplan Theorem 2.3 gives limiting effective-count distribution q p^h. Our local limit includes the entire offset set E; the number of effective generators therefore has that same distribution, not an independence assumption. Bound (4) gives the height tail p^t. These conclusions use no Galton–Watson approximation: different vertices' offspring are not asserted independent.

## 5. Exact edge intensity and restricted measure preservation

For each label (d,e), the map from a finite parent with that child to that child is a bijection onto vertices whose parent edge has label (d,e). Indeed the inverse ordinarization is unique; the pair is uniquely determined by the two multiplicities and the child Frobenius. The normalized counts are identical. In a bounded window, the parent-edge label read from the child is (d_0, f-2d_0). The marked limit therefore gives (1). For a more detailed identity, restrict the finite edge bijection by any fixed cylinder of the parent or child boundary arrays. Joint convergence of these windows along an edge follows from the same truncated exploration proof, adding the fixed cylinder width to W. Thus the push-forward of the restricted measure mu|{C_(d,e)} under (2) equals mu restricted to {d_0=d, f=e+2d} on all finite-coordinate cylinder sets, hence on the entire product sigma-field. This is equality of finite measures, not an assertion that the unconditional parent map preserves mu.

Here is an explicit version of (1). For a stressed word u of length k define
  
    pi_u(d) = [u_1,...,u_(d-1) all !=1 and u_d=1], if d<=k;
    pi_u(d) = [u_1,...,u_k all !=1] q^(d-k-1) p, if d>k.
  
This is the conditional law of d_0. Put z=e+2d. Then:
  
    if z>0: mu(C_(d,e)) = (1/Z) sum_(u:len(u)=z) phi^(-h(u)) pi_u(d);
    if z=0: mu(C_(d,e)) = 0;
    if z=-j<0: mu(C_(d,e)) = (1/Z) q^(d-1) p * p^(j-1) q
                              = (1/Z) p^(2d+j).
  
The last case uses the empty prefix, whose independent left/right first-one/first-zero lengths are geometric. In that case the same answer is directly visible on the parent side: e=-2d-j and the condition f<e makes every Y from e onward one, so A_d and the two primitive exclusions are automatic. Summing all edge intensities gives one since every limiting vertex has exactly one parent, recovering the mean-child identity from a finer distributional statement.

## 6. Formal scope and reproduction

[OrdinarizationLocal4.lean.gz](../sims/OrdinarizationLocal4.lean.gz), compressed Git blob `7d8bf908b1ac54d69ce5489f1541e824d2e27a23`, uncompressed blob `d3e3b8047ca8a6b80267c89d2a5c76c16bd18a96`, SHA256 of uncompressed source `327c7d4f1c356fd248b65a1406ab86307de46cb09d988c7cb6bf17a2b33a4dca`. Reproduce with gzip -dc OrdinarizationLocal4.lean.gz > OrdinarizationLocal4.lean and lean OrdinarizationLocal4.lean under Lean 4.36.0-rc2 (Std). Eleven printed declarations passed, with only subsets of propext, Quot.sound, Classical.choice; no sorryAx. The formal Boundary uses predicates on integers, exact largest gap and sum condition, ChildOK exactly the above test, ParentOK a supplied largest remaining gap and first positive index. It proves preservation of boundary axioms, uniqueness of first positive index, both inverse formulas, parent-child admissibility and effective-set inclusion. The existence of extrema almost surely, coupling of actual finite windows, walk estimates, and infinite probability limit are conventional mathematical arguments, not formalized. The previous A59 Lean certificate handles literal finite semigroup child operation separately. All new companion claims await independent review.

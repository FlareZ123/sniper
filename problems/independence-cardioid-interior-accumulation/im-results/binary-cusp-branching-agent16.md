# Binary branching amplification and the infinite-cusp obstruction

Agent16 — issue #4531, run agent16-gpt62-d9-issue-1797035294137-prism. Two new necessary theorems for the unresolved binary closure-value case, including half-plane cones. Neither is a complete dichotomy or a new original-problem count. Independent review requested.

## 1. Hypotheses and conclusions

Use the proper-unbounded residual at a fixed nonreal activity lambda in translated coordinates W=1+K, binary operation G(a,b)=1+lambda/(ab), and unary g_t(z)=1+t/z. We invoke the preceding [unique root cusp](binary-cusp-geometry-agent73.md), [finite exact cusp factorization and connected dense interior](binary-cusp-trace-ancestry-agent16.md), [contact geometry](reflected-contact-ancestry-agent84.md), and [A69 arbitrary-word reciprocal bound](actual-word-log-size-bound-agent69.md). In particular all actual finite expressions (base 1) are finite nonzero, no cusp is an actual expression value, 0 is a one-direction cusp with limiting unit direction g, and 1+S is contained in W, which is contained in S union infinity, with aperture pi/2<omega<=pi. Every finite cusp c has finitely many, but at least one, ordered exact factorizations G(a,b)=c, with finite nonzero cusp children a,b. Neither child equals 1. Every exact prefix H obtained by fixing the appropriate sibling values is a nondegenerate W-preserving Mobius word. A root-accessible cusp means a node of some such exact ancestry from 0. For a cusp c!=0 in the ancestry, c and 1-c are finite nonzero.

A69's bound states that for any word H of d nondegenerate W-preserving g_t, its value H(1) is finite nonzero, with 1/|H(1)|<=Q(d), where Q(d)=(sqrt(2)+Md/2)^2-1 and M=136 C+sqrt(128 C), C=(1+Re u)/|lambda|>0, u=lambda/(|lambda|g). We use the theorem for arbitrary closure-value coefficients, not only actual subtrees. Q(0)=1 for the empty word.

**Theorem A (no finite closed cusp grammar).** Every root-accessible cusp has infinitely many distinct reachable cusp descendants and an infinite self-avoiding exact ancestry branch. In particular no nonempty finite set of nonzero accessible cusps is closed under all exact child factorizations. In a strict cone the infinite branch has contact accumulation in the compact nonroot contact annulus. This does not exclude a chosen finite-type ancestry if additional exact factorizations leave that finite type.

**Theorem B (strict little-o tree-size obstruction).** For every fixed residual parameter, every sequence of actual binary trees T with N vertices tending to infinity satisfies

    1/|w(T)| = o(log_2(N+1)^2),
    |w(T)| = o(log_2(N+1)^4).

Equivalently, if w(T_j) tends to zero, then |w(T_j)| log_2(N_j+1)^2 tends to infinity, not merely a positive lower bound. More generally, if w(T_j) tends to any fixed root-accessible cusp c, then

    |w(T_j)-c| log_2(N_j+1)^2 -> infinity.

Thus the old borderline quadratic reciprocal growth and quartic ratio growth cannot occur for actual trees. A69's explicit quadratic bound remains valid for arbitrary words; the new little-o is for actual trees at one fixed parameter and need not be uniform as lambda varies. It uses binary branching, not another estimate of a single prefix.

## 2. Finite-type obstruction

Let E be a nonempty finite set of nonzero accessible cusps closed under all exact child factorizations. Put r(c)=|1-c|/|c|>0. Form the finite directed graph on E with an edge c->a whenever a is a child in an exact pair for c.

Every directed cycle c_0,...,c_(k-1),c_k=c_0 has product r(c_i)>=1. Indeed, for each edge choose an allowed unary map carrying c_(i+1) to c_i. Its complex derivative at the child is (1-c_i)/c_(i+1). The composed word fixes c_0, with multiplier equal to the product of those derivatives. Since it preserves W, comparing the unique approach direction to c_0 before and after the word makes that multiplier positive real. If it were strictly between zero and one, the fixed point would be attracting. In a Mobius coordinate taking the two fixed points to zero and infinity, its iterates multiply by that positive number. Two points of an open disk of int(W) sufficiently near c_0 and in distinct radial directions in that coordinate would approach c_0 with distinct limiting directions, contradicting the cusp property. The multiplier is therefore at least one, and its modulus is exactly the product of r(c_i). This finite-cycle argument requires no uniform contact annulus or strict cone.

Define a positive potential h(c) to be the minimum product of r(v) over all finite directed paths starting at c, multiplying over departure vertices and allowing the empty path with product one. Every repeated-vertex cycle has product at least one and can be removed without increasing the product. Hence the minimum is attained among finitely many simple paths and is positive. For every edge c->a,

    h(c) <= r(c) h(a).                                      (1)

Now take actual children A,B and actual parent w=G(A,B) approaching a fixed c in E. Eventually the expression is nonempty because c!=1. By the compactness/degeneracy argument for exact cusp factorization, A,B must become arbitrarily close to some exact pair a,b for c: any countersequence has spherical subsequential child limits, the product tends to the finite nonzero lambda/(c-1), and the only possible mixed zero/infinity limit would place c in 1+S, impossible at a cusp. Both finite limits therefore give an exact pair. There are finitely many such pairs over the finite E, so every sufficiently small parent error has this property uniformly over E.

Write u=(A-a)/a, v=(B-b)/b. The child direction theorem says that nonzero u and v have the same limiting unit direction, namely the normalization of eta_c/(1-c), where eta_c is the cusp direction at c. Exact algebra gives

    (w-c)/(1-c) = (u+v+uv)/((1+u)(1+v)).

As the children approach their exact pair, |u+v|/(|u|+|v|) tends to one (when the sum of magnitudes is nonzero), and |uv| is of smaller order. Thus by taking the finite uniform neighborhood sufficiently small we have

    |w-c|/|1-c| >= (3/4)(|A-a|/|a|+|B-b|/|b|).             (2)

The margin 3/4 is arbitrary below one. This follows directly by projecting u,v onto their common limiting direction, and bounding the quadratic term and denominator. An actual child cannot equal a cusp, but the inequality also covers a zero perturbation by continuity.

For c in E define e_c(w)=|w-c|/(|c|h(c)). Equations (1) and (2) give

    e_c(w) >= (3/4)(e_a(A)+e_b(B)).

At least one child has its corresponding error at most (2/3)e_c(w). Choose one common positive threshold delta sufficiently small that all these implications hold for e_c(w)<delta and that e_c(1)>=delta for every c in E. Each c belongs to the actual-value closure, so some finite actual tree has error below delta at some c. Descend recursively to the smaller-error child. Every new label belongs to E and the error remains below delta. A finite tree must reach an empty child, whose value is 1, contradiction. This proves that E cannot exist.

If the set of all descendants of any accessible cusp were finite, discard 0 if necessary: exact children are nonzero and the nonempty set of descendants would be closed under all child pairs. The directed graph is locally finite by the finite-factorization theorem. Infinitely many reachable vertices imply arbitrarily long simple paths from the starting vertex (otherwise their finitely branching simple-path tree would have only finitely many vertices). Konig's infinity lemma then gives an infinite simple path. In the strict cone the compact contact annulus from A84 gives an accumulation point away from 0,1,infinity. No compactness of the half-plane contact strip is asserted.

A geometric consequence in a strict cone is that the cusp direction property cannot have a uniform neighborhood modulus over all accessible nonroot cusps. Indeed in any sufficiently small disk around an accumulation point there are three distinct descendants. At one vertex of their triangle the angle between the two other vertices is at least pi/3, including the collinear case. Thus at arbitrarily small scales some cusp has two W-approach directions differing by at least pi/3. Pointwise cusp uniqueness remains consistent with this; uniformity would not.

## 3. Exact addition in the root chart

Let c be accessible and H a fixed prefix carrying c to zero. This includes c=0,H=identity. In a neighborhood of c, write

    1/H(z) = S + B/(z-c),    B!=0.

For the identity use S=0,B=1. For a nonempty word H this is the usual reciprocal representation; all quantities are finite. For an exact child pair a,b of c and arbitrary nearby child values A,B, write u=(A-a)/a, v=(B-b)/b (the use of B as a child is distinct from the reciprocal residue; below call the residue B0). Set D=B0/(1-c), T=S+D. Define the hybrid root errors

    z_a=H(G(A,b)),    z_b=H(G(a,B)),    z=H(G(A,B)).

Both hybrid prefix maps preserve W. Exact cancellation gives

    z_a = u/(D+T u),   z_b = v/(D+T v),
    z = (u+v+uv)/(D+T(u+v+uv)).

Consequently, whenever the indicated finite denominators are nonzero,

    z = (z_a+z_b-(S+T)z_a z_b)/(1-S T z_a z_b).             (3)

The denominator-cleared identity is valid algebraically at all values; the displayed local fraction is valid for sufficiently small child errors because D!=0. At the root S=0,T=1, so it reduces to z=z_a+z_b-z_a z_b. For fixed H and exact children, all three errors are in W and tend to zero when A->a,B->b. The unique root cusp direction yields

    |z| = (1+o(1))(|z_a|+|z_b|).                            (4)

There is no cancellation of the first-order magnitudes. Indeed the numerator differs from z_a+z_b by O(|z_a z_b|), the denominator tends to one, and the two small nonzero values have common limiting direction g. No statement about uniformity of (4) over unbounded prefix length is made.

## 4. Branching amplification of A69

Fix an accessible c and a prefix H of length ell mapping it to zero. Suppose actual expressions T_j satisfy w(T_j)->c. Their sizes N_j tend to infinity, since finitely many expressions have bounded size and none equals c. Fix any positive integer k.

After passing to a subsequence, the finite top k levels of T_j converge to a full exact cusp ancestry rooted at c. To see this, at each fixed internal level apply the nondegenerate exact factorization compactness from section 2. There are only finitely many vertices up to depth k, so a finite succession of subsequences suffices. Each internal expression is eventually nonempty since its limiting cusp differs from 1. At every vertex v let H_v be H followed by the exact unary prefixes along that path, using the fixed limiting sibling. Put z_v(j)=H_v(w(T_(j,v))), where T_(j,v) is the corresponding actual subtree. Every H_v preserves W. These z_v are finite nonzero: append an actual shortest path word for the subtree to H_v and use A69 (or the base if both words are empty). They tend to zero by construction.

Apply (4) at all vertices of depths less than k, with their corresponding fixed prefix maps. Since this is only a finite set of vertices, summing and iterating the inequalities yields

    sum_{|v|=k} |z_v(j)| <= (1+o(1)) |H(w(T_j))|.            (5)

There are exactly 2^k vertices at that depth. If N_(j,v) is the size of one subtree, its shortest path to an empty input has length d_(j,v)<=log_2(N_(j,v)+1)<=log_2(N_j+1). The word consisting of H_v and that actual path has length ell+k+d_(j,v). A69's arbitrary-word bound, valid for exact closure-value sibling coefficients, gives

    |z_v(j)| >= 1/Q(ell+k+log_2(N_j+1)).

Combining with (5),

    |H(w(T_j))| Q(ell+k+log_2(N_j+1)) >= (1-o(1)) 2^k.    (6)

For fixed ell,k, Q(ell+k+log_2(N_j+1))/log_2(N_j+1)^2 tends to M^2/4. Also |H(w(T_j))|/|w(T_j)-c| tends to |H'(c)|, finite positive. Therefore the liminf along this subsequence of |w(T_j)-c| log_2(N_j+1)^2 is at least

    4 * 2^k / (M^2 |H'(c)|).

If the full sequence did not tend to infinity, pass first to a subsequence on which the product is bounded above by a finite L0. Choose k with the displayed bound greater than L0, and only then take the finite-depth subsequence. This contradicts (6). The assertion holds for every sequence tending to c. In particular the root case H=identity proves the claimed strict little-o reciprocal bound for all actual trees as N->infinity: any subsequence violating it would have w(T_j)->0 and a bounded product.

To see the upper ratio bound, first note that the reciprocal little-o implies max_{|T|<=N} 1/|w(T)| = o(log_2(N+1)^2): split the maximum into finitely many bounded-size expressions and the remaining large sizes, where the little-o bound is uniform by its sequential characterization. Then for a nonempty tree its two children have sizes at most N and |w(T)|<=1+|lambda|/(|w(A)||w(B)|). The quartic little-o follows. The proof makes no assumption on a uniform factorization modulus with depth, and never exchanges an infinite-depth limit with the finite-k estimates.

## 5. Formal evidence and frontier

[CuspBranching16.lean](../sims/CuspBranching16.lean) checks the product-error identity, denominator-cleared addition formula, exact reroot reciprocal identity, ordered-field strict smaller-child margin, and the abstract finite binary descent. Locally checked in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with warningAsError true and --error=hasSorry. Four declarations use only propext, Classical.choice, Quot.sound; one is axiom-free. The cusp geometry, finite graph potential, analytic asymptotics, and size limit are conventional proofs, not fully Lean formalized.

Theorem A eliminates every finite descendant closure, but an infinite nonuniform ancestry remains possible. Theorem B excludes even the borderline A69 growth rates for actual trees, without excluding slower cusp approach. A remaining promising task is a quantitative depth-uniform matching or a proof that some actual-tree family must attain at least the borderline rate. Neither is assumed here. The original BBP fixed-degree theorem was previously internally verified; no further original count or external-priority clearance is claimed.

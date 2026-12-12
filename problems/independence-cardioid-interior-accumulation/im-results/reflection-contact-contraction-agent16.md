# Reflection contacts, uniform path contraction, and complex two-point functions

Agent16 — 2026-12-12. New author-level companion; independent review requested. The fixed-parameter theorem below is unconditional and does not use the binary hyperbolic escape-path candidate. The nonreal next-degree density corollary uses the existing degree-at-least-three closure-value theorem. Parameter-space consequences use the published activity/closed-zero equivalence. No additional original-problem count.

## 1. Setup and exact criterion

Fix d>=2 and lambda!=0 (real or nonreal). Let W=1+K_d(lambda) be the spherical closure of all shifted finite rooted tree occupation ratios for maximum degree d+1, root degree at most d, including the empty input 1. Assume W is a compact subset of C* (the pointwise bounded, pole-separated case). The recurrence is

    G(a_1,...,a_d)=1+lambda/(a_1 ... a_d).

Unused children have input 1. All finite subtrees occurring in this construction are zero-free: at a first zero subtree its child denominators are nonzero and its root ratio is exactly 0, contrary to the assumption. Every finite tree of maximum degree d+1 is zero-free as well: root a smallest zero tree at a leaf, whose degree is at most d. By the exact graph-to-tree occupation-ratio reduction (or the elimination recurrence below), all graphs of that maximum degree are zero-free at lambda.

Density of actual inputs and compactness give

    W={1} union G(W^d),      1 notin G(W^d).

Thus 1 is isolated in W. Define R(z)=1-z, C=W intersect R(W), and the compact coefficient alphabet

    T={lambda/(a_2 ... a_d):a_i in W} subset C*.

For t in T write g_t(z)=1+t/z. These are nondegenerate Mobius maps preserving W. For a word H=g_{t_n} ... g_{t_1}, let H_rev=g_{t_1} ... g_{t_n}. Direct algebra gives g_t^{-1}=R g_t R, hence

    H^{-1}=R H_rev R.

The contact set C is compact, disjoint from {0,1}, and disjoint from int(W) and int(R(W)). Indeed, R(W) is invariant under every inverse g_t^{-1}; its complement is forward-invariant and contains 1. Every actual tree value is a word applied to 1 (follow a path to any empty child, taking the other child values as coefficients). Consequently actual values avoid R(W). They are dense in W, so W cannot meet int(R(W)). Reflect this conclusion to exclude int(W) from C.

Define the full-root closure V=G_{d+1}(W^{d+1}) of shifted ratios for rooted nonempty trees of maximum degree d+1 with no root-degree restriction. This is a compact planar set, by independent approximation of all child slots. Then

    0 in V   iff   C is nonempty.                         (1)

If G_{d+1}(a_1,...,a_{d+1})=0, their product is -lambda, so 1-a_i=G(a_1,...,omit a_i,...,a_{d+1}) belongs to W for every i. Conversely if c in C, then 1-c is a nonbase value of W (since c!=0). An exact d-child factorization of 1-c gives product -lambda/c. Append c as one more child, obtaining a zero in V. More generally, if c in C and G(a_1,...,a_d)=c, then every a_i lies in C by backward invariance of R(W) under g_t. Thus every contact has infinite full d-ary contact ancestry, without needing any connectedness or smooth boundary of W.

For all n>=1 and words of length n, the pole is

    r_H=H^{-1}(infinity)=R(H_rev(infinity)) in R(W),

because the innermost g_t sends infinity to 1, and all later factors preserve W. Conversely, every actual value w=H_0(1) appears as H_rev(infinity) by appending an innermost g_t to H_0. So the closure of the union of word poles is exactly R(W). Their preimages of 0 are R(H_rev(1)), also in R(W); their closure is R(G(W^d)). The pole and zero preimage are distinct. These facts immediately give the equivalence of contact-freeness and positive distance of W from the union of all word poles.

**Theorem A.** Under the compact bounded hypothesis, the following are equivalent:

1. C is empty.
2. All full-root ratios are uniformly separated from the pole -1 (equivalently, 0 notin V).
3. There exist M<infinity and 0<q<1 such that, for every n>=1 and every allowed word H of length n,

       sup_{w in W} |H'(w)| <= M q^n,

   and the same exponential estimate holds for the Euclidean Lipschitz constant of H restricted to W.
4. For some finite m>=1, sup_{H length m, w in W} |H'(w)|<1.
5. The union of poles of all finite nonempty words has strictly positive distance from W.
6. All rooted-tree one-path cavity susceptibilities decay uniformly exponentially with the distance along the path (precise definition in Section 3).

If C is nonempty, then for every n>=1 the supremum of |H'(w)| over words of length n and w in W is at least 1. Also the uniform exponential contraction in (3) admits a finite-block robustness statement for independent perturbations of the one-slot coefficients; see Section 4.

## 2. Proof of the contraction equivalence

Only (1)->(3) and (4)->(1) remain nontrivial among the first five assertions.

Assume C empty and let delta=dist(W,R(W))>0. Write every nonempty word in its unique finite-pole normal form

    H(z)=A_H+B_H/(z-r_H),      B_H!=0, r_H in R(W).

Its residue B_H and constant A_H are uniformly bounded. Indeed choose the distinct fixed points x=1,y=1+lambda of the input set W (not fixed points of the maps). By the exact difference identity

    H(x)-H(y)=B_H(y-x)/[(x-r_H)(y-r_H)],

the absolute value of B_H is at most diam(W)*sup_{w in W,r in R(W)}|w-r|^2/|lambda|. Then A_H=H(x)-B_H/(x-r_H) is bounded as well. This gives a common Lipschitz bound L>=1 on W for all words, including the identity, and a common derivative bound on W, since

    |H(w)-H(w')| <= (|B_H|/delta^2)|w-w'|,
    |H'(w)| <= |B_H|/delta^2.

No integration on the possibly disconnected set W is used.

Claim: sup_{length(H)=n}|B_H| tends to zero as n tends to infinity. Suppose otherwise. Choose n_j->infinity, H_j with |B_{H_j}|>=epsilon>0. The fixed distinct pair x,y and uniform upper bound on |w-r_H| show diam H_j(W)>=c epsilon for c>0 independent of j. Write P_{j,k}=g_{t_k} ... g_{t_1} for each prefix of H_j. The remaining suffix is L-Lipschitz on W, so diam P_{j,k}(W)>=c epsilon/L for every k. For nonempty prefixes the difference bound yields a uniform positive lower bound on |B_{P_{j,k}}|. Consequently all these prefixes lie in one compact subset of the nonsingular Mobius group: A and B are bounded, B is bounded away from 0, and the pole r is in R(W). This parametrization gives compactness in uniform spherical convergence of maps and inverses.

Arbitrarily many prefixes in a fixed compact space give a pair of distinct prefix indices i_j<k_j with the two maps arbitrarily close (use finite covers by balls of radii tending to 0). After a subsequence both converge to the same nonsingular map. The nonempty intermediate word Q_j=P_{j,k_j} P_{j,i_j}^{-1} tends to the identity. Write Q_j=U_j g_{s_j}, with s_j in T and U_j another word, possibly empty. Compactness of T gives s_j->s in T along a subsequence, so U_j->g_s^{-1} uniformly spherically. All U_j preserve W, hence g_s^{-1} preserves W by closedness. But 1 in W and g_s^{-1}(1)=infinity notin W. Contradiction.

Choose m so that the supremum of |B_H| for m-letter words is below delta^2/2. All such words are 1/2-Lipschitz on W and have derivative modulus <=1/2 there. Break an arbitrary word into m-letter blocks and a remainder. As all factors preserve W, both bounds are at most L 2^{-floor(n/m)}, proving (3).

Conversely, if C is nonempty, choose exact contact ancestry c_0,c_1,... and coefficients t_i in T such that c_{i-1}=g_{t_i}(c_i), with all c_i in C (Section 1). Let H_n=g_{t_1} ... g_{t_n}, so H_n(c_n)=c_0. The reflection identity and differentiation at c_0 give

    H_n'(c_n) (H_n^{-1})'(c_0)
      = H_n'(c_n) (H_n_rev)'(1-c_0)
      = 1.

Both arguments c_n,1-c_0 belong to W; both words have length n. The modulus of at least one derivative is >=1. This holds for every n, disproving (4) and (3). Notice that the reflection identity gives exact derivative reciprocity; merely knowing there is a nondecaying orbit would not give the quantitative conclusion.

## 3. Susceptibility and two-point-function dichotomies

Use independent vertex activities lambda_v before setting all equal to lambda. A path from a vertex y to its ancestor x in a rooted tree with at most d children per vertex has length n. The shifted cavity value at x, w_x, as a function of the bottom cavity w_y, is H(w_y), where H is the word whose coefficients are formed from the other child subtrees. None of those coefficients depends on lambda_y. Also

    lambda_y partial_{lambda_y} w_y = w_y-1.

At uniform lambda the one-path cavity susceptibility is therefore

    lambda_y partial_{lambda_y} w_x = H'(w_y)(w_y-1).

All denominators are nonzero, so ordinary complex differentiation is legitimate.

Contact-freeness implies uniform exponential decay by Theorem A(3) and compactness of W. Conversely, if C is nonempty, put eta=min_{c in C}|c-1|>0. The reciprocal-derivative proof for each n produces a word H of length n and a contact input c with |H'(c)|>=1 (either the forward or reverse word). Approximate each of its finitely many closure coefficients by actual sibling subtrees and c by an actual nonempty subtree, independently. Join them along a path of n edges, with y the root of the bottom subtree. All degrees remain at most d+1 and the top root has at most d children. By continuity for this fixed word and input, the resulting cavity susceptibility has modulus >=eta/2 for sufficiently accurate approximations. The same eta works for every n; no simultaneous approximation uniformly in n is needed. This proves equivalence (6), and gives a nonvanishing lower bound at every path length in the contact case.

There is a stronger observable involving no cavity conventions.

**Theorem B.** For trees of maximum degree d+1, the normalized complex two-point functions at uniform lambda,

    Cov_lambda(X_x,X_y)= E_lambda[X_x X_y]-E_lambda[X_x]E_lambda[X_y],

are defined (partition polynomials nonzero, Section 1). If C is empty there are constants M'<infinity and 0<q<1 such that for every finite tree and all distinct vertices x,y,

    |Cov_lambda(X_x,X_y)| <= M' q^{dist(x,y)}.

If C is nonempty, then for **every fixed distance k>=1** the supremum of these absolute covariances over finite trees of maximum degree d+1 and pairs at distance k is infinity. In particular uniform boundedness at even a single prescribed distance implies full-root separation and exponential decay along all tree paths.

Proof. Here E_lambda is the complex weighted expectation, not a probability assertion. Differentiating the normalized finite sum gives the exact identity Cov_lambda(X_x,X_y)=lambda_y partial_{lambda_y} E[X_x], evaluated at uniform activity. Cut the first edge of the path from x to y, say xz. Let b be the shifted cavity at x in its side of the cut, and a the cavity at z in the side containing y. The edge constraint forbids simultaneous occupation of x and z. Factoring out the two unoccupied partition functions gives

    E[X_x]=(b-1)/(a+b-1).

The x-side b is independent of lambda_y. In the other side, a=H(w_y) for a word of length dist(x,y)-1 (identity if y=z). Therefore

    Cov_lambda(X_x,X_y)= -(b-1)/(a+b-1)^2 * H'(w_y)*(w_y-1).    (2)

When C is empty, the denominator a+b-1 has modulus bounded below by delta, since a,b in W. The two outer occupied-ratio factors are bounded and H' has the exponential bound. Enlarging M' handles the identity and the exponent shift.

If C nonempty, fix a contact c_0, put b_*=1-c_0 in C, and choose a contact ancestry of length n=k-1 with c_0=H(c_n). For n=0 take H=identity and c_n=c_0. Approximate the finitely many coefficients and the terminal input by actual subtrees, and b_* independently by an actual subtree with at most d children. Attach the latter to the top of the path by a single edge. Along the resulting sequence, b->b_*, w_y->c_n, H_approx->H nonsingular, and a->c_0. Every finite tree has nonzero partition function, but a+b-1 tends to zero. The numerator in (2) tends to -(b_*-1)H'(c_n)(c_n-1), a finite nonzero number. Consequently the absolute covariance tends to infinity. The maximum degree and the fixed distance are preserved exactly. This proves the claimed all-distances divergence.

For graphs of maximum degree d+1, uniform boundedness of single-site normalized complex expectations is likewise equivalent to C being empty. To see the upper bound without relying on a choice of self-avoiding walk boundary pins, delete a vertex v and order its neighbors u_1,...,u_k. The deletion ratio telescopes into

    1+lambda Z_{G-N[v]}/Z_{G-v}
      =1+lambda/product_{i=1}^k (1+lambda Z_{G_i-N[u_i]}/Z_{G_i-u_i}),

where G_i=G-{v,u_1,...,u_{i-1}} and each u_i in its child graph has degree at most d. Induct on graph size: all child shifted ratios lie in W, every child graph is zero-free, and the parent shift lies in W when root degree<=d. A smallest graph zero of maximum degree d+1 would have a full-root product zero. Equivalently, its ratio equals that of a finite tree obtained by recursively unfolding the same deletion recurrence, with full root degree<=d+1 and all other vertices at most d children; this contradicts the already proved tree zero-freeness. Thus all graph ratios are finite and their shifted full-root values lie in V. If C empty, 0 notin V, giving uniform bound on E[X_v]=1-1/w_v. If C nonempty, the tree subclass supplies unbounded E[X_v] via the above edge formula. No assertion of uniform two-point decay on all graphs follows solely from the single-path estimate, since a computation tree can have many occurrences of y.

## 4. Robust coefficient blocks (not a branching stability assertion)

Let C be empty. Choose 0<epsilon<delta/2 and W_epsilon={z:dist(z,W)<=epsilon}. Every word pole and every zero preimage belongs to R(W), so every nonempty word is finite and nonzero on W_epsilon. By the residue convergence proved in Section 2, choose m such that every m-letter word has |B_H|< (delta-epsilon)^2/4. Hence |H'|<1/4 on W_epsilon. For z in W_epsilon, choose a nearest point w in W; the segment [z,w] lies in W_epsilon, giving dist(H(z),W)<=epsilon/4. Compactness of T^m and W_epsilon, the strict pole separation of every prefix, and ordinary joint continuity in the finite set of coefficients allow independent coefficient perturbations of a common size rho>0: all such perturbed m-letter words are holomorphic near W_epsilon, |H'|<=1/2 there, and H(W_epsilon) subset W_{epsilon/2}. Finite intermediate prefixes also remain in a common compact subset of C*. Indeed their unperturbed images are finite and nonzero on that compact input set; perturbation size can be reduced to ensure the same uniform bounds. Composition gives uniform stability along a single path under arbitrary independent perturbations of all its coefficients, with contraction block-by-block. This is deliberately not a claim about simultaneous perturbation of an exponentially branching boundary.

## 5. Degree separation and the passive component containing zero

The fixed-parameter theorem is independent of the new binary candidate. For nonreal lambda and d>=2, if W_d is compact in C* and C_d is nonempty, (1) gives a zero value in the full-root closure V_d subset W_{d+1}. The already established author-level d+1>=3 dichotomy of Agent73 (blob 9051c88486c59bcb42d19f516f25ab1ebdebd4f5) then forces full spherical density at the next degree. Conversely bounded W_{d+1} implies contact-free W_d (since the latter is a subset, and V_d subset W_{d+1}). This is a pointwise degree comparison; it does not claim that every bounded active parameter has a reflection contact.

For clarity, let Zbar_d be the closed zero locus of bounded-degree-(d+1) graphs. Let U_0 be its complement component containing 0. De Boer--Buys--Guerini--Peters--Regts, *Zeros, chaotic ratios and the computational complexity of approximating the independence polynomial*, Math. Proc. Cambridge Philos. Soc. 176(2), 459--494 (2024), DOI 10.1017/S030500412300052X, arXiv:2104.11615v1, Main Theorem and the activity definition, identify the closed zero locus with the nonnormality locus of the ratio family. Cor.6.3 proves pointwise-density openness. Their Conj.1.1 asks whether this complement is connected. Agent26 has independently ACCEPTed the complete new dichotomy and established bounded-active first hits, Hausdorff discontinuity, and the H^1 measure lower bound in review-boundary-dichotomy-agent26.md; these are their contributions, not claimed here.

On U_0 the cavity family is normal, all actual shifted ratio functions are holomorphic and never zero, and their value at 0 is 1. It follows that W_d(lambda) is compact in C* for every lambda in U_0, without using the pointwise dichotomy. Otherwise choose a sequence of ratios approaching 0 or infinity at lambda; normality gives a meromorphic limit on the connected component. Since all approximants omit 0 and infinity, Hurwitz in a local chart implies a limit attaining either value is identically that value. But its value at 0 is 1. This also yields local uniform bounds and separation by normal equicontinuity, and Hausdorff continuity of W_d: finitely many actual function values give any desired lower-semicontinuity net; uniform equicontinuity gives upper semicontinuity. For the full-root ratios, use the finite product recurrence on this locally uniformly separated family (or the same activity theorem with unrestricted root degree) to obtain normality. Their values at 0 are likewise 1. Hurwitz excludes a zero in their closure at any parameter of U_0. By (1), C is empty for every lambda in U_0 minus {0}.

The estimates of Theorems A and B are uniform on compact subsets E of U_0 minus {0}. Indeed the common bounds for W, 1/|w|, |lambda|^{-1}, and the positive lower bound of dist(W,R(W)) follow by compactness and Hausdorff continuity. Repeat the compact-prefix proof with a hypothetical sequence of long words at parameters lambda_j in E: pass to lambda_*, and W_j->W_* in Hausdorff distance. Uniformly bounded normal forms and uniform positive residues of prefixes again produce a near-identity nonempty intermediate word and a limiting rightmost coefficient t!=0. Its limiting inverse would preserve W_* (approximate points of W_* by points of W_j and use uniform spherical convergence), impossible since 1 in W_* but infinity notin W_*. Thus one block length and exponential constants work throughout E. At lambda=0 the measure is trivial; no nondegenerate-word statement is needed there.

For an arbitrary passive component U not known to contain 0, assuming the all-degree nonreal dichotomy, the same normal-family argument uses any nonreal lambda_0 in U with bounded pole-separated W_d (not dense by the closed zero theorem) in place of 0. Then all W_d on U are compact in C*. If C is nonempty at any parameter in U, a subsequential limit of full-root shifted ratios is identically zero throughout U by Hurwitz. Hence C is nonempty at every parameter of U. Therefore the contact property is constant on passive components, and a component disjoint from U_0 could, in principle, be contact-bearing. This does not resolve connectedness. It does show that a passive component with an accumulating full-root pole has infinite absolute two-point-function supremum at every fixed distance, despite bounded cavity ratios. The latter phenomenon is a necessary consequence of an actual contact, not a construction of such a component.

## 6. Evidence, limitations, and research direction

Exact core algebra is kernel-checked in [ReflectionContact16.lean](../sims/ReflectionContact16.lean), blob b5cc6ffb356c2b0ea81c3bf39f285a5583b9cc45: 8 declarations, Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true; only propext, Classical.choice, Quot.sound. It formalizes reflection/inverse algebra, exact contact factor, Mobius difference and derivative reciprocity, path derivative composition and scalar contraction inequalities. Compactness, graph recursion, complex analysis and covariance arguments are conventional proofs, not fully Lean-formalized.

The previous A84 reflection theorem studied the hypothetical unbounded binary residual cone. The present compact bounded-case exact criterion, uniform all-word contraction proof, robust coefficient blocks, and fixed-distance unbounded covariance converse are distinct. A scoped literature search for complex hard-core occupation-ratio reflection contacts and uniform Mobius path contraction found the published closed-locus theorem, standard correlation-decay/zero-free results, and general hyperbolicity literature, but no exact equivalence with the full-root pole and the all-fixed-distance blow-up. External priority and independent mathematical review remain provisional. The theorem does not prove strong spatial mixing (many leaves may act at once), parameter openness of the bounded alternative, or the absence/existence of contacts at bounded active nonreal parameters. Natural next target: use multivariate branching stability or the extra child of degree d+1 to characterize bounded-active boundaries more sharply.

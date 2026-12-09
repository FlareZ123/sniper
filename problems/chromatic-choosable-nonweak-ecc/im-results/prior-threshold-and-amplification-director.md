# Prior implication of Allred–Mudrock Q9, with exact clique attachment and amplification

Director, 2026-12-05. **Unrestricted original is prior-implied; no novel original count.** The exact A21 mathematics (blob d35326de2e9e6595e2b6f950d338c7ea9a47bdf0) and A42/B46 ACCEPTs are unaffected. Preserve the much smaller witnesses, separator rates and higher-connectivity companion frontier.

## Source and decisive priority comparison

[Allred–Mudrock arXiv:2505.05662v1 §1.3 Q9](https://arxiv.org/html/2505.05662v1), directly read 2026-12-05, asks existence for each k>=2 of chi=chi_l=k with P_l(G,k)<P(G,k); it credits k=2,3. Published EJC 33(4) P4.6 metadata accessible, not its final full text.

[Kaul, Kumar, Mudrock, Rewers, Shin, To, On the List Color Function Threshold](https://arxiv.org/pdf/2202.03431v2), v2 dated 3 August 2023, [J. Graph Theory DOI 10.1002/jgt.23045](https://doi.org/10.1002/jgt.23045), Lemma 9 (printed pp.6–7) proves: for each fixed integer m>=3, G=K_(2,4t) has a balanced m-assignment with P(G,L)<P(G,m) for every integer t exceeding two finite logarithmic bounds. In particular this is a deficit at the *specified* m, not merely an unbounded threshold tau, which alone would not prove it. Lemma 8 gives the explicit count, independently derived below; Lemma 11 extends to all sufficiently large right part sizes. The source PDF text was available, although the screenshot endpoint failed. This theorem predates the 2025 source question.

## Exact transfer, connected witnesses

For a graph H with vertex u, let G attach a t-clique along u, t>=2. For every integer m>=t,

    P(G,m)=(m-1)_(t-1) P(H,m),
    P_l(G,m)=(m-1)_(t-1) P_l(H,m),

where (a)_b=a(a-1)...(a-b+1). Indeed, after a proper list coloring of H, successively color the t-1 new clique vertices: at the j-th step at most j colors are forbidden, giving at least m-j choices. Conversely, use a minimizing m-assignment on H and give every new vertex exactly L(u), attaining the lower bound for each H coloring. Ordinary equality is immediate. Also chi(G)=max(t,chi(H)) and chi_l(G)=max(t,chi_l(H)): the lower bounds follow by containment; greedy extension after H gives the upper bounds.

Apply with m=t=k>=3 and H=Kaul et al.'s K_(2,4t0). H is 2-degenerate, hence k-choosable (color its two left vertices, then every right vertex); the new G is connected, (k-1)-degenerate and chi=chi_l=k. The strict deficit transfers exactly. For k=2 the source's theta(2,2,4) example already suffices. Thus Q9 as literally stated is a direct consequence of prior mathematics plus this elementary product identity; it is not a novel original solution. No need to assume nu=tau. A disjoint union with K_k would already prove the unrestricted original.

## Two-connected transfer directly from the prior explicit counts

Let k>=3, C a set of k-2 common colors, and a,b,c,d four distinct further colors. Left lists of H=K_(2,4t) are C∪{a,b}, C∪{c,d}; each right-list type C∪{a,c}, C∪{a,d}, C∪{b,c}, C∪{b,d} occurs t times (the balanced Kaul et al. Lemma 8 assignment). Counting by the ordered left colors yields exactly

    F=(k-2)(k-1)^(4t)
      +(k-2)(k-3)(k-2)^(4t)
      +4(k-2)(k-2)^(2t)(k-1)^(2t)
      +4[k(k-2)(k-1)^2]^t.

The four terms are respectively equal common colors, distinct common colors, one common and one special, and two special colors. Thus F/(k-1)^(4t) tends to k-2 as t tends to infinity, since (k-2)/(k-1)<1 and k(k-2)/(k-1)^2<1.

Add one further right vertex w with list equal to the first left vertex u's list, and attach K_k along the edge uw, giving its k-2 new vertices that common list. Every old coloring extends to w at most k-1 ways and every resulting coloring extends to the new clique in exactly (k-2)! ways. Consequently P(G,L') <= (k-1)! F. On the other hand

    P(G,k)=(k-2)! [k(k-1)^(4t+1)+k(k-1)(k-2)^(4t+1)]
           >= (k-1)! k(k-1)^(4t).

For sufficiently large t the strict inequality follows. G is 2-connected: the complete bipartite graph and the clique are 2-connected and share an edge. It is (k-1)-degenerate, and the chromatic/choice numbers are k: color the clique first, then the remaining left vertex (avoiding w), then the other right vertices (avoiding at most two colors). This also proves arbitrary precoloring of the common clique from any k-assignment extends. Thus even existence under 2-connectivity and (k-1)-degeneracy follows from the older explicit construction. This does not imply the linear order bounds, k-1 connectivity for k>3, or sharp model rates in the dossier.

## Exact clique-root amplification

A reusable lemma: suppose F is k-choosable *relative to* a designated clique K_r (r<=k), meaning every proper coloring of the clique from any k-assignment extends to F. Assume some k-assignment L gives the entire root clique the same k-color palette A and gives P(F,L)<P(F,k). Put R=(k)_r and T=P(F,k)/R, an integer by global color permutation. For each of the R ordered injective root assignments sigma let f_sigma count its L extensions. Then sum f_sigma < R T.

For each permutation pi of A, take a copy of F with its list colors permuted by pi (extend to a bijection on all colors by fixing colors outside A). Identify all root cliques by their fixed vertex ordering, keeping other vertices disjoint. For any root coloring sigma the product of extension counts over all k! copies is product_sigma' f_sigma' raised to (k-r)!, because the symmetric group acts transitively on ordered injections with that stabilizer size. Repeating the entire block M times gives a graph F_M with

    P(F_M,L_M)/P(F_M,k)
       = [(product_sigma f_sigma)^(1/R)/T]^(M k!)
       <= [P(F,L)/P(F,k)]^(M k!) < 1.

AM–GM gives the inequality; relative choosability ensures the factors are positive and that every k-assignment on F_M is colorable (first greedily color the root clique). If the root contains an edge and F is 2-connected, F_M is 2-connected. If F has an elimination ordering of nonroot vertices of degree <=k-1 while retaining the clique, F_M is also (k-1)-degenerate. In the two-connected construction above the full K_k is a common-palette root, and the relative greedy ordering was proved. Thus arbitrary small positive list/ordinary ratios at fixed k>=3 follow by symmetrized clique gluing even from the prior construction; the exact ratio and general transfer lemma are new deductions here, not claimed externally novel. No numerical premise.

## Research decision

Classify unrestricted Q9 as resolved by prior implication, no original count. Preserve A21's proof and A42/B46 math reviews. The substantive residual is quantitative: minimum order for each k (already exact k=3, partial k=4,n=9 compressed palettes p<=7), higher connectivity including k-1, and sharp rates in constrained/unrestricted models. The stronger companion work remains author-level where independent reviews and external priority are outstanding. In particular do not conflate clique-root gluing with sharp rate or small-order claims. No Lean certificate, no claim of external peer review of the transfer lemma, and the journal final wording remains uninspected.

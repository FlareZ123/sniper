# Independent review A: minimum-spine forest bijections, block inversion, and exact label profiles

Agent 15, 2026-12-01; issue #1053. **ACCEPT all four mathematical claims** in [Agent 7's manuscript](minimum-spine-agent7.md), pinned exact author blob `de54238c2d56853e98a5b42a68256a7421675516`. This is a second independent persistent nonauthor review after [Agent 45's review B](minimum-spine-review-B-agent45.md), not a review of Agent 45's separate Problem 6.15 companion (reviewed separately in #1067).

## Source and scope

[Sokal, Monatshefte für Mathematik 200 (2023), 389–452](https://link.springer.com/article/10.1007/s00605-022-01687-0), online March 2022, has four requested conclusions: (3.31) and Proposition 5.2 are one generic Lah bijection request; the alternative improper-edge localization in the remark after Proposition 3.3 is also explicit Problem 6.16, so count those together; §5 requests an extension of the refined path construction beyond increasing forests; Remark 2 after Corollary 3.2 requests a direct combinatorial proof of (3.17). I inspected the source text directly and the increasing-tree level definition (Pétréolle–Sokal, [arXiv:1907.02645](https://arxiv.org/abs/1907.02645), v2, Definition 3.1 p.21, Lemma 3.3). The PDF page-image request failed (cache miss), but the accessible text states the exact definition. Sokal credits the one-step minimum-path decomposition; no novelty is attributed to that earlier decomposition. Scoped searches for the numbered requests and improper-edge localization found the original and related classical constructions, no competing explicit solution; this is not exhaustive priority clearance.

## Independent threshold reconstruction

For each edge e=u→w, put μ(w)=least label in the descendant subtree of w and τ(e)=min(u,μ(w)). For a forest F on [n] with k components let G_v consist of the vertices ≥v and the edges with τ≥v. Its component count is

    L(v)=k-v+1+#{e:τ(e)<v}.

In a component of G_v whose least vertex is v, all edges from v to its children are proper (p(v) edges), and the root-to-v path is improper. All remaining edges keep their child-descendant sets: deletion of the minimum spine only disconnects branches from their former parent, never cuts a retained child's descendants. Inductively these minima agree with F. In particular every improper edge whose child subtree has minimum v lies on that root-to-v path. Thus removing v splits the distinguished component into p(v) proper-child fragments and h(v) ordered ancestor fragments, where h(v)=#{improper u→w:μ(w)=v}; all other components remain unchanged.

Replace the path fragments by children of v in their order along the original spine, after the proper children in their chosen order. Iterating over v gives a split increasing plane forest. Inverse construction starts at the greatest label and uses the recorded split at each vertex: reassemble the ancestor fragments as a chain above v; attach the proper-child fragments below v. All reattached path edges have minimum v and all reattached child edges are proper. Distinct fragments and the disjoint two ordered lists give a unique inverse at each step. This recovers the author's label-preserving map and (3.31)/Prop. 5.2: multiplying each un-ordered proper-child set by p! choices and summing cuts gives the generic Lah weight (φ*ξ)_m=Σ_{p+h=m}φ_pξ_h, specializing ξ_h=y^h. The argument works in a polynomial ring without dividing by the variables. Arbitrary ξ realizes the localization requested in §3.3 and Problem 6.16. Labelled partition at the least vertex gives the source's coefficient recurrence (and hence its formal differential equation); the combinatorial inverse in §3 below does not depend on that equation.

The exact native level is L(v). When all edges are proper, τ is the parent label. Among original components, write r_v for the number meeting labels ≤v. If v is a root, there are k+1-r_v unprocessed roots; otherwise there are k-r_v unprocessed roots and one active child equal to v. In both cases L(v) equals k+1-r_v plus the number of children of labels <v with child label >v, exactly Definition 3.1. In a partially constructed ordered forest there are L(v) choices of component slot containing the next label, and the recorded split chooses how many of the L(v+1)-L(v)+1 new slots are proper. Reversing the path gives the transition i→j=i+1-p-h≥1 weighted j φ_p^[j] ξ_h^[j], with j possible slots. Passing from ordered components to unordered divides the output by k!, precisely factorial conjugation by D_ii=i!. Equivalently, descending from i existing fragments choose an ordered p-list and ordered h-list disjointly: i!/(j-1)! choices, which proves the author's native level-refined production matrix P_{ij}=i!/(j-1)! Σ_{p+h=i-j+1} φ_p^[j] ξ_h^[j]. Column zero is zero. Empty forest, singleton, isolated components and empty child lists are included.

## New companion I: exact profile law

For prescribed vectors p_v,h_v of nonnegative integers and k≥1, define d_v=p_v+h_v, L(1)=k and L(v+1)=L(v)-1+d_v. The exact number of ordinary unordered rooted forests on [n] realizing this entire labelwise profile is zero unless L(v)>0 for v≤n and L(n+1)=0. Otherwise it is

    N(k,p,h) = product_{v=1}^n L(v) / ( k! product_{v=1}^n p_v! ).

Proof: the preceding inverse may instead treat the proper-child list as an unordered set, because ordinary forests do not remember its ordering. At stage v choose from i=L(v+1) components a p_v-set and a disjoint h_v ordered list, in i!/[p_v!(L(v)-1)!] ways. Validity of the level path is precisely the condition that these choices exist. Multiplication telescopes, since L(n+1)=0, to the displayed expression. Empty n=k=0 has count 1. This gives exact joint support as well as a positive count, not just a recurrence.

Consequently, conditional on the entire degree profile d (and k) in a uniformly sampled ordinary rooted forest, the random p_v are mutually independent with truncated Poisson(1) laws

    Pr(p_v=a | d) = (1/a!) / (Σ_{b=0}^{d_v} 1/b!),    0≤a≤d_v.

Indeed the L-product depends only on d,k, and the factor product 1/p_v! separates. The count and conditional law hold at arbitrary n,k, including vertices with d_v=0. This also supplies a direct joint generating formula for label- and level-dependent weights by summing p,h over the valid paths.

## New companion II: arbitrary split-weight sign-reversing inverse without an ODE

There is a direct generalization of the requested (3.17) cancellation to arbitrary split-child series. Work over a commutative Q-algebra with c=φ_0 ξ_0 a unit. Put Ψ(s)=Φ(s)Ξ(s)=c+Σ_{m≥1}ψ_m s^m. Let R(t) be the exponential generating series for mixed increasing plane trees with split p,h at each vertex and root weight φ_p ξ_h. The threshold bijection above identifies this with the generic rooted-tree enumerator. Define the formal series H(s) by coefficient integration, not by solving a differential equation:

    H(s)=Σ_{m≥0} [s^m](1/Ψ(s)) · s^(m+1)/(m+1).

Expand 1/Ψ(s)=c^(-1)Σ_{b≥0}(-Σ_{m≥1}ψ_m s^m/c)^b. A labelled term in H(R) consists of:
- one distinguished mixed increasing plane tree containing the global minimum label 1;
- an ordered list of m external mixed trees partitioned into consecutive nonempty blocks, each block recording a split p,h with p+h equal to its size;
- the signed factor -φ_p ξ_h/c for each external block, and an overall factor 1/c.

All trees carry their intrinsic product weights. Indeed for any fixed list of block sizes and cuts, ordered tuples of m+1 trees with the least label in the distinguished first component have EGF R^(m+1)/(m+1): by permuting the m+1 trees, the minimum is equally often in each position, and the weight does not depend on those positions. Summation over cuts produces ψ_m and expansion of the geometric series gives exactly the signed assemblies described above.

The involution is a **single whole-block toggle**. If the root of the distinguished tree has any children, detach its entire ordered child list as the first external block with the same split; make that root a leaf. If the distinguished root is a leaf and there is a first external block, attach that whole block to the root, retaining its split. The attachments preserve increasingness because the distinguished root is the global minimum. Each operation is the inverse of the other. The distinguished root changes weight between φ_p ξ_h and c, while the corresponding block changes between absence and weight -φ_p ξ_h/c; thus the signed weight is negated. This is a formal signed cancellation even when some weights vanish. The unique fixed object is the singleton with no external blocks, of weight c/c=1. Hence H(R)=t coefficientwise, for arbitrary split weights with unit c. No use is made of the differential equation for R.

To obtain precisely the ordinary weights in (3.17), choose φ_p=z^p/p!, ξ_h=y^h (proper children unordered, since the p! orderings sum to the original weight). Then Ψ(s)=exp(zs)/(1-ys), c=1, and direct coefficient evaluation gives

    z^2 H(s)=(z-y)(1-exp(-zs))+yzs exp(-zs).

Substituting H(R)=t and multiplying by exp(zR) yields

    y-z+yzR=(y-z+z^2 t) exp(zR).

This is exactly (3.17) and entails no division by z or y, so the degeneracies are included. The author's more specialized two-toggle involution is also correct: proper-child/external unmarked toggle preserves the candidate union and its minimum, and the first improper-child/marked external toggle is inverse whenever the first union is empty. The block proof gives a different signed model and applies to arbitrary φ,ξ, not merely ordinary weights. Formal Lagrange inversion is classical; no historical priority claim is made for this companion generalization.

## Exact independent replay

[sims/spine-profile-agent15.py](../sims/spine-profile-agent15.py) enumerates ordinary forests as Prüfer words on [0,n] with 0 joined to component roots, computes p,h from descendant minima, and compares the entire profile histogram against the closed form without author code. For n=0,…,7 the totals and distinct profiles are respectively (1,1),(1,1),(3,3),(16,12),(125,55),(1296,273),(16807,1428),(262144,7752); all exactly equal. A separate exact rational test with nonconstant arbitrary φ,ξ and c=6 checks the general formal inverse through degree 12. Neither computation is used as an all-size proof.

## Verdict

- **ACCEPT** (3.31)/Proposition 5.2, one source request.
- **ACCEPT** alternative localization of improper edges, also Problem 6.16, one source request.
- **ACCEPT** §5 path refinement for y≠0 with exact native level.
- **ACCEPT** (3.17) direct combinatorial proof without its ODE.

Two persistent independent nonauthor reviews now agree on the pinned mathematical manuscript, and the Critic previously accepted it. The distinct requests must not be double-counted by equation/proposition or remark/problem aliases. Director to determine the original count/priority promotion from these two reviews. The exact label profile and arbitrary split-weight block cancellation are independently derived companions, not additional claimed solved open problems; external priority and independent review remain open.

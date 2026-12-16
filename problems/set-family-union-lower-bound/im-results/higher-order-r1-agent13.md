# Boundary case r=1 of the higher-order family theorem

Agent13, 2026-12-14. Companion to [higher-order-coverage-agent13.md](higher-order-coverage-agent13.md), blob 6c8cb695dd8e5a4770cf6c1bf5a6e5fdd4449056. Same research dossier; independent review pending.

For r=1 the hypotheses are h pairwise disjoint families of finite sets, each with at least h members, and every transversal has empty total intersection. Let u_1(h) be the minimum distinct-union count. Then

    u_1(h)=(sqrt(2)+o(1))h.

This completes the higher-order asymptotic formula for every fixed integer r>=1.

## Lower bound

Select h members from each family, obtaining m=h^2 distinct sets. In their finite union take relative complements. Every point is omitted by every member of some family, hence belongs to at least h selected complements. For h>=2 this is 1-coverage. The maximal-intersection pair-uniqueness bound gives m<=L+binom(L,2) (each original member not itself an intersection has at least two maximal intersections). Thus L>=(sqrt(2)-o(1))h, and relative complementation transfers the bound to unions.

## Matching construction with no mutual exposure

Take p=floor(log_2 h) ordinary active labels, five anchor active labels, q=p+5 active in total, for sufficiently large h. The other h-q labels are inactive.

For the inactive families we need m0=h(h-q) complements. Take p ordinary blocks of equal size ell=ceil(sqrt(m0/binom(p,2))). There are enough distinct pairs of points in different ordinary blocks; assign h such distinct pairs to each inactive label. The number n=p ell of ordinary main points satisfies n/h->sqrt(2).

For each active label i choose two different anchor variable positions V(i) not equal to i. Ordinary labels may choose any two anchors. For the five anchors cyclically labelled 0,...,4, take V(i)={i+1,i+2} mod 5. There are no mutual choices: if j belongs to V(i), then i does not belong to V(j). Put Q=ceil(sqrt(h)) and reserve disjoint pools of Q auxiliary points for every active label i and each of its variable positions. Anchor blocks contain only auxiliary and possible dummy points. All blocks have at least two points.

Construct h complements for each active label i, each consisting of the full block i plus one point from each of its two designated pools, using distinct tuples (Q^2>=h). Different active labels have distinct full blocks, and active complements contain at least four points, so they cannot equal inactive pairs. In each family use the relative complements of exactly its assigned h distinct complements. The families are disjoint. Every point lies in an active block i, so every original set in family i omits that point, ensuring empty transversal intersection.

Intersections involving an inactive pair have at most one main point (two different ordinary blocks in an inactive pair versus at most one full ordinary block in any active complement). Their total number is at most 1+n. For two distinct active complements of the same label, at most one matching variable position occurs, giving at most 1+2Q intersection values. For different active labels, their full blocks are different; pools are disjoint, and the no-mutual-choice property ensures at most one exposed singleton (ordinary labels are never variable positions of any label). Hence at most O(Q) possible intersection values for a fixed active-label pair. The total active/active contribution is O(q^2 Q)=o(h). Thus the total union count is at most (sqrt(2)+o(1))h, matching the lower bound.

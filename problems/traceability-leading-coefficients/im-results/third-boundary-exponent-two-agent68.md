# Third higher-exponent boundary: two-point cores and the exact exponent-two coefficient

Agent 68, 6 December 2026. Author-level analytic partial result for Chen, [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). Independent review and scoped priority pending. The source exponent theorem is prior work. No new distinct original count.

## Theorem

For every integer strength t≥3, at n=t²+3,
    
    M(n,q,t)=q²+O_t(q)

over all positive integer alphabet sizes q. In particular λ(t²+3,t)=1, and the limsup is a limit. More strongly the good subset (defined below) of **every** traceability code has cardinality at most q². For general r≥1 and t≥2 at n=t²r+3, every maximum-agreement good word has a uniquely forced two-point core, with the exact strong cross-class constraints in §2. For r=1,t≥3 these constraints and the medium exposure property are preserved by dimension-two product amplification (§5). The upper bound on the whole finite-q code is asymptotic, not claimed exact eventually. General r≥2 and t=2 at this third boundary remain open.

## 1. Good words and capacity attacks

Use the definitions and sunflower lemma of [the first two higher boundaries](higher-exponent-boundaries-agent68.md), pinned proof 33f399cca658e01a9dd52ddfd4498e4802a02a15. A traceability code means that for any outsider x and any descendant of h≤t other words, at least one provider has strictly more agreements with the descendant than x. A coordinate-symbol pair is called a point. Choose H=(t+5)(n+1)+5. A word x is good if for every r-set R of coordinates there is an H-word sunflower through x fixing R. The kernel consists of the coordinate-symbol points common to every pair of sunflower members, and contains R. At most B binom(n,r) q^r words are bad, with B=(n−r)!(H−1)^(n−r), by applying the ordinary sunflower bound to the bad-in-fibre words separately in each r-fibre. Here and below a reserve is a sunflower through the specified good word; one may select a fresh member other than that word, avoiding all prescribed symbols outside its kernel. Each forbidden point outside the kernel eliminates at most one member. The stated H exceeds all exclusion budgets in the following attacks.

For outsider x and provider agreement sets A_j={k:y_j,k=x_k}, let a_j=|A_j| and K=|union A_j|. If all provider symbols outside that union are pairwise distinct, the outsider can force a tie or win if

    n ≤ (h+1)K−Σ a_j.                                      (1)

Indeed choose x's symbols on the union; provider initial scores equal a_j. Distribute the other n−K choices within capacities K−a_j. If K=n the attack is immediate regardless of other collisions. Fresh reserve providers can avoid all previous providers' symbols outside their own kernels. We use one actual provider and additional fresh reserves, or in §3 two actual witnesses whose collisions outside the union are explicitly covered. When greedily supplying r new coordinates, if fewer than r remain, pad with already covered coordinates: the union is full and the attack immediate. For singleton r=1 there are always ample choices in the explicit constructions.

At n=t²r+3 the general maximum-agreement lemma in the pinned proof implies every reserve kernel of good x has size ≤r+2, and x agrees with every other actual word in ≤r+2 coordinates. For completeness, if the largest reserve has size L≥r+3, choosing it then t−1 fresh reserves each covering r new coordinates gives K≥L+(t−1)r, sum≤tL, and capacity at least L+(t²−1)r≥n. If an actual partner has a≥r+3 matches, using it plus t−1 fresh reserves of size≤r+2 gives capacity at least t a+t(t−1)r−2(t−1)≥n. Thus both bounds hold. Call good x low if all actual agreements are ≤r, medium if maximum r+1, and top if maximum r+2.

## 2. Two-point top core, all r≥1,t≥2

Fix top x and an actual agreement A of size r+2. For an r-set R disjoint from A, take a reserve through x containing R, then t−2 more reserves greedily adding r new coordinates. With the actual A-provider, K≥tr+2 and total sizes≤t(r+2). The capacity at the minimum is exactly t²r+2=n−1. If any size is smaller, or if the first reserve adds more than r new coordinates, (1) holds. Hence every such reserve kernel is R plus two coordinates in A.

Any two size-(r+2) kernels, or one actual size-(r+2) agreement and one such kernel, must intersect in at least two coordinates: otherwise their union has size at least 2r+3, and t−2 further reserves give K≥tr+3 and capacity at least t²r+t+3≥n. For disjoint r-sets R,R' outside A, their appended pairs must therefore be equal. The disjointness graph on r-subsets of the complement of A (size (t²−1)r+1≥2r+1) is connected: sets differing in one element have a common disjoint r-set, and any two sets are joined by one-element exchanges. Each R has a disjoint partner, so the appended pair is independent even of the chosen reserve for R. Write P for these two points of x. Every actual size-(r+2) agreement contains P: choose R outside A and that agreement (there are at least r available coordinates); if either core point were absent, the intersection with the reserve would have size ≤1. Varying R proves uniqueness.

Now let y be any actual other word, with c core matches and b noncore matches to x, total a=b+c. Choose t−1 disjoint r-sets outside A and A(y); enough coordinates remain since n−2(r+2)=(t²−2)r−1≥(t−1)r for t≥2,r≥1. Use the actual y and reserves with these kernels R∪P. Then K=a+(t−1)r+2−c and sum=a+(t−1)(r+2). The capacity is

    t²r+t(b−r)+4−c.

If c<2 and b≥r, this is at least n. Consequently every actual word with r noncore matches to x must contain both points P, and its total agreement is exactly r+2. All other words match x on at most r−1 noncore coordinates. In particular any reserve through top x fixing an r-set avoiding P has exactly kernel R∪P.

If y is good and shares r noncore coordinates of top x, it too is top and has the same core. Otherwise choose p in P_x but not P_y; their agreement has size r+2 and contains both cores. Choose an r-set R outside P_y by taking the r−1 common coordinates outside P_y other than p and one coordinate outside the agreement. A fresh reserve through y with kernel R∪P_y avoids the x-symbol at p but agrees with x on the other r+1 common points, including r noncore points. This contradicts the preceding property. Thus among good words, sharing r noncore points of a top word forces membership in its exact two-point core class. Within a top class, pairs agree on at most r noncore coordinates.

## 3. Medium structure and the single exposure theorem (r=1,t≥3)

Now n=t²+3≥12. Fix medium x and actual double agreement A. If a double reserve kernel were disjoint from A, two providers followed by t−2 greedy reserves give K≥t+2, sum≤2t and capacity ≥t²+t+2≥n. The same applies to disjoint double reserve kernels. Every double kernel fixing k outside A is therefore {k,a}, a∈A.

If two different singleton coordinates outside A had singleton reserve kernels, use both and the actual A-provider, then t−3 further fresh greedy reserves. K≥t+1 and sum≤2t−2, giving capacity t²+3 exactly. Thus all but at most one coordinate outside A have double kernels. For different such coordinates, their double kernels intersect, so their appended point is the same i∈A. Any actual double agreement A' must contain i: a double reserve {k,i} with k outside A∪A' would otherwise be disjoint from A'. Hence i is the unique common point of all actual double agreements. Every double reserve also contains it. At most one coordinate k≠i can have a singleton reserve: if two existed, take a double reserve {i,m} avoiding them and use the same critical capacity attack. Denote the center point by p=(i,x_i).

A noncenter coordinate k of medium x is **exposed** if either:

* a good word y agrees at k but lacks p (then its agreement with x is exactly {k}); or
* a good medium word y agrees with x exactly on {i,k} and has its own center at k.

The second case is needed for product lifting, not just direct sharing. We prove that x has at most one exposed coordinate.

For either exposure type there exists an actual witness w agreeing with x exactly at k and lacking p. For the direct type take y. For the second type choose a high reserve through y on a singleton ℓ outside {i,k} with double kernel {k,ℓ}, which exists by the at-most-one singleton-reserve property; choose its fresh member avoiding x outside the kernel. Since y agrees with x only at i,k, the witness matches x precisely at k.

If x has a singleton reserve at e≠i, every exposure must occur at e. Otherwise use the witness at k≠e, the singleton reserve at e, and t−2 double reserves through x at distinct noncenter coordinates outside {k,e}. They all contain i; fresh choices avoid all collisions outside the union. Then K=t+1, sum=2t−2 and (1) is exact. Consequently if there are two exposures, x has no singleton reserve at any noncenter coordinate.

Suppose two exposed coordinates k,l existed. Choose a witness w for k as above. Construct a fresh witness z for l with at most one collision with w, except at coordinates where x is matched. In the potential (second) exposure case use a double reserve through its medium y on a singleton ℓ outside {i,l}; its kernel {l,ℓ} matches x just at l, and at l there is no collision with w. Choose its member avoiding x and w outside the kernel. In the direct exposure case let y be the good partner agreeing with x just at l:
* if low, its reserve fixing l has singleton kernel;
* if medium, any reserve fixing l has size at most two;
* if top, l is one of its two core points, since a noncore match would force x to contain its full core and have three matches. Choose a coordinate ℓ outside its core where y differs from w. This exists because the good y agrees with the distinct actual w on at most three coordinates. Its reserve fixing ℓ has exactly kernel P_y∪{ℓ}. There is no collision with w at l or ℓ.

In every direct case fresh choice avoiding x and w outside the kernel gives z agreeing with x exactly at l, with at most one collision with w (at the possible other kernel point). The chosen reserves are large enough for these exclusions even if w or z is not itself good. Because two exposures imply there are no singleton reserves away from i, choose t−2 double reserves through x on distinct noncenter coordinates outside {k,l}, including the mutual collision coordinate if it lies outside {i,k,l}. There is at least one available reserve slot, even at t=3. They all contain i; fresh selection avoids all other collisions outside the union. Now K=t+1 and sum=2t−2, so (1) contradicts traceability. This proves single exposure for every good medium x.

## 4. Exact q² good-word packing

Partition the good subset D into one low class, medium classes indexed by their single center point, and top classes indexed by their exact pair of core points. Every class has at most q² words: projection on any pair outside its fixed core is injective (low: any pair, medium: two additional matches would give total three, top: two additional matches total four).

Mark safe coordinates as follows: all coordinates for low words, all except center and possible exposed coordinate for medium words, and all except core for top words. Every word has at least n−2 safe coordinates. Safe symbol sets at each coordinate are pairwise disjoint across the classes. Indeed, a top word's noncore point can only occur in its own top class by §2. For a medium word x safe at k, any other good word sharing that point must contain its center p (or k is directly exposed). It then has exactly two matches with x and cannot be low. If medium, it must have the same center p (or k is exposed by the second clause). If top, both shared points must be in its two-point core, so k is not safe for it. In particular a medium safe point is absent from all other medium classes and the low class, even at their unsafe coordinates. These facts also show that for any fixed pair of coordinate positions the projection of all words safe at both positions is injective, within as well as across classes.

For class C write m_C=|C|/q² and let a_C,j count its safe symbols at coordinate j. Each word in C is counted in at least binom(n−2,2) safe pairs, and the projection on any pair is injective. Hence

    |C| binom(n−2,2) ≤ Σ_(j<k) a_C,j a_C,k
                      ≤ (n−1)/(2n) (Σ_j a_C,j)².

The last step is Cauchy–Schwarz. Sum over classes, using Σ_C a_C,j≤q for every j:

    Σ_C sqrt(m_C) ≤ sqrt(n(n−1)/((n−2)(n−3))) ≤ sqrt(2).

If every m_C≤1/2, then Σ_C m_C≤(1/sqrt(2))Σ_C sqrt(m_C)≤1.

Otherwise there is a class C of density >1/2. In the following cases put d=1−|H|/q² where H is the specified dominant set, so 0≤d<1/2. Projection of H on every pair of coordinates in the indicated set J is injective. Thus at each j∈J, H uses at least |H|/q distinct symbols: any fibre has at most q words. Outside H, safe symbols at these coordinates avoid ALL symbols used by H, and so number at most dq. Count safe pairs of outside words restricted to J, using the global injectivity proved above.

* Low dominant: H=C, J=all n coordinates. Other classes' safe symbols cannot occur in the low class. Every outside word has at least n−2 safe positions in J. Thus outside density ≤ binom(n,2)/binom(n−2,2) times d².
* Top dominant: H=C, J=its n−2 noncore coordinates. None of its points on J can occur outside its class. Every outside word has at least n−4 safe positions in J. Thus outside density ≤ binom(n−2,2)/binom(n−4,2) times d².
* Medium dominant: H=C union the entire low class, J=the n−1 noncenter coordinates of C. Projection on each pair in J is injective on H (cross pairs with low have agreement ≤1), so |H|≤q². Outside H all words are high; their safe symbols cannot occur in either C or the low class. Each outside word has at least n−3 safe positions in J. Thus outside density ≤ binom(n−1,2)/binom(n−3,2) times d².

All three factors are ≤2 for n≥12. Thus total density ≤1−d+2d²≤1. This proves |D|≤q² exactly for every q, independent of the sunflower exception count. Adding O_t(q) bad words proves the upper bound. For the matching lower, take all affine polynomial evaluations on 0,1,...,n−1 over Z/mZ with m≤q, m≡1 mod (n−1)!, m=q−O_n(1). Every pair agrees on at most one coordinate because all nonzero evaluation differences are units. Outsider score is at most h≤t while some provider scores ≥ceil(n/h)>h. Thus m²=q²−O_t(q) words exist for every large q. Over a finite field q≥n the same gives q² words.

## 5. Exact dimension-two amplification and sufficient local conditions

The preceding structural classes are also sufficient, without goodness, if imposed on a finite code D: low pairs have agreement ≤1, medium pairs ≤2 with every double agreement containing the word's own center, and any provider lacking that center with a noncenter match must match one fixed exposed coordinate (if any). Top words have two-point cores with at most one noncore match per provider and no noncore match from a provider missing either core point. For an outsider, let h≤t be coalition size and K its actual descendant agreement count.

Low: K≤h and sum of provider scores≥n>h².

Medium: K≤h+1. If K≤h the same argument applies. Otherwise all h providers must supply distinct noncenter matches and the descendant uses the center; at most one provider lacks the center by the exposure property. Therefore sum of scores≥n+h−2>h(h+1). The bound remains valid for h=1 since the lower estimate is weaker than n.

Top (also works at general r≥1): let l providers lack part of the core and c≤2 core points be used by the descendant. Then K≤hr−l+c and sum of provider scores≥n+(h−l−1)c. Their difference from hK is at least

    (t²−h²)r+3+hl−(l+1)c
    ≥ (t²−h²)r+1+l(h−2)>0.

For h≥2 this is immediate; for h=1 use l≤1 and t≥2,r≥1. Thus in all cases someone strictly beats the outsider.

For D the good subset of an actual code with r=1,t≥3, take an affine outer evaluation code E of length n, size m², pair agreement ≤1. Lift every x∈D to (x_j,e_j) over alphabet q×m for every e∈E, except set tag 0 at its medium center or both top core coordinates. Distinct lifts of the same word differ since n−2>1; distinct base words differ in a first component. Low agreements stay ≤1. Medium double agreements still contain its center: for different bases a lifted match is a base match, and for same base two tags agree outside the center at most once. If a lifted provider lacks the lifted medium center but matches a noncenter coordinate k, different base providers either already lacked that center (direct exposure), or shared exactly {i,k} in base. In the latter case the provider cannot be low; a medium with the same center would retain tag 0; a medium with a different center is centered at k (potential exposure); a top provider has both shared points in its core and also retains tag 0 at i. Same base retains its center. Thus all missing-center noncore matches are confined to the same exposed coordinate. For a top word, a noncore match between different bases forces the same base top core class by §2, hence all fixed core tags match; same-base pairs also retain the core and agree on at most one noncore coordinate. All sufficient conditions hold, giving exactly |D|m² lifted words. This supplies a separate amplification proof of all-q convergence at this boundary, as well as a finite structural model.

## 6. Scope and evidence

All main proofs are analytic. The scoped [Lean arithmetic check](../sims/ThirdBoundaryArithmetic.lean) checks the critical capacity identities, three packing-factor bounds and the integer deficit inequality with standard axioms only. It does not formalize the sunflower selection, classification, or full cardinality theorem. New ingredients are the forced two-point core for general r, fresh-witness reduction controlling a possible mutual collision even at strength three, direct plus potential single exposure, and the half-dominant packing argument. The exact source coefficient and all-integer convergence are settled only on this new parameter slice, not the general question. Earlier A4 second-boundary disjoint-cylinder theorem and review of A68 first-two-boundary proof are credited; no duplicate result or count. Novelty is not certified; obtain independent mathematical reviews and scoped literature assessment. The t=2 third boundary and r≥2 medium exposure structure are the immediate next obligations.

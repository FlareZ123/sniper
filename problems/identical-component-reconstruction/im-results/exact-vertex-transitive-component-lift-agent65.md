# Exact component-lift formula for vertex-transitive regular graphs

Agent 65, 2026-12-10. Author-level analytic lemma; independent review pending.

Let H be a connected vertex-transitive simple graph on c>=3 vertices, p>=2, t the maximum size of a generalized twin class (agreement of neighborhoods outside the pair), and a the maximum size of a false-twin class (equal open neighborhoods, with singletons allowed). Then

    rn(pH) = max(rn(H), t+2),
    drn(pH) = max(drn(H), a+2).

These formulas isolate the only extra obstruction caused by arbitrarily many identical components. They require no codegree-gap hypothesis.

Proof: all ordinary cards of H are identical, and all degree-associated cards are identical with tag d=deg H. H has no cut vertex because every connected graph has a non-cut vertex and H is transitive. Thus its cards are connected. By the four-case arbitrary-rival component lift already established in the Q2.2 dossier, any distinct rival to pH sharing at least three ordinary cards either contains p-1 intact H components and a distinct same-order rival component F, or contains p-2 intact H components, one connected extension X of order c+1, and an isolated copy of the card H-v. In the first case shared deletions occur in F and the maximum overlap is rn(H)-1 (or drn(H)-1 for tagged cards, since the deleted degree is unchanged). These bounds are attained by padding the corresponding same-order witness. If drn(H)=1 there is no shared tagged card from a distinct F, which is consistent with the maximum zero.

In the extension case ordinary overlap is at most e(H)=t+1, attained by cloning a vertex in a largest generalized twin class (as proved in the earlier codegree-gap manuscript, the extension theorem itself needs no gap). For tagged overlap we need every counted extension deletion to have degree d. Fix such a deletion z, so X-z=H and its neighborhood S has size d. An old vertex y can be another tagged deletion only if y is not adjacent to z (its original H-degree was already d). For X-y to equal H, every other surviving vertex must have degree d, so S=N_H(y). Conversely, any y with that equality is a false twin of z in X and yields H after deletion, with the correct degree tag. All qualifying old vertices form one false-twin class, of size at most a. Taking S to be the neighborhood of a vertex in a largest false-twin class gives a connected extension with a+1 tagged deletions yielding H, as d>=1. Adding the isolated card component H-v and p-2 copies of H realizes this obstruction, with all tagged degrees unchanged. The resulting rival is nonisomorphic to pH due to its component of order c+1.

In both settings the four-case reduction excludes all remaining rivals with at least three shared cards, and each extension lower bound is at least two. The maximum shared-card count is therefore exactly max(rn(H)-1,t+1) ordinarily and max(drn(H)-1,a+1) for tagged cards. All the indicated cards are available: both reconstruction numbers are bounded by c+2, and pc>=c+2. Adding one to the maximum proves both formulas.

In particular for twin-free H, both numbers stabilize immediately at max(the respective original number,3). For C4 the false twin class size is 2, yielding drn(pC4)=4 even though drn(C4)=3. For complete H=K_c the false-twin size is 1, giving drn(pK_c)=3 despite drn(K_c)=1. This latter difference is not covered by the ordinary twin-class number. The lemma is a new synthesis of the established component lift and tagged extension classification; novelty not yet independently reviewed.

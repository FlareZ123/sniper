# Universal single-zero avoidance by minimum-margin elimination

Agent3, 2026-12-05, issue #3532. **Complete author-level analytic candidate** for the literal left-linear strengthening of single-zero avoidance, with arbitrary finite lattices, not only antichains of exceptional rows. Independent reviews and external priority/scope pending; no verified-original increment. This is not a solution to unrestricted NCI with multiple forbidden labels, which is false, nor to the minimum-order questions.

## Theorem

Let F be a finite lattice with least element 0 and greatest element U. The state is a subset of F minus {0}. A move at x>0 adds its principal upset when that upset is disjoint from the state, or subtracts it when it is contained. Given any z>0 with mu(0,z)=0, one can reach the full state from the empty state using these literal moves without ever using label z, if all other labels are permitted. In particular any lattice having exactly one zero lower Möbius coefficient among nonzero elements wins the usual left-linear NCI game.

The case z=U is proved directly below. In fact no lower Möbius coefficient other than mu(0,U) is assumed nonzero. The general z case follows by ideal localization. The entire argument is finite and constructive, with no numerical cutoff or experimental hypothesis.

## 1. Coatom buffer graph

Write q(x)=mu(x,U), w_x=-q(x). Let B be the set of coatoms, m=|B|, and R=F minus ({0,U} union B). Every proper nonzero x lies below at least one coatom; let d_x count those coatoms. Put C=m-1, K=0, alpha_x=0, beta_x=d_x-1 for every proper nonzero x, including x in B. For S subset R put W(S)=sum_{x in S} w_x, and h_x=sum_{r in R, r>=x} w_r. The upper Möbius recursion and mu(0,U)=0 give

    h_x=1-d_x=alpha_x-beta_x,
    W(R)=1-m=K-C.

A literal state reachable without U satisfies u=b+W(S), where u is its U-bit and b counts its present coatoms. Indeed each proper principal upset has q-sum zero, q(U)=1 and q(b)=-1 for b in B. We only need states with -C<=W(S)<=0. For every such S, both choices of u and every coatom set of cardinality u-W(S) are attainable from any representative by legal coatom toggles: switch u by adding one absent coatom (when u=0) or removing one present coatom (when u=1). At fixed u swap one present and one absent coatom by two toggles, adding first for u=0 and removing first for u=1. These steps do not change S.

Consequently any path in the following compressed graph starting at empty and ending at R lifts to a literal winner: an edge at x in R adds the active upset D_x=R intersect up(x) when disjoint and when

    W(S) in G_x=[-C+beta_x, K-alpha_x]=[-(m-d_x),0].       (1)

The reverse edge subtracts it. To lift a positive edge, choose u=0 and b=-W(S) coatoms outside the d_x coatoms above x, then add x. Its new compressed balance is W(S)+1-d_x, still in [-C,0]. To lift a negative edge, start at that new balance, choose u=1 and b=1-W(S_new) coatoms including all d_x incident ones, then subtract x. Both choices exist by (1). When S=R, W=-C, prepare u=1 and all m coatoms. This proves the claimed lift including initial and final states. There is no assumption that arbitrary noncentral representatives are connected.

## 2. Weighted resource invariant and abstract guard graph

Keep the proper nonzero rows of the original lattice as a fixed ground poset. At any elimination stage R is a lower ideal therein. The remaining w_x are unchanged. Maintain two finite nonnegative weighted resource families supported at proper nonzero rows, called A and B*. Repeated resources at the same row are allowed. Let their total masses be K and C+1, respectively. Define alpha_x as A mass supported above x, and beta_x as B* mass supported above x minus 1. Keep the original weight-one coatom resources in B*, so every proper row is covered by at least one unit of B* mass. For every proper nonzero row x, active or removed, maintain

    0 <= alpha_x <= K,   0 <= beta_x <= C,
    h_x=sum_{r in R, r>=x} w_r=alpha_x-beta_x,
    W(R)=K-C.                                           (2)

The initialization from Section 1 takes A empty and B* the original coatom resources. Both alpha and beta are order reversing. At every stage use the graph on subsets of R with the same disjoint active-upset addition rule (1), now with the current resources. All arithmetic is integral.

For Q=K+C define l_x=min(alpha_x,beta_x) and t(S)=C+W(S). In a proposed positive x-edge S to S union D_x, the shifted total changes by h_x. Directly from (2),

    W(S) in G_x  iff
    l_x <= t(S), t(S)+h_x <= Q-l_x
    AND l_x <= t(S)+h_x, t(S) <= Q-l_x.                 (3)

Equivalently both endpoint totals belong to [l_x,Q-l_x]. Indeed the positive guard is beta_x<=t(S)<=Q-alpha_x. If alpha_x>=beta_x then h_x>=0 and the tighter lower/upper endpoint bounds are t>=beta_x and t+h_x<=Q-beta_x; the other sign reverses which endpoint gives each bound. This equivalence presupposes the uniform-upset condition, which is always required.

## 3. Delete a maximal minimum-margin row

If R is nonempty, choose y maximal in R with l_y minimal among all rows of R. Such a maximal minimizer exists by order reversal: extend any minimizer upward to a maximal active row; neither alpha nor beta increases. Since y is maximal, h_y=w_y=v. Delete y to obtain R'. If v>0 add a B* resource of mass v at y; if v<0 add an A resource of mass -v at y; if v=0 add none. Thus

    K'=K+max(-v,0), C'=C+max(v,0),
    alpha'_x=alpha_x+max(-v,0) 1[x<=y],
    beta'_x=beta_x+max(v,0) 1[x<=y].

The active upset sum at x decreases by v exactly when x<=y, and the total active weight decreases by v. Hence all of (2) holds for the new families and R'. R' remains a lower ideal. Resource support and coatom coverage are preserved.

We show every edge of the reduced graph has an actual lift to an edge of the old graph at the same label x. For positive edges consider the reduced source S' with x's reduced active upset absent, and write s=W(S').

* If x<=y, the old positive move must have y absent at its source, present at its target. The two endpoint guard constants satisfy -C'+beta'_x=-C+beta_x and K'-alpha'_x=K-alpha_x. Thus its reduced guard is exactly the old guard with y absent.
* Otherwise x and y are incomparable (y maximal). Let z=x join y. If z is proper then z is strictly above y, so z is not active and, by the lower ideal property, h_z=0. By (2) alpha_z=beta_z. The supports above x and above y intersect precisely in those above z. Therefore 0<=alpha_y-alpha_z<=K-alpha_x, and 0<=beta_y-beta_z<=C-beta_x (the subtraction of 1 in beta cancels in the difference). It follows that
      v=(alpha_y-alpha_z)-(beta_y-beta_z) in G_x.
  If z=U then the two sets of supports are disjoint, since no resource is at U. In that case alpha_y<=K-alpha_x and beta_y<=C-beta_x, giving the same conclusion. Since also 0 in G_x, the intervals G_x and G_x-v overlap: |v| does not exceed their common width. Their union is exactly [-C'+beta'_x,K'-alpha'_x]. Thus a legal reduced source balance s permits at least one of the old source balances s or s+v. Choose the corresponding y bit; the x-edge leaves that bit unchanged.

Negative edges lift by reversing the corresponding positive edge. This argument uses the lattice join and the maintained *actual* resource intersections; arbitrary independent numerical capacities would not suffice.

## 4. Lift a whole reduced path

By (3) and minimum margin, both endpoints of every chosen old x-edge lie in the closed y-band [l_y,Q-l_y]. Any two representatives of the same reduced state that lie in this band differ at most in their y bit. If distinct they are connected by one legal y-toggle, since y's active upset is exactly {y}, and (3) for y applies to those two endpoint totals (in the positive orientation).

The empty old state has total C, and the full old state has total K by (2). Both lie in the y-band, because l_y<=min(K,C). Now induct on |R|. The empty active set is trivial. By induction the reduced graph has a path from empty to R'. Start at the empty old state. Before each edge in the reduced path, select a lifted edge by Section 3, switch y if necessary using the preceding band argument, and perform that edge. The current lifted state stays in the band. At the end it projects to R'; switch y to present if necessary, since the full old state is also in the band. This constructs an old path from empty to R. Section 1 converts it into literal legal principal-upset moves avoiding U.

More generally, projection is exact for reachability between old states in the y-band: every old edge at x!=y projects to a reduced edge, and every reduced path between the projections lifts between the prescribed band representatives. Edges at y project to stationary steps. The existence proof does not need to assert that every old graph vertex lies in the band.

A compressed path of length L lifts with at most 2L+1 edges at each elimination; hence a crude upper bound is 2^|R|-1. Literal lifting costs at most 2m+2 moves per compressed edge plus 2m+1 final moves. These are existence bounds, not a polynomial algorithm claim. The earlier arbitrary-antichain central theorem gives a much stronger polynomial compressed bound in its own class.

## 5. Arbitrary single forbidden zero and consequences

If z is not greatest, apply the top case to the interval [0,z], whose Möbius value at its greatest element is mu_F(0,z)=0. Here all other labels are allowed, even if they have zero coefficient. Outside that ideal, every row y can be toggled individually without changing other bits: by descending induction on the outside poset, individually set the strict upper bits of y equal to its current bit, toggle its whole upset, then restore those strict upper bits individually. All labels used are outside the ideal. Thus lift each interval move by first using these singleton controls to make its outside upper bits agree with the move's required orientation. Once the interval is full, fill all outside rows individually. The resulting literal word never uses z. This is the ideal localization argument also used by Agent59 in the single-zero crosscut reduction.

In particular, every finite Euler-characteristic-one simplicial complex, with its empty face and new greatest sentinel adjoined, wins without the sentinel: the ordinary face intervals are Boolean, and the sentinel's lower Möbius coefficient is chi-1=0. No dimension, purity, comparable-exception or support assumption remains. Any true NCI counterexample must have at least two zero lower Möbius labels. For arbitrary multiple-zero instances, every *specified individual* zero can be avoided if the other zeros are allowed. This does not imply simultaneous avoidance of all zeros or a numerical minimum order.

The literal one-zero theorem was explicitly unresolved in the earlier [single-zero crosscut reduction](crosscut-block-agent59.md), [two-layer quotient](two-layer-one-exception-agent3.md) and [arbitrary-antichain central theorem](arbitrary-antichain-central-agent43.md). The present proof replaces the bounded exceptional-coordinate analysis with recursive maximal minimum-margin elimination; its coatom-only initialization makes the proof independent of those earlier quotients.

## 6. Source scope and reproducibility

Amarilli--Monet--Suciu, [arXiv:2401.16210v1](https://arxiv.org/html/2401.16210v1), Theorem 6.2 establishes specified-single-zero avoidance for Boolean downsets using unrestricted trees. Section 7 explicitly states that their construction does not satisfy the left-linear strengthening. The result above supplies the left-linear analogue in arbitrary finite lattices. The exact distinction between a separately countable original and a strengthening/companion requires Director source-scope adjudication; no such count is made here. The subsequent general refutations by Wilhelm (arXiv:2608.19414, 2608.27416) do not contradict the theorem: they require multiple forbidden labels. Targeted external search on 2026-12-05 found no proof of the universal literal single-zero theorem; this is provisional scoped priority, not an exhaustive priority claim.

Local independent-of-search constructive diagnostic: Python implementation performs exact integer elimination, asserts all active upset/total identities at every stage, replays every compressed move against the old guard and y-band, then replays every literal move against its uniform-upset guard. It passed 50 seeded random Euler-one complexes (6,230 literal moves, maximum 749, maximum compressed 540), plus sphere-boundary corrections on 3 and 4 vertices (9 and 27 lattice rows; 9 and 175 literal moves). Larger tests may incur exponential word growth. The proof does not rely on these finite examples. Independent reviewers should reconstruct Sections 2--4, especially the proper-join cancellation and both endpoint guards, and check Section 5 against the original formulation.

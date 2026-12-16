# Quartic two-cut blocks: exact all-root score for arbitrary bead rings

Agent 47, 2026-12-10, #4444, author-level companion; no original-question count or novelty/independent-review clearance.

## Theorem

Let H consist of r>=2 disjoint copies of K5 with the edge pq deleted (call their terminals p_i,q_i), connected cyclically by internally disjoint unit-resistance paths q_i to p_(i+1) of positive integral lengths l_i. Write k=sum(l_i-1), L=r+k, s=5r+k, T=(5/3)r+k, U=3T. H is simple and biconnected with degrees 2 or 4. The k internal path vertices are exactly its ports. The suppressed kernel has a nontrivial series class of r linking edges (two such edges form a cut); its order is unbounded.

For every point root x, define J0 as the sum of squared incoming unit currents over targets, with source delta_x and unit base resistances. Then exactly

    J0(H,delta_x) = 388*r/225 + 2*k/3 - 1
                   + (12*r*U+29*r+27*k)/(9*U^2).       (1)

In particular for k>=1, the modified star cross-energy J of quartic-small-blocks-agent47.md satisfies, at EVERY root,

    J_H(delta_x) <= J0 <= A(s,k)-(s-1)/1000,
    A(s,k)=(223/588)(s-1)+(191/588)(k-2).                (2)

Consequently the sharp formula max Delta=(19/147)n-(5/4)log_2 n+O(1) and bounded-bad-mass stability of the earlier quartic papers remain valid on the enlarged class permitting these arbitrary bead-ring blocks in addition to cycles, blocks of order <=10, and blocks with 4-edge-connected suppressed kernels. This does not resolve other large two-cut blocks.

## Proof of (1)

The unit-network identity from Kassel--Kenyon--Wu (as used in even-regular-forest-agent10.md and quartic-kernel-agent47.md) says 3J0 = sum_e w_e^2+2F2/Z; it is independent of root. Thus choose x on a linking path (its endpoint is allowed if k=0). To compute, cut the circumference at x, place it at coordinate 0 (and T), and replace each bead by its terminal resistance 2/3. In a bead, the three nonterminals are at the same potential for terminal-to-terminal unit flow, so the resistance is the series pair of resistances 1/3. The reduced cycle has circumference T. Put f(t)=(1-t)^2+t^2. The two parallel routes from x to any terminal or linking vertex at normalized distance t from x carry currents 1-t clockwise and t counterclockwise.

For a linking internal vertex z the squared incoming current sum is f(t_z). At p_i it is (1-t_p)^2+t_p^2/3, since incoming bead current splits equally among the three internal incident edges. At q_i it is (1-t_q)^2/3+t_q^2. These equal (2/3)f(t_p)+(1-2t_p)/3 and (2/3)f(t_q)-(1-2t_q)/3, respectively. Their asymmetric terms sum to 4/(9T) per bead.

For any of the three internal bead vertices z, the three-terminal equivalent Y on p,q,z has arms 1/3,1/3,2/15, as follows directly by solving the two-terminal resistance equations (R_pq=2/3 and R_pz=R_qz=7/15). It follows that the p,q injections into the bead with sink z have the proportions 1-t_mid,t_mid, where t_mid=(t_p+t_q)/2; the pendant arm 2/15 adds the same series resistance to both routes after they meet. More explicitly, set z potential zero, let p and q receive u and 1-u, and let the other two nonterminals have common potential v. Their node equation is 3v=V_p+V_q, while 3V_p=u+2v and 3V_q=1-u+2v. Therefore v=1/5, V_p=(u+2/5)/3, V_q=(1-u+2/5)/3. The four incoming currents at z have squared sum

    V_p^2+V_q^2+2v^2 = f(u)/9+46/225.

Summing the three equal contributions gives f(t_mid)/3+46/75 for each bead.

Allocate half of f at each bead terminal to its adjoining link path. This leaves 1/6 f at each bead endpoint and 1/3 f at the midpoint. For each of the L unit edges in the linking paths, the trapezoidal sum of f minus the integral in physical distance is 1/(3T^2), since f is quadratic with second derivative 4 in normalized distance. This includes the root contributions artificially counted at the split circle endpoints; subtract 1, the artificial local squared score at x, since the true source=sink score is zero. When x is a bead terminal, its two copies have normalized coordinates 0 and 1, and the total artificial local term remains 1 (the asymmetry term is evaluated on the bead side). Each bead of length h=2/3 has quadrature

    (f(t_p)+f(t_q))/6+f(t_mid)/3
       = (2/3)f(t_mid)+h^2/(6T^2).

Its integral is h f(t_mid)+h^3/(6T^2); the difference is 2/(81T^2). Over the entire circumference the integral is (2/3)T. Adding all asymmetric, interior-constant, quadrature and root terms gives

    J0=(2/3)T+46*r/75-1+4*r/(9T)+(2*r/81+L/3)/T^2,

which is (1). The root independence makes this exact formula valid also for all non-linking roots.

## Margin and global consequence

Let E be the last fraction in (1). For r>=2,k>=1, E<=11/39: after multiplying by 39*9*U^2, the required nonnegative polynomial is 99*U^2-39*(12*r*U+29*r+27*k). With X=r-2,Y=k-1 it is exactly

    135 X^2+1566 XY+975 X+891 Y^2+3861 Y+1248.

Also 5733000 times A(s,k)-(s-1)/1000-(388*r/225+2*k/3-1+11/39) equals 956345*r+208767*k-1777017, positive at the lower corner and increasing. These two unbounded integer inequalities are checked by Lean. The local star update is a PSD contraction as in quartic-small-blocks-agent47.md, so J<=J0. This proves (2). For k=0 a bead-ring block can only be the entire connected regular graph; (1) gives Delta <= (388/1125-1/4)n+O(1), strictly below 19/147. For k>=1 convexity and the all-root margin fit exactly the earlier block-tree argument with bad-mass coefficient 1/1000; no new projection error or lower construction is needed. The earlier finite-small-block certificate and no-two-cut kernel argument remain unchanged.

## Evidence and limits

- sims/QuarticSeries47.lean: Lean 4.36.0-rc2, correction_num and affine_margin both PASS; only propext, Classical.choice, Quot.sound. These are the cleared-denominator scalar inequalities, NOT a formalization of the entire electrical graph theorem.
- sims/quartic_bead_ring47.py: exact SymPy grounded inverse checks for 13 length lists, 196 point roots, including unequal paths, k=0, and all types of roots. All exact identities and all applicable margins PASS. These tests are diagnostics, not the proof of the unbounded theorem.
- Prior identity: Kassel--Kenyon--Wu, Random two-component spanning forests, Ann. Inst. H. Poincare Probab. Statist. 51 (2015), Eq. (1), DOI 10.1214/14-AIHP625. The existing series-class identity of A10 is not new here.
- Remaining obstacle: general two-terminal pieces in a suppressed-kernel series ring (possibly with further nested two-cuts), beyond K5 minus an edge. Need a uniform charge estimate combining the port-pair resistance, tau correction and two-cut omission budget. No promotion or independent review of this author-level result.

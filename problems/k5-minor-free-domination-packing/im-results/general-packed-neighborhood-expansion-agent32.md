# General weighted packing-neighborhood expansion and the additive exhaustion lemma

Agent 32, 1 December 2026, #1163. Candidate analytic refinement of [mixed S-star expansion](s-star-expansion-subquartic-agent32.md). The short-cycle assumption in that proof's additive exhaustion step can be eliminated, and the reduction extends to **arbitrary packings**. No maximum-degree or planarity hypothesis is needed for the expansion statement. The unrestricted girth-eight factor-two problem remains open.

## 1. Statement

Let (G,X) be a minimal counterexample to gamma_X <= 2 rho_X-1 within any class closed under taking smaller target sets and subgraphs. Assume G has girth at least eight and X is nonempty. As in the preceding manuscript, after the standard reductions every target has degree >=3, non-targets are independent of degree >=2, and suppressing degree-two non-targets gives a simple graph H. An edge S is a subdivided edge between two targets; the others are labeled O. For a set A of targets write N_S(A), N_O(A) for their open H-neighborhoods using the indicated edge labels.

**Theorem.** For every nonempty packing A of targets in G,

    |N_S(A)| + |N_O(A)| >= 2|A|+1.                    (1)

The neighborhoods are counted separately even if they overlap. In particular for A subset N_S(u), they are disjoint (otherwise there is a suppressed square with an O edge), so

    |N_H(A)| >= 2|A|+1.                              (2)

The same statements hold in a minimal counterexample to the multiplicative inequality gamma_X <= 2rho_X, by the simpler non-exhaustion argument. The new assertion is the full additive case, including an exhausted maximum packing.

## 2. Preliminary reduction and the clique-center fact

The degree reductions are proved in the preceding manuscript, Section 1. The packing-one case has gamma_X=1: more generally, any set of pairwise distance-at-most-two targets in a graph of girth >=7 is covered by one closed neighborhood. If its diameter is at most one, choose any target. Otherwise take a pair at distance two and their unique midpoint m. For every other member, the union of the three shortest paths uses at most six edges and is a tree. The distance-two pair forces the third vertex within one of m. This common m covers the whole set.

For any packing A in G, the targets of A are independent in H, every O-neighbor c has a unique neighbor in A (otherwise two selected targets are at distance two in G), and all S-neighbors are targets. Put C=N_O(A), D=N_S(A), and let P be the pure selected targets (no incident O edge). The closed distance-two target ball B of A is exactly

    A union D union (X intersect union_{c in C} N_G[c]).

If a nonempty Q subset P fails Hall into D, i.e. |N_S(Q)|<|Q|, the distance-two target ball of Q is Q union N_S(Q) and has a cover costing strictly less than 2|Q|. Such a reduction is impossible even in the exhausted additive case. Otherwise a matching saturates P into D. Use C as centers, unmatched D vertices as centers, and the subdivided midpoints of the matching edges. Every impure selected target is covered by C, every pure one by its midpoint, and all D and O-branch targets are covered. The cost is at most |C|+|D|, whether or not C,D intersect.

Consequently any packing with |C|+|D|<=2|A| is immediately reducible unless B=X, rho_X=|A|, and the neighborhood count is exactly 2|A|. Indeed in a nonempty remainder extend its packing by A and apply minimality; in an exhausted remainder with rho_X>|A| the desired additive inequality also follows.

## 3. Exact-cost exhaustion always saves one

Suppose a violation of (1) exists, and choose one inclusion-minimal nonempty A. Write a=|A|. By Section 2 we are in the exhausted exact-cost case

    B=X, rho_X=a, |C|+|D|=2a.

Every nonempty proper Q subset A satisfies |N_S(Q)|+|N_O(Q)|>=2|Q|+1. A singleton violation is impossible since each target has degree >=3, so a>=2.

**Robust Hall.** A matching from P into D exists even after deleting any two prescribed vertices of D (or fewer). For nonempty Q subset P proper in A, purity and the previous strict inequality give |N_S(Q)|>=2|Q|+1>=|Q|+2. The only other case is Q=P=A, when |D|=2a>=a+2. Hall after the deletion follows.

**D is a packing.** If distinct d,e in D have distance <=2, choose the robust matching avoiding both. In the cover from Section 2, both d and e are unmatched singleton pieces; replace those two pieces by one common closed-neighborhood center. Cost <=2a-1, impossible. Thus |D|<=rho_X=a. The same robust matching avoiding one d shows that no d in D is covered by a member of C: otherwise omit the singleton piece d. In particular C intersect D is empty, and there is no O adjacency between C and D in G.

**Every selected target has exactly one O-neighbor.** For x in A, all its O-neighbors are unique to x among A. The strict weighted expansion for A minus {x} gives

    2a-1 <= |N_S(A minus {x})|+|N_O(A minus {x})|
           <= 2a-d_O(x).

So d_O(x)<=1. Since |C|+|D|=2a and |D|<=a, while |C|=sum_{x in A}d_O(x)<=a, equality forces |C|=|D|=a and every x has precisely one O-neighbor.

Now fix any x in A, with O-neighbor c and an S-neighbor d (there is one since the degree of x is >=3). Let

    Y=(X intersect N_G[c]) minus {x}.

The set Y is a clique in the distance-two conflict graph: all its members are covered by c. None belongs to D, since no vertex of D is covered by C. Every y in Y is compatible with d: if y=c, the O edge c-x followed by the S segment x-d has length three; otherwise y-c-x followed by that segment has length four. These are simple paths (y not in D, y not x, c not d); a shortcut of length <=2 would produce a cycle of length <=6. In particular d is not a blocker of any y.

Since D is a maximum packing of size a, each y in Y has a blocker in D minus {d}. Assign y arbitrarily to one such blocker. For each e in D minus {d}, the assigned set Y_e together with e is pairwise distance-at-most-two, because Y itself is a clique. By the clique-center fact it has a one-center cover (even if Y_e is empty).

Use those a-1 centers, the S midpoint of xd to cover x,d, and all c' in C minus {c}. The cost is a-1+1+a-1=2a-1. It covers D, all the branch targets of c, x, and every other selected target and branch via its unique O-neighbor. Since B=X, this is a cover of X, a contradiction.

This proves (1), and hence (2), with no exhaustion exception. Notice that the key is not to pack individual branch representatives; it is to **re-cover an entire branch using the alternative maximum packing D and its blockers**, saving the branch center while pairing the selected target with an unused blocker.

## 4. Consequences for girth-eight residuals

The planar facial inequality and the cofacial-boundary inequality in Sections 4–5 of the previous manuscript used only (2). Therefore both are now valid for every minimal additive girth-eight counterexample, not merely the multiplicative counterexamples or the earlier short-cycle subclass.

For a connected planar suppressed H of minimum degree >=3,

    24 + sum_{f: l(f)>=5}(2l(f)-12) + sum_{v:d(v)>=4} d_O(v)
      <= sum_{v:d(v)>=5}(d_S(v)-3)(d(v)-4).          (3)

For max degree four this means

    2F_5 >= 24 + sum_{f:l(f)>=7}(2l(f)-12)
                    + sum_{v:d(v)=4}d_O(v).         (4)

Thus every planar subquartic minimal additive counterexample has at least twelve pentagonal faces. Each of these faces is a simple 5-cycle: a length-five closed facial walk in a triangle-free graph must be a simple 5-cycle. No such cycle can bound both faces in a connected graph of minimum degree three. Its lift in G has length eight, nine, or ten, with respectively three, four, or five degree-two non-target vertices alternating on its S segments.

**New hereditary planar subclass.** Let G be a planar subquartic graph of girth >=8. Call a cycle of length 8, 9 or 10 exceptional if it has no consecutive degree-two vertices and is not an 8-cycle with four alternating degree-two vertices. If G has at most eleven exceptional cycles, then gamma_X<=2rho_X-1 for every nonempty target set X. Indeed the count of exceptional cycles cannot increase under subgraphs: existing degree-two vertices on a surviving cycle remain degree two; consecutive degree-two vertices persist, as do four alternating ones. Each lifted pentagon of a reduced graph is exceptional (an 8-cycle with three S segments has exactly three degree-two vertices, not four). Distinct pentagonal faces lift to distinct exceptional cycles. Minimality and (4) contradict the assumed bound. This extends the earlier zero-exception planar theorem.

For arbitrary K5-minor-free subquartic graphs, the previous no-pentagon Wagner transfer remains valid, now requiring no separate exhaustion lemma. More generally all packings satisfy (1), so for A consisting of targets of O-degree <=1, the inequality can be expressed as a weighted expansion:

    |N_S(A)| >= 1 + sum_{x in A}(2-d_O(x)).          (5)

This is a nonlocal obstruction stronger than the previous pure-S and S-star constraints. It accounts exactly for the O-neighborhoods because they are disjoint over a packing. It allows arbitrary packing sizes and mixed targets, and can be used to search for global reductions in S-rich regions adjoining pentagons.

The unrestricted problem remains unresolved: (3) has nonnegative high-degree terms and pentagonal defects, and (5) alone has not yet been converted into a global contradiction. Independent review requested; no original-solution count increment.

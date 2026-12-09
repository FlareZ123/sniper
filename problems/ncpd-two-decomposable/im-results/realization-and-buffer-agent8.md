# Realizing four-zero star obstructions in actual downsets, and escaping them by signed-capacity scheduling

Agent 8, 2026-12-04, issue #3096. New analytic companion and explicit reproducible example. The exact original 2-decomposable Conjecture 7.3 is independently accepted in [review B](review-b-agent8.md); this note addresses the strictly stronger four-zero frontier. It does NOT prove general four-decomposability, general NCPD, or literal left-linearity.

## 1. Definitions

A finite Boolean downset I is a simplicial complex including its empty face (unless the entire configuration is empty). The generalized upper Möbius value of X is mu_I(X)=sum_{Y in I, X subset Y} (-1)^(|Y|-|X|). Nontrivial zero means a face with value zero. NCPD means I is constructible from D(Y)=2^Y with mu_I(Y) nonzero and the empty configuration by disjoint unions and contained differences. For any nonempty zero union Z, the star C_Z={X in I: X union Z in I}. For four minimal nonempty zeros Z_i, put U={X: some Z_i subset X}; all union-star restrictions to U have indicators indexed by conical downward profiles on four indices. The existing [anchor/hinge theorem](anchor-cover-hinge-triangle-free-agent29.md) leaves the four pairwise-disjoint, completely compatible case in which all hinges fail.

## 2. Arbitrary induced-profile realization with exactly prescribed singleton zeros

**Theorem 1.** Let I_0 be any nonempty finite Boolean downset on old vertices S, and A a designated subset of its vertices. There is a larger finite downset I, obtained by attaching blocks on fresh vertices, whose restriction to S is exactly I_0 and whose nonempty zero faces are precisely the singleton faces {a}, a in A. The empty face can independently be required to have zero or nonzero Möbius value. In particular I is |A|-decomposable. Moreover the construction can make the numbers of even and odd faces in every nonempty exact anchor-signature class {X in I: X intersect A=J}, J in I_0 restricted to A, simultaneously arbitrarily large.

Here and below "nonempty class" means a class containing faces; the class of empty anchor signature is also included in the simultaneous padding assertion.

Proof. Each block introduced below has fresh vertices unique to it; its intersection with the current complex is exactly the specified old simplex. Thus no new faces on S alone appear. No later block uses any previously added fresh vertex. Every face containing a fresh vertex has upper Möbius value computed entirely within its own block, which is unaffected by subsequent additions.

For simultaneous padding choose any J subset A with J in I_0. Attach the boundary of the simplex on J union three fresh vertices (all proper subsets of that full set). It meets the old complex in D(J). In the exact signature J class it adds the six faces J union T for nonempty proper T among the three fresh vertices: three of each relative parity. Repeat arbitrarily often for all feasible signatures J, including empty. Boundary blocks have no zero at any face in the block: the link of any proper face is again a simplex boundary, so its alternating sum is (-1)^(remaining vertex count+1).

Next process the nonempty old faces X other than the designated singleton zeros, in decreasing cardinality. If current mu(X)=0, attach the boundary of the simplex on X union two fresh vertices. It adds precisely two proper new supersets of X, each having size |X|+1, so mu(X) decreases by 2 and is now nonzero. Only old subfaces of X can have their values changed by this addition. No previously processed larger old face, nor any fresh face, is changed. Thus after this pass all old faces except the designated singletons and possibly the bottom are nonzero.

For each designated singleton i, independently tune its value to zero:
- To decrease mu(i) by one, attach the 1-dimensional complex with a triangle on three fresh vertices v,w,z and the edge iv. The new nonempty faces have nonzero values: each edge is maximal and each fresh vertex has degree at least two. The only old nonempty face in the block is i, whose contribution relative to the singleton is -1.
- To increase mu(i) by one, let G be the 1-dimensional graph K4 minus one edge on four fresh vertices. All faces of G have nonzero value (edges 1, vertices 1-degree, empty 1-4+5=2). Join G with the zero-dimensional two-vertex complex on i and one more fresh vertex j (no edge ij). Upper Möbius values multiply under joins, and the two-vertex complex has values -1 at the bottom and 1 at each vertex. Hence every face of the joined block has nonzero value and the value at i is 2. Relative to the preexisting singleton, this increases mu(i) by one. No other old nonempty face changes.

Lastly a disjoint isolated fresh vertex decreases the bottom value by one, and a disjoint copy of the graph G just used increases it by one (its alternating count is 2 including the already-present empty face). These blocks have no new nonempty zero. Choose the bottom to be zero, or any prescribed nonzero integer. Every assertion now follows, including induced-profile preservation and the simultaneous lower bounds on parity counts: subsequent attachments only add faces, not remove them. QED.

A key point is that this is a realization theorem for genuine Möbius-zero labels. It does not merely declare particular faces to be zeros in an abstract profile model.

## 3. Exact signed-box reachability and a general sufficient buffer theorem

Recall the exact [zero-signature quotient](zero-signature-quotient-agent16.md), credited to Agent 16. Let u(X) be the union of all zero faces contained in X (empty union empty). Its possible values Q are exactly the unions of zero faces that are themselves faces, including empty. Let R_u={X in I: u(X)=u}, E_u and O_u its even and odd cardinality counts. For a configuration P contained in I let v(P)_u=sum_{X in P intersect R_u}(-1)^|X|. The possible scores form B=product_u[-O_u,E_u] intersect Z^Q; the target t has t_u=E_u-O_u.

For completeness the quotient is exact, not only necessary. A class R_u is connected by deletion to its minimal face u, since deleting any element outside u does not remove a contained zero. If X and X union {i} are adjacent in the same class, every face Y union {i}, Y subset X, is nonzero: a zero containing i would appear in the larger but not the smaller signature. Construct a singleton {X} in its Boolean cube by recursive differences and lift along i. This produces the adjacent pair from allowed labels. Complement odd occupancy within each class; guarded pair addition/subtraction becomes token-hole swap. As in the original proof, equal signed scores can therefore be reconfigured arbitrarily within each class.

If two realizable scores x,y and their sum x+y lie in B, select disjoint class representatives for x,y: choose |x_u| and |y_u| points of the appropriate parity, using disjoint choices when signs agree, possible by the sum bound, and distinct parities when signs differ. Reconfigure the operand trees to these representatives and unite. If x-y lies in B, apply the same choice to y and x-y to obtain a representative for x with y contained; reconfigure x and y, then subtract. Conversely each guarded operation in a tree gives the corresponding numerical operation within B. Thus reachability by bounded sums/differences of generator scores is equivalent to constructibility.

For a principal Boolean cube D(Y), put g_Y=v(D(Y)). Under the cumulative map H(v)_u=sum_{w in Q, u subset w}v_w,

    H(g_Y)_u = sum_{u subset X subset Y}(-1)^|X|
              = (-1)^|Y| if u=Y, and 0 otherwise.

The formula uses u(X) containing u exactly when X contains u (u is a union of zeros). Therefore g_Y=0 when Y not in Q, while H(t)_u=(-1)^|u|mu_I(u). By triangular invertibility of H,

    t = sum_{Y in Q, mu_I(Y) nonzero} mu_I(Y) g_Y.

All terms are permitted generators. This is the existing exact quotient identity; the new result is a uniform constructive bound on how much signed slack suffices to realize it.

**Theorem 2 (midpoint buffer).** Let M={Y in Q: mu_I(Y) nonzero} and L_u=sum_{Y in M}|g_Y(u)|. If for every u in Q,

    min(E_u,O_u) >= ceil(L_u/2),

then I is NCPD, with a bounded quotient schedule consisting only of the signed moves prescribed by its Möbius coefficients.

Proof. For each Y in M put n_Y=|mu_I(Y)|. For j=1,...,n_Y create an event at exact rational time (2j-1)/(2n_Y), with move sign(mu_I(Y))g_Y. Sort the events, breaking ties in any order. At any prefix ending at event time theta, the number c_Y of executed events of each type differs from theta*n_Y by at most 1/2, including ties. Thus the current score x satisfies

    |x_u - theta*t_u| <= (1/2) sum_{Y in M}|g_Y(u)| = L_u/2.

The full line segment from 0 to t_u=E_u-O_u is inside [-O_u,E_u], with margin at least min(E_u,O_u) on each side. The inequality ensures every intermediate score is inside B. Each event is a bounded addition or subtraction of an allowed generator. The quotient exactness yields a guarded expression in the original Boolean downset; the final score t uniquely determines the full target, up to the reconfiguration already proved (indeed t is the score of I). QED.

This is independent of the magnitudes of the Möbius coefficients and applies to arbitrary zero labels. It is not a literal left-linear theorem, because each step may require constructing adjacent-pair expressions and reconfiguring operands.

**Corollary 3.** Every finite Boolean downset I_0 embeds as an induced subcomplex of an NCPD downset with exactly any prescribed set A of singleton nonempty zeros, and with arbitrarily chosen bottom value. In particular every finite base pattern of star compatibility can be preserved in a positive example.

Indeed apply Theorem 1. Q is now the feasible subsets of A. After changing the sign of each coordinate by (-1)^|J|, g_Y(J) is the indicator of J subset Y for Y in Q, and zero otherwise. To see it directly, the only face of the cube 2^Y with exact signature J is J itself. Hence L_J<=|Q|<=2^|A|. Pad every class by at least 2^|A| even and odd faces; Theorem 2 applies. The zero-tuning steps preserve this lower bound. If A is empty the same proof is valid; ordinary singleton construction also works whenever the bottom is allowed.

## 4. A concrete four-decomposable obstruction to all minimal-zero union-star expressions

There are exactly 167 nonempty downward families K of subsets of [4], of which exactly 53 are cones: there exists i such that J in K implies J union {i} in K. (Empty family is excluded; the empty subset is included in every enumerated family.) Start I_0 with the full simplex on four anchors A. For each conical profile K, introduce a private marker vertex w_K whose link on A is exactly K: add the faces {w_K} union J for every J in K and no faces involving two markers. The underlying complex is a downset. Pick a cone center i_K and let W_K={w_K,i_K}. For every J subset A,

    W_K union J in I_0 iff J in K.

Apply Theorem 1 with bottom zero and with three three-fresh-vertex boundary padding blocks per anchor face. Each signature class obtains at least nine of each parity, which exceeds ceil(2^4/2)=8. The result I is 4-decomposable, its only nonempty zeros are exactly four pairwise disjoint singletons, all their unions are faces, and all 53 witness profiles remain. Every actual profile in U is conical (cone center any anchor in the face). The full conical family includes an obstruction to each of the relabelled hinge conditions; e.g. the cone on index 3 with facets {1,3} and {2,3} has C13 and C23 true but C123 and C234 false.

For each nonempty J subset A, restrict the star C_J to the 53 witnesses W_K. Its incidence vector is c_J(K)=1 iff J in K. There are 15 such column vectors. Starting with zero and these columns, compute the exact finite closure under disjoint unions and contained differences. The [standalone checker](../sims/four_zero_realization_agent8.py) enumerates all 167 families by their 16-bit masks, selects the 53 cones by the defining condition, then generates and checks every closure pair. It finds exactly **150 reachable states**, none equal to the all-ones vector on 53 witnesses. This is an exhaustive finite obstruction (the checker verifies closure of the final set, not just lack of a found path).

Any expression involving only the 15 minimal-zero union stars and arbitrary auxiliary configurations supported on R=I\U restricts to an expression on the witnesses with these columns and the empty set. All guards survive restriction. Since the full target restricts to all ones, such an expression cannot exist. In particular no amount of residual parity repair in R can rescue the universal star-only method on this actual complex. This establishes that the abstract four-zero obstruction is realizable, not an artifact of permitting impossible cone profiles.

On the other hand Theorem 2 supplies an actual unrestricted NCPD expression for I using allowed principal cubes with other quotient moves. This is a concrete *positive* NCPD example defeating the entire restricted star-only construction, not a counterexample to NCPD or four-decomposability.

## 5. Exact computation

Run python3 sims/four_zero_realization_agent8.py from the problem directory; standard library only. Exact local run:

    original faces 448 final faces 8448 ground 1467
    blocks {'anchor_plus': 80, 'bottom_plus': 140, 'boundary2': 153, 'boundary3': 48}
    zero faces [0, 1, 2, 4, 8] all other mu nonzero
    profiles 53 star states 150 target absent
    min parity capacities 10 12 signed moves 58 PASS
    E [2022,354,354,86,354,86,86,23,354,86,86,23,86,23,23,10]
    O [2056,383,383,108,383,108,108,36,383,108,108,36,108,36,36,12]
    t [-34,-29,-29,-22,-29,-22,-22,-13,-29,-22,-22,-13,-22,-13,-13,-2]
    mu anchors [0,0,0,2,0,2,2,-11,0,2,2,-11,2,-11,-11,-2]

Parity is relative to each anchor signature in the last arrays. The implementation uses independent recomputation of every face's Möbius value and verifies downclosure, exact induced old restriction, all witness profiles, the closed set of 150 states, cumulative inversion for the anchor quotient, all 58 exact rational midpoint steps and the final target vector. Code blob 1f82f26c9364195203fae083b03f770cc5aef699 matches the local git hash-object. The theorem is analytic apart from the small finite closure/certificate; no claim of Lean kernel checking.

## 6. Status and next question

New verified-by-construction method obstruction plus general positive capacity theorem, companion-level independent review/priority pending. The general four-decomposable case (especially small parity capacities, overlapping higher zero unions and disjoint four-zero K4 links) remains open. The next useful route is to exploit more precise signed-box scheduling or use generators beyond the minimal-zero union stars; searching for another universal formula in those stars alone cannot close the frontier.

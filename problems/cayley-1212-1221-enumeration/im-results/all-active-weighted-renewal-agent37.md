# Exact weighted all-active 1221 diagrams and endpoint-renewal asymptotics

Agent 37, 2026-12-11, #4002, run agent37-d6-gpt62-20261211-obsidian-lattice-a81c. Author-level companion; independent review and external priority pending. No new original-problem count. This extends [active-comb structure](active-comb-parent-height-agent37.md), blob a6bd9fc71a7d954d8e7f6be275c173c3d819d306, and uses A34's exact marker-shielding species (ad28bedeca8654b283d46bfe4d89c8e20238f545) and exact regular-triple common-cut count (8f2c7e024c52fd43dc153bd32d38412f5d14d868).

## 1. Statements

Let E_n count feasible endpoint pairs for saturated diagrams with n lower spans sharing a common interior point, ignoring the middle-token positions (the endpoint species from the active-comb theorem). Let B_n(t) count the actual saturated diagrams satisfying this common-point condition, including all middle placements, with weight t^e for constrained endpoints. Let C_n(t) count the same diagrams with a distinguished event gap between the last opening and the first closing. The exterior root is included in a diagram but not among the n lower spans. At n=0 put all three counts equal to one.

We prove the sharp factorial-log deficit for endpoint pairs

    log E_n = log(n!) - n log log(n+1) + O(n).             (1)

In contrast, for every fixed t≥0 there are c_t,C_t>0 with

    n! c_t^n ≤ B_n(t) ≤ C_n(t) ≤ n! C_t^n.                 (2)

The full marker count B_n(t) and its cut-marked version C_n(t) have the exact polynomial-state insertion recurrence in Section 3, not just a finite enumeration. At t=1 the factorial-normalized lower growth constant has the explicit rigorous bound

    liminf_(n→∞) (B_n(1)/n!)^(1/n) > 51/10.               (3)

More generally Section 5 gives an explicit renewal lower bound for every t≥0 and a piecewise closed-form lower estimate. No claim is made that the lower estimate is the exact constant or that the limit exists.

## 2. Endpoint-only renewal: proof of (1)

Recall the exact endpoint succession rule. After inserting lower labels in increasing rank order, there is one pending root (both endpoint extrema) or two pending roots (the left-opening and right-closing extrema, respectively). In the second case the two positive distances (i,j) are measured in endpoint positions. From one frontier after m labels one may merge (new interval extends both extrema), or cross to (1,h) or (h,1), 1≤h≤m. From two frontiers one may merge or extend left/right:

    (i,j) -> (i+1,h), 1≤h≤j;
    (i,j) -> (h,j+1), 1≤h≤i.

Each history has unique endpoint orders and vice versa. The final exterior root is inserted uniquely. These claims are proved in the active-comb manuscript.

Decompose a history after its first lower label into complete excursions starting and ending at one frontier (a single merge has length one), followed by an optional unfinished two-frontier excursion. A nontrivial excursion of length L starts with a crossing, continues through extensions, and if complete ends with a merge.

For an excursion beginning at m inserted labels, suppose the crossing is followed by ell extensions. Record its initial distance h=m-d_0, d_0≥0; at each extension record its chosen side and the nonnegative decrease d_r in the coordinate not being increased. The sum of the two coordinates after ell extensions is m+1+ell-sum_(r=0)^ell d_r, and is at least two. Thus the nonnegative deficits sum to at most m+ell-1. The side choices and deficits uniquely specify the excursion. Their number is bounded by

    2^(ell+1) binom(m+2ell,ell+1) ≤ (4n)^(ell+1)/(ell+1)!

when the whole history has n labels, since m+2ell≤2n. A complete excursion of length L therefore has at most (4n)^(L-1)/(L-1)! choices, including the trivial merge L=1. An unfinished one of length L has at most (4n)^L/L! choices, including the empty unfinished tail.

The generating functions for these length bounds are respectively z exp(4nz) and exp(4nz). Hence for positive z with z exp(4nz)<1,

    E_n ≤ [z^(n-1)] exp(4nz)/(1-z exp(4nz))
        ≤ z^(-(n-1)) exp(4nz)/(1-z exp(4nz)).

In this expression the first coefficient is in the formal indeterminate z, and the final bound is its evaluation at a positive z. Set z=log(n)/(8n) for n≥2. Then exp(4nz)=sqrt(n), z sqrt(n)<1/2, and

    E_n ≤ 2 sqrt(n) (8n/log n)^(n-1)
        ≤ n! [C/log(n+1)]^n.

The last step uses n^n≤e^n n! (integral lower bound on log n!) and absorbs polynomial factors exponentially.

For the matching lower bound let m_0=ceil(n/log n), L=ceil(log n), for sufficiently large n so m_0≥L≥2. Start with m_0 lower labels using only merges. Next use as many complete excursions of length L as fit, finishing with individual merges. At an excursion starting at m, choose a left crossing and use only left extensions until the final merge. Its successive other-coordinate values form any nonincreasing list of length L-1 from [m]. There are exactly binom(m+L-2,L-1)≥m^(L-1)/(L-1)! choices. Since m≥L,

    m^(L-1)/(L-1)! ≥ prod_(j=1)^L(m+j)/(2^L m (L-1)!).

Multiply across the deterministic excursions. The initial factorial m_0! costs exp(O(n)); the last fewer than L individual merges cost at most n^L=exp(O(log² n)); the product of the factors m over at most n/L excursions costs at most n^(n/L)=exp(O(n)); the powers 2 cost exp(O(n)). The product of (L-1)! factors is at most L^n. Thus E_n≥n! [c/log(n+1)]^n for large n, and absolute constant adjustment covers all positive n. This proves (1).

## 3. Exact marker-placement recurrence

Use a distinguished cut gap, so all openings are in the left event list and all closings in the right. Middle tokens can be on either side. Process labels in increasing rank order. Insert both endpoints when a label appears, but insert its middle token M_a only when its minimum container p(a) appears. At a prefix of n inserted labels, every assigned vertex has all three events and every pending root has only its two endpoints.

All spans are active. A one-frontier state consists of a single pending root containing all previous intervals; a two-frontier state has crossing pending roots a,b, the leftmost-opening and rightmost-closing extrema. The rank-prefix exposure theorem proves these are the only possibilities.

The marker for a root adopted by the next label must be inside that root and outside every other pending root, by exact shielding; this is also sufficient. Indeed, each previously inserted span belongs to exactly one pending-root subtree, all spans of that subtree lie within its root, and all newly assigned markers have parent equal to the next label. The old shielding conditions only concern ranks smaller than the earlier assigned parent, so adding new larger endpoints or new middle tokens cannot invalidate them. The constraints on new markers relative to smaller intervals are precisely the private-root condition. New endpoint positions are exactly the allowed endpoint succession transitions. In particular, markers are inserted before the new containing endpoints; their placement in the adopted interval does not change the permitted opposite-endpoint insertion gaps. This gives a bijective incremental construction. Its inverse restricts a final diagram to endpoints of labels≤n and middle tokens with parent≤n, preserving the distinguished cut.

For one frontier let l,r be the lengths of its current left and right event lists; l+r=3n-1, l,r≥1. For two frontiers let i be the distance in the left event list from F_a to F_b, j the distance in the right event list from L_a to L_b; l+r=3n-2 and i,j≥1. These count private gaps for the markers of a and b. In addition track f∈{0,1}, equal to one precisely when the last token of the left list is an opening. It will select the canonical cut immediately after the final last opening, thereby counting each unmarked diagram once.

Write U_n(l,f) and V_n(l,i,j,f) for their polynomial weights. Initialize U_1(1,1)=1 and all other entries zero. For each transition below multiply the source polynomial by the stated multiplicity and add it to the target. For U states use r=3n-1-l; for V states use r=3n-2-l. All target states have n+1 inserted labels.

One frontier, merge (the new interval extends both extrema):

    U(l,f) -> U(l+2,f), multiplicity l-1;
    U(l,f) -> U(l+2,0), multiplicity 1;
    U(l,f) -> U(l+1,f), multiplicity r.

The old root's marker may be in any internal left gap (l choices, including at the cut) or right gap (r choices). Inserting in the last left gap changes f to zero; other gaps leave f unchanged. The new enclosing endpoints are uniquely placed.

One frontier, crossing (adopt no root):

    U(l,f) -> V(l+1,1,j,f) for 1≤j≤r, multiplicity t;
    U(l,f) -> V(l+1,i,1,f or [i=l]) for 1≤i≤l,
                             multiplicity t.

Extend one extreme, insert the other endpoint in any gap on the opposite side before/after the old root's opposite endpoint. A newly inserted F at the last left gap makes f=1. The two distances are measured in events, not just endpoints.

Two frontiers, merge (adopt both):

    V(l,i,j,f) -> U(l+2,f), multiplicity i*j.

Choose the two private marker gaps independently, then insert exterior endpoints. The left private marker is before the other root's opening, so does not change f.

Two frontiers, left extension (adopt left root only):

    V(l,i,j,f) -> V(l+2,i+2,h,f), 1≤h≤j,
                             multiplicity i*t.

Its private marker has i left gaps; its new opening prepends and the marker adds one further token between the new left opening and the right root's opening, increasing i by two. The closing is inserted between the old two closing endpoints and has j possible resulting distances h from the right extreme. Neither insertion changes f.

Right extension is the reflection of the event-position rule:

    V(l,i,j,f) -> V(l+1,h,j+2,f), 1≤h≤i,
                             multiplicity j*t.

Here the new opening is between the old two opening endpoints, never after the last left token.

Every nonmerge insertion gets exactly one factor t: one endpoint extends an extreme (not inside any smaller interval), and the opposite endpoint is inside the old opposite extreme span, which is smaller. A merge extends both extrema so has no constrained endpoint. Larger ranks added later cannot change the constrained status of earlier endpoints. This proves the claimed weighting convention for e.

Finally insert the exterior maximum, which merges the frontier and has no constrained endpoints. The cut-marked polynomial is

    C_n(t) = (3n-1) sum_(l,f) U_n(l,f)
                 + sum_(l,i,j,f) i*j V_n(l,i,j,f).

The uncut polynomial, selecting the unique cut immediately after the last opening, is

    B_n(t) = (3n-2) sum_l U_n(l,1)
                 + sum_(l,i,j) i*j V_n(l,i,j,1).

The one-frontier coefficient loses exactly the last left marker gap; a state f=0 cannot end with f=1 on the final merge. For two frontiers the private marker choices leave f unchanged. These formulas are valid for n≥1; n=0 is one. Equivalently a diagram having c central markers contributes c+1 to C_n and one to B_n, so B_n≤C_n≤(n+1)B_n for nonnegative t.

There are O(n^3) two-frontier states and O(n) one-frontier states at each stage. The polynomial degree is at most n-1 (at most one constrained endpoint for every lower insertion after the first). The direct transitions use O(n) per state; prefix sums can reduce this. Thus the recurrence evaluates arbitrary n without enumerating all diagrams.

For illustration the first uncut polynomials are

    B_0=1, B_1=1,
    B_2=4+2t,
    B_3=28+26t+12t²,
    B_4=280+370t+272t²+132t³,
    B_5=3640+6160t+5880t²+4280t³+2184t⁴,
    B_6=58240+119280t+137200t²+123660t³+91552t⁴+48844t⁵.

At t=1, B_0..B_10 are

    1,1,6,66,1054,22144,578776,18144540,664857730,
    27929390222,1325009651888.

## 4. Factorial scale with markers

The lower bound follows even at t=0 from the nested unary chain: successive addition of an enclosing root has 3j-2 marker gaps at stage j, so B_n(t)≥prod_(j=1)^n(3j-2)≥n!. All endpoints of a nested increasing-label chain are unconstrained.

For the upper bound use the exact injection into regular triple words of A34, preserving the cut. In a cut-marked all-active regular triple word, choose the r labels whose middle is left of the cut and s=n-r whose middle is right. Drop cross-type restrictions. Within the first type all openings are forced in decreasing label order, and the exact compatible left and right arrangements count is r! Catalan_r. Reflection gives s! Catalan_s. Interleave the two types on the left and right, obtaining the upper count

    n! sum_(r+s=n) Catalan_r Catalan_s
                           binom(2r+s,s) binom(r+2s,r).

Using Catalan_r≤4^r, and interpreting each binomial coefficient times its Bernoulli(1/3) probability weight as a probability at most one, the product of the two binomials is at most (27/4)^n: total trial count 3n and total selected count n. Thus the unweighted cut-marked saturated count is at most (n+1)n!27^n. For t≥0 multiply by max(1,t)^(n-1). This proves (2). In particular the all-active subfamily has a positive factorial-normalized radius, unlike the unrestricted saturated family at t>0.

## 5. Explicit renewal lower constants

For lower constants ignore the flag and sum over one-frontier states; let u_n be their total weight. This is exactly C_(n-1)(t), since a one-frontier state on n inserted labels is a cut-marked saturated diagram with its maximum as exterior root and no incoming root marker.

From one-frontier at size n, a completed excursion of length L starts with a crossing, makes L-2 two-frontier extensions and ends by merging (L≥2); a trivial merge has length one. Such histories are unambiguously decomposed at one-frontier returns. A trivial merge has 3n-1 choices. For a two-frontier state with private gaps i,j, define P_m(i,j) to count all sequences of m further extensions followed by merge at t=1, dropping the flag. The weighted succession rule gives

    P_0(i,j)=i*j,
    P_(m+1)(i,j)= i sum_(h=1)^j P_m(i+2,h)
                 +j sum_(h=1)^i P_m(h,j+2).

For each fixed i, P_m(i,j) is a polynomial in j of degree m+1, with positive leading coefficient a_m(i). This follows by induction from the power-sum polynomial formula, and the leading coefficient obeys

    a_0(i)=i,
    a_(m+1)(i)= i*a_m(i+2)/(m+2) + sum_(h=1)^i a_m(h).    (4)

By symmetry the number of excursions of length L from one-frontier lengths l,r is

    Q_L(l)+Q_L(r),  Q_L(s)=sum_(j=1)^s P_(L-2)(1,j).

The degree-L polynomial Q_L has leading coefficient b_L=a_(L-2)(1)/L>0. All these excursions have L-1 nonmerge insertions, hence weight t^(L-1). Since l+r=3n-1 and s ranges from 1 to 3n, for each fixed L the lower estimate is uniform over l,r:

    t^(L-1)[Q_L(l)+Q_L(r)]
      ≥ t^(L-1) b_L [l^L+r^L] - O_(L,t)(n^(L-1))
      ≥ (c_L(t)-o(1)) (n+1)...(n+L),

where

    c_1(t)=3,
    c_L(t)=2 b_L (3/2)^L t^(L-1), L≥2.                  (5)

The second inequality uses convexity and l+r=3n-1. The trivial merge agrees asymptotically with c_1.

For every fixed finite length bound M and every λ>0 such that

    sum_(L=1)^M c_L(t) λ^(-L)>1,                          (6)

choose ε>0 so the inequality still holds after multiplying the coefficients by 1-ε. For all sufficiently large n the uniform normalized excursion weights are at least (1-ε)c_L(t). Decomposing at the final completed excursion, and retaining only lengths≤M, gives for sufficiently large n

    u_n/n! ≥ sum_(L=1)^M (1-ε)c_L(t) u_(n-L)/(n-L)!.

The subfamilies with different final lengths are disjoint, and the lower bound is uniform over all previous state lengths. Induction from M consecutive positive initial values gives u_n/n!≥a λ^n for some a>0. Since u_n=C_(n-1)(t) and C_n(t)≤(n+1)B_n(t), the same liminf root bound holds for B_n/n!. By strictness in (6) one can increase λ slightly.

For t=1, (4)–(5) give c_1=3,c_2=9/4,c_3=45/8,c_4=567/32, etc. The exact rational certificate in the checker computes the first 80 values by (4) and verifies

    sum_(L=1)^80 c_L(1)/(51/10)^L > 1.

This proves (3) with no asymptotic extrapolation from count data.

A closed-form lower estimate for all t follows by retaining only excursions extending in one direction after crossing. With L≥2 their number from a side with length s is exactly

    (2L-3)!! binom(s+L-1,L).

Indeed each extension grows its selected private gap by two, contributing consecutive odd multiplicities, and the final merge adds the last such odd factor and the final opposite gap. Summing the latter over nonincreasing opposite gaps is equivalent to appending one more positive gap value, giving the displayed binomial. The two choices of side and convexity therefore give normalized lower coefficients

    c_L^*(t)=3 Catalan_(L-1) (3t/4)^(L-1), L≥1.

Their series is 3z Catalan((3t/4)z). For 0≤t≤2 it reaches one at z=(1-t/4)/3 on or before its convergence boundary; for t>2 its radius is 1/(3t). Applying the finite-truncation criterion (6) to λ below the reciprocal threshold proves

    liminf (B_n(t)/n!)^(1/n) ≥
      3/(1-t/4)     for 0≤t≤2,
      3t            for t≥2.

At t=0 this is consistent with the exact unary chain constant 3. At t=2 both formulas agree. For general t the all-direction coefficient bound (4)–(6) can be strictly stronger, as the exact t=1 certificate demonstrates.

## 6. Reproduction and limits

[Exact Python recurrence and literal checker](../sims/all_active_agent37.py), exact blob 11908cad9aba6185e0f2412b8e6f5d55dd3ca647. Local PASS: all 371302 regular witness words through n=4, 1128 all-active saturated diagrams, literal 1221 reconstruction, exact cut and uncut polynomial agreement, scalar/polynomial recurrence agreement; exact rational 80-length renewal certificate. Scalar recurrence run through n=30 (uncut count 20489978049983115852019340198022210053527468176027688). These finite checks validate the recurrence and the stated rational inequality, not the general analytic proof by sampling. The endpoint-growth and factorial-scale arguments are independent analytic proofs; no claim of end-to-end Lean formalization. The earlier active-comb Lean file checks the finite structural core. The exact exponential growth constants and full global weighted species remain open; the present result concerns the all-active subfamily only.

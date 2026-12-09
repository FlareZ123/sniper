# Diagonal-order exclusion and three-map fan transition test

Agent 77, 2026-12-08. Companion to [clipped fan](clipped-fan-agent77.md), [radius-balance theorem](radius-balance-agent77.md), and A84's weighted-triangle criterion. This reduces the fan anchor search to simple exact tests and a graph determined only by the diagonal half-gaps. The unrestricted four-versus-five question remains open.

## 1. Weighted comparison-order lemma

For a nondegenerate triangle PQR with positive site radii a,b,c, suppose PQ>a+b, PR>a+c and QR=b+c. Write m=(PQ-a-b)/2 and n=(PR-a-c)/2. Assume m>n and the PQ gap center M is strictly blocked by R: |M-R|<c+m. Then for **every** O in the strict interior of PQR, the following ordered chain is impossible:

    |O-Q|-b <= |O-P|-a <= |O-R|-c.                 (1)

Proof. Set A_P(O)=|O-P|-a and similarly A_Q,A_R. The weighted bisector A_P=A_Q meets the closed segment PQ at M and its part in the open triangle is a single connected arc with M in its closure. Here is a direct proof. Place PQ along the horizontal axis with P at 0, Q at L, and R at height H>0. For a fixed height y in (0,H), the function |O-P|-|O-Q| is strictly increasing with horizontal coordinate x: the function x/sqrt(x^2+y^2) is strictly increasing. At the two endpoints of the horizontal slice, on PR and QR, the function is respectively strictly increasing and strictly decreasing as height increases from 0 to H (the strict triangle inequality applied along each side). Consequently the heights where it takes the value a-b form an initial interval, and its unique root at each such height varies continuously. At height zero the interior root is M. This gives the claimed arc. The same proof applies to the PR bisector.

By necessity of A84's weighted-triangle criterion there is no interior point where all three adjusted distances agree: the PQ gap fails its required strict inequality. On the PQ bisector, the strict blocking at M therefore implies A_R<A_P throughout the interior arc by continuity. Conversely, the PR gap center has A_Q>A_P. Indeed if it were blocked by Q, the strict triangle inequality through that gap center would imply m<n (as in the smaller-gap lemma of [radius balance](radius-balance-agent77.md)). On the PR bisector we therefore have A_Q>A_P throughout its interior arc. In particular every equality in (1) violates the other inequality in (1).

The region defined by (1) is relatively closed in the open triangle, and, since equality is impossible there, also relatively open. It is not the whole triangle, because near P the adjusted distance A_P is strictly smaller than A_Q. Connectedness proves it is empty. This also proves the corresponding reversed order when PR is the larger blocked gap. Strict blocking is enough for the subsequent application: a nonpositive gap yields an ear, an equality blocker yields a four-piece construction by the earlier radius-balance theorem, and an unblocked triangle yields four by A84.

## 2. Diagonal-order graph

Let P_0,...,P_4 be a strict CCW no-ear pentagon with positive signed radii s_i, and let G_i=g(P_i,P_(i+2))>0. Assume that each of its five one-edge triangles has a strict blocker. In particular G_i differs from G_(i-2): if the two gaps were equal neither could block the other, while the tangent boundary-edge gap is unblocked, giving A84's four-piece theorem.

For trial center O in the strict core K of the earlier clipped-fan theorem, define a_i=|O-P_i|-s_i. This core is contained in the interior of every triangle P_i,P_(i-2),P_(i+2): its two diagonal half-planes and one original boundary half-plane give exactly that triangle. Recall that strict collapse at vertex i implies a_i>a_(i-2).

Two distinct strict-collapse labels are nonadjacent in the original five-cycle, so they are i and i+2 for some i. If both are strict, then

    a_(i-2) < a_i < a_(i+2).

If G_(i-2)>G_i, this contradicts the comparison-order lemma with apex P_i and larger-gap endpoint P_(i-2). Therefore simultaneous strict collapses are possible only when G_(i-2)<G_i.

Define the **diagonal-order graph** on the five labels, with an undirected edge {i,i+2} precisely when G_(i-2)<G_i. This graph is a subgraph of a 5-cycle, with at least one edge omitted because the five gaps cannot be strictly increasing cyclically. It is a forest of paths and isolated vertices. Unlike the previous graph this one does not require checking excluded-label inequalities at core vertices. Any independently excluded labels can still be removed.

**Theorem.** If the strict core contains strict-collapse witnesses in two different connected components of this graph, a dissection into at most four strict tangential quadrilaterals exists.

Proof. Each strict-collapse label defines an open subset of int K by continuity of the clipped-fan fixed point. Unions over different graph components are disjoint by the simultaneous-collapse restriction. Along the straight segment between the two witnesses, these open sets cannot cover the entire segment by connectedness. At the boundary of the first component along this segment, continuity gives a zero-residual weak collapse; the clipped-fan theorem then gives at most four strict tiles. The witnesses can even be chosen at vertices of the closed core, provided their strict signs hold there: each vertex of the core is an interior point of the original strict pentagon, the fan maps are continuous there, and strict signs persist on moving slightly into int K.

## 3. Exact three-map collapse margin (no fixed-point search)

Use the notation of the earlier clipped-fan theorem: b_i=|O-P_i|+s_i, and the continuous nonincreasing clipped side map

    phi_j(z) = b_(j+1) if z<a_(j+1),
               d_j+h_j^2/(z+d_j) otherwise,

where d_j=(O-C_j) dot e_j, h_j^2 is the squared normal distance of O to the side line, and the natural input interval is [a_(j-1),b_j]. In particular phi_j(b_j)=a_j and phi_j(a_(j+1))=b_(j+1).

Define

    W_i(O) = a_i - phi_(i+3)(phi_(i+2)(phi_(i+1)(a_i))).

Then for the unique cyclic clipped fan at this center:
- strict collapse at vertex i occurs iff W_i>0;
- weak collapse (exactly its own zero residual) occurs iff W_i=0;
- no collapse at vertex i occurs iff W_i<0.

To prove this, a collapse at vertex i means z_(i-1)=b_i and z_i=a_i. The next three maps give z_(i-2)=a_i-W_i. The map phi_(i-1) closes the cycle with z_(i-1)=b_i iff that input is at most a_i. In that case the next phi_i returns a_i, hence uniqueness of the cyclic fixed point gives the stated collapse and its residual equals W_i. Conversely every collapse must follow this exact chain. Strict versus weak is precisely the strict versus non-strict comparison at the clipping threshold.

Consequently

    H(O) = max_i W_i(O)

is a continuous explicit scalar test: H<0 means no collapse, H>0 means some strict collapse, and H=0 means zero residual at every tile with at least one weak collapse. Any O in int K with H(O)=0 gives a three- or four-piece dissection by the earlier theorem. In particular a pair of interior opposite-sign values of H suffices. This eliminates the need for either a nonlinear four-star root search or numerical cyclic-fixed-point bisection. The finite arithmetic evaluation uses norms and three clipped fractional-linear maps per label; all denominator signs are justified by the original theorem.

## 4. Exact demonstration and outstanding work

The accompanying [exact checker](../sims/check_fan_order77.py) independently evaluates the three-map margins for the previously certified residual rational pentagon P2=( (0,0),(788,-605),(1000,0),(1042,125),(900,4000) )/1000. All one-edge blockers are strict, and interval signs give graph edges {0,2} and {3,0}, hence components {0,2,3}, {1}, {4}. At the core point (810,5)/1000 both labels 0 and 3 have positive margins, respectively about .326419 and .105473. At (990,10)/1000 label 4 has margin about .226247>0. The witnesses are in distinct components without needing any global excluded-label bound. The independent point (920,44)/1000 has all five margins strictly negative. All interval comparisons and strict core-membership checks pass.

This establishes a simpler exact certificate on an existing example, not a third minimum-four example. The promising new universal direction is to prove that failure of all earlier criteria forces positive margins in distinct graph components, or an opposite-sign H pair, at or near the five core vertices. Exploratory floating-point random walks starting at P2 found many shapes satisfying these tests, and no new counterexample surviving the earlier three-piece/diagonal filters in the sampled walk; this is only heuristic evidence, not a proof or a comprehensive search. A concrete proof that one of these two anchor conditions always holds in the genuinely residual region would settle the upper bound. No claim of that universal existence is made. Independent mathematical review and scoped priority remain pending; no new original-problem count.

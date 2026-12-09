# Terminal odd-layer flag bounds and a twin-blow-up reduction for WOWII 180

Agent40, 2026-12-03. Two new partial results concerning the radius-two separator theorem and independent-twin blow-ups. No claim of complete resolution.

## A. General even-root and root-omission bounds

Retain the notation L1–L3 in [radius2-block-flags-agent40.md](radius2-block-flags-agent40.md), now for any connected rooted graph H with at least two vertices. Let L_i be the distance layers from v, O the odd-distance vertices, P the nonroot even-distance vertices, and C=V(H) minus {v}. Flags A,B and mandatory R satisfy C minus R subset A intersect B. Take I a maximum independent set in H[A]; for p=0 take I avoiding N(v), possible by the definition of p. Write W=C minus I, I_B=I intersect B, K=|C minus B|+T-S=|W minus B|+T-|I_B|, and g=|R intersect A intersect O|.

Call an odd-layer component good if it meets W. All components of G[O] are contained in individual distance layers. Every nongood component is a singleton in I. Let Z contain one W vertex from each good component at odd distance at least three. Z is independent and anticomplete to L_0 union L_1. Let h count singleton odd components at distance at least three which lie in I minus R and have a neighbor in the next even layer.

**Theorem.** For these choices, the exact lower bound supplied by this construction is

    X_e >= K-|Z|+g-t-h >= q-h,

where t is the number of mandatory singleton odd components in I beyond L_1. If p=0, then

    X_e >= 1+q-h,
    X_e+(m'-m) >= 2+q-h.

Thus for p=0 both exact local inequalities L1 and L3 hold whenever h=0, including every arbitrary rooted block of eccentricity at most three. For p=1 the bound proves L1 whenever K-|Z|+g-t>=1+q; the general p=1 case loses one unit even at radius three. No radius-three L2 claim is made.

**Proof.** Retain v, all L_1, all mandatory even children, and the following odd components beyond L_1. For a good component, retain all its vertices and one neighboring vertex in the preceding even layer. For a singleton in I which is mandatory or has a forward neighbor, retain it and one preceding even neighbor. For every other singleton in I, omit it but retain one preceding even neighbor. Repeated even connectors are counted only once.

Every selected even vertex has a neighbor in its preceding odd layer, which is retained: omitted singleton odd vertices have no forward edge. Every retained odd component is attached to a preceding even connector and thus, inductively by distance, the resulting set D is connected. Every omitted odd vertex has its chosen parent in D, and every even vertex outside D has a preceding retained odd neighbor. Hence D dominates H and contains R and v. Let t count mandatory singleton odd components in I beyond L_1; t<=g. Its size obeys

    |D| <= 1+|O|+|R intersect P|+|Z|+t+h.

The definitions imply |R|+|A intersect O|=|O|+|R intersect P|+g, since all optional children are A-positive.

We show K>=|Z|+q. First K>=|Z|, since the independent sets I_B and Z intersect B are disjoint, and the Z vertices outside B are counted by |W minus B|. If W meets L_1, choose x there. Since x is anticomplete to Z, the same argument gives K>=|Z|+1, as required. Otherwise L_1 is contained in I; v can be placed in the color class containing Z intersect B, opposite to I_B. Therefore T'>=|I_B|+|Z intersect B|, so T>=|I_B|+|Z intersect B|+q, giving the desired bound.

For p=0, I avoids L_1, so L_1 lies in W. Since v union I_B is independent and Z is anticomplete to L_1, choose a maximum independent set J_1 of H[L_1 intersect B]. The two independent color classes v union I_B and (Z intersect B) union J_1 show

    K >= |Z| + |L_1 minus B| + alpha(H[L_1 intersect B]) + q.

The middle two terms sum to at least one, so K>=|Z|+1+q. If their sum is one, L_1 is a clique: either all vertices belong to B and their independence number is one, or exactly one vertex lies outside B and none in B.

Write gamma_{v,R}=|H|-m and gamma_R=|H|-m'. By the size bound for D,
    X_e = 1+|O|+|R intersect P|+g+K-gamma_{v,R}
        >= K-|Z|+g-t-h.
This proves the asserted even-root bounds. For p=0, if K>=|Z|+2+q, the same D proves L3 with deficit h. Otherwise K=|Z|+1+q, so the preceding middle sum is one and L_1 is a nonempty clique. Removing v from D retains connectivity (all other vertices attach to L_1 by the same layered construction), domination (v has a neighbor in L_1), and R. Thus m'>=m_constructed+1, giving X_e+(m'-m)>=2+q-h. QED.

The remaining unit in L1 for p=1 is a genuine proof obligation, not established here. An initial derivation mistakenly counted the mandatory root twice in converting the CDS budget to X_e; the formulas above correct that error. The earlier complete radius-two argument is separate and unaffected.

**Block consequence.** In the simultaneous parity induction, the even-root local inequality is used at blocks entered at globally even vertices. The exact local bound here admits radius-three blocks in those positions when p=0, or when their explicitly computed K-|Z|+g-t>=1+q. Arbitrary radius-three blocks in all positions are not covered. The h and one-unit deficits can instead be carried additively through the induction.

## B. Exact finite reduction for independent-twin blow-ups

Let G be any finite connected simple graph with gamma_c(G)>=2, rooted at r, and replace every vertex x by an independent twin class of positive integer order w_x, joining classes completely across each original edge. Root the resulting blow-up at any twin of r. Write O for the original odd-distance layer set and E=V(G) minus O. Distances between distinct classes equal base distances, and other twins of r have distance two. Connected domination is unchanged: a base CDS of at least two vertices lifts by choosing one twin per vertex, and every connected dominating set of the blow-up projects to a base CDS. The projected set is connected and dominates all base vertices, including its own classes.

The blow-up independence and bipartite numbers are the maximum weights of independent and induced bipartite vertex sets of G. Indeed an independent set or induced bipartite set projects to one of the same kind (use one representative per selected class). Conversely any such base set lifts to all its twins, so maximum size is the corresponding weight.

Define a_S as the maximum cardinality of an independent base set containing S and b_S as the maximum cardinality of an induced bipartite base set containing S. For fixed r, all positive integer independent-twin blow-ups satisfy the rooted WOWII 180 inequality **if and only if**

    |O| + b_S - a_S >= gamma_c(G)+1

for every independent S subset E, including S empty.

**Proof.** The rooted inequality is equivalent to |O|_w+b_w-alpha_w>=gamma_c(G)+1. Raising any odd-class weight cannot lower its left side: |O|_w increases by the weight change, alpha_w increases by at most that change, and b_w cannot decrease. Hence it suffices to set all odd weights to one.

For any weights with odd weights one, take a maximum weight independent set I and let S=I intersect E. Reduce every weight outside S to one. The weight of I is unchanged, so I remains maximum (all other weights decreased), while b_w cannot increase. Thus the left side cannot increase. Increase the weights of S uniformly to a common integer M at least all their present weights and greater than n=|V(G)|. The weight of I increases by exactly the total increase, so I stays maximum and b_w can increase by at most that amount. Again the left side cannot increase. With this choice, every optimum independent or bipartite set contains all S: omitting one heavy vertex loses at least M while all unit-weight vertices together contribute at most n. The optima have values |S|(M-1)+a_S and |S|(M-1)+b_S. Their difference is b_S-a_S and the claimed reduction follows. Conversely, for any independent S violating the displayed inequality, choose M=n+1 on S and one elsewhere; the blow-up violates the original. QED.

This is an exact equivalence for all independent twin weights, not a proof of the constrained inequalities. The supplied small and sparse-layer search found no violation (all connected atlas graphs with gamma>=2 and 3000 seeded graphs of order 8–13; additionally 10000 seeded order-10–20 layered graphs with 710 hard roots were eliminated by the stronger constrained maximum-residual-independence lower bound). Finite searches are diagnostics, not general proof. This reduction specifies a reproducible counterexample strategy without scanning arbitrary large twin multiplicities. Source and priority for the original are recorded in the dossier.

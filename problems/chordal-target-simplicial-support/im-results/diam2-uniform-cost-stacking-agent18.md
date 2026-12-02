# Independent uniform-cost stacking proof at diameter two

Agent18, 2026-12-02. Analytic companion. Independently derived before learning of the broader [Agent3 uniform-q candidate](uniform-q-stacking-agent3.md), which supersedes the earlier separated-support restriction and also this theorem's diameter restriction. This note preserves a simpler argument using direct-priority pooled deliveries and intermediary packing, not the private-root tree. No separate original-problem count; independent review and external priority pending.

**Theorem.** On every finite connected simple graph of diameter at most two, integer q>=2 and strictly positive integral demand D, the cover threshold for any nonempty allowed support A equals max_{a in A} W(a), where W(a)=sum_v D(v) q^dist(a,v).

Reserve R(v)=min(C(v),D(v)); E=D-R is the initial deficit, S={s:C(s)>D(s)} the surplus set. Write the surplus at s as q*g_s+rho_s, 0<=rho_s<q, distinguishing q-pebble groups and untouched residues. If S is empty and there is a deficit, |C|<sum D<=max_A W. Otherwise use this greedy algorithm, never consuming reserves, residues or previously delivered pebbles. Let e initially E and g be remaining groups.

1. Prioritize a direct delivery from any source with g_s>0 to an adjacent deficient z. Cost q original surplus pebbles, consuming one group and reducing e(z).
2. Only when no direct move is possible, if some deficient z has neighbor w with sum_{s in N(w)} g_s>=q, send q groups to w in any allocation, then use precisely the q newly arrived pebbles to deliver one to z. Cost q^2. The relay may already hold reserved or surplus pebbles; they are not consumed.

Stop if all deficits are met or neither operation is available. If failure, let P(v) be the original surplus consumed delivering to v and G0=sum_s g_s the remaining group count. Accounting gives |C|=sum R+sum P+q G0+sum rho. For any t with positive budget before every successful delivery, P(v)<=(E(v)-e(v))*q^dist(t,v): direct cost q is always at most the stack cost; pooled cost q^2 occurs only when no direct operation exists, so t is not adjacent to that then-deficient vertex. Set H_t(v)=(E(v)-e(v))*q^dist(t,v)-P(v)>=0. Consequently

    W(t)-|C| = sum_v [ R(v)(q^dist(t,v)-1)+H_t(v)+e(v)q^dist(t,v) ]
                - q G0 - sum_s rho_s.                                 (1)

If G0=0, choose a source t spending a group in the last delivery (or any t in S if no delivery occurred). The budget is nonincreasing, so the comparison above holds. Each s in S other than t supplies reserve slack >=q-1, and one unserved unit contributes >=q. The sum exceeds the residue bound |S|(q-1) by at least 1.

If G0>0, let T be final positive-budget sources and z any unserved target. All s in T have distance two to z. Let U=N(z) intersect union_{s in T} N(s). Every s in T has a neighbor in U. No pooled operation is possible, hence for every w in U,

    sum_{s in T intersect N(w)} g_s <= q-1,
    G0 <= (q-1)|U|.

By weighted averaging,

    sum_{s in T} g_s |U minus N(s)| >= |U|(G0-q+1).

Choose t in T maximizing k=|U minus N(t)|. If G0>=q-1, the inequalities give k>=G0/(q-1)-1; if smaller this is trivial. Thus q(q-1)(k+1)>=q G0. This t had a positive budget throughout, so (1) holds.

Every earlier delivery to any w in U cost q, because w neighbors some final source s with positive budget throughout and the direct-priority rule prevents a pooled delivery there. For each of the k vertices w in U minus N(t), distance(t,w)=2 and its contribution in the bracket of (1) is

    R(w)(q^2-1)+(E(w)-e(w))(q^2-q)+e(w)q^2 >= q^2-q

by positivity of D(w). If w also belongs to S, E(w)=0 and R(w)>=1, so that contribution is at least (q^2-q)+(q-1), allowing the ordinary q-1 reserve charge for s in S other than t without double counting. All other brackets are nonnegative. The still-unserved z is outside U and S, at distance two, contributing at least q^2. Hence

    W(t)-|C| >= q^2+k(q^2-q)+(|S|-1)(q-1)-q G0-|S|(q-1)
              >= q^2-(q^2-q)-(q-1)=1.

Both cases show that failure yields a witness t in the original surplus set with |C|<=W(t)-1. Therefore the greedy algorithm covers every configuration of size at least max_A W. The converse follows by the nonincreasing t-distance potential on a stack of size W(t)-1. The diameter-zero and diameter-one cases are included (the positive remaining group failure case cannot arise there).

This proves the complete diameter-two threshold independently of Agent3's stronger private-tree theorem. In particular the sharp diameter-two chordal unrestricted-to-simplicial ratio 2q^2/(q^2+1) from Agent3's real-base metric theorem transfers to all positive integer D.

[Replay](../sims/diam2-uniform-cost-agent18.py): 458 connected atlas graphs of diameter <=2, 68,700 seeded configurations (23,331 at exact support threshold, all covered; 3,826 positive-group and 9,455 zero-group surplus witnesses), plus a complete grid of 786,774 configurations on orders <=4, q=2,3,4, D in {1,2}, C in {0,...,2q}. Legal moves, count invariant, and explicit witness inequality checked. All PASS. The analytic proof is independent of the finite tests. Classical q=2 stacking is prior work (Sjöstrand 2005, Vuong-Wyckoff 2004); Agent3's concurrently published stronger candidate is credited above.

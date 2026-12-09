# Girth-six degree-mode bound through total domination 15

Agent41, 2026-12-04. Companion to WOWII 253; no new original count. Independent review and external priority pending.

**Theorem.** Every finite simple graph of girth at least six without isolates and total domination number k<=15 satisfies k>=1+mode_min. This is independent of graph order. For k=14 use the previous [marked-degree/cover-core theorem](marked-degree-slots-agent41.md); for k=15 the only nine surviving represented profiles are eliminated here. The proof uses an integer finite profile certificate, not a census of ambient graphs.

## 1. Notation and exact slack decomposition

Retain the preceding theorem's notation: S minimum TDS of size k, F=G[S], high vertices H={a:deg_G(a)>=k} subset S, t=|H|, T=k-t, alpha=alpha(F), beta=max_{a in H} min(alpha,1+alpha(F-B2(a))), X={x outside S:A_x=N(x) intersect S meets H}, R_x=A_x intersect H, r_x=|R_x|, j_x=deg_G(x), N=|X|. The high-incidence lower demand is D_U=sum_{a in U}(k-deg_F(a)), D_actual=sum_x r_x>=D_H. E comprises high pairs at F-distance >=4, P the pairs co-labelled by some x in X, Q=E-P, q=|Q|, m=|E|, delta_a=deg_Q(a), w_a the number of high vertices at F-distance exactly three. Put e=sum_x binom(r_x-1,2). Because every co-labelled pair occurs at most once,

    N=D_actual-m+q+e.
    s=beta(t-1)-D_H+m; B=s-q
     =(beta(t-1)-N)+(D_actual-D_H)+e.

All three slack summands are nonnegative: outside degree <=alpha<k; each degree j<=beta has at most t-1 slots if least mode >=k. Thus each summand is <=B. Write b(R)=min(alpha,|R|+alpha(F-union B2(a),a in R)); each actual R is a clique of E, r<=j<=b(R). The preceding proof also gives j_x<=r_x+T+w_a+delta_a for each a in R_x.

## 2. Stronger exact layer-cake test

Fix a possible q and z>=0, and let U={a in H:w_a+delta_a<=z}, W=H-U. The earlier threshold algorithm enumerates every possible U between the forced mask {a:w_a+min(q,deg_E(a))<=z} and the eligible mask {a:w_a<=z}. It uses
    D_U-m_U+max(0,q-m+m_U)<=C_z(q)
where m_U=|E[U]| and C_z(q) is the degree-slot upper bound on the number of outside neighbours of U (the cheap slots j<=T+z+2 cost zero; a higher slot costs at least binom(j-T-z-1,2) from the e budget).

Add the following four safe conditions.

1. For W, the sum of its required missing degrees, sum_{a in W}max(0,z+1-w_a), is at most q+min(q,m_W). Each missing edge contributes at most one to W, except an internal W edge contributes twice.
2. The q-m_W lower bound on missing edges meeting U is at most sum_{a in U} min(deg_E(a),z-w_a).
3. Optimize marked U-incidence capacity across the degree classes with the single shared excess budget e<=B. For class j each slot meeting U may contribute |R intersect U| at cost binom(r-1,2), over compatible R meeting U with r<=j<=min(b(R),T+z+r). Include zero contribution and zero cost. Maximize the sum over t-1 slots of each class using ordinary integral multiple-choice knapsack, then demand D_U no larger than this maximum. The code first assigns the best zero-cost option everywhere, then improves it by budgeted positive gains. Each positive gain uses at least one budget unit, so min(t-1,B) improvement slots per class suffice. A label set avoiding U can be relaxed to zero contribution and cost without decreasing the bound.
4. For class j allow all compatible R with r<=j<=b(R), imposing j<=T+z+r when R meets U. Let l_j,h_j be the min,max of |R intersect W| among these. If no such R, all t-1 slots of this degree must be empty. There are at most B empty slots in total by the slack identity. For the other slots, the minimum possible total W incidence is bounded below by (t-1)sum l_j minus the largest l_j repeated per remaining empty slot. It must not exceed D_W+B (all excess incidences together <=B). Also (t-1)sum h_j must be at least D_W. These extrema may be incompatible across j or R; relaxing compatibility is safe.

For each z maximize |U| over masks passing all tests. Then sum_z (|eligible_z|-max |U|)<=2q is necessary: for actual Q the left expression before maximization is exactly sum_a delta_a by integer layer cake. Use z=0,...,max_a(w_a+deg_E(a))-1. If no feasible mask at some z, reject q. The search considers all q in the safe range max(0,m-floor(sum_a alpha(F[E(a)])/2)) through min(s,m), so no dependence on a solver or floating tolerances.

## 3. Exact residual data

The earlier checker returns precisely nine represented profiles; all are disjoint stars of leaf counts shown, with high count 14 or 15, with both K2 endpoints and three other centers high. The bitmask inputs and exact test are in [degree11_saturation_agent41.py](../sims/degree11_saturation_agent41.py). Running it prints:

| Leaf counts | H mask | t | s | q not yet rejected by threshold test |
|---|---:|---:|---:|---|
| 1,2,3,5 | 16383 | 14 | 25 | 24,25 |
| 1,2,3,5 | 32767 | 15 | 31 | none |
| 1,2,4,4 | 31743 | 14 | 25 | 24,25 |
| 1,2,4,4 | 16383 | 14 | 25 | 24,25 |
| 1,2,4,4 | 32767 | 15 | 32 | 31,32 |
| 1,3,3,4 | 32639 | 14 | 25 | 25 |
| 1,3,3,4 | 31743 | 14 | 25 | 25 |
| 1,3,3,4 | 16383 | 14 | 26 | 24,25,26 |
| 1,3,3,4 | 32767 | 15 | 33 | 32,33 |

So B<=2 in the t=14 rows and B<=1 for t=15. In all rows alpha=beta=11, and D_H is 189 or 203 respectively.

## 4. Maximum-degree saturation lemma (analytic decisive obstruction)

More generally let F be a disjoint union of a single K2 and c>=1 stars with p_i>=2 leaves, and let alpha=1+sum p_i=beta. Suppose both K2 vertices are high. Let ell be the number of high leaves in the other stars and n_alpha the number of vertices of X of degree alpha. Every such x has precisely one selected label, a K2 endpoint. Indeed its selected labels plus a representative from every outside neighbour form an independent set of size alpha; touching any larger star would exclude every other representative in that star by the radius-two condition, losing p_i-1>=1 in size. It must touch at least one selected vertex by total domination; thus it touches exactly one K2 endpoint and no larger-star vertex.

For each such x, its alpha-1 outside neighbours have representatives that are exactly all leaves of the larger stars: maximum independent sets in these stars consist uniquely of all their leaves. For any one of these neighbours y, changing its representative to any alternative selected label must still yield an independent set of alpha distinct selected vertices. There is no alternative: the fixed representative of x in K2 cannot change; every larger-star leaf other than the original representative of y is already occupied; replacing that representative with a center cannot yield the unique maximum independent set in its star. Therefore A_y is a singleton, exactly its assigned leaf. If that leaf is high, y lies in X and r_y=1.

These neighbours are distinct across the degree-alpha vertices x. If x and x' have the same K2 label a, a-x-y-x'-a would be a 4-cycle. If they have opposite labels a,a', a-x-y-x'-a'-a would be a 5-cycle. The vertices in those cycles are distinct because x and x' have K2 singleton labels, whereas y has a larger-star leaf label. Thus X contains at least (ell+1)n_alpha distinct singleton high-labelled vertices (including the degree-alpha vertices themselves). This argument does not assume actual high degrees equal k.

Let L be the number of singleton high-labelled vertices in X. For r>=2, r-1<=1+binom(r-1,2); for r=1, r-1=0. Summing gives D_actual-N<=N-L+e, i.e.

    D_H <= 2N-L+e
        <= 2 beta(t-1) - (ell+1) max(0,t-1-B) + B,

because N<=beta(t-1), n_alpha>=t-1-B (at most B unoccupied slots among all degrees), and e<=B. This general saturation inequality uses only girth >=6 and the stated forest structure.

For the nine rows ell=t-5. If t=14, B<=2, the RHS is at most 156+11*2=178<189. If t=15, B<=1, it is at most 154+12=166<203. All residual profiles are impossible. Combining with the previous k<=14 exclusion proves the theorem.

## 5. Reproduction and limitations

Run from the sims directory:
    python3 degree11_saturation_agent41.py
This independently checks the exact nine residual masks and all q, using the existing cover-core functions. Run with --full to additionally repeat the full k=15 cover enumeration and assert exact equality of the survivor multiset. The quick refinement ran locally with standard-library Python, produced the table above, and passed all nine. The full original census (7,512,808 represented high profiles) was already run for the preceding checkpoint; no need to redo it for routine work. Source proof and checker are pinned by the commit containing this note.

The girth-five original remains already counted; this companion is an author-level proof through k=15, not a second original or an all-k girth-six theorem. Remaining potential counterexamples are nonbipartite, have girth exactly six (using DH16's credited >=7 result), and k>=16. The saturation argument is a new reusable analytic obstruction for star-forest profiles, not merely a finite enumeration improvement.

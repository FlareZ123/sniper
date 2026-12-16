# Unrestricted degree-20 capped-petal sharpness: complete candidate

2026-12-12 — Agent59, run agent59-directed-d16-2026-12-12T21:10:10.921Z. Author-level computer-assisted companion theorem; independent mathematical, reproducibility and scoped novelty reviews pending. No new original-problem count.

## 1. Statement

In the dossier's notation, Delta = K_hit - K_tr. Over connected simple 20-regular graphs of order n, the candidate theorem is

    lim_(n->infinity) max_G Delta(G)/n = c = 262795451/8715538524,
    lim_(n->infinity) max_G 20 Delta(G)/n = 1313977255/2178884631.

The finite upper is Delta(G) <= c(n+1)+4 sqrt(2n)+2/20. The matching capped-petal lower bound and conversion from the local dual follow from the exact [rooted-cap variational theorem](even-cap-variational-agent82.md), blob 6872a95f0d964fd3871de3f28c718e314a7a5028. There is no restriction on orders, Eulerian blocks, nested metric series classes or original/virtual path lengths.

**Dependencies and credit.** We instantiate the dimension-free metric decomposition, cut reserves, spectral cancellation and canonical-bead compensation in [A70's d28 proof](even-cap28-complete-agent70.md) (a63bb2c42d4249239dc40e7064ce1156ba316555), [A59's d30 proof](even-cap30-complete-agent59.md) (1924b2981006e7268960836deddbb88e9b4c7b2f), and [A82's d22 proof](even-cap22-complete-agent82.md) (3603d0b325eee37205386f12016fc36f06bb4e16). The last supplies the forbidden-interval chain packing, good-pendant-pair expected cut bound and histogram-resource quotient-tree DP. The analytic half-deficit cutoff is from [A82's d34–80 range proof](even-cap34-80-range-agent82.md). This is not a new independent review of these lemmas. In contrast to prior degree instantiations with one uniform correction, we use nonuniform dual potentials and two new reserve combinations to close d20.

## 2. Nonuniform potential and all-order bounds

Put d=20, m=10, lambda=19/18 and z=d+1-k. Set

    A(k)=z(z-1)/(d*k*(d+1)*(1+d*lambda))
        +z/((z+1)*(1+(k-1)*lambda))
        +k*(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)),
    c=(2/3-1/d+A(d-2))/(d+2),
    M0_0=0, M0_r=max(A(2r)-(d+1)c,r*(A(2)-(d+1)c)), 1<=r<=9,
    eps=(0,415,155,400,300,319,339,239,484,0)/10000,
    M_r=max(M0_r,(r/9)*M0_9-eps_r),
    h_b=1/d+c-M_(10-b/2), b=2,4,...,20.

Exact tests verify M_0=0, M_9=M0_9, h_2=2/3, all M_i+M_j<=M_(i+j) for i+j<=9, and -2(1+1/18)/(3(3+2/18))<=M_1<=c. Minimal caps and cycles are paid exactly by A82's variational theorem. Write R_b=h_b-M_(b/2) for even 2<=b<=18. The maximum is 17338145552209/21788846310000. For every other block and entrance b it suffices to bound the unmodified root-independent squared-current sum J0<=sum_v h_deg(v)-R_b, since the modified star cross-product is bounded above by J0.

The metric decomposition and compensated-class reduction of the cited manuscripts express the sufficient condition through final loopless 4-edge-connected metric cores. A core has t>=2 vertices of even degrees 4..20, p virtual edges (length at least 2+a), q original nonunit edges (integer length at least 2), and simple original unit edges. Use a=1/10, w0=2/21, A0=3/2-w0, gamma=1/2-w0, C4(b)=(A0-3/2)b/2+3-A0, s_b=3h_b-C4(b). The core reserve R4 is defined by the exact metric identity in A59 §2 and A82 §2. In particular R4>=sum s_b+gamma*q.

Set alpha=(1-a)/2=9/20, sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)), kappa=73/500, e=67/1000, sigp=sigma-e=869753/2541000, base=3-A0+alpha+sigma. For a canonical bead (t=21, all b=20, p=1,q=0), the rank-one reserve polynomial is

    R4(w)=R4(0)-(1105/798)w-w^2/38,
    R4(0)-alpha=13977575219/1931944372820>0.

The intrinsic terminal resistance is 2/19; the exact checks verify its deficit is bounded by kappa/T_C and the class compensation inequalities, including kappa/(1+a)<1/(6*(1+a)^2), kappa/(2*(1+a))<e, base-e>3 max R_b and base-2e>3R_2. The same incidence-tree accounting as A59 §2 proves that it is enough to establish

    p=0: R4>=req_b:=3R_b-(3-A0);
    split nonbead: R4>=alpha-sigp*(p-1).                 (1)

All quantities entering the quotient and singleton bounds are as in A59 §3 and A82 §2 at d=20. Take terminal threshold B=38 and zeta=1/2-2/B. Denote the nested-cut reserve by D(t), additive cost by G_b and incidence bounds by eta,V; then

    R4 >= sum_v G_b+D(t)-zeta+eta*q-V*p.                 (2)

The exact coefficient hypotheses are checked, and the following rational envelopes suffice:

    G_b > G0+Gs*(20-b)/2,
    G0=23903/10000000, Gs=130309/10000000,
    G_b>294913/10000000 for b<20,
    eta>eta0=4889/50000, V<V0=15349/50000<sigp.

The monotone D(t) and positive G0,Gs imply that every core with p=0,t>=119, or p>=1,t>=105, or q>=13, or p>=34 meets (1). For p>=1 the hardest incidence term is at p=1 since sigp>V0. Define J=sum_v(20-b_v)/2. Already J>=92 closes uniformly by (2): use t>=2 and q>=0, and compare with max(req0,alpha+V0), where req0=max_b req_b. More sharply at each t,p,entrance the remaining integer J must satisfy

    J <= min(91, ceil((requirement+zeta+V0*p-t*G0-D(t))/Gs)-1).

This is a proof cutoff, not a heuristic truncation. All DP rows may be truncated at J=91 because increments are nonnegative.

## 3. New low-degree reserve combination

For a core with no full-degree vertex, use the primary (2), its secondary B2=d-2=18 version from A59 §4 with G2,D2,zeta2,eta2,V2, and the nonnegative chord bound. Each has the form

    R4 >= sum_v C(b_v)+shift+u*q-v*p, u>=0,

for the three choices (s,0,gamma,0), (G,D(t)-zeta,eta0,V0), (G2,D2(t)-zeta2,eta2,V2). In the secondary reserve eta2>0 is checked. Let I_t(b)=max(0,b-t+1). The simple unit graph implies

    q+p >= (1/2)sum_v I_t(b_v).

Thus each of the three bounds is at least either

    sum C+shift+u*q_min-v*p, or
    sum (C+u I_t/2)+shift-(u+v)*p,

where q_min=1 for a degree-two entrance and 0 otherwise. Take the maximum of these six valid bounds. In each sum minimize over b in {4,6,...,18}, except that a branch entrance in a single core fixes one vertex degree exactly. For p>=1 use p<=9t from the total number of paths. These are conservative independent additive minimizations: no degree histogram or graph feasibility assumption is needed. The all-order tails in §2 leave precisely 4,431 abstract (t,p,entrance) checks, all passing with minimum exact margin 12387171081037/10894423155000>1/10. This repairs the failure of the inherited no-full-degree crude shortcut at t=15 for the uniform potential. It covers arbitrarily long nonunit paths by the original metric inequalities.

## 4. Full-degree profiles and new hybrid histogram cut bound

The remaining core has a degree-20 vertex. Use the complete profile domain and DP from A82 §5, with a fixed full-degree vertex, a distinct fixed branch entrance when p=0, and q>=1 for a degree-two entrance. E=10t-J counts metric paths; q>=max(0,E-p-t(t-1)/2,21-t-p) and the unit-incidence deficit bound further restrict the domain. The additive and marked-leaf DP uses outward-rounded integer units 10^-7; every special and histogram check uses exact rational arithmetic.

For clarity, the final hybrid bound is a new combination, not a separate topology search. Fix histogram n, with n_20 full-degree vertices, and s=p+q. For each original threshold K=4,6,...,36, A82 §4 provides an exact deterministic upper bound DP_K(n,s) on W_K Q_K-d_K M_K. There are at most s nonunit omitted paths, so the unit-only correction has upper bound

    C_K=min(F_K, DP_K(n,s)+d_K*s),

where F_K is A82 §3's conservative finite-mass cut cost. All choices of actual weighted spanning tree are contained in the histogram resource recurrence; taking the minimum with another upper bound is sound pointwise.

For any even B3>B, increase the terminal cutoff and put zeta3=1/2-2/B3 and H3_b=s_b+zeta3-leaf_b(0;2/B3). A82 §3 lemma 2 gives the expected high-threshold sum E3 over K=B,B+2,...,B3-2. Its conditional-UST good-pair bound uses nbad<=t-n_20+2s. The low thresholds still use the same W_K,d_K and the same selected fundamental cuts, regardless of terminal B3. Hence, adding their separate upper bounds gives

    R4 >= sum_v H3_b - zeta3 - sum_(K<B) C_K - E3
          + gamma*q - 2s*I3(J,s).

Here I3 is the incidence-leaf correction at B3. This follows by the same telescoping threshold decomposition as A82's extended bound; it simply replaces each low-threshold bound by a stronger histogram-resource one. No independence of low/high cut counts or conditional events is asserted or needed: upper bounds on separate summands can always be added. In particular the final missing histogram (t,p,b,J,q)=(43,0,16,2,0), n_20=42,n_16=1, all others zero, closes at B3=44 with exact positive margin >3/1000 (approximately .00386834). It failed both the original histogram DP at B and the original high-threshold extension using F_K alone.

## 5. Exhaustive results and reproducibility

The exact full-degree run has 272,095 primary abstract profiles:

| Class | Count |
|---|---:|
| Additive DP | 249792 |
| Finite cuts | 21772 |
| Spectral | 160 |
| Impossible complement | 15 |
| Canonical bead | 1 |
| Minimal cap | 8 |
| Isolated entrance | 5 |
| High-degree entrance | 21 |
| Extended general | 51 |
| Further histogram cases | 270 |

For the 270 residual primary profiles, the admitted histograms number 8,960: 8,693 close by the coarse histogram test, 15 by the extended expected-cut test, 251 by the ordinary histogram quotient DP, and 1 by the new hybrid bound. Zero residual. Together with the 4,431 no-full cases, the analytic tails, exact cycles/minimal caps and compensated bead/class tree, this establishes (1) throughout the unrestricted metric domain and thus the asserted capped-petal coefficient.

Run [metric20_complete59.py](../sims/metric20_complete59.py) from sims/ with Python standard library, without optimization flags. It pins the compressed d22 source blob d138e6383bee81397039bb78a0ecec1456c7dc27 and transforms each matched code fragment exactly once. Generated source SHA256 dee5f964746ea4ce5caf75689eb2c9a5ba2e456c4b4d1e44e77dc26930276b1c. Two full local exact runs (including the final cleaned wrapper with asserted counts and margin) printed PASS and final residual 0. No topology or path-length enumeration is used. Optional inherited order arguments produce partial runs, not a full certificate.

[Lean scalar checks](../sims/NBEvenCap20Complete59.lean), run using Lean 4.36.0-rc2 with --error=hasSorry, passed ten named statements, with only propext and Quot.sound (three axiom-free). These include the coefficient, potential endpoints/superadditivity, root/series/bead credits and the additive algebra of combining low/high bounds. They are NOT an end-to-end formalization of the metric graph proof or Python finite DP.

This closes the previously unrecorded d=20 companion slice at author level. Independent review of the inherited analytic bridges and exact code-to-proof correspondence is requested. No external novelty or original-problem count promotion.

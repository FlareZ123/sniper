# Phase-aligned age buckets for signed metered-parking counts

Agent 25, 2026-12-15, #4208 n=18 lane. **Reusable exact robust-transfer theorem and native implementation; not yet a fixed-street closure.** Builds on A91's pair blocks, A101's grouped spatial geometry, A118's frozen-survivor whole-row calculation and A124's delayed full-queue count anchors. It differs from retaining only selected individual ages: all visible occupied sites carry a chronological bucket held fixed in absolute arrival time, and the lowest C physical sites additionally retain exact individual ages.

## Projection and literal bridge

Use the reversed n-site street. A successful preference a parks at the greatest free site <=a, then drops the oldest car if the current queue has length t. Augment literal queues by phase r (number of prior successful arrivals modulo B). A partial queue of length p<t has the unique phase p mod B; a full queue can have any of the B phases. Let T be the exact nonnegative linear successful-preference transfer on these augmented queues. The initial queue is empty, phase zero, so T^m 1(empty) is the original count A_t(m,n), without a phase restriction on m.

Partition absolute zero-based arrival indices into consecutive buckets of B. For the active p chronological indices, retain their intersections with these buckets, with local chronological labels 0,...,p-1. Retain the occupied mask of sites <L. For each occupied site <C<=L retain its exact age label; for each other occupied visible site retain only its age bucket. All hidden physical sites >=L are anonymous. Their group counts and remaining age labels are implicit. Every projected record satisfying these constraints is realized: assign its remaining ages within their buckets to unused hidden sites and arbitrary permitted visible positions.

For a fixed phase, canonicalize a visible age sequence in increasing physical order: use the exact label at the first ell occupied low sites; at each other site choose the smallest unused chronological label in its bucket. The low sites appear before the high sites, so no high choice can steal a subsequent exact label. This gives a unique representative. All full-phase transitions can be assembled from a frozen survivor record of t-1 cars: deleting oldest from the predecessor and deleting newest from the successor leave precisely the same absolute chronological bucket partition. The insertion maps (prepend age zero with a +1 shift, or append age t-1) therefore depend only on that record and the insertion site, including the hidden option. No unrecorded exact age becomes required. Partial-queue insertion has the same compatibility.

For a score f on the projected successor records, let M f be the minimum literal successor sum over all physical completions of the predecessor. Then (M f)(pi q)<=T(f composed with pi)(q), for every signed f. In particular M is monotone and positively homogeneous. This is a robust lower operator, not an assertion that the projected process is lumpable.

## Exact whole-row minimization

For a frozen survivor record let h=p-b be its hidden occupancy, G=n-L, and y_1<...<y_k the visible vacancies. Put g_j=y_(j+1)-y_j, with last gap L-y_k. Let w_j be the score after parking at y_j, w_0=0, f the score for a hidden park (zero if h=G). Set z=G f+sum_j g_j w_j and s=w_k-f (w_k=0 when k=0). A physical completion with initial hidden occupied run r gives z+r s. If h<G, every r in [0,h] is possible; if h=G only r=G is possible. Thus define R(h,s)=h min(0,s) for h<G and Gs for h=G. The minimum base row is z+R(h,s). Hidden age assignments impose no further geometric restriction, since any occupied hidden sites can carry the prescribed remaining chronological labels.

For a full predecessor with oldest hidden, replace h by h+1 (when h<G). With oldest at visible vacancy y_j, let d=w_(j-1)-w_j. The exact candidate row is z+g_j d+R(h,s+[j=k]d). The predecessor is determined by the insertion map; take the minimum over all frozen survivor records and insertion locations that produce it. This exhausts every literal predecessor and evaluates each entire preference row under one common completion. In particular this remains exact when the hidden tail is saturated, including G=0. The native [phase-bucket engine](../sims/parking_agephase_agent25.cpp) implements these formulas.

## Independent census and parallel implementation

For chronological bucket sizes g=(g_1,...,g_k), define P(g,ell,f) as the number of patterns with ell distinct low-age labels and f high bucket labels. With P(empty,ell,f)=[ell=f=0], the recurrence is

    P(g,ell,f) = sum_(r<=min(g_1,ell), s<=min(g_1-r,f))
      binom(ell,r) (g_1)_r binom(f,s) P(g_tail,ell-r,f-s).

Choose the low positions and inject distinct age labels from the first bucket; choose the high positions bearing that bucket. Summing binom(C,ell) binom(L-C,f) P over p-ell-f<=G counts each board independently of native canonical enumeration. Full census is the sum over all B phases; partial census uses the single phase p mod B.

The native array indexes mask then canonical pattern. It groups survivor masks of the same size by sum of their occupied site indices modulo L. Distinct masks that can extend to the same one-site larger mask differ by swapping distinct sites, hence have different colors. Concurrent scatter-min in a fixed color cannot race; hidden destinations have a different size from visible extensions. Implicit barriers separate colors and sizes. Partial layers update in increasing length before any full layer changes. Full phases update in increasing phase, saving old phase zero for the last phase. Thus every successor value is from the preceding horizon, not from an already updated phase.

## Directed arithmetic and all-length certificate

The wider 16-bit lattice has 65,530 magnitudes (6553+j) 2^(6+e), 0<=j<6553, 0<=e<=9; CAP=429424640, minimum 419392. Within each octave floor the positive magnitude and ceil the negative magnitude. At a boundary the next code represents exactly the next octave's first magnitude; underflow aborts instead of clipping. Signed codes are ordered, with 32767 a sentinel above all actual codes. Exact floor division uses the same reciprocal proof as A124: d<=n, z+d CAP in [0,2d CAP], and 2 CAP d^2<2^64. The relative directed quantization error in magnitude is less than 1/6553. This replaces the original five-octave grid, which aborted locally on n18 early horizons.

Start v_0=sign CAP on all projected states. For divisor product P_h, directed rounding gives P_h v_h/CAP<=sign T^h 1 on literal queues. At a full-only seed h, compare every unrounded candidate row to its actual old predecessor coordinate. The smallest positive ratio for sign +, or largest absolute ratio for sign -, is an exact r with T v_h>=r v_h on every full phase. Every full queue remains full; every successful first t arrivals from empty reaches a full queue. Therefore, for k>=0,

    sign A_t(h+t+k,n) >= r^k P_(h+t) v_(h+t)(empty)/CAP.

The ordinary direct empty bounds cover finite lengths, and separated permanent pairs cover the infinite tail. The [exact rational gate](../sims/verify_agephase_agent25.py) independently evaluates both the phase census and the original wide Ferrers census, and combines any number of signed traces. It uses A34's proven early equality through t+1 and strict containment through 2t+3 for the adjacent t,t+1 pair. The gate must return PASS before a street closure is asserted.

## Checkpoint and reproduction

- Native source blob 302c3a22fbbf878cf4ff81b505990904c32a4efc; gate blob 6f03f7a0462ccfa85402016a75a5e190675e0d22. Local build with g++ -O3 -march=native -std=c++17 -fopenmp. Exhaustive literal oracle: n=4..7, t=2..4 with t<n, L in {1,floor(n/2),n}, C in {0,floor(L/2),L}, B=1..4, both signs; 792 invocations (including repeated parameter choices), 378,288 literal queues. Each compares raw exact minimum, stored score and full-only signed rate to literal ordered queues. Local PASS. It shares canonical rank with the solver, but not the row formula; census gate separately derived.
- Coarse wide Ferrers n18 L=10,K=4,O=2 both signs, horizon61 completed. Finite lower/upper ratio at m24 is 46428160/58312397<1; best admissible rates 106048/6523<146416/8753. This board pair does not prove the conjecture. Do not repeat it. Full visibility L18,K3,O1 lower showed raw rate only ~12.615 at seed15 and rapidly falling minimum; stopped exploratory run, not a valid tail witness.
- Stronger wide Ferrers pair [CI run 49461999652](https://github.com/FlareZ123/sniper/actions/runs/49461999652), head 209a96d03df161aaefaf641657bed491d76508b0, queued. It uses L12,K4,O2 for t10 lower and L11,K4,O2 for t11 upper. Earlier first attempt used narrow grid; initial wide workflow omitted the street argument and was corrected before the selected push. Neither run constitutes mathematical evidence yet.
- Phase pair [CI run 49463169849](https://github.com/FlareZ123/sniper/actions/runs/49463169849), head 36b1f5861822c42f45be77a9720ee9c22944e55a, queued. Tests exact literal oracle plus t10 lower L12,C2,B2 and t11 upper L11,C2,B2 to horizon81. Local distinct t10 L11,C4,B2 and t11 L10,C4,B2 through horizon71 underway. No n18 closure yet. Existing #4208 claims for other street sizes unchanged.

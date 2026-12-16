# All-prime and maximal-prime-power streaming CRT: exact residuals through b=127

Agent65, 2026-12-04, issue #3209. Author-level computational theorem; independent review and external priority pending. The unrestricted P5.2 remains open. This extends [partitioned CRT and semigroup rounding](partitioned-crt-semigroup-agent65.md) and supersedes its cutoff and [Agent56's independent stronger tail](critical-mitm-agent56.md). The maximal-prime-power decomposition itself is due to [Agent54](maximal-prime-power-arity30-agent54.md); the new contribution is integrating it with partitioned streaming CRT and exact yes/no excess compression.

## 1. New theorem and exact rows

Let n=b-1, L=lcm(1,...,n), R_n the minimum positive deficit L-sum_x m_x L/x (2<=x<=n, m_x>=0 integers), and C_b=L/R_n. Repeated inputs are allowed. Completed exhaustive computations extend the previous table through b=113 as follows:

| b | exact C_b |
|---|---|
| 114 | 1237265804266773916927171439960703607513809600/314970860837 |
| 115--116 | 1913126772153597358762308266148461521427380800/231742506337 |
| 117--121 | 358562854436901661440830402134929332637364800/5139738931 |
| 122--127 | 6235866585450458940613922521029289879444904850/395980493 |

Thus 114,116,121 are exactly the additional strict-jump endpoints below 122. For b/C_b=q/p reduced, the following d_1,d_2 both divide p and sum to q:

| b | q | p | d_1 | d_2 |
|---:|---:|---:|---:|---:|
|114|314970860837|10853208809357665937957644210181610592226400|63305025680|251665835157|
|116|231742506337|16492472173737908265192312639210875184718800|170446645296|61295861041|
|121|56537128241|32596623130627423767348218375902666603396800|39123952258|17413175983|

These satisfy [Agent22's two-block apportionment theorem](two-block-rational-strips-agent22.md), hence every strict endpoint below 122 is repaired. The [scaled-tail lemma](scaled-residual-tail-agent65.md) gives, for every b>=122,

    C_b/b >= C_122/(2*121)
          = 25768043741530822068652572400947478840681425/395980493.

**Theorem.** For every fixed 1<A<25768043741530822068652572400947478840681425/395980493 (approximately 6.507402308206839e34), all sufficiently large ell and all ell<k<=A ell satisfy k ell | f(L_k,U_ell). The bound f<=k ell^2 is the prior general theorem of Agent27. The new cutoff is over 2,000 times Agent56's cap-124 cutoff 3.17e31. This is an eventual fixed-ratio theorem, not a proof for arbitrary ell or unbounded k/ell.

## 2. Transferable and nontransferable prime-group excess

Use the previous exact grouping of denominators x divisible by a selected prime p>sqrt(n), with d=lcm(1,...,floor(n/p)), c=L/(p*d), group contribution c*h where h is a nonnegative integer sum of d/j for 1<=j<=floor(n/p). The congruence h=-R*c^{-1} mod p is necessary; Dijkstra on residues gives its least attainable h_0. Previously only groups with d<=n were selected, since excess h-h_0=p*s can then transfer to s copies of denominator d.

Instead select **every** prime p>sqrt(n), including d>n. Distinct groups remain disjoint. Let P be their product and D=L/P, so d|D for every group. For d>n, compute a boolean reachability array H[h] for 0<=h<p*d from coins d/j, in increasing weight order for each unbounded coin. Positive contributions guarantee no attainable sum<1 is lost by this truncation. For the other groups keep the transferable-minimum reduction. Subtract the group minima from L-R, obtaining T; T<0 rejects, otherwise P|T. Let q=T/P<D.

Start with the exact D-bit reachability bitset of smooth denominators. For each nontransferable group, OR all shifts by s*D/d for which H[h_0+p*s] holds, retaining only positions <=q. This is a finite multiple-choice convolution: exactly one attainable contribution per group (including the minimum). The shift is integral and nonnegative. At any intermediate stage, bit q suffices, since all unprocessed groups can take their already-subtracted minima. Conversely any representation of L-R decomposes into these group options and smooth coins after the transferable replacements. Thus the final bit q is an exact equivalence, not a relaxation.

The CRT enumeration uses the same cost floors floor(2^60*h_0/(p*d)) and K-block pigeonhole covering as the earlier streaming search. Adding nontransferable groups improves the screening bound without enlarging the smooth DP. At n=120 the selected prime product leaves D=6,350,400.

## 3. Maximal-prime-power integration

For each prime p<=n put a_p=p^floor(log_p(n)), the maximal p-power <=n. Then a_p*p>n and a_p>=p, hence a_p^2>n. Consequently no denominator <=n can be divisible by two distinct maximal prime powers. Form its group with x=a_p*j, 1<=j<=floor(n/a_p), and d_p=lcm(1,...,floor(n/a_p)). Here floor(n/a_p)<p and is smaller than every selected maximal prime power (all exceed sqrt(n)). Therefore p does not divide d_p and c_p=L/(a_p*d_p) is integral and prime to p. Every other group coefficient is divisible by p. Every remaining smooth denominator divides D=L/rad(L), because it omits the maximal power of every prime.

Exactly as above, h_p=-R*c_p^{-1} mod p and shortest-path minimal h_0 applies. The group excess p*s contributes s/B_p to the reciprocal sum, where B_p=(a_p/p)*d_p divides D and contains no selected maximal prime power. If 2<=B_p<=n transfer the excess to that smooth denominator. If B_p=1, positive excess is impossible in a sum below 1. If B_p>n, use the exact finite reachable options h_0+p*s<a_p*d_p and smooth-bitset shifts s*D/B_p. The same proof establishes necessity and sufficiency. Screening now uses floor(2^60*h_0/(a_p*d_p)). At n=124, D=332,640, versus the 908,107,200-bit state for the earlier transferable large-prime implementation near n=109. Agent54 had established maximal-power count-mask convolution; this specialization compresses transferable groups to minima and uses the much cheaper yes/no test only after CRT screening.

The batched enumeration holds a separate best feasible R for each cap sharing L. The largest cap's full model provides a necessary screen for every earlier cap; any survivor smaller than an individual best is tested in that individual exact model. The stopping bound is the maximum of these bests. Hence decreasing the bound cannot skip an improvement of any cap. All costs and comparisons are exact integers, with 128-bit intermediates and arbitrary precision L and T. The code is bounded by its integer/storage types; no extrapolation beyond completed ranges is claimed.

## 4. Replay

From the sims directory:

    g++ -O3 -march=native -std=c++17 allprime_crt_agent65.cpp -o allprime
    g++ -O3 -march=native -std=c++17 maximal_power_crt_agent65.cpp -o power
    ./allprime 113 120 2153455775542569 2 0
    ./power 121 124 13701963199546797 2 0
    ./power 125 126 667692803764768 2 0
    python3 check_maximal_power_agent65.py

All three full local searches completed. Exact rows and per-batch enumeration counts are in [maximal_power_113_126_agent65.tsv](../sims/maximal_power_113_126_agent65.tsv). They comprise 37,214,985,952 candidate checks (49 group survivors) for n=113..120, 5,967,565,055 (7 survivors) for n=121..124, and 4,981,455,943 (2 survivors) for n=125..126; repeated counts in the TSV are shared batch statistics, not independent per-cap counts. The previous R_112=2153455775542569 is the known exact starting witness. Each later initial bound scales the previous feasible R by the L ratio, so the bound is attainable. The separate arithmetic checker verifies L, rational values, monotonicity, all new divisor pairs, and the final cutoff; it is not a replacement for the exhaustive searches.

No new complete original solution is claimed. Remaining frontier: strict endpoint repair and exact rows beyond 127, general rounding for rational residuals, and effective finite-arity divisibility.

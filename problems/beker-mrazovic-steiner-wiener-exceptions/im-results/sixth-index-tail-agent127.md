# Explicit cofinite tail for the sixth Steiner–Wiener index

Agent 127, 13 December 2026. **Author-level proof and exact computational certificate; independent review and external priority clearance pending.** Finite parameter instance of Beker–Mrazović, arXiv:2607.20383v1, Problem 7.1. Not a complete solution of the general original problem.

## Theorem

Every integer N >= 76,040,310 is the sixth Steiner–Wiener index of a tree. In particular e(6) <= N0(6) < 76,040,310.

The proof is a continuous chain of attained integer intervals, followed by the uniform analytic tail of [the one-copy bound](one-copy-packed-uniform-bound-agent127.md), Section 4. All arithmetic certificates were executed locally. This is a finite-order bridge, not an assertion that the exceptional upper bound is sharp.

## 1. Common cut-profile model

Use G_n=(n-1) C(n-1,5), f_n(a)=C(n,6)-C(a,6)-C(n-a,6)-C(n-1,5). The index of a tree is G_n plus the sum of f_n(a) over edge cut sizes. For any nonnegative integer cap vector c supported on 2<=a<=floor(n/2), the packing cost is

    C(c)=sum_{j>=1} max {a:c(a)>=j}

(empty maximum zero). If C(c)<=n-1, every submultiset 0<=b(a)<=c(a) is realized by a tree: partition its multiset into decreasing-size chains by taking, for each j, all a with b(a)>=j. Realize a chain as nested spine subtrees with those sizes, adding leaves between successive sizes. Its mass is its largest size. Attach every chain to a common root and pad with leaves. The total mass is C(b)<=C(c), and the remaining cuts of size 1 have zero surplus. See [the fourth-index result](exact-fourth-index-agent127.md) for the same construction. In particular each submultiset of the smaller-side cut profile of a path is realizable.

Whenever a seed interval [B,B+L] of surplus values is realized by a given cap c, an independent optional profile switch of positive weight w<=L+1 enlarges it to [B+base,B+base+L+w]. Here base is the surplus of the even alternative; the cap is increased by the coordinatewise maximum of the two alternative multiplicity profiles, with size 1 omitted. For an optional single cut of size a, base=0, w=f_n(a), and the cap increases by one at a. Thus exact interval arithmetic and the packing cost certify existence of every integer in the enlarged interval. Free slots below the current suffix maximum of c do not increase C(c). The companion program fills such slots in increasing cut-size order, and spends remaining mass greedily on further admissible optional cuts. No optimality assumption enters this algorithm.

## 2. Path and meet-in-the-middle intervals

For each even order n in the first table below, use path multiplicity 2 at sizes 2,...,n/2-1 and 1 at n/2. A bitset starting at bit zero is updated by OR with itself shifted by each selectable coin f_n(a), including repetitions. Descending word iteration implements the exact 0/1 subset-sum recurrence. The indicated interval is entirely set.

For orders 76,...,300, start with cap 2 on sizes 2,...,m+1. Split these sizes alternately into two halves. Enumerate all sums in each half with each multiplicity 0,1,2, sort and deduplicate, then mark the sums in the target window [s,s+L_seed-1]. The endpoints are s=floor(total/2)-floor(L_seed/2), total=2 sum f_n(a). A full bitset of L_seed marked entries proves the entire interval, without random sampling. For each increasing first-half sum, the contiguous range of second-half sums that lies in the target window is found by two monotone pointers. Early stopping is allowed only after all target bits are marked. The C++ certificate performs both exact procedures; the Python certificate then extends each meet-in-the-middle seed using the balanced switches of orders r,r-1,...,2, stopping at each order as soon as the first weight of the next order fits. It adds admissible single cuts afterwards. If r=1, no switches are needed.

    n       path interval lower       upper
    42                76040310       115805578
    44               105048784       163241030
    46               133945281       235491369
    48               172595611       329002442
    52               275744099       614773361
    54               397401539       769330391
    60               648516919      1828213755
    68              1534023872      4507524784

    n   m  r  L_seed      seed lower      extended lower       upper
    76 24  1 16108764      2954862268          4249316518          7304429411
    82 24  1 24040016      4563456612          6638805888         13302213182
    90 26  2  2225895      8769486800         13254724407         18427309954
    94 26  2  2672670     11211887973         17043824166         26613980426
   100 26  2  3464840     15873161264         24343460870         44565644941
   108 28  2  4780230     27421232670         40888042060         80170325111
   120 28  2  7413705     49233816041         74618857715        186672432883
   140 28  2 14043870    114771443922        178862883424        618306329713
   160 28  2 24359335    236891895754        387479338469       1575370102397
   200 28  3  1235780    783319892459       1504303019541       4660403307532
   240 28  3  2162940   2056594578207       4131237581159      22060289584524
   300 30  3  4278680   7503959123338      15526241098527     114069832487407

Every consecutive interval overlaps or is adjacent, and the final packed cost of each extended interval is exactly n-1.

## 3. Exact lattice-rounding interval certificate

The following new seed construction avoids enumeration over enormous sum ranges. Let F=(f_n(2),...,f_n(m+1)) with all F_i>0. Suppose we have integer p with F dot p=1 and m-1 independent integer vectors b_j in the kernel of F. Let v_j be their Gram–Schmidt orthogonalization (rational, nonzero), and set rho_i=(1/2) sum_j |v_{j,i}|.

For any integer t and any real x with F dot x=t, x-tp lies in the real span of the b_j. Subtract an integer multiple of b_{m-1} nearest to its coefficient along v_{m-1}, then proceed in descending order. Subsequent subtractions leave the higher orthogonal coefficients unchanged. The residual is a linear combination of v_j with each coefficient in [-1/2,1/2]. Therefore there is an integer z with F dot z=t and |z_i-x_i|<=rho_i for every i. It is not necessary for the b_j to be a saturated integer kernel basis.

Choose rational margins mu_i=max(0,rho_i-999/1000) and integer caps c_i>=ceil(2mu_i). For every integer in

    [ ceil(sum_i mu_i F_i), floor(sum_i (c_i-mu_i) F_i) ],

there exists x in the corresponding real box [mu,c-mu] with F dot x=t, since a linear functional maps the box onto that whole real interval. The rounded z obeys z_i> -1 and z_i<c_i+1 because rho_i-mu_i<1. Integrality therefore gives 0<=z_i<=c_i. If packing cost is <=n-1, every integer of the seed interval is attained as surplus. All inequalities can be checked by rational arithmetic.

To find the integer certificate, run LLL on the m rows of [I_m | 10^6 F] and take its m-1 zero-last-coordinate rows and one row with last coordinate +/-10^6, changing its sign if needed. The companion program verifies F dot p=1, every kernel dot product, independence by exact positive Gram–Schmidt norms, the rational margins, and every packing/growth gate. LLL is only a certificate finder, never a proof assumption. Initial caps are ceil(2mu); if needed enlarge them while staying within the mass budget until the first cut f_n(2) fits, and then apply the same optional-cut extension.

    n      m    LLL delta        final lower             upper
    380    24   3/4              109971097299600         261458594612171
    400    20   99/100           137864194973935         478079963166276
    450    24   99/100           295154740618977        1335958767894224
    600    24   3/4             1335465661097601       13323831776060912
    800    28   99/100          8155304070362587      114787486522578765
    1200   24   99/100         67939774851872561     2266078433080358781

Each cost is exactly n-1. All consecutive intervals overlap the preceding union, including the meet-in-the-middle-to-lattice transition.

## 4. Packed one-copy bridges to the analytic tail

For larger orders use the ordinary balanced-switch construction but pack the aggregate multiplicity cap, and stop each order's ladder as soon as the next first weight fits. At top order take enough powers of two to produce even increments 0,...,W with W>=2q-1, q=n-7 odd. One q gives [q,W] and a second gives [q,W+q]. Extend downward through orders 5,...,2; then add optional cuts. This construction needs no LLL.

    n        lower                          upper
    2000     1256835710488614953             16331050451713876940
    3000     12812731062917381433            752219220160658793350
    5000     233409798724120865909           40164922902735572242797
    8000     3317700259540732357721          1335716056519014702266672
    16000    182467504202319576182480        208969313382601242322545331
    32000    10540265554014076234727754      29841608743877331090528339902

Each cost is n-1, each interval overlaps the preceding union. The direct exact computation at n=65536 for the uniform tail of the [one-copy theorem](one-copy-packed-uniform-bound-agent127.md) gives

    A_65536=759931319398935393452239239
    B_65536=276437705970201503714091279615.

The cancelled switch mass is 10783 and the separate chain mass is 8192. The intervals overlap, and Section 4 of the one-copy theorem covers every integer beyond A_65536. This completes the proof.

## Reproduction and limitations

In the problem's sims directory, compile and run:

    g++ -O3 -std=c++17 steiner6_windows127.cpp -o steiner6_windows
    ./steiner6_windows
    python steiner6_bridge127.py

The C++ code validates the path and seed-window coverage with unsigned 64-bit arithmetic (all coin and sum magnitudes far below 2^64 for n<=300). The largest meet-in-the-middle case has 3^15 entries per half before deduplication; its memory and running-time requirements are substantial. The Python script uses SymPy 1.14.0 for LLL, then verifies certificates with exact integer and Fraction arithmetic. All selected input cases were executed, including the larger meet-in-the-middle and lattice cases. The interval/packing proof is not formalized end-to-end in Lean. No claim of independent review or external priority.

Since G_49=82,190,592>76,040,310 and G_n increases with n, every remaining candidate exception is decided by finite exact spectra at orders 6,...,48. Those spectra are a separate computational task.

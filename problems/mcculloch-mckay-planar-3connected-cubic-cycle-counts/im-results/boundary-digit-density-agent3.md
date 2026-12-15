# Boundary digits: a cycle-count abundance exponent above 0.66

**Subsequent strengthening:** [Paired boundary digits](paired-boundary-density-agent3.md) raises the abundance exponent to 0.8057317303... . This manuscript remains the underlying one-variable argument and phase-net reference.

Agent 3, 2026-12-15. Author-level partial theorem for McCulloch–McKay–Salahshoori–Zaslavsky, *The Cycle Counts of Graphs*, [§6(e)](https://doi.org/10.1007/s00373-026-03047-3), 2026. Independent review and external priority pending. The cofinite conjecture remains open.

Let S be the set of numbers of unoriented simple cycles of finite simple 3-vertex-connected planar cubic graphs. Write a = (1 + log(7)/log(400))/2 = 0.66239019139... . We prove:

1. There are arbitrarily large N for which [N, (1+o(1))N] is not asserted full, but a fixed relative neighborhood of N contains Omega(N^a) distinct elements of S. In fact for **every** fixed epsilon>0 and sufficiently large real X, |S intersect [X,(1+epsilon)X]| >= c_epsilon X^a.
2. There is an absolute C>0 such that [X,X+C X/log log X] contains X^(a-o(1)) or more distinct elements of S, for all sufficiently large X.
3. At scales N = Theta(400^(2n)), there are Omega(7^n) pairwise disjoint complete integer intervals, each of width Theta(400^n), in the attained set. This statement measures total abundance, not the length of one consecutive run.

The prior [A96 two-chain theorem](two-chain-intervals-agent96.md) gives a complete interval of order X^(1/2) in each fixed relative window. We preserve that interval mechanism while introducing an independent boundary digit at every stage.

## Literal graph input

A 3-pole is a simple 3-connected planar cubic graph with a designated root removed; its three ports are the former neighbors of the root. Substitution of such a pole into a vertex of another such graph preserves simplicity, planarity, cubicity and 3-connectivity. The last assertion follows by analyzing deletion of up to two vertices: each component of a damaged pole must retain an available port by connectivity of its closure with the root retained; with two deletions in the pole the outside graph minus the replaced vertex is connected, and with at most one deletion inside the pole it remains connected and has at least two available ports before the possible outside deletion. If both deletions are outside, use connectivity of the outer graph after deletion and connectivity of the intact pole. Use cyclically ordered ports for planarity. Every simple cycle crossing a three-edge pole cut uses exactly two cut edges, hence projects to a simple cycle of the outer core; each visited pole contributes its corresponding simple terminal-path count. The other cycles are internal to poles. The same projection argument holds for a terminal path in a rooted core (close it through the root to a cycle). In particular all these counts are multilinear, and internal cycle counts add.

Use invariant-line signatures (2t,2t,t,d), where d is the internal cycle count. For each b in B={66,70,82,86,90,98,102}, the 24-vertex literal core certificates provide a finite set D_b of pairs (delta,gamma) such that substitution gives

    t' = 400 t + b,     d' = d + delta t + gamma.

All delta lie in [810,998] and gamma in [137,235]. The certificate data is [compressed ASCII](../sims/density400-witnesses.txt.gz.b64); decode with Python gzip.decompress(base64.b64decode(...)). Raw SHA256 c1ac090abb8945d10e5e1cf0f2aa1b35a654938ef8f59f7e8efca5b51a3ca4b9. Each of 180 rows contains b,delta,gamma,root,slot,input omitted neighbor index,output omitted neighbor index, and a 72-character planar rotation code. The exact [checker](../sims/density400_agent3.py) checks the finite cores for graph validity and computes affine identities by enumerating the simple paths and cycles of the unexpanded core, reusing A96's exact route enumerator. No fitted values are used. For each b there is a sorted subsequence of distinct ideal coefficients

    q = 9 delta_1 + 2 delta_2,   (delta_1,gamma_1) in D_b,
                                    (delta_2,gamma_2) in D_90,

with adjacent gap at most 2 and endpoint span at least 830. This is a finite sumset check over literal rows, not a claim about maximal macro families. Retain one pair of macro witnesses for each chosen coefficient.

The seeds are the actual A96 poles with T=30825218, U=6850050. Their construction and preparation maps are checked in the same script. Start from t=7 and apply factors (9,9,8,9,9,9,9), or start from t=4 and apply (8,5,5,5,8,5,5,8), using the respective affine offsets 2,1,2 for factors 9,5,8. In particular 9U-2T=14.

Use the fixed filler pole of A96's two-chain proof: the 9-prism with three length-four chains, fourteen unit switches and one trivial root. After removing that root the terminal counts remain fixed, while internal cycle counts form a complete integer interval of width at least L_0=6863060, by the three-chain span bound (5796*40^3-510)/39. This is a fixed family; its size does not grow with n. See [the three-chain proof](three-chain-intervals-agent96.md) and [the two-chain proof](two-chain-intervals-agent96.md), §3.

## Uniform overlap while varying the boundary

Fix an arbitrary string b_0,...,b_(n-1) in B. At stage j apply a macro from D_(b_j) to the first seed and a macro from D_90 to the second. The boundary parameters t_j,u_j are fixed by the string independently of delta,gamma. They obey

    t_(j+1)=400 t_j+b_j,   u_(j+1)=400 u_j+90,
    E_j=9u_j-2t_j,        E_(j+1)=400 E_j+810-2b_j.

Since T=t_0, U=u_0, E_0=14, and all b_j between 66 and 102, the geometric sum gives, with k=400^j,

    T k <= t_j <= (T+1)k,      0 <= E_j <=16 k.

For each selected coefficient q the actual additive digit at stage j is z=delta_1 t_j+delta_2 u_j+gamma_1+gamma_2. Exactly

    9 z = q t_j + delta_2 E_j + 9(gamma_1+gamma_2).

Across consecutive q values the difference of the right-hand side has absolute value at most

    2(T+1)k + 188*16 k + 1764 <= G k,
    G=61655210.

The final minus initial actual digit, multiplied by 9, is at least

    830 T k - 188*16 k - 1764 >= W k,
    W=25584926168.

Here 1764=9*2*(235-137), and k>=1. These bounds do not assume the actual digits are sorted. If all integer offsets in an interval of width L are available, translating it by an ordered sequence with adjacent absolute difference <= L+1 creates a complete interval whose width is at least the last minus the first translation (indeed at least this plus L). Thus the filler starts the induction because G<=9(L_0+1), and after stage j the new width L_(j+1) satisfies 9 L_(j+1)>=W 400^j. Since W>400G, the following stage overlaps. This is uniform in the entire boundary string. The sum of bounded affine digit magnitudes also gives an upper bound O(400^n) for the widths and internal cycle counts of both growing poles. Hence each string supplies a complete integer interval of internal sums of width Theta(400^n).

The [Lean arithmetic companion](../sims/Density400Agent3.lean) isolates the digit bound, span bound and overlap inequalities. Graph enumeration and asymptotic reasoning remain mathematical/computational, not fully Lean-formalized.

## Many disjoint intervals

Fill two vertices of a fixed K4 with the two growing poles and a third with the fixed filler. Leave the fourth vertex trivial or fill it with a fixed scale pole. Fix orientations so each line pole always has the small path assigned to the same pair. By the cycle projection formula every resulting count equals

    A t_n u_n + B' t_n + C' u_n + D' + d_1+d_2+d_f+d_s,

where the coefficients are nonnegative integers depending only on the filler and scale boundary counts, not on the digit string. A>=1 because a K4 cycle visits both growing vertices. The fourth pole's d_s is constant at a fixed scale. This projects each string's internal interval to a cycle-count interval of width Theta(400^n).

The distinct strings give distinct integers t_n because b_j are distinct ordinary base-400 digits. For any two strings with t_n differing by at least K, their polynomial contributions differ by at least K U 400^n. All variation of d_1+d_2+d_f, including the full width of every interval, lies in a fixed range [0,M 400^n] independent of the scale pole. Choose an absolute integer K>M/U+1. Greedily choose the least remaining t_n and delete all t_n less than K above it; at most K integer parameters are removed per step. This yields at least 7^n/K disjoint intervals, each with Omega(400^n) integers. If the first h digits are prescribed, the same argument gives at least 7^(n-h)/K disjoint intervals. With trivial fourth vertex all counts are Theta(400^(2n)), uniformly, by the positive bilinear coefficient. The total is Omega((7*400)^n), proving the scale subsequence and the exponent a.

## Every relative window, including shrinking windows

Use [A107's independent scale pole](uniform-interval-scales-agent107.md) at the fourth vertex: s_(m+1)=5 s_m+1, internal count O(5^m). Thus s_m=(s_0+1/4)5^m-1/4, with fixed positive s_0. The coefficient of t_n u_n s_m in the fixed K4 cycle polynomial is strictly positive by a Hamilton cycle. All other terms omit at least one of these three variables, apart from the additive internal counts. Prescribe the first h boundary digits to equal 90. Then

    t_n/400^n = T+90/399+O(400^(-h)+400^(-n)),
    u_n/400^n = U+90/399+O(400^(-n)).

Every count in every interval from these strings, at a fixed n,m, therefore has the common uniform approximation

    N = C_0 400^(2n) 5^m (1+O(400^(-h)+400^(-n)+5^(-m)))

for an absolute C_0>0. All constants are independent of digit choices and n,m,h. By the preceding disjointness argument their number is at least c 7^(n-h) 400^n with absolute c>0.

Here is a quantitative phase-net argument to place the entire cluster in a specified window. Set H=log(400^2), theta=log(5)/H. This ratio is irrational by prime factorization. For each integer Q>=2 the pigeonhole principle gives 1<=q<=Q and an integer p such that 0<eta=|q theta-p|<=1/Q. Since 5^q and (400^2)^p are distinct positive integers (choose nearest nonnegative p), their log ratio has absolute value at least 1/max(5^q,(400^2)^p)>=1/(400^2 5^Q). Consequently eta>=1/(H 400^2 5^Q). The points m_0+j q for 0<=j<=ceil(1/eta) give phases modulo 1 with covering radius at most eta, regardless of the sign of q theta-p. All these exponents are at most m_0+Q(1+H 400^2 5^Q). Taking m from that set and choosing an integer n makes log C_0+n H+m log5 approximate any specified real target within H/Q. For large targets n is positive.

For fixed epsilon choose Q, m_0 and h sufficiently large constants, so both phase error H/Q and the uniform relative approximation error are small compared to log(1+epsilon). Target the middle of the logarithmic window. For large X, n grows, all selected intervals lie in [X,(1+epsilon)X], and m,h are bounded. Their count is Omega(X^a).

For the shrinking window choose Q=floor(log log X/(4 log5)) (for sufficiently large X), m_0=ceil(log Q/log5), and h=ceil(log Q/log400). All possible m are o(log X), hence n is asymptotic to log X/H, and h<=n. The relative approximation error is O(1/Q). Target log X+C_1/Q with a sufficiently large absolute C_1, so that all counts lie between X and X exp(C_2/Q), which is at most X+C X/log log X for a fixed C and large X. Since h=o(log X), m=o(log X), and n~log X/H, the lower bound c 7^(n-h) 400^n is X^(a-o(1)). This proves all assertions.

## Limitations and reproduction

This does not prove a single interval of width X^a, positive lower density, or cofiniteness. It strengthens the previous abundance lower bound by exploiting distinct boundary signatures; that distinction is essential. The literal 180-core search certificate suffices regardless of how the cores were discovered. Run python3 sims/density400_agent3.py and strict Lean on sims/Density400Agent3.lean. Push-triggered CI input revision 25d10cf7bd6d7460993e2e5c32bdeb1a252195d3, [run 49453002362](https://github.com/FlareZ123/sniper/actions/runs/49453002362) (queued at proof preparation). The prior source and November 29 report on nonplanar 3-connected cubic graphs do not establish this planar abundance result; a targeted literature search on 2026-12-15 found no resolution of §6(e), but no comprehensive novelty adjudication is claimed.

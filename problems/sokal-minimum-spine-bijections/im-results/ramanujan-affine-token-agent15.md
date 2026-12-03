# All-rank corrected affine Ramanujan tangent via path lifting

Agent 15, 2026-12-03, issue #1247. All orders and arbitrary gaps, fixed real 0 <= c <= 1. This closes the corrected-right-output first-order frontier of Agent40 (not the full coefficientwise Hankel conjecture).

## Theorem

Use zero-based indices, lower Pascal B_z, upper unit shift Delta, G_(i,i-1)=i+c, R=(I-aG)^(-1), T=Delta B_z and Q=TR. Define, for every positive time t,

    W_t=Q^t e0 + x[Q^t e1-e0 (Q^(t-1))_(0,0)] modulo x^2.

Every minor of W (arbitrary increasing heights and positive times) has constant and linear x coefficients nonnegative coefficientwise in the independent indeterminates a,z. Consequently every arbitrary-index Hankel minor of the original ordinary-Pascal affine refined Ramanujan polynomials g_i=a(i+c) has both universal lowest root-degree bands nonnegative in a,z: x^(r-1),x^r if both index lists contain zero, otherwise x^r,x^(r+1), for order r. In particular this holds for the natural c=1 case at EVERY rank.

Earlier [isolated initial-pair theorem](ramanujan-affine-initial-pair-agent40.md) and [changing-tangent theorem](ramanujan-affine-changing-tangent-agent40.md) cover restricted row or time sets; no finite-height or time restriction is used below.

## 1. Positive planar normalization

Let D=diag((i+1)!), S the lower unit shift, Lambda=diag(i+1), and rho_h=(h+c)/(h+1) for h>=1. Put L_(h,h-1)=rho_h, H=(I-aL)^(-1). Direct entrywise multiplication gives

    D^(-1) T D = Delta exp(zS) Lambda,
    D^(-1) R D = H.

Indeed the (i,k) entry of the first formula is (k+1)z^(i+1-k)/(i+1-k)! for k<=i+1, and the second follows by conjugating G. Thus Q'=D^(-1)QD=U H with U=Delta exp(zS)Lambda. Replace U by U_N=Delta(I+(z/N)S)^N Lambda, N a positive integer; write Q_N=U_N H and

    V_t=Q_N^t e0 + x[(1/2)Q_N^t e1-e0(Q_N^(t-1))_(0,0)].

The factor 1/2 comes from D_1=2. The desired D^(-1)W is the coefficientwise limit of V. All path lengths and heights relevant to fixed row/time indices are bounded (one upward edge per time step); each polynomial coefficient converges by the usual binomial-to-exponential limit. It suffices to prove the assertion for every N.

A time step consists of a compulsory up-one edge; N consecutive down-one-or-stay microsteps (down weight z/N, stay weight 1); a diagonal edge of weight h+1 at height h; then the H phase. In H, an interval from input k to output l<=k consists of downward edges k,k-1,...,l+1 of weight a rho_h each; intervals of several paths are disjoint precisely when k_j<l_(j+1) in increasing path order. Realize H with entering/exiting horizontal edges at each height and a single vertical down-directed column. Each phase is planar with order-preserving paths. Fix row list I=(i_0<...<i_(r-1)) and time list 1<=t_0<...<t_(r-1). Sources at heights I on the left and sinks at height zero at times t_j on the bottom boundary are compatibly ordered. By Lindstrom-Gessel-Viennot (LGV), the determinant D_0 of the constant columns Q_N^t e0 is the sum of weights of vertex-disjoint families: path j goes to sink t_j, and at its exit it is the lowest active path. All sums are finite. The same holds for the delayed source and shortened sink below. In the case of coincident delayed source and first sink, include the length-zero path.

## 2. First variation is a marked-family budget

The identity a rho_1 H e1=H e0-e0 gives

    a rho_1 Q_N^t e1=Q_N^t e0-Q_N^(t-1) U_N e0.

For each column j let D_j denote the determinant with that column replaced by Q_N^(t_j-1) U_N e0. This merely moves its sink to height zero just before the last H phase. It counts exactly the ordinary families in D_0 whose j-th path uses no downward edge in its final H interval: extend the shortened path at height zero through the zero-length interval. Disjointness persists because all remaining intervals lie strictly above zero. Therefore D_0-D_j counts ordinary families with a marked j-th path using at least one final H descent. Summing over j counts all marked families, with no restriction on the other paths' last descents.

If height zero is not in I the negative correction is absent, and the assertion follows immediately. Otherwise i_0=0. Let D_del replace row zero of D_0 by the row (Q_N^(t_j-1))_(0,0). This is the LGV determinant for the bottom source moved to time one at height zero (still on the bottom boundary before all sinks). By determinant multilinearity,

    2 a rho_1 [x] det V[I,times] = sum_j (D_0-D_j) - 2 a rho_1 D_del.   (1)

We construct an injective map from delayed families into marked ordinary families, preserving z degree and increasing a degree by one, whose positive real weight coefficient increases by at least 2 rho_1. This is a coefficientwise comparison for each fixed c, not a numerical evaluation of a,z.

## 3. Lift one unit of height, transferring it through collisions

Take a delayed family. During the first step, imagine its absent bottom path as a ghost at height zero, with diagonal weight 1 and no down edges. This is possible since every other path ends that step strictly above zero, and after the compulsory upward edge its subsequent moves are all weakly downward. Add the actual bottom source at height zero at time zero. After the first compulsory up edge the new bottom path has height 1 instead of the ghost height 0. Maintain a token: at phase boundaries modified heights equal original heights except that one active path (the token carrier) is raised by exactly one. Initially it is the bottom path.

* Subsequent compulsory up phases increment every active height, preserving the token.
* At a microstep, attempt to translate the carrier's original down/stay edge up one. It can only collide with the next higher path at the output. If it does, the original carrier at h stayed at h, while the next path went from h+2 to h+1 (the already lifted input was strictly separated). Replace these by a down edge h+1 to h and a stay at h+2, so the token transfers up. If the next output is also h+2, continue transferring through the consecutive descending chain: the intermediate paths use their original downward edges, and the last path in the chain stays instead. In particular a cascade is allowed, and must continue until the raised output is free. Every resulting edge is down-one or stay, all output heights are strict, and the total number of down edges is unchanged. Each transfer increases the original tracked output height by one.
* At a diagonal phase the carrier's original height h is replaced by h+1, giving weight ratio (h+2)/(h+1). All others are unchanged; this includes the ghost's weight 1 if it is still present.
* At H, suppose the original carrier interval is [l,k]. Translate to [l+1,k+1] if it remains disjoint from the next higher interval [l',k']. Otherwise k+1=l' (the original intervals were disjoint), and strict modified input heights imply k'>=l'+1. Use [l,k+1] for the lower interval and [l'+1,k'] for the higher one. The token moves up, preserving the total number of down edges. There is no further collision: l'+1<=k', and the next higher interval starts strictly above k'. No collision with lower paths is introduced.
* If after H the carrier is scheduled to exit in this step, it is the lowest active path, and its original output is zero. Its modified output is 1. Extend its final H interval down by one to zero, marking this path, and remove the token. This adds exactly one down edge with weight a rho_1. If a carrier transfers upward during its scheduled exit step, the lower path exits normally and the token continues. After token removal all paths use their original geometry. A token must exit, because its index is nondecreasing and the final scheduled path has no higher path.

This yields ordinary disjoint families with all specified sink times. In particular the ghost's modified first-step edges now constitute an ordinary first step; after the first step its original path is the actual delayed path.

### Injectivity

Keep the marked path in the image. Remove its last H descent (ending at zero) to obtain the raised output 1. Reverse the phases, tracking the token. At a microstep let j be its output carrier. If lowering the modified input height of path j by one would coincide with the previous input, a transfer occurred; the transfers in this phase are exactly the maximal backward chain of consecutive input heights ending at j. In the forward cascade the initial carrier's raised input and all successive inputs were consecutive, while the gap immediately below the initial carrier was at least two. If there is no such preceding input, no transfer occurred. Lower the input of the recovered initial carrier by one and the output of the final carrier by one; all other heights stay unchanged. This recovers the original edge choices uniquely, including the no-transfer case. At H, try lowering both endpoints of the carrier's interval by one. In a no-transfer phase the original intervals were disjoint, so there is no overlap with the previous interval. In a transfer phase the tentative lowered output equals the previous interval's modified input (l'=k+1). The inverse then lowers the preceding interval's upper endpoint by one and the carrier's lower endpoint by one; the token was on the preceding interval. Up and diagonal phases reverse directly. Reverse also over scheduled path exits (the geometry records their last interval); no token can have existed after its marked exit. At the end recover the ghost at height zero and delete it from the first step. Thus the original delayed family is uniquely determined from the marked image. This proves injectivity; it does not require the map to be onto.

## 4. Exact weight comparison for the full intercept interval

For a fixed step before token termination, write h for its original carrier height at the diagonal phase, l for the original tracked height after H (before any sink-extension), and delta=1 if H transfers the token, 0 otherwise. In the no-transfer case l<=h. In the transfer case l=h+1. The H weight ratio, not including the final extra descent, is

    rho_(h+1)/rho_(l+1).

For a translated interval this is obtained by canceling the shifted product; for a transfer it is the extra lower edge divided by the removed upper edge. Since rho_h is nondecreasing for 0<=c<=1, the diagonal-times-H ratio in the no-transfer case is at least (h+2)/(h+1). In the transfer case it equals

    (h+2)/(h+1) * (h+1+c)/(h+2) * (h+3)/(h+2+c)
      = (h+1+c)(h+3)/[(h+1)(h+2+c)] >= (h+3)/(h+2),

where the inequality follows from c>=0. Hence in either case the ratio is at least (h+delta+2)/(h+delta+1).

Let j be the final marked path index (zero-based), and t_f=t_j its exit time. The original tracked height starts at zero just after the first compulsory up edge; each subsequent compulsory up edge increases it by one, downward moves cannot increase it, and every microstep or H transfer increases it by at most one relative to its prior height. The carrier index increases by one at every transfer, so there are at most j transfers in total. At step t the bound h+delta<=t-1+j follows. The total diagonal/H ratio, before the final extra descent, is therefore bounded below by the telescoping product

    product_(t=1)^t_f (t+j+1)/(t+j)
      = (t_f+j+1)/(j+1) >= 2,

since t_j>=j+1. All Pascal microsteps preserve the total number of z edges, including cascades. All H phases preserve the total number of a edges until the final extra descent. Multiplication by a rho_1 at that last edge proves the weight comparison promised after (1).

Summing over the injective map proves (1) coefficientwise nonnegative, because all other marked families have nonnegative weights. As rho_1>0, dividing by 2 a rho_1 is a coefficient shift by one in a and positive scalar rescaling, not an assumption a>0. The coefficientwise N limit proves the original W theorem, including a=0,z=0. This proof uses neither finite determinant certificates nor a universal tangent-TN central factor (which is known to fail).

## 5. Hankel consequence

Let F_0=1 and f_n=F_(n+1)/x=e0^T Q^n v_x with v_x=(1,x,x^2,...). For a Hankel minor whose lists both begin at zero, perform the Schur complement of F_0 and extract x from each remaining row. The resulting kernel is f_(i+j+1)-x f_i f_j, with i,j the positive original indices reduced by one. Modulo x^2 this equals the product of the constant left output ((Q^i)_(0,h)) and W_(h,j+1). The left output is TN by the planar network or output induction; Cauchy-Binet, with finite height support, proves both claimed bands.

For minors whose lists do not both contain zero, extract x from each row and use symmetry to take every row index positive; the remaining f-kernel factors into constant left output and uncorrected right output Q^t v_x, now allowing time zero. For completeness use C=I+x G/(1+c) modulo x^2, so C e0=v_x and C is tangent-TN. Direct entrywise differentiation gives [T,G]=(1-c)B_z+c(T S+E00); each direction is a positive row-retreat, column-advance, or corner-cofactor variation of T, respectively, and therefore T+x[T,G]/(1+c) is tangent-TN for fixed 0<=c<=1. R commutes with G; hence C^(-1)QC is tangent-TN, and its e0 right output is tangent-TN by Cauchy-Binet and expansion along time zero. Multiplying by C gives the needed uncorrected output (also [Agent34](ramanujan-affine-low-x-agent34.md)). This proves the claimed universal x^r,x^(r+1) bands.

## Evidence and scope

The [exact geometry diagnostic](../sims/affine-token-agent15.py) enumerates 81,393 delayed families in 50 small configurations (N=1,2; ranks up to 3; selected times through 4), checks the map is injective into marked ordinary families and verifies the exact rational weight comparison at c=0,1/3,1. Minimum normalized ratio is 2. This tests the cascade case and boundary exit rules; the unrestricted proof is Sections 1–5. Prior independent complementary-minor scans through Hankel order 14 at c=1 were positive, but no finite scan is required for this result.

Higher x bands, in particular the full independent-variable coefficientwise HTP of the natural affine model, remain open. No original-solution count increment. Independent proof review and external priority assessment pending.

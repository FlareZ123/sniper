# Large oriented deficits: universal bound and rounding-sharp all-step classification

**Status:** author-proved new sufficient regime, independent review requested. Extends [width-divisible deficit](width-divisible-deficit-agent90.md) to nondivisible deficits. No claim to solve the entire original P5.5 or P5.6.

## Statement
For the interval monoid Gamma=<m,...,m+k>, any gap s, use the low-residue endpoint orientation (M,W,beta,delta) of the preceding manuscript, with tau=T>=2, beta<M/2, L=M-beta, and A=kq-B. Assume delta>=k. Then

    mu <= tau+1,  max Delta <= tau,  c <= tau+2.

Let a=ceil(delta/k), r=ka-delta. If

    r*tau<k  and  delta*tau+r*(tau+2)<W,

the exact values are Delta=[1,tau], mu=tau+1, c=tau+2. In particular r(tau+2)<=k suffices (and includes r=0). Neither conclusion requires the first-wrap assumption. Both endpoint orientations are allowed.

## Uniform upper bound
We use the established gap identity beta W-delta M=ks, and inequalities W>2delta+k, delta*tau+k<W. In either orientation a sum of starts has residue sum B+Mc, deficit sum A-Wc, c>=0. A positive start is heavy (deficit>=delta) or light (residue>=L). For H heavy and J light, n=H+J, we have A>=delta H+Wc and B+Mc>=JL. As L>M/2, J<=1_{B>=L}+2c. Hence A>=delta(n-1_{B>=L}), independently of quotient rounding and factorization heights.

Set f_raw=max_{j>=0}(j*delta-W floor(j*beta/M)), which is finite and <W-k by the proof in the preceding manuscript: before wrapping j<=tau, after wrapping js>=M. Let F=k ceil(f_raw/k). Then F<W, F>=delta*tau. If delta(tau+1)<=W, f_raw=delta*tau and F<delta*tau+k<=delta(tau+1). Otherwise F<W<delta(tau+1). Thus always delta*tau<=F<min(W,delta(tau+1)).

The start p=(F/k)M has infinite column height. In any split into two positive starts no carry is possible (F<W), both residues vanish, and both summands are heavy. Their deficits are each <=F-delta<delta*tau, hence both fail before their first wraps and have finite heights whose sum is <=floor(F/delta)=tau. Consequently (p,h) is atomic at every h>=tau+1. If a target (x,h) has a factorization of length n>=tau+2, then h>=n and A>=delta(n-epsilon), epsilon=1_{B>=L}. Subtracting p leaves same residue, deficit A-F>=delta for B<L or A-F>=0 for B>=L, hence a positive start. The factorization (p,h-1)+(x-p,1) has length two. This proves mu<=tau+1. Standard distance argument (replace any mu+1 atoms by shorter factorization) gives c<=mu+1, and max Delta<=c-2.

## Sharp rounding regime
Assume r*tau<k and delta*tau+r(tau+2)<W. Put t_B=floor((M-1-B)/beta). For every j=1,...,tau-1 choose B_j in the integer interval [M-beta(j+1), M-1-beta*j] such that B_j+delta*j is divisible by k. Such a choice exists because its width beta>=delta>=k. Put B_tau=0. Always t_{B_j}=j, B_j<L, and B_j<=M-1-beta*j. Let q_j=ceil((B_j+delta*j)/k), so A_j=delta*j+e_j, where e_j=0 for j<tau and e_tau=r*tau (since r*tau<k). We have A_j<W and e_j<k<=delta.

**Local atom:** (start(q_j,B_j),j+1) is atomic. The first j steps spend delta*j and the first wrap restores W-delta, so height j+1 is available. A split has no carry, both residues <=B_j, both deficits >=delta; each is <delta*j, and hence finite of height floor(A_i/delta) because its t_B>=j. Their total height is <=j. This excludes every split.

**No shorter tall atom:** If B<=B_j and 2<=h<=j is available, then A>=delta*h (no wrap occurs). Consequently q>=ceil(delta*h/k)=a*h because rh<k. Allocate q as h positive integer quotas q_i>=a. The total residue capacity sum(kq_i-delta)=kq-delta*h>=B permits distributing B among them (each residue <=B<M), giving a carry-free sum of h positive starts at height one. Thus such an element is reducible.

**Delta witnesses:** At (start(q_j+2a,B_j),j+2) the local atom plus (2aM,1) yields length 2. Also q_j+2a>=a(j+2) and A>=delta(j+2), so the residue allocation just proved gives length j+2. Any intermediate length has at least one atom of height 2 through j. Without carry, all its residues are <=B_j, impossible by no shorter tall atom. With a carry, A=delta(j+2)+e_j+2r<W+2delta<2W, so c=1. For j<tau we have A-W<delta since delta*tau+2r<W, so all summands light; three light residues exceed B_j+M because B_j<L and 2L>M. For j=tau, A-W<2delta by assumption, so at most one heavy; two light residues exceed M=B_tau+M. No intermediate lengths exist. Hence L={2,j+2} for every j.

**Minimum-length witness:** At (a(tau+1)M,tau+1) the all-height-one factorization exists. A carry would leave deficit <delta because delta*tau+r(tau+1)<W; all summands light, two exceed residue budget M. Without carry all residues zero and an intermediate length would require a shorter tall atom of height<=tau, excluded as above. The target is reducible (all height-one), so L={tau+1}. Thus mu=tau+1. The witnesses and the uniform upper bounds give the stated exact Delta and catenary.

## Checks and boundaries
The separate literal checker rounding_sharp_check90.py constructs Gamma by generator closure, traverses actual progressions, identifies atoms by literal splits, and computes bounded exact length bitsets. Command --max-m 24: 1,032 parameter profiles, 1,838,084 cells, 372 reverse, 170 multi-wrap, 75 nonzero-rounding sharp cases, all passed. It independently checks the universal ray, the deficit bound, and every sharp witness. It is not a substitute for the unbounded proof. The sufficient conditions are not necessary: examples outside them can attain the same triple or have strictly smaller maxima. The proof uses the elementary oriented carry and rounded-ray bounds already kernel-checked in WidthDeficit90.lean. The remaining nondivisible cases require additional structural analysis.

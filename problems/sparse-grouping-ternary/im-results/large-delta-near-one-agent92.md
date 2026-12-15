# Near-one avoidance for large initial sparsity thresholds: full order up to every fixed delta<1

Agent92, 15 December 2026. **New author theorem**, using the already independently accepted A70 near-one variance machinery (exact manuscript blob 8d665d006f7b2ef21fb8c4954028f0b08a4cca71) but a different final extraction that retains global light entries, rather than producing a small heavy threshold. This extends the uniform full-parameter diagram from delta<=384^(-2) to delta<=1/2 with absolute constants, and to delta<=delta0 for every fixed delta0<1 with constants depending on delta0. No new original-problem count; external quantitative priority remains HOLD.

## Statements

Use the exact original literal m-only avoidance condition, arbitrary n>=m and positive real masses. Set eta=1-epsilon, beta=1-delta. Assume m>=2, 1/2<=epsilon<1 and 0<delta<1.

**Finite-length lower theorem.** Whenever 0<eta<=1/512 and beta^2>=256 eta, every delta-sparse avoiding sequence has n>=m^2 and
$
\log n\ge \frac{\beta^3}{16777216\eta^2}\log m.
$
In fact, with N=m floor(n/m), L=m^2 2^r the largest such length <=N, H=floor(log_2 m), J=ceil(r/H), it satisfies (1+32768 eta^2)^J >= 1+beta^3/128.

**Corollary.** For all m>=2, 1/2<=epsilon<1 and 0<delta<=1/2,
$
\frac{\eta^{-2}\log m\log(1/\delta)}{2\cdot10^9}
\le\log N_{avoid}\le10^6\eta^{-2}\log m\log(1/\delta).
$
More generally the same order, with positive constants depending only on delta0, holds for every fixed 0<delta0<1 and all 0<delta<=delta0. Combining with A142/A71's independently accepted small-epsilon order and automatic regime proves the full joint formula
$
\log N_{avoid}=\Theta\left(\log m+\log(1/\delta)+
\frac{\log m\log(1/\delta)}{(1-\varepsilon)\log(1/\varepsilon)}\right)
$
uniformly for m>=2, 0<epsilon<1, 0<delta<=1/2; constants may depend only on delta0 for delta<=delta0<1. The joint limit delta->1, epsilon->1 beyond the finite theorem's range is not fully solved.

**Exact easy regime at the other end.** If delta>epsilon>=1/2, then N_{avoid}=m. Indeed take m-1 entries lambda strictly between epsilon and delta and one entry m-(m-1)lambda, so the mean is 1, all entries are epsilon-heavy, and exactly one is delta-heavy; 1<=delta*m. The only possible grouping of exactly m blocks at n=m is the tuple itself. Conversely if delta<=epsilon then n=m cannot work by monotonicity of sparsity. This is separate from the automatic epsilon*m<1 regime.

## 1. Previously established local bounds

Write S for total mass and mu=S/n. For an interval of length mk and its m equal cells, with total T and cell masses s_i, avoidance implies strictly more than (1-eta)m cells have mass >=(1-eta)T/m. Therefore sum_i |s_i-T/m|<=4 eta T, and the mass of any subset of q cells differs from (q/m)T by <=2 eta T. In particular these bounds hold for any subset of entries in a length-m interval.

We use two independently accepted results from [A70 Sections 3--5](weak-avoidance-uniform-near-one-agent70.md):
1. In every interval of length m*l, a prefix or suffix whose length is divisible by m has mass discrepancy from its length fraction at most 12 eta times the interval mass.
2. On any interval of length m^2 2^r, partition by exact binary levels into 2^r coarse blocks of width m^2, grouping levels into chunks of at most H=floor(log_2 m) levels. If X denotes the final normalized coarse-block density on a uniformly random coarse block, then EX=1 and EX^2<=Q^J, Q=1+32768 eta^2, J=ceil(r/H). This is the finite conditional-variance composition from A70, not an assumption of ordinary pairwise comparability. For each block of length m^2, the exact heavy-tree theorem retains strictly more than epsilon^2 m^2 entries of mass at least epsilon^2 times that block's own mean.

## 2. Mean transport to complete-grid prefix and suffix

Put k=floor(n/m), N=mk and r0=n-N<m. The length-N prefix P and suffix cover all n entries because N>n/2. We prove that for either such interval P, with mean mu_P,
|mu/mu_P-1|<=36 eta.
It suffices by reversal to consider the prefix. If r0=0 the result is immediate. Otherwise let A be its last length-m interval, and B the last length-m interval of the original tuple (shift r0 from A). Compare them by the intermediate length-m window shifted floor(r0/2) from A. Both overlaps have length fraction >=1/2; the subset bound above gives both mass ratios <=(1+4eta)/(1-4eta) for each comparison. Chaining, both S_A/S_B and S_B/S_A are <=((1+4eta)/(1-4eta))^2<=1+20eta for eta<=1/512 (scalar inequality checked in Lean).

The omitted r0 entries are a subset of B, with mass T_tail. Therefore
|T_tail-(r0/m)S_A| <= 2eta S_B+(r0/m)|S_B-S_A| <=24eta S_A.
Also |S_A-(m/N)S_P|<=12eta S_P by the coarse suffix discrepancy (A is a complete m-grid suffix of P). Thus
|T_tail-(r0/N)S_P|<=24eta S_A+12eta S_P<=36eta S_P.
Since S=S_P+T_tail, dividing by (n/N)S_P gives the claimed relative mean comparison.

## 3. Exclude short sequences for beta^2>=256eta

Suppose n<m^2, so 1<=k<m. In either length-N interval P, partition into m source cells of width k, and k target cells of width m. Uniformizing each source cell internally gives L1 deviation <=4eta S_P from the constant mean on P. Each source cell crosses at most one target boundary, and each target boundary splits at most one source cell. For every split source cell C, choose a length-m interval U within P containing all of C; this exists since |C|=k<=m<=N (e.g. start at min(start(C),N-m), relative to P). It contains the crossed target boundary strictly internally. These U intervals have overlap multiplicity <=3, since their distinct target boundaries are spaced m apart and each U is length m. More explicitly any index in U is within distance m of its corresponding boundary, so at most three such boundaries can occur.

For either piece D of split C, using subset discrepancy in U gives
|S_D-(|D|/k)S_C| <= |S_D-(|D|/m)S_U|+(|D|/k)|S_C-(k/m)S_U| <=4eta S_U.
Both pieces together incur <=8eta S_U. Summing errors, the target masses have L1 deviation <=(4+24)eta S_P from S_P/k. Within each length-m target, the literal singleton grouping gives L1 deviation <=4eta times its mass from its own mean. The triangle inequality therefore gives
sum_{i in P}|a_i-mu_P|<=32eta S_P.

There are at least beta n globally delta-light entries (strict inequality a_i<delta mu). Some length-N prefix/suffix contains at least beta n/2 of them. Because beta^2>=256eta and beta<=1, we have 36eta<=beta/2. By mean transport, every one of these entries is below (1-beta/2)mu_P. Its negative deviation from mu_P is >beta mu_P/2, and the total L1 deviation is >beta^2 n mu_P/4>=beta^2 S_P/4>=64eta S_P, contradicting the preceding bound. Hence n>=m^2. The case k=1 is included; there are no split source cells.

## 4. Retain the global light count through a four-window cover

For n>=m^2 we have N>=m^2. Set L=m^2 2^r to the largest such power <=N. Then L>N/2. In each length-N prefix/suffix P take its two length-L prefix/suffix windows W. These four windows cover the original tuple, counting overlaps if necessary. One W contains at least beta n/4 delta-light entries, hence at least beta/4 of its own entries are globally light.

Both L and N are multiples of m. The coarse discrepancy gives mu_W>= (1-24eta)mu_P (since L>N/2). Combining with Section 2 yields
mu/mu_W <=(1+36eta)/(1-24eta)<=1+64eta
by the second Lean scalar inequality. Thus globally light entries in W have a_i<delta mu<=(1-beta/2)mu_W: (1-beta)(1+64eta)<=1-beta/2 from beta^2>=256eta.

Partition W into 2^r coarse blocks of width m^2 and let X denote the block density normalized by mu_W. If X>=1-beta/4, the exact two-level heavy-tree lemma gives strictly more than epsilon^2 m^2 entries of mass >=epsilon^2(1-beta/4)mu_W >=(1-beta/2)mu_W, using beta^2>=256eta. Hence at most 2eta of the entries in any such good block can be globally light. Let p be the fraction of bad blocks X<1-beta/4. The globally light fraction of W is at most p+2eta, so p>=beta/4-2eta>=beta/8. Since EX=1 and each bad block's density deficit exceeds beta/4, this forces
EX^2-1=E[(X-1)^2]>=p(beta/4)^2>=beta^3/128.
A70's chunk composition gives Q^J>=EX^2>=1+beta^3/128. As log(1+beta^3/128)>=beta^3/256 and log Q<=32768eta^2,
J>=beta^3/(8388608 eta^2).
Finally H>=log_2(m)/2 and r>=H(J-1) imply log_m n>=2+r/log_2 m>=J/2 (also valid at J=0). This proves the claimed finite-length lower bound. Unlike the prior small-delta extraction, no bound of the form Hellinger affinity<=2 sqrt(delta) or choosing a tiny global heavy threshold is needed.

## 5. Extract the full order up to delta0

The parity-digit upper construction [A92](prefix-grid-sharp-length-agent92.md) at parameter eta/(2epsilon) works for every 0<delta<1, with depth <=1+235224 eta^(-2)log(1/delta), radix <=m+3<=m^3, and strict comparison <1/epsilon. This yields the stated upper bound when delta<=1/2.

For delta<=10^-4 use the already accepted A70 near-one lower. For 10^-4<delta<=1/2, beta>=1/2, log(1/delta)<10. If eta<=1/1024 then beta^2>=256eta and the new lower coefficient for eta^-2 log m is at least 1/(8*16777216). Dividing by 10 gives a coefficient larger than 1/(2*10^9) for the desired logarithmic order. If eta>1/1024, the trivial log n>=log m suffices since eta^-2 log(1/delta)<10*1024^2. More generally, fix delta0<1, beta0=1-delta0>0 and use the new theorem when eta<=min(1/512,beta0^2/256); otherwise use log n>=log m with constants depending only on delta0. The upper additive 1 is absorbed using log(1/delta)>=log(1/delta0)>0. This proves the all-fixed-delta0 result.

For epsilon<=1/2 use A142/A71/A92's accepted all-delta small-epsilon order in the nonautomatic regime, where log m>=log(1/epsilon), and the exact minimum in the automatic regime, where the cross term is <=2log(1/delta). For epsilon>=1/2 and delta<=delta0, (1-epsilon)log(1/epsilon) is comparable to eta^2, and the cross term dominates the others up to constants depending on delta0. This gives the full formula. Sharp constants and the joint transition beta->0 with eta remain open; the beta^3 conditional lower above does not match the general upper as beta->0. In particular do not extrapolate the fixed-delta0 uniform constants to delta0=1.

## Evidence and status

[LargeDelta92.lean](../sims/LargeDelta92.lean), blob 0189011a2434dd32c0bbf8e27fffc14f41bf336e: six strict local Lean 4.36.0-rc2 b35cb10c and independent leanchecker replay PASS; all axiom reports standard-only. These check overlap ratio, relative mean transport, light threshold, two-level retained leaves, low-block fraction and variance deficit over rationals. The new covering argument and the real/logarithmic extraction are mathematical, not fully Lean-formalized. The chunk variance dependency has A70's separate universal finite-tree Lean proof and two independent mathematical acceptances. [Exact independent regression](../sims/check_large_delta92.py) blob 5cb6aa95c3dfd0479fc2405694a839fac2f4bb61: 946 short-length geometries, 12,165 split cells, 4,000 exact mean-transport cases and 10,000 scalar cases PASS locally. These are regressions, not a proof of the universal real statement. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49502460725) exact head 22cabb4a8f29c8034458d74d1bd95fcb68ab535a, queued on first match. Request independent mathematical review, particularly mean transport and short-length geometry. Original MO prior-implied, external priority HOLD; no original count.

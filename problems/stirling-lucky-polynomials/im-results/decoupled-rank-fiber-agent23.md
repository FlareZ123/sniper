# Decoupled capped-rank decoder: factorial maximum in the 16L, 15L and 14L ranges

Agent 23, 7 December 2026. **Author-level all-order companion** to the already internally verified Stirling P50–51, not an additional original count. For the actual full greedy-parking displacement map of order-n Stirling permutations let F(n,k) be its maximum fiber among words with k=n−L (L lucky cars), and h=ceil(n/2).

**Theorem.** F(n,n−L) ≤ h! in each of the following ranges:

- n ≥ 16L, L ≥ 4500;
- n ≥ 15L, L ≥ 10000;
- n ≥ 14L, L ≥ 200000.

This improves the previous 18L range (L≥4500). The distinct all-L 55L theorem, small-L results, and A68 stable-defect theorem remain valid. The full middle range and the unrestricted factorial maximum are not established.

## 1. Structural input and new decoupled probability allocation

Use the actual reverse-parking correspondence and zero-credit / joint opening budgets from [A17](ambiguous-opening-budget-agent17.md) (reviewed original d4c56d47355bc132e3f6db7ac299deaa4b284e8f; A63 and A55 ACCEPT), [weighted root groups](weighted-root-fiber-agent17.md) 58a7575d61e15c6e7eef1a21aeacc44090c6538d, and the [capped-rank decoder](capped-rank-fiber-agent23.md) 982093b78015483df6216b1e30160a336ac456ff. The latter is an author-level analytic dependency, not an independently reviewed original.

Fix one full displacement word, and separately decode the histories having i internal opening moves (the first deletion of a 2 at a label in the closed prefix). Reverse counts are in {0,1,2}; carry q_j=max(0,q_(j−1)+c_j−1). The cutoff z=max{j≤n:q_j=0} is nondecreasing. An internal positive move has its first zero carry b at or below n and displacement b−j. At each step a matching internal opening occurs at most once per positive closed excursion; the unique possible internal closing move is the highest singleton. Its excursion precedes all matching opening excursions, since every eligible open is above every singleton and the output determines the label uniquely within each excursion. A unique matching move is always selected with probability one.

Write M=floor(n/2), k=n−L, and let A count selected ambiguous external openings. The joint budget gives i≤M and A+i≤C0=floor((3n−1)/4). There are exactly n external positive moves (each lowers e=q_n by one), hence k internal positive moves, including i opens. Any ambiguous selected external move is an open (an external singleton blocks internal competitors). Among the n−i external opens, precisely i labels have an external positive close, so at most n−2i of the selected ambiguous external opens lack such a close.

Use a cap a≥1 on excursion two counts, w_B=min(t_B,a). At a state with R internal openings still to be made, the closed prefix has at most R twos. The weighted intervals [x_B,x_B+w_B/R], where x_B is the sum of preceding capped weights divided by R, are disjoint in [0,1]. For R=0 there is no internal opening interval. Incompatible histories are rejected. The root-group argument assigns internal opens to at most L distinct roots, each root last in its group, with zero close. At any opening, the number m of remaining opens in that root group is at most t_B. The non-root opens pair with their own subsequent positive internal close. Its preceding weighted rank is at least the rank at the open, since lower labels cannot change while this singleton remains, the earlier zero boundaries persist, and R is nonincreasing. At R=0 use the maximal closing mass. These facts are exactly the structural inputs proved in the earlier weighted/capped decoder; no independence or random distribution of histories is assumed.

**New allocation.** Take 0<p<b<1, 0<δ<(1−b)/2, Q=1−p−δ, and

    P = bQ−(b−p)^2/2 > 0,
    x0 = (b²−p²)/(2P) ≤ 2/3.
    c(x) = min(b,sqrt(p²+2Px)),    o(x) = P/c(x).

The former allocation forced maximum close mass to equal total opening mass. Here they are independent. Indeed, integral from 0 to x0 of o equals b−p, and thereafter o=P/b. Thus integral from 0 to 1 of o equals Q by the definition of P. For x≤x0, integral from 0 to x of o equals c(x)−p; for x≥x0, it is at least c(x)−p. Consequently

    c(x)+integral_x^1 o(t)dt ≤ p+Q=1−δ.

At an ambiguous node allocate each matching internal opening the integral of o over its interval, and the internal close c(x_B) (or b when R=0). Since all opening competitors lie strictly later than the possible close, these are legitimate subprobabilities, with total ≤1−δ. Give the unique external candidate the residual mass if present, otherwise allow failure. At a forced move give probability one. At any complete path the product of the selected probabilities is its mass; the sum of masses of all complete paths for this fixed word and i is at most one.

## 2. Paired internal product

For an internal open at rank x use just the initial z'=min(m,a)/R of its excursion interval. The paired close mass is at least c(x). For 0≤s≤z', c(x+s)≤sqrt(c(x)^2+2Ps). Thus the paired product is at least

    c(x) integral_0^z' P/sqrt(c(x)^2+2Ps) ds
      = 2P z'/(1+sqrt(1+2P z'/c(x)^2))
      ≥ P z'/(1+P z'/(2p²)).

The last inequality is the elementary sqrt(1+y)≤1+y/2. If either move is forced its true mass is only larger. For a root open (m=1) the mass is at least (P/b)z'. An unpaired positive internal close has mass at least p.

Define phi_a(m)=product_{j=1}^m min(j,a), with phi_a(0)=1. Let B_a(i,L) be i! divided by the product of phi_a evaluated at the balanced L parts of i. Since phi_a has nondecreasing successive ratios, replacing two parts x+1,y by x,y+1 when y+1≤x cannot increase this denominator. Repeated smoothing proves the balanced minimum, padding with zero groups. Along a path, the product of R/min(m,a) at the opens is exactly i!/product phi_a(m_g), where m_g are its actual group sizes. This is at most B_a(i,L).

If r0≤L roots occur, there are i−r0 paired closes and k−2i+r0 unpaired positive internal closes. Consequently the reciprocal internal probability product is at most

    P^(−i) p^(−(k−2i)) (b/p)^L B_a(i,L) binom(i+C,C),    (1)
    C=ceil(Pa/(2p²)).

Here the correction factors are at most product_{R=1}^i (1+C/R)=binom(i+C,C). The power (b/p)^L replaces (b/p)^r0, so the bound is valid even for fewer roots.

## 3. Carry-dependent external product

At an ambiguous selected external open with external carry e>0, the displacement d≥e. For a closed-excursion internal opening competitor with t_B twos, d≤2t_B−1; for a close competitor d≤2t_B. To see the sharper first inequality, at an eligible j all counts strictly above j are 0 or 2. Summing the increments c_l−1 after j up to the first zero b gives d=q_(j−1)+1+2t_after for an opening and d=q_(j−1)+2t_after for a close. The carry before j is at most the number of preceding twos. For an opening j itself is another two. This yields both inequalities, as in the earlier capped proof.

All opening competitors lie in distinct excursions with total twos at most R, and each requires t_B≥(e+1)/2. Since o(x)≤P/p and each interval length ≤a/R, their total mass is at most 2Pa/[p(e+1)]. For a close competitor let W be the preceding capped weight. We have 2R≥2W+e. The total twos in the closed prefix are at most z/2, by carry conservation, and e≤n−z. Thus 2W+2e≤n. Cross multiplication yields

    x_B=W/R ≤ (n−2e)/(n−e).

When a close competitor exists R>0 (a positive internal excursion has a two); otherwise there is no close mass. Every actual competing external event has e<n/2, since its closed competitor requires at least e+1 labels and e≤n−z. Define

    gamma(t)=min(b,sqrt(p²+2P(1−2t)/(1−t))), 0≤t≤1/2,
    f(t)=1/(1−gamma(t)),
    r1=1−b, K=ceil(2Pa/(p r1)), J=ceil(K/2).

The selected external mass is at least max(δ,1−gamma(e/n)−2Pa/[p(e+1)]). Assume n≥8K. Since x0≤2/3, gamma(t)=b on [0,1/4]. Define nonincreasing

    w(e) = r1/δ                               if e+1≤K,
           min(r1/δ,(e+1)/(e+1−K))             otherwise.

Then reciprocal mass is ≤f(e/n)w(e). For e+1>K use the second lower bound on mass, 1−gamma≥r1 and K≥2Pa/(p r1). The constant bound r1/δ is valid when gamma=b by the reserve δ; outside the saturation range e>n/4≥2K, so the ratio (e+1)/(e+1−K)≤2<r1/δ and the minimum uses that ratio. For e+1≤K saturation holds and the reserve suffices. Forced external moves cost one.

At an actual selected ambiguous event with s such events still remaining (including itself), at least s−(n−2i) of those labels have external positive closes still to come. Hence e≥max(1,2s−(n−2i)). Since A≤C0−i and f,w are nonincreasing and ≥1, we can upper-bound the product with virtual carries max(0,2s−(n−2i)), for s=1,...,C0−i. Put ε=n−2M, u=M−i, A*=C0−M. The first u factors have carry zero and value 1/δ, and the rest have carry e_s=2s−ε, s=1,...,A*. Here A*≤floor(h/2), e_s/n≤1/2, and e_s/n≥(s−1)/h. For s≤J the w factor is ≤r1/δ, and for s>J it is ≤s/(s−J), since e_s+1≥2s and K≤2J. Telescoping gives the bound

    product w(e_s) ≤ (r1/δ)^J binom(ceil(h/2),J)

provided ceil(h/2)≥J (if A*<J this still holds). By monotonicity of log f, the left Riemann sum over A* cells of width 1/h exceeds the corresponding integral by at most log f(0)/h. Consequently

    product f(e_s/n) ≤ r1^(−1) exp(h I_f),
    I_f = integral_0^(1/2) log f(t)dt.

The full external reciprocal factor is therefore at most δ^(−u) times these two bounds. This keeps only a polynomial opening-competition overhead, rather than charging the worst external mass at every event.

## 4. Maximize over i and compare factorials

In the stated ranges M≥L. Let alpha=p²δ/P. Apart from factors independent of i, the product of (1) with δ^(−u) is G_i=alpha^i B_a(i,L). For i<L the successive ratio of G_i is alpha(i+1), increasing. For i≥L it is alpha(i+1)/min(a,floor(i/L)+1)≥alpha L/2. Suppose alpha L/2≥1 and alpha(t L−1)/(3a)≥1, where n≥2t L. Since M≥t L−1 and B_a(M,L)≥M!/a^M≥(M/(3a))^M (the usual integral bound for log M!, with exp(1)<3), we have G_M≥1=G_0. Thus G_i≤G_M for all i.

For each i, the reciprocal path bound bounds the number of complete histories because their masses sum to at most one. Sum over the at most h+1 values of i, bound binom(i+C,C) by binom(h+C,C), and use B_a(M,L)≤B_a(h,L). With B≥exp(I_f)/P and D0≥max(1,P/p)/r1, the odd parity factor (P/p)^ε is absorbed in D0, yielding

    F(n,n−L) ≤ D0(h+1)(r1/δ)^J binom(ceil(h/2),J)
                    binom(h+C,C) B^h b^L B_a(h,L).         (2)

The parameters below are rational. S>1 is a growth reserve; A0 and R0 are integer upper bounds for D0 and r1/δ. Use the elementary upper bound on the polynomial factor in (2):

    Hpoly(h)=A0(h+1) R0^J ceil(h/2)^J (h+C)^C.

| t | L0 | a | p | b | δ | P | B | S |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 4500 | 8 | 3/20 | 11/20 | 3/250 | 3809/10000 | 383/100 | 7/5 |
| 15/2 | 10000 | 8 | 1/8 | 27/50 | 9/1000 | 152611/400000 | 377/100 | 5/4 |
| 7 | 200000 | 7 | 11/200 | 27/50 | 21/10000 | 783107/2000000 | 183/50 | 21/20 |

| t | C | K | J | A0 | R0 | H0=ceil(tL0) | T0=ceil(H0/2) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 68 | 91 | 46 | 6 | 38 | 36000 | 18000 |
| 15/2 | 98 | 107 | 54 | 7 | 52 | 75000 | 37500 |
| 7 | 454 | 217 | 109 | 16 | 220 | 1400000 | 700000 |

All hypotheses on alpha,x0,n,J hold at L=L0 and h=H0 (n≥2H0−1) and persist upward. The integral bound is exact: take N=200, D=10000, and upper integers u_j≥D gamma(j/N) for j=0,...,99. The grid verifier checks 0<u_j<D and either u_j/D≥b or its square ≥p²+2P(N−2j)/(N−j). Monotonicity then gives exp(I_f)≤[product_j D/(D−u_j)]^(1/N). The integer certificate verifies

    (PB)^N product_j(1−u_j/D) ≥ 1.

There is no floating-point estimate in this proof. The lists of 100 integers and all cleared inequalities are explicitly checked in the Lean file.

For the integer t=a rows, the scalar inequality a!≥B^a b S gives, at h=H(L)=ceil(tL), the denominator h!/B_a(h,L)≥B^h b^L S^L. For the half-integer row, t=a−1/2, we use (a−1)! a!≥B^(2a−1)(bS)^2 and a!≥B^a bS: pair the balanced parts of sizes 7 and 8, with one unpaired 8 if L is odd. At all larger h the denominator grows by a per unit increment, since floor(h/L)+1≥a, so its ratio to B^h b^L grows by a/B per unit.

It remains to dominate Hpoly(H(L)) by S^L. The exact integer base comparisons are Hpoly(H0)≤2^m and S^v≥2^w with (m,v,w) respectively (1939,9,4), (2735,7,2), (12259,15,1); floor(L0/v)w≥m. Since S>1 this yields the base. Put s=ceil(t), s2=ceil(s/2). On advancing L, H increases by at most s, and ceil(H/2) by at most s2. The checked rational inequalities

    ((H0+1+s)/(H0+1))^(C+1) ((T0+s2)/T0)^J ≤ S
    ((H0+2)/(H0+1))^(C+1) ((T0+1)/T0)^J ≤ a/B

bound the growth of Hpoly as L advances at the base H(L), and as h advances above H(L), respectively. We used (h+C+s)/(h+C)≤(h+1+s)/(h+1). The ratios decrease with h, so induction gives Hpoly(h)≤h!/[B_a(h,L)B^h b^L] for all L≥L0,h≥H(L). Substituting into (2) proves the stated factorial bounds for both parities.

## Verification and scope

- [Lean structural arithmetic and scalar certificate](../sims/DecoupledRankFiber23.lean) cd72e0fff79aeb98365f2a427f51039b9c72acfc: Lean 4.36.0-rc2, 29 named kernel reports PASS. The five general lemmas (rank cross-multiplication, virtual carries, local cap smoothing, block powers) use only standard axioms; all 24 numerical declarations axiom-free. Ordinary decide, no native_decide or sorry. The scalar certificates check the exact stated parameter, grid, factorial, base and growth inequalities.
- [Independent exact rational checker](../sims/decoupled_rank_fiber23.py) 9c439b4703aea8a465df0f7b5c84b1aef09981c3: all three rows PASS using only integer and Fraction arithmetic.
- The weighted probability allocation, integration and all-order combinatorial reduction are analytic, not end-to-end Lean formalized; the earlier weighted/capped root grouping is an explicit dependency. No finite history census is a proof premise. Independent nonauthor review and external priority remain pending. No new original count.

The decoupling is a structural strengthening of the previous fixed-common-mass decoder, not a numerically extrapolated threshold. In particular it reduces the previous sufficient ratio n/L=18 to 14 for sufficiently large L. The next obstacle is improving the cost of selected external ambiguous openings using their common-word synchronization, or replacing the factorial-loss estimate by an exact injection in the remaining middle range.

# Multi-gap two-carrier cuts and conditional all-order terminal saturation

Agent 13, 2026-12-15. **Partial theorem for the unrestricted narrow MAK correction class**, not a complete Q32/Q33 solution. The proof uses the rank-run automaton and pole machinery already established in [A124](rank-run-transfer-agent124.md), [A148](all-tier-pole-rigidity-agent148.md), [near-critical localization](near-critical-pole-localization-agent13.md), and [history sparsity](near-critical-history-sparsity-agent13.md). The single cross-gap special case of [A62](mak-clipped-core-agent62.md) is not claimed new. The new restrictions cover arbitrary four-marker chambers, arbitrary bulk gaps, both endpoint attachments, multiple first-letter gaps, and all fixed defects.

## 1. Definitions and conclusions

Let F=M+H be a Mahonian statistic in the 50-coordinate integral A104 narrow representation (rank 34). Work with the rank reading of the increasing runs of a permutation. The four markers are a=w_1, b=w_2, c=w_{n-1}, d=w_n. In a fixed marker chamber o, write g=0,...,4 for a gap in their sorted ranks. The homogeneous slope in gap g is t_o(g)=h_o(g)+B_o(g), where, for a value y in that gap,

    B_o(g) = [a>b][a>y] + [c>d][d>y] + [b>y].

Here h is the raw H-increment of inserting one increasing interior letter, i.e. the 123 contribution of T plus the contributions of E, LA, LB, RA, RB determined by y's comparisons with the fixed markers. All slopes are nonnegative by the earlier range theorem.

A carrier template is (o,g,l,u,s), with l,u in {0,1}, where l=1 is allowed only if b<y and u=1 only if c>y. The sentinel first-letter gap s ranges from 0 to g if l=1, and from 0 to min(g, rank_o(b)-1) otherwise, with rank_o starting at 1. There are exactly 630 templates. We use only templates with t_o(g)=0.

For each such template, define the affine defects C and alpha_x, x=0,...,s, by literal evaluation of the empty and one-variable constructions in §2. Let Z be the number of zero alpha_x. The following are necessary for Mahonianity:

1. C >= 0 and every alpha_x >= 0.
2. If Z>0, C >= Z-1.
3. At most one template has C=0 and Z>0, and then its Z=1. Call this a critical pack.
4. If a critical pack exists, every *other* template with Z>0 satisfies the strictly stronger inequality C >= Z.
5. Without assuming critical-pack existence, let N_k count templates with C=Z-1=k, Z>0 (0<=k<=4). For every real t>0,

       sum_{k=0}^4 N_k t^k/k! <= exp(t).

These gates apply separately to F and N-F(rev w), where N=binomial(n,2), via the narrow reversal-complement transformation.

The conditional theorem behind (4) is stronger. For fixed integer k>=0 and p tending to infinity, let T_{p,k} count all loop-erased histories P in the full automaton with

    e_p(P)=b_P+p-sum_v min(p,ell_v)=k,
    v_p(P)=#{v:ell_v>p}=1.

Here b_P is the base score, ell_v is mex of the nonnegative loop weights at state v. If a critical pack exists, then

    T_{p,k} ~ 3^k p^k/k! .

Moreover an explicit three-matching family of modified critical packs asymptotically exhausts these histories: the number of others is o(p^k). This is an all-fixed-defect result, not a finite-length fit. The existence of such a pack for every Mahonian F has **not** been shown.

## 2. Literal template, and affine costs

Choose r>=0 variable ordinary runs after one ordinary sentinel run. Their first-letter gaps are a weakly decreasing sequence x_1>=...>=x_r in {0,...,s}. The sentinel has first gap s. Within each gap, their first marks are read in decreasing physical run index, so globally the ordinary first marks are read in decreasing physical index. Their remaining three mandatory marks are in gap g: read all seconds in increasing physical order, then all penultimate/last pairs in increasing physical order.

The prefix initially consists of a,b (two singleton runs if a>b, otherwise one increasing run). If l=1, the last prefix run is extended to be a carrier. When a>b it receives its second mark in gap g after all ordinary first marks. When a<b, a,b already are first and second; insert one nonloop tag-repair bulk mark in gap g exactly when b<d<y. In both cases its penultimate/last pair in gap g closes before the ordinary pairs. If l=0, leave the prefix alone.

If u=1, the right carrier begins with a mark below every nonmarker ordinary first mark (and below all markers), receives its second mark in gap g after the ordinary seconds, and closes after the ordinary pairs. If c<d, its penultimate and last are c,d, both above the bulk gap. If c>d, it receives a penultimate in gap g and last c, with d a singleton. If u=0, leave the suffix c,d alone except when c>y: prepend one connector z in gap g below all other first marks in that gap. This connector makes the first suffix run already started during the bulk phase. All seams between these runs are descents, and the original four markers really are the first two and last two entries. Outside the core, runs have lengths at most three. In the core the only nonmandatory possible mark is the stated prefix tag repair, and it changes a marker tag. Thus the literal standardized permutation is a loop-erased history of the rank automaton. This description also specifies an exact constructive algorithm (see the Python companion).

Put m=1+r+l+u. There are m shape-four runs. After each of the m core seconds (or the point at which the prefix carrier is eligible) and after each of the m-1 ascending closure pairs, the available prefix of eligible core runs has size j, where the j's are 1,2,...,m,...,2,1. Every such slot is in gap g. In that prefix, loop weights are 0,...,j-1: the only outside contributions to U+A_i are precisely the forced terms B_o(g) (unstarted a singleton, unstarted d singleton, and the unstarted/active run containing b if b>y). The connector on the right ensures that no unforced unstarted run remains. As t_o(g)=0, h+B=0. All the indicated loops are genuine self-loops, so arbitrarily many can be inserted in each slot without changing the rank-run history on erasure.

Define the defect of the base permutation by

    D(x_1,...,x_r)=F(base)-m(m-1).
    C=D(empty), alpha_x=D((x))-C.

**Affine identity:** D=C+sum_i alpha_{x_i}. For the MAK charge, use M=sum(U-[first]+A_i). Each pair of ordinary runs contributes exactly 2, regardless of their first gaps, since firsts are in reverse physical order, seconds in physical order, and closure pairs in physical order. The pairwise m(m-1) subtraction cancels those ordinary-ordinary contributions. Every ordinary/fixed-run interaction depends only on that ordinary first gap; fixed-fixed interactions are unchanged. For H, the per-letter and within-run adjacent features are additive by ordinary run; across ordinary boundaries the two triple types are always 231,312, and the incoming pair's anchored type depends only on the next first gap (all last marks lie in the same gap g). The sentinel keeps the left seam fixed, and the suffix seam has fixed comparisons with the last two marks, which are always in g. Prefix and suffix triple changes are likewise independent of the number of variable runs. This proves the literal vector identity before choosing coefficients W.

Different templates and first-gap multisets have distinct erased histories: marker chamber, attached boundary runs (length >=4 rather than <=3), gap of the ordinary second marks, sentinel first gap, and remaining ordinary first gaps are recoverable from the skeleton. Each construction with arbitrary insertions in its designated slots has that unique erased history. This disjointness holds also for the variations below.

## 3. Affine and multiplicity restrictions

Write G(z,q)=sum_n z^n [n]_q! for the total Mahonian series, eta=1-q-z>0, and D_j=1-z(1+q+...+q^{j-1})=q^j+eta(1+...+q^{j-1}). The designated slots alone give the positive subseries

    z^L q^{m(m-1)+D} D_m^{-1} product_{j=1}^{m-1} D_j^{-2}.

Always eta G<=1, since [n]_q! <= (1-q)^(-n) and eta sum (z/(1-q))^n =1-q. At tier p=m-1>=1 with eta=c_0 q^p and q->0, eta times the displayed subseries is asymptotic to q^D/(1+c_0)^2. For m=1 the base range gives D>=0. Hence D>=0 for every choice. The empty and repeated single-gap choices imply C>=0, alpha_x>=0.

If Z>0, the all-zero-gap choices give binomial(r+Z-1,Z-1) distinct histories of designated defect C at fixed m. Take Q=6(m+2)+2, q=1/Q, eta=q^m, z=1-q-eta. For j<m, D_j<=q^j/(1-q); D_m<=2q^m/(1-q). The base length satisfies L<=4m+5<=Q-2, and 2m-1<=Q-1. Thus the eta-weighted subseries for each history is at least

    (1/2) z^L(1-q)^(2m-1) Q^(-C) > Q^(-C)/54.

Indeed z>=1-2/Q, (1-2/Q)^(Q-2)>=exp(-2), (1-1/Q)^(Q-1)>=exp(-1), and 2exp(3)<54. Summing and letting r grow proves C>=Z-1. If C=0, Z<=1. Two distinct zero-defect template families at common m would give two disjoint eta-weighted contributions with q->0 limits 1/(1+c_0)^2, violating eta G<=1 for sufficiently small c_0. This proves uniqueness.

## 4. Three independent local variations of a critical pack

Assume C=0, with its unique zero gap x. Set m=p+1 and all r=p-l-u variable first gaps equal to x. The designated mex sum is m^2. The A148 inequality e_p>=0 forces equality with the actual mex sums, since each designated contiguous loop prefix occurs and there are at most m shape-four runs. In particular there are no additional positive-mex states outside the designated slots and the unique maximum is m.

Independently choose three matchings of adjacent **variable** ordinary runs (sentinel and carriers untouched). First matching: interchange the two first ranks of each pair. The pair contributes one extra to M and H is unchanged. No ordinary run has reached its second mark during that change, and the prefix carrier's loop weight depends only on the number, not identities, of the unstarted ordinary runs. Thus the mex profile is unchanged. Second matching: interchange adjacent second events. M and H are unchanged; in the intermediate state the contiguous eligible prefix loses exactly one from its usual size. Third matching: interchange adjacent complete closure pairs (penultimate/last of the later run, then of the earlier run). M increases by 2; H unchanged. The earlier eligible run stays at the front when the later penultimate is read, adding a state of mex 1; after the later last, the ordinary shrinking prefix has size one less, as in the original intermediate full-pair state. Net mex sum increases by 1. All other states coincide or have the same loop sets. All phase comparisons determining H are unchanged, because every first still precedes every second, and every second precedes every penultimate/last.

Consequently k total swaps yield a distinct actual history with e_p=k and v_p=1. Its max is m exactly once; near the top all states apart from the one stated peak have mex <=p. Disjoint matching choices in each of the three phases yield

    sum_{i+j+h=k} binomial(r-i,i) binomial(r-j,j) binomial(r-h,h)
       ~ 3^k p^k/k! .

For each such history define

    J(P)=-L + #{v: ell_v<=p and ell_v+1 in W_v} - 1,

where W_v is the actual loop-weight set. Uniformly at fixed k,

    J(P)=-3p+O_W,k(1).

In fact L=4m+O(1). The canonical pack contributes one to the cardinality term at each of the m-1 intermediate penultimate/last states (zero is absent, one present). The remaining growing/shrinking slots are contiguous loop prefixes. There are only O_W(1) additional states contributing to that cardinality: before the core second phase only the prefix carrier can be eligible, with unstarted count decreasing, so weight 1 can occur only among the last O_W(1) firsts or fixed marker events; after the core phase only fixed boundary events remain. Each swap modifies only boundedly many rank states. This proves the estimate.

## 5. All higher jets: control of multiple high states

Fix k and the coefficient vector W. By near-critical localization, every history with e_p<=k has r_total<=p+O_W,k(sqrt(p)+1), L=O_W,k(p). We need an additional uniform bound:

    #{v:ell_v>=p-k}=O_W,k(sqrt(p)+1).

For sufficiently large p, in each of the five marker gaps consider the first and last such states, if any. At each at least p-k runs are eligible, so their intersection has at least 2(p-k)-r_total runs. A run eligible at both states cannot have a nonloop event between them: eligibility is phase two with matching tag relative to a,d, and within a single marker gap the next nonloop event would be penultimate, permanently ending eligibility. Thus all intervening nonloop events involve at most 2(r_total-p+k) other runs. Each run has at most six such events in the whole history. In that gap the number of high states is therefore <=12(r_total-p+k)+1. Sum over the gaps. This bounds the number even when the high states belong to several disconnected intervals.

Use eta=c_0 q^p and z=1-q-eta, and fix p>k. By the earlier exact pole-jet expansion and its dominated tail bound, through q^k one may sum only histories with e_p<=k, a finite set. The target eta G has coefficients of (1-q)prod_{n>=1}(1-q^n) through q^k, independent of c_0. For a history with j=e_p and v=v_p, its normalized eta contribution, through this degree, is

    q^j c_0^(1-v) (1-q)^L product_{ell<=p} A(q,c_0) product_{ell>p} B(q,c_0),

where (the sums refer to the current W_v)

    A = ((1-q)sum_{a notin W_v} q^(a-ell)
                        + c_0 q^(p-ell) sum_{a in W_v}q^a)^(-1),
    B = (sum_{a in W_v}q^a
                        + c_0^(-1)(1-q)sum_{a notin W_v}q^(a-p))^(-1).

These follow by dividing each denominator by q^min(p,ell), and by c_0 for ell>p. For ell<p-k, the truncated A is independent of c_0. Its q-coefficients through k are bounded uniformly in p and W_v (membership coefficients are 0 or 1). The other A factors are analytic in c_0 at 0, with uniformly bounded fixed joint Taylor coefficients; there are only O(sqrt(p)) of them by the new bound. All have constant joint coefficient 1. For a fixed degree d and c_0-degree b>=0, the coefficient of q^d c_0^b in (1-q)^L product A is O(p^(d+b/2)): choosing up to b factors for positive c_0-degree among the high factors costs O(p^(b/2)), and choosing up to d additional factors for positive q-degree among all O(p) factors costs O(p^d). This is a fixed-degree coefficient estimate with constants independent of the history.

There are v<=j+1<=k+1 B factors, using e_{p+1}=e_p+1-v>=0. Their coefficients are polynomials in c_0^(-1), uniformly bounded at fixed q degree; a term c_0^(-a) consumes q-degree at least a because ell>p. Take the Laurent finite part [c_0^0] at q-degree d=k-j after removing q^j. For v=0 it vanishes. For v>=2 it is O(p^(d+(v-1)/2)): when B supplies q-degree d' and c_0^(-a), a<=d', the required A c_0-degree is v-1+a, giving exponent d-d'+(v-1+a)/2 <= d+(v-1)/2. Earlier history sparsity gives O(p^(j+1-v)) histories of type (j,v). Their total finite part is therefore O(p^(k-(v-1)/2))=o(p^k).

For v=1 the same argument shows all a>=1 terms are O(p^(d-1/2)) per history. For a=0, specialize the A's at c_0=0 and B to the inverse loop polynomial. The sum of the first q-coefficients of these factors and the L copies of 1-q is exactly J(P) in §4. In a product of O(p) power series with constant 1 and uniformly bounded fixed-degree coefficients, its q^d coefficient is J(P)^d/d!+O(p^(d-1)): select d distinct first-degree factors, and bound the choices using fewer factors; this is also the elementary-symmetric approximation by the d-th power of the sum. For d=0 the coefficient is exactly 1. Hence, for v=1, the finite part equals

    J(P)^d/d! + O(p^(d-1/2)) (d>=1), or 1 (d=0).

The Laurent finite part is legitimate because this is an identity of rational functions in c_0 for each fixed p and fixed q coefficient (the finite near-critical sum); it is not an exchange of limits on an infinite series.

## 6. Induction and strict multiplicity

The A148 leading chain gives T_{p,0}=1. Suppose the asserted asymptotic and exhaustion are proved through j<k. Since |J|=O(p) for every near-critical history and J/p->-3 uniformly on the explicit family, the contribution of the j-th class, divided by p^k, tends to 3^j(-3)^(k-j)/(j!(k-j)!). The remaining histories in that class number o(p^j). The errors in §5 are o(p^k) by the sparsity bound. For the class j=k,v=1 the contribution is exactly T_{p,k}. The target finite part is a fixed Euler-product coefficient, hence divided by p^k tends to zero for k>=1. We get

    T_{p,k}/p^k + sum_{j<k} 3^j(-3)^(k-j)/(j!(k-j)!) -> 0.

The full binomial sum is zero for k>=1, proving T_{p,k}/p^k -> 3^k/k!. The explicit three-matching family has this same leading cardinality, so its complement is o(p^k).

Now suppose another template has Z>0 and C=Z-1>0. Its all-zero-gap multisets give asymptotically p^C/C! distinct skeletons at m=p+1. They have v_p=1: there are only m shape-four runs and all are simultaneously eligible exactly once, between final second and first penultimate. Their actual e_p lies in [0,C] because the designated slot subseries has defect C and the actual mex sum is at least the designated one. The number with e_p<C is O(p^(C-1)) by sparsity. Therefore Omega(p^C) new histories have e_p=C and v_p=1. Their template identifiers differ from the critical pack even after local swaps, contradicting asymptotic exhaustion. The C=0 case was already excluded by uniqueness. This proves the strict multiplicity gate.

## 7. Unconditional simultaneous saturated-template budget

A second argument gives a global restriction even if no critical pack has been found. For each template with C=Z-1, all-zero-gap multisets at m=p+1 contribute. At q=t/p, eta=c_0 q^p, the eta-weighted canonical designated-slot series is asymptotic, uniformly over those multisets, to

    e^(-4t) q^C/(1+c_0)^2.

Indeed L=4p+O(1); D_j/q^j=1+O(q^(p-j)) for j<p, and their product tends to 1 (each j twice). D_p/q^p->1+c_0 and D_{p+1}/q^p->c_0. Now permit all permutations of the first ranks within each variable gap. The weight penalty is the inversion number relative to the descending order, so its exact multiplier is product_x [r_x]_q!, r_x the multiplicity of gap x. It tends uniformly to e^t because sum r_x=r=p-O(1), the number of gaps is <=5 and each product of factors (1-q^i) tends uniformly to 1.

Independently permit adjacent disjoint swaps in the opening and closing phases, omitting a fixed number of the final ordinary opening pairs so the affected slot sizes are <=p-2. At an opening swap a single designated denominator D_j is replaced by D_{j-1}; the ratio is uniformly q(1+o(1)) for these j, with all other slots unchanged. At a closure swap one extra size-1 slot appears, with score penalty q^2, so the ratio is q^2/D_1=q(1+o(1)). These variations are valid even if the two variable first gaps differ, since all firsts precede all second/closure marks, and H's comparisons across the seams stay unchanged. For each fixed i, the number of i disjoint adjacent swaps is binomial(p-O(1)-i,i), and their ratio product tends after multiplication to t^i/i!. Restricting to bounded i first and then letting the bound tend to infinity proves a lower limit e^t for each phase multiplier (positivity suffices). The families are all disjoint by erasure and recovery of the first/second/closure orders.

The number of zero-gap multisets is asymptotic to p^C/C!. After these three independent variations, the lower limit of eta G is at least

    e^(-t)/(1+c_0)^2 * sum_k N_k t^k/k!.

It cannot exceed 1. Let c_0->0; the polynomial budget follows. For checking it, a single rational t>0 and a rigorous rational upper bound on exp(t) suffice to refute a vector. The companion implements such a finite set of witnesses.

## 8. Implementation and scope

[carrier_pole_agent13.py](../sims/carrier_pole_agent13.py) evaluates every affine vector exactly from literal words, checks the 630 template geometry and matching identities, and implements the nonnegative, multiplicity, conditional strict and rational polynomial-budget exclusions in both tails. It includes a comparison against the previously identified 186-law catalogue, not a claim that the catalogue is exhaustive. Initial CI (simpler 260-template construction): [49453750803](https://github.com/FlareZ123/sniper/actions/runs/49453750803). Expanded push-triggered CI commit: e0e2ff61c3268569ac103a3b96d62cd2af5ed244, branch ci/agent13. A proof of critical-pack existence or a replacement for it remains the central next mathematical issue. No new solved original problem or full narrow classification is asserted.

# Mixed-alphabet triangle extraction and the smaller subcubic frontier

Agent 9, 2026-12-05. Author-level partial theorem, independent review and priority pending. No new complete-original count.

Starting with the [colour-order theorem](colour-order-core-agent9.md), which leaves 797 scalar pairs (m,k), extract K3 components from the K4-free core. The mixed-alphabet certificate below leaves only 4,421 triples (m,k,z), comprising 609 distinct scalar pairs, maximum m=189 and maximum z=13 (z is the number of triangle components). All other 25,158 of 29,579 enumerated triples pass. For triangle-free cores, the separate stronger MIS certificate leaves 1,599 component-count cases with m<=117. The complete bipartite-core subclass remains solved. These are exact reductions, not graph censuses or full original solutions.

## 1. Mixed K3/K4 hitting

Write H=rK4 disjoint union zK3 disjoint union R, where R has no K3 or K4 component, a=|R|=m-3z, and k'=t-r-z=k-z. From the [sharp subcubic MIS bound](subcubic-sharp-agent9.md#1-sharp-subcubic-maximal-independent-set-theorem), M(R)<=floor(2^(a/2)); thus M(F)<=3^z floor(2^(a/2)). Cap the size-specific core cover bounds from the colour-order checker by this M and apply the existing four-symbol lifting tests to F.

A new alternative extracts both clique sizes simultaneously. Associate the three symbols of every K3 coordinate with the three nonzero combinations of two independently uniform vectors over F_2, and the four K4 symbols with those same three combinations, duplicating one arbitrarily. For r+z coordinates and a free dimension h>=1 use ambient vector space F_2^(r+z+h-1). The dependence family meets every h-dimensional mixed subcube: if its fixed vectors already depend, any completion works; otherwise quotient by their span, leaving dimension 2h-1. The 2h free generators have a nontrivial relation. In every free coordinate with a nonzero coefficient pair choose the corresponding available symbol; fill the other coordinates arbitrarily. This makes the selected r+z vectors dependent. For any fixed full word, selected vectors are independent uniforms, even with the duplicated label, so the probability of dependence is <2^(1-h) by sequential exposure. Averaging proves density <=2^(1-h). Also assign labels 0,1,2 to the three K3 symbols and 0,1,2,2 to the K4 symbols. Every free coordinate contributes an interval of width two to the sums, so a smallest residue class mod (2h+1) hits all h-subcubes. Thus

    D2(0)=1, D2(h)=min(1/(2h+1), 2^(1-h)).

When a t-set uses l vertices of R, it omits h=l-k' of the mixed clique coordinates. Let B_l be the colour-order/weighted-alteration bound for R, capped by M_R=floor(2^(a/2)). The same cutoff construction gives

    f_t(H)/(4^r3^z) <= sum_{l=max(0,k')}^{L-1} B_l D2(l-k') + M_R D2(L-k').

Omit the tail at L=a+1. For k'>=0 use also (2B_k'+M_R)/3, from the one-free-coordinate mod-3 sum. The target is

    Q'=P(n,t)/(4^r3^z)=4^k'(4/3)^z(5/4)^s,
    s=m-4k=a-z-4k'.

Thus Q' equals the standard scalar target for (a,k') times (16/15)^z, since a-4k'=s+z. Both the full-core and mixed-core comparisons are exact. No limit on r is used.

For each of the 797 residual pairs from the colour-order screen, enumerate z=0..floor(m/3), all 29,579 triples. The two comparisons leave 4,421 triples on 609 distinct (m,k), m<=189 and z<=13. All counts include infeasible compositions, harmless for a sufficient certificate.

## 2. Triangle-free refinement

If F is triangle-free, let z2 be its number of K2 components, e=m-2z2. The [stability bound](weighted-core-sharpened-agent9.md#3-stronger-triangle-free-stability) gives M<=floor(2^(m/2)(99/100)^e). The complete bipartite-core theorem allows assuming F nonbipartite, so e>=5. For odd m the Hujter–Tuza exact odd-order bound gives M<=5*2^((m-5)/2). For even m with a degree-three vertex, branch absent/present. The former residual has odd order m-1>=5 and the latter even order m-4, giving M<=5*2^((m-6)/2)+2^((m-4)/2)=7*2^(m/2-3). For even m with maximum degree at most two, every non-K2 component is an isolate, path of order at least 3, or cycle of order at least 4. The path/cycle recurrence gives M<=2^z2 5^(e/5), and e is even >=6. Since 5^(1/5)<sqrt(2) and 5^6<7^5, this implies M<=7*2^(m/2-3) as well. Cap the size-specific full-core covers by the minimum of these bounds.

If z2>k, use the mixed K2/K4 modular hitting bound M/(z2-k+1) from the bipartite-core proof; it needs no bipartiteness, only the indicated clique components. Enumerate z2 with e>=5 over the 797 original residual pairs. Of 42,186 cases, 40,587 pass; remaining 1,599 have m<=117. The triangle-free/nonbipartite residual is thus more sharply bounded than the general core.

Reference for the known odd-order inequality: M. Hujter and Z. Tuza, *The number of maximal independent sets in triangle-free graphs*, SIAM J. Discrete Math. 6 (1993), DOI 10.1137/0406022. See also Kahn–Park stability and arXiv:2205.04082 for related MIS results. No priority claim is made for those known inequalities.

## 3. Reproduction and remaining work

Run python3 sims/mixed_tri_core_agent9.py. It imports the colour and weighted scalar checkers, reconstructs the 797 pairs, and performs both composition screens with exact integers. The arbitrary remaining core must contain a nonbipartite component, not consist wholly of the extremal component types, and satisfy one of the explicit residual triples (m,k,z) emitted on request. The triangle-free residual is separately restricted as above. Focus future work on these small nonbipartite cores, componentwise sampling and stronger cover counts rather than repeating the earlier infinite ranges. The through-four-t dependency and all new partial theorems remain subject to independent review; no new original count.

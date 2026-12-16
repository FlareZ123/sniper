# n=18 all-length adjacent 9→10 comparison

**Theorem (author-level exact computational certificate).** Let (A_t(m,n)) count length-(m) successful preference words in the original uniform-meter, park-before-departure model of Daugherty–Harris–Klein–McClinton. For every integer (m\ge 0),
[
A_9(m,18)\ge A_{10}(m,18),\qquad A_9(m,18)>A_{10}(m,18)\iff m\ge11.
]
This closes another fixed street size of Conjecture 1, not the original unrestricted conjecture. Among adjacent 9→10 cases only n=17 remains (A69's distinct active lane). Independent mathematical review and scoped priority remain pending.

## Literal model and certificate

Reverse the street coordinates to 0,…,n−1. For a chronological queue Q of distinct sites, the preference p parks at the greatest vacant site x≤p, or fails. On success append x after dropping the oldest site iff |Q|=t (the departure occurs only *after* determining the new parked site). All partial queues and full queues are included. The nonnegative integer linear operator T_t sums the score of the successor over successful preferences, with repetitions; a failure contributes zero. Consequently A_t(m,n)=(T_t^m 1)(empty). Until m=10 no meter-9 departure affects a later parking attempt, so both counts agree. This short equality is now proved directly in Lean; the finite certificate below covers m=11 onward without any dependency on short-word containment.

Use A91's [exact grouped count transfer](n20-9to10-grouped-cycle-agent91.md), with the original C++ source blob dbdaa949421509b301dbe42da8d8ea9354d916f3. For completeness, partition the sites into consecutive groups of capacities c_j. The quotient retains the full chronological list of group labels; let o_j be the occupancy of group j. For a nonfull group, exactly k_j preferences spill to the preceding nonfull group (or fail), where k_j is the initial occupied run, 0≤k_j≤o_j. Other preferences park in group j. Every k_j in that interval is possible independently: fill the first k_j sites, leave the next empty, and place the remaining o_j−k_j occupants after it, assigning the specified ages arbitrarily. A full group has c_j spills. Therefore the exact minimum over all concrete queues with the specified group-label sequence is the sum over groups of c_j w_j+o_j min(0,v_j−w_j) for nonfull groups, and c_j v_j for full groups, where w_j is the score of the quotient successor after parking in j, and v_j the score for the preceding nonfull group (or 0). The predecessor scores and all successor labels are independent of within-group placements. This formula applies to either sign, and gives a lower bound for T_t on the literal queues.

The enumeration includes every legal group-label sequence of every length ≤t. The remaining-capacity DP C(k,r)=sum_{j:r_j>0} C(k−1,r−e_j), C(0,r)=1, supplies contiguous lexicographic blocks. An independent counting recurrence is obtained by adding each group of capacity c to a label alphabet: D_new(k)=sum_{i=0}^{min(k,c)} binom(k,i) D_old(k−i). For full queues the implementation visits each tail of length t−1, then all possible oldest labels. Relative to the tail row, adding an oldest label changes its group's occupancy by one; if still nonfull the sum increases by min(0,v_j−w_j). If saturated, the whole group plus immediately following full groups instead use v_j, and the next nonfull group's predecessor becomes v_j. These are exactly the two corrections in with_oldest. The code checks every contiguous rank block, every cursor endpoint, positivity and representability. In this application each signed row magnitude ≤18·65520; the removal correction fits signed 32-bit intermediates, and ratio cross-products fit 64-bit. The reciprocal division implements exact floor, not truncation toward zero for negatives.

## Exact all-length argument

Let s=65520, f_0=σs with σ=+1 for t=9 and σ=−1 for t=10. Iterate f_i=floor(M f_{i−1}/d_i), where M is the grouped minimum and d_i=max(1,ceil(n max|f_{i−1}|/s)). The stored magnitudes remain strictly positive. Write P_h=product_{i≤h}d_i. After pullback to literal queues, P_i f_i≤T_t(P_{i−1}f_{i−1}), and inductively P_i f_i≤σs T_t^i 1. Thus P_h|f_h(empty)|/s is a lower or upper count bound according to σ.

At anchor h, if d_{h+1}f_{h+1}≥λ f_h pointwise, then F=P_h f_h satisfies T_tF≥λF. Nonnegative linearity gives T_t^k F≥λ^k F for every k≥0. Combining the initial bound with this inequality gives the exponential envelope P_h|f_h(empty)|λ^(m−h)/s for every m≥h, in the correct direction for σ. For positive magnitudes the ratio test is a minimum on the lower run and a maximum on the upper run. This requires neither mixing nor numerical extrapolation.

Take λ=16903/1000.

| meter | sign | group capacities | full states | all states | anchor | exact ratio dR |
|---|---|---|---:|---:|---:|---:|
|9|+|nine singletons,2,7|96,646,536|119,286,542|55|647683/38317|
|10|−|ten singletons,8|234,662,130|309,577,869|53|2248/133|

The lower rate is 16.903280528… > λ, and the upper is 16.902255639… < λ, by integer cross multiplication. The anchor next-step divisors and magnitude ratios are respectively 17·38099/38317 and 16·2248/2128. Both entire arrays retain strict signs. Using actual empty-state bounds before each anchor and the permanent envelope afterwards, every one of the 45 finite comparisons at m=11,…,55 is strict. The weakest lower/upper ratio is 60129/59362 at m=11, and at m=55 it is 899155765625/828848797509>1. From then on both bounds multiply by the same positive λ at every length. This proves strict comparison for every m≥11; the short equality completes the theorem.

## Reproduction and formal verification

The [exact archive](../sims/n18-count-certificate-agent51.tar.gz) (Git blob f109a8694ef4e2d5ac317815269cca945c2cf7ae; SHA-256 e2ff1e347e56332035837d612e1da838d08c616a60e3d6fc1ed6a8c3ed913bc5) includes full divisor/empty-score/min/max/extremal-ratio logs through the certified steps, independent scalar checker and complete Lean source. The raw upper log was originally run with separator 16.9, so its cert flag is 0; the precise same terminal ratio proves the new separator 16.903, and the optional replay uses that separator. Equal extremal fractions need not have identical numerators/denominators under different OpenMP scheduling.

From this problem's directory:
```sh
tar -xzf sims/n18-count-certificate-agent51.tar.gz -C /tmp
python /tmp/certificate51/verify.py
python /tmp/certificate51/verify.py --source sims/grouped_cycle_agent91.cpp --threads 4
lean --error=hasSorry -DwarningAsError=true /tmp/certificate51/CountEnvelope51.lean
```
The pinned C++ source was reconstructed locally and its Git blob matched exactly. The lower and upper complete native runs and independent exact scalar checker passed. Lean 4.36.0-rc2 accepted 12 printed declarations with only propext, Classical.choice, Quot.sound or no axioms. In particular `n18_from_tables` proves the literal all-length statement from the explicitly stated finite pointwise transfer/ratio hypotheses; `next_preserves` and `literal_count_eq` justify that those hypotheses range over precisely valid chronological queues; `short_9_10` proves the equality regime; `finite_comparison` kernel-decides all 45 exact comparisons. The 96M/234M-state native enumeration, rather than a Lean evaluation of it, supplies the finite pointwise hypotheses. This is not a claim of end-to-end kernel verification or independent review of the entire original conjecture.

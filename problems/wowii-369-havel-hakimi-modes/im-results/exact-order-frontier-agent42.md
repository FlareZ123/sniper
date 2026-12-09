# Exact minimum order at fixed total domination number and either parity

Agent 42, 2026-12-03. Complete author-level companion to WOWII 368/369, independent review and specific priority pending. The original #369 disproof and prior order-29 result remain unchanged; this resolves the previously open additive term in the order frontier for every domination number, not a second original count.

## Theorem

Let s be a prescribed total domination number and q the prescribed order parity. Define N_q(s) as the least order of a tree T of order >2 with gamma_t(T)=s, n mod 2=q, and first Havel–Hakimi zero index k>=s. Then no such tree exists for s<=5. For every integer s>=6,

| s mod 6 | N_0(s)-5s (even order) | N_1(s)-5s (odd order) |
|---|---:|---:|
| 0 | 0 | -1 |
| 1 | 5 | 6 |
| 2 | 4 | 3 |
| 3 | 9 | 10 |
| 4 | 4 | -1 |
| 5 | 5 | 10 |

The sole exceptions to the residue table are s=9, where N_0(9)=56 and N_1(9)=57 (offsets 11 and 12). All minima are attained with k=s and unique degree mode 1. Hence N_1(s) is also exactly the minimum order of an original #369 counterexample at fixed s, using the prior theorem that all odd two-mode trees satisfy #369. N_q(s) for both parities gives the corresponding fixed-s minimum order of the already-disproved #368. The global minimum 29 at s=6 is recovered but not claimed as new.

## 1. Exact potential slack limits all possible profiles

Put p=s mod 2, E=s-2-p and write the sorted degree sequence as its s largest entries followed by its tail. A minimum total dominating set induces at most floor(s/2) components; its degree sum is at least n+p. Therefore the sorted tail excess e=sum_{i>s}(d_i-1) is <=E. For s>=6 the top s entries are >=2 because the nonleaf core, if of size >=2, is itself total dominating (stars have s=2).

Use the potential w(d)=(d-1)/(d+1). The elementary successful-step drop proof in [the preceding companion](potential-frontier-agent42.md) shows k-1<=sum w(d_i). The line (d+5)/15 through w(4),w(5) exceeds w(d) for every positive integer d, with exact gap

    g(d) = (d-4)(d-5)/(15(d+1)).

Also (d-1)/3 exceeds w(d) with gap

    h(d) = (d-1)(d-2)/(3(d+1)).

Write n=5s+a, b=E-e. The top degree sum is 5s+a+p+b. Thus, if k>=s, subtracting the exact gaps from the linear upper bound proves

    4b/15 + sum_{top} g(d_i) + sum_{tail} h(d_i)
        <= (a+5-4p)/15.                                  (1)

In particular a>=-5+4p. This is a global integer bound with no bound on maximum degree. For each fixed a,p in the finite set tested below, (1) leaves only finitely many outlier patterns. Specifically choose b>=0, counts V_d of top degrees d>=2 other than 4,5 and counts T_d of tail degrees d>=3, with their combined positive rational costs satisfying (1). Both g(d) for d>=6 and h(d) for d>=3 increase without bound, so the possible degrees and multiplicities are finite. All zero-cost counts are uniquely determined except for the free parameter s:

    h4 = sum_{d not in {4,5}}(d-5)V_d - (a+p+b),
    A  = h4 + sum V_d,
    B  = 2+p+b + sum_{d>=3}(d-1)T_d,
    top number of fives = s-A,
    tail number of twos = s-B,
    total leaves = 2 + sum_{d>=3}(d-2)h_d.

Discard h4<0, or top/tail sorting violations. In the actual excluded offsets the largest budget is 11/15 < h(6)=20/21, so the tail degree is <=5. Sorting is independent of s once s>=A,B: a fixed top degree below the maximum tail degree is impossible, and any added fives are >= every tail degree. Using max(2, tail-high degrees) is harmless since all top degrees >=2. These formulas enumerate every eligible profile once or more (duplication is harmless).

An additional necessary bound safely prunes templates. For a minimum TDS D, let c be its induced component count, e_D=sum_{outside D}(d_i-1), t_D the number of outside nonleaves. The number of outside-outside edges is e_D+1-c, and all their endpoints are nonleaves, so if t_D>0 then e_D+1-c<=t_D-1. Thus the outside branch excess e_D-t_D<=floor(s/2)-2. The sorted tail minimizes branch excess over all s-subset choices. If its branch excess J=sum_{d>=3}(d-2)T_d>0, every outside complement has a nonleaf; consequently J<=floor(s/2)-2. At J=0 the same inequality holds trivially for s>=6. This is a necessary bound only, not an assumption of the full minimum-realization theorem.

It follows that each template need be checked only for s>=max(6+p,A,B,2J+4) in the appropriate residue classes.

## 2. A finite, all-s recurrence certificate

Represent a positive degree sequence by its count histogram h. For each current maximum d>=3, let h_d=(d+1)u+r, 0<=r<=d. Exactly u full uniform batches can be made: each deletes one d and converts d others to d-1. If r>0, the next step removes one d, converts the other r-1 to d-1, and selects d+1-r decremented entries among the lower classes in decreasing order. These entries are selected BEFORE the conversions; newly created entries cannot be selected in the same step. If a degree-one entry is needed, this is the first zero and the index is known. Otherwise the maximum drops below d. At d=2 there are floor(h_2/3) successful steps and then the first zero. This is exactly Havel–Hakimi, not a heuristic.

For a fixed template, replacing s by s+6 adds precisely six fives, six twos, and eighteen ones. Call an instance stable when all incomplete steps at d>5 use only lower entries >=5, all incomplete steps at d=5,4,3 use only the adjacent lower degree d-1, and no zero is produced at d>=3. For such an instance, adding six fives preserves every high phase d>5: the same entries are selected by degree, and the difference remains six fives. At d=5 exactly one extra full batch yields five extra fours; at d=4 one extra batch yields four extra threes; at d=3 one extra batch yields three extra twos. The incomplete steps have the same residual sizes and lower classes, so their differences are preserved and their availability only increases. At d=2 there are nine extra twos, hence three extra successful steps. Therefore

    stable(s) implies stable(s+6) and k(s+6)=k(s)+6.       (2)

Every template eventually becomes stable. For example let D be the largest possible degree in that template (take D>=5). Before the degree-five phase there is at most one incomplete step at each d>5, so at most sum_{d=6}^D d initial fives can be consumed; uniform steps cannot consume fives. Starting with that many plus 12 fives ensures all high spillovers use degrees >=5 and at least 12 fives remain. The degree-five full batches then create at least ten fours, leaving at least five even after the incomplete step, so the degree-four full batch supplies the at most four required threes. The initial tail twos also grow without bound and have not been consumed in those phases, so eventually there are enough twos for the degree-three incomplete step. This proves termination of the finite test: in each residue start at the least eligible s and advance by six until (2) applies, after checking every preceding instance. A finite test that reaches the stable base with k<s excludes that whole infinite tail of the residue. No probabilistic search or arbitrary order cutoff is used.

## 3. Exhaustive exclusion results

Use exact rational costs in (1), clearing denominators by their LCM for integer recursion. The following table specifies ALL offsets smaller than the theorem's claimed minima and the corresponding domination residues requiring exclusion. The smallest offset is forced by (1); order parity fixes its step size two. For a=10,p=1 and a=9,p=1 only s=9 needs exclusion. Each row gives the number of cost-feasible sorted templates after the h4 test, actual checked instances (before and including stable bases), number of stable residue certificates, and largest checked s. All k<s.

| order parity q | p | a | residues s mod 6 / special s | templates | instances | stable | max s |
|---|---:|---:|---|---:|---:|---:|---:|
|1|0|-5|0,2,4|1|3|3|10|
|1|0|-3|0,2,4|35|193|105|26|
|1|0|-1|2|282|553|282|32|
|1|0|1|2|1445|2837|1445|44|
|1|1|0|1,3,5|4|15|12|13|
|1|1|2|1,3,5|63|338|189|23|
|1|1|4|1,3,5|416|2279|1248|33|
|1|1|6|3,5|1969|7087|3938|45|
|1|1|8|3,5|7485|26842|14970|57|
|1|1|10|s=9|24440|3059|0|9|
|0|0|-4|0,2,4|8|40|24|18|
|0|0|-2|0,2,4|106|606|318|28|
|0|0|0|2,4|661|2557|1322|38|
|0|0|2|2,4|2949|11379|5898|50|
|0|1|-1|1,3,5|1|3|3|11|
|0|1|1|1,3,5|21|101|63|21|
|0|1|3|1,3,5|173|958|519|31|
|0|1|5|3|944|1747|944|39|
|0|1|7|3|3937|7185|3937|51|
|0|1|9|s=9|13771|2121|0|9|

Total 58,711 templates, 69,903 checked instances, 35,220 all-s stable residue certificates. This is a finite exhaustive certificate with an analytic extension to every s. The [standard-library replay](../sims/exact_order_frontier_agent42.py) constructs every positive-cost pattern recursively, checks the exact counts above and the required inequalities. It uses no numerical tolerances or external solver. The prior exact tail-excess envelope for s<=5 (author proof [first-zero-envelope-agent30.md](first-zero-envelope-agent30.md), reviewed A) gives k<s in those remaining cases.

## 4. Explicit witnesses for every minimum

In the following table the listed entries are the s selected degrees. Use e=E=s-2-p additional degree-two vertices and the requisite leaves. All s selected vertices are arranged into disjoint pairs, with one triple if s odd, and the blocks joined in a chain with two internal vertices per connector (exactly E such vertices). Each interior block uses distinct endpoints as its two ports. Give each selected vertex private leaves until its prescribed degree is reached. All selected core degrees are at most two and prescribed degrees at least four, hence every selected vertex is forced. The selected set totally dominates, so gamma_t=s. The total order is the sum of the selected degrees minus p, and leaves are the unique mode since their number exceeds s and E.

| order parity | s mod 6 | selected degrees |
|---|---|---|
|0|0|5^s|
|0|2,4|6^4,5^(s-4)|
|0|1,5|6^6,5^(s-6)|
|0|3, s>=15|6^10,5^(s-10)|
|0|s=9|7^3,6^6|
|1|0,4|5^(s-1),4|
|1|2|6^3,5^(s-3)|
|1|1|6^7,5^(s-7)|
|1|3 or5, s>=11|6^11,5^(s-11)|
|1|s=9|7^7,5,4|

The degree histogram algorithm gives k=s at the fourteen bases (each order parity, s=6,7,8,9,10,11,15). All bases other than odd order s=9 are stable by the definition in Section 2; s=9 is checked directly in each parity and has its own exceptional profile. As s increases by six in the corresponding nonexceptional witness row, exactly six fives, six twos, eighteen ones are added; (2) proves k=s at every larger admissible s. This proves attainability of every table entry.

## 5. Status

The original #369 candidate is not incremented or promoted by this companion. Prior A and its analytic minimum-order proof are exact Agent4 blob 13beb47d7be543f9ff979a11c06bd32743d7fe19. The new potential input is independently derived in the earlier companion, and the finite-template reduction and periodic proof are new here. The exact degree-five classification and fixed-ratio leading constant remain stronger in their respective scopes. This closes precisely rho=1's bounded additive term; higher integer deficits and the near-extremal regime are open. All scripts and proof are authored, not independently reviewed; external priority is not established.

# Two-region fine cores and the eight-upper-prefix obstruction for four minimum-suffix ties (A55)

2026-12-15; [#4812](https://github.com/FlareZ123/sniper/issues/4812). Conditional partial result on the first binary resonance of Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same boundary/strip/isolation premises as [A75 I](reverse-arm-norm-agent75.md), [II](reverse-arm-tied-residues-agent75.md), [III](reverse-arm-adjacent-agent75.md), [IV](reverse-arm-length-and-adjacent-short-agent75.md); uses the actual [A54 fine face](joint-base-saturation-agent54.md) (5b07e70d9b7e569fc2c2b0125c8734bfe82b842a) and [A54 intermediate residue](intermediate-pole-pairing-agent54.md) (b08412f36cc8a5174f23e2c3a82aeeeb543d39b9). No independent review or original-solution increment.

## 1. Statement

Let M=1089, q=n=2, L=5, S=363, with two maximum leaves of weight 121 and three light leaves of positive integer weights summing to 121. Write J for the internal tree of mass 726. Assume a hypothetical boundary zero and exactly four minimum extra-complement suffixes of common internal mass A>121. Necessarily 122<=A<=181 by disjointness. Each is a terminal reverse chain as in A75 I. Write C for the connected internal core remaining after deleting these four disjoint suffixes, and a=A-121.

**Fine-core theorem (all lengths).** The actual fine face is either six stripped-121 internal positive blocks (P=6) or one doubled-242 and four stripped-121 blocks (P=5). All five original leaf blocks are singletons; precisely the maxima are positive. Every internal vertex is positive. Each of the three light suffixes has proper source prefix 121. In P=6 the maximum suffix also has prefix 121, and in P=5 the whole maximum suffix and its attachment are in the doubled block. In both cases the remaining two fine blocks partition C into two nonempty connected regions with core masses c_i=121-n_i*a, where n_i counts attached tied suffixes. Each region supports at least one light arm, so the region with the tied maximum supports two or three arms. For A>=162 both counts are two and both core masses equal 363-2A. The single edge separating these regions is directed away from the region carrying the untied maximum leaf.

**Eight-upper-prefix refinement.** Let b be the tied maximum suffix attachment and c the untied maximum leaf parent. If b=c or b,c are endpoints of the separating edge, and the maximum suffix has at most eight proper source prefixes not divisible by 11, then b=c, its full proper prefix set is {A-121}, and the fine face is P=5. Thus the maximum arm has exactly two internal vertices of masses A-121 and 121 in source-to-attachment order. This excludes every opposite-endpoint case and every P=6 case under the bound in these geometries.

At A=181 the core consists of precisely two adjacent unit vertices, so these exhaust all attachment geometries. In the complementary high-upper-support case define X=sum(121+s) over all proper prefixes s of the tied maximum. Then X>=1511. This is stronger than the bound from nine distinct upper prefixes alone. All conclusions are necessary restrictions, not a proof of cancellation.

## 2. Exact fine packing

A75 IV proves that both maximum leaves cannot be tied at A>120, so the four tied suffixes terminate at one maximum and all three light leaves. The untied maximum parent lies in C. By A75 IV the P=5 all-121 case is impossible for a maximum suffix of mass A>120. In P=6, the maximum suffix at A>121 forces both maximum leaves to be singleton positives, and all four suffixes have a separate source block of internal mass 121 (A75 III). The light leaves are zero singletons (each has just its source neighbor, which is positive in a separate block). Thus the included light-leaf mass B=0 and the internal zero mass I0=B=0 by the actual fine witness.

In P=5 with one doubled block, both maximum leaves are singleton positives. A75 IV forces the maximum suffix together with its attachment into the doubled block, since the total A+1 exceeds 121. The three light source blocks cannot contain their attachments (each would require >121 and the doubled block cannot contain a second full suffix). They are separate source blocks of internal mass 121 by A75 III; the light leaves are zero singletons. Again B=I0=0.

Each separated source block leaves an internal tail of mass a toward its attachment. Exactly two remaining positive blocks meet J. Each must meet C: a connected block outside C and outside the accounted source blocks would lie in one tail of mass a<121, insufficient for even the smallest allowed block. A tail cannot be split between the two remaining blocks, since both meet C and the unique tree path from any tail vertex to C passes through its attachment. Hence it is contained entirely in the block of its attachment. The two intersections with C are connected and nonempty. They partition C, so exactly one edge separates them.

In P=6, the remaining block mass equation is c_i+n_i*a=121. In P=5 the doubled maximum block satisfies c_i+A+(n_i-1)*a=242, giving the same equation. Each remaining block is in the bad-zero hull: for P=5 all five internal positive blocks are there by A75 III; for P=6 D_242=4 and the two maximum singleton blocks and the separated maximum source block are outside the hull, so the other five internal positives must be there by A54's hull bound. The only bad zeros are the three light singleton leaves. If a region supported no light arm, the unique edge leading to the other region would separate its whole block from all bad zeros, contradicting hull membership. Thus the tied-max region has n=2 or 3. If a>=41 each count is at most two since core mass is positive, giving balance.

For a connected positive block of mass k*121, its good exponent is mass+1089*(1-outdegree); divisibility by 242 requires outdegree even for k odd and odd for k even. In P=6 each remaining block has only two possible outgoing edges in total across the pair: the untied maximum leaf edge and the separating edge. All separate source block boundary edges point into the remaining blocks. Both remaining blocks must have even outdegree, so these two outgoing edges emanate from the same region. In P=5 the doubled block has the additional outgoing edge to the tied maximum leaf. Removing that one outgoing edge gives the same parity requirement. No assumption that the fine and coarse partitions coincide is used.

## 3. Intermediate-pole reduction

Order the maximum-parent connector from the source of the tied maximum arm to the parent of the untied maximum. A75 I gives t_s=1089-s, forward bit 0, for every proper source prefix s. Its boundary cut has t=-A and reverse bit 1. If b=c there are no other cuts. If b,c are opposite endpoints of the fine separating edge, its left internal mass is n*A+121-n*a=121(n+1), with precisely n original leaves on that side and reverse bit 1 by the orientation just proved. Thus t=1089(n-1)-121(n+1)=968*n-1210, which is 726 or1694.

In F=F_41(y), y primitive 121st root, let xi=20*y and R(u)=(1+u)/(1-u). A54 gives

    prod_{s in U} R(xi^(1089-s)) * R(xi^(-A)) * C_n = epsilon_n,

where U is the full proper prefix set; (C_n,epsilon_n) equals (1,1) if b=c (coded n=0), (16,-1) for n=2, and (25,-1) for n=3. R(xi^968)=24 is the factor at s=121. All arguments differ from +/-1. Here E=F_41(y^11) is the degree-10 intermediate field. Since xi^1210=-1,

    R(xi^(1089-a)) = R(-xi^(-A)) = 1/R(xi^(-A)).

Consequently any multiplicative character of F vanishing on E gives an additive upper-subset target equal to the character of the single prefix a, or zero when 11 divides a. The result is independent of the lower prefixes and n.

## 4. Exact upper and lower certificates

The C++ checker [four_tie_upper55.cpp](../sims/four_tie_upper55.cpp) adapts the field/character construction from [A30](../sims/primitive_five30.cpp) (e3a965873d4daa500f7febf766883980623d204a), using the three exact odd prime-order characters 38570071, 5914591,18701. Their CRT product Q=4266187969066276661. The code checks primality, the orders of 41 modulo121 and of20 modulo41, the prime character exponent divisibility by 41^10-1, nonidentity character generator of exact prime order, and all discrete logarithm equations by baby-step giant-step and powering. Frobenius powers give the logs of every upper factor; each original field ratio is also checked. The 24-bit packed field convolution coefficients are at most 110*40^2; reduction is by Phi_121. These are exact necessary character equations, not asserted sufficient field equations.

Store every subset of up to four of the 164 upper positions 1..180 excluding multiples of11, in a table of 29,786,296 records, without merging equal keys. For each of 60 A values, two-pointer joins exhaust key sums equal to the target or target+Q, retaining entire equal-key blocks. Require both halves below A, and if the second half is nonempty then the first has size four and lies entirely before it. Every upper subset of at most eight has exactly one such split. All 60 rows yielded exactly the expected singleton {a} when upper, or the empty upper set otherwise. There were no other matches.

For the lower factors use E=F_41[z]/(1+z+...+z^10), z=y^11, valid since ord_11(41)=10. Each factor with t divisible by11 equals R(20^t z^(t/11)). The Python checker [four_tie_core55.py](../sims/four_tie_core55.py) uses exact coefficient-vector multiplication, cyclically modulo z^11-1 then subtracting the coefficient of z^10 from each lower coefficient, and inversion by exponentiation to 41^10-2 with a product check. All possible lower nonscalar subsets occur among 32768 masks of the 15 positions {11,22,...,176} excluding121. It keeps all masks per exact product. For each A test (n,e), with e=0 or1 recording inclusion of121, against epsilon_n/(C_n*24^e), divided further by R(xi^(-A)) when 11 divides A. Restrict max of subset to less than A. There are 320 target rows because n=3 is allowed only up to161. For every A the only match is n=e=0, with lower set empty if 11 does not divide A and {a} otherwise. The full prefix set is {a}, not containing121, ruling out P=6. This is an actual field test for the lower layer.

## 5. High-support mass bound at A=181

The core has total mass two, with two regions, hence consists of two unit vertices and no extra connector cuts. Every upper subset has character target key(60), regardless of whether b=c. If there are at least nine upper prefixes and X<=1510, the upper prefixes alone obey that bound. For k=9,10,11, their sum is capped by 1510-121*k. For k=12 even the smallest 12 upper positions sum to 80>58; larger k are impossible. The same C++ checker in --mass mode splits at floor(k/2), enumerates every first list admitting a larger second list within cap, and every second list admitting a smaller first list. It indexes full exact first keys in a hash table with chains retaining all collisions. Every match is checked for strict index ordering and actual total mass. Local results (first records, second queries, hits): k=9 (224981,271525515,0); k=10 (233392,43553041,0); k=11 (4499,3802865,0). Thus X>=1511.

## 6. Reproduction and limits

From the problem directory:
    python3 sims/four_tie_core55.py
    g++ -O3 -std=c++17 -fopenmp sims/four_tie_upper55.cpp -lgmpxx -lgmp -o /tmp/four55
    OMP_NUM_THREADS=4 /tmp/four55
    OMP_NUM_THREADS=4 /tmp/four55 --mass

The two C++ modes were run locally as separate programs with the same field and search bodies; the repository unifies them. Both completed, as did the Python checker. Eight arithmetic lemmas in [ForestFourTie55.lean](../sims/ForestFourTie55.lean) were checked locally with Lean 4.36.0-rc2 --error=hasSorry and standard axioms only. They are arithmetic components, not formalizations of graph packing or the computer certificate.

The full tied four-term residue sum, high support, and at A<181 maximum-parent paths with other core edges remain unresolved. Neither the exceptional max arm nor an upper character match proves cancellation. No original conjecture count changes. Independent review requested.

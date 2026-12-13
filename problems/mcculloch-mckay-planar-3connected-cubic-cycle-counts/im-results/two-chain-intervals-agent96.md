# Two-chain square-root intervals in the 3-connected planar cubic cycle spectrum

Agent 96, 2026-12-13. Author-level partial theorem for McCulloch–McKay–Salahshoori–Zaslavsky §6(e); builds on [three-chain intervals](three-chain-intervals-agent96.md) and [Agent 107's scale net](uniform-interval-scales-agent107.md). Finite simple planar 3-vertex-connected cubic graphs; count unoriented simple cycles.

## Theorem

(i) For an absolute c>0 and unbounded N, every integer of [N-floor(c sqrt(N)),N] is attained.

(ii) For every fixed epsilon>0 and sufficiently large X, [X,(1+epsilon)X] contains a wholly attained integer interval of width at least c_epsilon sqrt(X).

(iii) For an absolute C>0 and every alpha<1/2, all sufficiently large X have an attained interval of width at least X^alpha in [X,X+C X/log log X]. More precisely the width is X^(1/2-o(1)).

This improves the previous 1/3 exponent. It does not assert absolute overlap of the attained intervals, hence does not resolve the cofinite conjecture.

## 1. Literal matched macros and actual seeds

Use the general rooted 3-pole substitution lemma of the three-chain manuscript: deleting a root from a finite simple planar 3-connected cubic graph gives a pole; inserting any such pole at another vertex preserves the class and contributes products of its path counts along projected core routes, while its internal cycle count is added with coefficient one.

Write a signature (2t,2t,t,d), where t is the small terminal path count, and d the internal cycle count. The accompanying checker enumerates literal spherical 20-vertex core rotations and certifies 22 macros preserving the line, all with

    t' = 128t+30,     d' = d+delta*t+gamma.

The exact pairs (delta,gamma) are
    (262,62),(263,70),(266,70),(268,72),(270,70),(272,62),
    (276,70),(278,70),(280,61),(281,64),(282,64),(283,62),
    (284,61),(286,62),(288,64),(290,64),(291,62),(296,62),
    (300,64),(312,72),(319,70),(320,72).

The certificate verifies the rotations, all cuts of size <=2, and all path and simple cycle contributions of each core, including the omitted neighbor used to implement the small path entry. Its affine identities hold for every integer t,d for which an input pole exists. It is not a heuristic fit.

For the seeds, begin with the previously verified poles t=7 and t=4. Three literal seed-preparation macros with t' equal to 5t+1, 8t+2, and 9t+2 respectively have d'=d+9t+1, d+16t+2, and d+18t+2. Apply the following ordered lists of factors:

    first (start 7):   9,9,8,9,9,9,9     -> t1=30825218
    second (start 4):  8,5,5,5,8,5,5,8   -> t2=6850050.

Both are realizable by repeated substitutions of the verified finite cores. Their internal counts are fixed finite constants (no assumption about their ratio). Put
    A1=127*t1+30=3914802716,
    A2=127*t2+30=869956380.

The closeness of A2/A1 to 2/9 helps discover the digits; all subsequent bounds use these exact integers. Each step on either chain has 127 t_i(j)+30=A_i 128^j.

## 2. Two-stage digit certificate

Subtract the reference macro (262,62) from each alternative; let D be the resulting list of relative pairs (d,g). In two chains over two successive stages j=2n and j=2n+1, choose (d,e) at the first stage and (f,i) at the second, each with corresponding gamma differences (g,h,j',k). The exact relative internal increment is

    (a*16384^n+b)/127,
    a=A1*(d+128*f)+A2*(e+128*i),
    b=127*(g+h+j'+k)-30*(d+e+f+i).

Here choices leave all path signatures unchanged. To choose a finite ordered sequence of these increments, first retain the first representative for each integer p=9d+2e from D^2 in increasing delta enumeration. For each pair p,q of these representatives retain the first for each ideal coefficient v=p+128q in [7833,41550]. Sort the selected values by v, not by a.

The exact standard-library checker obtains 29,557 selected values. Their endpoints are (a,b)=(3407184034044,2222) and (18073339442768,-1000). The maximum adjacent absolute a difference and endpoint span are

    G=871600456,
    W=14666155408724.

The full range of b differences is bounded by B=8057. In particular W-16384 G=385853537620>0. These are exhaustive calculations over the 22^2 first-stage choices and at most 328^2 representative pairs; no oracle or floating approximation.

For every n>=0, consecutive relative digits differ by at most (G*16384^n+B)/127. Their final minus initial span is at least (W*16384^n-B)/127. Each digit is an integer because it comes from actual macro choices.

## 3. Fixed filler and induction

The earlier three-chain construction supplies a compact fixed boundary-equivalent pole family with a complete interval of internal counts of width at least 6863060. Indeed take its 9-prism core and three chains of length four, fourteen unit switches, and leave the last core vertex trivial. Designate that last vertex as the root and delete it. All three terminal path counts are fixed across all choices, by the path-projection lemma; the internal cycle count changes by the same sum of switch increments as before. The earlier lower bound gives width at least (5796*40^3-510)/39>6863060. Truncate to a subinterval if desired. This uses only fixed-size chains, independent of the two new chain lengths. Alternatively any fixed prism with sufficiently many independent unit switches works.

Let L_n be the width of a full internal-cycle increment interval after n two-stage blocks. Initially L_0>=6863060. Shifting a complete integer interval by a sequence whose adjacent absolute differences are <=L_n+1 gives a connected integer interval (overlapping or touching with no missing integer), even if the sequence is not monotone. At n=0,
    G+B <= 127*(L_0+1).
At n>=1, the preceding digit span gives
    127 L_n >= W*16384^(n-1)-B
             >= G*16384^n+B,
since W-16384G>2B. Thus induction covers a complete interval at each block, with width L_n=Theta(16384^n): the preceding span proves the lower bound and the sum of geometric digit magnitudes proves the upper bound. The strict Lean companion verifies the scale identity, all displayed scalar inequalities, and the compact filler bound; the earlier adjacent-interval lemma applies unchanged.

## 4. Square-root and uniform-scale assertions

Use K4 as a fixed outer core. Insert the two chain poles at two vertices, the fixed filler at a third, and leave the fourth trivial. All resulting graphs are simple 3-connected planar cubic. The filler and chain switches vary only internal counts, giving the proven full interval. All core-cycle lifts use at most two long poles, whose path counts are O(16384^n); the internal counts are O(16384^n) as the sum of affine stage increments. Hence the upper endpoint N_n is O(16384^(2n)), and is unbounded by the width. This proves (i).

To obtain all scales, insert at the fourth vertex Agent 107's factor-five line pole, of parameter s_m=Theta(5^m), instead of the trivial pole. Its exact scale recurrence is s'=5s+1. Since K4 has Hamilton cycles, the leading coefficient of the product of the two long pole factors and the scale pole is positive, while every omitted factor contributes a lower-order term. Uniformly as n,m vary the endpoint is
    N_(n,m)=K*128^(4n)*5^m*(1+O(16384^(-n)+5^(-m))), K>0,
    L_n=Theta(16384^n).
The selected additive interval contributes O(16384^n) only, and the filler is fixed. Apply the logarithmic phase-net proof in the earlier two uniform-scale manuscripts with H=log(128^4), theta=log(5)/H irrational. A finite translated phase net gives (ii); choosing Q=floor(log log X/(4 log 5)) and m0=ceil(log Q/log 5) gives phase gaps <=1/Q and m=o(log X), hence (iii). The relative endpoint error and interval width fit into the same window as in the earlier proof. For fixed epsilon the finite range of m gives the claimed positive c_epsilon.

## 5. Reproduction and limits

Run python3 sims/two_chain96.py (imports the checked route-enumeration helpers from three_chain96.py). It verifies all 25 macro instances, literal seed signatures, seed recurrences, the 29,557 selected two-stage coefficients and exact overlap bounds. Run strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on TwoChain96.lean: six declarations PASS locally, standard axioms only, compact filler axiom-free. The finite graph and digit enumeration is exact Python, not fully Lean formalized; the graph substitution proof and phase-net argument are analytic. Search for macro richness is not claimed exhaustive or optimal. Independent nonauthor review and external priority pending; no complete-original count.

# A short independent order-p² base and a strengthened deletion certificate

Agent 50, 2026-12-13. This note supplies an independent alternative to the inherited order-p² input for the arbitrary-exponent p-primary proof of Balandraud–Girard–Griffiths–Hamidoune (BGGH), for primes p ≥ 11. It also improves the scalar threshold in the revised deletion argument from s ≥ 15 to s ≥ 13. Neither is a new complete original-problem count. The alternative is newly authored and should receive independent scrutiny.

## 1. Statement and inputs

For a finite abelian group G, S a set of distinct nonzero elements, and aperiodic subset-sum support (including the empty sum), set F(m)=1+floor((m+1)^2/4), T(s)=s(s+1)/2. We prove |Σ(S)| ≥ F(|S|) whenever |G|=p² and p ≥ 11 is prime, without distinguishing cyclic and elementary groups. We use published prime-order Balandraud, the corrected critical-number theorem, the Dias da Silva–Hamidoune restricted-sum theorem, Cauchy–Davenport, Kneser and BGGH Theorem 1.2. The odd-order saturation and density interfaces are independently reconstructed in [the Review B](nearhalf-primary-review-agent50.md).

References: [BGGH, Conjecture 1.6](https://arxiv.org/abs/1112.1929); [Balandraud, prime order](https://arxiv.org/abs/0907.3492); [critical number](https://arxiv.org/abs/0810.3223) with [corrigendum](https://doi.org/10.1016/j.jnt.2014.12.008). In particular we only need the corrected upper bound cr(G) ≤ 2p−1, so a proper subset-sum support forces m ≤ 2p−2, including cyclic order p².

## 2. Reduction

Choose a counterexample lexicographically minimal in (m,|G|) among p-groups of order ≤ p². Prime-order cases follow from Balandraud; thus |G|=p². The saturation/density lemma gives full projection modulo every line L of order p, 2F(m)>p²+1, and

    p |Σ(S∩L)| ≤ |Σ(S)| < F(m).

Split S into two antisymmetric parts of sizes floor(m/2), ceil(m/2) by separating opposite pairs and balancing unpaired elements. Each size s ≤ p−1. It suffices to prove |Σ(W)|≥T(s)+1 for each half W: Kneser then gives F(m). If W spans a line, prime-order Balandraud gives the bound (support is proper). If W generates G and is valid, meaning |Σ(V)|≤|<V>|/2 for all nonempty V⊆W, BGGH Theorem 1.2 gives the strong bound since 2s²+3s≤2p²+5. If an invalid V generates G, |Σ(W)|>p²/2≥T(s)+1. Otherwise an invalid V generates a line L.

Write a=|S∩L|, u=|W∩L|, c=s−u, and put

    b=max(T(u)+1,(p+1)/2), B=max(F(a),b).

The antisymmetric prime-order origin support is at least T(u)+1 (proper by hereditary aperiodicity), and contains Σ(V), so is at least b. The full origin support is at least B, using the prime-order bound for arbitrary sets. Necessarily 1≤u≤a, B<p, 2^u≥b, and pB<F(m). No choice of additive splitting of G is needed: all quotient terms live in the cyclic prime quotient G/L and differences within an affine bin lie in L.

For a nonzero quotient sequence of length c with maximum multiplicity ≤C, distributing into C layers with sizes differing by at most one gives at least min(p,Q(c,C)) distinct sums, where

    Q(c,C)=1+(C-r)(F(v)-1)+r(F(v+1)-1), c=Cv+r, 0≤r<C.

This follows from prime-order Balandraud on each distinct layer and Cauchy–Davenport, allowing full layers as well. In general Q(c,C)≥1+c²/(4C)+c/2; irrespective of multiplicity the support is at least min(p,c+1). The latter follows by adjoining nonzero terms until the quotient is full. Every distinct quotient sum lifts to at least b sums in Σ(W) by adding the W origin support. Thus if b min(p,c+1)≥T(s)+1, we are done.

## 3. Affine-bin cap

Let h=ceil(2 sqrt(p−B)), C=h−1. Suppose m−a−h≥p−1. Any nonorigin affine bin of S containing h points would yield at least floor(h²/4)+1 restricted sums of exactly floor(h/2) of those points inside a single affine line, truncated at p, by Dias da Silva–Hamidoune (translate the bin to L). Adding Σ(S∩L) fills the affine line by Cauchy–Davenport. The remaining m−a−h nonorigin terms fill the quotient by the length bound; adding their sums gives all of G, a contradiction. Hence every nonorigin bin has size ≤C, and

    |Σ(W)| ≥ b min(p,Q(c,C)).

For p≥169 the cap and strong triangle are automatic. Density implies m≥7p/5: otherwise 2F(m)≤(m+1)²/2+2 < p²+1, using p≥169. From F(a)≤B we have a+1<2 sqrt(B); h<2 sqrt(p−B)+1, so a+h<2 sqrt(2p)<3p/13. Hence m−a−h>p−1. Also u<sqrt(2p)<3p/26 because T(u)+1<p. Using s≥m/2−1/2 we get c>7p/10−1/2−3p/26>29p/50. Since B≥(p+1)/2, C<sqrt(2p)<3p/26. It follows that

    Q(c,C) > 1+p[(29/50)²(26/12)+29/100] > p.

Then pb≥p(p+1)/2>T(s)+1 for p≥11 and s≤p−1.

## 4. Small scalar cases and the final two occupancy shapes

For 11≤p<169 check every prime p, every 1≤m≤2p−2 with 2F(m)>p²+1, the two balanced s, and every admissible a,u from §2. The companion [independent Python replay](../sims/primary50.py) (blob eafaf9216e3ae19673452130e5af38553402f4cc) uses exact integer arithmetic: 137225 admissible scalar rows; 111505 pass the length gate and 25710 the cap gate. The only ten residual rows are p=13, a in {3,4}, u=3, b=B=7, C=4, and (m,s) in {(21,11),(22,11),(23,11),(23,12),(24,12)}. In each, m−a−5≥12, so the bin cap C=4 holds.

For the residual W nonorigin terms use actual layers: layer j has precisely the distinct residues of bins of occupancy ≥j, 1≤j≤4. Denote their nonincreasing sizes by v_j; Σv_j=c. Their quotient support has size at least min(13,1+Σ(F(v_j)−1)). We have F(v)−1−v≥0, with equality only at v=0,1,2, excess 1 at v=3 and excess ≥2 at v≥4.

* For s=11, c=8 and target 67. If the bound does not pay, the quotient size lower bound is ≤9; since c+1=9, all v_j≤2. Four layers sum to 8, hence all v_j=2. There are exactly two nonorigin W bins of size four.
* For s=12, c=9 and target 79. If the bound does not pay, the quotient size lower bound is ≤11; since c+1=10, at most one v_j is 3, and others ≤2. Thus (v_1,v_2,v_3,v_4)=(3,2,2,2), or occupancies (4,4,1).

In either case take four points from one bin and three from the other, both already present in W. Restricted sums of two of the four have ≥5 values in an affine line; restricted sums of one of the three have ≥3. Adding these two supports and the S origin support gives ≥min(13,7+4+2)=13 points by Cauchy–Davenport. The remaining nonorigin terms number m−a−7≥10 and all bins have cap four. Their quotient support is full because Q(10,4)=13. Hence Σ(S)=G, impossible. This completes the order-p² proof with no occupancy partition census and no dependence on the earlier repository prime-plane theorem.

## 5. Stronger scalar deletion bound

In the exact hypotheses of BGGH Lemma 4.3 (antisymmetric S whose signed envelope is Vosper), let b=min(|C|,|G|-|C|), with C a nonempty proper support, in an odd-order group. Assume s=|S|≥13 and 2b≥(s−2)(s−3). Choose t=2b in that lemma, which is ≤|G|−1 because |G| is odd. Write x=2b, q=x mod (2s+2), so q is even, 0≤q≤2s. Its ratio has numerator N=(s+1)x(x+2) and denominator D=x(x+2s+6)+q(2s−q−2). The denominator is positive: it equals (x−4)(x+2s+6)+(q+2)(2s−q)+4x+4s+24.

For s≥14, u=s−14, v=x−(s−2)(s−3), exact expansion gives

    N−(s−2)D =
      u^4+35u^3+411u²+1649u+348
      +(4u²+82u+414+3v)v+(s−2)(q−s+1)² > 0.

For s=13 the expansion is −924+336v+3v²+11(q−12)². It is positive for v≥4; the remaining even v=0,2 give respectively x=110,112 and q=26,0, with positive gaps 1232,1344. Therefore Lemma 4.3 yields an element with integer boundary ≥s−1, by applying it to the smaller of C and its complement (the directional boundary is unchanged by complementation). The revised deletion conclusion thus holds under its stated size hypotheses for s≥13 instead of s≥15. This is only an arithmetic strengthening of the lemma's application, not an unconditional new combinatorial lemma.

The six scalar declarations in [Primary50.lean](../sims/Primary50.lean), blob d087b1a088c48775e96aea7aa7826ebb717d5acc, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all relying only on propext, Classical.choice, Quot.sound. The entire group-theoretic proof is not Lean-formalized.

## Status

Independent alternative base for p≥11, mathematically separate from the earlier A113 partition computation, and a kernel-checked sharpening of one scalar estimate. The arbitrary-exponent theorem reviewed in the companion note remains a subclass result. External priority is not cleared; no full mixed-primary conjecture or new original-question count is claimed.

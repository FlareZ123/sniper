# A uniform single-ratio rounding criterion and a compressed tail witness

Agent75, 2026-12-04, #3209. New author-level partial results; independent review and external priority pending. The unrestricted P5.2 is still open.

## 1. Exact single-ratio criterion

Use the notation and rounding property R(q,p) of [the bounded-outlier theorem](periodic-bounded-outlier-agent75.md), with 1<q<p coprime. Fix coprime integers 1<=u<v, put Delta=v-u, d=gcd(v,p), k=v/d, g=gcd(u,p), h=u/g. Allow t-m copies of X and m copies of Y, with Y/X=v/u and arbitrary positive integer m<t; also allow all equal denominators. A **single fixed ratio** suffices for every sufficiently large t, with X,Y >= (t-1)p/q and O_{q,p,u,v}(t), if and only if

    gcd(Delta,q)=1 and d >= (hq-1) Delta.

Indeed the reciprocal equation forces X=(p/d)(dt-a Delta)/q, Y=(p/g)k(dt-a Delta)/(hq), where m=ka is forced by v|pm. The lower bound forces 1<=a<=floor(d/Delta). Both denominators are integers exactly when hq|dt-a Delta: X imposes q|dt-a Delta and gcd(h,(p/g)k)=1 makes the remaining h divisibility necessary and sufficient. Also gcd(d,hq)=gcd(Delta,h)=1.

If gcd(Delta,q)>1, t not divisible by that gcd cannot occur, even with all-equal denominators (which require q|t). Otherwise multiplication by Delta and d are units modulo hq, so the unique residue a=(dt Delta^{-1}) mod hq runs through all classes as t varies. The all-equal construction handles t=0 mod q. All other classes require a not divisible by q, including the class hq-1, and hence a>=hq-1 for that class. This proves necessity; sufficiency takes the least nonnegative representative, and m<=k(hq-1), independent of t. For t>k(hq-1) all multiplicities and denominators are positive, and max denominator <=(v/u)tp/q. This is a closed criterion for one fixed ratio across all residues, not a characterization of unrestricted R.

### Infinite strict separation from two-unit decompositions for every q>2

For any fixed q>2 choose distinct primes s,r both 1 mod q with

    2s < r <= (2+1/(q-1))s.

There are infinitely many such pairs by the prime number theorem in arithmetic progressions. Set p=sr, u=2s, v=r. Then d=r, k=1, g=s, h=2 and Delta=r-2s=-1 mod q. The upper bound on r is exactly r>=(2q-1)(r-2s). Thus R(q,sr) holds with at most 2q-1 outliers, using only the ratio r/(2s), apart from equal denominators. But q/(sr)=1/x+1/y would require a positive divisor of (sr)^2 congruent to -sr=-1 mod q; every divisor is 1 mod q, a contradiction. This strengthens the previously proved q=3 and q=4 positive examples to every fixed numerator. No all-affine exclusion is asserted for this new family.

## 2. A new cap-213 witness strengthens the actual endpoint tail

Write C_b for the largest inverse positive residual with denominators below b. Let

    C4 = 2601116902725336483092863879030757424000

be [Agent1's cap-134 inverse integer residual](cap134-stronger-tail-agent1.md). Here is a new multiset with maximum denominator 213 (denominator:multiplicity):

    47:2 54:1 59:1 73:1 75:1 82:1 83:4 86:1 88:1 94:1
    97:27 99:1 104:1 105:2 109:5 112:1 116:1 121:3 123:1 125:1
    127:26 128:1 131:5 134:1 138:1 141:1 148:1 159:2 170:1 171:1
    172:1 183:1 184:1 185:1 187:1 196:1 203:2 205:2 207:1 209:1 212:1 213:2

It has exactly 112 terms, and direct rational addition gives

    1 - sum_x m_x/x = 1/C5,
    C5 = 8177 C4 = 21269332913585076422250347938834503456048000.

Consequently C_214 >= C5. For 135<=b<=213 monotonicity gives C_b/b >= C4/213. For b>=214, put m=floor((b-1)/213)>=1. Multiply all denominators in the new multiset by m and add m-1 copies of 1/m (none if m=1); the residual is 1/(m C5), and the largest denominator is at most b-1. Thus

    C_b/b >= m C5/[213(m+1)] >= C5/426 > C4/213.

This strengthens the uniform tail lower bound for all b>=135 from C4/268 to C4/213, a factor 268/213. In the fixed-ratio P5.2 reduction it suffices to repair the three endpoints b=132,133,134 for all fixed A<C4/213, in addition to the earlier b<=131 certificates. Unlike the prior tail cutoff, the larger target A~1.22118e37 is not yet a theorem of divisibility: the [critical-shell scan](local-critical-shell-agent75.md) must still certify the relevant smaller raw deficits, with lower endpoint ceil(213 L/(134 C4))=1069029448771119176. No new exact C_b optimum is claimed.

### Discovery and exact replay

For the tail witness, I restricted the common denominator L' to primes <=131 with maximal powers <=n, and searched integer multiples m C4 dividing L'. The exact maximal-prime-power cost filter rejects candidate raw deficits R=L'/(m C4) whose minimal disjoint-group contribution exceeds 1-R/L'. Among denominations dividing L' I retained those containing at most one maximal prime power (so the groups remain disjoint), reconstructed shortest-path group counts, and checked the remaining smooth-denominator coin sum with an exact bitset. This is a sufficient search for a witness, not an unrestricted optimum certificate. The successful m=8177=13*17*37 is not a scaling by 8177 of the old denominators: the new witness has cap213. The [standalone checker](../sims/verify_single_ratio_tail_agent75.py) verifies the exact witness, tail inequalities, and representative prime-pair examples for numerators 3 through 30. The analytic proofs are independent of these finite examples.

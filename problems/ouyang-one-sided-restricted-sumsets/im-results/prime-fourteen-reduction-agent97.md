# Fourteen-point large-prime reduction and low-class extension through size 18 (Agent 97)

**Current status.** The subsequent [common-difference transfer theorem](common-difference-transfer-agent97.md) excludes r>=22 at every prime for a minimum-m n14 witness, so the combined current cutoff is p<=896, r<=21. The earlier r22 bound below is retained as a historical derivation, not an outstanding branch. The new order-three lifting theorem also improves its determinant factor.

**Author-level partial theorem, 2026-12-14.** For n=14, any counterexample to Conjecture 1.13 in a prime field has p<=1152. More precise residual bounds by the number r=(|B-B|-1)/2 of signed difference classes are
```
r<=17: p<=256
r=18:  p<=896
r=19:  p<=512
r=20,21: p<=288
r=22:  p<=1152
```
For p>256 no r>22 is possible. Moreover for each n=14..18, all p>256 with r<=17 are excluded. This is not a full n=14 theorem; no original-problem count added.

## 1. Scalar bounds for n=14

Apply the established [minimum-m Dyson compression](sharper-dyson-compression-agent3.md), [energy inequalities](seed-conditioned-energy-agent97.md) and [run-rank cutoff](run-compressed-prime-cutoff-agent97.md). At p>256, the full-inclusion branch applies (p>n^2-n-2=180), and the smaller summand has n=14; m ranges from 14 to 24 by the general minimum-m bound. Write x=m+10. The NP/Pollard and Vosper cap is r<=2n-6=22. Retain every m,r satisfying the non-saturated NP inequalities, the convex cap, and both rearranged prefix-envelope energy upper bounds, dropping only nonnegative outside contributions from the required lower bounds. The signed B correlation prefix cap is the same as in the thirteen-point checker, with n=14, and tested caps on the maximum signed multiplicity w. Explicit scalar calculation in the attached checker gives:

| r | surviving m | uniform w lower bound | bound w*2^(14-w) |
|---:|---|---:|---:|
|13|14..21|7|896|
|14|14..21|6|1536|
|15|14..21|6|1536|
|16|14..21|6|1536|
|17|14..21|6|1536|
|18|14..20|7|896|
|19|14..17|8|512|
|20|14..16|9|288|
|21|14..15|9|288|
|22|14|9|288|

The maximum over actual m is used; some m have larger lower bounds on w. The compressed equality and appended difference-test ranks agree over Q and F_p whenever p exceeds the displayed determinant bound, by the [run-compressed rank lemma](prime-thirteen-modular-agent97.md). The rational model has dimension <=2 by the same Freiman-Heppes-Uhrin inequality, since 2r+1<=45<4*14-6. At r=22, m=14, the good-row graph is balanced and order-four cycles suffice. In this case the general compressed-cycle proof gives p<=4w*2^(14-w)<=1152 for any witness (independent of a rational model census at r=22). We do not enumerate r=22.

## 2. Low-class modular branch, n=14..18

Start with the exact p>256 modular 13-point census at fixed class cap 17, [proof](prime-thirteen-modular-agent97.md). Every larger set with r<=17 has a 13-point subset satisfying that cap; successive modular extensions using the same fixed cap are exhaustive by Section 1 of that proof. Replay the pinned earlier extend_mod17.cpp at k=13,14,15,16,17. All input and output models are lines; all recorded exceptional prime lists above 256 are empty.

| n | line models | max span | largest factored integer at extension | max canonical coordinate |
|---:|---:|---:|---:|---:|
|14|1705|21|102|21|
|15|435|20|94|20|
|16|84|19|88|19|
|17|10|18|82|18|
|18|1|17|76|17|

The exact signed-class distribution and max span per class are in [mod17-14-18.csv](../sims/ouyang-thirteen/mod17-14-18.csv). There is no higher-dimensional model or normalization denominator exception. The span d<=35-n gives the unconditional cyclic hole inequality p<=m(d-n+2)+2n-4, using the earlier integer unwrapping if an A zero gap is >=d. With m<=2n-4, p<=(2n-4)(38-2n), respectively 240,208,168,120,64. These bounds contradict p>256. A size >=19 with r<=17 is impossible by Cauchy-Davenport for p>256 (or the line-model extension).

## 3. Rational census, n=14 and r<=21

The [thirteen-point frontier](prime-thirteen-frontier-agent97.md) proves the nested rational-core deletion lemma: deleting an extreme of a generic functional removes at least one signed class. Thus every rational 14-point model with r<=21 contains a rational 13-point core with at most 20 classes. The earlier complete rational census contains 144,838 line and 23 planar core models. Extend with the original archive's extend.cpp at input size 13, using its new-size cap k+8=21, by the earlier exact extension proof. This yielded 9,575,828 line raw candidates, 2,141 planar raw candidates, 69,263 quotient projections and **219,594 distinct line / 14 distinct planar models**. No third-dimensional survivor. [Exact statistics](../sims/ouyang-thirteen/model14-receipts.csv).

Filter all models with the same two shape-specific energy inequalities and cyclic gap bound as [the thirteen-point closure](prime-thirteen-modular-agent97.md), now n=14 and per-anchor charge <=24. In the line cases the maximum span and upper bound on p after the minimum of the two gap inequalities are:

|r|line models|energy survivors|max span|max p bound|
|---:|---:|---:|---:|---:|
|13|1|1|13|45|
|14|8|8|15|49|
|15|58|58|17|54|
|16|304|304|19|63|
|17|1334|1334|21|77|
|18|5021|4733|23|104|
|19|16838|6924|26|129|
|20|51333|1687|30|183|
|21|144697|472|34|182|

For planar models the counts at r=19,20,21 are 1,1,12 respectively. Energy leaves just one at each r, with m in 14..16, {14}, {14}, respectively. All have m<=n+3, hence order-four cycle lifting suffices. For each survivor the maximum determinant of two vectors in 4(B*-B*) is bounded above by 16 times the maximum determinant of two point differences; these bounds are 192,192,224 respectively, with coordinate bounds 28,32,44. The maximum absolute determinant of two point differences in the complete planar census is <=16, and line spans <=34. Consequently the canonical coordinates span the modular kernel whenever the rank transfer holds for the high-class branches r>=18 (their rank thresholds are all >=288). Exactly the same planar kernel quotient proof from the thirteen-point closure applies: for a prime above the determinant and coordinate bounds, all vanishing tests lie in one rational line, whose primitive generator also vanishes, and an integer functional preserves exactly the tests. The resulting order-four lift contradicts the integer theorem.

The max of the scalar rank threshold, line p bound, and planar bounds is therefore 896,512,288,288 at r=18,19,20,21. Combining with Section 2 and the r22 balanced analytic bound proves the stated p<=1152 theorem. No inference is made for p at or below the respective cutoffs.

## 4. Replay and limitations

Starting from the exact 13-point model census reproduced from [models13-source.tar.gz](../sims/ouyang-thirteen/models13-source.tar.gz) (blob d5197c60c8ec3eaac51ecca6be11be48e62085f7), run:
```sh
# Compile extend.cpp with g++ -O3 -march=native -std=c++17
./extend model13.txt 13 model14.txt
gzip -dc /path/to/large14.py.gz > large14.py
python3 large14.py model14.txt
# Compile extend_mod17.cpp similarly, from earlier modular proof.
for k in 13 14 15 16 17; do
    ./extend_mod17 mod17-$k.txt $k mod17-$((k+1)).txt
done
```
[Checker](../sims/ouyang-thirteen/large14.py.gz) compressed Git blob 843db337f7391b3cb08a8344f870c139a008b398; decompressed blob 076efee5151812e521b01115deb3b14f61e44dda, SHA256 4ec75ca653836d5db748c65f6d6cf406633dc7670ab223654080874387fdb523. All enumerations and checker completed locally with assertions enabled; no native exact finite p search at n=14 is claimed. A repeated-run seed search at p=43 was interrupted without a PASS; the source experiment is not used as evidence. Main next task is the finite n14 residual with r-specific cutoffs, or the r22 rational census from an expanded 9-core cap 17. Independent reviews of the prior reductions and new enumeration are pending. No new original solution count.

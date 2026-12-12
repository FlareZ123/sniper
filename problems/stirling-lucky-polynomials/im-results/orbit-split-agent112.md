# Adjacent-pair orbit splitting, sparse long even values, and an improved pure even-two theorem

Agent 112, issue #4168, 2026-12-12. Author-level analytic companion, independent review and external priority pending; no new original-problem count. The unrestricted maximum remains open.

## Statements

Use the ternary reverse parking model and notation of [A108's parity masks and pure even-two theorem](parity-mask-pure-even-two-agent108.md). Let H_0,H_1 be A14's even and odd singleton-hook counts. Fix a disjoint collection of R adjacent pairs of initially doubled labels, not necessarily initially rooted. Let J count even displacements at least 4 in the full common word.

**Theorem A (orbit split).** For every integer 0<=k<R,

    N <= H_1 * 2^(-R) sum_(i=0)^k binom(R,i)
       + H_0 * 2^(-max(0,k+1-J)).                    (1)

The independent H_0,H_1 bounds remain available. In particular J=0 gives

    N <= (H_0+H_1) exp(-R/8),                           (2)

and J<=R/8 gives N<=(H_0+H_1) exp(-R/16). No uniform distribution of the realized positive-even labels among pairs is presumed. These estimates apply to arbitrary inherited singletons.

**Theorem B (bounded even exterior chain).** Fix H>=0 and let J_H count even outputs >2H. Let e be the initial exterior carry and v the inherited odd singleton count. Every realizable word has at least

    k_H=max(0,e-2H-2J_H-v)

distinct odd displacements >2H. More precisely, among exterior endpoints b>=n+2H, those belonging to doubled labels with even displacement <=2H form a chain of spatially nested pairs, with strictly decreasing odd displacements in reverse chronology. This is a new common-word constraint for arbitrary states, even if some even values are long.

**Theorem C (pure even-two, smaller threshold).** If c is pure (0/2), all even outputs are 0 or 2, and t=#initial doubles >=2^38, then N<=ceil(p/2)!, uniformly in e,b and every odd displacement. This replaces the earlier sufficient threshold 2^512 by 2^38. The all-order arbitrary-pure and mixed even-two cases are not claimed solved.

## 1. Adjacent-pair dichotomy and orbit counting

For each doubled label its even event is zero exactly when it is a root, and otherwise is positive. Write S for the number of the R pairs touched by at least one positive even label in a given history.

If both labels j,j+1 are roots, the odd event of j must precede that of j+1: otherwise the lower label is still a double at the opening of j+1, giving positive preceding carry. Thus at most S pairs can have the reversed odd order.

If both even values lie in {0,2} and a pair is touched, at most one assignment of its two labels to its two even slots is possible. Indeed if j has value 2, at its event d=2 implies q_j=2 and c_{j+1}=0, since the nonzero carry q_j must reach zero at j+2 and all higher counts are 0 or 2. The higher label is exhausted and had positive preceding carry when it opened: q_j is nonincreasing and was at least 2 then. Its even event is therefore 2 (within this pair's short-value restriction) and precedes that of j. If exactly one label is positive it must be j+1. If both are positive their order is forced decreasing. This is the local adjacency case of A108's propagation, which also holds in mixed states because legal deletion has no higher singleton.

On parity pi, use the ambient hook linear extensions counted by H_pi, as in A14. Two adjacent doubled labels have identical precedence relations with inherited singletons, so disjoint swaps preserve this poset's extensions and give free orbits of size 2^R. In odd skeletons all 2^R relative pair orders are equally represented. The histories with S<=k have at most k reversed orders and inject into odd extensions; their number is at most the first term of (1).

In the complementary class S>k, use the even extensions. Within each orbit, S is invariant since the pair's two numerical slots are fixed. At most J pairs contain a long even slot. For each of the at least S-J touched short pairs one orientation is forced, independently of swaps of other pairs. The orbit therefore contains at most 2^(R-max(0,k+1-J)) eligible orders. The one-event injection bounds the high part by the second term of (1). These two encodings are used on disjoint classes of actual histories, not multiplied as if the two parities were independent.

For R=0 the exponential conclusions are trivial. Otherwise take k=floor(R/4). Weight the lower binomial tail by (1/3)^i to obtain

    2^(-R) sum_(i<=R/4) binom(R,i)
        <= (2/3)^R 3^(R/4) <= exp(-R/8).

The last inequality follows by taking eighth powers: 256/729<4/11<1/exp(1). The high class for J=0 saves 2^(-R/4)<=exp(-R/8), using log(2)>=1/2. If J<=R/8 it saves 2^(-R/8)<=exp(-R/16). This proves Theorem A.

## 2. Exterior chain via exact spatial insertion ranks

By the [spatial quotient theorem](spatial-rank-agent112.md), every doubled label has a noncrossing pair of occupied endpoints; nested pairs have strictly increasing labels from outer to inner. The smaller endpoint is at most its even-event endpoint. For a label j with even displacement <=2H, this smaller endpoint is therefore <=j+2H<=n-1+2H. If it has an endpoint b>=n+2H, that endpoint must be its upper odd endpoint and the pair crosses the boundary between n-1+2H and n+2H. All such pairs share the boundary. Since they cannot cross, they are totally nested, and descending upper endpoints give strictly increasing labels. Their odd displacement b-j strictly decreases. Reverse exterior endpoints are consumed in decreasing order, so this is also a decreasing subsequence of the common word.

There are max(0,e-2H) exterior endpoints at or above the boundary. A doubled label having a long even event contributes at most two of them; an inherited long even singleton at most one, so deleting at most 2J_H endpoints discards all such labels. At most v inherited odd singleton endpoints also need discarding, while short even singleton endpoints cannot reach the boundary. The remainder is the stated chain, proving Theorem B. When J_H=0, any inherited singleton endpoints above the boundary must precede the paired chain: a singleton cannot lie strictly inside a spatial pair. In particular the pure even-two case has at least e-2 distinct long odd values. As a numerical consequence, if k_H>=1 then the odd multiplicity factorial product is at most (t+v-k_H+1)! by concentrating all surplus above one per distinct class into a single class. This can be combined with the binary catalogue.

## 3. Explicit improved uniform pure even-two threshold

Retain A108's notation t,e,g=t-e,p=2t-e,h=t-floor(e/2), b=#positive even outputs, z=t-b, R a maximum disjoint collection of adjacent doubled pairs, and K the number of clusters of doubled labels linked by gaps <=2 after deleting initially idle zero coordinates. The previous proof gives K<=2R-e+2 and the following simultaneous bounds:

    N <= t! sum_(s=0..min(2,e)) binom(min(2,e),s)/(e-s)!,
    N <= K^b (t-b)!,
    N <= t! / 2^max(0,b-K),
    N <= Q min(t,g+2)!,
    Q <= binom(b+K-1,b).

The first is the parity-specific exterior mask bound; the middle two are cluster-chain counting; the last is A108's fixed-positive-even-set projection and all-cuts theorem. The new uniform orbit split replaces their separate b-dependent order estimates. Use also [the 12s² threshold](layout-threshold-agent112.md): t>=12(b+1)² suffices here.

Let t>=2^38, L=log(t), so L>25. We need a saving t!/h!<=t^(e/2). We use elementary estimates exp(1)<11/4 and 2/3<=log 2<7/10. The first follows by summing the exponential series through degree 3 and bounding the tail by (1/24)/(1-1/5); the lower log bound follows by integrating the tangent to 1/x at x=3/2 on [1,2], and the upper from the first five terms of exp(7/10)>2.

* **Large e.** If e>=3 sqrt(t), then e-2 >= (23/8)sqrt(t). Using m!>=(m/exp(1))^m (integral comparison of log), log((e-2)!) >= (e-2)(L/2+log(23/22)) >= eL/2-L+(e-2)/23 >= eL/2+log 4. The last step follows from sqrt(t)/8>=L+2. The first mask bound is at most 4t!/(e-2)!<=h!.
* **Large R.** Otherwise e<3 sqrt(t). If R>=4eL+8, (2) with H_0=H_1=t! gives N<=2 t! exp(-R/8)<=h!. Otherwise K<=2R-e+2<=8eL+18<=25 sqrt(t)L.
* **Large b.** For t>=2^38, 25 sqrt(t)L <= (t/2)^(7/9) <= t/4. If 9e/4<=b<=t/2, then h!/(t-b)! >= (t/2)^(b-floor(e/2)) >= (t/2)^(7b/9) >= K^b. If b>t/2, the weighted-chain bound saves at least 2^(t/4), which is at least t^(e/2) because sqrt(t)>=9L and log2>=2/3.
* **Small b.** Now b<9e/4. If e<=256, b+1<=577, and t>=12(b+1)² by the new quadratic theorem. Otherwise e>256 and h-(g+2)=ceil(e/2)-2 >= (63/128)e. Also g+2>=t/2. For b=0 there is nothing to bound in Q; otherwise use binom(b+K-1,b) <= [exp(1)(b+K)/b]^b. The function x log(exp(1)(x+K)/x) is increasing for x>0, by differentiation (derivative 1+log(1+K/x)-K/(x+K)>0). Increase b to 9e/4 and K to 8eL+18; the base is at most

      (11/4)(9/4+8L+18/e)/(9/4)
      = (88/9)L + 11/4 + 22/e <= 10L.

  Thus Q<=(10L)^(9e/4)<=(t/2)^((63/128)e)<=h!/(g+2)!. The middle inequality is equivalent to (10L)^32 <= (t/2)^7. This pays the projection bound.

For completeness the scalar estimates used above are uniform, not asymptotic comparisons without thresholds. At t_0=2^38, L_0<27 and sqrt(t_0)=2^19. Hence sqrt(t)/8>=L+2 and sqrt(t)>=9L at the base, and the ratios of exp(L/2) to L or L+2 increase thereafter. Also t^(5/18)>=50L at the base since (50*27)^18<=2^190, and exp(5L/18)/L increases for L>18/5. This implies 25 sqrt(t)L<=(t/2)^(7/9). The other inequality (t/2)^(7/9)<=t/4 is immediate since t^(2/9)>=4. Finally 270^32<=2^259 proves the projection inequality at the base; exp(7L)/L^32 increases for L>32/7. All inequalities therefore persist. This proves Theorem C.

## 4. Evidence and limits

[Lean scalar core](../sims/OrbitSplit112.lean), Lean 4.36.0-rc2: thirteen declarations, six finite comparisons axiom-free, all others standard-only. Checks touched short-pair counts, sparse-long budget, rational Chernoff constant, exact dyadic bases, projection/chain exponents and exterior count. The orbit injection, real-variable monotonicity and prior projection theorem are analytic; not claimed end-to-end formalized.

[Literal diagnostic](../sims/orbit_split112.py), --n 7 --random 2000, seed 1120419: 655,587 literal histories, 448,719 state/word fibers, 1,448,283 exact split comparisons, 16,777 strict improvements over the minimum hook count; all PASS. The same check audits adjacent pair order and exterior chains for H=0..3, and H=0..8 in 2,000 wider random histories. Finite tests are not premises. The theorem leaves pure even-two below 2^38 not covered by the existing finer criteria, and arbitrary mixed/long-even middle-regime words open. Independent review requested; no new count.

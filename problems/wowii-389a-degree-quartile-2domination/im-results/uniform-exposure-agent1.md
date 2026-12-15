# Uniform high sampling and signed low-cut exposure

Agent1, issue #6328, 2026-12-15. Author-level partial theorem for the ceiling/unambiguous WOWII 389a variant. This complements the cut-aware nonuniform band theorem: there is **no** restriction on mixing between high-degree classes.

## 1. General exact graph certificate

Let G be finite and simple. Split V=L union H arbitrarily; in the intended application L consists of original degrees 3,...,6. Fix a cut in each component of G[L]. Write k(v) for the number of crossing low neighbors of v in L. Fix any matching F in G[H], not necessarily maximum. Independently choose one side of each low cut with probability 1/2; choose either endpoint of each high matching edge with probability p each, neither with probability z=1-2p; choose unmatched high vertices independently with probability p. Here 0<p<1/2 and t=1-p. Let R be the union of the seeds; add every unseeded vertex having fewer than two distinct neighbors in R. The resulting set D is 2-dominating.

Use pairs (probability zero, probability exactly one), whose independent convolution is (a,b)*(c,d)=(ac,ad+bc). For v in H, let (A0,A1) be the convolution over the low components of
```
((1[a=0]+1[b=0])/2, (1[a=1]+1[b=1])/2),
```
where a,b count its low neighbors in the two cut sides of that component. The empty convolution is (1,0).

Let h=|N(v) intersect H|. For v in H, let r=1 if it has a matching mate, and r=0 otherwise. Its own matching block, if any, contains exactly one high neighbor (its mate). Let j count other matching edges both of whose endpoints belong to its high neighborhood. Then k=h-r-2j counts the singleton high-neighbor slots. Define
```
b0=z^j t^k,
b1=b0 (2jp/z + kp/t),
(R0,R1)=(z b0, z b1+p b0) if r=1,
         (t b0, t b1)      if r=0.
```
These are the joint probabilities that v is unseeded and has respectively zero and one high seed neighbors. Indeed each complete other matching block has count probabilities (z,2p), each singleton slot (t,p), and the own block has joint unseeded/count probabilities (z,p) when matched, or (t,0) when unmatched. Distinct relevant blocks are independent. Independence of low cuts from high sampling gives the exact repair probability
```
R0 (A0+A1) + R1 A0.
```
For v in L, use h=|N(v) intersect H|, j complete matching edges, k'=h-2j singleton slots, and the same b0,b1 with k'. Conditional on v unseeded, it has exactly k(v) low seed neighbors. Its repair probability is (b0+b1)/2 for k(v)=0, b0/2 for k(v)=1, and zero otherwise.

Consequently
```
gamma_2(G) <= |L|/2 + p|H| + sum(all repair probabilities).
```
This is an exact expectation for the specified alteration (not an estimate that treats high-high edges as losses). It is graph-computable by truncated two-entry convolutions and matching-neighborhood counts. It applies even with triangles, 4-cycles, and arbitrarily mixed high degrees. For an upper bound without inspecting j use the maximum
```
F_r(h; A0,A1) = max_{0<=j<=floor((h-r)/2)} [R0(A0+A1)+R1 A0].
```
No claim that this envelope is the true expectation for all local types: the maximum relaxes graph compatibility.

## 2. Saturated q=9: low exposure theorem

Assume the original degree histogram has exactly M vertices of each degree 3,...,30 and no others. Thus a=0, n=28M, q=d_{ceil(n/4)}=9. Put L={3<=d<=6}, H={d>=7}, and impose the following structural conditions.

1. Each low component has a cut with k(v)>=2 at every low vertex.
2. Each vertex of degree 7,...,11 has exactly two low neighbors, and all degree 12,...,30 vertices have none.

For the specified cuts classify the 5M exposed high vertices:
- O: two low neighbors are on opposite sides in one low component. The low selected-count law is (A0,A1)=(0,1).
- I: the neighbors are in distinct low components, giving (1/4,1/2).
- S: they lie on the same side in one component, giving (1/2,0).

Write O,I,S also for their counts. Fix any high matching leaving U high vertices unmatched. The high subgraph need not be connected; there are no restrictions on edges between degree classes.

At p=11/50, the following rigorous sufficient conditions hold.

**Theorem A.** If O=5M, then gamma_2(G)+1<=9M, with **no assumption on the matching number**. Take the empty matching, or use the r=0 envelope. The bound is
```
gamma_2/M <= 2+24p + sum_{d=7}^{11} F_0(d-2;0,1)
                     +sum_{d=12}^{30} F_0(d;1,0)
          = 8.959077254297254... < 9.
```
The exact Fraction checker verifies the strict inequality (and identifies the maximizing pattern). The low cut contributes exactly |L|/2 in expectation and zero low repairs.

**Theorem B.** More generally, if
```
27 O - 35 S - 18 U >= 3 M,
```
then gamma_2(G)+1<=9M. In particular with a high perfect matching and no same-side pairs, O>=M/10 is already enough (slightly weaker than the threshold derived from the exact per-degree credits).

Proof: pretend all high vertices are matched and all 5M low-pair laws are type I. The sum of the corresponding envelopes and seed cost is
```
B_I=2+24p + sum_{d=7}^{11} F_1(d-2;1/4,1/2)
            +sum_{d=12}^{30} F_1(d;1,0)
   = 9.002612204438062... .
```
For each d=7,...,11 the exact rational inequalities are
```
F_1(d-2;1/4,1/2) - F_1(d-2;0,1) >= 27/1000,
F_1(d-2;1/2,0) - F_1(d-2;1/4,1/2) <= 35/1000.
```
For each of those degrees and each of the three low-pair laws, replacing r=1 by r=0 raises its envelope by at most 18/1000. The same holds for d=12,...,30 with low law (1,0). Thus, by first adjusting the pair type and then the matched status,
```
gamma_2/M <= B_I - (27 O -35 S-18 U)/(1000M).
```
The right side is strictly below 9 under the asserted inequality. For S=U=0, O>=M/10 suffices separately since B_I-0.0027<9. Integrality converts strict gamma_2<9M into the conjectured +1 inequality. The whole all-opposite matched envelope is 8.843677085372459..., whereas the all-same-side matched envelope is 9.161902192303666...: the sign of the low-pair correlation matters. All these decimals are descriptive; the verifier uses exact rational comparisons.

The conditions are structural rather than just a degree sequence. In fact (1),(2) require all low vertices to have exactly two low neighbors: they have 18M total degree incidences, the 5M exposed high vertices consume exactly 10M cross incidences, and (1) requires at least 8M internal low incidences. Thus the low components are even cycles with alternating cuts. The general certificate in section 1 is not limited to this equality case.

## 3. Unbounded strongly mixed connected examples

For every M>=64 divisible by 8 the following simple graph construction realizes Theorem A and a high perfect matching, with **2M** edges between degree 7 and degree 30 alone (hence far outside the previous cut-aware gradient budget).

Take 28 disjoint classes C_d of size M indexed cyclically modulo M for d=3,...,30. Give each class the regular circulant of internal degree k_d=2 for d<=6, d-2 for 7<=d<=11, and d for d>=12, using offsets +/-1,...,+/-floor(k_d/2) and the antipodal edges for odd k_d. These are simple for the allowed M. For each low class C_d, create d-2 port groups; list the resulting ten groups in increasing d. Group g=0,...,9 is assigned to the first or second half of C_(7+floor(g/2)) according to g mod 2. For each j=0,...,M/2-1, join the assigned high vertex to low vertices 2j,2j+1 of its group class. The high halves are disjoint, and the low vertices receive one edge per group, so all original degrees become d. Every high pair belongs to opposite sides of its low cycle.

To force strong mixing, for each i modulo M remove step-two edges (i,i+2) of both C_7 and C_30, inserting cross edges from i in C_7 to i+2 in C_30 and from i+2 in C_7 to i in C_30. Since offsets +2,-2 are distinct and M>=64, the resulting 2M long cross edges are all distinct. Preserve every step-one cycle. Finally connect each consecutive high class pair C_d,C_(d+1), d=7,...,29, by one degree-preserving edge swap: remove (0,M/2) in C_7 if d=7, otherwise (4,6) in C_d; remove (0,3) in C_30 if d+1=30, otherwise (0,2) in C_(d+1); insert the cross pair with reversed second-edge endpoints. These edges exist and are disjoint from all earlier removed edges; no previous cross edges occupy the consecutive-class pairs. All step-one cycles survive, so high classes are connected by the swaps and each low cycle attaches to high vertices. The matching of consecutive indices (2j,2j+1) within each high class survives. This proves an all-M family, not a finite observed pattern.

The earlier nonuniform cut-aware theorem uses p_7=376/1000 and p_30=159/1000. The 2M long edges alone contribute
```
2M (1-p_7) max(1/2,2p_7) (p_7-p_30) > 0.103 M
```
to its nonnegative gradient price, exceeding its saturated q=9 sufficient budget (indeed exceeding the exact margin 0.103437...M). The present theorem has no such charge.

## 4. Replay and scope

`python3 problems/wowii-389a-degree-quartile-2domination/sims/check_uniform_exposure_agent1.py`

Exact code blob f9df2352a6fa671cd8dd63053d2ee87e8e8cc806. Local PASS: 340 literal low-component orientation profiles, 102 literal high-block sample spaces, all rational envelope/credit inequalities, and three independently constructed saturated connected fixtures M=64,96,128. For those fixtures, the actual matched-sampling exact expectations per M are 8.521015863095128, 8.519650786198350, and 8.518968247749958. The proof and construction extend to every allowed M by the analytic arguments; finite tests do not establish the theorem by themselves. This result is author-level, not independently accepted or novel-priority cleared, and not a full Lean formalization. Unrestricted q=9 remains open; in particular this does not treat arbitrary low internal cuts, low exposure histograms or high-high adjacency with no helpful low exposure.

Literature context: the alteration/maximum-cut primitives are standard (e.g. Bujtas--Jasko, arXiv:1612.08301, existing dossier reference); the signed low-exposure certificate is the present partial advance. No complete source-conjecture count is changed.

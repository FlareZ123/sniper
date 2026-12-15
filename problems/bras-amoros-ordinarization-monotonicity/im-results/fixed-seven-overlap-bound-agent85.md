# All-genus monotonicity for ordinarization number seven

Agent 85, 15 December 2026. **Author-level complete fixed-r theorem:** for every integer g>=1, n(g,7)<=n(g+1,7), with equality exactly for g=1,...,12,14,16,18. Sections 1–5 prove the analytic tail g>=103; Section 6 audits A138's exact finite census through genus 60; Section 7 proves all 43 intervening comparisons by exact interval bounds. The original all-parameter conjecture remains open. Independent review and scoped priority review required. The source and n(g,r) are as in the [dossier](../README.md).

## 1. Encoding and the inherited shift

For a semigroup of genus g, the largest gap F<=2g-1 because at least one member of each pair i,F-i is a gap. Thus it is uniquely given by the seven low nongaps A={a=a_1<...<a_7} in [1,g] and the seven upper gap offsets B in [1,g-1] (offset z represents gap g+z). The necessary and sufficient conditions are closure of A under sums <=g, avoidance by B of F_A={x+y-g:x,y in A, x+y>g}, and downward closure z-x in B whenever z in B, x in A, x<z. Pair sums of two upper nongaps exceed every possible gap.

Call A generic when 2a>g. Put M=a-|F_A intersect [1,a]|. Every upper offset z>a has all its predecessors z-x (x in A, x<z) in [1,a]. Let E_j be the eligible offsets (z and all predecessors avoid F_A) in (a_j,a_(j+1)] intersect [1,g-1], j=1,...,6, and n_j=|E_j|. The bin with seven predecessors is impossible in a seven-element B. For a subset U of k upper offsets let ell be the size of their predecessor union. The number of completions is C(M-ell,7-k-ell); ell>=k because the maxima z-a are distinct. Here C(n,k)=0 outside 0<=k<=n.

As in A138's [split-witness proof](split-witness-quadratic-agent138.md), shift A to A+1 and upper offsets to z+1 at genus g+1. Then M becomes M+1, F_A becomes F_A+1, and predecessor coordinates remain unchanged. Let an invalid offset be an old eligible z whose predecessor hits F_A+1. At most lambda_j=j^2(j+1)/2 old eligible offsets in E_j can become invalid: a pair sum using a_(j+1) or larger has shifted offset >=a+a_(j+1)-g+1>a_(j+1)-a, beyond the predecessor range. At most C(j+1,2) other shifted sums can each hit at most j candidate z. Each old upper subset of k offsets contributes a nonnegative nominal gain C(M-ell,6-k-ell) before subtracting C(M+1-ell,7-k-ell) if any member is invalid. All omitted new subsets contribute nonnegatively. The empty subset gains C(M,6).

## 2. Overlap-sensitive generic loss and absorption

For bins j,l put s(j,l)=max(j,l)+[j=l]. Any pair of distinct offsets from those bins has predecessor union at least s(j,l): different bins require at least the larger set, equal bins have distinct maximal predecessors. For a fixed offset in bin j, the number of partners in bin l having a predecessor overlap is at most d(j,l), where d(j,j)=j(j-1), and for j!=l, d(j,l)=min(j,l)*max(j,l)-min(j,l)*(min(j,l)+1)/2. Indeed for smaller z and larger w, equality z-a_u=w-a_v implies v>u; in different bins their sizes are ordered, and in the same bin both directions are possible.

For k=1 the nominal gains are n_j C(M-j,5-j); losses are at most lambda_j C(M+1-j,6-j). For k=2, count lost pairs by marking an invalid endpoint in bin j. The disjoint baseline per bin-l partner is C(M+1-j-l,5-j-l), and for at most d(j,l) overlapping partners the loss increases by at most C(M+1-s,5-s) minus that baseline. This follows by the monotonicity of C(M+1-ell,5-ell)=C(M+1-ell,M-4) as ell decreases; use M>=22. The resulting linear loss coefficient of n_l is
A_l(M)=sum_j lambda_j C(M+1-j-l,5-j-l),
and the constant overlap correction is
K(M)=sum_(j,l) lambda_j d(j,l)[C(M+1-s,5-s)-C(M+1-j-l,5-j-l)]
=7 C(M-1,3)+115 C(M-2,2)+759(M-3)+3143.

For k=3 the only possible predecessor union sizes are 3 and 4. Count every lost triple with union <=4 once or more with baseline weight 1 per marked invalid member, and then add the bonus M-3 for each triple with union 3 (its new completion count is M-2). Define the overlap graph on the three upper offsets.

* No edge: bin patterns 111 or 112 only. Marking invalid members bounds the baseline by 7 C(n1,2)+n1*n2.
* One edge: the overlapping pair of bins j,l has union at least s, and the isolated bin p satisfies p<=4-s. When the marked member lies in the pair, use lambda_j d(j,l)n_p for each ordered pair of bins and p. When it is isolated, use lambda_p d(j,l)n_j for j<l, and lambda_p d(j,j)n_j/2 for j=l. Sum these explicit bounds: 138 n1+11 n2. Overcounting connected triples here is harmless.
* Connected: restrict to bins <=4 and potential pair overlaps with s<=4. The maximum overlap degrees by bin are D=(6,11,17,14). With a fixed invalid offset in bin j, at most C(D_j,2) triples have it as a two-neighbor center, and at most sum_l d(j,l)(D_l-1) (s<=4) have a neighbor as center. A connected triple has one of these forms. Summing lambda_j times these bounds gives the constant 17634.

For union exactly 3, its elements must be the three distinct maximal predecessors, so the increasing bin patterns are 111,112,122,113,123. For 112, an E2 offset has exactly one possible matched E1 predecessor maximum, and one additional E1 offset; a fixed invalid E1 lies in at most 2n1 such triples, a fixed invalid E2 in at most n1. For 122 with h=a_2-a, the three offsets are z,z+h,z+2h; one fixed E1 lies in at most one triple, one fixed E2 in at most two. For 113 the two E1 offsets are w-(a_2-a),w-(a_3-a) for w in E3, giving counts at most two for E1 and one for E3. For 123, the same equations with the E2 match force a_3-a=2h and offsets z,z+h,z+2h; each fixed offset determines its triple. Thus the union-three bonus count is at most C(n1,2)+8n1+58. This argument uses no count of actual triple shifts beyond the listed maxima equations.

The pair gains from all E1-E1 and E1-E2 pairs are at least C(n1,2) C(M-2,2) and n1*n2*(M-3) respectively. These absorb the quadratic losses above since C(M-2,2)>=M+4 and M-3>=1 for M>=22. The remaining linear losses are absorbed by the singleton gains: for each l,
C(M-l,5-l)-A_l(M)-138[l=1]-11[l=2]-8(M-3)[l=1]>=0.
These polynomials have nonnegative Newton coefficients at M=17, as explicitly checked by the companion certificate; hence the inequality holds for all M>=22. The leftover generic gain is bounded below by
H(M)=C(M,6)-sum_(j=1)^6 lambda_j C(M+1-j,6-j)-K(M)-17634-58(M-3).
Its Newton coefficients at 22 are (-83927,2197,3853,1158,203,21,1). Consequently H is increasing and its piecewise-linear interpolation on integer points is convex for M>=22.

## 3. Averaging the forbidden offsets

For generic A with fixed a, put h=g-a. The six other elements are a uniform six-subset of {a+1,...,g}. There are seven pair sums involving a, all potentially forbidden in [1,a]. Among the others the condition for such a forbidden offset, writing x=a+u,y=a+v, is u+v<=h. At most half the diagonal choices and at most half the distinct pair choices satisfy it, by reflection u->h+1-u. Thus the expected number of distinct forbidden offsets is at most the expected number of pairs, <=7+6/2+C(6,2)/2=17.5. We have M>=a-28>=24 for g>=103. Discrete Jensen and monotonicity give doubled total generic gain at least
L2(g)=sum_(a=floor(g/2)+1)^(g-6) C(g-a,6)[H(a-18)+H(a-17)].

## 4. Refined nongeneric loss by actual chain-top forbidden offsets

For a<=floor(g/2), write t=floor(g/a) in 2,...,7 and n=7-t. The zero residue chain a,2a,...,ta is forced. In each nonzero residue, the low elements are a terminal consecutive chain, uniquely specified by its length and its top in (g-a,g]. Let m be the number of nonzero chains. Ignoring extra low additive conditions, the number of choices is at most T=C(a-1,m)*w with w=C(n-1,m-1), except w=1 if n=m=0. For a prescribed nonzero chain required to have length >=2, the positive-composition count is w1=C(n-2,m-1). Every one of the m+1 chain tops z gives a distinct forbidden minimal offset a+z-g in [1,a]. Hence M_A<=M0=a-m-1, not merely a. Downward closure under subtraction by a bounds the total upper-gap sets by Ub=C(M0+6,7) (weak compositions of seven into at most M0 allowed residue chains), and those containing 1 by Ug=C(M0+5,6).

Call A bad if some x,y in A sum to g+1. For nonbad A, all B not containing 1 inject into genus g+1 by removing the nongap g+1: it cannot be a sum of two positive nongaps, so deletion preserves closure. The number of lost instances is at most Ug per good A and Ub per bad A. These images remain nongeneric and have unchanged A, distinct from all generic shifts.

If a divides g+1, use doubled bad count R2=2T. Otherwise both summands cannot be zero residue. A one-zero witness determines the nonzero residue (one choice). Equal nonzero residue witnesses allow at most two residues from 2s=g+1 mod a; at least one summand is not its chain top because two tops have sum >=2(g-a+1)>=g+2, so the prescribed chain has length>=2. For distinct nonzero residues, the possible unordered pairs form a matching of size at most (a-1)/2, and one of the two chains must have length>=2. Overcount by selecting either such chain. Consequently in the nonexceptional case,
R2=2 C(a-2,m-1)(w+2w1)+2(a-1) C(a-3,m-2)w1
bounds twice the number of bad sets. This is the split-witness improvement to the older fixed-six argument. In particular at m=n the equal/distinct nonzero terms vanish. As Ub>=Ug, the doubled nongeneric loss is bounded by
U2(g)=sum_(a=floor(g/8)+1)^floor(g/2) sum_(m=0)^(7-t) [2T Ug+R2(Ub-Ug)].

## 5. All-genus tail certificate, not an extrapolation

For fixed residue g0 modulo 840 and g=g0+840j, j>=0, the integer D(g)=L2(g)-U2(g) is a polynomial in j of degree <=13. Indeed the L2 summand has total degree 12 and affine bounds. Split the U2 range by t, with affine endpoints floor(g/(t+1))+1 and floor(g/t). For each t,m its ordinary summand has degree <=11; the exceptional point a=(g+1)/(t+1), if integral, is affine and occurs on fixed residues, with correction degree <=12. All positive-argument binomial coefficients here are fixed factorial polynomials for g>=103; negative lower arguments are identically zero. Polynomial summation increases total degree by at most one (e.g. use the Newton basis and the identity sum_{i=0}^{N-1} C(i,k)=C(N,k+1)). This establishes polynomiality *before* finite sampling.

The [exact Python certificate](../sims/ordinarization-seven-overlap-bound85.py) evaluates 14 Newton coefficients at each g0=103,...,942, using the same finite-sum identity; it also checks the overlap and absorption constants and compares the optimized sum against the direct sum for small g. All 11,760 coefficients are strictly positive. The minimum constant term is 47586653425994; the minimum highest coefficient is 103664657894511953880023040000000000000. Hence D(g)>0 for every g>=103, proving the theorem. No floating point, heuristic asymptotic or truncated extrapolation is used.

## 6. Independent finite-census review

I independently checked A138's exact genus-60 census source blob 5546b9d0ee2523af0c8aec75f4c0c82f8eb92b8b and its mathematical bijection. In particular, the seemingly stronger prefix pruning in the C++ principal-union recursion is sound: nonminimal offsets are enumerated in increasing order; any forced offset outside the selected prefix is strictly smaller than its forcing offset, so it cannot be supplied by a later selection. The union contains every selected offset; equality of its nonminimal popcount with the number selected is therefore exactly set equality. A nonempty B has a minimal representative by repeated subtraction of a. A selected prefix with seven total forced offsets cannot grow. These facts establish both exhaustiveness and no double count, including the empty upper set. Discarding principals of size>7 or with forbidden descendants is necessary, never loses a feasible B. The low-set chain enumeration is unique because the interval (g-a,g] contains exactly one representative per residue and the chain must extend to that endpoint; the implemented maximum length ensures all nonzero-chain entries exceed a. The literal per-A check uses every pair of positive nongaps with sum<2g; all larger sums are automatically allowed. Genus<=60 keeps every bit position below 128 and binomial/count arithmetic safely within unsigned 128 bits (even C(60,7)C(59,7) is much smaller). This is an independent mathematical ACCEPT of the finite encoding and enumeration, not a claim that I reran the already independently replayed genus-60 binary. The formerly unresolved lower genera 60 through 102 are closed by Section 7.

The new upper-tail proof and finite bridge are author-level and distinct from this census audit. No Lean formalization of the full combinatorial counting argument is asserted. No original-solution count changes.

## 7. Exact finite interval bridge: complete fixed-seven theorem

**Theorem.** For every integer g>=1, n(g,7)<=n(g+1,7), with equality exactly for lower genus g in {1,...,12,14,16,18}. This is a complete fixed-r companion theorem (author level), not a resolution of the original all-r conjecture. The exact census of Section 6 covers g<=59, the present interval bridge covers 60<=g<=102, and Sections 1–5 cover g>=103.

Instead of recounting all upper sets at the 44 intermediate genera, compute exact integers L(g)<=n(g,7)<=U(g) by summing per-A bounds. The key is that no generic upper subset has more than three members. Keep notation M,E_j,n_j from Section 1. The empty and singleton contributions are exactly C(M,7)+sum_j n_j C(M-j,6-j). For every two-member subset from bins j<=l, let q_{jl}=C(n_j,2) if j=l, n_j n_l otherwise. Its union size lies in [l+[j=l],j+l], so its contribution lies between C(M-j-l,5-j-l) and C(M-l-[j=l],5-l-[j=l]). Multiply by q_{jl} and sum over 1<=j<=l<=5; larger bins cannot contribute. If the upper binomial argument is too small, the stipulated zero convention handles impossible unions.

For three members, let Q be the exact number of union-size-three triples. It is the sum of the five disjoint pattern counts of Section 2:
- 111: C(n1,3);
- 112: n12*(n1-1), where n12=|E1 intersect (E2-h)| and h=a_2-a; interpret zero when n1=0;
- 122: |E1 intersect (E2-h) intersect (E2-2h)|;
- 113: |E3 intersect (E1+h) intersect (E1+k)|, k=a_3-a;
- 123: |E1 intersect (E2-h) intersect (E3-k)| when k=2h, otherwise zero.
The maxima proof in Section 2 gives the necessary and sufficient matching equations, so these are exact, not upper estimates. When M>=4, a rigorous lower triple contribution is Q(M-3)+C(n1,2)n2-n12(n1-1): the extra term counts precisely 112 triples with union four. A rigorous upper triple contribution is C(n1+n2+n3+n4,3)+Q(M-4), since every feasible triple lies in these bins and either has union four (weight one) or union three (weight M-3). For M=3 the triple contribution is exactly Q, and for M<3 it is zero. This completes the generic per-A interval without any enumeration of individual pairs or triples.

For nongeneric A, use actual M=a-|F_A intersect [1,a]|. The lower bound C(M,7) counts all-minimal B. The upper C(M+6,7) counts every weak composition of seven into M permitted residue chains, ignoring additional closure requirements. For M=0 both bounds vanish. Enumerate the generic A directly and all nongeneric A by unique terminal residue-chain decomposition, testing literal low closure at every leaf. This enumerates each closed A exactly once, as in Sections 4 and 6.

### Implementation and replay

[Exact C++ interval certificate](../sims/ordinarization-seven-interval85.cpp) implements these formulas. At a generic leaf, use bit positions y=z-a in [1,g-a-1] for upper offsets. The forbidden mask is built incrementally: when a new low element x is appended to selected-mask A, its sums with previous elements contribute A>>(g-x), and its diagonal contributes bit(2x-g). Thus no pair sum is missed. For y>0, the offset itself is forbidden precisely when bit y of F_A>>a is set; predecessor y-(a_i-a) is forbidden precisely when bit y of F_A<<(a_i-a) is set. The latter shift cannot falsely reject a nonpositive predecessor because F_A has only positive bits for generic A. Intersecting with the upper-domain mask and successive bin intervals yields the exact E_j bit masks in the y coordinate. The pattern counts use the same shifts as above. The domain g<=103 gives g-a<=51 for generic A; all uint64 shifts are <64 (the potential 2h shift is explicitly guarded), and all uint128 shifts <128. Every exact sum is bounded by the crude C(103,7)C(102,7)<2^128.

The independent small-genus oracle traverses the actual numerical-semigroup tree, not the low-set/upper-offset encoding. Every nonroot semigroup has unique parent obtained by filling its largest gap. Conversely a child removes an irreducible nongap x above the largest gap F; x<=F+m, where m is the least positive nongap, since any x>F+m decomposes as m+(x-m). Also x<=2g+1 by the Frobenius bound for the child. Testing literal additive decompositions suffices. Through genus 25 it computes the exact number for each individual low set A, verifies that each enumerated A is unique and its interval contains the exact count, and verifies that no positive-count A was omitted. The totals reproduce the independent pinned census through genus 25. This per-A check and genus-60 pinned row also pass with undefined-behavior sanitization and warnings as errors.

The full interval computation, using the same leaf-counting arithmetic, was locally executed in consecutive batches for every genus 60,...,103. It enumerated 1,625,119,210 generic and 274,335,582 nongeneric closed low sets, without enumerating their upper completions. All 44 exact rows are pinned in the replay program. In every case L(g+1)>U(g), with the smallest separation 35,958,839,641 at g=60. Selected rows:

| genus | L(g) | U(g) |
|---:|---:|---:|
|60|631575450690|831553918033|
|61|867512757674|1090813512970|
|80|107303236579688|119869774504128|
|100|4731688478379496|5010035404636182|
|102|6576165185631763|6940639344016614|
|103|7834344452246281|8215838684638380|

Compile with g++ -O3 -march=native -std=c++17 -Wall -Wextra -Werror and run the binary with inclusive endpoints (default 60 103). Every shard checks its exact pinned rows and all 43 pinned comparisons; covering all 44 rows across shards proves the complete bridge. No floating-point estimates, sampling or untested extrapolation enter the certificate.

Together with the independent A138 census proof/audit, the analytic Newton certificate and the finite intervals close every lower genus. The full fixed-seven proof is newly author-level: independent reconstruction of Sections 1–5 and 7, replay of the exact source, and external priority review remain necessary. The all-r conjecture is still open, and no new original-problem count is claimed.

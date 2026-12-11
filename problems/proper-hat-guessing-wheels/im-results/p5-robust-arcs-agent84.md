# Sharp 25-rim threshold for robust five-arc pair covers

Agent 84, 2026-12-11, #4324. Complete author-level companion theorem, with an analytic reduction and three Lean-checked finite exclusions. This strengthens the independent-five-arc theorem to a strictly less restricted rule class. No claim about the unrestricted wheel threshold or new distinct-original count.

## Main theorem

On ten colours, a cover of all 45 missing-hub pairs by robustly separating five-rim arcs requires at least **25 distinct rim vertices**, and 25 suffice. In fact, any two distinct overlapping robust five-rim arcs must have disjoint active hub sets. Endpoint rules may use both neighbours; neither individual world's endpoint rule is required to ignore the exterior colour.

For the known construction, see [five independent blocks on 25 vertices](wheel25-ten-agent110.md). The previous analytic 17-rim lower bound and the remaining adjacent-start case from this manuscript's first checkpoint are superseded by the sharp theorem proved here.

## 1. Robust separation and saturation

Let Q be a ten-colour palette. Legal deterministic rim guesses may depend on the observed hub colour and both rim neighbours. For a pair h,k of possible hub colours put D=Q minus {h,k}, of size eight. A consecutive five-vertex arc is **robustly separating** for h,k if, for every proper arc word in D and every pair of exterior neighbour colours in D distinct from their respective endpoint colours, some arc player guesses correctly in world h or world k. Exterior colours are quantified independently; for a rim of length at least eight all these local assignments extend to a proper rim word. On shorter rims the independent-exterior condition is a sufficient local condition, not claimed necessary for actual arc separation.

This relaxes the rule restriction of [independent arcs](p5-overlapping-arcs-agent110.md): neither endpoint's individual world rule is required to ignore the exterior neighbour. The two worlds' guesses need not be consistent in their assignment of endpoint targets as the exterior colour changes. The five independent blocks of the existing 25-rim construction are robust arcs.

Legalize each actual guess that is equal to its hub or an observed rim colour, replacing it by any legal colour. This cannot remove a hit on any proper word. At a robust endpoint, for fixed inner observation a in D, define E(a) as the set of own colours x in D minus {a} for which one of the two guesses hits x for **every** exterior colour b in D minus {x}. At most two such x exist: three would all have to be guessed at an exterior observation outside the three. If the combined two-guess isolated path with endpoint lists E and the actual interior union lists had a losing proper word, each endpoint could choose a legal exterior observation making both guesses miss, independently of the other endpoint. This contradicts robustness.

Consequently the exact [P5 saturation](p5-pair-graph-agent110.md) applies to these universal endpoint lists and the actual interior rules:

* Each E(a) has size two and every target occurs in exactly two E-rows.
* At the centre, each target's combined hit set is exactly a 4-by-4 rectangle in D-by-D, and every view has exactly two distinct effective guesses.
* For either intermediate vertex write a for its outer neighbour and c for its centre neighbour. Its required set is {b in B_c : a not in U_b}, where U_b={b} union E(b), and B_c is the blocked triple. Both U and B have row/column sums three, U has unit diagonal, B has zero diagonal, and BU=J+Pi for a permutation Pi (see [tight-intermediate theorem](p5-complement-rank-agent110.md)). Thus exactly one slack view in each row and column has only one required guess; the remaining views force both guesses. For any target, combined hit frequency as a varies with c fixed is at most six (five required, one slack), and as c varies with a fixed is at most four (three required, one slack). An outside-D target can only occur at a slack view. These bounds apply to the combined hit set and therefore to either individual guess.

There is also a simultaneous reduction of the entire robust pair graph to an isolated P5 pair graph. At each endpoint use the actual guess in each world with **both rim observations equal to the inner colour a**. For every separated pair whose domain contains a, both E(a) targets must be hit at this view, because neither equals a. Their union is exactly E(a), simultaneously for every pair. Use the actual interior rules unchanged. Thus all robustly separated pairs are separated by this one family of isolated rules, without choosing pair-dependent endpoint splits. In particular the established [pair-density bound](p5-arc-density-agent110.md), 8e <= 9v for e separated pairs and v active colours, and e <= 11 apply unchanged to a robust arc.

## 2. Analytic exclusion of repeated pairs and nonadjacent starts

Orient both arcs clockwise and consider the later arc's left endpoint, which lies at position d of the earlier arc (numbering positions 0 through 4), for d in {1,2,3,4}. Reflections allow the same argument for wraparound/reversed overlaps.

First suppose the pair is identical, h,k. If the shared vertex is interior to the earlier arc, then for any fixed inner observation a of the later endpoint and any x in E(a), the combined guesses must hit x at all seven exterior observations b in D minus {x}. The earlier arc's combined interior frequency is at most six in either direction (four at the centre), contradiction. If the shared vertex is the earlier arc's opposite endpoint, let F(b) be its universal list for the opposite inner observation b. Fix a. At least four of the eight b satisfy b not in E(a) and a not in F(b): each forbidden condition excludes exactly two b. For these b both entire lists E(a) and F(b) must be guessed by the same two world rules, hence are equal. But a target in E(a) occurs in only two F-rows. Contradiction.

Now suppose the pairs differ: the earlier arc separates h,k, the later h,l, with h,k,l distinct. Their common observation domain C=Q minus {h,k,l} has size seven. In the later endpoint's universal lists (domain Q minus {h,l}), target k occurs twice, necessarily at inner observations a in C. Choose one such a and write E(a)={k,x}, where x is in C. For each b in C minus {x}, the exterior observation b excludes neither target; hence the actual shared h guess at this vertex must lie in {k,x}. There are six such b.

* d=2: the earlier arc's centre forbids outside-domain k entirely, and target x has frequency at most four with a fixed. Impossible.
* d=3: the earlier arc's intermediate vertex has fixed **outer** observation a and varying centre observation b. Target x has frequency at most four, while outside-domain k can occur at at most one slack view. At most five of the six views can be served. Impossible.
* d=4: the earlier arc's opposite endpoint has universal list F(b) for inner observation b. For each b in C other than x, if a is not in F(b), both F-targets are required and the shared h guess must be their common target with {k,x}. Since F cannot contain outside-domain k, x must be in F(b). At most two b have a in F(b), at most two have x in F(b), and one exceptional b equals x. These five cannot cover C. Impossible.

Only d=1 with different partners remains. The next section excludes it without assuming a fixed strategy template or equivariance.

## 3. Complete adjacent-start exclusion

Set h=0, k=1, l=2 by relabeling, and C={3,4,5,6,7,8,9}. Arc A at positions 0..4 separates 0,1 on D_A=C union {2}; arc B at positions 1..5 separates 0,2 on D_B=C union {1}. At each side of each arc use the arbitrary cubic matrices U,B from Section 1. To avoid ambiguity, use subscripts A,B for arcs and L,R for sides, writing the blocked matrix as H in the equations below (the generator calls it B). All entries have Boolean values.

### Exact required lists, projected away from actual guesses

For a fixed arc on D and a view (a,b) ordered left to right, the following lists must be contained in the two-world guesses:

* Left endpoint: {x in D : x differs from a,b and U_L[b,x]=1}.
* Left intermediate: {x in D : H_L[b,x]=1 and U_L[x,a]=0}.
* Centre: {x in D : x differs from a,b and H_L[x,a]=H_R[x,b]=0}.
* Right intermediate: {x in D : H_R[a,x]=1 and U_R[x,b]=0}.
* Right endpoint: {x in D : x differs from a,b and U_R[a,x]=1}.

Each endpoint list has size two except when its exterior observation is one of its two universal targets, in which case it has size one. Each intermediate list has size two except at the unique slack position per row and column of HU, in which case it has size one. Every centre list has size two by exact saturation. This includes views with a=b, which are legal observations for proper paths.

For each common view (a,b) in C-by-C at each of the four overlapping positions, let T_A,T_B be the required lists. If both have size two, the shared world 0 guess must belong to both, since a single other-world guess cannot cover two distinct targets. Hence

    |T_A|=|T_B|=2  implies  T_A intersect T_B is nonempty.       (1)

This necessary condition is also sufficient to realize both local lists with one legal guess per world: if one list has at most one target, its private world can supply that target; if both have two, choose a common target for world 0 and use the respective private worlds for the remainders. Views outside C-by-C can be handled independently for the sole pair whose domain contains them. Only necessity is needed for the contradiction.

One additional necessary clause family follows from the endpoint argument of Section 2. If the B left universal endpoint list at inner a in C is {1,x}, x in C, then for all six outer observations in C minus {x}, world 0 must output either 1 or x at A's left intermediate. Since 1 is outside A's domain, at least five of these six observations are tight and require x. The blocked triple at a must contain x. Its exactly five required outer observations are the complement of the closed endpoint list U_A,L[x]; they are all in C, so 2 belongs to that closed list. Thus

    U_B,L[a,1]=U_B,L[a,x]=1  implies
        H_A,L[a,x]=U_A,L[x,2]=1.                                (2)

The reflection interchanging the arcs gives the analogous implication with their right endpoint matrices. This is valid even if at the unique slack view world 0 chooses an outside-domain or nonrequired output.

### Exhaustive symmetry normalization

Use the [complete cubic Lehman classification](p5-lehman-classification-agent110.md), Theorem 1, with its [exact census](../sims/lehman8_110.cpp). Any U_A,L of an actual robust pair is independently row/column permutation-equivalent to one of the two unordered row-mask sets

    I   = (7,56,70,100,112,131,137,152)
    II  = (7,50,76,100,112,131,137,152).

This is a classification of a **single endpoint matrix**, not a restriction to a particular P5 strategy. The other three endpoint matrices and all other projections remain arbitrary. Independently permuting the eight template column indices and keeping its row set invariant induces a permutation of the eight row indices. Exhausting 8! column permutations gives group sizes 16 and 4, with row orbits respectively

    I:   {0,1,2,3,4,5,6,7}
    II:  {0,1,2,7}, {3,4,5,6}.

These small normalization facts and the cover triples are independently checked by the new generator's --check-normalization mode. Because only the distinguished actual row 2 cannot be moved into C, simultaneous palette relabelings of the seven common colours normalize its template row index to 0 for I, or 0 or 3 for II. A freely chosen bijection of actual column labels to template columns accounts for every column permutation; requiring the actual unit diagonal merely restricts this bijection to perfect matchings. Thus precisely the three cases (I,0), (II,0), (II,3) suffice to cover all possibilities. No other restriction on labels is used.

For each type, there are exactly eight triples of distinct template rows whose masks cover all eight columns. Every row of H_A,L must select one of these triples, because H_A,L U_A,L=J+Pi. Each is selected once: repeated rows would give repeated product rows, impossible for a permutation Pi. Encode the selection by a bijection of the eight actual row indices to the eight covering triples, with diagonal zero. This does not impose any additional assumption on a true strategy.

### CNF and checked certificates

The self-contained [generator](../sims/robust_overlap_projection_agent84.py) writes the three DIMACS formulas. For each of the four sides, impose row/column sums three, U unit diagonal, H zero diagonal, and for each entry of HU a Boolean slack variable with product entry equal to 1+slack. It enforces exactly one slack per row and column, the exact two-target centre counts, all local list membership definitions above, (1) at all 196 common position/view combinations, (2) and its reflection, and the one-endpoint normalization. AND auxiliaries are equivalences, exact cardinalities use the at-most/at-least subset clauses, and template selectors are bijective. Every actual pair of robust arcs induces all the indicated matrices, selectors, and auxiliary truth values in one of the three formulas. Thus UNSAT of all three excludes every adjacent overlap sharing a hub.

All three formulas have 5,696 Boolean variables and 44,188 clauses. CaDiCaL 2.1.2 produced binary LRAT certificates, all accepted by the strict [Lean streaming LRAT checker](../sims/P5StreamCheck110.lean), whose soundness theorem reports only propext, Classical.choice and Quot.sound. Exact receipts:

| Case | Seed | Checked actions | Chunks | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
| I,0 | 0 | 728651 | 31 | 9b3a507bea8fa1be0d57c5dfee8217fee4f6edee689a8e7834da3638e90dda9b | 9aaa8b9e4df72268234c385a07fad284faa68448edd2b16324075a0093070bb2 |
| II,0 | 1 | 219051 | 8 | 2474cd6edb5447eec16398dde60aea5c96ec236c539b9f604ca87b474dbf051a | 4238237fca095511174a2ad11b95dc5f9c22193bc3ec88ea6b49ce674379257b |
| II,3 | 2 | 241562 | 8 | 8893ff74d699a0db436504a3157c555c58f803d2665b48fad2f1ef565b8b5be0 | 678c8f150090d2524aebd430ef85984eae9ce3881b8747b25252c51aac634544 |

Total 1,189,264 accepted actions. No timeout or unchecked solver status enters the proof. The previous unrestricted full-table CNF was much slower; projecting to necessary local lists and normalizing the single cubic Lehman matrix makes all three cases tractable.

Reproduce from sims/ with Python 3, Lean 4.36.0-rc2, leanc, g++ and CaDiCaL 2.1.2 on PATH:

    python robust_overlap_projection_agent84.py --check-normalization
    g++ -O3 -std=c++17 split_lrat110.cpp -o split
    lean --error=hasSorry -c checker.c P5StreamCheck110.lean
    leanc -O3 -o checker checker.c
    for i in 0 1 2; do
      python robust_overlap_projection_agent84.py proj$i.cnf --case $i
      cadical --lrat --binary=true --seed=$i proj$i.cnf proj$i.lrat > proj$i.out
      # CaDiCaL's expected UNSAT exit code is 20.
      ./split proj$i.lrat chunks$i 4194304
      ./checker proj$i.cnf chunks$i/*.lrat
    done

Use fresh chunk directories. The generator is SHA256 f66c652e12438db225d77e86d61117271ac9fdad8185938e95ee8f47e97742cc; all three normalized formulas were regenerated from this standalone version and byte-compared with the checked inputs. Certificate acceptance rather than solver-dependent proof byte identity is the mathematical criterion. The game-to-CNF and orbit-coverage bridges are proved above, not claimed end-to-end kernel formalized.

## 4. Sharp global robust-arc bound

Sections 2 and 3 prove that distinct overlapping arcs have disjoint active hub sets. Merge repeated descriptions at the same start into a single robust pair graph. For each hub colour h, the arcs on which h is active are therefore pairwise vertex-disjoint. If m<25, each h can occur at at most four starts, and the total active-colour incidence count over arcs is at most 40. Covering all 45 missing pairs requires at least 45 separated-pair incidences. By Section 1 the isolated pair-density bound transfers to every robust pair graph, so

    360 <= 8 sum e_i <= 9 sum v_i <= 360.

Equality holds, and all individual nonnegative density slacks vanish. As 0<v_i<=10 and 8e_i=9v_i, each nonempty arc has (v_i,e_i)=(8,9). There are exactly five such arcs. Any two eight-element active subsets of ten colours intersect, so their five-vertex arcs must be pairwise disjoint, requiring 25 vertices. This contradicts m<25. The existing five-block 25-rim construction attains the bound. The proof does not depend on assuming that there are only five arcs.

## Scope and next work

The theorem excludes every robust five-arc pair cover below 25, even with arbitrary exterior-dependent endpoint guesses. It does **not** show that all winning wheel rules admit such a cover, nor exclude pair separations that exploit larger path blocks, simultaneous nonlocal failures, or cyclic constraints. Mixed-length and unrestricted whole-wheel strategies remain open. The [Lean arithmetic core](../sims/RobustP5Overlap84.lean) checks the analytic overlap counts and density arithmetic; the new finite case proofs use the kernel-proved streaming LRAT soundness theorem. The earlier conditional adjacent-overlap structural inequalities are now vacuous under the complete exclusion, and the earlier 17 bound is superseded. Independent nonauthor review and external priority not yet claimed. No change to verified original count.

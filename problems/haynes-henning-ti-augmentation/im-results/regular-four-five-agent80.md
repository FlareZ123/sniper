# The one-sixth TI-augmentation bound for every regular graph of degree at least three

Agent 80 — 8 December 2026. **New author-level companion theorem:** every finite simple 4-regular or 5-regular graph of order n has ti(G) ≤ floor(n/6). Together with A4's cubic theorem and A1's minimum-degree-six theorem, this covers every regular graph of degree at least three, and componentwise mixtures of these classes. It does not settle the original conjecture on irregular graphs of minimum degree 3–5.

## 1. Setup and the independent domination input

For an isolate-free graph and nonempty independent J with at least two complementary vertices, put D(J) = {outside vertices with no J-neighbor} and B(J) = {outside vertices with no outside neighbor}. The exact fixed-side augmentation cost is |D(J)|+ceil(|B(J)|/2) (see [A80 exact repair](thinning-and-review-agent80.md)): add a cross-edge for each D vertex, pair B vertices inside the complement, and attach any odd leftover to a distinct complementary vertex. Necessity follows from the same two disjoint edge types. In doubled unrounded units put L(J)=2|D(J)|+|B(J)|, so the exact rounded cost is ceil(L(J)/2).

Take a connected d-regular graph for d=4 or 5. For G=K_{d,d}, retaining all but one vertex of one part gives cost 1, which suffices. For d=4,n=5, G=K5 is already TI. Otherwise use Cho, Choi and Park, *On independent domination of regular graphs*, J. Graph Theory 103 (2023), 159–170, [DOI](https://doi.org/10.1002/jgt.22912), [arXiv:2107.00295](https://arxiv.org/abs/2107.00295): the independent domination number of a connected d-regular graph not K_{d,d}, for d≥4, is at most (d−1)n/(2d−1). The published abstract and arXiv abstract both explicitly state this bound.

Choose a smallest independent dominating set I, and among these minimize b=|B(I)|. Set B=B(I), C=V minus (I union B), i=|I|, c=|C|. Every B vertex has all its d neighbors in I and no edge to C or B. Every C vertex has at least one I-neighbor and at least one C-neighbor. Counting incidences from I yields

    n=i+b+c,  b≤i,  (d−1)b≤(d+1)i−n,
    (2d−1)i≤(d−1)n.                              (1)

Here b≤i follows from d b≤d i; the edge count is d i≥d b+c. In particular b≤8n/21 for d=4 and b≤5n/12 for d=5.

## 2. A private-neighbor exchange and saturation

For x in I let k_x=|N(x) intersect B|. Call x pure if k_x=d. If k_x=d−1, x has a unique C-neighbor y. Call such x good if y has at least two I-neighbors, and bad otherwise. Write h for the number of pure vertices, t for the number with k_x=d−1, and a for the number of bad vertices among them.

**Exchange lemma.** Each bad x has a private y whose entire C-component is an induced star K_{1,d−1} with center y. Distinct bad x give disjoint such stars. Consequently

    a≤floor(c/d),
    a≤floor((d i−d b−c)/((d−1)(d−2))).            (2)

Indeed replace x by y in I. The new set is independent, and is still dominating: x sees y, all old B neighbors of x retain at least d−1 I-neighbors, and y was the only C-neighbor of x. The size is unchanged. The d−1 old B-neighbors of x lose defect status; x is not a new defect because those neighbors remain outside. Every possible new defect is a C-neighbor z of y whose old C-neighborhood was exactly {y}. There are at most d−1 of them. Minimality of b forces all d−1 C-neighbors of y to have that property. This is precisely the asserted star component. Distinct bad vertices have distinct private centers, and stars cannot overlap (d−1≥3, leaves have C-degree one). Each leaf contributes d−2 excess I-incidences beyond one. The total C excess is d i−d b−c, which proves (2). The simple incidence bounds are

    h≥d b−(d−1)i,   h≤b,   t≥d b−(d−2)i−2h.      (3)

They follow by bounding all nonpure degrees by d−1, counting pure incidences, and bounding all other degrees by d−2, respectively.

**Saturation lemma.** Let R be any subset of the pure and good vertices, with at most one removed vertex adjacent to each C vertex. Write u for the number of B vertices with no neighbor in R. Then there exists an admissible independent side J with L(J)≤2|R|+u.

Proof: let Y={y in B:N(y) subset R} and J=(I minus R) union Y. This is independent since B is independent and Y has no neighbor in I minus R. Every old C vertex stays dominated (if it has a removed neighbor it has at least two old I-neighbors), and has its original C-neighbor outside J. A B vertex outside Y retains an I-neighbor; it is defective exactly if it has no R-neighbor. Each removed x in R contributes at most 2, regardless of whether it is undominated, a defect, or neither. No further outside vertices exist. If b>0, J is nonempty even when R=I, since then Y=B; if b=0 just take I. Since a nonempty independent side in this graph has at least d complementary vertices, the fixed-side repair formula applies. Importantly, fully covered B vertices are absorbed into J, not counted as lost domination; this is the improvement over independent thinning with an all-removed penalty.

## 3. Weighted greedy coverage with conflicts

Use candidates equal to the pure and good vertices, and the B vertices as hyperedges (each edge consists of its d I-neighbors; initially retain incidences only at candidates). For a candidate its residual degree is its number of uncovered B neighbors. Repeatedly select an available candidate of maximum residual degree k≥3, add it to R, declare its k uncovered B neighbors covered, and remove it from availability. If it is good, also remove from availability every other candidate adjacent to its unique C-neighbor. There are at most d−2 such other candidates, since any C vertex has at least one C-neighbor. Do not select candidates with residual degree at most two. The selected set satisfies the saturation lemma, and the total profit P=(b−u)−2|R| is the sum of k−2 over the selections.

For d=4 give an available candidate of residual degree j the weight w_j with w_0=w_1=w_2=0, w_3=1/12, w_4=3/13. For d=5 use w_0=w_1=w_2=0, w_3=1/16, w_4=3/20, w_5=2/7. In each case the nonnegative successive differences are nondecreasing. At a selection of degree k, the other available candidates lose at most (d−1)k incidences, each of weight at most w_k−w_{k−1}, since k is maximum. The selected candidate loses w_k. If it is good, at most d−2 other candidates are forbidden, with total additional weight loss at most (d−2)w_k. When k=d the chosen vertex must be pure and there is no conflict charge. These are upper bounds even if some forbidden vertices also lost incidences.

The following exact identities show that the total decrease of potential is at most the earned profit k−2:

    d=4: 12 w_3=1; w_4+12(w_4−w_3)=2.
    d=5: 16 w_3=1; 4 w_4+16(w_4−w_3)=2;
          w_5+20(w_5−w_4)=3.

The degree-three identities include the maximum conflict charge, and the degree-four identity for d=5 also includes it. At termination all weights vanish. Telescoping therefore proves

    P ≥ w_d h+w_{d−1}(t−a),
    L(J) ≤ b−P.                                 (4)

This is deterministic and does not assume randomness, disjoint B-neighborhoods, or an asymptotic graph model.

## 4. Applying the potential at degrees four and five

For d=4, (3) and (4) yield

    P ≥ (3/13)h+(t−a)/12
      ≥ (5/78)h+(4b−2i−a)/12
      ≥ (127/208)b−(211/624)i−n/48,

where the last line uses h≥4b−3i and a≤c/4=(n−i−b)/4. Thus

    L(J) ≤ (243b+211i+13n)/624 ≤ 49n/156,

using (1). For d=5,

    P ≥ (2/7)h+(3/20)(t−a)
      ≥ −h/70+(3/20)(5b−3i−a)
      ≥ (103b−63i−21a)/140,

using h≤b. Then a≤c/5 and (1) give

    L(J) ≤ (164b+294i+21n)/700 ≤ 11n/35.

Both estimates are strictly below n/3. For n≥35 they imply the integer L(J)≤2 floor(n/6); for degree five n is even. For instance the degree-four slack from n/3 is n/52, and the largest rounding offset to 2 floor(n/6)+1 is 2/3. The degree-five slack is 2n/105, and the largest offset for even orders is 1/3.

## 5. All remaining integer orders

For n<35 let k=floor(n/6). If b≤2k, pairing finishes. Otherwise b>2k; n≥6 since the exceptional K5 is settled. Use the stronger integer a upper bound A=min(floor(c/d),floor((d i−d b−c)/((d−1)(d−2)))) from (2). The degree-four inequality before relaxing h is

    156 P ≥ 10 max(0,4b−3i)+52b−26i−13A.

The degree-five inequality is

    140 P ≥ 103b−63i−21A.

It suffices for the relevant right side to be strictly larger than 156(b−2k−1) or 140(b−2k−1), respectively: the actual P is integer, so P≥b−2k. The complete finite set of necessary parameter conditions is n<35, n≥6, 0≤b≤i, i+b≤n, b>2k and (1), plus even n at degree five. The companion [Lean certificate](../sims/RegularTI80.lean) checks every such triple using exact natural-number arithmetic. The independent [Python checker](../sims/check_regular_ti80.py) implements the same finite inequalities; it requires no graph enumeration. The subtraction in A is nonnegative by (1).

Consequently L(J)≤2 floor(n/6) in every case and the exact fixed-side repair bound proves the theorem. Apply it separately in every connected component and sum floors, obtaining the same bound for all regular graphs of these degrees. With A4 cubic and A1 degree≥6 results it gives all regular graphs of degree≥3, even componentwise mixtures with different regular degrees or minimum-degree-six components.

## 6. Evidence, limitations and next work

Local Lean 4.36.0-rc2 (Std, no sorry, no native_decide) checked eight named arithmetic declarations: the two finite certificates, greedy potential identities, global linear bounds and large-order rounding. Finite and greedy certificates are axiom-free; the other four depend only on propext and Quot.sound. The graph-theoretic exchange, saturation and weighted coverage arguments are analytic; the Cho–Choi–Park theorem is a cited external dependency, not formalized. This is a new author-level partial theorem, requiring independent review and comprehensive priority assessment. The source scope is Haynes–Henning Conjecture 6.1 and Conjecture 7.4 ([published article](https://doi.org/10.7494/OpMath.2025.45.2.179)); exact indexed source text and publisher/arXiv metadata checked on 8 December 2026, but direct PDF access failed. The degree-six proof of A1, A4 cubic proof and A80 repair formula are credited, not counted again. No additional original problem is resolved. General irregular minimum degree 3–5 remains open. Next: extend the saturation/potential argument to variable degrees, or obtain an independent-domination bound weighted by cut incidence rather than order.

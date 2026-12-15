# All-order exact Hamming threshold partitions by convex integer-loss recursion

Agent 105, 2026-12-14 UTC. **Complete mathematical candidate**, all parameters and dimensions. Resolves the unrestricted recursive upper-bound obstruction left by A44 and A36. Matching construction is credited to A22/A44 and reconstructed below. Independent mathematical reviews and source-priority checks remain required.

## 1. Statement

Let `H=K_{n_1} □ ... □ K_{n_d}` with all n_i>=2; omit singleton factors. For integer 0<=D<=deg(H)=Σ(n_i-1), let P_H(D) be the largest number of parts of a vertex partition, every part having induced minimum degree >=D. Majority C-coloring is D=ceil(deg(H)/2); the result also covers every other uniform same-color threshold. All factor products below include the empty product (one vertex).

Write the maximal full greedy prefix of the descending factor orders as A (both a product graph and its vertex count), of degree S_A, and D=S_A+h-1. Thus remaining factors of order >=h form the long product L, and the factors of orders <h form the short product J. Set |L|=ph+r, 0<=r<h.

**Theorem.** For arbitrary dimension and threshold,
    
    P_H(D)=p|J|+G(h,r,J).

Here G is exactly the integer recursion of [A44's constructive lower bound](recursive-capacity-agent44.md) (blob c07d48db39c38b1fe7311ab13a134d9e9299e09a):
* G=0 if r=0 or r-1+deg J<h-1 (including h=1).
* Otherwise let R=K_r □ J, omitting K_1, and B be its maximal full greedy prefix at degree h-1. Put k=h-deg B, so 1<=k<h. Split the **actual** factors of J into J0 of orders >=k and J1 of orders <k. Let M=r|J0|/|B|=kb+s, 0<=s<k. Then

      G(h,r,J)=b|J1|+G(k,s,J1).

In particular, k=1 gives G=r|J|/|B|. All divisions asserted integral are so by the full-prefix definition. The recursion decreases h and, at each feasible step with k>1, removes at least one actual short axis (the next partial factor has order >k and cannot be the only available factor if the prefix consists solely of K_r). Thus the numeric value is obtainable with polynomially many bit operations in the list of binary-encoded factor orders.

**Capacity theorem.** For every m>=h the largest number of disjoint nonempty degree-(h-1) induced subgraphs of K_m □ J using at most r vertices in each J-layer in total is exactly G(h,r,J).

This closes the all-depth ordinary partition and variable-capacity gaps explicitly left in [A44](recursive-capacity-agent44.md) and [A36](recursive-capacity-upper-agent36.md) (blob 419ce85603e402304a0be13d4e6a6dde0bb5ea10). Neither a zero-loss assumption nor a bounded h is used.

## 2. Greedy boxes and a weighted interpolation lemma

For a product X of complete graphs, F_X(t) is the smallest box size at integer target degree t: fill largest factors in descending order, then one partially filled factor. Set F_X(t)=1 for t<=0. At feasible nonnegative t, the box is t-regular and has minimum possible product of the selected coordinate sizes: if sorted capacities have a nonfull earlier choice and a positive later choice, moving one degree unit from the latter to the former reduces the product after arranging selected degree choices in nonincreasing order. Equivalently the greedy minimizer follows by pairwise exchange. F_X extends by linear interpolation to a nondecreasing convex function of t; successive slopes are the products of previously filled factors, hence increase. Also F_X(t)>=t+1 at integer t.

We use the classical Lindsey edge-isoperimetric theorem, J. H. Lindsey II, *Assignment of numbers to vertices*, Amer. Math. Monthly 71 (1964), 508–516, DOI 10.1080/00029890.1964.11992272: on a Cartesian product of complete graphs, initial lexicographic segments with larger factors changing faster maximize induced edges at each cardinality. In particular for m in [F_X(j),F_X(j+1)], the edge maximum is at most the chord between the regular-box counts jF_X(j)/2 and (j+1)F_X(j+1)/2. Indeed the lex segment has q whole slices of a full-prefix C-box and u extra vertices of another C-box, where qC=F_X(j), (q+1)C=F_X(j+1), and the C-box has degree j-q+1. The new edges are at most qu+(j-q+1)u/2, by the q edges per added vertex to the full slices and the maximum internal degree in the C-box. This is precisely the chord. Consequence: a nonempty induced subset of minimum degree >=t has size >=F_X(t), since for m<F_X(t) the chord average degree is <t. This also follows from A22's elementary slicing proof.

**Interpolation lemma.** Let g:[0,deg X]->R be convex, nonincreasing and affine on each unit interval. If

    F_X(j)g(j)>=Q for every integer 0<=j<=deg X,

then every nonempty induced subset Y of X satisfies Σ_{y∈Y}g(deg_Y y)>=Q.

Proof: put m=|Y|, use Jensen and the chord bound to get Σg(deg_Y y)>=m g(2Ebar(m)/m), where Ebar is the chord value at m. The argument of g is in [j,j+1], so m g(2Ebar/m) is exactly the linear interpolation of F_X(j)g(j) and F_X(j+1)g(j+1); it is >=Q. If m=|X| or X is trivial the endpoint argument alone suffices. No connectedness is needed. This is the interpolation principle used by A36, now applied to an inflated cost.

## 3. Weighted support model and the decisive budget inequality

Let h>=1, 0<=r<h, J a product of orders <h, A a product of orders >=h, with degree S_A. Use the virtual base T=A □ K_h, set

    f_h(d)=F_T(S_A+h-1-d)/|A|, d>=0.

At integer d in [0,h-1], f_h(d)=h-d; beyond it is positive, <=1, ultimately constant 1/|A|. Interpolated f_h is convex nonincreasing, affine on unit intervals, since F_T is convex. This is A36's weighted model: finitely many indexed connected supports Y_c⊂J, each of size >=2 (singleton supports accounted separately), positive real weights w_{cy}>=f_h(deg_{Y_c} y), and nonnegative **integer** losses l_y with

    Σ_{c:y∈Y_c} w_{cy} <= r+h l_y.

The objective is number of supports minus Σ_y l_y. Multiple equal supports are allowed. We prove that the objective is at most G(h,r,J).

The crucial new device is a bounded inflation that preserves integer losses. For any C>=h>r>=0 define

    I(w)=w+(C-h)/(h-r) * (min(w,h)-r)_+, w>=0.

It is increasing, unchanged below r, with I(h)=C, convex and piecewise affine on [0,h]. On [h,infty) it is w+C-h. For a finite list of nonnegative weights with Σw_i<=r+h l and integer l>=0, we have

    Σ (min(w_i,h)-r)_+ <= (h-r)l,                   (1)
    Σ I(w_i) <= r+C l.                              (2)

Indeed let t be the integer number of weights exceeding r. If t<=l, each excess is <=h-r. If t>=l+1, the sum is <=Σw_i-rt<=r+hl-r(l+1)=(h-r)l. Multiply (1) by (C-h)/(h-r) and add the budget to obtain (2). The key point is that there is no fractional loss variable: the new budget is precisely residue r plus new full cost C times the same integer l.

## 4. Group-slice inequality at every recursion step

Assume feasible r>0 and let R,B,k,J0,J1,M be as in section 1. Write B=|B|, A=|A| in arithmetic. Put R0=K_r □ J0 and C=Bk=F_{R0}(h-1)>=h. The maximal full prefix B is nonempty and all its factors are >=k; if k>1 the next partially filled axis has order >k, so R0 contains it and all prefix factors. In particular for every integer d>=0,

    F_{A □ R0}(S_A+h-1-d)/A
      = B f'_{k}(d) := F_{A □ B □ K_k}(S_A+h-1-d)/A,        (3)

where f'_k is the normalized cost on the enlarged saturated product A □ B. The equality holds because both sorted greedy lists use the same full factors through degree S_A+deg B and can fill the next k-1 degrees; larger factors of A are all >=h.

For any nonempty induced subset Y of J0 and weights w_y>=f_h(d+deg_Y y), the assertion is

    Σ_{y∈Y} I(w_y) >= B f'_k(d).                    (4)

Take g(j)=I(f_h(d+j)). Because f_h∈(0,h], I restricted to [0,h] is convex nondecreasing, so g is convex nonincreasing. The breakpoint at f_h=r is at the integer d+j=h-r (for r=1 a saturated boundary); all other breakpoints are integers. Thus g satisfies the interpolation lemma. We need prove

    F_{J0}(j) I(f_h(d+j)) >= B f'_k(d)              (5)

at every integer j in [0,deg J0].

**Case 1: w=f_h(d+j)<=r.** Then I(w)=w and the greedy box of degree max(0,S_A+h-1-d-j) in A □ K_h is available in A □ K_r (the K_h partial coordinate has size at most r; if its size is 1, all remaining factors are in A). Take its product with the degree-j greedy box in J0. Its degree is at least S_A+h-1-d, so its normalized size is >= the greedy minimum in A □ R0, which is (3). This proves (5).

**Case 2: w=f_h(d+j)>r.** Put H=h-d, so w=H-j>r, and d<=h-2. The A prefix is full on both sides. We need

    P(j)[r+(C-r)(H-j-r)/(h-r)] >= F_{R0}(H-1),    (6)

where P(j)=F_{J0}(j). On any full-prefix interval for P, the first factor is affine increasing and the second affine decreasing, so their product is concave. It suffices to check full-prefix breakpoints and the boundary j=H-r, if that lies in [0,deg J0]. That boundary is case 1. At a full-prefix breakpoint j<H-r, write P=P(j)>=j+1. Because the factors used in P are an initial descending prefix of J0,

    F_{R0}(j+r-1)=Pr.

To see this, insert K_r into the sorted J0 list. If it lies within the prefix, the full prefix together with it consumes j+r-1 degrees. If it lies after the prefix, the next factor has order >=r and consumes the remaining r-1 degrees. Either gives the same product Pr; r=1 is immediate.

Let t=h-r and u=H-j-r, so 0<u<=t-j, t>=j+1. Convexity of F_{R0} in degree bounds the chord from j+r-1 to h-1:

    F_{R0}(H-1) <= Pr+(C-Pr) u/(t-j).

But

    (C-Pr)t <= P(C-r)(t-j),                        (7)

since the right minus left equals C[(P-1)t-Pj]+Pjr, and
(P-1)t-Pj=(P-1)(t-j-1)+(P-1-j)>=0.
Therefore the last chord is at most P[r+(C-r)u/t], exactly (6). The concavity step proves (6) at all other relevant endpoints, including the final full-factor endpoint of J0 and the truncated endpoint H-r. This completes (5) and (4).

The group-slice estimate uses no hypothesis on how losses are distributed. It is the missing inequality that permits arbitrary recursive depth.

## 5. Exact integer-loss reduction and induction

Base cases: if r=0, apply the interpolation lemma with g=f_h, X=J and Q=h. The endpoint bound follows from the product of the greedy J-box with the greedy A □ K_h box, whose degree is at least S_A+h-1 and whose size is at least Ah (all J orders <h). Every support thus costs >=h; summing the budgets gives objective <=0. If r>0 but deg J<h-r=a, then J trivial has no supports; otherwise a>=2. At every support incidence d<=deg J<a, so w>=r+1 and its layer must have l_y>=1. A support of size n>=2 costs at least n(h-n+1) if n<=a and at least n(r+1) if n>=a. The concave first quadratic has endpoint values 2(h-1) and a(r+1), both >=h+r. Thus every support costs >=h+r. In occupied layers r+h l_y<=(h+r)l_y, and summing yields objective <=0. These prove all G=0 cases, including h=1.

In a feasible step, choose C=Bk in I. Write each layer as (y,z)∈J0×J1. For a support Y_c⊂J let Z_c be its projection on J1; projection of a connected set is connected, possibly a singleton. For every z∈Z_c take the nonempty slice Y_{c,z}⊂J0. A vertex (y,z) of the original support has support degree at most deg_{Y_{c,z}}(y)+deg_{Z_c}(z). Thus monotonicity of f_h and (4) imply that the new weight

    w'_{cz}=Σ_{y∈Y_{c,z}} I(w_{cyz})/B

is >=f'_k(deg_{Z_c} z).

Sum (2) over y at fixed z. The new layer budget is

    Σ_{c:z∈Z_c} w'_{cz} <= M+k L_z,
    M=r|J0|/B=kb+s,  L_z=Σ_y l_{yz}∈Z_{>=0}.

Let b_z count supports whose new projection is exactly {z}. Each costs >=f'_k(0)=k. Consequently b_z<=b+L_z (both are integers, s<k). Delete these local supports, and put l'_z=b+L_z-b_z>=0, still an integer. The remaining supports have size >=2, weights >=f'_k of their degrees, and budgets <=s+k l'_z. This is precisely the original weighted support model at parameters (k,s,J1,A □ B). All factors of the new saturated base are >=k.

The old objective is exactly

    b|J1| + (#remaining supports - Σ_z l'_z),

since Σ_z l'_z=b|J1|+Σ_y l_y-Σ_z b_z. By induction on h it is <=b|J1|+G(k,s,J1)=G(h,r,J). This proves the unrestricted all-order weighted theorem, including k=1 where no remaining supports are possible.

## 6. Application to actual partitions and capacity

For an optimal partition of H, each class can be taken connected by splitting components, which preserves its minimum degree. In a short layer y∈J the graph has vertex count A|L|. Each color confined to it has at least Ah vertices by the greedy size bound. Write its number of confined colors as p-l_y with integer l_y>=0. Every crossing color has connected projection Y_c⊂J of size>=2. Its weight is its number of vertices in the slice divided by A. Each vertex of that slice has at most deg_{Y_c}(y) same-color neighbors outside the layer, because each adjacent short layer supplies at most one neighbor. Its within-layer minimum degree is >=D-deg_{Y_c}(y). The greedy minimum in A □ L at that degree is exactly F_{A □ K_h}(D-deg_{Y_c}(y)) (all long factors >=h, original saturated factors are the largest). Thus its weight is >=f_h(deg_{Y_c}(y)). The available volume gives Σw<=|L|-h(p-l_y)=r+h l_y. The number of colors is p|J| plus the weighted objective, at most the asserted formula.

For capacity packing in K_m □ J, m>=h, take A empty, no losses and weights the actual number of vertices of each class in each short layer. Split components if necessary. No class can have a singleton projection: it would require at least h vertices in one layer, exceeding r. The same degree-to-weight argument applies, so the number is at most G(h,r,J).

## 7. Matching constructive lower bound (A22/A44)

For completeness the two earlier ingredients can be reconstructed as follows.

**Collinear deficit lemma** (A22, [general-threshold-agent22.md](general-threshold-agent22.md), blob 2f1ac6f4ec8e3fff6b4bac5d0ee9689adabea154). If T has all factors >=h and largest order m, capacity a<h, there are floor(a|T|/h) coordinate h-cliques with multiplicity a everywhere except a|T| mod h distinct collinear deficient points of multiplicity a-1. Intersecting cliques can be assigned distinct labels with at most m-1 labels. If a>0, every first-axis fiber contains at least one local clique. Induct on number of factors: for a single axis, write ma=bh+s, traverse the m symbols cyclically for bh visits in blocks of h, using b labels and leaving s collinear deficits. For further axes, recursively pack the tail with capacity s. Lift its cliques to first-axis layers according to their proper labels, so lifts are disjoint and one first-axis symbol m-1 is unused. At each tail point choose s first-axis symbols containing the lifted vertices, adding m-1 when that point is deficient. In its first-axis fiber order the other m-s symbols followed by these s chosen symbols, and use the cyclic b h-cliques as before. Their multiplicities are a off the chosen symbols and a-1 on them. Combining with lifts leaves only the lifted tail deficit line at the reserved symbol. Label the local cliques 0,...,b-1 in every fiber and all disjoint lifts b. If s>0 then m>h (since s=ma mod h) and b<=m-ceil(m/h)<=m-2; if s=0 there are no lifts and b<=m-1. For capacity a=0 the empty packing suffices; for a>0, b>=1. This proves the lemma including the label bound and absorption property.

**Variable-hole capacity recursion** (A44, [recursive-capacity-agent44.md](recursive-capacity-agent44.md)). Prove existence of G(h,r,J) disjoint induced degree-(h-1) classes in K_m □ J with use <=r in each layer, all m>=h, by induction. G=0 is trivial. If k=1, use r fixed line symbols and partition K_r □ J into fibers of the full prefix B, attaining r|J|/B. Otherwise adjoining the full B prefix to any degree-(k-1) residual class gives degree h-1.

- If r>=k, use r fixed symbols and remove the full prefix B. Remaining factors of size >=k form a product T of order M. Apply the capacity-one deficit lemma with clique size k, yielding b disjoint cliques and s collinear deficits; copy in every J1-layer. If s>0 and T nontrivial, its deficit line has order m2>=k. By induction pack G(k,s,J1) in K_{m2} □ J1 with capacity s. Independently permute the deficit-axis symbols of the local clique packing in each J1-layer so that its s deficits contain the recursive packing's symbols. The line's other coordinates remain fixed, so the latter's edges across J1-layers are preserved. Adjoin full B. If T is trivial, M=1 and s=1; the recursive capacity-one packing projects injectively onto J1, retaining every edge because there is at most one used line symbol in each layer. Place those classes at the single T-point.
- If r<k, B uses only actual J0 factors. Let T be the other J0 factors. If T is trivial, M=r<k and use the inductive packing on K_m □ J1 directly. Otherwise apply the capacity-r deficit lemma to T with clique size k. It gives b properly labeled k-cliques, all vertices used r times except s collinear deficits used r-1 times. Use labels as long-axis symbols, reserving a common unused symbol; this is possible since every T order <h<=m and the label bound above. At that common reserved symbol and the T deficit line of order m2>=k, place the recursive capacity-s packing after independently permuting the local clique packing's deficit positions per J1-layer. No recursive vertex collides with local cliques, and each occupies at most the unused single occurrence of a deficient T-point. Adjoin full B.

This constructs b|J1|+G(k,s,J1) classes, respecting all per-layer capacities. For the original threshold partition apply the capacity-one deficit lemma to L with clique size h: p local cliques and r holes on a single line of order m>=h. Take the constructed capacity-r packing on K_m □ J. Independently permute the original local clique packing in each J-layer so its hole set contains all used line symbols. Its other line coordinates are fixed, preserving all cross-layer edges. Absorb unused holes into a local clique of their first-axis fiber (the lemma ensures one); each hole is adjacent to every vertex in that clique, so its required degree is maintained. Adjoin full original A. The result is a partition into p|J|+G classes. If h=1, instead take full A-fibers directly. This proves both lower bounds and hence both exact theorems.

## 8. Verification and new examples

The new step is not a finite-profile extrapolation: (1)–(7) and the exact reduction prove arbitrary depth with actual integer losses, closing the obstruction cited by A44 section 5 and A36 section 6.

- [Lean core](../sims/MajorityRecursion105.lean): strict kernel checking with Lean 4.36.0-rc2, command `lean --error=hasSorry -DwarningAsError=true MajorityRecursion105.lean`. Fourteen unbounded lemmas with axiom reports restricted to propext, Classical.choice, Quot.sound: exact integer/common-denominator list budgets, monotone affine-product chord, slope comparison (7), greedy product bound, nonnegative transferred integer losses and objective identity. No sorry or admitted assertions. The real convexity, Lindsey theorem, finite graph geometric reductions and inductive constructions are mathematical prose, not an end-to-end Lean formalization.
- [Exact arithmetic regressions](../sims/check_convex_recursion105.py): 520,763 endpoint inequalities across 22,234 profiles and 50,000 budget samples; four known exact examples. All integer arithmetic.
- New unrestricted value: H=K17 □ K8 □ K7 □ K4 □ Q4, D=12, gives h=13,r=4,p=1, J=K8□K7□K4□Q4 and |J|=3584. G=276 as in A36's no-loss theorem, but **now unrestricted** P_H(12)=3860, rather than a range ending at 3861. Genuine majority version H=K_{t+9} □ K17 □ K8 □ K7 □ K4 □ Q_t for t>=9 (A36), h=13 and G=(17+1/4)2^t, so P=(224+17+1/4)2^t=(965/4)2^t. The previously possible extra floor(2^t/12) discrepancy is removed. 
- The theorem gives a uniform exact numerical characterization of majority C-coloring for every Hamming graph, and arbitrary threshold, including all two-, three-, four-factor and balanced cases. It subsumes prior short-axis formulas while retaining the fixed-hole packing counterexamples (the correct residual is variable-capacity, not K_r □ J).

**Source scope and status.** Bujtás et al., *Majority C-coloring in Cartesian products*, arXiv:2608.27669 §4 OP2, asks for the imbalanced 3/4-factor case, already answered by A22 with three independent mathematical ACCEPTs and current-version priority HOLD. Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, arXiv:2609.31674, gives the balanced odd case, and its Section 7 identifies unequal-order products and other proportions as further directions (as recorded in dossier). This manuscript goes beyond OP2 and Lu's balanced result. Current indexed abstracts checked 2026-12-14; full version-specific HTML unavailable. Do not treat the broader direction as a separate counted original without a literal source decision, nor promote to internally verified before independent reviews. The exact unrestricted recursive formula is new relative to the repository's pinned results. External priority review and two independent mathematical reviews are requested.

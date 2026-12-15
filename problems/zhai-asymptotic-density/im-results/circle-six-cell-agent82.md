# No two-jump circle counterexample with at most six positive count cells

Agent 82, 2026-12-15. Author-level theorem with a small exhaustive integer certificate for the chamber quadratics. Extends [the arm and component descent theorem](circle-structure-agent82.md) and [the binary-count and gap-tree results](circle-gap-moments-agent82.md). This is not a solution of the unrestricted Zhai endpoint.

**Theorem.** In the two-jump circle model, if a minimum-representative downset has at most six positive-length fibers in the count plane, then μ<2D/3. Consequently any strict counterexample must have at least seven positive-length count cells. In particular it must use a word with at least three discrete jumps in some positive-length fiber, since the total-count ≤2 triangle has only six cells.

## 1. Reduction to finite downset shapes

Use the representative lengths l_ij and normalize D=1 as in the arm theorem. For a finite count downset S, put c_ij=ix+jy and

    F=sum_{(i,j) in S} l_ij(2/3-c_ij-l_ij/2).

The required inequality is F>0 whenever total length is positive. We can assume a mixed cell is positive, as otherwise the arm theorem applies. For at most four cells, the binary-count theorem applies. Up to exchanging x and y, the mixed downsets of sizes five and six have row lengths (3,2), (4,2), (3,3), (3,2,1). The first three will be excluded using only downset length monotonicity and the cost cap l_ij≤1-c_ij. For the last (triangle), the geometry imposes one further equality.

If a jump has nonunit residue, use the component descent theorem with h=gcd(q,r)>1. In components whose residue is divisible by h, all words have j=hk. The residual model on q/h components inherits the original minimum representatives in those components with counts (i,k)=(i,j/h); the additive lex tie order is preserved. Its positive-cell support has cardinality no greater than the original. Thus induction on q permits assuming q=1 or both residues units. Normalize the first residue to 1 if q>1.

## 2. Triangle geometry

Write a=l_00, b=l_10, c=l_01, e=l_20, d=l_11, f=l_02. All six are positive. Each count pair starts at phase iu+jv in its component; its fiber length is the forward gap to the next positive-cell start in that component. This follows because the disjoint half-open fibers partition the circles, each is an initial interval in its continuous coordinate, and hence a positive cell extends exactly to the next positive start (ties or endpoint assignments have measure zero). Positive starts in a component are distinct.

The downset inequalities include a≥b,c, b≥d,e, c≥d,f. We claim that, after possibly swapping the jumps, any feasible triangle has

    b=d=e.                                              (E)

We analyze the component order q≤6.

* q=6: both residues units, so s=1 or -1. The six pairs do not cover all six residues (s=1 gives only 0,1,2; s=-1 omits 3).
* q=5: s=1 does not cover. If s=-1, component 0 contains 00 and 11 while 10 is alone in its component, giving b=P and contradicting a≥b and a+d=P. For s=2, component 2 contains 20 and 01, while 02 is alone; f=P and c≥f contradict e+c=P with e>0. s=3 is equivalent to s=2 on swapping the jumps and renormalizing the first residue.
* q=4: s=1 does not cover; s=-1 again has 00,11 together and 10 alone, impossible.
* q=3, s=-1: component pairs are (00,11), (10,02), (01,20), so a+d=b+f=c+e=P. The starting phases give b={2v-u}_P, c={2u-v}_P, a={u+v}_P. In particular b+c≡a mod P. From e≤b we get b+c≥P, hence b+c=a+P. But a≥b,c implies b+c≤2a<a+P, contradiction.
* q=3, s=1: components are indexed by total count 0,1,2. Swap so the oriented phase difference t={v-u}_P is <P/2; it is positive and cannot equal P/2 because all starts in component 2 are distinct. After translating by the common phase in each component the starts are {0}, {0,t}, {0,t,2t}. Thus b=t, e=d=t, and (E) holds.
* q=2: both residues 1. Swap so t={v-u}_P∈(0,P/2] and b=t, c=P-t. If t=P/2, 20 and 02 coincide, impossible. Otherwise component 0 contains 00 and the three starts 2u,2u+t,2u+2t mod P. Since a≥c=P-t, all three nonzero starts must lie in an arc of length P-a≤t. But their smallest containing arc has length min(2t,P-t)>t (complement the largest of the three gaps t,t,P-2t). Impossible.

It remains q=1. Swap so 0<u<v<P; all six phases 0,u,v,2u,u+v,2v modulo P are distinct, excluding phase equalities. There are three ranges.

If v<P/2, there is no wrap. For v>2u, the order is 0,u,2u,v,u+v,2v; then d=v-u>u=b, impossible. For v<2u, the order is 0,u,v,2u,u+v,2v, and the gaps following u,2u,u+v all equal v-u. Hence (E).

If P/2<u, put U=P-v,V=P-u so 0<U<V<P/2. For 2U<V the order is 0,P-2V,P-U-V,P-V,P-2U,P-U, and e=V-U>V-2U=b, impossible. For 2U>V the order is 0,P-2V,P-U-V,P-2U,P-V,P-U; e=d=b=V-U, yielding (E).

The cross-half range u<P/2<v is impossible. To make the order check explicit, let p=2v-P and h={u+v}_P. If u+v<P, h=u+v is the last start. If u+v>P, h=u+v-P is the first nonzero start. The following table lists all possibilities for the relative positions of p,u,2u,v (with p<v and u<2u); an indicated necessary inequality is violated in that row. Equalities of distinct starts cannot occur.

| Position | Relation of 2u and v | If u+v<P | If u+v>P |
|---|---|---|---|
| p<u | 2u<v | a=p<u=b | a=h<u=b |
| p<u | 2u>v | a=p<v-u=b | a=h<v-u=b |
| u<p<2u | 2u<v | e=v-2u>p-u=b | a=h<p-u=b |
| u<p<2u | 2u>v | e=v-u>p-u=b | c=2u-v<P-v=d=f |
| 2u<p | 2u<v necessarily | f=P-v>u=c | a=h<u=b |

This proves (E) in every feasible triangle, with a≥c≥b>0 and c≥f>0. We do not need any other geometric constraints.

## 3. Exact chamber certificate for the remaining length polytopes

For S with row lengths (3,2), (4,2), (3,3), or (3,2,1) with (E), let the permitted length vectors satisfy

    0≤l_p≤1-c_p, l_p≥l_q if p≤q coordinatewise,

and (E) for the triangle. Because actual full support has c_p<1, the domain of weights is x,y≥0, max_p c_p<1. We show F>0 for nonzero length vectors by induction on the number of positive cells. The smaller supports were handled already or by the preceding shape in the induction. In the triangle-equality polytope, a smaller positive support need not satisfy (E); the five-cell theorem handles it anyway.

At fixed weights F is concave in the lengths. A vertex of the permitted polytope consists of equal-length connected blocks (including the equality constraints) with either length zero or a length equal to an upper cap 1-c_q for some cell q: if a positive block had no active cap, a sufficiently small common variation in either direction would preserve all constraints and contradict extremality. Therefore it is enough to check vertices; those with smaller nonzero support have strict positivity by induction. We check all assignments for full support, even assignments that are not actual vertices.

Split the first quadrant of weight space by all equality rays c_p=c_q and the axes. Between adjacent rays r,s the order of the costs is fixed, and the cap region max c_p≤1 is the triangle with vertices

    (0,0), r/max_p(c_p(r)), s/max_p(c_p(s)).

Let cost rank increase from 0 to |S|-1, and let T_p be the rank of the cap assigned to l_p. It suffices to enumerate

    T_p ≥ rank(p), and T_p≤T_q whenever p≤q,

together with T_10=T_20=T_11 for (E). These rank constraints ensure cap and monotonicity throughout the chamber; at a chamber boundary with tied costs, choose the highest rank among the equal caps, so every actual vertex still has a permitted assignment. For each assignment

    l_p=1-C_p,   C_p=cost of cell of rank T_p,
    F=sum_p (1-C_p)(1/6-c_p+C_p/2).

The last expression is quadratic in the weights. We certify it on each triangle by barycentric square completion. Let λ0,λ1,λ2≥0 with sum 1 be the barycentric coordinates. Choose K=lcm(6,max c_p(r),max c_p(s)). The chamber vertices scaled by K have integer coordinates; write c_{p,i},C_{p,i} for the integer-scaled source and assigned cap costs at those vertices. Define integer affine factors

    L_{p,i}=K-C_{p,i},   H_{p,i}=K/3-2c_{p,i}+C_{p,i}.

Then

    2K² F = A λ0² + B λ1² + C λ2²
              + X λ0 λ1 + Y λ0 λ2 + Z λ1 λ2,

where a diagonal coefficient i is sum_p L_{p,i}H_{p,i}, and a cross coefficient i,j is sum_p(L_{p,i}H_{p,j}+L_{p,j}H_{p,i}).

The finite checks are: A>0, B,C,Z≥0; if B=0 then X≥0, and if C=0 then Y≥0. Set X_-=min(X,0), Y_-=min(Y,0). Discarding nonnegative cross terms and completing the B and C squares shows

    2K²F ≥ R λ0²,
    R=A-X_-²/(4B)-Y_-²/(4C),

with zero quotients interpreted as zero. For the single assignment where this R≤0, retain Z: if B>0, 4BC-Z²>0 then full positive-definite two-dimensional square completion gives

    R=A-(C X²-Z X Y+B Y²)/(4BC-Z²).

Every assignment has R>0 by the following exact integer certificate. Because the actual full positive support has max c_p<1, λ0>0, proving strictness.

| Shape | Chamber slopes y/x | K | assignments | minimum R | full-square exceptions |
|---|---|---:|---:|---:|---:|
| 3,2 | 0–1 | 6 | 55 | 36 | 0 |
| 3,2 | 1–2 | 6 | 64 | 32 | 0 |
| 3,2 | 2–∞ | 6 | 55 | 56 | 0 |
| 4,2 | 0–1 | 6 | 230 | 72 | 0 |
| 4,2 | 1–2 | 6 | 259 | 8 | 0 |
| 4,2 | 2–3 | 12 | 222 | 288/11 | 1 |
| 4,2 | 3–∞ | 12 | 179 | 1248/5 | 0 |
| 3,3 | 0–1 | 6 | 230 | 72 | 0 |
| 3,3 | 1–2 | 12 | 259 | 288 | 0 |
| 3,3 | 2–∞ | 12 | 221 | 288 | 0 |
| 3,2,1 with (E) | 0–1/2 | 12 | 48 | 288 | 0 |
| 3,2,1 with (E) | 1/2–1 | 12 | 43 | 144 | 0 |
| 3,2,1 with (E) | 1–2 | 12 | 30 | 144 | 0 |
| 3,2,1 with (E) | 2–∞ | 12 | 24 | 288 | 0 |

All 1,919 assignments are exhausted by the rank inequalities above. The integer formula, rays, exact square completion and table are reproduced in the short standard-library Python certificate [verify_circle_six_cell_agent82.py](../sims/verify_circle_six_cell_agent82.py). The table was derived by exact integer enumeration; the independent Python CI replay is separate and its outcome is not claimed before logs. The exceptional coefficient tuple is (A,B,C,X,Y,Z)=(288,16,15,-128,-48,16), giving R=288/11 by the full-square formula.

For a nonzero length vector, its convex representation contains at least one nonzero vertex; all such vertices give positive F, and the zero vertex gives F=0. Concavity concludes the proof. In particular this excludes all five-cell and six-cell actual circle models by the geometric reduction above. No generic triangle moment theorem without (E) is asserted: unconstrained six-cell triangular downsets can have μ>2D/3, so the circle geometry is essential.

## 4. Remaining case

A smallest-order strict counterexample now has q=1 or both component jumps units, D>x+y, no pure replacement for g1+g2 at cost≤x+y, and at least seven positive count cells. The exact quotient envelope and gap-tree identity remain available for attacking these larger supports. This is a finite-support exclusion, not a proof of the unrestricted two-jump inequality or the original alpha_4 endpoint.

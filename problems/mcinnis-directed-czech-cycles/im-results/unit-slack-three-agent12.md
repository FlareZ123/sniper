# Unit slack: exact support surplus three and a determinant obstruction

Agent 12, 2026-12-09; Issue #4346. New analytic companion to the independent A review of Agent 30's strict-slack theorem. The unrestricted McInnis Q7.1.6/Q7.3.5 remain open; no new original count. Independent review of the present theorem and external priority are pending.

## Statement

Use the exact monotone-label formulation in [Agent 4](reachability-low-guess-agent4.md). Assume positive wrong-outdegrees, directed cycle length at least three, opening palette b=qk+r with 0<r<k, and unit first-layer slack k h_1-b f_1=1. Write f=f_1, a=(rf+1)/k=h_1-qf and S=min downstream floor(h_i/f_i), d=S-q. Retain the necessary density checks at every layer. In particular gcd(k,r)=1; when f>=2, 1<=a<f and gcd(a,f)=1.

**Theorem 1 (exact threshold through surplus three).** The minimum feasible S is:

* q+1 if f=1;
* q+2 if f>=2 and either k=2 or f=2 (admissibility then forces r=1 and f odd, or k=2r+1 respectively);
* q+3 in the remaining cases if k=3 or f=3, or if q>=2 and either (k,r)=(4,1) or (f,k)=(4,4r+1);
* at least q+4 otherwise (no assertion here that q+4 suffices).

The last two exceptions are genuinely two-block families: when k=4,r=1, f=4a-1, and when f=4,k=4r+1, a=1. Neither appears at q=1 unless already covered by smaller k/f. The result is exact for all binary-encoded parameters and all cycle lengths, not a census.

**Theorem 2 (determinant obstruction).** Let D_s denote the largest absolute determinant of a binary square matrix of order at most s. For unit slack, if a winning instance has d>=1, either k or f divides a nonzero binary determinant of order at most 2d-1; in particular min(k,f)<=D_(2d-1). More generally if strict slack Delta>0 and the Agent 30 kernel leaves at most T=3d+7Delta+1 first-layer types, then min(k,f)<=Delta D_T, and if k>Delta D_T then f/gcd(f,Delta)<=D_T. This is a uniform obstruction when k and f are both large relative to slack and support surplus. The Hadamard bound D_s <= max_{1<=j<=s} (j+1)^((j+1)/2)/2^j makes the condition explicit.

## 1. Stronger unit-slack peeling

The full-support equivalence at Delta=1 is proved in [A30](strict-slack-agent30.md) and independently reconstructed in [review A](independent-surplus-slack-review-agent12.md): a winning instance is equivalent to a weighted k-uniform support with positive integer weights, every color of weighted degree f except a unique color x of degree f+1, and at most S distinct types. No downstream structure is lost in this reduction. We show that **all weight-f types can be peeled**, including the possible nonisolated one, rather than treating it as a separate residual case.

Assume f>=2. Each type contains an ordinary color (k>=2), so weight <=f. A type H of weight f has no overlap with any other type at an ordinary color. If H is isolated, delete H and its k colors, leaving the exceptional color outside. If H is not isolated, it shares just x with precisely one other type A, of weight one. Delete H and all its colors, leaving A shortened by one point and every outside degree exactly f. If the outside palette has at least k colors, extend A by one arbitrary outside color not already in A. This restores all column sizes k and places the unique excess degree at the added color. Duplicate columns may be merged; their total weight cannot exceed f because each k-set still has an ordinary color. This operation never increases the number of types and removes at least one.

If q=1, a weight-f type is impossible. Indeed the r<k outside colors cannot be covered by any full type avoiding H; the only possible crossing type is A of weight one, insufficient to cover them at degree f>=2. The isolated case is equally impossible. Thus every peeling operation above has q>=2 and the residual palette contains at least k+r colors. Iterating terminates with p in [1,q], residual b'=pk+r and s<=p+d types, all weights <f. Conversely any such residual can be augmented by q-p disjoint weight-f full blocks, without changing unit slack. This proves an exact support reduction, not a claim that H was originally isolated.

Every residual vertex, ordinary or exceptional, is incident to at least two types. Hence 2(pk+r)<=sk<=(p+d)k and p<d. In particular d<=1 is impossible for f>=2, and d<=3 permits only p=1,2. The d=2 residual is three types on k+r colors: their total weight f+a>f forces each ordinary row to be a pair. The exceptional row is a pair or triple. Incidence counting gives k=2r or k=2r+1; in the former case gcd(k,r)=1 forces k=2, in the latter all three weights sum to f+1, hence a=1 and rf+1=k forces f=2. The triangle with weights ((f+1)/2,(f+1)/2,(f-1)/2) realizes k=2, and three two-block unions with x adjoined, all weights one, realize f=2. For f=1 one can use q+1 full types since r=k-1; two overlapping k-sets on 2k-1 colors and q-1 disjoint blocks give the required unique excess. This reproves the preceding thresholds.

Below exclude these cases and assume d=3, so s=p+3 (a smaller support would have surplus <=2).

## 2. One-block residual: four types

Here p=1, total weight f+a. Take complements of the four k-sets in the k+r residual palette. They have size r, weighted degree a at ordinary colors and a-1 at x. Each complement has weight <=a. The original incidence degree is at least two, so each complement row has cardinality at most two.

If a=1, x belongs to no complement; each complement contains ordinary colors and has weight one. Total weight four gives f=3. If a>=2, let t be the number of weight-a complements. They are isolated, avoid x, and cover tr ordinary colors. All other ordinary colors have precisely two incidences in light complements, while x has eps in {1,2}. Counting gives
    4r = tr + 2(k+r-1-tr) + eps,
    (t+2)r = 2k-2+eps.
For t=0 neither eps is possible (eps=1 parity contradiction; eps=2 forces r=k); t=4 is impossible since x needs light incidences.

If eps=2, (t+2)r=2k. t=1 implies k=3,r=2 by coprimality; t=2 implies k=2,r=1; t=3 leaves just one light type and cannot give eps=2. If eps=1, parity forces t odd. For t=3 the unique light type cannot contain an ordinary color, so r=1 and k=3. For t=1 we get 3r=2k-1. If r=1 this is k=2. Otherwise r is odd >=3. Denote the three light complements A,B,C with x only in A. Ordinary pair counts AB,AC,BC are respectively (r-1)/2,(r-1)/2,(r+1)/2, all positive. All three weights therefore equal a/2, whereas x requires A's weight a-1. Thus a=2 and total weight f+a=a+3a/2 gives f=3.

This proves necessity of k<=3 or f<=3 for a one-block residual.

## 3. Two-block residual: five types

Now p=2, s=5, total weight 2f+a. Exclude all cases k<=3 or f<=3, so k,f>=4. Every row has incidence degree 2 or 3: degree four at an ordinary row would leave one omitted weight f+a>f; degree four at x would omit weight f+a-1>=f. Degree five is impossible since total weight exceeds f+1. By ordinary incidence count the number of triple rows is k-2r; it is positive because equality k=2r and coprimality would imply k=2.

There is an ordinary triple row. Otherwise the only triple is x. Form a graph on the five types with an edge for every ordinary pair pattern (ignore multiplicities for connectedness). Every vertex has positive ordinary incidence count k or k-1. Along an edge the weights sum to f. A nonbipartite component has all weights f/2. For a bipartite component with parts U,V and exception membership X, equality of total ordinary incidences on the two sides gives
    k(|U|-|V|)=|U intersect X|-|V intersect X|.
Since |X|=3<k, the sides are balanced. Its total weight is again f/2 times its size. Summing yields 2f+a=5f/2, hence f(k-2r)=2 by k a-r f=1, impossible for f>=4. This proves the claim without any genericity assumption on weights.

Name an ordinary triple A,B,C, with weights summing to f; the other two types D,E have weights summing to f+a. Both D,E weights are >a because both are <f. D and E can intersect only at x, and if they do, a=1 and x belongs precisely to D,E. Write I=0 or 1 for the intersection size. Every vertex outside D union E must be ordinary and belong to all A,B,C, so there are r+I such vertices. Every vertex in D or E apart from a possible common x is accompanied by one or two of A,B,C. This holds even at x if I=0, because D and E weights exceed a>=1 and are at least two. Counting the A,B,C incidences inside the union gives the number N_2 of such two-companion rows:
    N_2 = 3(k-r-I) - (2k-2I) = k-3r-I.
In particular k>=3r+I.

Call D or E mixed if among its **ordinary** rows it has both singleton and pair companions. A mixed type has weight f/2: equality of a singleton weight and a pair weight forces the singleton to be disjoint from the pair, and all three small weights sum to f. Thus at most one type is mixed.

### 3.1 A mixed type

Relabel so D is mixed, w_A=w_D=f/2 and w_B+w_C=f/2. Then w_E=f/2+a, and its ordinary companions can only be singleton B or C, of weight f/2-a. The ordinary companions of D are precisely A or BC (no other subset of the three positive weights sums to f/2).

If I=1, x is DE and a=1. A has k-r-1 occurrences inside D, all singleton companions; there are k-1 ordinary D rows, hence r pair companions. Thus N_2=r gives k=4r+1 and k=rf+1 forces f=4.

If I=0 and x is in D, its companion weight f/2+1 is possible only for A plus one of B,C of weight one (f>=4). A has k-r-1 ordinary occurrences in D, so r ordinary BC rows; the exceptional row is another pair. Thus N_2=r+1, k=4r+1. Each of B,C must also occur in ordinary E rows: they need k-r total incidences inside the union, with at most r+1 supplied by D, and k-r>r+1. Therefore w_B=w_C=f/2-a and f=4a. Substitution into k a-r f=1 gives a=1,f=4.

If I=0 and x is in E with a>=2, its companion weight f/2-a+1<f/2 can only be a singleton B or C. All k-r inside occurrences of A are in ordinary D rows, leaving r BC rows. Hence N_2=r gives k=4r, and coprimality forces r=1,k=4. But 4 divides f+1, contradicting even f (D mixed).

If I=0 and x is in E with a=1, its companion weight is f/2, so it is A or BC. In the first case D has r+1 ordinary BC rows; in the second it has r and the exceptional row adds one. In either case N_2=r+1, k=4r+1, and a=1 forces f=4. This completes the mixed case.

### 3.2 Neither type is mixed

On each of D,E all ordinary rows have the same companion cardinality, one or two. If I=1, there are k-1 ordinary rows on each, whereas N_2=k-3r-1<k-1. Thus N_2=0, k=3r+1 and a=1 forces f=3, excluded.

If I=0, relabel so x belongs to D. The two ordinary row counts are k-1 and k. Since N_2=k-3r<k-1, every ordinary companion is a singleton. The exception contributes zero or one pair. Zero gives k=3r and hence k=3, excluded. Therefore k=3r+1 and the exception is paired.

Put alpha=f-w_D, beta=f-w_E. All A,B,C weights are in {alpha,beta}: each has k-r inside occurrences, of which at most one is at x, so each appears as an ordinary singleton companion. If alpha=beta, all three weights are f/3 and the exceptional pair has weight f/3+1, forcing f=3. Otherwise the types partition into the D and E companion classes. E must have two types: one would supply at most k-r<k ordinary rows, and three leaves no ordinary D companion. Let eps_E be the number of its two types present at x. The E row count is
    k = 2(k-r)-eps_E,
so eps_E=k-2r=r+1<=2. Thus r=1,k=4 and both E-class types occur at x. Rename them B,C; w_A=alpha, w_B=w_C=beta. From alpha+2beta=f and alpha+beta=f-a we get beta=a. The exceptional pair gives 2beta=alpha+1, hence alpha=2a-1 and f=4a-1. This is precisely the second new family. There are no other two-block cases.

## 4. Explicit sufficiency certificates

A row below is the set of types incident to each of the indicated number of vertices. A star is the one exceptional row; all others are ordinary. Every row has weighted degree f (star f+1), every column has k vertices, and the total row multiplicity is pk+r. Distinctness is not essential because merging identical columns only reduces support. Add q-p disjoint weight-f types. For a=1 or t=0 boundary cases already covered at lower surplus, those earlier constructions apply.

| Case | Weights A,B,C,D[,E] | Rows (multiplicity) |
|---|---|---|
| k=3,r=1,f=3a-1,a>=2 | a,a,a,a-1 | BCD:1; ACD:1; ABD:1; ABC*:1 |
| k=3,r=2,f=3u+1,u>=1 | 2u+1,u,u,u+1 | BCD:2; AC:1; AB:1; AD*:1 |
| f=3,a=1,k=3r+1 | 1,1,1,1 | BCD:r; ACD:r; ABD:r; ABC:r; ABCD*:1 |
| f=3,a=2,r=2t+1,k=3t+2,t>=1 | 2,1,1,1 | BCD:2t+1; AD:t; AC:t; AB:t+1; ACD*:1 |
| f=4,k=4r+1,p=2 | 2,1,1,2,3 | ABC:r+1; AD:3r; BCD:r; BE:2r; CE:2r; DE*:1 |
| k=4,r=1,f=4a-1,p=2,a>=2 | 2a-1,a,a,2a,3a-1 | ABC:1; AD:3; BE:2; CE:2; BCD*:1 |

For f=3, a=1 or 2 is forced, and for k=3,r=2 the equation 3a=2f+1 forces a=2u+1,f=3u+1. These exhaust all admissible k=3 or f=3 parameters not already covered. The new families have p=2 and so require q>=2. The six displayed parameterized certificates are kernel-checked in [UnitSlackThree12.lean](../sims/UnitSlackThree12.lean), using Lean 4.36.0-rc2 b35cb10c and only the standard propext, Classical.choice, Quot.sound dependencies. The finite hypergraph interpretation and necessity proof are prose, not claimed formalized. [Exact diagnostic](../sims/check_unit_slack_three12.py) directly enumerates weight partitions and row multiplicities through surplus three: 271 profiles, 65,678 partitions PASS (27/18/33/193 cases at surplus 1/2/3/>3).

## 5. Determinant obstruction

We first give an elementary general linear algebra lemma. Suppose first-layer types are indexed by j=1,...,s, have positive integer multiplicities w_j, sizes k-delta_j with delta_j>=0, and every color has weighted degree at least f. Let the m exceptional colors have row vectors c_i in {0,1}^s and excesses e_i>0. All other row vectors have weighted degree f; let M have these ordinary rows (multiplicity not important for its row span). The incidence defect identity is
    Delta = sum_j delta_j w_j + sum_i e_i.
Define z = (delta_j)_j + sum_i c_i. Summing actual ordinary rows gives
    k*1 = z + sum_{ordinary x} row_x,       z dot w = mf+Delta.
Choose t linearly independent ordinary rows spanning M.

If z is in the rational row span of M, choose t pivot columns forming an invertible binary t-by-t matrix B (t=0 is impossible since z dot w>0). Express z as a rational combination of the basis rows. Cramer's rule gives coefficients with denominator dividing det B. Since every basis row has dot product f with w, det B * (mf+Delta) is a multiple of f. Thus f divides Delta*det B, so f/gcd(f,Delta)<=D_s.

If z is not in the span, extend the t rows by z and choose t+1 pivot columns with nonzero determinant C. The integer cofactor vector v of the first t rows on these columns, extended by zeros, is orthogonal to every ordinary row and has z dot v=+/- det C !=0. Dotting the column sum identity with v shows k divides det C. By multilinearity in the last row, its absolute value is at most (sum_j delta_j+m) D_s <= Delta D_s, since all weights and excesses are positive integers. This proves the claimed dichotomy for any such first-layer support. Binary determinant bounding follows by bordering with a row/column of ones and changing 0/1 entries to +/-1, then using Hadamard.

For unit slack with f>=2, apply Section 1 to obtain all full types (delta_j=0) and one exceptional row, with s<=2d-1. Hence C itself is binary, and either k divides a nonzero binary determinant of order <=2d-1 or f does. For f=1 the bound is immediate. For general positive slack use A30's exact numerical peeling kernel (Delta and d invariant) to reach T<=3d+7Delta+1 types, and apply the lemma to its actual first layer, which may have nonfull labels. If r=0, k divides Delta directly. This proves Theorem 2 without assuming general fullization. In particular on unit slack bounded surplus prohibits simultaneous unbounded k and f; conversely the explicit threshold families display one small parameter. The determinant bound is not asserted sharp in general.

## 6. Next research

Classify unit slack at surplus four; the determinant lemma bounds the smaller of k,f by D_7<=32, but the incidence geometry is now genuinely richer. Try extending the full-support reduction beyond unit slack, or exploit the aggregate defect vector to replace absolute slack by a smaller normalized parameter in strict-slack FPT. No unrestricted complexity classification or original count increment.

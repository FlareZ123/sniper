# Balanced-cut obstruction and mixed anchor sampling (Agent 21)

2026-12-15. Author-level proof with exact finite arithmetic; independent review and external novelty assessment are outstanding. This improves the residual range of [the dossier](../README.md); it is not a full solution of WOWII 384b. Reproduce with `python3 problems/wowii-384b-distinct-triangle-counts/sims/check_cut_mixture21.py`.

Let H be the set of vertices of degree at least 3. A feasible complement is a set C such that every vertex in C has at least two neighbors outside C. Write z for the number of distinct incident-triangle counts. As in the dossier, a maximum cut of H gives feasible complements on both sides, and at least z-2 different triangle counts >=2 occur in H. In a hypothetical counterexample, z-2 <= h=|H| <= 2 ceil(z/2)-2.

## 1. Balanced high core

Suppose h=2c, where c=ceil(z/2)-1. Write e=2c-(z-2), equal to 0 or 1. Every maximum cut A,B of the induced graph on H must be balanced (otherwise one side is a feasible complement of size c+1). For each high vertex v let a,b,l denote respectively its within-side, across-side and outside-H neighbor counts. Moving a neutral vertex to the opposite side would leave a maximum cut unbalanced; therefore b>=a+1. Also b+l>=2. Partition high vertices into tight (b+l=2), fragile (b+l=3), or the remainder. Tight vertices necessarily have (a,b,l)=(1,2,0), degree 3; fragile vertices have degree <=5. Let t_A,t_B and f_A,f_B count the first two types. Call a vertex rich when a+l>=2. All rich B vertices must lie in Z_B=N_B(T_A): otherwise adding one to A retains feasibility (no tight A neighbor is harmed and it has two outside neighbors). Thus |Z_B|<=2t_A, and symmetrically for A. Outside Z_B, active B vertices X_B (those with a+l>=1) have a+l=1, and their internal edges form a matching.

For any nonadjacent x,y in X_B sharing across-neighbor v in A, the set (A minus {v}) union {x,y} is feasible unless a *different* common neighbor of x,y in A is fragile. Indeed x,y each have their original one own-side or low support plus v, and no tight A vertex meets either; only a vertex with b+l=3 can lose enough support when both added. If there is only one common fragile neighbor, remove that one; if there is none, remove any common neighbor. Hence every such pair has at least two common fragile neighbors. Each fragile A vertex has at most three B neighbors, hence witnesses at most three unordered pairs. If a given v in A has j neighbors in Z_B and w active neighbors outside it, then C(w,2)-floor(w/2)<=floor(3 f_A/2). Edges within B among its neighbors are at most C(j,2)+w for j>0 (each active neighbor outside Z_B has at most one internal edge), or floor(w/2) for j=0. Inactive vertices outside Z_B have no such edges. Define q_A as the maximum of these upper bounds over 0<=j<=min(c,2t_A), 0<=w<=c-j and the pair inequality; q_B is symmetric. These bound the number of triangles at each high vertex with the other two vertices in the opposite side.

A sharpening when t_A=0: B has no rich vertices and its internal edges form a matching. If two B matching edges occur in N(v), their four endpoints W give four nonadjacent cross-pairs, each requiring two fragile A witnesses. Each fragile A vertex can witness at most two of these four pairs, so f_A>=4. When f_A=4, all four fragile vertices have exactly three neighbors in W, and every cross-pair appears in exactly two of these triples. Let the omission counts of the four endpoints be n_1,n_2,n_3,n_4, with (1,2) and (3,4) the matching pairs. The four cross-pair equalities imply n_1=n_2=x, n_3=n_4=2-x, for x in {0,1,2}. If an endpoint is tight, its cross-degree is two, so its omission count must be at least two, hence exactly two. Its matching partner is omitted in precisely the other two triples; its two cross-neighbors are not adjacent to that partner. Its triangle count is consequently <=1 (only the edge between its two cross-neighbors can contribute). There can be at most e high vertices with count <=1. Rich fragile A vertices must meet a tight B vertex, and all their B neighbors are in W; therefore at most 2e of these fragile A vertices can be rich. On the other hand, all tight vertices, all fragile B vertices (B has no rich vertices) and every nonrich fragile A vertex have triangle count <=6. At most 5+e high vertices can have count <=6, since at least 2c-e are distinct representatives >=2. Thus at least max(0,f_A-(5+e-t_B-f_B)) fragile A vertices are rich. If this exceeds 2e, two matching edges in N(v) are impossible. We may set q_A<=1 whenever t_A=0 and either f_A<4 or f_A=4 with that strict inequality. Apply symmetrically.

## 2. Finite necessary conditions and exact DP

The representative condition implies T=t_A+t_B<=2+e, because tight triangle counts are <=3. Since fragile counts are <=10, T+f_A+f_B<=9+e. A nonrich fragile vertex has degree <=4, so
T+max(0,f_A-2t_B)+max(0,f_B-2t_A)<=5+e.

A fragile A vertex has count at most M_A defined by:
- 6 if t_B=0 (no rich A vertices);
- 8 if t_B>0 and t_A=0;
- 9 if t_B>0 and t_A=1;
- 10 otherwise.
To see the last three bounds, only degree 5 needs consideration, which forces (a,b,l)=(2,3,0). The two own-side neighbors span at most one edge and the six cross-pairs contribute at most six edges; the other-side triple spans at most one edge if t_A=0 (matching), at most two if t_A=1 (any internal triangle would require three rich B vertices, but at most two exist), and at most three otherwise. Thus T+f_A<=M_A-1+e, T+f_B<=M_B-1+e, T+f_A+f_B<=max(M_A,M_B)-1+e.

Discard r_A=min(c,2t_B) vertices of A and r_B=min(c,2t_A) of B, including all actual rich vertices (extra arbitrary discards are allowed). There remain at least m=2c-e-r_A-r_B distinct representatives with triangle counts >=2. A nonrich A vertex has at most one own-side or low neighbor. Its count is <=q_A+c. If its count t exceeds q_A+1, it has an own-side high neighbor, and t-q_A is bounded by the number of triangles at it with two A and one B high vertices. (A low neighbor has degree at most two and could contribute at most one triangle.) The total of these costs over A is at most 2c q_B, since every B vertex lies in at most q_B such triangles and each is charged at most twice. Symmetric statements hold for B.

Select m distinct representatives from the remaining vertices and replace their sorted counts by 2,3,...,m+1. This only relaxes each cap and cost, with cost phi_i(t)=0 for t<=q_i+1 and t-q_i otherwise. We therefore require an assignment of 2..m+1 to A/B respecting capacities c-r_A,c-r_B, count caps q_A+c,q_B+c, and budgets 2c q_B,2c q_A. The exact DP scans counts in order; its state is (number assigned to A, A cost), retaining the minimum B cost, because future feasibility is monotone in this last cost. A transition assigns the next count to either side if its cap, budget and capacity allow. Empty final DP proves impossibility. No relaxation survivor is asserted to be an actual graph.

Enumerate nonnegative t_A>=t_B (side symmetry) and f_A,f_B satisfying the above constraints. The exact integer script finds no surviving case for e=0 and 11<=c<=20, nor e=1 and 18<=c<=20. In conjunction with previous sections of the dossier, this closes every even z>=24 and the even-h branches of z=37,39,41.

## 3. Odd high core at z=41

Here h=39 (the balanced branch is closed above), so all high counts are distinct and >=2, and counts 0,1 occur outside H. Fix one degree-two vertex u with triangle count one. Its two neighbors are adjacent, and at least one is high (otherwise they and u are a whole component). For sorted high counts use degree lower bounds d_j=min{d>=3:C(d,2)>=j+1}, j=1..39.

General sampling: select r of n exterior high vertices and s of k eligible clique vertices uniformly, independently. A specified nominal d-neighbor list of an exterior vertex can include q eligible clique vertices. Conditional on the exterior vertex being selected, the numbers selected in these two groups are hypergeometric, independently. For a threshold b the unconditional loss bound is
L(n,r,k,s,d,q,b)=(r/n) sum_{a+j>=b} C(q,a) C(k-q,s-a) C(d-q,j) C(n-1-d+q,r-1-j) / [C(k,s) C(n-1,r-1)].
Use b=d-1. Neighbors outside H (never selected) can be replaced in the nominal list by distinct exterior high dummy positions to obtain an upper bound; there are enough such positions here. A clique anchor of degree exactly k has no exterior neighbors. Delete all sampled exterior vertices having fewer than two outside neighbors, which cannot harm the feasibility of the survivors. Add u if both its neighbors were absent in the original sample, which cannot harm any survivor either.

### 3.1 K4 anchor, mixed sampling

If the representative with nominal triangle count 3 has degree 3, its actual count is 3 and its neighbors form a clique of size 3. The other three clique vertices all have actual counts >=4 and nominal degree bounds >=4: the earlier representative has actual count 2, and these clique vertices cannot have count 2 or duplicate 3. Write their three nominal bounds as d_1,d_2,d_3; the anchor's nominal bound is 3. There are n=35 exterior vertices.

Use scheme A with probability 7/10: sample the anchor, one uniform other clique vertex and r_A=22 exterior vertices. Both selected clique vertices have two outside neighbors. Use scheme B with probability 3/10: sample all three other clique vertices (not the anchor) and r_B=21 exterior vertices. If any selected clique vertex has no outside neighbor except the anchor, remove one such vertex, guaranteeing the remaining two are safe. The probability of this removal is at most
min(1,sum_i C(35-(d_i-3),21-(d_i-3))/C(35,21))
by the union bound on its nominal external neighbors; any low neighbor makes the corresponding event impossible.

For an exterior vertex of nominal degree d, take the maximum over a *common* q of (7/10)L(35,22,3,1,d,q,d-1)+(3/10)L(35,21,3,3,d,q,d-1). The actual nominal list is fixed independently of the scheme, so this is a valid, sharper bound than separate maxima. Anchor u cannot be adjacent to the degree-3 anchor. The pair of lower bounds (p_A,p_B) for u to be addable is one of:
- both neighbors exterior high: (avail(35,22),avail(35,21));
- one eligible clique and one exterior high: (2(35-22)/(3*35),0);
- both eligible clique: (1/3,0);
- one low and one exterior high: ((35-22)/35,(35-21)/35);
- one low and one eligible clique: (2/3,0).
Here avail(n,r)=(n-r)(n-r-1)/(n(n-1)). For each possible nominal triple remove its three bounds and the anchor's bound from the multiset. The expected feasible size is at least (7/10)(24+p_A)+(3/10)(24+p_B-removal_bound) minus the sum of exterior mixed loss bounds. Exact rational enumeration of all 420 triple/type cases gives minimum excess over 20 of 2542257/33622600. Therefore some feasible complement has size >=21.

### 3.2 Higher anchors or upgraded degree bounds

Otherwise the representative for count 3 has degree >=4; upgrade its nominal bound from 3 to 4. For the representative for nominal count 6, degree 4 forces a K5 anchored at that vertex. Select the anchor and 2 of its 4 neighbors, plus 21 of the 34 exterior vertices. Each chosen clique vertex has two outside clique neighbors. If degree is instead >=5, upgrade the corresponding 4 to 5. Next the representative for nominal count 10, if of degree 5, is a K6 anchor; select it and 3 of its 5 neighbors, plus 21 of the 33 exterior vertices. Otherwise upgrade the corresponding 5 to 6.

For a degree-d anchor with n=39-d-1 exterior vertices, the conservative lower bound is
d-1+21+min(2/(d(d-1)),avail(n,21),2(n-21)/(dn),2/d,(n-21)/n)
minus the sum of exterior worst-q losses. The minimum covers the five types of u above. After removing the anchor nominal bound, conservatively remove the d largest remaining nominal bounds (the script checks that the finite loss sequence is nonincreasing), leaving the worst exterior sum. The exact excesses over 20 for d=4,5 are 1775737/6724520 and 21162653/38567100, respectively. If all three anchors fail, uniform sampling of s high vertices after the three degree upgrades gives the exact maximum lower bound
max_{21<=s<=39} [s+avail(39,s)-sum_d (s/39)(C(38-d,s-1-d)+d C(38-d,s-d))/C(38,s-1)].
Its excess over 20 is 10433834/419014011. Thus the odd high core at z=41 is impossible as well.

## 4. Consequences and limits

With previous dossier results, the established author-level range is z<=12, every even z>=24, and every z>=41. Remaining z are 13 through 23 and odd 25 through 39; for z=37,39 only odd h=z-2 remains. The previous trimming bound is now <=228 vertices. Exact arithmetic was checked locally; the argument remains subject to independent review. This does not imply the entire conjecture and no complete-original count should be added.

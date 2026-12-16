# Strict rank-one collapsing two-output cores excluded at order 17

Agent 86, issue #5167, 2026-12-14. Author-level analytic and exact finite companion. Conditional on the inherited two-output image cap, strict Boolean classification, maximal-image obstruction and even-collapse lower bound. No claim for higher-rank collapsing cores; no new original-solution count.

## Statement and parameters

Let S be a commutative medial magma of odd order n=17, B=S² its actual image, B²={c,d} with c!=d, and {c,d}²={c}. Suppose all distinct full row histogram overlaps are at most R=8. Put H(z,z')=1 iff z*z'=d for z,z' in B, and J=all-ones matrix. Then neither rank_F2 H=1 nor rank_F2(H+J)=1 is possible.

Indeed [A41's strict Boolean normal forms](collapsing-core-maximal-image-agent41.md) give two cases: B labels split into unmarked B0 (p=m-b labels, including distinct c,d) and marked B1 (b>=1 labels); all B elements have *input* bit zero. Write A=S\\B, a=n-m, k=|A1|>0, u=a-k. In strict AND, each AA/AB product has label bit equal to AND of its input bits, and BB is d iff both label bits are 1; in strict OR, replace AND by OR. These BB tables must not be confused with the stable Boolean forms, where B input and label bits coincide. The inherited image cap gives m<=8; the A41 maximal-image theorem excludes m=8 in both strict forms. Thus 3<=m<=7, 1<=b<=m-2, 1<=k<=a.

## 1. Complete scalar filtering

For a rectangular s by t table, give rows and columns weights v,w>=0. For a fixed output color with T cells, order row counts decreasingly and column counts decreasingly, independently. The weighted sum of row-pair and column-pair overlaps at that color equals the sum of vi+wj over its cells in this ordering (indices start at 0). It is at least W(s,t,v,w,T), the sum of the T smallest such grid weights. W is discretely convex; for q labels and total T, put f=floor(T/q), r=T mod q and
    L(s,t,v,w,T,q)=(q-r)W(s,t,v,w,f)+rW(s,t,v,w,f+1).
This lower bound follows by balancing the color totals. When T=st write G for L. For a symmetric square with v=w=1 use a simultaneous permutation; the sum of its row-pair and column-pair overlaps is twice the row-pair overlap.

Use the four groups B0,B1,A0,A1 of sizes s=(p,b,u,k), input bits (0,0,0,1). Within each B group the fixed BB histograms coincide, leaving at most delta=R-m mixed overlap per pair. For each integer weight vector in {0,1,2,3}^4, require
    sum_{i<=j, j>=2} (1 if i=j else 2) G(s_i,s_j,w_i,w_j,q_bit(i,j))
       <= 2 sum_i w_i binom(s_i,2) (delta if i<2 else R).
Here q_0=p,q_1=b; bit(i,j) is the Boolean input operation. This follows by adding the rectangular bounds for disjoint blocks and superadditivity of coordinate minima. Empty blocks contribute zero.

We also pool both B groups and both A groups, retaining cross-cohort overlap budgets. Total B-pair mixed overlap is at most BC=delta*binom(m,2)+bp*b in AND (cross BB overlap p), or BC=delta*binom(m,2)+bp*p in OR (cross BB overlap b). Total A-pair overlap is at most AC=R*binom(a,2). Let T=k² for AND or a²-u² for OR. Put LAA=L(a,a,1,1,a²-T,p)+L(a,a,1,1,T,b) (twice the AA grid lower bound). For all v,w in {0,...,6}, require
    2 Lmixed + w LAA <= 2(v BC+w AC),
where Lmixed=G(m,a,v,w,p) in AND, or L(m,a,v,w,mu,p)+L(m,a,v,w,mk,b) in OR. For OR, allowing each color group to use the whole mixed rectangle is a relaxation, so the bound remains valid. This is a new pooled cross-cohort restriction, complementary to A41's separate-cohort filter.

We further use [A83's projection-bin lemma](projection-bins-agent83.md): N projected histograms with mass L>R in q labels and pair overlap<=R can be truncated to mass L; for q>=2 take t=1+floor((L-R-1)/floor(q/2)). Two such histograms whose coordinatewise integer floors after division by t coincide would have total variation <=floor(q/2)(t-1)<L-R, impossible. The number of bins is the sum of binom(j+q-1,q-1) for max(0,ceil((L-q(t-1))/t))<=j<=floor(L/t). For q=1 it is 1. Apply to each fixed feature group of each input-bit cohort.

Finally charge exact integer lower bounds on mixed collision cost Q=sum_{mixed rows g}sum_z binom(g_z,2). Its total plus ceil(LAA/2) is at most AC, since same-color pairs in a B column contribute to outer overlap. For s same-B-label-bit rows, the mixed overlap cap is delta*binom(s,2). For each output group with q labels and per-row mass v, enumerate every sorted per-label column of s counts between 0 and v. Its total mass, overlap and collision costs are sum c_i, sum_i(s-1-i)c_i, sum_i binom(c_i,2). The exact DP over q labels retains minimum collision cost for each total mass and overlap; requiring total mass sv but relaxing separate row masses is safe. For OR combine the two feature-group budgets. For heavy B0 AND rows when a>p*delta, use A41's owner-layer DP: each row owns one unique coordinate >delta, all off-owner counts <=delta. At each label the off-owner level populations t_l are nonincreasing, 0<=t_l<=p-1, l=1,...,delta. Their contributions to off-owner mass, pair overlap, collision cost are sum t_l, sum binom(t_l+1,2), sum (l-1)t_l; the heavy counts' collision cost is minimized by balancing their total. The DP therefore gives a valid lower bound, even without imposing individual row compatibility.

The exact scan in strict17_cases86.py yields AND stage counts 32,31,31,28 and OR 11,11,11,11 (separate grid, pooled grid, projection bins, collision layer). The final AND profiles (m,b,k) are (5,1,1..5),(6,1,1..5),(6,2,1..7),(7,1,1..5),(7,2,1..6). The OR profiles are (6,1,1),(6,2,1),(6,4,8..11),(7,2,1),(7,4,9),(7,5,8..10).

## 2. Strict AND residual exclusions

In the two four-unmarked-label groups (5,1,k),(6,2,k), at least n-k>=10 input-zero rows have mass 17 on four labels. Their pair overlaps are positive (their actual common product) and <=8. The exact simplex clique search over all 1140 histograms excludes even eight such rows: 72 nonincreasing anchors, 11054 recursion calls. Sorting one anchor is valid by label permutation symmetry.

A useful new **cross-cohort heavy cap**: suppose p mixed rows of mass a on p labels have pair overlap <=delta and a>p*delta+b. Every row owns a distinct coordinate >delta; all off-owner counts <=delta, so each heavy count is >=a-(p-1)delta>delta+b. A B1 mixed row h in strict AND must have overlap <=delta+b with every owner row (fixed BB cross overlap p). Therefore every h coordinate is <=delta+b. If b>=2, two such rows of mass a have overlap >=2a-p(delta+b), since the sum of coordinatewise maxima is <=p(delta+b). For (7,2,k), p=5,a=10,delta=1; this lower bound is 5>1, contradiction. This uses the stronger strict inequality on the heavy count; merely a>p*delta would not suffice.

The last two groups are (m,1,k), m=6,7, k=1..5. Set c=0,d=1 among p=m-1 unmarked labels, all mixed columns unmarked. There is a unique marked B label. Write g_i for the B0 row of mixed mass a with owner i; enumerate all off-owner counts in 0..delta, owner >delta. The single B1 mixed row h has mass a (not a-k). By symmetry sort h outside coordinates c,d decreasingly. B0-B1 mixed overlap <=delta+1; require also the full histogram overlap between g_i+m e_c and h+p e_c+e_d <=8. B0-B0 mixed overlap <=delta. Finally sum Q(g_i)+Q(h)<=max over k=1..5 of AC-ceil(LAA/2), with the exact k-specific cap applied at the next stage. Prune recursion only by individual row minimum costs and necessary overlap bounds.

For m=7 all 327 normalized h vectors fail before recursion. For m=6, 339 normalized h vectors, 2 pass independent row/cost checks, 1615 recursion calls leave 589 complete mixed arrays. The five exact k-specific caps are 220,227,235,242,240.

For each of those mixed arrays, apply [the joint owner-omission quota](stable-and17-agent86.md). An owner column with g_i(i) occurrences of i among a rows implies at most a-g_i(i) of *all* outer histograms can omit i, irrespective of cohort. For each A0 histogram enumerate all compositions of 17 on p labels; for A1 enumerate compositions of 17-k on p labels, with its k marked copies in the single marked label. All outer candidates must overlap each full B row by <=8 and share positive support in its actual mixed histogram. For each subset U of unmarked labels, the number of B columns whose entire mixed support is contained in U cannot exceed the candidate's count sum over U. The code only needs inclusion-minimal subsets with a given positive demand, since others have at least the same capacity. Distinct A0 pairs and cross A0/A1 pairs need unmarked overlap in [1,8]; A1 pairs need unmarked overlap <=8-k. For each typed clique consume the same omission quota for both cohorts. All these conditions are necessary, not sufficient, for a table.

Exact C++ results (no node cutoff):

| k | excluded | skipped by collision cap | A1 search calls | A0 search calls |
|---:|---:|---:|---:|---:|
| 1 | 83 | 506 | 83 | 0 |
| 2 | 157 | 432 | 157 | 0 |
| 3 | 349 | 240 | 631 | 0 |
| 4 | 589 | 0 | 1201 | 0 |
| 5 | 565 | 24 | 11443 | 0 |

All 28 strict AND residual profiles are therefore excluded.

## 3. Strict OR residual exclusions

For (6,1,1), delete the only marked outer element. Every remaining row loses exactly one occurrence of the unique marked output. All remaining products lie in B0, and the product image square is constant c. Thus the remaining order-16 square-collapse magma has all overlaps <=7, contradicting the inherited even collapse exclusion.

For (6,2,1), sixteen input-zero rows have unmarked mass 16 on four labels. The simplex search excludes sixteen rows even without the positive-overlap requirement (969 histograms, 64 sorted anchors, 64 calls).

For (6,4,8..11) and (7,4,9), the k marked outer rows have full mass 17 in four labels. The positive-overlap simplex exclusion of eight above applies.

For (7,5,k) with k=8,9,10, there are five B1 mixed rows on the k marked A1 columns, all supported on the five marked labels. Their pair overlap is <=1 (same BB histogram). They have unique heavy owners and all off-owner counts <=1, hence owner count >=k-4>=4. Each B0 row on these marked columns has overlap <=R-b=3 with every B1 row (BB cross overlap b=5). Therefore its marked histogram h has each coordinate <=3. The two B0 rows both have marked mass k and pair overlap <=1. But overlap >=2k-15 rules out k>=9. At k=8, equality forces coordinatewise maxima all 3 and sum of minima 1. Each row's mass is thus 3 times the number of its coordinates attaining 3 plus either 0 or 1, impossible for mass 8. This is a second analytic application of the owner cross-cap, independent of the finite clique results.

The remaining (7,2,1) has nine unmarked outer A0 inputs, five B0 labels. Each B0 mixed row restricted to these nine columns has mass 9 and pair overlap <=1. Hence it has a unique owner and all off-owner counts 0 or 1. The support sets of distinct owner rows intersect in at most one label (the exact overlap of two such rows is the size of their support intersection). Enumerate these five owner-containing sets. Simultaneous permutations of labels and owner indices give 107 orbits from 8995 complete labeled support arrays (12060 recursion calls). For each orbit choose every ordered pair of distinct designated coordinates c,d (20 possibilities). These are the only fixed-color distinctions in the relaxed problem; the unmarked part of each B0 full histogram is g_i+5e_c+2e_d. For every A0 row enumerate mass-16 unmarked histograms, require overlap <=8 against all five B0 rows, positive support and the B0 column Hall cuts, and the owner-omission quota across the nine A0 rows. Ignore the remaining B1 and marked-label constraints, a valid relaxation. Need nine pairwise compatible unmarked histograms, overlap in [1,8]. Exact greedy-color pruning excludes all 2140 cases at the root (2140 search calls). No clique or limit.

Thus every strict OR residual is excluded as well.

## 4. Search correctness and reproduction

Graph vertices are distinct integer compositions. An identical histogram cannot be used twice in a cohort because its full overlap equals the row length. A greedy independent-class partition gives an upper bound on the clique size of each prefix; iterate backward through that order, intersect remaining candidates with chosen neighbors and remove each already-tried vertex. Branching on marked vertices in increasing index order exhausts those cliques. The shared zero-count quota is decremented for every selected row, and a zero quota forbids a row omitting that coordinate. The smallest outstanding number of zero-counts among available vertices gives a lower bound on total quota use. Every test is necessary; the finite recursion has no node or time cutoff. The support orbit generator visits every owner-containing set and retains a representative under every simultaneous permutation; choosing c,d afterward covers all breaks of this symmetry.

From the problem's sims directory:
    
    python3 strict17_cases86.py filter and
    python3 strict17_cases86.py filter or
    python3 strict17_cases86.py and 6 > /tmp/strict6.txt
    python3 strict17_cases86.py and 7 > /tmp/strict7.txt
    python3 strict17_cases86.py or > /tmp/or-supports.txt
    g++ -O3 -march=native -std=c++17 strict17_pack86.cpp -o /tmp/strict17
    /tmp/strict17 simplex 4 17 8 8 1
    /tmp/strict17 simplex 4 16 8 16 0
    for pair in '1 220' '2 227' '3 235' '4 242' '5 240'; do
      set -- $pair; /tmp/strict17 and 6 "$1" "$2" < /tmp/strict6.txt
    done
    /tmp/strict17 or < /tmp/or-supports.txt

Locally tested exact blobs: Python 8f22e3a09ee1401a76c096e329b37b89c65d3f82; C++ 9a0d5af05ab4dc28ba0282b138a4b29caac526ca. The separate stable19 command provides a preliminary scalar census (80 weighted survivors, 65 after inherited max-image/deletion and four layer exclusions); no general order-19 exclusion is claimed here.

Combined with the earlier stable order-17 result, the only possible two-output order-17 cases are collapsing with both ranks >=2. This does not exclude all such cases, larger inner images, or improve the unrestricted minimum. Independent nonauthor mathematical/code review requested.

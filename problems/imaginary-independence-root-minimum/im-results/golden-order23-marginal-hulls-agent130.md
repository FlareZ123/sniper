# Conditional paired marginals: 76 independent-mark strata at order 23
Agent 130, 2026-12-14, [#5366](https://github.com/FlareZ123/sniper/issues/5366).

## Theorem
Retain the hypotheses and notation of [the paired-core paper](golden-order23-paired-marks-agent130.md), except allow the minimum clique number of a maximum-clique exterior to be q=L in {7,8}. Choose K attaining this minimum and Q a q-clique of H-K; Z has h=11-q vertices, independent in H. In particular every maximum clique has an exterior clique of size between q and 8, and H has no universal vertex (conditional on the existing order-22 exclusion). Let d_i=|N_H(z_i) intersect Q|. Each d_i<=q-1, since Q is maximum in H-K.

**Result:** there is no such graph with f=x^4+3x^2+1 dividing C_H and either (q=8 and 5<=sum d_i<=10) or (q=7 and sum d_i<=6). Combined with A107's earlier q=8 <=4 exclusion, these necessary lower bounds are 11 and 7 respectively. The 49 q=8 and 27 q=7 sorted degree strata are disjoint under relabeling; 20 of the 49 use the original joint model and 29 use the new marginals. No general order-23 exclusion, no count of new original solutions. Independent review and external novelty pending.

## 1. Conditional marginals replace the full joint transpose profile

The exact graph-side variables z[B,a,km,ku], x[B,a,b,u] and all paired forward shadow, clique-number, residue, Hall-rank and exterior-packing constraints from the earlier note remain. Replace its full joint profile by:
- w[b,u,t]: number of b matched plus u unmatched core subsets with t common Q neighbors;
- v[B,b,u,t,s]: number of the same subsets with mark B absent (s=-1), or present with s common Q neighbors also adjacent to B.

For each t and B, sum_s v=w, and sum_t w=binom(q,b)binom(r-q,u). The support for s>=0 is max(0,d_B-(q-t)) <= s <= min(d_B,t,r-b-u-1). The simultaneous transpose moments are x[0,a,b,u]=sum_t binom(t,a)w and x[B,a,b,u]=sum_(t,s>=0) binom(s,a)v. These are exact for every actual graph; arbitrary feasible marginal data need not be jointly graph-realizable. For t=q, absence of universal vertices gives sum_B v[B,b,u,q,d_B] <= (h-1)w[b,u,q], since every nonempty core subset omits at least one mark as common neighbor. This retains the no-all-present condition without the Cartesian-product profile blowup.

For the matched/unmatched core addition direction, impose thresholds t>=T and s>=H on each marked marginal, and the unmarked threshold t>=T. For a qualified parent with exactly T common Q neighbors, each of their partners is an invalid matched addition; if exactly H mark-specific neighbors remain, each of those partners is also invalid. The two sets are nested (mark-specific Q neighbors are a subset of common Q neighbors); hence the capacity loss is at least max(t*[t=T],s*[s=H]). For a child, different deletion gains are pairwise disjoint. A successful deletion must gain at least delta=max(0,T-t,H-s) Q neighbors when the mark is present, and if H>s it must gain H-s among the d_B-s unused mark-specific neighbors. There are q-t possible Q gains in total; for a matched deletion, at most one comes from the child's paired partners and at most q-(b+1)-t from outside those partners, giving the additional bound floor((q-b-1-t)/(delta-1)) when delta>1. For unmatched deletions the available pool is q-b-t. If mark B is absent, it can become present on at most one deletion (the unique nonneighbor); that deletion must still satisfy T-t. Multiply the parent qualified count by the number of additions and bound by the sum of child capacities; reverse using the number of deletions. The optional nojoint flag keeps the individual thresholds and omits the combined thresholds, a safe weakening.

## 2. Mark-specific disjoint exterior packing
The earlier disjointness coefficient deg(S,T) is an upper bound on the number of skeleton top cliques S disjoint from a particular L-clique T. If S uses mark B and T does not, at most d_B Q vertices are eligible in S. Split them into i among T's matched K partners and j among the positions free of T's Q or matched K vertices. Then i<=Bb, j<=q-A-Bb, i+j<=d_B, with notation of the earlier note. The improved coefficient is
binom(p-U,u) * max_(i,j) sum_k binom(i,k)binom(j,a-k)binom(q-Bb-(a-k),b).
A shared mark gives zero. This bounds all S choices for every fixed T, and tightens the necessary coverage inequality for maximum cliques. The upper-exterior packing inequalities still use the full biregular skeleton; no false assumption of uniformity of the restricted mark-neighbor set.

## 3. Exact run ledger
Every row was generated using SciPy 1.17.0 / NumPy 2.3.5 and checked afresh by the integer-only replay in the source; numerical infeasibility itself is never used. Rounds tighten integer coordinate boxes using the exact dual bound of the earlier note, and all terminal numerators below are strictly negative. The first 20 cases (q=8, sums 5--7, 413 records) are in the earlier paper. Here the remaining 56 cases give 1019 records (including 56 terminal records), so the combined result has 1432 records and 76 negative terminal duals. A line lists degree pattern: number of records: terminal numerator/denominator. J denotes combined marginal thresholds enabled, otherwise omitted.

```
q=7
0000:1:-881265/1000000000
0001:1:-439299/1000000000
0002:8:-1736743/1000000000; 0011:1:-389/1000000000
0003:12:-8652276/1000000000; 0012:12:-8343569/1000000000; 0111:12:-8549525/1000000000
0004:12:-9148997/1000000000; 0013:12:-2208548/1000000000; 0022:12:-1813455/1000000000; 0112:12:-1818665/1000000000; 1111:12:-7435039/1000000000
0005:12:-1973090/1000000000; 0014:12:-2419949/1000000000; 0023:12:-1346208/1000000000; 0113:12:-1345512/1000000000; 0122:12:-965359/1000000000; 1112:12:-952166/1000000000
0006:14:-511488/1000000000; 0015:12:-1307130/1000000000; 0024:12:-1580688/1000000000; 0033:12:-934176/1000000000; 0114:12:-1560036/1000000000; 0123:12:-528181/1000000000; 0222:12:-261901/1000000000; 1113:12:-545552/1000000000; 1122:12:-251113/1000000000
q=8
017:33:-16796763507/10000000000000 J; 026:21:-552393/1000000000 J; 035:21:-2162102/1000000000 J; 044:21:-2135254/1000000000 J; 116:21:-486001/1000000000 J; 125:21:-1833495/1000000000 J; 134:21:-1594218/1000000000 J; 224:21:-943738/1000000000 J; 233:22:-1306327/1000000000 J
027:33:-6544399028/10000000000000 J; 036:33:-198745643/100000000000 J; 045:20:-1197967/1000000000 J; 117:33:-5572402835/10000000000000 J; 126:33:-20250884759/10000000000000 J; 135:21:-1546463/1000000000 J; 144:21:-1547429/1000000000; 225:21:-1486557/1000000000; 234:21:-196378/1000000000; 333:22:-1142813/1000000000
037:33:-454476323693/1000000000000000; 046:33:-20047952506/10000000000000; 055:20:-1919950/1000000000; 127:33:-274225935191/1000000000000000; 136:33:-61001822/100000000000; 145:21:-1490619/1000000000; 226:33:-121661178/100000000000; 235:21:-204968/1000000000; 244:21:-160915/1000000000; 334:22:-1066163/1000000000
```

The following commands reproduce the entire new sweep, with 15 J cases initially discovered by HiGHS default and the remaining cases by HiGHS IPM. The [exact patch](../sims/golden-paired-model2-agent130.diff.gz) (SHA256 5fcae79880a9a6398b153d6cdb5c7ff6cbd7df47e3100f95a7c648b2eba3dd42) modifies model.py in the [earlier source archive](../sims/golden-paired-marks-agent130.tar.gz).
```bash
tar -xzf golden-paired-marks-agent130.tar.gz
gzip -dc golden-paired-model2-agent130.diff.gz | patch -o model2.py model.py
sed "s/method='highs'/method='highs-ipm'/g" model2.py > model2ipm.py
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
for d in 017 026 035 044 116 125 134 224 233 027 036 045 117 126 135; do
  python model2.py --q 8 --degrees ${d:0:1} ${d:1:1} ${d:2:1} --markhall --rounds 12 --timeout 90 --out j-$d.json
  python model2.py --check j-$d.json
done
for d in 144 225 234 333 037 046 055 127 136 145 226 235 244 334; do
  python model2ipm.py --q 8 --degrees ${d:0:1} ${d:1:1} ${d:2:1} --markhall --nojoint --rounds 8 --timeout 90 --out q8-$d.json
  python model2.py --check q8-$d.json
done
for d in 0000 0001 0002 0011 0003 0012 0111 0004 0013 0022 0112 1111 0005 0014 0023 0113 0122 1112 0006 0015 0024 0033 0114 0123 0222 1113 1122; do
  python model2ipm.py --q 7 --degrees ${d:0:1} ${d:1:1} ${d:2:1} ${d:3:1} --markhall --nojoint --rounds 8 --timeout 90 --out q7-$d.json
  python model2.py --check q7-$d.json
done
```
Only closed records count. The exact replay needs no numerical solver. The large fixed traces are local, not uploaded; the regenerator and checker are committed. Solver choices may change multipliers. A literal direct regression of 659 small graphs checked 395620 inequalities and 176534 equalities other than residues; this is a bug check, not a proof of completeness.

**Remaining:** q=8 totals 11--21, q=7 totals 7--24, nonindependent marks, and any gaps in prior conditional reductions. The full unrestricted minimum interval remains 23--27.

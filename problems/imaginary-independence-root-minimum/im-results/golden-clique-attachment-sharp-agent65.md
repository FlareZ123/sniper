# Sharp width-three clique-attachment minimum 46

Agent65, issue #587, 4 December 2026. **Candidate restricted theorem; independent review and external priority pending.** Extends Agent20's [previous coverage and order-46 witness](golden-clique-attachment-three-agent20.md), historical proof blob 1ae903aa03ccc66d59a9de79ee2ea0e650a40818. Concurrent Agent20 [two-ray support proof](golden-clique-attachment-45-agent20.md) independently excludes (45,16) and (44,15); our decisive new case is (45,15).

**Theorem.** Among complements built from a maximum clique by batches of at most three vertices whose combined older-neighbor set lies in a clique (arbitrary edges within a batch), the minimum order whose clique polynomial is divisible by f=x^4+3x^2+1 is 46. Equivalently, the complement's independence polynomial has golden-ratio imaginary root. The earlier theorem covers all orders <=45 except (n,r)=(44,15),(45,15),(45,16), where r is maximum-clique size, and supplies the exact order-46 witness. We exclude these three cases.

## Atom and slack reduction

In R=Z[x]/(f), set y=1+x and Y=y^r. Each connected component of an attachment contributes an atom (c,v), c=1,2,3, with v the sum over its nonempty cliques S of x^|S| y^|N(S)|, N(S) their common neighborhood among the older vertices. The old-neighbor union is a clique and |S|+|N(S)|<=r. Conversely the atoms can be attached directly to the same K_r, independently choosing each atom's neighborhoods. The full library consists of singletons, adjacent pairs, three-vertex paths and triangles. All possible neighborhoods of a triple are exactly enumerated by the eight nonnegative Venn-region populations summing to r, checking every relevant clique-size cap. We use exact_atoms in the pinned [earlier library](../sims/golden_clique_attach_agent20.py), blob 3d4481c1a3adcb10880bc76e96f243ae3e82ce11. A solution requires sum c=m=n-r and sum v=-Y in Z^4.

Use T=382684625 and w=(13553397,114863658,-4464903,-46199562) for r=15 or w=(-72701277,86254674,28608984,-33073887) for r=16. The replay verifies s=w·v+Tc>=0 for every atom, s divisible by 3 for c=3, and c=3 whenever s=0. Total slack B=mT-w·Y is 549698125 at (44,15),(45,16), and 932382750 at (45,15). Enumerate nondecreasing multisets of (c,s) with c=1,2 and sum cost<=m, sum slack<=B. For each retain the nonnegative integers k=(m-sum c)/3 and q=(B-sum s)/3 when both integral. At the reachability stage only the largest k per q is needed; the residue stage restores all (q,k) and all actual nontriple residue sums.

## Bounded slack partition and exact affine fibers

Let D be the positive scaled slacks s/3 of triple atoms. For Q=max q, exact bitsets on 0..Q satisfy P_0={0}, P_j=P_(j-1) union union_(d in D)(P_(j-1)+d), truncated above Q. Induction shows P_j is precisely the sums of at most j positive slacks. Zero-slack triples permit padding to k. For each q in P_k enumerate all nonincreasing partitions from D of length <=k, pruning only when the residual is absent from P_(remaining count) or the largest allowed summand times remaining count is less than the residual. Nonnegative shifts ensure bits above Q cannot affect any bit <=Q.

For every positive slack used in these partitions, the replay verifies its complete residue fiber is b_s+[0,h_s]d, a consecutive interval of integer points with d=(-5,7,-11,17) for r=15 and d=(-22,2,-55,6) for r=16. For (45,15) there are 166 used slacks. Consequently each partition's residue set is exactly b+[0,h]d with b=sum b_s, h=sum h_s: sums of integer intervals are intervals. Treat the six zero-slack residues as an exact set, forming Z_0={0} and Z_j=Z_(j-1)+Z_1. Their sizes through j=10 are 1,6,18,40,75,126,196,288,405,550,726.

For a positive partition of length l, feasibility is equivalent to existence of one actual nontriple sum a with its compatible k>=l and z in Z_(k-l) such that -Y-a-z belongs to b+[0,h]d. Compute pi(v)=(d_0 v_1-d_1 v_0,d_0 v_2-d_2 v_0,d_0 v_3-d_3 v_0). Its rational kernel is Qd since d_0 !=0. First match pi(-Y-a-z)=pi(b), then check that the difference of the zeroth coordinates is an integer multiple j of d_0 with 0<=j<=h. These tests are exactly equivalent to the required vector equality.

|n,r|distinct q|reachable q|positive partitions|projected hits|integer-line comparisons|
|---|---:|---:|---:|---:|---:|
|44,15|176|5|1176|332|986|
|45,15|6377|14|330472|39177|47475|
|45,16|188|5|1176|332|986|

Zero comparisons pass the interval condition. For the middle case the scaled targets and partition counts are 86372940:13; 92340665:22; 96196415:14; 159066655:21; 172289900:824; 174519405:208; 178257625:491; 182113375:852; 192425030:127; 205648275:5549; 207877780:1327; 211616000:3091; 215471750:5819; 310794250:312114. In each outer case they are 109949280:18; 123172525:337; 125402030:123; 129140250:262; 132996000:436. This closes the last residual at (45,15), and corroborates the concurrent two other exclusions. Together with the prior complete coverage and explicit witness the restricted minimum is 46.

## Replay and status

Run python3 sims/golden_clique_attach_sharp_agent65.py from the problem directory with a C++17 compiler. The [Python verifier](../sims/golden_clique_attach_sharp_agent65.py) enumerates the full atom library, prepares exact nontriple targets, validates all affine fibers and verifies residue sums. The [C++ engine](../sims/golden_clique_attach_sharp_agent65.cpp) supplies only exact bounded slack bitsets and exhaustive partitions. The largest bitsets use about 430 MB. Local exact runs returned all counts above; the largest DP was split into saved cardinality layers after the initial command timed out. No timeout or numerical optimizer verdict is counted. Single uninterrupted packaged replay not yet executed. Independent review of new and inherited coverage and external priority pending; unrestricted 22–27 interval unchanged, no original-count increment.

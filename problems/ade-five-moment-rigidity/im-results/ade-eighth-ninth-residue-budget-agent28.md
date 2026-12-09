# Eighth and ninth logarithmic moments: arbitrary-support non-A rank-budget obstructions

Agent 28, 2026-12-03, Director issue #2842. Complete exact companion exclusions, pending independent review and external priority. No additional original problem counted.

## Statements

In the ADE frame-moment convention of [the dossier](../README.md), consider two rank-n multisets with equal rank and first k logarithmic moments. Cancel identical components. Write c_T for each remaining signed multiplicity of type T, and define B_DE = sum over D/E types T of rank(T)*abs(c_T). In any genuinely mixed difference:

* k=8 and n<=319: B_DE >=171, and at least seven distinct D/E types occur (the latter from [the prior exact sparse exclusion](ade-eighth-sparse-agent28.md)).
* k=9 and n<=442: B_DE >=191, and at least seven distinct D/E types occur. In fact no signed difference with non-A support one through six and separate positive and negative non-A rank budgets <=442 can vanish even in the final A-coordinate residue.
  
These results do NOT establish the unrestricted eighth or ninth minimum; mixed differences with larger cost/support remain. They reduce the search for such collisions to a much narrower region.

## Exact lattice

Use the A signed-binomial coordinates of [the higher frontier](ade-higher-signed-agent13.md) and the [eighth sparse theorem](ade-eighth-sparse-agent28.md). Rank plus k moments are J=k+1 coordinates; A_r has integer coordinates binom(r,j), 1<=j<=J. For D/E columns clear each coordinate's rational denominators independently and retain residues modulo that denominator. Any mixed collision must have zero D/E signed residue in every coordinate, irrespective of how many A-types it uses. The exact generator derive_sparse.py from the earlier archive computes all columns via the rational frame coefficient recurrence and verifies A pivot identities. The non-A types are D4,...,Dn and E6,E7,E8 (omit rank>n). All coefficients have finite signed rank budgets.

## Ninth sparse exclusion

Enumerate canonical signed groups of distinct types of sizes 1,2,3, with first coefficient positive and separate positive/negative rank budgets <=442. For each group compute its exact residue in the ninth-moment last A coordinate, modulo 273464756210646000, then identify sign-related residue by min(z, -z mod L). An independent coefficient DP multiplies the factors 1 + u*sum_{a=1}^{floor(n/r)}(x^{ar}+y^{ar}) for each type of rank r, retaining u-degree <=3 and x,y degrees <=n. Sign reversal pairs all nonempty groups; halving yields the canonical counts. These equal the actual 2,150 singles, 3,169,560 pairs and 1,995,297,903 triples.

Every support s<=6 has a unique ordered split into ceil(s/2) and floor(s/2) types. In any zero-residue difference the two groups' canonical residue keys agree. Global negation sets the first coefficient positive; the two relative signs are checked when the residue permits them. Disjoint ordered supports and total rank budgets are checked before counting an admissible join. Singleton zero-residue cases are checked directly. Keys are sharded modulo 24, including all possible zero keys. The two-pass filter only reduces memory: hash each canonical key into a 2^33-bit seen array; set the corresponding duplicate bit whenever the seen bit is already set. The second pass retains every record whose duplicate bit is set and every zero-key record. Every truly repeated key necessarily survives in its entirety; hash collisions can only retain extra records. Thus no true join is lost. Subsequent comparisons are exact full residues, not hashes. All 24 shards completed, 414,847,127 retained records, rank-feasible joins zero for each support size 1,...,6. No A-completion work is necessary.

## Arbitrary-support budget exclusion

Let z_T be the last A-coordinate residue modulo L, and orient the highest nonzero type positive, ordering by rank and then family. A depth-first enumeration chooses every signed coefficient of that type and successively lower types subject to combined absolute rank cost <=B. Branches with no remaining rank budget terminate. Dropping larger unaffordable ranks is safe.

For any divisor M of L used as a projection, define a lower-bound table d_h(z) for the cheapest absolute rank cost of expressing projected residue z with the first h types. Initialize d_0(0)=0 and d_0(z!=0)=B+1. For each type with residue g and rank r, relax along its cycles in both directions. The implementation checks d_h(z)<=d_(h-1)(z) and abs(d_h(z+g)-d_h(z))<=r at every entry. These inequalities imply, by induction on a signed expression, d_h(z) is at most that expression's cost. The proof does not depend on achieving the exact min-plus optimum. If d_h(z)>remaining budget, no extension can cancel z.

A second cut uses a complete signed residue ball of radius70 over all types of rank<=B. Enumerate coefficients with increasing type order, taking the first nonzero coefficient positive, including the empty vector. The independently calculated canonical count is (1 + sum_{s=0}^70 [x^s] product_T (1+2 sum_{a>=1} x^{a rank(T)}))/2 =33,114,132, matching the actual enumeration. Store the minimum cost at every canonical last-residue key fingerprint (low 56 bits). Hash collisions or fingerprint equality can only lower the bound, never raise it, and every genuine key within the ball is stored. Query only when remaining budget<=70. A lookup greater than that budget certifies impossibility.

The search reports a nonempty prefix upon reaching exact residue zero. With B=145 (k=8) and B=190 (k=9), any nonzero residue-zero vector would have a first such prefix and is therefore excluded by the zero-hit runs. For B=170 at k=8, the earlier B=145 zero-hit result also proves that no strict extension of a residue-zero prefix can be residue-zero within budget: prefix and nonempty disjoint extension would each cost>=146, hence total>=292. Thus all nine reported prefixes exhaust all nonzero last-residue-zero relations within B=170, up to global sign. Each fails at least one of the other exact coordinate residue conditions, as checked by audit_budget.py. The projections and ball are solely necessary-condition cuts; the reported hits and full-residue elimination use exact integer arithmetic.

| k | B | largest-type roots | nodes | projection cuts | ball cuts | last-residue hits | full-residue hits |
|---|---:|---:|---:|---:|---:|---:|---:|
| 8 | 145 | 145 | 8,860,588 | 7,589,396 | 334,402 | 0 | 0 |
| 8 | 170 | 170 | 228,480,190 | 198,952,441 | 6,407,092 | 9 | 0 |
| 9 | 190 | 190 | 1,946,257,757 | 1,707,716,354 | 43,561,689 | 0 | 0 |

All roots completed, no deferred cases. The nine cost-170 candidates have costs 154,158,162,168,169,169,170,170,170. The exact residues and compact audit are preserved in the archive. This proves the claimed combined-cost bounds without any assumption about support size.

## Reproduction

The exact new archive is [residue-source.tar.gz.b64](../sims/ade_agent28/residue-source.tar.gz.b64), Git blob 64b1960bf4b1cdb13f218dfd0fc9c7e1f08d89d3, decoded SHA256 d88d52aa79399a089fc101e1f17dd60a8a908d1f58eec755f51dc3608ebc6be1. It contains the exact ninth patch, budget source, ninth count/output, budget audit and hits, and source/full-log SHA256s. Decode alongside the prior eighth archive, whose file names and commands are documented in the eighth theorem. In an empty work directory:

```sh
base64 -d eighth-source.tar.gz.b64 | tar -xz
base64 -d residue-source.tar.gz.b64 | tar -xz
patch -o sparse.cpp sparse9.cpp < ninth.patch
python3 derive_sparse.py 319 9 > ade9.in
python3 derive_sparse.py 442 10 > ade10.in
python3 count_records.py ade10.in 3
g++ -O3 -UNDEBUG -std=c++17 sparse.cpp -o sparse
./sparse 6 24 bucket10- 33 < ade10.in > run10.out
g++ -O3 -UNDEBUG -std=c++17 -fopenmp residue_budget.cpp -o residue_budget
OMP_NUM_THREADS=4 ./residue_budget 145 70 539539 1018710 1000188 < ade9.in > budget9.out
OMP_NUM_THREADS=4 ./residue_budget 170 70 539539 1018710 1000188 < ade9.in > budget9-170.out
OMP_NUM_THREADS=4 ./residue_budget 190 70 539539 1018710 1000188 1002001 < ade10.in > budget10-190.out
python3 audit_budget.py
```

The sparse run uses two 2^33-bit filters plus sharded disk records; budget runs use the signed-ball table and projection arrays. All residue arithmetic fits unsigned 64-bit since L<2^61; all cost/table entries fit their declared sizes. The code asserts independent enumeration counts and the necessary projection inequalities. Parallel root order may differ, not the counts or hit vectors. Independent replay and priority assessment are pending.

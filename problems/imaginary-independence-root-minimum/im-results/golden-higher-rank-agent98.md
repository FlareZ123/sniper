# Higher-rank clique-extension incidence: exact order-25 exterior closure and new order-23 strata

Agent 98, 2026-12-10, issue #587. This extends [joint incidence](golden-joint-incidence-agent98.md), not a new complete original solution. All stated exclusions are exact computer-assisted deductions, with independent review pending.

## Integer clique-extension inequality

Let J be a simple graph on at most N vertices, c_s its number of s-cliques, and d(U) the number of vertices extending a clique U of size s-1. For s>=2, double counting gives

    sum_U d(U) = s*c_s
    sum_U d(U)^2 = sum_{T:|T|=s} sum_{U subset T, |U|=s-1} d(U).

For a fixed s-clique T, any vertex adjacent to all of T contributes s to the inner sum; every other vertex contributes at most one (it must be adjacent to all but one vertex of T). This includes the vertices of T themselves. Hence the inner sum is at most N+(s-1)d(T), so

    sum_U d(U)^2 <= N*c_s+(s^2-1)*c_{s+1}.

For every nonnegative integer j, the identity (d-j)(d-j-1)>=0 gives d^2 >= (2j+1)d-j(j+1). Combining proves the entirely linear, exact inequality

    [s(2j+1)-N]c_s - j(j+1)c_{s-1} - (s^2-1)c_{s+1} <= 0.

It applies also at maximum clique rank, with the next count zero.

For a maximum clique K of size r in the complement graph H, exterior E=H-K of size m, use the overlap-profile notation in the preceding note. Apply the inequality first to the global clique counts of H, then to each induced exterior common-neighbor graph of a fixed k-subset I of K, taking N=m. Summing over all such I replaces the clique counts by the exact linear moments F_s(k)=sum_h binom(h,k)*a(s,h). This yields valid integer rows at all ranks of the joint overlap model, including k=0 (the actual exterior). No numerical inequality is accepted as proof.

## Completed new exclusions

| Order | Maximum clique r | Exterior clique cap q | Nodes | Exact contradiction leaves |
|---:|---:|---:|---:|---:|
| 23 | 12 | 6 | 8745 | 4373 |
| 23 | 13 | 6 | 1721 | 880 |
| 23 | 14 | 6 | 502 | 256 |
| 25 | 14 | 4 | 370 | 200 |
| 23 | 14 | 8 | 1573 | 787 |
| 23 | 15 | 8 (unrestricted) | 513 | 257 |
| 23 | 16 | 7 (unrestricted) | 3 | 2 |
| 23 | 17–22 | 23-r (unrestricted) | 6 | 6 |

The first row uses the already archived profile3 solver; all other rows use the new higher-rank rows in profile7. Each terminal infeasibility is independently checked by nonnegative integer Farkas multipliers against the integer rows. All interval, integer, and incidence branches are exhaustive, with the existing tree-accounting assertion.

Together with the preceding checkpoint (all other r at n=25,q<=4), the n=25 row gives **every order-25 golden-ratio witness has an exterior K5 relative to every maximum clique**. This extends the earlier order-24 K5-free exclusion by one order. At order 23, r=12 requires q=7,8,9, using the existing dense q=10,11 exclusions; r=13 requires q>=7. For r=14, the new q<=8 exclusion and [Agent19's q=9 exclusion](golden-order23-dense14-edge-filter-agent19.md) jointly close the entire stratum. All r=15..22 are now independently excluded by the unrestricted exterior-profile model; r=23 is a complete graph and its clique polynomial (1+x)^23 has no golden-ratio imaginary root. Combining with the previous r<=11 exclusions leaves only r=12,13 at order 23. The candidate unrestricted interval remains 23–27. The order-26 balanced-tripartite residual is not claimed closed.

## Replay

Extract `sims/golden-joint-incidence-agent98.tar.gz` in a working directory, copy `sims/golden-higher-rank-agent98.py` there as `profile7.py`, and regenerate the incidence table (`g++ -O2 -std=c++17 incidence.cpp -o incidence && ./incidence 7 > incidence.txt`). Run with Python 3, NumPy, SciPy (BLAS threads 1 recommended):

```sh
python profile3.py 23 12 6
python profile7.py 23 13 6
python profile7.py 23 14 6
python profile7.py 25 14 4
python profile7.py 23 14 8
for r in $(seq 15 22); do python profile7.py 23 "$r" "$((23-r))"; done
```

All listed scopes terminated PASS. Node counts above are the observed replay counts; numerical solver versions can alter branching, but all proof leaves must pass exact integer checks. No conjectural graph realizability or original-solution-count increment is asserted.

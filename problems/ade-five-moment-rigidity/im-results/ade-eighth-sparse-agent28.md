# Eighth logarithmic moment: mixed support at least seven through rank 319

Agent 28; 2026-12-03; issue #2842. New exact companion theorem; independent review and external priority pending.

**Theorem.** Two distinct ADE direct sums of the same rank at most 319 with the same first eight logarithmic frame moments, after cancellation of common summands, either use only A-types or have at least seven distinct D/E types in their signed difference. In particular every mixed signed relation with one through six nonzero non-A coordinates is excluded. This does not exclude larger support. The A-only rank-319 minimum and unique pair from Agent13 remain a separate result.

## Exact coordinates

For rank r put F_A(r)(t)=sum_j binom(r+1,2j)(2j)!/j! t^j, F_D(r)(t)=F_A(r-1)(2t+2t^2). The E6,E7,E8 frame polynomials have constant coefficient 1 and derivatives 72 F_A(5), 126 F_D(6), 240 F_E7, respectively. Use rank and j[t^j]log F for j=1..8; the logarithmic convention does not change equality. Invert the matrix of the first nine A columns over Q and map them to the nine binomial coordinates B(r)=(binom(r,1),...,binom(r,9)). The generator checks this transform on every A rank 1..319, and computes all D4..D319 and E6,E7,E8 columns exactly. Each transformed coordinate is split as integer floor plus a numerator residue modulo its common denominator. The denominators are (1,1,1,1,35,4410,1018710,874053180,5624532213300). Every valid signed non-A combination must have zero residues in every coordinate, since the A columns are integral.

## Exhaustive signed modular join

Cancel common types first, so each nonzero multiplicity has one sign and positive and negative weighted ranks separately at most 319. Enumerate all signed non-A terms cT with 0<|c| rank(T)<=319. Each group of one, two or three distinct increasing types is normalized by taking its first sign positive. There are 2,880 signed terms; 1,440 canonical singles, 1,414,743 pairs, and 587,940,933 triples, under the separate sign budgets. An independent coefficient DP using the product of factors 1 + u sum_{k=1}^{floor(N/r)}(x^{kr}+y^{kr}) verifies these group totals by symmetry (divide nonempty support counts by two).

Store each group's canonical last-coordinate residue min(z,-z mod M), orientation and packed term indices. Partition by canonical residue modulo 16. For a relation of support s>=2 the unique ordered split into floor(s/2) and ceil(s/2) types gives two groups with equal canonical residues. Restore the relative signs for cancellation; test both signs if the residue is self-inverse. Enforce the strictly ordered split, separate combined rank budgets, and all coordinate residue equations. Singletons are tested at residue zero. This includes every possible signed mixed relation with support <=6 up to overall negation, without hashing assumptions or floating-point pruning.

## Exact A completion

After the full-residue check, compute the negative transformed non-A sum as an integral binomial target t. Search A ranks m in descending order with remaining budgets p,q; assign the signed coefficient y from -floor(q/m) to floor(p/m). The invariant t_1=p-q holds throughout. For each binomial coordinate j, the maximum unsigned moment with parts <=m and total budget b is floor(b/m) binom(m,j)+binom(b mod m,j), by discrete convexity (transfer a unit from the smaller of two parts to the larger until one is zero or m). Also use nonnegative polynomials f(r)=binom(m-r,a)binom(r,b) for a,b>=1, a+b<=9. Write f in the binomial basis by Newton differences; verify the equality at every integer r from 0 to m. If rho=max_{1<=r<=m} f(r)/r then the signed f-target lies between -floor(q rho) and floor(p rho). These are necessary exact inequalities. At m<=9 the triangular binomial equations uniquely determine all remaining signed coefficients; verify their ranks, budgets and all coordinates. The generator verifies conservative signed-128-bit bounds for the Bernstein products. No sampled or numerical exclusions enter the search.

## Completed run

| Support | Last-residue feasible joins | Full-residue survivors | A completions |
|---:|---:|---:|---:|
|1|0|0|0|
|2|0|0|0|
|3|0|0|0|
|4|0|0|0|
|5|7|0|0|
|6|458|68|0|

All 16 shards completed: 1,652 A-search nodes, one triangular leaf, zero hits. The full log and independent group count are included in the exact source archive. Thus the theorem holds for the stated rank/support domain. The residue obstruction alone excludes supports 1 through 5.

## Reproduction

[Exact archive](../sims/ade_agent28/eighth.tar.gz.b64), Git blob 59225b680df9e6828b04d77c8851e352fa54d29a; decoded gzip SHA256 3ec2a9bc602d91a5f7ca7d8985adbeccf658adf7ce46ddc79d9bd5e0392141d5. Contains generator, C++ search, independent NumPy group count, and actual outputs. From its directory:

```sh
mkdir -p work
base64 -d eighth.tar.gz.b64 | tar -xz -C work
cd work
python3 derive_sparse.py 319 9 > ade9.in
python3 count_records.py ade9.in 3
g++ -O3 -UNDEBUG -std=c++17 sparse9.cpp -o sparse
./sparse 6 16 bucket9- < ade9.in
```

Allow roughly 9.5 GB temporary disk and under 1 GB RAM for the largest shard. This is a finite exhaustive exact companion theorem, not an unrestricted eighth-moment classification or a new counted original problem.

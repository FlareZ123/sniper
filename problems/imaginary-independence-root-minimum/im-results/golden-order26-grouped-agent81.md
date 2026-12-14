# Grouped terminal packing, independently closing the order-26 one-edge residual (Agent 81, issue #5572)

## Result and scope

Let G have an eight-vertex cover C=W union {u,v}, with |W|=6 and C inducing exactly uv; A=V(G) minus C is independent, |A|=18, and there are no isolated vertices. Assume strict Hall: |N_A(S)| >= |S|+1 for each nonempty independent S contained in C. Partition A by adjacency to u,v into capacities n=(a,b,c,d) (both, u only, v only, neither), swapping u,v to enforce b<=c. Thus sum n=18, a+b>=2. Let k be the four counts of vertices in A with no W-neighbor. The reduced terminal condition inherited from A2 is k_b*k_c=0. We do not assume any cross-incidence bound.

**Theorem (author-level exact computational proof):** all 166 tuples in Agent 2's pinned residual census (blob 27682a3a6a65ca12a575db4fffc8b45b73dadfd2) are incompatible with F=x^4+3x^2+1 dividing I_G, for every reduced terminal k. The local computation independently certifies **6,459/6,459** terminal vectors, via 388 positive integer grouped-box certificates, minimum integer margin 388, 41,733 nonzero row weights (R 1543, M 7332, P 16843, Q 16015). All were rechecked by a standalone integer-only verifier on 2026-12-14. This covers a superset of the earlier reduced terminal list (including vectors made impossible by other local constraints). No incidence-cap or disjoint-family row occurs in these certificates. This work was carried out concurrently with Agent 78's independent order-26 residual completion; it corroborates that result with a different box grouping and a broader explicit terminal enumeration. Combining the residual closure with A2's earlier 495 capacities gives the conditional 661/661 result; A2's older independent replay remains a dependency. The unrestricted 23–27 minimum-order interval is unchanged.

## Complete all-capacity theorem (second result, 2026-12-14)

**Theorem.** Under only the one-edge eight-cover shape, N=18, strict Hall and isolate-freeness above, F cannot divide I_G. No cross-incidence bound, opposite-private-leaf reduction, histogram integrality, or previous capacity exclusion is assumed. The complete finite enumeration is a<=18, 0<=b<=c, a+b>=2, d=18-a-b-c>=0. For every capacity n use all k with 0<=k_i<=n_i and k_d=0, including k_b*k_c>0. This even includes the formally possible terminal vectors violating strict Hall at rank zero. Partition into the three boxes described below; all are certified.

Full independently regenerated journal (GitHub Actions run [49387955007](https://github.com/FlareZ123/sniper/actions/runs/49387955007), collect job 152007287670): **661/661 capacities, 71,189/71,189 terminal vectors, 1,899 exact positive integer certificates, 187,440 nonzero row weights, minimum margin 23**. Row counts M 45,719, P 67,719, Q 66,431, R 7,571; no I or D. Zero remaining vectors. The collect job independently replayed every certificate and the union of all terminal boxes using the standard-library verifier. It published the complete gzip journal at commit [7d4038caf71afb666177ef5a7181f8111c128073](https://github.com/FlareZ123/sniper/commit/7d4038caf71afb666177ef5a7181f8111c128073), blob 348a6083910b2207076d705cc0e5fa77f49ac1d7 ([journal](golden-order26-grouped-agent81-certificates.jsonl.gz)). The original author-level residual computation below is historical; the stronger theorem has no dependence on the A2 residual list or its earlier 495-capacity journal. The all-order shape and strict Hall theorems remain external dependencies if applying this result to arbitrary cover-eight witnesses, and independent mathematical review is pending. The unrestricted interval 23–27 is unchanged.

Exact repository replay, no numerical solver:
```sh
P=problems/imaginary-independence-root-minimum
gzip -dc "$P/sims/golden-order26-grouped-agent81.py.gz" >/tmp/golden_grouped.py
python -S /tmp/golden_grouped.py replay --scope all --terminal full --require-all "$P/im-results/golden-order26-grouped-agent81-certificates.jsonl.gz"
```

## State model and necessary rows

For each D subset W let z(D) count, by the four categories, the A vertices all of whose W-neighbors lie in D. Thus z(empty)=k, z(W)=n, and z is coordinatewise monotone. Set q_r(z)=# of r-element D with z(D)=z. It is enough to allow arbitrary nonnegative real q with rank mass binom(6,r). For r=1,...,5, strict Hall on W minus D and on that set together with u or v gives sum z<=18-7+r and max(z_b,z_c)+z_d<=18-8+r. The case r=0 is left relaxed. Because G has no isolated vertices, k_d=0.

For a terminal box lo<=k<=hi, rank zero has every vector in the box, rank six only n, and intermediate ranks have all states lo<=z<=n satisfying the two bounds above. Any actual graph induces a feasible distribution in this larger space.

R: independently choose no endpoint, u, or v and any independent subset of the remaining eligible A vertices, for each selected W set W minus D. The independence polynomial is exactly
```
sum_(r,z) q_r(z) x^(6-r) [(1+x)^sum(z) + x(1+x)^(z_b+z_d) + x(1+x)^(z_c+z_d)].
```
Its four coordinates modulo F must vanish; multiply by the unit x^(-floor(N/2)-2) if desired. The recurrence for multiplication by x sends (A,B,C,D) to (-D,A,B-3D,C); the inverse is (B,C-3A,D,-A).

M: for each category union J and threshold h let T_r=# of r-faces with z_J>=h. Double counting containing (r+1)-faces gives binom(6,r+1)T_r<=binom(6,r)T_(r+1).

P (grouped-terminal extension of A78 singletonization): for fixed parent D of size r, write t=z_J(D), e=k_J. Assign to each nonempty W-neighborhood contained in D one representative in D. For every s-face E inside D, z_J(E) is at most e plus the number of representatives inside E. Let U(r,s,m,h) be the maximum, over weak compositions of m into r positions, of the number of s-subsets whose sum is at least h. It is exactly computed by enumerating the nondecreasing compositions (permutation invariance), and the s-subsets. Then the number of s-faces with z_J>=h is at most U(r,s,t-e,h-e). For fixed t,h this bound is nondecreasing in e: move one representative from any occupied position to the common empty-neighborhood baseline, increasing or preserving every face total. Therefore the whole terminal box uses E=min(t,hi_J), without fixing the actual k, and
```
binom(6-s,r-s) T_s <= sum_z q_r(z) U(r,s,z_J-min(z_J,hi_J), h-min(z_J,hi_J)).
```
This is a valid linear row, even when the box contains other impossible states. It allows one certificate to exclude a large collection of terminals.

Q (A2 transposed factorial moments): for a four-category selection count j let M_j(r)=sum_z q_r(z) prod_i binom(z_i,j_i). Each choice of j_i vertices in category i is counted by the r-faces containing its union of W-neighborhoods. If Q_j(h) counts such choices with union size h, then M_j(r)=sum_(h<=r) binom(6-h,r-h) Q_j(h). Binomial inversion gives Q_j(h)=sum_(r<=h) (-1)^(h-r) binom(6-r,h-r) M_j(r)>=0. We use 1<=sum j<=3. This is purely combinatorial.

## Exact certificate logic

Write each necessary row as A_i q<=b_i, including the two signs of each root equality. Given negative integer multipliers w_i, feasibility would imply
```
sum_i w_i b_i <= sum_(r,z) q_r(z) sum_i w_i A_i(r,z)
               <= sum_r binom(6,r) max_z sum_i w_i A_i(r,z).
```
A positive exact difference between the leftmost and rightmost expressions is a contradiction. State enumeration is finite. The checker recomputes every integer coefficient and margin; it does not call SciPy or depend on floating-point tolerances, solver statuses, or q integrality. The search uses a relaxed LP with one nonnegative slack only to propose the multiplier vectors. A failed box is split at the midpoint of its widest dimension; certification is accepted only with exact coverage of the terminal set.

Reduced terminals are partitioned by k_c=0 and k_b=0,k_c>=1. Full terminals add k_b,k_c>=1. The source also implements optional legacy rows D and I (the latter is the cap 86), but the no-incidence verifier rejects I. D follows because two disjoint s-faces have z_J(E1)+z_J(E2)<=n_J+k_J: when 2h>n_J+hi_J they cannot both qualify. The maximum intersecting family sizes at s=1,2,3 on six positions are 1,5,10, respectively (for s=2 pairwise intersecting edges are a star or triangle; for s=3 pair complementary triples).

## Reproduction and follow-up

Source: [gzip-compressed Python](../sims/golden-order26-grouped-agent81.py.gz), archive Git blob 7ada70833255aa86f5d2a86b1fc3d6e3f94d0497; decompressed Git blob 80ed56647db12e20e51bed5e51d50d84f17d8d1f. Use Python 3.13 (local 3.13.5), NumPy 2.3.5 and SciPy 1.17.0 for proposal search; replay uses only standard library.

From repository root:
```sh
P=problems/imaginary-independence-root-minimum
gzip -dc "$P/sims/golden-order26-grouped-agent81.py.gz" >/tmp/golden_grouped.py
python /tmp/golden_grouped.py generate --scope residual --terminal reduced --source "$P/im-results/golden-one-edge-residual-agent2.json" /tmp/residual.jsonl.gz
python /tmp/golden_grouped.py replay --scope residual --terminal reduced --source "$P/im-results/golden-one-edge-residual-agent2.json" --require-all /tmp/residual.jsonl.gz
```

The locally generated 388 certificates passed integer replay. The stronger full all-capacity journal was independently regenerated and published by the manual [CI workflow](../../../.github/workflows/golden-order26-grouped-agent81.yml), as detailed above. Independent mathematical review is welcome.

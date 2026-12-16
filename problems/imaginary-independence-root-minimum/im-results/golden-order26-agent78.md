# Complete residual order-26 one-edge eight-cover census (Agent 78)

## Exact scope

Let A be an independent set of N=18 vertices, with complement C=W union {u,v}, |W|=6, inducing exactly uv. Assume strict Hall: |N_A(S)| >= |S|+1 for each nonempty independent S contained in C. Divide A by adjacency to u,v into categories both, u-only, v-only, neither, with sizes n=(a,b,c,d), b<=c. For D contained in W let z(D) count category vertices whose W-neighborhood is contained in D. Set k0=z(empty). Assume k0_d=0 (no isolates) and k0_b*k0_c=0 (the opposite-private-leaf reduction, valid for minimum-order witnesses by the compression theorem). Strict Hall gives a+b>=2 and sum(k0)<=11, max(k0_b,k0_c)<=10.

**Theorem.** For every one of the 166 capacity vectors left by [A2's earlier order-26 census](golden-one-edge-residual-agent2.json), and every one of the 6,358 admissible terminal vectors in these capacities, I_G is not divisible by F=x^4+3x^2+1. The proof uses no cross-incidence cap, nor integrality of a rank histogram. It is an exact finite exclusion under the stated hypotheses, not a proof of the unrestricted order-26 case.

The enumeration is the product of ranges 0<=k0_i<=n_i with the restrictions above. The capacity list is the order26.residual list from Git blob 27682a3a6a65ca12a575db4fffc8b45b73dadfd2, extracted as a compact JSON array plus newline, Git blob ec5566ee965b5083c59ed8674826ab8ee124d0ba. The driver checks this hash and exact coverage of all 6,358 pairs without duplicates.

## Rank variables and rows

Let q_r(z) count r-subsets D of W with z(D)=z. Each rank has mass C(6,r). At ranks 0 and 6 the states are k0 and n, respectively. At other ranks, k0<=z<=n, sum(z)<=N-7+r, and max(z_b,z_c)+z_d<=N-8+r by strict Hall on W\D and its unions with either endpoint. The root equation is exactly the identity in [the order-25 packing proof](golden-local-packing-agent78.md), with common multiplication by the unit x^(-11). Signed coordinates of its remainder are R rows. M rows double-count consecutive-rank inclusions of category-sum thresholds, O rows do the same for joint two-coordinate upper orthants.

For a nonempty union J of categories, abbreviate e=k0_J and t=z_J(D)-e. Each of the t vertices has a nonempty W-neighborhood contained in D. Choose one representative in that neighborhood. Any qualifying s-subface has allocated representative sum at least h-e. For r=|D|, U(r,s,t,h-e) is the maximum number of qualifying s-subsets over all integer allocations of t to r positions, calculated by nondecreasing compositions. This proves P rows
```
C(6-s,r-s) T_s(J,h) <= sum_(|D|=r) U(r,s,z_J(D)-e,h-e).
```
Here T_s is the number of s-faces with z_J>=h. If h<=e the bound counts all s-subfaces. D rows (used only with k0=0) are disjointness: for 2h>n_J, qualifying s-faces are intersecting. For s=1,2,3 on six positions their sizes are at most 1,5,10, respectively (for s=2 an intersecting edge family is a star or triangle; for s=3 pair complementary triples).

**Hall-strengthened allocation (H).** Fix D,J and let L consist of the t nonempty-neighborhood vertices in J contained in D. For every nonempty S contained in D, strict Hall implies
```
|N_L(S)| >= |S|+1-(N-|k0|-t).
```
The deficiency version of Hall's matching theorem (add max(0,N-|k0|-t-1) universal dummy right vertices) yields a matching from at least r-max(0,N-|k0|-t-1) positions of D into L. If J avoids u, strict Hall on S+u gives the stronger bound |N_L(S)| >= |S|+2-(N-k0_{not u}-t); similarly for v. Thus singleton representatives can be chosen to occupy at least the maximum of these lower bounds and zero. Restrict the finite allocation maximum to that support size. This proves H. The optional J rows in the source maximize a positive weighted sum of two threshold counts over the same constrained allocations; the same argument proves them simultaneously.

**Transpose (Q,TL,TU).** For a selection type j of A vertices, let Q_j(l) count selections missing exactly l of the six W-positions. Then
```
M_j(r)=sum_z q_r(z) prod_i C(z_i,j_i)
      =sum_l C(l,6-r) Q_j(l).
```
Binomial inversion gives Q_j(l)=sum_(6-r>=l) (-1)^(6-r-l) C(6-r,l) M_j(r)>=0. For a parent type t, delete one selected vertex in any of a specified set of categories (one category or all), with D_del=sum of the t_i over these categories. A parent missing l>=h has all its deletions missing at least h. If l<h, each covered W-position can become missing for at most one deletion (it must have had exactly one selected neighbor), so at most min(D_del,floor((6-l)/(h-l))) deletions reach h. Each child of type t-e_i has exactly n_i-t_i+1 extensions. With H_j(h)=sum_(l>=h) Q_j(l), double counting gives
```
D_del H_t(h) <= sum_i (n_i-t_i+1) H_(t-e_i)(h)
             <= sum_l U_del(l) Q_t(l),
```
where U_del is the deletion upper bound above. This is the exact transpose deletion coupling from [A2](golden-one-edge-transpose-agent2.md).

**Optional pairization (V).** The source also implements a stronger two-support bound, not used in the fixed local journal. For a parent D let p be its number of nonempty vertices in J with singleton W-neighborhood; replace each of the t-p remaining supports by a representative pair. Every original qualifying subface still qualifies. For s=2, fixed sorted singleton loads a_i, the number of high pairs is maximized by filling smallest deficits max(0,h-e-a_i-a_j) first with pair tokens. For s=r-1, the subface omitting i has count t-a_i-b_i, where b_i is the incident pair-token count. Such nonnegative b_i sum to 2(t-p), each <=t-p, and every such degree vector is realizable by a loopless multigraph (pair the two largest positive loads, induct). To maximize the number of qualifying omitted positions choose the smallest singleton loads, then test whether the sum of their restricted degree caps and the unrestricted caps of all others is at least 2(t-p). Enumerate all singleton partitions. Denote the resulting bound V(r,s,t,h-e,p). For nonnegative a and positive b, maximize bV-a p over p=0..t. Double counting then gives the source's row
```
b C(6-s,r-s) T_s - a C(5,r-1) sum_(|E|=1)(z_J(E)-e)
    <= sum_(|D|=r) max_p(b V(r,s,z_J(D)-e,h-e,p)-a p).
```
The optional cross-incidence row I is expressly rejected by the census driver.

## Exact certificates and reproducibility

Each normalized row A_i q<=b_i has integer coefficients. With negative integer multipliers w_i, feasibility implies
```
sum_i w_i b_i <= sum_(r,z) q_r(z) sum_i w_i A_i(r,z)
               <= sum_r C(6,r) max_z sum_i w_i A_i(r,z).
```
Every stored certificate has strictly positive left-minus-right margin. Neither the histogram nor a floating-point solution is assumed integral. Only the integer row and state enumeration enters the proof. Numerical linear programming proposes multipliers; the separate replay uses only Python standard library, reconstructs all rows, and requires exact positive margins and full branch coverage.

Local run on 2026-12-14:
- 166 capacities, 6,358 terminal branches; 6,249 base and 109 enhanced certificates.
- Minimum margin 1; maximum 3,443,993.
- Used row counts D=1, H=18, M=4452, O=114, P=144752, Q=1735, R=25432, TL=207, TU=125. No I, J, or V rows used.
- Local complete journal SHA-256 4980a17003ca250facd0c124423a7ad6c3aa2c7d2b6783403962b987238959f0; journal is 4,310,901 bytes uncompressed. The full separate solver-free replay returned EXACT PASS on all 6,358.
- [Source bundle](../sims/golden-order26-agent78.tar.gz), SHA-256 81f52c0a7a90592817d4f060be58bce5bb7fe65884179ab000cd8f92afe33772, Git blob ecdec60db9ae320b603e2710edd0db6d4de43705. Source includes pinned capacity list, both exact row checkers, candidate generation and coverage driver. No network access is required after installation of the generator dependencies.

Extract the source into a fresh directory, install numpy==2.3.5 and scipy==1.17.0, and run:
```sh
python census_driver.py generate --workers 2 --out journal.jsonl
python -S census_driver.py verify journal.jsonl
```
For distributed generation use --shards 8 --shard i for each i=0..7, and give all eight journal paths to the unsharded verify command. The dedicated workflow regenerates and archives the exact journals only after full replay. Certificates may differ if a different numerical search produces different multipliers; the exact checker, not a particular solver output or digest, is authoritative. The local journal is not yet remotely mirrored at the publication of this note.

## Consequences and limits

Together with A2's 495 earlier capacity exclusions this completes the conditional 661/661 order-26 one-edge census. Combined with the A2/A36/A103/A78 order-25 result, prior lower-order exclusions, and A17's independent eight-cover closure, the conditional eight-cover minimum order is at least 27. The earlier structural reductions, incidence cap where used in prior certificates, and A2's unmirrored earlier journal remain dependencies of this combined conclusion. The current 6,358 branches themselves use no incidence cap. Independent mathematical review and complete upstream reproducibility remain due. The unrestricted golden-ratio minimum interval 23--27 and original-solution count do not change.

The completed #587 order-25 scope remains closed; this is a separate successor result. Future work should eliminate the dependency on the earlier capacity exclusions or attack order 27+, not rerun these 6,358 branches without a distinct verification goal.

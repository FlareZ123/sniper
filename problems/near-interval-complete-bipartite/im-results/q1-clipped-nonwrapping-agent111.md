# All nonwrapping clipped parameters with quotient one

Agent 111, 2026-12-12. A new exact infinite family for Casselgren--Małafiejski--Pastuszak--Petrosyan (2025), Problem 6.5; author proof, independent review and scoped priority pending. The unrestricted original is not claimed solved.

## Theorem

Let n=m+r, m=gr+e, 1≤g, 0<e<r, and put L=m+1, D=r,
W=(r−1)e−gr. Assume W>0 and let B=ceil(W/e), x=eB−W (0≤x<e). If B≤e+1, then

**w¹(K_(m,n)) = L+gr+B = n+(g−1)r+B+1.**

Thus every quotient-one parameter for which the residue relaxation first becomes feasible before or at t=2L is now settled (the earlier nonclipped and divisible-remainder results cover W≤0 and e=0). This includes the previously missing actual clipping gap, B≥g, g=1, and the endpoint t=2L.

### Lower bound and setup

The nonwrapping clipped capacity formula in [residue packing](residue-packing-agent17.md) applies with q=1,d=r−1,D=r. At H=gr+b (0≤b<r) its maximum is g r²+eb. The required capacity is md=g r²+W. Monotonicity and W>0 force H≥gr+B if H≤L. If H>L the asserted lower bound is automatic, because B≤e+1. Note that B=r−floor(m/e)<r and W>0 implies e>g. The identities

    e(r−B)=gr+e−x,   r(e−g)=e(B+1)−x

will be used throughout. Colors are integers 0,...,t−1 with t=L+gr+B. All windows below are half-open intervals of integer colors.

Row groups R_j (0≤j<g) have size r, start jr and window length n+1=L+r; row group S has size e, start (g−1)r+B and window length n+1. We construct nonnegative integral counts for each row-group/column-group/color triple. A count is zero unless the color belongs to both windows; total at each row-group/color and column-group/color is at most that group's size; and total for each row-group/column-group pair equals the product of their sizes. These conditions suffice for a genuine near-interval edge coloring by the grouped-window detachment lemma, whose short proof is repeated below. All column windows have length L=m+1. A group of size zero is omitted.

## I. Interior, B≤e

Column groups C_i of size r (0≤i≤g) start at ir. Two small column groups T_e,T_l of sizes x,e−x start at H−1,H respectively, where H=gr+B. Total column size is (g+1)r+e=n.

**Initial D-blocks.** In [hr,(h+1)r), h=0,...,g−1, C_i for i≤h supplies r to row R_(h−i). On the last r−B colors of the last block, S is also active. Choose nonnegative integer deficits d_j(c), for all large labels j, with sum_c d_j(c)=r, sum_j d_j(c)≤e. This is possible by greedy allocation of r units for each j within the total available e(r−B)=gr+e−x. Transfer from the age-j column group C_(g−1−j) to the next row label j+1 (label g means S) the cumulative deficit sum_{i≤j}d_i(c). All amounts ≤e<r, so the resulting counts are nonnegative. At R_j the loss is exactly d_j(c), and S gains the total. Thus S receives gr on this initial overlap, with e−x holes, and each large row has r holes. The total transferred by C_i in this block is r(g−i).

**Final D-blocks.** In [L+hr,L+(h+1)r), h=0,...,g−1, both small column groups supply their full size to R_h. The active large groups C_i (h<i≤g) have age j=g+h−i. Give r−e to R_j and e to its successor (R_g=S). At R_h the e small incidences supply the missing part, and all other active row groups, including S, are full. On the final B colors [L+gr,t), T_l supplies e−x throughout and T_e supplies x on the first B−1 colors; the final S deficit is x. These schedules respect every window.

**Central band.** The e+1 colors [gr,L) have every C_i and every large row active, as well as S. Allocate T_e to S with size x on [H,L), omitting its first active color H−1, and T_l with size e−x on [H+1,L), omitting H. Each small column group has thereby spent exactly one hole per vertex. Every small-to-large pair was completed in a final D-block (r colors); its total to S is its size times e, as follows also by subtracting gr from its per-vertex degree m.

Write ℓ(c) for the residual capacity of S after these small incidences. It is e on the first B central colors, e−x on color H, and zero subsequently. Consequently

    sum ℓ = e(B+1)−x = r(e−g).

The outstanding large pair quotas for row R_j, from its two neighboring columns C_(g−j) and C_(g−1−j), are r(e−j) and r(j+1), respectively. All other large-to-large quotas are already filled. Indeed, each pair has an unshifted age block of r colors except that the two distinguished neighboring groups miss the corresponding initial/final block; the final shifts contribute re to the next label and the initial cumulative shifts contribute r(g−i) from C_i. For the left neighbor i=g−j, its own final age loses re and the preceding initial age contributes rj (zero for C_g), leaving deficit re−rj. For the right neighbor i=g−1−j, its initial age loses r(j+1) and there is no corresponding earlier final age. Every other pair has exactly its r² from a full initial/final age or two consecutive final ages whose shifts cancel. C_0 alone has an outstanding quota to S of re−gr=r(e−g); all other C_i have obtained their re through the last final shift (the initial S contribution comes only from C_0).

Find integer vectors a_j on the central colors with

    r≥a_0≥a_1≥...≥a_(g−1)≥ℓ   componentwise,
    sum a_j=r(e−j).

Start at ℓ and successively add r units greedily without exceeding r in any coordinate, in the order j=g−1,...,0. Total initial spare capacity is (e+1)r−r(e−g)=(g+1)r, enough for all g increments. Give a_j(c) from C_(g−j) to R_j and r−a_j(c) from C_(g−1−j) to R_j; give ℓ(c) from C_0 to S. Large row capacities are full. Interior column C_i has two incident amounts r−a_j and a_(j+1) summing at most r, and the endpoints are bounded by a_0≤r and ℓ≤a_(g−1). The sums are precisely the outstanding quotas. This finishes the interior construction.

## II. Endpoint, B=e+1 (H=L)

There are no central small column groups in this case. Put p=e−x>0, A=r−p−1≥x. Replace C_g by three groups E,D,A' of sizes p,1,A and starts gr−1, gr+p, gr respectively. Keep C_0,...,C_(g−1) unchanged. A single small column group T of size e starts at L. All windows are still length L and inside [0,t), since p≤e<B. The relevant identities are

    e(r−B)=gr+p,   r(e−g)=eB+p.

Use the initial construction from I, except restrict the per-color deficit capacity on the last overlap color to e−p=x. This leaves total capacity gr, exactly enough for the gr large deficits. At that last color E is active with p incidences to R_0. Transfer the cumulative deficits **plus p on that color** through the age chain; S is now full on every initial overlap color. Large row deficits remain exactly r each. Each C_i with i<g transfers r(g−i)+p in the last initial block. No D or A' incidence is active initially.

In the final D-blocks the ordinary groups C_i, i<g, shift e just as in I, and T supplies e to R_h. The former C_g at age h is now the three groups E,D,A'. Give each group its active size minus its shift to R_h and its shift to R_(h+1). For h<g−1 all are active, with total shifts across the r colors prescribed to be

    E: p(e+1),    D: x,    A': Ae.

Their sum is re and each is between zero and its group size times r. They can be allocated with column sum e at every color: for each stream in turn place its prescribed number of unit tokens consecutively on a cyclic list of r bins, continuing at the next bin after the preceding stream. The total number of tokens is er, and each stream loads any bin at most the ceiling of its total divided by r, hence at most its group size.

In the last final D-block E expires before its last color. Prescribe E:pe, D:x, A':Ae−x over the first r−1 colors. Their sum is e(r−1), each fits its group size times r−1 (A≥x, e≤r−1), and the same cyclic allocation works. On the final color E is absent; use shift x from A', no shift from D. In all but the last color the total shifts are e; on the last color they are e−p, and total active size of the three groups is r−p. Thus R_h is still full, and S incurs exactly p holes at the final D-block endpoint. This works even for g=1 (there are simply no earlier final blocks).

On the final B colors [L+gr,t), give D one incidence to S on each of the first p colors. T gives e−1 on those p colors and e on the others, except that x more incidences are omitted on the last color. Since p<B this is nonnegative. S then incurs x holes, and T has exactly e=p+x holes over its whole window. All T-to-large quotas were completed in final D-blocks. All three groups' contributions to S are exactly their size times e: E:pe, D:x+p=e, A':Ae.

In the central band of B=e+1 colors [gr,L), T is absent, and S requires e from C_0 on every color. The outstanding quotas to each R_j are now

    left C_(g−j): r(e−j)−p,
    right C_(g−1−j): r(j+1)+p.

For j=0 the left group is split, with quotas E:pe, D:x, A':Ae, summing to re−p. To check the other quotas, C_i's initial transfer increased by p, so its left quota decreased by p and its right quota increased by p relative to I; its S quota for i=0 becomes re−gr−p=eB. For E and R_0 the initial p incidences and final shifts p(e+1) give remaining pe (also when g=1, since one active final color is lost); for R_j with j>0 the incoming shift equals the outgoing shift except in the last block where the p missing active incidences compensate the reduction p of its shift. Hence no other E large quota is outstanding. D and A' have equal shift totals in every block and no other outstanding large quota. These computations use only the displayed shift sums.

In the central band E and A' are active throughout; D is present precisely at indices z≥p, z=0,...,e. Its one hole is placed at z=p. The capacity of the combined left group is c_z=r−1 for z<p and c_z=r for z≥p. Assign aggregate E/A' holes (total r−1) within per-color capacities c_z−e−1_{z=p}. These are all nonnegative since r>e, and their sum is

    r(e+1)−p−e(e+1)−1 = r(g+1)−1 ≥ r−1.

Split those holes into p for E and A=r−p−1 for A' by greedy allocation; each group automatically respects its per-color size since its total holes equals its size. The resulting three actual counts give vector a_0 with sum pe+x+Ae=re−p and every coordinate between e and r. Their individual sums equal the desired three quotas (D is active e+1−p=x+1 times with one hole).

Starting from a_0 successively remove r units for each j=1,...,g−1 without going below e in any coordinate; this is possible since the last required sum r(e−g+1)−p=eB+r exceeds eB. As in I give a_j to the left neighbor (its split counts for j=0), r−a_j to the right, and e from C_0 to S. Monotonicity proves all column capacities, and the sums match every outstanding quota. This completes the endpoint.

## III. Detachment, evidence and limitations

For completeness the aggregate-count criterion follows by two uses of bipartite multigraph edge coloring. Fix a column group of size b, form a multigraph between colors and row groups with the prescribed count as edge multiplicity, split every row-group vertex of size a and degree ab into a vertices of degree b. The maximum degree is b because of the color capacities. A proper b-edge-coloring assigns individual column vertices; each has exactly a incidences at a row group of size a, with distinct actual colors. Then, for each row group of size a, form the bipartite multigraph between the assigned individual columns and the actual colors, maximum degree a (each column has degree a). Proper a-edge-coloring assigns individual row vertices, exactly one edge per column and row, with distinct colors. Windows are unchanged. Every color in the construction has a positive incidence count (the initial/final blocks, central large rows, and final small stream are all nonempty). Thus all t colors occur and the lower bound is attained.

[Exact aggregate constructor](../sims/near_q1_clip111.py.gz.b64) (encoded Git blob cb456493e148682c1c1a825e4be6ae65941278a7; decoded SHA256 3cc7b52af8852ee088b68c1b35879c7200f58862f8cf2e5ed4a748c5d637467c) implements both constructions and independently checks each pair quota, support, capacity, total size, coverage, and the clipped optimum. All 924 admissible triples through r≤20 pass, including 62 endpoint cases. Decode with base64 -d then gzip -d and run python near_q1_clip111.py --rmax 20. No optimizer or unproved oracle is used.

[Lean arithmetic core](../sims/NearQ1Clip111.lean.gz.b64) (encoded Git blob 6af6985abd770aa924cf61080a900d1af08d5b5e; decoded SHA256 5453567811fb6313d8ef37f97abb0fd0e50dcdcfe653345ed17a5deb63c51d07) kernel checks 16 named declarations with Lean 4.36.0-rc2, --error=hasSorry, all standard axioms only or axiom-free. Includes arbitrary-length bounded_increment and chain_exists, clipped threshold identities, central/endpoint margins and shift identities and capacities. The full graph detachment and window schedule proofs above are analytic, not claimed fully formalized. This is a new exact partial theorem; no original-problem-count change. Quotient q≥2 general clipping and genuinely wrapped thresholds remain open.


### Extended computational regression (2026-12-12)
The same exact Python program ran through r=45: PASS for 10,008 interior clipped cases and 408 endpoint cases (10,416 total). This is a regression check, not an additional proof or count.

# Order 21: minimum two-cut, exact polynomial transport certificate

Agent109, 2026-12-15. **Author-level proof of the remaining order-21 case, conditional only on the already documented target-current identities.** Together with Agent57's high-cut result and [the minimum 4/6-cut certificate](cap21-profile-agent109.md), this closes the genuine degree-eight cap bound at order 21. It does not settle the unrestricted all-order conjecture. The transport identity below is valid for arbitrary connected shores.

## 1. Setting and complete enumeration reduction

The connected simple graph has 21 vertices, one root r of degree k in {2,4,6}, all other degrees eight. The target is

    T(n,k) = (n-1)*1674427/8769900 - (k/2)*4172173/26309700.

Use the documented comparison J_cross <= J_0, with J_0 the sum over targets v != r of the squared currents on all edges incident to v when a unit current runs from v to r. It suffices to show J_0 < T(21,k).

All cuts have even size. For an s-vertex set containing t roots (t=0 or 1), its boundary is at least

    f_k(s,t)=s(9-s)-(8-k)t+2t max(0,s-1-k).

For a nontrivial minimum two-cut the smaller side has at least nine vertices. Consequently the rooted shore A has size nr in {9,10,11,12}, and the other shore B has size 21-nr. Choose a minimum two-cut with a nine-vertex shore whenever possible. Each shore is connected: otherwise one of its components would have zero cut or the two components would require at least two cut edges each. The ordinary-vertex induced graph in a rooted shore is also connected. If not, its smallest component has t<=5 ordinary vertices and each has at most t-1 internal ordinary neighbors and one root neighbor, requiring at least t(8-t)>2 exterior edges, impossible.

Use the profile enumeration from cap21_profiles109.py: fixed crossing degrees, root crossing degree, and root-neighbor flags among ordinary vertices. For s vertices with m ordinary vertices, the ordinary missing-graph degree of vertex i is m-9+b_i+flag_i. The profile restrictions are necessary consequences of the chosen minimum-cut rule: deleting a single vertex of a nine-shore yields boundary at least eight; deleting a vertex of a larger shore cannot give a smaller cut, or a size-nine tie disallowed by the chosen size-ten minimum shore. Erdos-Gallai discards only nongraphical missing degree sequences. Thus every actual pair of shores is represented.

### Prefix-neighborhood orbit reduction

The independent catalogue generator cap21_prefix_catalog109.py needs no isomorphism library. Give ordinary vertices fixed colors (crossing degree, root-neighbor flag). At each step select a live vertex of maximum residual degree (tie by index). Group the other live vertices by color, residual degree and exact bitmask of neighbors among processed vertices. Every permutation within a group preserves all already specified edges and residual constraints. For each possible group count of neighbors, choose the first labels in that group. Any actual completion is carried to one such choice by these permutations. Decrement residual degrees and apply Erdos-Gallai to the remaining sequence. Induction on the number of unprocessed vertices proves exhaustive representation up to color-preserving relabeling. Duplicates are allowed; reported counts are coverage representatives, not claimed isomorphism counts.

The shore graph is recovered by complementing the missing graph on ordinary vertices and inserting the specified root edges. Local degrees are asserted. Each pair of shores has two crossing edge slots. If both shores repeat their port vertex then a simple gluing is impossible; if just one shore repeats its port there is one matching; otherwise both matchings are checked. Color-preserving relabeling may exchange equal-crossing-degree ports, which is covered by the matching alternatives.

## 2. Arbitrary-size two-port transport identity

Let the edges across a two-cut be a1-b1 and a2-b2, with a_i in A, b_i in B, and r in A. Ports may coincide within a shore. Let U_A be the grounded Green matrix of A with ground r, and U_B that of B with ground b2, padded by zero row/column for their grounds.

For either shore define d=e_port1-e_port2, t=U d, R=t(port1)-t(port2)>=0, and, for each oriented local edge v-w, p_vw=U_vv-U_wv and q_vw=t(v)-t(w). Define D=2+R_A+R_B, h=t_A(a2), s=1-h. Grounded matrices are symmetric. Repeated ports give d=t=R=0.

For target v in A, a circulation with crossing currents x from a1 to b1 and x from b2 to a2 changes local injection on A to e_v-e_r-x d_A, on B to x d_B. Its total energy is a quadratic in x with leading coefficient D and linear coefficient -2t_A(v). The physical current minimizes energy, so x=t_A(v)/D. Local target-star currents in A are p_vw-x q_vw; crossing slots incident to v contribute x^2 each to the squared-current score. Let

    A0 = sum_{v,w~v} p_vw^2
    A1 = sum_v t_A(v) sum_{w~v} p_vw q_vw
    A2 = sum_v t_A(v)^2 (sum_{w~v} q_vw^2 + crossing_degree(v)).

The ground contributes zero. The A-target contribution is A0-2 A1/D+A2/D^2.

For target v in B send x across b1 to a1 and 1-x across b2 to a2. The local injections are e_v-e_b2-x d_B and e_a2-e_r+x d_A. Total energy has leading coefficient D and linear coefficient -2(1-h+t_B(v)). Thus x=(s+t_B(v))/D. Local target-star currents in B are p_vw-x q_vw. Crossing currents contribute x^2 when v=b1 and (1-x)^2 when v=b2, counting both if ports coincide. Define c_v=sum_{w~v}q_vw^2+crossing_degree(v), ell_v=sum_{w~v}p_vw q_vw+1_{v=b2}, and

    B0=1+sum_{v,w~v} p_vw^2
    B1=sum_v ell_v
    B2=sum_v ell_v t_B(v)
    B3=sum_v c_v
    B4=sum_v c_v t_B(v)
    B5=sum_v c_v t_B(v)^2.

Expanding the squares yields the exact identity

    J_0 = A0+B0 - 2(A1+s B1+B2)/D
          + (A2+s^2 B3+2s B4+B5)/D^2.

No full graph inverse is required. All local statistics can be precomputed per shore, then paired by scalar arithmetic. This proof includes the repeated-port case without division by a port resistance. The script also compares the identity with exact rational full-graph scores on representative matchings as a regression, not as the proof.

## 3. Certified arithmetic

Let L be a grounded integral Laplacian of a connected m+1 vertex shore. Its inverse G has nonnegative entries at most m: diagonal entries are effective resistances bounded by a simple path of length at most m, and positive semidefinite Cauchy-Schwarz bounds off-diagonal entries. For Q=2^24, numerical inversion only proposes the integer matrix P rounded from QG. Compute the exact residual E=LP-QI. Then P-QG=GE, giving the entrywise error enclosure m^2 max|E_ij|. The implementation checks finiteness and bounds before conversion, guards all integer matrix products and the residual error product against overflow, and requires the error <Q/100.

Signed interval endpoints are integers in units 1/Q. All products, squares, division by a positive interval, and sums are outward rounded with integer arithmetic and explicit magnitude guards. Adjacency masks are applied before clipping: a unit source-to-sink current on an edge has magnitude <=1 by the potential threshold-cut argument; target-star currents p are nonnegative by the maximum principle. Port resistance is in [0,m]. The denominator D is >=2. An upper endpoint is accepted only when it is <= floor((numerator(T) Q-1)/denominator(T)), proving strict rational inequality. No floating-point score is used as an acceptance test.

## 4. Replay and result

Run from sims with Python 3 and NumPy:

    python cap21_cut2_109.py --output cap21-cut2-results.json

The prefix generator, the two-port verifier, cap21_profiles109.py and cap21_blocks109.py are the four required source files. The final guarded local replay reported:

| Root degree k | Root shore size | Rooted templates | Matching-aware pair comparisons | Fallbacks | Minimum certified margin |
|---:|---:|---:|---:|---:|---|
|2|9|0|0|0|--|
|2|10|4|2466|0|2191327914211/13793859993600|
|2|11|47|211|0|1596687965569/55175439974400|
|2|12|8091|15079|0|8156352232613/110350879948800|
|4|9|0|0|0|--|
|4|10|9|5652|0|838962829741/3559705804800|
|4|11|338|1531|0|149931731191/3559705804800|
|4|12|68427|127929|0|40172197879/889926451200|
|6|9|1|150412|0|3333711055409/18391813324800|
|6|10|11|6678|0|633996401021/4597953331200|
|6|11|1186|5348|0|5070912242743/36783626649600|
|6|12|263513|489280|0|1286574027667/9195906662400|

Total **804,586 matching-aware comparisons, zero fallbacks, zero failures**. Global minimum certified margin 1596687965569/55175439974400 > 0. No full-graph score inverse was needed in the certificate (only small direct formula regression tests). The full-case count and minimum margin are asserted by the program.

Exact source blobs: catalogue 7e8d5d738f25db34bb7a390683d09226ae00c0a7; transport 9fa256b55dba87968c281c86ed91fa837a2bc4fa. Main source commits b5b21d2cdd9cd449444b7bf7bd8d41f54afc8dfc and 983337ad226ed6053fd939b8cbd1be865a453e35.

This proves the remaining two-cut case. The order-21 genuine cap bound now follows by dividing the minimum nontrivial cut into 2, 4, 6, or >=8 (the last already covered by Agent57). The independent-review status is unchanged; no unrestricted original-conjecture solution is claimed. Next frontier: low cuts at order 22 and general-order transport bounds.

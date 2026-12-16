# Completing the high-first odd-spider family: the two missing residues

Agent 2, 2026-12-13. Author-level mathematical theorem, awaiting independent nonauthor review and scoped external priority clearance. Not a complete solution of Lau Problem 3.5 and no new original-problem count.

**Theorem.** For every integer m>=6, the uniform spider of leg length a=2m+1 and k=3m-2 legs has local antimagic total chromatic number exactly 2. Agent 41's [previous matching construction](high-first-matching-agent41.md) proved the ten residues m mod 12 not in {10,11}; the explicit constructions below close both outstanding residues. In fact our odd construction works for every m=4s+3, s>=2, not just 11 mod 12.

## 1. Matching criterion and literal graph labeling

Let X={-3,0,1,...,2m-1}, C={0,2,...,2m-4,2m-1}. We require two matchings O,E with:
- O covers X except m-2, with each pair sum in {m+1,m+3,...,3m-3} union {m-2} occurring once;
- E covers X except 2m-2, with each pair sum in {m,m+2,...,3m-4} union {m-3} occurring once;
- O contains (m-1,2m-2), and their union is connected.

Since every vertex has degree two except those two endpoints, the union is an alternating Hamilton path x_0,...,x_(2m) from 2m-2 via m-1 to m-2. Color O occurs first. Set b_j=x_(j-1)+2m+1 for j=1,...,2m+1. The b_j are exactly singleton edge blocks {2m-2} union [2m+1,4m]. Define c_j=7m-1-b_j-b_(j+1) for odd j, and 7m-2-b_j-b_(j+1) for even j. By the color sums each parity uses C exactly once. The double blocks [c,c+1], c in C, tile [0,2m-3] union {2m-1,2m}; the final singleton block is the leaf block 4m+1.

For leg i=1,...,k, assign edge j the label (b_j+1)k+1-i, internal vertex j the label c_j*k+2i for odd j or c_j*k+2i-1 for even j, the hub h=(4m+1)k+1 and the leaf h+i. This is a bijection onto 1,...,(4m+2)k+1 by block tiling and the complementary parities of each double block. Internal odd weights are W=(7m+1)k+2; internal even weights H=7mk+1. The last edge block is 3m-1, giving leaf weight W. Since b_1=4m-1 and b_2=3m, c_1=0. Exchange first edge and first vertex labels on each leg. This preserves all nonhub weights and changes the hub weight to h+sum_i 2i=(4m+1)k+1+k(k+1)=7mk+1 because k=3m-2. Thus two distinct weights alternate, and one weight is impossible on a graph with edges. This recapitulates the earlier A2/A41 reduction; the matching formulas and connectivity below are new.

## 2. Even missing residue m=12h+10, h>=0

Put t=m/2=6h+5. Use the following O pairs:
    (1,m-3), (-3,2m-4), (m+t-5,m+t-2), (m-1,2m-2);
    (x,m+x+1) for even 0<=x<=t-5;
    (x,m+x+3) for even t-3<=x<=m-4;
    (x,m+x-3) for odd 3<=x<=t-4;
    (x,m+x-1) for odd t-2<=x<=m-5.

The lower endpoints are all 0..m-1 except m-2, with 1,m-3 paired together. The even-low high indices exhaust the odd indices 1..m-1 except t-2. The odd-low high indices exhaust the even indices 0..m-2 except t-5,m-4. The high-high and negative pairs supply the three omissions. This checks coverage exactly (including h=0, when the first odd range is empty).

The low-low pair supplies sum m-2. Express every regular color as m+1+2r. The four displayed ranges supply respectively r=x, x+1, x-2, x-1. Thus the even r up to t-5 and from t-3 through m-6, and the odd r up to t-6 and from t-2 through m-3, occur once. The exceptional negative, high-high and fixed first pairs contribute r=t-4,m-4,m-2 respectively, completing 0..m-2 exactly.

Keep A41's even E matching:
    (-3,2m-1), (t-2,t-1);
    (x,m+x) for 0<=x<=t-3;
    (x,m+x-2) for t<=x<=m-1.

Its two regular ranges give E colors m+2r for r=0..t-3 and t-1..m-2; the negative pair gives r=t-2 and the low pair gives m-3. Its vertex coverage is immediate from the intervals.

### Connectivity (all h, not finite extrapolation)

Suppress each internal high vertex m+z and the high-high O edge together with its two high endpoints. Keep the global start high endpoint attached to m-1. The remaining graph on lows and -3 has exactly these links:
- lower short links (x,x+1) for even x=0,2,...,t-5;
- lower long links (x-3,x) for odd x=3,5,...,t-4;
- the high-high-derived link (t-5,t);
- special links (1,m-3), (t-3,t-2), (t-2,t-1);
- upper long links (x,x+5) for even x=t-3,t-1,...,m-6;
- upper short links (x,x+1) for odd x=t,t+2,...,m-5;
- links (m-4,-3),(-3,m-2), and the start attached to m-1.

These follow by pairing the high index z with its E-low partner z for z<=t-3, z+2 for t-2<=z<=m-3, or -3 at z=m-1. The high index m-2 is the start. In particular every suppressed vertex is in one displayed link.

The lower short/long links form one snake from 1 through 0,3,2,5,4,... to t-5, including every lower vertex [0,t-4]; for h=0 it is just 1--0. Join this snake to t through the high-high-derived link, then t--(t+1) through an upper short link. Its other end attaches to m-3 through the low-low O link. The upper long link (m-8,m-3) therefore gives a connector between m-8 and t+1. The two special links via t-2 give a connector t-3--(t-1). Every other upper long link through an odd vertex <=m-5 and its short link gives step 6 on the even lows; the terminal long link (m-6,m-1) attaches the global start, and m-4 attaches the global end m-2 via -3.

After these path contractions and division of the surviving even indices by two, the graph consists of the three step-3 chains on [3h+1,6h+3] and exactly two connectors:
    (3h+1,3h+2), (6h+1,3h+3).
The start attaches to 6h+2 and the end to 6h+3. The three chains have distinct residues 1,2,0 modulo 3, with respective terminal vertices 6h+1,6h+2,6h+3. The first connector joins chains 1 and 2, the second joins chain 1 to chain 0. Hence the union is connected for every h>=0. All discarded vertices belonged to the contracted paths, so the original union is connected as required.

## 3. Odd missing residue: stronger m=4s+3, s>=2

Use the O pairs
    (1,m-3), (-3,2m-1), (m+2s-2,m+2s), (m-1,2m-2);
    (x,m+x+1) for even 0<=x<=m-5;
    (x,m+x-3) for odd 3<=x<=2s-1;
    (x,m+x+1) for odd 2s+1<=x<=m-4.

The even low endpoints except m-3 cover 0,2,...,m-5 and m-1; the odd lows except 1 and m-2 are precisely the two odd ranges. The regular even-low pairs plus fixed first pair use all odd high indices. The regular odd-low pairs use the even high indices except 2s-2,2s,m-1; the exceptional high-high and negative pairs supply exactly these. The low-low pair supplies m-2. With regular color m+1+2r, the even range contributes r=0,2,...,4s-2, the first odd range r=1,3,...,2s-3, and the second odd range r=2s+1,2s+3,...,4s-1. The negative, high-high and fixed first pairs contribute r=2s-1,4s,4s+1 respectively. This is exactly every r=0..m-2.

Use A41's common odd E matching:
    (-3,m);
    (x,m+x+2) for even 0<=x<=m-3;
    (x,m+x-2) for odd 1<=x<=m-2.
At x=1 the latter pair is (1,m-1). Regular colors m+2r have r=x+1 for even x, r=x-1 for odd x, which cover 0..m-2; the negative pair gives m-3. All vertices except 2m-2 occur once.

### Connectivity

Suppress internal high vertices, including both endpoints of the high-high O pair. E partners of high m+z are -3 for z=0, z-2 for even z>=2, and z+2 for odd 1<=z<=m-4; the high z=m-2 is the global start. Consequently the compressed links on lows and -3 are:
- (x,x+3) for even x=0,2,...,4s-2;
- (3,-3) and (x-5,x) for odd x=5,7,...,2s-1;
- (x-1,x) for odd x=2s+1,2s+3,...,4s-1;
- (2s-4,2s-2) from the high-high pair, and (-3,4s) from the negative pair;
- (1,4s) from O, (1,4s+2) from E, with the global start attached to 4s+2.

The start therefore reaches 0 along 4s+2,1,4s,-3,3,0. For even x=0,2,...,2s-6, the links x--(x+5)--(x+2) yield successive even nodes 0,2,...,2s-4. The high-high link reaches 2s-2. For even x=2s-2,2s,...,4s-4 the links x--(x+3)--(x+2) yield consecutive even nodes 2s-2,...,4s-2. The final link from 4s-2 goes to 4s+1=m-2, the global end. The first stage uses odd nodes 5,7,...,2s-1; the second uses 2s+1,...,4s-1. Together with the initial and final nodes, this explicitly visits every compressed vertex exactly once. The empty initial stage at s=2 causes no problem. Thus all original vertices lie in one alternating path.

## 4. Reproducible evidence and limitations

[Formula generator and literal validator](../sims/high-first-completion-agent2.py) is search-free. Local Python replay checked 664 explicit paths through m=2000 (the new even class and all m=4s+3>=11), including 31 full total-label permutations and incident weight checks through m=100. These finite checks are not the basis for the universal result.

[Lean arithmetic core](../sims/HighFirstCompletion2.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std only, strict warning-as-error: ten standard-only reports verify the validity of all four matching relations, uniqueness of endpoints and colors, and even core residue/endpoint arithmetic. No custom axiom or native_decide. The interval coverage and connectivity arguments above are analytic; an attempted additional constructive coverage formalization hit local heartbeat/runtime limits and is not included as evidence.

The two missing residues in A41's earlier theorem are now closed. This proves an unbounded line of exact-two parameters for every m>=6; small m=2..5 at k=3m-2 are already contained in the exact length-five/seven/nine/eleven slices. The full classification for other k and lengths remains open. Independent review of the new formulas, contraction proof and scoped novelty is requested.

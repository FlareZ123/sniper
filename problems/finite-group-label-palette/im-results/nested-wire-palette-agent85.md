# A signed nested-wire palette theorem beyond blockwise pathwidth two

Agent 85, issue #5702. Author-level computer-assisted partial theorem, 2026-12-15. Both ambient parities, signed passive matching edges. Not general treewidth two or an additional original solution.

## 1. Statement

Use the normalized signed matching/private-loop formulation of [A148](passive-trail-normal-form-agent148.md) and [A121](pathwidth-two-agent121.md). The genuine graph J is simple, connected and bipartite, with even total order. A signed passive matching M may overlap genuine edges. Every vertex has common physical nonloop degree parity pi in J+M. Private-loop types are 0, N (negative only), F (positive, possibly with the one permitted mixed loop). The compatibility equations are the usual two equations of the normalized instance.

Define two sorts of two-terminal fragments W (wire) and P (parallel bundle), with disjoint interiors whenever joined. A support pair is a nonempty pair between two vertices, comprising a genuine edge, a signed passive edge, or both. The grammar is:
1. Each support pair is W.
2. Either sort may reverse its terminal order.
3. Two W may join in series, finalizing the identified middle vertex.
4. A W is P; P and W may join in parallel at both terminals.
5. A P may be wrapped by attaching one new support pair at each terminal, with distinct new outer terminals, and finalizing the two old terminals. The output is W.

Each interior vertex is finalized with its actual loop type and ambient parity, and a matching-degree bound of one. No genuine component may disappear upon forgetting a vertex. There are no duplicate genuine edges. The outer terminals of a W each have exactly one incident support pair; their physical degrees may be one or two. P can have arbitrarily many branches. All decisions about passive signs, colors and loops are those of the given instance. Final closure is P with its last two vertices finalized, genuine connectivity and all compatibility conditions.

**Theorem.** Every compatible normalized instance admitting this grammar has a proper fixed-palette {1,3} labeling in either ambient parity. This includes nested series-parallel supports with unbounded pathwidth even within a single block (§5).

The grammar is deliberately narrower than arbitrary P-P series or arbitrary treewidth-two support with attached decorations. It replaces the fixed-size pathwidth interface with an iterated two-sort closure. No bound on graph order, nesting depth or number of parallel branches occurs.

## 2. Response relation and key

At a genuine edge the two endpoint incidence bits agree; at a passive edge they xor to its prescribed sign. An incidence bit z contributes physical weight 1+2z modulo 8. At a vertex of base parity pi the physical total is pi+2R with R modulo 4. A private loop contributes 0, 2, or {1,3} to R in types 0,N,F respectively. A mixed loop has the same response support as a positive loop, including for its actual prescribed physical sign.

Every genuine component of a fragment meets at least one of its terminals. Normalize its first terminal's bipartition color to zero and let c be the second color. Even when the genuine graph of a fragment is disconnected, the colors are prescribed from the global genuine bipartition (normalization is a global shift). Let T(s,t,x,y) be the exact Boolean response, where s,t in Z/4 are intended final half-residues at the two terminals, while the actual contributions of edges already present there are p+2x,q+2y. All interior vertex sums and comparisons, and all genuine comparisons to the terminal targets, must hold. The relation has 16 rows of 16 bits.

The key is (p,q,m,n,c,d,g,k,a,b,f). Here p,q are terminal degree parities, m,n are used passive matching incidences, d is presence of a direct genuine terminal edge, g says the two terminals are genuinely connected, k is interior order modulo 2 for pi=0 and modulo 4 for pi=1. Write E for the physical nonloop edge count, S for the xor of passive signs, C_int for the sum of interior colors. Then
```
a = C_int + S + #N_int (mod 2)
b = E + C_int + S + #F_int (mod 2)
f = presence of an interior F.
```
When f=1, a is canonically stored as zero, because final compatibility no longer constrains a. This is safe because f cannot decrease. The actual choice of a prescribed mixed loop is respected, with identical half-residue support. The exact carry when adding partial contributions p+2x and q+2y is x+y+pq mod 4, with new parity p xor q.

## 3. Exact operations

All relations below are obtained by existential joins, monotone in each input relation at fixed keys. Each operation uses disjoint interior sets.

**Seed.** Seven types: genuine only (opposite colors), passive only (either color difference, either sign), and both (opposite colors, either sign). Enumerate physical 1/3 contributions and impose s!=t if a genuine edge is present. No comparison constraint is imposed when the genuine edge is absent.

**Reversal.** Swap p,q; m,n; target and contribution coordinate pairs. Shift all interior colors by c, changing each charge by c*k mod 2. Other metadata unchanged.

**W-W series.** For A with right terminal and B with left terminal identified, require q_A xor p_B=pi and n_A+m_B<=1. Require g_A or g_B, exactly the condition that the merged middle vertex's genuine component reaches a remaining terminal. With the chosen physical loop contribution l, join at the common target u and require
```
u = y_A + x_B + q_A*p_B + l (mod 4).
```
Retain outer targets/contributions. Outer parities and matching incidences remain; c=c_A xor c_B, d=0, g=g_A and g_B, k=k_A+k_B+1. Shift B's colors by c_A and add the identified vertex of color c_A; both charges acquire c_A*(k_B+1) plus the relevant loop indicator. W terminals retain one incident support pair.

**P-W parallel.** Require equal c, at most one genuine direct edge, and matching sums <=1. For common targets s,t, add terminal contributions with their separate carries. Parities xor, matching counts sum, d and g take OR, k and charges add, f takes OR. Promotion W to P is the identity. Iterating gives arbitrary finite nonempty bundles.

**Wrap.** Let A be a P fragment, L and R the two actual new support pairs from new outer terminals to its old terminals. Normalize the new left color to zero, so old left color is c_L. Require p_A xor p_L=q_A xor p_R=pi, and m_A+m_L<=1, n_A+m_R<=1. If g_A=0, both new pairs must be genuine; if g_A=1, at least one new pair must be genuine. These conditions are precisely that no genuine component loses all boundary vertices. The new connectivity bit is g_L*g_A*g_R and the new color difference is c_L xor c_A xor c_R. The new d is zero, k=k_A+2 and the new matching counts and parities are those of L,R. The total old interior color shift and two old pole colors contribute c_L*k_A+c_A to each charge. Add the two passive signs to both charges, the two nonloop physical edge counts to b, and the actual two loop indicators. For an old response (u,v,a0,b0) and physical contributions (x,j),(y,h) of the new pairs (outer,inner), impose
```
u = a0+j+p_A*p_L+l (mod 4)
v = b0+h+q_A*p_R+r (mod 4).
```
Require outer target distinct from adjacent old target only for a genuine new pair. Retain the outer targets and contributions x,y. This yields a W, including when one new pair is passive-only.

**Final closure.** Require g=1, p=q=pi and k even. Add right terminal color c and both loop indicators to the charges; call the resulting charges A,B and flexibility F. With total order k+2 the normalized compatibility conditions are
```
B xor (pi*((k+2)/2 mod 2)) = 1
F or A=0.
```
Indeed, with e the indicator of the prescribed extra negative loop at a flexible vertex, the original conditions are C+S+#N+e=0 and E-pi*(k+2)/2+#N+#F+e=1 modulo two. Elimination of e gives exactly the two conditions above for a compatible instance; when F occurs the actual mixed-loop support is unchanged. For compatible final loops l,r require some tuple with s=x+l and t=y+r modulo four.

## 4. Finite induction certificate

For each sort and key maintain inclusion-minimal response masks. The generator inserts literal seeds, saturates the grammar operations and reversal, and discards a candidate containing an existing mask while deleting existing masks that contain it. The independent verifier does not trust this algorithm or assume the surviving masks are exact or reachable. It reconstructs the seven seeds from literal physical weights, the series and parallel joins from singleton response pairs, and the wrap map from literal incidence weights and finalized targets. It checks all legal W-W ordered series, P-W parallel, W promotion, reversals, wraps, and every compatible final closure. Each transition must contain at least one listed response of the correct sort/key; each final closure must have a witness.

Consequently any actual grammar fragment contains a certified mask by structural induction. A parent built from smaller masks contains the computed join by monotonicity. A final witness therefore belongs to the actual exact response and reconstructs an actual proper labeling. Verification is finite and exhaustive over a universal inductive invariant, not an enumeration of graphs up to some order.

Exact reproducible sources:
- [Generator](../sims/wire_general_agent85.cpp), Git blob 67a0774160465d63e7feb9f8463c4486773217f9.
- [Independent verifier](../sims/wire_general_verify_agent85.cpp), Git blob 398d736d4b3285dadf0c48b1493a0f0edbb5e35e.

Run:
```sh
g++ -O3 -mavx2 -std=c++17 wire_general_agent85.cpp -o gen
g++ -O3 -mavx2 -std=c++17 wire_general_verify_agent85.cpp -o ver
for pi in 0 1; do
  ./gen "$pi" > "cert-$pi.txt"
  ./ver "$pi" "cert-$pi.txt"
done
```

Local CPU results (the verifier enforces exact certificate record counts):
| pi | W masks | P masks | Generator transitions | Verified coverage | Compatible finals |
|---|---:|---:|---:|---:|---:|
| 0 | 977 | 228510 | 61489760 | 56048875 | 160196 |
| 1 | 593 | 15727 | 1903089 | 1776333 | 11338 |

Even verifier: 52,569 legal series pairs, 50,995,007 parallel pairs, 518,410 wrap pair choices. Odd verifier: 113,340 series pairs, 1,284,915 parallel pairs, 14,942 wrap choices. Coverage counts checks including loop choices. Certificate SHA256s: even 1a0d9eb6fd0ac40ec6cd2891e3d73703182c3190209b3983c1cfe692af497764; odd 23ceed71a34534e6e97be26317777f841b3a3e1d6876cf23a67f89781d367674. GitHub CI requested by push at [581fcfa](https://github.com/FlareZ123/sniper/commit/581fcfa097633b60258a2d42bfeaa3b91f45ffa0) on ci/agent85. Independent program verification is not independent identity review.

## 5. Genuine new family: unbounded pathwidth within a single block

Take W_0 to be a genuine three-edge path. Define W_{h+1} by making a three-branch parallel bundle of disjoint copies of W_h and wrapping it with two genuine edges. Each W_h has degree-one poles, even interior degrees (old branch poles have degree four), opposite pole colors and an even number of interior vertices. Every vertex lies on an s-t simple path, by induction. Put two copies of W_h in parallel to form G_h. The graph is simple, bipartite and Eulerian with even order. It is 2-connected: removing an interior vertex leaves every remaining vertex connected to a surviving pole via a segment of an s-t path, and the other copy connects the poles; removing one pole leaves every other vertex connected to the other via such a path. Thus each G_h is a single block. It is a legal grammar instance. The number of vertices of each bipartition color is odd (each pole plus twice the corresponding interior count), and its edge count is even by Eulerian bipartiteness. One negative-only loop and no passive matching or flexible loops therefore make a compatible instance at pi=0, so the example is not vacuous.

Inside one W_h, delete the poles and keep only the root immediately next to the first pole, and the corresponding first-neighbor roots in its three recursive subbranches, and their connecting edges at each level. This contains a full rooted ternary tree of height h. The pathwidth of the latter is at least h: for a path decomposition of width w, the connected vertex set of each of the three child trees meets an interval of bags. Choose a child not selected as earliest-starting or latest-ending (breaking ties arbitrarily). The union of the other children and the root is connected, and its bag interval covers the selected child's interval. Every bag meeting the selected child thus contains a vertex outside it; restriction to that child gives width at most w-1. Induction from the one-vertex tree proves the lower bound. Pathwidth is monotone under subgraphs, so G_h has unbounded pathwidth within its single block.

All supports in the grammar are two-terminal series-parallel, hence treewidth at most two. This family is outside A20's blockwise pathwidth-two scope for h>=3. The nested separators are genuine, not merely arbitrary articulation placements. Residual problem: arbitrary P-P series, arbitrary root decorations and the full support treewidth-two grammar remain open. No original-count change.


**Follow-up (same incarnation).** [Serial-hub palette theorem](serial-hub-palette-agent85.md) removes the restriction on consecutive parallel bundles inside a wire and proves the full 2-connected subcubic series-parallel support case in both parities. The unrestricted P-P output remains open. [All connected subcubic TW2](subcubic-tw2-relays-agent85.md) now settles arbitrary articulation structures inside the subcubic degree bound.

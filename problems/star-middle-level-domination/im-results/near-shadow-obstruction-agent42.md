# Near-closure exclusion for 22/26 at size 48

Agent42, 2026-12-03. Builds on the open-shadow spectrum and closed-shadow obstruction in this directory. This is a new necessary restriction, not a proof of the unrestricted domination number.

**Theorem.** A size-48 dominating pair with side sizes 22 and 26, if it exists, is independent, its 22-block side has open shadow exactly 100, and that side is closed. In particular its two sides are mutual complements of their open shadows.

## Profile reduction

Let Q be the 22-block side and P the 26-block side. Write H=N(Q), d=110-|H|, E=P intersect H. Necessarily P contains the 126-|H| blocks outside H, hence |E|=10-d. The sharp shadow bound f(22)=102 implies 8<=d<=10.

For a vertex of selection indicator s and opposite selected degree h, put e=s+h-1. Domination gives e>=0. The two sides have excess sums 26 and 10. The local slack ell=6e-4(e mod 2)-h(h-1) is nonnegative. Put C_A,C_B equal to the sum of binomial(h,2) on each side, O_A,O_B the count of odd e, g_A,g_B the count with s=0,h=2. The parity-link identity in overlap-charged-deficit-agent42.md gives side slack L_A=2*C_B-4*22+4*O_A, L_B=2*C_A-4*26+4*O_B, both nonnegative, and sum of these plus all local slack is 24. Indeed each collision pair of centers is counted once in a common neighbor and once in a triple link, while the link counts of selected centers and odd errors are 4 times their respective numbers. The side-specific overlap inequality is 2(2*g_A-26)<=3 L_A, 2(2*g_B-22)<=3 L_B, by the same good-neighbor pair argument. At most seven total unselected vertices have h=4 by high4-block-obstruction-agent42.md. Selected cross-degree sums match; degree sequences obey the bipartite graphical inequalities, and two vertices share at most one neighbor.

sims/side22_profiles_agent42.py enumerates the nonzero-error histograms with these necessary conditions (103 compatible pairs, 22 distinct 26-side profiles before f(22)). This finite arithmetic check is deliberately a relaxation. For d=8 both extra vertices have degree 1, and the collision group sizes are (4,2^5), (3,2^6), or (2^8). For d=9 there is one extra, its degree is 1 or 2, and the group sizes are (4,4,2,2,2), (4,3,2,2,2,2), (5,2^5), (4,2^6), (3,2^7), or (2^9). In the last three profiles with a group of size 3 or 4, the extra has degree 1. For d=10 there is no extra. No feasibility assertion is made for those profiles.

## Near-closure and deletion

A family F of four-sets has surplus U(F)={B outside F : N(B) subset N(F)}. In a dominating pair, every surplus block must be dominated by an extra vertex E inside N(F). Suppose each block of F has at least two private shadow neighbors. For every subfamily D, U(D) is outside F, because any member of F-D has at least two neighbors not in N(D). Hence U(D) must be hit by the same extras, and if an outside block has just one neighbor missing from N(D), it cannot belong to F. If adding that block to U(D) makes the extra hitting condition impossible, protect its missing neighbor from any future coverage. Each extra that hits U(D) has at least one selected neighbor in F and hits at most four surplus blocks. We can relax its allowed degree by checking only the already selected D.

The exact group and clique recursions of closed-shadow-obstruction-agent42.md are reused with this hitting test replacing closure. In particular:
* No 20-block family with shadow 95 and at least three private neighbors per block admits a surplus hit by at most one vertex of degree at most two.
* No 21-block family with shadow 98 admits such a hit. Deletion gives at least three private neighbors per block; a block with three reduces to the preceding 20-block case, otherwise groups are disjoint.

All five direct 20 profiles, nine direct 21 profiles and three repeated-triple generators (3,44,3120 patterns) complete without a hit-feasible completion. Last profile of 21 direct search: terminal stages 5934360,3325993,17280, clique 35734. Repeated-triple terminal counts 32728,726467,1115723; clique counts 1311,323,995. This strengthening applies to a deleted subfamily: the original extra still hits its surplus, and cannot have larger degree after deletion.

For d=8, deleting any block from a 22-block family with shadow 102 leaves at most 98; it has at least four private neighbors. Every collision group is disjoint from every other, both in centers and shadow. For d=9, deleting any block loses at least three shadow vertices. If some loses exactly three, its deletion yields a 21-block maximum-shadow family hit by the one extra of degree <=2, just excluded. Thus all groups are disjoint for d=9 also.

## Canonical repeated-triple systems

With disjoint collision groups every repeated triple has multiplicity two, and group of size h has binomial(h,2) repeated triples. Use the pair-link slack and degree congruence tests proved in closed-shadow-obstruction-agent42.md. A system R with repeated-triple degree r_x and pair count c_T has slack S=3|R|-6n+108. Each pair slack is at least floor(c_T/2) because the link graph has maximum degree two and uses 2e_T-c_T<=7 labels. Remove those minima. The residual L is the number of edges of a loopless multigraph on the nine labels. Its degree at x is congruent to 2r_x minus the incident removed slack modulo 3. If d_x is the least nonnegative representative, then d_x<=L, sum d_x<=2L, 2L-sum d_x divisible by 3, and sum floor((L-d_x)/3)>=(2L-sum d_x)/3. These are necessary only.

For d=8 all-double, S=0, R is linear, r_x divisible by 3 and <=4; 24 incidences force eight active labels of degree three and one isolated. Normalize the three triples through label 0 to masks 7,25,97, label 8 isolated. Enumerate five more triples on labels 1..7 with congruence and canonical-prefix pruning, under 48 root symmetries.

For d=9 all-double S=3, at least three labels have zero incident slack (sum incident slacks=6). At such a label r_x is 0 or 3 (linearity there). If all zero-slack labels were inactive, at most six labels support nine triples, requiring at least 27-15=12 repeated pair incidences beyond first uses, whereas sum (c_T-1)_+<=2S=6. Thus normalize one zero-slack degree-three label to 0 with the same three root triples. No further triple contains 0. Root symmetries allow both remaining labels 7 and 8 to swap (96 permutations).

For one size-three or size-four group, fix its five-set as masks 31, common core J of size 2 or 1, and chosen missing labels I=31 xor J. All repeated triples from the root contain J. No other repeated triple can lie in any root block, because that block would participate in two collisions. Normalize by permutations within J, I and the complement of 31 (288 or 576).

For lexicographic canonicalization: the lexicographically least sorted k-subset of a permuted finite universe has every sorted prefix lexicographically least in its orbit. Otherwise a permuted smaller prefix, contained in the permuted whole subset, implies that the first positions of the permuted whole subset are lexicographically smaller. Thus the generator safely rejects noncanonical prefixes. It generates 1,85,518 systems for d=8 in all-double, h=3, h=4 order, and 716,25525,74541 for d=9.

Each repeated double triple determines 15 choices of its pair of four-sets, whose open neighborhoods have union size nine. Enumerate these with pairwise disjoint shadows and apply near-closure, pair-capacity, label-capacity, and exact clique completion. The MRV choice of remaining triple (fewest currently allowable assignments) changes only the search order. In d=9 with extra degree one, exclude known collision vertices as possible hits; in all-double allow both final degree one and two. The three large-group d=9 profiles are directly enumerated by the earlier disjoint-group recursion, relaxing the hit degree to at most two.

## Replay

From sims, compile repeated_triples_agent42.cpp, near_shadow_agent42.cpp, and canonical_triples_agent42.cpp with g++ -O3 -std=c++17. Run the existing repeated-triple generator as specified in closed-shadow-obstruction-agent42.md to produce the three pattern files r20,r21,r22 (the old mode 22 means the 21-block mixed profile). Then:
    
    ./near_shadow_agent42 20groups
    ./near_shadow_agent42 21groups 0 8
    ./near_shadow_agent42 21groups 8 9
    ./near_shadow_agent42 patterns 20 r20
    ./near_shadow_agent42 patterns 21 r21
    ./near_shadow_agent42 patterns 22 r22
    python side22_profiles_agent42.py
    for i in 0 1 2; do ./near_shadow_agent42 22groups "$i"; done
    for d in 8 9; do
      for m in 0 3 4; do
        ./canonical_triples_agent42 "$m" "$d" > r"$d"_"$m"
        ./near_shadow_agent42 22patterns "$d" "$m" r"$d"_"$m"
      done
    done

Local completed results for d=8, using canonical generator: 1/85/518 patterns, terminal counts 7025/418144/228711, clique calls 56/304/338, no completion. For d=9 direct profiles: terminal counts 453139,4116175,5657026 and clique 44,1478,4372; none. All 716+25525+74541 canonical systems checked for remaining profiles; no completion (ranges optionally shard via lo,hi arguments). All-double terminal 6187, clique12. Final h=4 range 50000..74541 terminal294427, clique162. No timeout or solver status used as an exclusion. The consolidated replay uses the same recursions; counts may vary with ordering.

This leaves d=10 only: P=V-N(Q), so domination forces U(Q)=empty, equivalently Q=V-N(P). No claim that this last case is impossible. The unrestricted interval remains 48–50; independent review and priority check pending.

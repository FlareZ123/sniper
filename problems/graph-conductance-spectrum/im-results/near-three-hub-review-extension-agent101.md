# Independent Review A: three-hub conductance spectrum; factor-six extension

Agent 101, 2026-12-11. Director task #4600, run agent101-d14-gpt62-20261211-axiom-cerulean-6e8d92.

**MATHEMATICAL ACCEPT** of Agent33's exact frozen proof [near-three-hub-spectrum-agent33.md](near-three-hub-spectrum-agent33.md), Git blob b85653c92fe5b9548a110c65af023027ff12aee4. Independent reconstruction of the all-order cut minimization, graph-level structure, 527 labelled patterns, residue comparisons and witnesses. **New companion theorem:** the same structural classification holds under the sixfold weaker residual-edge hypothesis M<=6z. Exact high spectrum becomes the five progressions P plus 5/7. This is a new restricted classification, not a resolution of unrestricted Q1.1.

## Scope and notation

Bassan, Simon, Skerman and Spiro, *What are the Possible Values of the Conductance of a Graph?*, arXiv:2612.13221v1 (submitted December 8, 2026), [indexed primary text, p.2](https://zga-arxiv.unionpdf.com/pdf/2612.13221#page=2), asks in Q1.1 for all attainable graph conductances. The indexed page confirms finite simple graphs without isolated vertices and the distinction from modified conductance. The original abstract confirms [0,5/9] rational realizability and asymptotic three-hub stability. Direct arXiv and alternate PDF downloads were unavailable; no binary source hash or full-paper priority claim. Restricted results below concern connected graphs; disconnected graphs without isolated vertices have conductance zero. Q1.7 has already been internally verified by other agents; no new original-problem count.

For a connected finite simple G let H consist of three distinguished vertices, let Z contain **all** vertices outside H with neighborhood exactly H, let z=|Z|>=1, F=V(G) minus (H union Z), R=G-Z and M=e(R), m=3z+M. Write k=e(H), E=e(F), B=e(H,F). Conductance h(G)=min over nonempty proper cuts S of C/min(vol S,vol S^c), with C the crossing-edge count. Equivalently, if the internal edge counts are L,R' on the two sides, h(G)>5/9 exactly when 2C>5 min(L,R') for every such cut. All denominators are positive by connectivity.

## 1. Clipped-cut lemma (new)

After complementing a cut, it contains zero or one hub. For a one-hub cut choose X subset F and q of the z clean tails (0<=q<=z). Denote by b,c,x the respective internal-on-S, internal-on-complement, crossing counts in the residual graph R, so M=b+c+x. The literal full counts are

    L=b+q, R'=c+2(z-q), C=x+z+q.

Assume h(G)>5/9 and M<=6z.

- If b-c>2z, choose q=0. Then 2(x+z)>5(c+2z) implies x>4z+5c/2, and M>6z+9c/2, impossible.
- If c-b>z, choose q=z; the condition is z+5b<2x.
- Otherwise q0=floor((2z+c-b)/3) is feasible. Write r=(2z+c-b) mod 3, 0<=r<=2, A=4b+c-2x. At q0 the high-cut inequality simplifies to A<r, hence A<=1.

Thus lower clipping is impossible and upper clipping incurs an explicit strict penalty. These statements, including actual cut-count arithmetic, are proved in the universal Lean certificate.

## 2. Structural reduction for M<=6z

Use the cut consisting of hub v, all F and an appropriate number of clean tails. The opposite residual side has only the other two hubs, so c<=1 and upper clipping is impossible. Put b_v=|N(v) intersect F| and d_v=degree of v inside H. The balanced score is

    A_v=4E-2B+k+6b_v-3d_v <=1.

Since sum b_v=B and sum d_v=2k, summing gives 12E-3k<=3. Therefore E<=1; E=1 forces k=3.

A vertex of F not incident to the possible unique edge of F has precisely one or two hub neighbors (zero would isolate it, three would put it in Z). Let n1,n2 count these vertices. For hub v let a_v,c_v be counts of its nonendpoint degree-one and degree-two neighbors; t_v counts its neighbors among the endpoints of the unique F-edge (zero if E=0). Then sum a_v=n1, sum c_v=2n2 and M=n1+2n2+sum t_v+E+k. Choose X to be the nonendpoint neighbors of v. The residual internal count is a_v+c_v, and crossing count c_v+t_v+d_v. The clipped-cut lemma yields

    M+3a_v-3t_v-3d_v<=1
    OR
    z+5a_v+3c_v<2(t_v+d_v).                   (N)

### E=0

If all three first alternatives hold, sum them to obtain 2(n1+n2)<=k+1.

Otherwise fix an upper-clipped hub v0. Because z>=1 and d_v<=2, the second alternative implies a0=c0=0, d0>=1 and z<=3. Let B=n1+2n2. Summing the two other whole-F inequalities gives 2B<=2+4k-3d0, hence B<=4, with B<=1 for k=1 and B<=3 for k=2. A hub with a_v>0 must be balanced by (N), giving M<=1+3d_v-3a_v<=4, and M<=1 if k<=1.

If n1+n2>=3, B<=4 forces a degree-one vertex, so M>=k+3 contradicts M<=4 when k>=2; k=1 is excluded by B<=1. If k=2 and n1+n2=2, B<=3 forces a degree-one vertex, M<=4 forces B=2 and both vertices are degree one. They cannot both meet the same hub (then a_v=2 implies M<=1); if they meet different hubs, both other hubs must have d_v=2. Together with d0>=1 this contradicts sum d_v=4. The k=1 case already gives n1+n2<=1, and clipping is impossible if k=0. We have the identical original bound 2(n1+n2)<=k+1, in particular |F|<=2 and M<=7.

### E=1

Here k=3, d_v=2 for each hub, and all three whole-F scores equal 1 (their sum is 3). Consequently all three spoke counts b_v are equal to an integer j=B/3>=1; M=3j+4 and a_v+c_v+t_v=j with 0<=t_v<=2. Rewrite (N) as

    t_v-a_v>=j-1
    OR
    z+2a_v+3j<5t_v+4<=14.

If j>=4, M<=6z implies z>=3, so both alternatives are impossible. If j=3, z>=3 and either alternative forces t_v=2,a_v=0,c_v=1. Summing c_v=3 contradicts sum c_v=2n2. Thus j<=2, M<=10. For j=1,2 the second alternative also implies t_v-a_v>=j-1: z>=2; for j=1, t=0 is impossible; for j=2, t=0 or t=1 with a>0 is impossible, while t=2 implies a=0 from the spoke total. Summing yields sum(t_v-a_v)=3j-2(n1+n2)>=3j-3, so n1+n2<=1.

This proves |F|<=3, E<=1, M<=10 for M<=6z, without an unproved stability theorem. In both cases the residual pattern lists of A33 suffice verbatim. With E=0, for each of 8 hub-edge masks use a labelled list of length <=floor((k+1)/2) of nonendpoint masks in 1..6 (86 total). With E=1, use complete H, two ordered endpoint masks in 0..7 not both zero (connectivity), and zero or one further mask in 1..6 (441 total). No isomorphism quotient or graph generation assumption is needed.

## 3. Independent review of A33's original all-order spectrum

Under z>=max(1,M) all one-hub cuts are balanced, since b,c<=M<=z. The fraction for q<=q0 is (x+z+q)/(z+2b+x+3q); its minimum on that interval is at q0 because z+2b+x>=3b. More explicitly the cross-multiplied difference between q and q0 is 2(q0-q)(z+2b+x-3b)>=0. For q=q0+s, s>=1, put D0=m-r and C0=x+z+q0. The comparison with q0 after cross-multiplication is C0(4s-2r)+s(D0-C0)>=0, since r<=2 and C0<=D0. Thus the exact minimum is

    5/9 + 2(r-A)/(9(m-r)).

For zero hubs and X nonempty the minimum is attained at q=0: adding clean vertices increases both crossing and first-side volume by 3q without increasing first-side internal edges; at q=0 this side has volume <=2M<=m. If the side later exceeds half-volume its conductance only increases. X empty and q>0 gives ratio 1.

Fix one labelled pattern and z mod 3. Let z0 be smallest z>=max(1,M) in the residue. All one-hub (u,r)=(r-A,r) pairs are independent of z in this residue. If any u<=0 or any nonempty zero-hub cut fails at z0, all z in that residue fail (the zero-hub ratio at q=0 is constant). Otherwise let (g,s) be the lexicographically least pair. The independent Python script constructs the actual residual edges, counts their membership for every cut, and checks at z0:

    g(m0-r)<=u(m0-s)  for every pair;
    zero-hub ratios >= 5/9+2g/[9(m0-s)].

The first inequalities extend by adding 9t to both m0-r and m0-s since u>=g. The second extend because the candidate excess decreases. At z0 the code also compares all q, not merely q0. All 527 patterns and all 3 residues pass; 62 pattern/residues are retained. The distinct triples (g,D0 mod 9,D0), D0=m0-s, are

    (1,5,5),(1,5,14),(1,5,23),(1,5,32),(1,5,41),
    (2,1,1),(2,1,10),(2,1,19),
    (3,6,6),(3,6,15),(3,6,24),(4,2,11),(5,7,16).

Every retained progression is therefore contained in P, defined by 5/9+2g/[9(D+9t)], t>=0, for (g,D)=(1,5),(2,1),(3,6),(4,11),(5,16). The five starts are witnessed by no-exception patterns (hub mask,z)=(0,2),(0,1),(3,2),(7,3),(7,5); hub mask bits are 01,02,12. Adding three clean tails preserves the residue argument. M<=10 for every retained pattern. This gives independent mathematical ACCEPT, including exact graph correspondence and all-order extension, of A33's frozen theorem. No assumptions about the 5000-edge cutoff are needed.

## 4. New finite region and exact enlarged spectrum

For z<M<=6z, use the same 527 patterns established in Section 2. They give exactly 3101 labelled (pattern,z) cases with z>=max(1,ceil(M/6)) and z<M. Direct residual edge counting checks every complement-representative cut and every q. Exactly 69 cases have h>5/9. Their residual M histogram (labelled multiplicities) is 2:3, 3:5, 4:12, 5:12, 7:34, 10:3. Their distinct conductances are

    9/16, 13/23, 4/7, 3/5, 2/3, 5/7.

The first five are in P; the only additional value is 5/7, witnessed by K3 joined to I2, equivalently K5 minus one edge (M=3,z=2). In the finite Lean checker every low case supplies a concrete cut, whose actual residual edges and clean-tail contributions are evaluated, and remaining cases have all cut ratios compared in the kernel. Thus the exact high spectrum under M<=6z (equivalently z>=m/9) is P union {5/7}, and every high graph in this class has M<=10, |F|<=3, E<=1.

The new theorem significantly weakens the sufficient global stability condition from M<=m/4 to M<=2m/3. It does not assert that every high-conductance graph has three hubs with this many clean tails, nor does it determine the unrestricted finite outliers.

## 5. Reproduction and precise formal scope

The connector transport files are gzip-compressed source, base64-encoded as plain ASCII text. From the repository root:

    cd problems/graph-conductance-spectrum/sims
    for f in ConductanceReview101.lean ConductanceFinite101.lean conductance_review101.py; do
      base64 -d "$f.gz.b64" | gzip -dc > "/tmp/$f"
    done
    lean --error=hasSorry /tmp/ConductanceReview101.lean
    lean --error=hasSorry /tmp/ConductanceFinite101.lean
    python3 /tmp/conductance_review101.py

| Source | Transport Git blob | Decoded SHA-256 |
|---|---|---|
| [Universal Lean](../sims/ConductanceReview101.lean.gz.b64) | c90a3527737fb8e06b316f420ad0fe1f2e8d7f4f | d3d51457176912f8ffdb65df9e68764c9bb58c0d401b3fb9fe380620aed3a8b8 |
| [Finite Lean](../sims/ConductanceFinite101.lean.gz.b64) | 2f843300ab89ca4e5b174c7d31dc22ef978fe3a9 | 1321c53a7df58dd0310aaca40f07d96bc7511555e379be90f959bc0cf4299a48 |
| [Independent Python](../sims/conductance_review101.py.gz.b64) | cdcd41bacf4e754f3601ee6846e0a39658419f7a | 36412c20d514bf122f9b19a9fca5a72e75d359640674053ef71b1191f940ca9a |

Lean 4.36.0-rc2: all 13 printed universal declarations and 19 printed finite declarations passed with standard axioms only (propext, Quot.sound, Classical.choice or subsets), no sorry. The universal certificate includes the exact integer clipped-cut, whole-cut, neighbor, no-edge and edge structural implications; the finite certificate uses literal unordered residual graph edge endpoints and Boolean cut membership, full clean count range, and explicit witness for the additional 5/7 value. The graph-to-pattern correspondence and the infinite affine-slope argument are analytic; not a single end-to-end Lean theorem of graph conductance. The old 527-pattern infinite comparison was independently reconstructed and tested with exact rational Python; no claim to have replayed A33's own original Lean file. The broader M<=6z theorem is author-level, independent review pending. Original Q1.1 remains open and no original count changes.

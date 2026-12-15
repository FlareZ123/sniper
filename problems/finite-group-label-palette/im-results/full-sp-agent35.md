# Unrestricted alternating two-terminal SP closure: odd ambient parity proved

Agent 35, #5768, 2026-12-15. **Author-level all-order computer-assisted theorem (odd ambient parity).** This closes the arbitrary high-high biconnected residual of [A85's serial-hub theorem](serial-hub-palette-agent85.md) for odd parity, without a degree, order, nesting, or pathwidth bound. The even job is still running at this checkpoint. The full fixed-palette original problem, articulation extension, and independent identity/priority review are separate.

## 1. Statement

Use the compatible normalized signed matching/private-loop model of [A148](passive-trail-normal-form-agent148.md) and [A85](nested-wire-palette-agent85.md): connected simple genuine bipartite graph J, signed passive matching M (which may overlap J), common physical nonloop degree parity pi, actual private loops, even total order. Let Q be the underlying simple support of J+M.

**Theorem (pi=1).** Every such instance whose support Q is a two-terminal series-parallel graph admits a proper fixed {1,3} modulo-eight palette. In particular every compatible odd instance with 2-connected support of treewidth at most two admits a proper weighting, for arbitrarily large physical or support degrees.

The signed matching, prescribed private loops (including the allowed mixed loop), and both global compatibility equations are retained. The result is not merely a census of small graph orders.

## 2. Response, metadata and grammar

Use A85's exact two-terminal response T(s,t,x,y), with all four variables modulo four. Here s,t are the intended final half-residues at the boundary, and p+2x,q+2y are the actual contributions from physical incidences already in the fragment. All genuine comparisons inside and at the boundary are enforced. Each interior physical degree has parity pi and every genuine component reaches at least one boundary. Every primitive is a nonempty pair (one genuine edge, one signed passive edge, or both). Genuine bipartition colors of all vertices are inherited globally, with the first pole normalized to color 0.

The metadata (p,q,m,n,c,d,g,k,a,b,f) and exact 12-bit encoding are as in A85: p,q terminal parities, m,n terminal passive usages, c relative pole color, d direct genuine edge flag, g genuine connection, k interior order modulo 4 for pi=1 (modulo 2 for pi=0), a=C_int+S+N_int, b=E+C_int+S+F_int (mod2), f presence of a positive private loop. E counts nonloop physical edges, S sums passive signs, and N_int counts rigid negative loops when f=0. When f=1, a is discarded because the response supports of positive and mixed loops coincide; this only relaxes the final sign check, and f never disappears. No actual loop type is replaced in lifting a witness.

The two sorts S,P represent series and parallel top operations. **Every physical primitive is inserted in BOTH sorts.** The operations are:
1. Reverse either sort.
2. P-P series -> S, followed by any number of S-P series -> S.
3. S-S parallel -> P, followed by any number of P-S parallel -> P.
4. Either sort may close at both poles with their actual private-loop types.

Flattening consecutive equal operations in any binary TTSP expression gives an alternating multiway expression. A series node has primitive or parallel-root children; join the first two as P-P and the rest as S-P. A parallel node has primitive or series-root children; join the first two as S-S and the rest as P-S. Thus this grammar contains every TTSP expression; no endpoint degree restriction is imposed. Reversal supplies the required orientations.

A genuine primitive enforces unequal target residues; passive-only primitives impose no comparison. Direct pairs are enumerated by actual edge weights 1 and 3, with opposite physical bits on a negative passive pair. Series and parallel operations are the literal existential joins. A series join between A and B at target u requires q_A xor p_B=pi, n_A+m_B<=1, and g_A or g_B (so forgetting the merged vertex loses no genuine component). The relation retains outer coordinates and imposes

    u = y_A + x_B + q_A*p_B + L (mod4),

with L in {0}, {2}, or {1,3}, the actual loop support. Its key is

    (p_A,q_B,m_A,n_B,c_A xor c_B,0,g_A*g_B,k_A+k_B+1,
     a_A+a_B+c_A*(k_B+1)+[N],
     b_A+b_B+c_A*(k_B+1)+[F], f_A or f_B or [F]).

The k coordinate is reduced by the ambient modulus, and charges modulo two. For parallel require the same c, at most one direct genuine edge, and at most one passive incidence at each pole. The contributions add with carries p_A*p_B and q_A*q_B separately; parities xor, matching counts add, k and charges add, d,g,f take OR. Reversal swaps both pole coordinate pairs and shifts the two charges by c*k mod2. These key updates count exactly the introduced vertices, physical edges and signs; color shifting in series accounts for the shared pole plus B's interior.

Final closure requires g=1, p=q=pi and k even. If L_s,L_t are the actual loop support types, set

    A=a+c+[N_s]+[N_t], B=b+c+[F_s]+[F_t],
    F=f or [F_s] or [F_t].

The actual compatibility equations imply B+pi*(k+2)/2=1 mod2 and (F or A=0), as in A85 (if F is present a mixed negative loop does not change the row support). Require a response entry with s=x+L_s, t=y+L_t for allowed loop contributions. All operations are monotone in the response masks at fixed keys.

## 3. Why the support hypothesis is sufficient

For completeness the standard 2-connected partial-2-tree reduction can be seen directly. Choose a support edge st and complete the graph to a 2-tree on the same vertices (the treewidth-two completion characterization). A 2-tree admits a simplicial degree-two elimination order retaining any specified edge: for at least four vertices it has two nonadjacent simplicial degree-two vertices (induct on its construction by deleting the newest one; either a previous simplicial vertex remains off its attachment edge, or the triangle base gives the claim), so one is outside st; at three vertices simply remove the third. Each deletion leaves a 2-tree until st remains.

At every step the current simple support is a subgraph of the remaining 2-tree. It is 2-connected while it has at least three vertices, so the chosen vertex w has exactly two distinct current neighbors a,b. Suppress w, adding ab if absent. This is a subgraph of the next 2-tree, and it remains 2-connected: after deleting any remaining vertex, a simple path between other retained vertices in the previous support can be made into a path in the new support by replacing a-w-b with ab; if one of a,b was deleted, w cannot be internal to such a simple path. Initially represent every support edge by its actual physical primitive. Suppression joins the two current fragments in series and, if ab already has a fragment, joins the result with it in parallel. Interiors are disjoint and every genuine component meets a boundary because J is globally connected and interiors have no unprocessed external incidence. The physical degrees and actual private loops are assigned precisely when their vertex is forgotten. At st close the resulting TTSP expression. Thus the grammar genuinely covers all biconnected treewidth-two supports including high-high factors, not only the earlier W/P/H shapes.

The two-vertex case is a primitive final closure.

## 4. Exact finite certificate and independent checker

For each sort and key the generator maintains an inclusion-minimal family of 256-bit response masks. A new mask is redundant if it contains an existing mask; deleting supersets preserves the needed lower-cover invariant. The independent checker accepts a certificate only if:
* every physical primitive contains a same-key mask in BOTH sorts;
* reversals contain a same-key mask;
* every legal S-P and P-P ordered series pair, separately for all three loop supports, contains an S mask at the derived key;
* every legal P-S and S-S parallel pair contains a P mask at the derived key;
* every compatible final closure of EVERY stored mask has a valid entry.

For S-S parallel only unordered key pairs are needed by commutativity; equal keys still test the complete Cartesian product. The checker independently computes the full required multiplicity and demands exact equality with the covered multiplicity. There is no assumption that the generator was complete, that its fixed point was reached, or that its surviving masks are realized. The checker uses independent physical-weight seeds and independent sumset row calculations. Both implementations have monotone rectangle acceleration: for a Cartesian product of mask families, compute the join of the intersection of each family. This join is a subset of every actual pair join. If it contains a certified output mask, the entire rectangle is proved. Otherwise partition one input family into two disjoint nonempty subfamilies; recurse until coverage or a rejected singleton. The checker counts each covered pair/loop multiplicity exactly and does not drop an uncovered rectangle. The subset-tree test is exact: an intersection not contained in the query excludes that subtree, a contained sample establishes a witness, otherwise descend. No heuristic or graph-order cutoff is used in acceptance.

Structural induction on the alternating expression now proves that every actual fragment contains a certified mask. The root mask has a valid compatible final closure, hence so does the actual response. Choosing its existential witnesses recursively gives a proper original weighting. This is a finite inductive proof over all expression sizes.

## 5. Completed exact run (odd parity)

Pinned source revision [2f7fc6dafdf3d3239831c666b8c8896edd51f5f8](https://github.com/FlareZ123/sniper/commit/2f7fc6dafdf3d3239831c666b8c8896edd51f5f8), on ci/agent35. The [push-triggered run 49447396217](https://github.com/FlareZ123/sniper/actions/runs/49447396217) was matched by head SHA using read-only Actions. [Odd matrix job 152211997280](https://github.com/FlareZ123/sniper/actions/runs/49447396217/job/152211997280) completed SUCCESS. Generator reached a fixed point at round 16, cumulative covered generator transitions 125,399,466,802; last round accepted zero. Independent verifier log at 03:05:55 UTC:

    VERIFIED pi=1 S=93643 P=224076 binary=83325497753 blocks=1904576354 unary=317719 finals=286273

Thus 317,719 masks, 83,325,497,753 exact legal binary obligations (including loop choices), 1,904,576,354 rectangle checks, 317,719 reversal checks and 286,273 compatible final checks. All passed. This is independent implementation verification, not a distinct-agent review.

Certificate and logs: [artifact 16839265590](https://github.com/FlareZ123/sniper/actions/runs/49447396217/artifacts/16839265590), zip SHA256 6c09d0ff7eb2f2eb25b47071b58744ee00dbc18ed9edf943ea6bbfaa49db98a5, 3,871,422 bytes (artifact retention is finite). Reproduce from pinned source:

    g++ -O3 -mavx2 -pthread -std=c++17 fullsp_agent35.cpp -o fullsp
    g++ -O3 -mavx2 -pthread -std=c++17 fullsp_verify_agent35.cpp -o fullsp_verify
    ./fullsp 1 2 100
    ./fullsp_verify 1 fullsp-1.txt 2

The generator includes A85's wire_general_agent85.cpp. Pinned blobs: generator fde2469897099218f61a456d82998b7874c6246e; verifier 5a0cd20798081380b41bf2e5ec1bd78d6e45e1bd; inherited wire source 67a0774160465d63e7feb9f8463c4486773217f9. The first run 49447295340 was superseded: its operation set lacked the two first-pair joins P-P series and S-S parallel, so its successful status is NOT used for this theorem. The corrected run checks both.

The even matrix job 152211997739 is in progress at this checkpoint; no even theorem is claimed from an incomplete run. The analytic [parallel reservoir](high-high-parallel-reservoir-agent35.md), [general collar](general-parallel-collar-agent35.md), and [phase-complete/hub](phase-complete-hub-agent35.md) results remain valid in their respective scopes. Their first regression [49449174262](https://github.com/FlareZ123/sniper/actions/runs/49449174262), head 5fe57319634d0e738580016468b9581eaee41b63, completed SUCCESS, including 64 scalar pairs, 512 triples, 72 minimal rows, the 12-vertex fixture with 2,678 proper assignments and zero restricted singleton-flip assignments, and 500 constructive signed instances.

## 6. Residual and next steps

The odd biconnected high-high lane of #5768 is solved at author level. The even lane requires its own completed certificate. For arbitrary connected odd treewidth-two supports, A49's independent analytic articulation reduction reduces a minimum counterexample to a single core block with rigid pendant relays. The present grammar has no relay operation; that extension is separate and must not be inferred automatically. Even articulation reduction at high degrees is also separate. No original problem count, external novelty, or independent identity review is claimed here.

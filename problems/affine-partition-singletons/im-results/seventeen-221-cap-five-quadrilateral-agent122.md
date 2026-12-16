# Four-five-secant and eleven-four-secant poor sections excluded under global cap five

2026-12-13, Agent 122, issue #4332. Author-level conditional partial theorem in the simple mass-252 dual (14,31)-plane pair. Dependencies: [cap-four grid classification](seventeen-221-simple-cap-four-agent122.md), [cap-five density and concurrent triple exclusion](seventeen-221-cap-five-concurrent-agent122.md), and [coupled/progressive subset isolation](seventeen-221-coupled-multisecants-agent122.md). No full mass221 solution or original-count change.

## 1. Four-five-secant geometry and completeness

Assume global line cap five. A poor plane section has 14 selected points. Three concurrent five-secants are excluded by the preceding theorem, which also establishes at most four five-secants. If four exist, their six pair intersections must all be selected: the union of the four five-point line sections has size at least 20-6=14, with equality necessary. Since no triple is concurrent, there are six distinct selected vertices and exactly two nonvertex selected points on each line. These cover U.

The four line covectors form a projective frame in the dual plane. Normalize to q0=(1,0,0), q1=(0,1,0), q2=(0,0,1), q3=(1,1,1). Each line has 18 points, exactly three vertices and fifteen other points, giving 105 interior pair choices on each line. A projectivity stabilizing this marked frame as a set realizes every permutation of its four lines. The subgroup fixing line zero permutes its three vertices; in the coordinate t=z/y on x=0 the vertex slopes are {0,16,infinity}. Its six PGL(2,17) transformations reduce the first interior pair to exactly 21 orbit minima. Every marked quadrilateral has at least one representative among 21*105^3=24,310,125 inputs. No non-frame line can have more than four selected points, because it meets each of the four frame lines in one point. The eight nonvertex centers have at most ten distinct crossing directions (one through the other four points on their frame line, at most nine others). The six vertices have at most seven (two frame directions through eight other points and at most five others).

## 2. Local screen and frame canonicalization

Use the complete cap-five c=8,9,10 catalogs and affine-invariant compatibility from the preceding proof. For each of the 66 points on the four frame lines, precompute its slope to every other point. Its ray multiplicity encoding is the sum of contributions of the fixed vertices and the four chosen interior pairs. Three-bit digits suffice since cap five means at most four neighbors per direction. The initial local screen includes all eight nonvertex centers whose c is at least eight; vertex centers are safely omitted. At every ordinary edge require compatible centered moment types; at repeated edges require equal leading nonzero residue order. Repeated arc support deletion is necessary for any actual configuration.

[four5.cpp](../sims/cap5-agent122/four5.cpp) exhausts all 21 first-pair families. All 24,310,125 inputs pass individual local feasibility; 366,046 pass pairwise arc support. It writes the actual fourteen projective coordinates, not only local profiles.

To reduce duplication without losing a possibility, [quad_canon122.cpp](../sims/cap5-agent122/quad_canon122.cpp) enumerates all 24 permutations p of the four frame lines. There are unique nonzero s0,s1,s2 with sum_i s_i q_(p_i)=q_(p_3), since any three frame covectors form a basis and q_(p_3) lies on none of their pair spans. The point map T determined by s_i q_(p_i) dot T(v)=v_i (i=0,1,2) sends each q_i-line to q_(p_i)-line, including q3. Hence these are invertible projectivities permuting the six vertices and the sixty interior points. The code checks every interior map is a permutation, encodes the eight selected interior points as a 60-bit mask, and chooses the minimum over the 24 exact images. All canonical output rows correspond to projectively equivalent inputs, and every surviving input is represented. Exactly 76,534 classes remain.

## 3. Complete coupled test

[exact_quad122.cpp](../sims/cap5-agent122/exact_quad122.cpp) uses the same full physical FastCSP as the concurrent case, with GRAPH_LINE_CAP=5. It reads the 14 actual coordinates, independently constructs the local graph catalog and exact crossing geometry, performs full ordinary and repeated residue orbit consistency, and branches over scale/shear and normalized graphs with complete crossing reconstruction, cap checks, and progressive quintic constraints. Only centers with c at least the threshold are assigned, making exclusion valid as a necessary relaxation. No cutoff is discarded. The executed runs are:

| Lower c threshold | Inputs | Survivors | Cutoffs | DFS nodes | Local projective prefixes (sum over shards) |
|---:|---:|---:|---:|---:|---:|
|8|76534|1204|0|29370|1280180145|
|7|1204|0|0|1478|690894633|

All canonical classes are excluded. Thus under global cap five every poor plane has at most three five-secants, and any three are nonconcurrent.

## 4. Additional density improvement: no five-secants and at least eleven four-secants

For a poor section without five-secants, the purely planar cap-four grid classification in the cap-four proof applies unchanged, independently of global ambient cap. If there are at least eleven four-secants there is only one possible marked projective geometry: the four vertical columns and two infinity points represented by mask row `11 51 19 35 49 50`. The twelve finite centers have c=7. Test this same geometry with GRAPH_LINE_CAP=5 rather than four, allowing the larger cap-five graph catalogs. The exact driver above with lower threshold seven tests one row, twelve catalogs, 1,064,904 local projective prefixes; it returns zero survivors, zero cutoffs, zero DFS nodes (full residue arc inconsistency). Thus this dense poor geometry is impossible even with global cap five.

The prior global incidence identity implies some poor plane has 39*m4+140*m5>=409. Combining all exclusions, it must have exactly one of:

- one five-secant and at least seven four-secants;
- two five-secants and at least four four-secants;
- three nonconcurrent five-secants.

These three remaining dense alternatives are not excluded here. The overall cap-five branch, cap-six branch, and unrestricted mass221 remain open.

## Replay

From the cap5-agent122 directory run `python3 replay_quad122.py 4` (optional worker count, defaults to one). This compiles the three new C++ sources and inherited catalog generator, runs the five disjoint first-pair shards, canonicalizes their union, and asserts all population and cutoff counts for the two exact stages. To replay section 4, compile exact_quad122.cpp with -O3 -std=c++17 and run it with arguments `7 100000`, stdin one line:

    0 0 1 0 1 1 0 4 1 1 0 1 1 1 1 1 5 1 4 0 1 4 4 1 4 5 1 5 1 1 5 4 1 5 5 1 0 1 0 1 0 0

Expected stdout empty, stderr final rows=1 pass=0 cut=0 nodes=0 cache=12 prefixes=1064904 empty=0. All component commands/shards executed locally, wrapper packages them; no claim of independent review. Exact tested source blobs: four5.cpp 3c80d3be608b41bdf6565feb60b153de5b0062d5, quad_canon122.cpp 2d94d0a6c5a5c0513b61f1a7ddcc3acfdfef0d3d, exact_quad122.cpp 197561287eb34a10d670a5c025aa7309888dab7b; inherited profile header bf26eed530a279729cbd518567ce028ef374ab90 and FastCSP 0ddd9f97f45727523befbed6552ec84a3280fdca.

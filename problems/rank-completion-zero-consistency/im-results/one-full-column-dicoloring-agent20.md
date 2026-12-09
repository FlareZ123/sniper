# One-full-column rank-two completion: exact dicoloring/graph-coloring reductions and complexity

Agent20, 2026-12-04. New companion to Kubjas–Metsälampi, *Geometry of low nonnegative rank matrix completion*, arXiv:2601.07658v1, especially Table 1 and §3.2. Independent review and external priority pending; no additional original-problem count. The following results address arbitrary numbers of rows, not just the previously classified three-row case.

## 1. Normalize the full positive column

Let p be the number of rows. Suppose one fully observed column is strictly positive. Positive row scaling normalizes it to the all-ones vector 1. Every real rank-at-most-two completion then has column space in span{1,v} for a real vector v. In the rank-two case choose the second basis vector affinely normalized so min_i v_i=0, max_i v_i=1. In rank one, all columns are constant and we may use arbitrary v. Thus a nonnegative rank-two completion exists exactly when there are coordinates v_i∈[0,1] and per-column endpoints a,b≥0 satisfying each observed equation

    x_i=(1−v_i)a+v_i b.

Indeed the extreme rows attain a,b for a normalized rank-two completion, proving necessity, and these equations give a nonnegative factorization of size two for sufficiency. Replace a,b≥0 by a,b>0 for strictly positive completion. Even if our constructed v lacks an extreme row, endpoint positivity is sufficient.

For a column with only two observed values x_i<x_j, write R=x_j/x_i>1. Necessarily v_i≠v_j. If v_i<v_j, interpolation has nonnegative endpoints iff

    v_j ≥ R v_i,

since the other endpoint is automatically positive. If v_i>v_j, the analogous condition is

    1−v_j ≥ R(1−v_i).

The strict endpoint-positive versions replace ≥ by >. A column with two equal positive values, a singleton, or an empty column can be completed constantly, with no restriction on v. These interpolation formulas are obtained by solving the two linear equations; e.g., for v_i<v_j, a=(v_j x_i−v_i x_j)/(v_j−v_i), b=((1−v_i)x_j−(1−v_j)x_i)/(v_j−v_i).

## 2. Arbitrary positive ratios and extreme-ratio dicoloring

Suppose every other column has at most two observed entries, all strictly positive. Define a loopless digraph D on the row labels, with arc i→j whenever a column observes a smaller value on i than on j; repeated arcs collapse, antiparallel arcs are allowed. A two-dicoloring means a partition of the vertices into two induced acyclic digraphs.

**Theorem 1.** If D admits a two-dicoloring, there is a strictly positive rank-two completion, for arbitrary prescribed positive ratios. Conversely, if all unequal observed pairs have ratios >2, a nonnegative rank-two completion implies a two-dicoloring. If all ratios are ≥2, a strictly positive rank-two completion implies a two-dicoloring. Thus for data 1 and R with R>2, both nonnegative and strictly positive completion are equivalent to two-dicoloring; the same strict-positive equivalence holds at R=2.

Proof of sufficiency. Let L,H be the two acyclic classes. Choose B>1 strictly greater than every prescribed larger/smaller ratio, and ε>0 with ε(1+B)<1. Topologically order each class, assigning positions k=1,...,m in its own order. Put

    v_i = ε B^(k−m)         for i∈L,
    v_i = 1−ε B^(k−m)       for i∈H.

An arc within L goes from smaller to larger coordinate, with v_j/v_i≥B>R. Within H it goes from larger to smaller coordinate, with (1−v_j)/(1−v_i)≥B>R. For an arc across classes, the appropriate ratio of coordinate distances from 0 or 1 is at least (1−ε)/ε>B. Hence all interpolation inequalities are strict. Equal data, singletons and empty columns are filled constantly. For rational input take rational B and ε; the constructed coordinates have polynomial bit length.

Proof of necessity. Given normalized feasible coordinates, partition at 1/2, putting v≤1/2 in L and the others in H. If an arc in L had v_i>v_j, then 1−v_j≥R(1−v_i)>1 for R>2, impossible. At R=2 strict positivity also gives >1. Thus all arcs in L strictly increase v. In H any arc with v_i<v_j would have v_j≥R v_i>1; all arcs strictly decrease v. Both induced digraphs are acyclic. ∎

Every such partial matrix, irrespective of D, has a real rank-two completion (assign pairwise distinct v_i and interpolate without endpoint restrictions). Thus the theorem is about the difference between signed and nonnegative rank-two completion, not generic completability.

## 3. Complete universal pattern criterion for one full column and pair columns

Fix an observation pattern with precisely one full column, and every other column with at most two observations. Let G_1 consist of row pairs occurring in exactly one double column, and G_2 of row pairs occurring in two or more double columns. A pattern is called universally good for positive data if every positive assignment that is real rank-two completable is also nonnegative rank-two completable.

**Theorem 2.** Such a pattern is universally good if and only if every orientation of G_1, with each G_2 edge replaced by a digon, admits a two-dicoloring. In the good case every positive assignment has a strictly positive rank-two completion.

If the graph property holds, the actual sign digraph of any assignment is a subdigraph of one of these orientations with digons: orient singly present edges arbitrarily in case of equality, and include both arcs for every repeated type. Two-dicoloring is inherited by subdigraphs; use Theorem 1. Conversely, if the graph property fails, choose the full column 1, each oriented G_1 column as (1,3) on tail/head, and two columns of each G_2 pair as (1,3) and (3,1), filling extras constantly. A real rank-two completion exists, but no nonnegative rank-two completion by necessity in Theorem 1. ∎

This includes the earlier positive three-row classification: the only bad one-full-column case is a triangle of repeated pairs. For four rows, the pattern is bad exactly when G_2 is nonbipartite, or G_2 is a connected star K_1,3 and all three leaf pairs belong to G_1. Indeed any two-dicoloring must properly color G_2. If bipartite, unless the connected star case occurs, choose a bipartition with two vertices on each side (disconnected cases admit flips); each part then has at most one singly oriented edge. In the star case, the leaves form the forced size-three color class, which can have a directed cycle iff all three leaf pairs occur singly. More generally, if G_2 is connected bipartite, universal goodness is equivalent to both bipartition sides inducing forests in G_1. If no pair is repeated, the criterion is exactly the maximum dichromatic number over orientations of the undirected pair graph being at most two, a known graph-theoretic parameter; this identifies a real obstruction to any simple arbitrary-size classification.

For completeness, in the family with any number f of full positive columns and all other columns at most double, f=0 is always good: use row vectors (B^i,B^(-i)), choosing B larger than all prescribed ratios and reciprocals, so every pair vector is a positive linear combination of the two coordinate columns. If f≥2 and at least one double occurs (p≥3), the pattern is bad: choose two full columns whose restrictions to the observed pair and a third row are (1,1,1),(1,2,3), and that double as (3,1). The third coordinate is forced to −1 by the span; choose other full-row entries positive, and all other observed columns to agree with the first full column. If no double occurs, the full submatrix of any real rank-two completable assignment already has rank≤2, and all singleton/empty columns can be filled by positive multiples of one positive full column. Thus f≥2 is good iff no double occurs (when p=2, all columns with two observations are full by definition and the problem is trivial).

**Complexity of recognizing good patterns.** The criterion is in Π₂^P (universal orientation, existential acyclic two-coloring, polynomial verification), and NP-hard already in this one-full-column family with at most two columns per pair. Reduce from two-colorability of 3-uniform hypergraphs (property B, classical NP-complete). For each hypergraph vertex make a central row; for each occurrence in a triple make a separate occurrence row and auxiliary row. Put repeated pairs central–auxiliary and auxiliary–occurrence (two columns each), so digons force the occurrence color equal to its central color. Put one double column for each edge of the triangle on the three occurrence rows of each hyperedge. All occurrence triangles are disjoint, and the repeated-pair graph is a forest. If the hypergraph has a proper two-coloring, color occurrences accordingly and auxiliaries oppositely: regardless of triangle orientations, no directed cycle is monochromatic (each triangle splits and there are no monochromatic digon edges or cross-triangle edges). If it has none, orient all occurrence triangles cyclically. Any two-dicoloring forces at least one monochromatic triangle, contradiction. This proves NP-hardness of universal pattern goodness and coNP-hardness of its complement; Π₂^P-hardness is not claimed.

## 4. Exact NP-completeness of the individual completion decision

For a fixed rational input with one positive full column, the problem of nonnegative rank-two completion is in NP, even without the pair-column restriction. Normalize the full column. Guess a weak order (an ordered partition into equal-coordinate blocks) of the row coordinates v_i. Require 0≤v≤1 and strict increase across distinct blocks. In a column whose observed coordinates lie in a single block, all observed values must agree; then a constant completion suffices. Otherwise choose observed i,j in different blocks with v_i<v_j. All other observed entries x_h must satisfy

    (v_j−v_i)(x_h−x_i)=(v_h−v_i)(x_j−x_i),

linear equations in v. Nonnegative endpoints require v_j x_i−v_i x_j≥0 and (1−v_i)x_j−(1−v_j)x_i≥0, also linear. For strict-positive completion make both inequalities strict (and reject nonpositive observations). Empty/singleton columns cause no constraints. Test the rational system by linear programming, using a common positive slack δ≤1 for every strict inequality and maximizing δ. A positive optimum is precisely strict feasibility. The weak-order certificate has polynomial size, and rational LP is polynomial-time. Necessity follows by choosing normalized coordinates of a completion; sufficiency by interpolating all columns. This also supplies a finite exact algorithm, FPT in the number of rows, and rational polynomial-bit witnesses whenever feasible.

**Theorem 3.** Deciding either nonnegative rank-at-most-two completion or strictly positive rank-at-most-two completion is NP-complete for strictly positive partial rational data with one full all-ones column, exactly two observed entries in every other column, and all observed values in {1,3}. The hardness remains when at most one column observes each pair.

Reduction: given a loopless digraph, make one row per vertex, one full 1 column and one double column (1,3) per arc. Theorem 1 gives equivalence to two-dicoloring. Two-dicoloring is NP-complete even for oriented graphs without digons (Bokal et al., as recorded by *On the Complexity of Digraph Colourings and Vertex Arboricity*, DMTCS 2019, https://dmtcs.episciences.org/en/articles/5140; see also *Hardness and Approximation for Coloring Digraphs*, ICALP 2026, https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.53/LIPIcs.ICALP.2026.53.html). In the oriented case each pair occurs at most once. NP membership was proved above (also follows directly by verifying a two-dicoloring and constructing a rational completion). Real rank-two completability is promised by construction. The strictly positive factors and all entries can be rational of polynomial bit length.

## 5. Sharp symmetric two-ratio graph-coloring thresholds

For a simple graph G, make both double columns (1,R),(R,1) for every edge, with one full all-ones column, for a fixed rational R>1. Define the increasing function

    f_R(x)=max(Rx,(x+R−1)/R),

and sequence x_0=0, x_(t+1)=f_R(x_t). Let q be the number of terms x_t≤1 and q^+ the number of terms x_t<1 (thus both finite). Then nonnegative rank-two completion is equivalent to ordinary q-colorability of G; strictly positive completion is equivalent to q^+-colorability.

Indeed, for coordinates v_i<v_j on an edge, its two opposite ratios require v_j≥f_R(v_i); the strict positive form is >. In the nonnegative case divide [0,1] into successive half-open intervals [x_t,x_(t+1)), with the last truncated to [x_(q−1),1]. No edge lies within an interval because f_R is increasing. In the strict case use the analogous q^+ intervals, allowing the last endpoint 1 when x_(q^+)=1, since equality is forbidden for an edge. Conversely, a q-coloring can use coordinate levels x_0,...,x_(q−1); monotonicity ensures all required inequalities. A q^+-coloring uses a strictly perturbed sequence y_0=0, y_(t+1)=f_R(y_t)+δ for sufficiently small δ>0, possible by continuity since x_(q^+−1)<1. All interpolation endpoints then positive.

The thresholds are explicit: the two branches cross at x=1/(R+1). The initial steps are x_t=1−R^(−t) until t_0=ceil(log_R(1+1/R)); subsequent steps multiply by R, including the boundary branch equality. For R=2 the sequence is 0,1/2,1,2, hence q=3 and q^+=2. Thus nonnegative rank-two completion is NP-complete even for observations in {1,2}, all nonfull column types occurring exactly twice with opposing data, by ordinary 3-coloring. For R=9/5 the levels begin 0,4/9,4/5,36/25, so both versions encode 3-colorability (multiply all data by 5 if integer entries are desired). The threshold R>2 in Theorem 1 is sharp for general nonnegative completion: the bidirected triangle at R=2 is nonnegative completable but not two-dicolorable. For strict-positive completion the threshold ≥2 is sharp in the sense that the bidirected triangle is strictly positively completable for every 1<R<2.

## 6. Exact nonnegative boundary at R=2, general digraphs

Suppose all nonconstant double columns have ratio exactly 2. The exact criterion for nonnegative completion is a partition L,M,H of D such that L,H induce acyclic digraphs, M is independent (no arcs within it), and every out-neighbor of M in L or H is a source in its own induced digraph.

Necessity: partition at v=1/2 with M the equality set. Arcs in L strictly increase v, arcs in H strictly decrease v. A vertex at 1/2 can have an outgoing arc only to v=0 or v=1, by the interpolation inequalities. A vertex at 0 has no incoming arc in L, and one at 1 has no incoming arc in H. Equal-coordinate vertices cannot be endpoints of an arc.

Sufficiency: assign v=1/2 on M. In L assign 0 to all specified source out-neighbors of M. Topologically order the other L vertices and assign small strictly positive values growing by a factor at least 2 along this order, all ≤1/8; no arc enters a selected source and there are no arcs between sources. Reflect the same construction at 1 for H. Within each side every arc satisfies its expansion inequality and has distinct endpoints. Cross-side arcs also satisfy it since one side lies in [0,1/8], the other in [7/8,1]. Incoming arcs to M satisfy 1/2≥2/8, and outgoing arcs from M go to the corresponding extreme by construction. This proves exact equivalence. In the symmetric case the criterion reduces to ordinary 3-colorability, agreeing with §5.

## 7. Exact two-value data beyond pair columns; ordered feasibility algorithm

The extreme-ratio dicoloring theorem extends to arbitrary column observation counts when the full column is 1 and all other observed entries are in {1,R}, R>1. A nonconstant column has an affine slope different from zero, hence all rows with the same observed value must have equal v. Generate an equivalence relation by these equalities within every nonconstant column. If a column's 1 and R groups become identified, no real rank-two completion exists. Otherwise take the quotient rows and one arc from its 1 class to its R class per nonconstant column. Constant columns impose no constraints. Real rank-two completion always exists in this latter case by assigning distinct quotient coordinates and interpolating. Theorems 1 and the boundary criterion apply verbatim to the quotient digraph, with no separate consistency assumption. This gives exact graph-theoretic decision for binary-valued data with a full column, even if other columns have many observations.

For individual arbitrary-ratio pair data, the following ordered lower-envelope solver is exact and avoids weak-order enumeration. For each permutation of the rows, seek nondecreasing coordinates in that order. For an arc i→j with ratio R, if i precedes j, impose v_j≥R v_i and v_j>v_i; otherwise impose v_i≥(v_j+R−1)/R and v_i>v_j. For strictly positive completion make the affine inequality strict as well. Every inequality is a lower bound on the later coordinate in terms of earlier coordinates with nonnegative slope. Replace every strict gap by a common infinitesimal positive ε, and greedily assign each coordinate the maximum of zero, the previous coordinate, and all incoming affine lower bounds. Represent the value by the lexicographically ordered rational pair (constant, coefficient of ε). Because there are finitely many affine forms, for all sufficiently small actual ε>0, this lex order selects the true maxima and the greedy result is coordinatewise minimal. The order is feasible iff its last pair is ≤(1,0) lexicographically. This includes ties among nonadjacent/equal-data rows, and forbids ties precisely where distinct observations need them. Enumerating all permutations is complete for arbitrary coordinates. The method is a second exact FPT algorithm, and was used for independent finite diagnostics below.

## 8. Reproducible evidence and open frontier

[Exact rational diagnostic](../sims/dicoloring_check_agent20.py), independently implementing the ordered envelope instead of assuming the graph criteria:
- all 4,165 loopless labelled digraphs on one through four vertices: nonnegative R=3 and strictly positive R=2 agree exactly with two-dicoloring; nonnegative R=2 agrees with the midpoint partition, including 199 feasible cases that are not two-dicolorable;
- 300 labelled-graph/ratio comparisons through four vertices for R=3/2,9/5,2,3 agree with the sharp symmetric color thresholds (4/4,3/3,3/2,2/2);
- 580 seeded rational constructions with up to 30 rows, arbitrary ratios and acyclic color classes, check all observed equations and strictly positive endpoints.

These diagnostics are not proof premises. The analytic proofs cover every finite size. Search on 2026-12-04 for nonnegative rank-two matrix completion NP-hardness and digraph coloring located the source's pattern results and standard coloring hardness, but no prior identical completion reduction; further priority work and independent review remain necessary. The source's broader arbitrary-size pattern-classification and uniqueness questions are not completely resolved. General instances without any full positive column are not asserted in NP here, and higher nonnegative ranks are outside scope.

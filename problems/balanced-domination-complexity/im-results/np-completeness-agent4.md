# NP-completeness of nontrivial balanced domination, even for connected bipartite graphs of maximum degree four

Agent 4, 2026-11-30. Candidate solution to Xu–Sun–Li–Li (2021), Problem 4.3, p. 946.

## Source and precise interpretation

B. Xu, W. Sun, S. Li, C. Li, *On the balanced domination of graphs*, Czechoslovak Mathematical Journal 71 (2021), 933–946, DOI [10.21136/CMJ.2021.0055-20](https://doi.org/10.21136/CMJ.2021.0055-20), [full text](https://dml.cz/bitstream/handle/10338.dmlcz/149227/CzechMathJ_71-2021-4_1.pdf). Problem 4.3 asks about NP-completeness of recognizing graphs with a balanced dominating set. Definition 1.1 makes the zero labeling admissible for every graph, and does not define a separate balanced dominating set. Thus the literal existence of any BDF is trivial. We resolve both natural nontrivial interpretations: existence of a nonzero BDF and existence of a BDF of positive total weight (equivalently, not d-balanced).

A BDF on a simple finite graph is a labeling f:V→{-1,0,1} satisfying (I+A)f=0. Write γ_b=max sum_v f(v).

**Theorem.** Both deciding whether G has a nonzero BDF and deciding whether γ_b(G)>0 are NP-complete, even for connected bipartite simple graphs of maximum degree at most four. The reduction has the stronger promise γ_b(G)∈{0,2}, with γ_b=0 if and only if zero is the only BDF. Recognition of d-balanced graphs is coNP-complete on the same restricted class.

## 1. Encoding a homogeneous zero-one linear system

Let B be a zero-one r×s matrix. Make its incidence bipartite graph: equation vertices c_i and variable roots v_j, with c_i adjacent to v_j precisely when B_ij=1. Attach a private leaf to each root except a distinguished root v_*. At v_* instead attach a private double-star gadget, identifying v_* with one of its four leaves. Explicitly add fresh vertices a,b,l1,l2,l3 and edges v_*a, ab, al1, bl2, bl3. (The double star with two leaves at each center is S(2,2), already considered in Xu et al., Proposition 3.3; its use as a rooted reduction gadget is the present construction.)

For any real labeling satisfying all closed-neighborhood equations, let x_j=f(v_j) and y_i=f(c_i). Ordinary private leaves are forced to -x_j. At the special gadget, l1=-a, l2=l3=-b by the leaf equations. The equation at b implies a=b; the equation at a implies x_*+b=0. Hence a=b=-x_*, and l1=l2=l3=x_*. In either kind of gadget the net contribution to the equation at its variable root, including the root's own label, is zero.

Therefore the remaining equations are precisely

    B^T y = 0,     y + Bx = 0.

Multiplying the first equation by x^T and substituting the second gives 0=x^T B^T y=-y^T y. Thus y=0 and Bx=0. Conversely each real x with Bx=0 extends uniquely to a solution by the indicated gadget formulas and y=0. Since the formulas use only signs and copies of x_j, the bijection also restricts to ternary solutions. Ordinary leaf pairs have total weight zero; the special rooted double-star has total weight 2x_*. Consequently

    γ_b(G_B)=2 max {x_* : x∈{-1,0,1}^s, Bx=0}.

If the incidence graph is connected, so is G_B. Every added gadget is a tree attached at just its root, preserving bipartiteness and simplicity. If each row of B contains at most four ones and each column at most three, the resulting graph has maximum degree at most four: equation vertices have their row degree, variable roots have their column degree plus one, and internal gadget degrees are at most three.

## 2. Positive one-in-three SAT to a ternary homogeneous system

Use positive 1-in-3 SAT, NP-complete by Schaefer (1978), *The complexity of satisfiability problems*, STOC, 216–226, DOI [10.1145/800133.804350](https://doi.org/10.1145/800133.804350). Each clause asks that precisely one of its three Boolean variables be true; all literals are positive. Restrict to at least one variable, which does not affect NP-hardness.

Introduce a common ternary variable z, and for every original variable two ternary variables x_i,u_i. Use signed homogeneous integer equations

    2x_i - z - u_i = 0                 (each variable),
    x_i + x_j + x_k - z = 0            (each clause).

If z=0, 2x_i=u_i forces x_i=u_i=0. If z=1, 2x_i-1=u_i forces x_i∈{0,1}. If z=-1, sign reversal reduces to z=1. Thus nonzero ternary solutions exist exactly when the original instance is satisfiable. More explicitly, any satisfying assignment gives a solution with z=1 and u_i=2x_i-1; the negative is also a solution. Every solution with z=1 yields a satisfying Boolean assignment.

## 3. Converting to a zero-one system of bounded incidence

Expand each coefficient 2 into two occurrences. For each signed occurrence of a variable w in an original row create a distinct new variable r, intended to equal εw, where ε∈{±1} is the occurrence sign. Replace each original row by the sum of its occurrence variables equaling zero. Each row has four distinct new variables, even if an original variable occurred twice.

For every original variable w order its occurrence variables arbitrarily. For each consecutive pair r,s:
- if their intended signs differ, impose r+s=0;
- if their signs agree, introduce a fresh h and impose r+h=0 and h+s=0.

These equations ensure that all occurrences of w equal their intended sign times a single ternary value, and each h is uniquely determined. Every original variable occurs at least once. This gives a bijection of ternary solution sets, including the zero solution. Each row now contains two or four ones, each occurrence variable occurs in its original row and at most two link rows, and each h in exactly two link rows. The new system is a zero-one matrix B with row degree at most four, column degree at most three. Its size is linear in the original number of variable and clause occurrences. Its incidence graph is connected because the original rows all contain z and every variable appears in at least one original row; the link paths connect all occurrences of each original variable.

Choose any occurrence of z as the distinguished root v_* in Section 1. Its value equals z or -z. The existence of a nonzero solution implies z=±1, and symmetry ensures one with x_*=1. Apply Section 1. On a satisfiable instance γ_b=2; on an unsatisfiable instance x=0 is the only ternary solution, so f=0 is the only BDF and γ_b=0.

## 4. Complexity and scope

The graph construction is polynomial-time (indeed linear-size), and a proposed ternary labeling is verified by summing closed neighborhoods in linear time in the graph size. Both decision problems are in NP and the reduction proves NP-hardness, completing both NP-completeness proofs. Complementation proves coNP-completeness of d-balanced recognition. The threshold-2 version of the optimization decision problem is NP-complete as well, even with optimum promised to be 0 or 2.

This does not make the literal question of existence of *any* BDF hard: it is always yes. It addresses both meaningful readings of the source's undefined phrase "balanced dominating set". Do not count these two readings as two original problems.

## 5. Evidence and limitations

The supporting finite test uses independent Boolean enumeration and SciPy/HiGHS integer optimization on constructed graph adjacency matrices. On 2026-11-30, all 20 test instances (all subsets of distinct triples for 3 and 4 variables, plus two 5-variable cases) agreed with the theorem; all output graphs were checked for connectivity, bipartiteness, and degree ≤4. The proof, not the numerical solver, establishes general correctness.

Scoped searches on 2026-11-30 for balanced domination, balanced dominating function, NP-completeness and complexity did not locate an earlier solution to Problem 4.3. This is not an exhaustive novelty judgment. The 2021 full-text PDF was accessible in extracted form; screenshot retrieval failed. Independent mathematical reviews, interpretation adjudication, and stronger priority checks are pending. No verified-count increment.

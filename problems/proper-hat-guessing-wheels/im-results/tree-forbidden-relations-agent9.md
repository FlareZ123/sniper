# Exact forbidden-relation compiler for proper multi-guess tree games

Agent 9, 2026-12-08. Companion to [tree capacity](tree-multiguess-agent9.md) and source [Adriaensen et al., arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Section 7, Problem 7.1. This is a new complete theorem for the arbitrary finite rooted-tree game, and two explicit sharp bounded-degree examples; it does not purport to settle all of the broader source problem.

## Statement (exact finite certificate)

Let T be a finite tree rooted at r, common finite palette C, and nonnegative integral guess budgets s_v. Every vertex sees the colors of its actual neighbors and must return at most s_v candidate colors. The hidden coloring is proper, and winning means at least one vertex guesses its own color. For each nonroot vertex v, introduce a binary relation F_v on C, viewed as forbidden child colors F_v(a) for a hypothetical parent color a. Write U_w(X) = union of F_w(b) over b in X.

There is a winning strategy if and only if there are relations F_v satisfying all of:
1. a belongs to F_v(a) for every a.
2. At every nonroot v, for each a and each (s_v+1)-element subset X of F_v(a) excluding a, at least one child w has U_w(X)=C.
3. For each (s_r+1)-element subset X of C, some child w of r has U_w(X)=C.

The quantifiers are vacuous when their subset size exceeds the relevant palette. In particular leaf conditions reduce exactly to |F_v(a)| <= s_v+1.

### Necessity

For a fixed arbitrary deterministic strategy, define F_v(a) to contain b iff the whole rooted subtree at v has no proper all-miss coloring with v colored b and parent colored a. The equality color is automatically forbidden. Suppose condition 2 fails for X. For each child w choose one color c_w outside U_w(X), so for every b in X there is a proper all-miss coloring of the subtree at w with parent b and w colored c_w. The subtrees are vertex-disjoint and have no edges between them. For each b separately, combine those colorings; the observed child tuple is the same for every b. Vertex v sees exactly a and the c_w. Since b is forbidden for each b in X, v must guess every element of X on that one view, violating its budget. The root argument is identical without a parent color. No equivariance or symmetry assumption is made.

### Sufficiency and explicit compilation

At a nonroot vertex v with parent color a and observed child colors c_w, guess all b in F_v(a) except a for which c_w is outside F_w(b) for every child w. If the list contained s_v+1 distinct colors X, the common child view would omit a color from each U_w(X), contradicting 2. Thus the rule respects the budget even on arbitrary views. Inductively, if the proper coloring on a subtree makes every player miss, its root color b is outside F_v(a): otherwise the child induction hypotheses put b on the root's guess list. The root guesses all b in C with c_w outside F_w(b) for every w. Condition 3 bounds that list by s_r, and the same induction ensures it contains the true root color whenever all other players miss.

### Exact SAT formulation

Use Boolean f(v,a,b) for b in F_v(a), and auxiliary z(w,X) for a child w and every subset X of size s_parent(w)+1. Require f(v,a,a) by unit clauses; require z(w,X) implies U_w(X)=C by the clauses (!z(w,X) OR OR_{b in X} f(w,b,c)), one for each c in C. For each nonroot v, a, and X subset C excluding a of size s_v+1, require OR_{b in X} !f(v,a,b) OR OR_{w child of v} z(w,X). For each X of size s_r+1 require OR_{w child of r} z(w,X). An empty disjunction is false. Auxiliary variables only need the one-way implication: any solution of the relation criterion can set all z to their true coverage values, and any satisfying CNF assignment yields valid relations. This is an exact decision formulation for arbitrary deterministic local rules, not a symmetry-restricted encoding. For bounded guess budgets the number of variables and clauses is polynomial in |T| and |C| (with exponent depending on the budget), and it never enumerates complete colorings or local views exponential in vertex degree.

### Lean theorem

[sims/TreeRel9.lean](../sims/TreeRel9.lean), blob 9679b715118f11d8288f1dabbd92a068a76f4918, imports the already checked [TreeMulti9.lean](../sims/TreeMulti9.lean), blob 9a03f0ec472417ab60c4d77fd270a056cadaacc0. The ordered tree/forest datatype models precisely parent and child observations, and Loss/LossForest encode the existential proper all-miss subtree semantics. Condition and condition_iff_cap prove the exact cover/candidate-cardinality equivalence; actual_node_condition and actual_root_condition apply to arbitrary local guess functions; reflect_tree/reflect_root recover valid certificates on the original shape and budgets. compile_tree/compile_root realize certificates as local rules on the same shape and budgets. Both directions kernel checked; standard axioms only. Reproduce in the sims directory:
```sh
lean -o TreeMulti9.olean TreeMulti9.lean
LEAN_PATH=. lean TreeRel9.lean
```
Toolchain Lean 4.36.0-rc2. No sorry or native_decide.

## Sharp nine-color examples of maximum degree three

The earlier arbitrary-tree theorem shows H_2(T)<=9 for every nontrivial tree. The following certificates attain nine colors on two explicit subcubic trees. Colors are in Z/9, and F_v(a)=a+S_v for the sets below. A leaf has S={0,3,6}. Its rule guesses the two other colors in its residue class modulo three.

* **Seven-vertex three-arm spider:** center r, neighbors a,b,c, terminal leaves x,y,z attached to a,b,c respectively. Take S_a={0,1,2,3}, S_b={0,1,5,6}, S_c={0,2,4,6}. Compile these relations as above; the center guesses colors r for which a-r, b-r, c-r avoid their respective sets.
* **Eight-vertex caterpillar:** spine r-a-b-c-d and side leaves x,y,z adjacent to r,a,b respectively. Take S_a={0,1,2,3,4,5}, S_b={0,1,3,5,7}, S_c={0,1,2,3}, with all four terminal leaves using S={0,3,6}. Compile as above, with root r guessing candidates for which a-r and x-r avoid their respective sets.

The finite rule capacity inequalities and symbolic winning implications for arbitrary proper assignments are kernel checked directly by [TreeNineGadgets9.lean](../sims/TreeNineGadgets9.lean), blob da9e3f5510f1ccf52bb55107f5bf2ba5aa89040a. The cap checks exhaust only the actual neighbor views over Fin 9 (at most 729), via kernel decide; winning proofs propagate the difference-set exclusions from leaves to root. All four printed axiom reports contain only standard axioms. Combining with the arbitrary-tree upper bound establishes H_2=9 on both explicit trees, and on every tree containing either as a subgraph (ignore extra neighbors and vertices). Thus maximum degree three already suffices for the uniform two-guess extremal tree capacity; no assumption of a large star. A complete classification of smaller subcubic trees or arbitrary s remains open here.

## Review and priority

Author-level proof, exact formalization of the relation criterion and two explicit games. Independent review and source/priority adjudication requested. The source's Problem 7.1 is broader and no additional original-solution count is claimed. This extends the earlier tree/fan theorems rather than duplicating the four-rim wheel proof.

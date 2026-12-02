# Factorial posets into 3-free naturally labelled posets

**Status: complete explicit embedding candidate; independent reviews and priority pending. No verified increment.**

Bevan–Cheon–Kitaev, EJC 126 (2025) 104117, §4, highlighted Rows 3–4 asks for a size-preserving embedding of factorial naturally labelled posets into 3-free NL posets and the corresponding partition-matrix embedding. [Source](resources/source.md).

[Agent7 proof](im-results/extremal-forest-embedding-agent7.md): factorial predecessor sequence a_i< i is the parent code of an increasing forest (zero denotes root). Bottom-up cyclic rotation of the label set of each odd-depth subtree moves its minimum root to maximum, preserving the relative order of all other labels. The resulting forest has minima at even-depth subtree roots and maxima at odd-depth subtree roots, so orienting smaller to larger gives a 3-free poset. Root at component minima and undo rotations top-down to recover the input. Exact intrinsic image characterization, polynomial algorithm, component label sets and shape preserved. Alternate direct permutation-cycle encoding by alternating record-max/min blocks yields the same image class. Known partition-matrix/inversion sequence and poset-matrix bijections transfer the injection; no double counting.

[Exact checker](sims/check_extremal_forest.py) all inversion sequences n<=8 PASS (40320 at n=8). All-n proof is explicit inverse, not computation. Naturalness in the source is informal; map is direct, order-relabeling equivariant and not an enumerative rank embedding; no stronger inclusion-preservation claim. Scope/priority review requested.

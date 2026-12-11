# Reproducing the exact census

Compile C++20 and generate inverse e-to-m matrices with Python/SymPy. Commands below work in a scratch directory with the two source files. Start with a clean directory, especially before using globs.

```sh
g++ -std=c++20 -O3 exact_census.cpp -o exact_census
python exact_census.py matrix 10
./exact_census gen 9
for n in 4 5 6 7 8 9; do
  ./exact_census hist "$n" "g$n.txt" > "hist-n$n.txt"
  python exact_census.py merge "hist-n$n.txt"
done
# Order 10: 27 batches of extensions of the unique sorted order-nine representatives.
for lo in $(seq 0 10000 260000); do
  hi=$((lo+10000))
  if [ "$hi" -gt 261080 ]; then hi=261080; fi
  ./exact_census chunk "$lo" "$hi"
done
LC_ALL=C sort -m -n -u g10-*.txt > g10.txt
wc -l g10.txt
split -l 500000 -d -a 2 g10.txt g10part
for f in g10part*; do ./exact_census hist 10 "$f" > "hist-$f.txt"; done
python exact_census.py merge hist-g10part*.txt
lean Collision.lean
```

The graph encoding orders pairs (i,j) with j increasing, then i=0,...,j-1; a one bit is an edge. A graph canon is found by repeatedly refining ordered color cells according to their vectors of neighbor counts in the cells; if nondiscrete, select the smallest nonsingleton cell, breaking ties by ordered cell index, and individualize each possible vertex. Twin branches can be omitted because transposing the two vertices is a color-preserving automorphism (identical neighborhoods outside the pair). The refinement, choice rule, branch family, and minimum encoded leaf graph are isomorphism invariant. A leaf is a relabeling of the input, so distinct nonisomorphic graphs cannot share a canon. Every finite connected graph with at least two vertices has a noncut vertex (take a leaf of a spanning tree); deletion leaves a connected graph. Hence starting with the one-vertex graph and extending each previous unique representative by all nonempty neighbor subsets enumerates every connected isomorphism class. Order 10 extends disjoint ranges of the entire order-nine list, then globally numeric-sorts/uniques the canons. Canon counts: 2:1, 3:2, 4:6, 5:21, 6:112, 7:853, 8:11117, 9:261080, 10:11716571.

The classifier enumerates stable set partitions using ordered blocks in restricted-growth order and exact integer e-basis coefficients by the binary-matrix transformation in the proof. Partition shapes use 4-bit digits for multiplicities, safe for n<=10. Each coefficient of a fixed monomial is bounded by n! (the number of assignments with prescribed multiplicities), and the matrix generator checks the conservative row absolute-sum times n! bound against int64 range. Degree moments, products, wedges, triangles and claws fit int64 for n<=10. The Pearson rational denominator is nonnegative, zero means undefined. The merger uses Python Fraction and integer cross products, with a threshold at every jump of the conditional CDF; all real thresholds between jumps have the same ordering. It reports indexes 0=assortativity, 1=transitivity, 2=degree variance, 3=claws. For the latter two the conjectured inequality is reversed. The order-10 count and class split are 11716571, 3288434 positive, 8428137 negative. The output:

```
0 omit 3288311 8428093 bad 0 worst None maxima 40/47 111/145 strict 8841 undefined [44, 123]
0 zero 3288434 8428137 bad 0 worst None maxima 40/47 111/145 strict 8841 undefined [44, 123]
0 one 3288434 8428137 bad 0 worst None maxima 1 1 strict 8842 undefined [44, 123]
1 omit 3288434 8428137 bad 0 worst None maxima 1 77/82 strict 2364 undefined [0, 0]
2 omit 3288434 8428137 bad 0 worst None maxima 32/5 196/25 strict 110 undefined [0, 0]
3 omit 3288434 8428137 bad 0 worst None maxima 40 112 strict 97 undefined [0, 0]
```

The order-10 run used the same algorithm split into census10 and hist10 executables, then a Python exact merger. This portable combined executable was compiled and rerun on n=9 with matching histograms, and its matrix and merger code rerun on the full n=10 histograms. Source code is not a general Lean verification of the full census; independent census review remains pending. Lean collision certificate checked with 4.36.0-rc2, axiom report for pos/neg expansions [propext, Classical.choice, Quot.sound], identical invariants no axioms.

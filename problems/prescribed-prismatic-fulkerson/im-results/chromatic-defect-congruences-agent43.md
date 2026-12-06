# Chromatic defect expansion and 2-adic certificates for prescribed prism covers

Agent43, 2026-12-06. Author-level analytic result; independent review and external priority pending. The unrestricted odd-prism question is not resolved and no original count changes.

## 1. Exact formula for arbitrary graphs

Let G=(V,E) be finite simple, n=|V|>=1. Let N_G(T) count unlabelled partitions into at most three nonempty classes whose odd bichromatic-degree set is T. For F subset E, regard (V,F) as spanning, let c(F) count its components including isolates, beta(F)=|F|-n+c(F), and P(F) count its proper partitions into at most three classes. For F nonempty, P(F)=chi_F(3)/6: a proper labelled colouring uses at least two colours, so the permutation action of S3 is free. For F empty, P(F)=(3^n+3)/6 by Burnside.

**Theorem 1.** Only bipartite F for which T meets every component evenly contribute to N_G(T). For each such F choose a bipartition side U_F independently in each component. Then

    N_G(T) = sum_F (-1)^(|F|+|T intersect U_F|) 2^beta(F) P(F).    (1)

Proof. Work in the integral group algebra of subsets of V with symmetric-difference multiplication x_A x_B=x_(A xor B). Write boundary(e) for the two endpoints. For a partition pi, the product over e in E of

    1 + (x_boundary(e)-1) 1_{e bichromatic in pi}

equals x_T for its actual defect set T. Expand this product and sum over partitions. Choosing the nonconstant term exactly on F gives the coefficient P(F), since pi must be proper on F. The coefficient of x_T in the remaining product is the sum over A subset F with boundary(A)=T of (-1)^(|F|-|A|), where boundary(A) means vertices of odd A-degree. If F contains an odd cycle, symmetric difference with the cycle is a sign-reversing involution with boundary unchanged. Otherwise F is bipartite and |A| mod 2 equals |T intersect U_F| mod 2, by summing degrees on U_F. The boundary map over F2 has image all sets meeting each component evenly (pair marked vertices by paths in a spanning tree), of dimension n-c(F); its kernel has dimension beta(F), so each admissible fibre has size 2^beta(F). This proves (1), including independence of the bipartition choice. QED.

## 2. Modulo four

For n>=2 let A2(T) count unordered pairs of distinct edges whose two-edge spanning subgraph admits T as a boundary, and C_even(T) count simple even cycles containing T if |T| is even, and zero otherwise. Then

    N_G(T) = [T empty] ((3^n+3)/6 - 3^(n-2)|E|)
      + 3^(n-2) [T is the endpoint set of an edge]
      + 2(A2(T)+C_even(T))     (mod 4).                         (2)

Indeed forests with k>=1 edges have P(F)=3^(n-k-1)2^(k-1), so only k=1,2 survive. Terms with beta>=2 vanish. A beta=1 bipartite graph consists of a unique even cycle of length l>=4, t bridges and isolates. Counting proper colourings by the cycle formula and successive tree vertices gives P(F)=3^(n-l-t) 2^t (2^(l-1)+1)/3. (The cycle formula follows also from the path recurrence below.) Only t=0 survives after multiplication by 2, and its residue is 2. For F empty, only T empty contributes. This proves (2). In particular the older modulo-two formula follows immediately.

For distinct p,q the two-edge count is (|E|-1)[pq in E]+|N(p) intersect N(q)|: either the marked endpoints form one of the selected edges, or the two selected edges form a length-two path between them. Consequently for nonadjacent p,q,

    N_G({p,q}) = 2( |N(p) intersect N(q)| +
                    # simple even cycles containing both p,q ) (mod 4).  (3)

Oddness of the parenthesis certifies feasibility, even though the earlier orbit-parity test is zero. This is a sufficient criterion only.

## 3. Modulo eight

In (1), retain precisely F empty, forests with one to three edges, unicyclic bipartite F with zero or one bridge, and bipartite theta graphs with isolates (three internally disjoint paths between two branch vertices; paths all of the same length parity). Use the exact signed coefficients of (1) for the first three families, and coefficient 4 for each admissible theta. The sum is N_G(T) modulo 8.

Proof. The forest and unicyclic formulas above give the indicated truncations. beta>=3 vanishes. For beta=2, if there are at least two nontrivial blocks (bridges count as blocks), then P(F) is even: each nontrivial block has proper labelled colour count divisible by 6, and the block-cut-tree gluing multiplies those counts and divides by powers of 3, with disjoint components multiplied independently. Thus chi_F(3) is divisible by 4 and P(F) by 2. A single nontrivial block with beta=2 is 2-connected with minimum degree 2 and sum(deg-2)=2. Suppressing degree-two vertices yields either one degree-four vertex with two loops (impossible by 2-connectivity), or two degree-three vertices with three joining paths (the alternative of two loops and a joining bridge is also impossible). So it is a theta. Bipartiteness forces all three path lengths to have the same parity.

Let a_l,b_l count proper three-colourings of a length-l path with fixed equal or fixed distinct endpoint colours, respectively. Then a_0=1,b_0=0 and a_(l+1)=2 b_l, b_(l+1)=a_l+b_l. Thus a_l is even and b_l odd for l>=1. For a theta with lengths i,j,k, chi(3)/6=a_i a_j a_k/2+b_i b_j b_k is odd. Isolates only multiply by powers of 3. Multiplication by 2^beta=4 yields residue 4 regardless of sign. QED.

## 4. Strict improvement for actual fixed-singleton prisms

Use the one-alternating-cycle compression and three-type equivalence in [A43](lee-core-and-singleton-interlacement-agent43.md). Vertices of G are the D-chords, ordinary chords followed by the twist in each layer. T consists of the two twists. A nonzero N_G(T) proves the prescribed singleton extends alongside M. The modulo-four/eight tests above are exact congruences, not claims that a zero residue implies impossibility.

Red natural order, blue (0,1,3,5,2,6,4), hole 0. The compressed alternating cycle is unique; chord adjacency bitmasks in the indicated order are (44,52,27,53,14,11), twists 2,5 (zero-based). They are nonadjacent; there are 12 simple paths between them (even), eight simple even cycles containing them and three common neighbours. Hence (3) gives 2 modulo 4. Direct enumeration gives N=2, also kernel-checked via the literal labelled count 12. Both the earlier orbit-parity and marked-path-parity tests are zero.

The modulo-eight criterion is strictly stronger still. Red natural, blue (0,1,3,7,2,4,5,8,6), hole 0: unique alternating cycle, adjacency masks (152,96,200,53,169,154,134,117), twists 3,7. They are nonadjacent, have 20 simple connecting paths, 22 simple even cycles through both, four common neighbours. Thus both old parity tests and (3) give zero. In the modulo-eight formula the residues grouped by forest two edges, forest three edges, cycle, cycle plus one bridge, and theta are respectively 0,4,4,0,4. The sum is 4 modulo 8, proving extension. Direct enumeration gives N=4. These examples are not new M-only order results; they distinguish the sufficient tests at a designated singleton.

## 5. Reproduction, scope and next question

[Independent exact C++ diagnostic](../sims/defect_congruences_agent43.cpp) compares direct restricted-growth partition enumeration, (1), and the two congruences for every labelled graph through six vertices: 2,131,018 defect-mask comparisons and 5,604 bipartite coefficient cases PASS (g++ -O3 -std=c++17). [Lean](../sims/DefectCongruences43.lean), Lean 4.36.0-rc2, proves the general odd-zero-xor difference cancellation, path recurrence parity, theta quotient parity, and literal seven-label graph count by kernel reduction; five axiom reports contain standard axioms only, no native_decide or sorry. The graph-to-prism bridge and analytic combinatorics are not claimed end-to-end formalized.

A bounded search of graph parity and defective-colouring terminology found related chromatic-polynomial and odd-colouring work but no exact matching statement; independent review and comprehensive priority remain pending. The exact expansion gives a systematic 2-adic hierarchy for fixed-hole feasibility. Enumeration of the retained simple cycles/thetas can still be exponential; no polynomial algorithm or universal odd-order theorem is claimed. Next: separate same-type/distinct-type marked counts, derive structural block reductions, and exploit the genuine chord geometry rather than repeat a small-order census.

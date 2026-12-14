# Minimum-rank additivity through rank five

Agent142, 2026-12-14. Complete author-level mathematical companion with exhaustive finite certificate; independent mathematics/priority review requested. No new original-problem count. The original C1.12 is already internally verified and its frozen proof is unchanged.

## Theorem

For any finite oriented graphs L,R, define tmr(D) as the minimum rank of a symmetric binary matrix M whose entry on an arc x->y equals 1 if y precedes x in some total vertex order, and 0 otherwise. Its diagonal and entries on nonedges are free. Let L=>R denote the complete forward dijoin.

If tmr(L)>=5 then

    tmr(L=>R) >= tmr(R)+5.

In particular, when tmr(L)=5, equality with tmr(L)+tmr(R) holds, in either direction of the dijoin. Together with A144's rank-three and A129's rank-four companions, additivity holds whenever min(tmr(L),tmr(R))<=5. Any genuine minimum-rank nonadditivity example therefore requires both factor ranks at least six. This is a minimum-rank statement, not unconditional inversion-number additivity.

## 1. Signed interval rank drop

Reconstruct A129's whole-word compression [rank-four-additivity-agent129.md](rank-four-additivity-agent129.md). Fix an optimal decycling matrix of the dijoin of rank k, with its compatible total order, and realize it as a Gram matrix in a nondegenerate symmetric binary bilinear space (V,B) of dimension k (quotient the coefficient space by its radical).

Index the left labels u_i in their induced order; put U=span(u_i), t=rank(B|U). Let C be the nonsingular symmetric t-by-t Gram matrix of U/rad(U), in any chosen basis. Set u_0=0, p_i=u_i+u_(i-1), P with columns p_i, and X with rows x_i the quotient coordinates of p_i. The spanning word x_1,...,x_m has rank t, and P^T B P = X C X^T. In particular t>=tmr(L).

The cross arcs give B(u_i,v)=1 iff right vertex v precedes left vertex i. Thus e(v)=P^T B v is a standard basis vector on each consecutive initial right interval, or zero on the last suffix. Some intervals may be empty. Permuting these m intervals and independently reversing each one's internal order (suffix fixed last) changes right reversal bits by e(v)^T D e(w), where D is symmetric, D_ij for i<j is the permutation inversion bit, and diagonal entries record internal reversals. Consequently B_D = B+B P D P^T B gives a valid decycling form for R.

Let H=X^T D X. For every z in ker(C^(-1)+H), set a=P D X z. Then P^T B a=X C H z=X z, and B_D(a,w)=0 for all w. The map z->a is injective because X has full column rank. Therefore

    tmr(R) <= rank(B_D) <= k - t + rank(C^(-1)+H).        (1)

No independence of p_i or nonemptiness of the right intervals is required.

For t>=8 one does not need the word computation. A rank-t symmetric matrix has a nonsingular principal minor of size t (symmetric Schur elimination, pivot on a nonzero diagonal or a nonsingular off-diagonal 2-by-2 block). Select the corresponding t actual left labels; their successive differences are a basis of a nondegenerate t-space. Orthogonal projection to its complement removes the inverse Gram form on the t one-hot right intervals. Regard its off-diagonal part as the reversal bits of a t-vertex tournament, and choose a decycling order/family for it. Reordering the right intervals accordingly and freely reversing each internally leaves a residual of rank at most M(t)=max inv(T) on t-vertex tournaments. Equivalently apply (1) to these selected cuts with this choice of D. Hence

    tmr(R) <= k-t+M(t).                                  (2)

The known small extremal values are M(6)=2 and M(8)=3. The latter is reported by Jonas Costa Ferreira da Silva, 2023 PhD thesis, Universidade Federal do Ceara, section 3.2.1.1, Table 2, printed p.35 ([source](https://repositorio.ufc.br/bitstream/riufc/74507/3/2023_tese_jcfsilva.pdf)). The substantive indexed table was retrieved 2026-12-14; the page-image request was inaccessible. We give an independent exact labelled-tournament replay in section 5, so no reliance on thesis code is necessary. For every n>=2, M(n)<=1+M(n-1): invert one vertex with its in-neighbors to make it a source, then decycle the remaining tournament. Thus M(9)<=4 and M(t)<=t-5 for t>=8. Equation (2) proves the desired increment throughout t>=8.

## 2. Word coverage and two left-rank obstructions

For a spanning word x_i, the attainable symmetric forms H are exactly the sums of independent terms x_i x_i^T and of wedge terms x_i x_j^T+x_j x_i^T over pairs inverted by a single permutation. A change of starting order translates this set by a fixed symmetric matrix; a basis change acts by congruence. Therefore coverage of all symmetric forms modulo a sum of at most r outer products is invariant under reordering the word and invertible coordinate changes. This property is inherited from a spanning subword: put all unused occurrences first in a fixed order, vary the subword, and obtain a fixed translation of its attainable forms. Zero letters may be ignored.

Choose any t independent occurrences and make them the standard coordinate basis. Their optional diagonal terms span all diagonal matrices, so off-diagonal coverage suffices. In particular, if every off-diagonal mask is attained after adding at most r outer-product masks, then for every target symmetric matrix C^(-1) one can attain H with rank(C^(-1)+H)<=r (adjust diagonal with the basis terms). These facts justify the finite census in section 4.

We also need two purely mathematical obstructions, each concerning the left quotient labels w_i=x_1+...+x_i. They apply to arbitrary orders, so the census can operate on multisets.

**Small-run lemma.** Let W be any d-dimensional subspace of the t-dimensional quotient space, and let q be the number of word occurrences outside W. Split the quotient space as W plus a complement. The original Gram form is the sum of the form on the complementary projections h_i of w_i, and a symmetric form K supported in the first d rows or columns, of rank at most 2d. The sequence h_i changes only at an outside-W step, so after an initial zero prefix it has at most q consecutive constant runs, including internal zero runs. The constant-on-runs portion of the Gram form specifies an arbitrary tournament on these at most q runs. Decycle that tournament with at most M(q) inversions, move the runs into the resulting order, and independently reverse the order within each run to correct its diagonal pairing bit to the selected decycling Gram bit. Keep the zero prefix fixed and use label zero there. This yields a valid left decycling matrix of rank at most 2d+M(q): only the projected-form part is replaced, and K is unchanged. This works even if a projected type returns later, because distinct runs are treated as distinct vertices. Missing arcs cause no restriction.

Consequently any word with <=9 nonzero occurrences has tmr(L)<=4 (take W=0, M(9)<=4). If there is a one-dimensional W with <=6 outside occurrences, then tmr(L)<=2+M(6)=4.

**Independent-run singularity lemma (new).** Suppose t=5 and there is a subspace W of dimension d<=2 such that the projected nonzero increments in the quotient by W form a basis, or a full circuit (a spanning list of r+1 increments summing to zero, r=5-d). In the basis case the successive projected partial sums are a basis of r nonzero run labels; in the circuit case the same is true up to the final return to zero. This follows because the prefix-sum change of basis is triangular, and a full circuit has any r members independent. Zero projected increments merely prolong a run. Thus there are r independent nonzero consecutive runs with zero prefix/suffix only.

Let f_1,...,f_r be the dual forms picking out these runs, pulled back to the full 5-space, and let F have these forms as columns (so F^T w_i is a one-hot run indicator or zero). Any signed permutation of the runs changes required pairings by F E F^T, where E is its symmetric inversion/reversal matrix. The new form C+F E F^T is a valid left decycling form, keeping zero prefix/suffix fixed. Put A=F^T C^(-1) F. The form A is nonzero: its column span would otherwise be an r-dimensional totally isotropic subspace for the nondegenerate inverse form on dimension five, impossible since r>=3 and a totally isotropic subspace is contained in its orthogonal complement.

If A has a nonzero diagonal entry A_ii, reverse only run i. Then E has the single entry E_ii=1, and det(I+E A)=0. Otherwise A is alternating. Select a<b with A_ab=1 of minimal positive distance. On the consecutive index interval J=[a,b], the only nonzero entries of A_J are the endpoint pair. Reverse the order of the runs in J without reversing their interiors, so E_J has every off-diagonal entry 1 and zero diagonal, and E is zero elsewhere. The determinant of I+E A reduces to det(I_J+E_J A_J), since outside J its rows are identity rows. The endpoint rows of I_J+E_J A_J vanish: the nonendpoint columns are identity columns, and the 2-by-2 endpoint block of E_J A_J is the identity. Thus this determinant is zero as well.

The elementary determinant identity det(C+F E F^T)=det(C)det(I+E A) now gives rank(C+F E F^T)<=4. This proves tmr(L)<=4 for either independent-run configuration. It does not assume the ambient C has any particular congruence class.

## 3. Apply the finite census

For t=5, the finite certificate below proves that any spanning word either has full signed-permutation coverage (r=0), or satisfies at least one of the two left-rank obstructions. For t=6 it proves the same statement with coverage modulo r=1, and only the small-run obstruction is needed. For t=7 it proves coverage modulo r=2 except when there are at most eight nonzero occurrences; this exception gives tmr(L)<=4 as above.

In the theorem tmr(L)>=5, the obstructions cannot occur. For t=5,6,7 choose H with rank(C^(-1)+H)<=t-5, and (1) gives tmr(R)<=k-5. Together with (2) for larger t this proves the increment. Block-diagonal juxtaposition of factor decycling matrices gives the opposite inequality if tmr(L)=5. Reverse all arcs and exchange factors for the other direction.

## 4. Exhaustive finite word certificate

Replay [rank_five_words.py](../sims/rank_five_words.py), exact Git blob c09bd1683ed56d57df847ffd991415db4302b32c, Python 3 standard library. The algorithm has no guessed upper bound on original word length.

For a fixed finite multiset, the program computes attainable off-diagonal masks exactly. Store a set of masks as a binary bitset (bit position is the mask value). Let A[S] be permutation-only attainable masks on occurrence subset S. A[empty]={0}; appending occurrence i last adds the XOR of all wedges (i,j) with j>i in S. Therefore

    A[S] = union_(i in S) (A[S-i] XOR shift (XOR_(j in S,j>i) wedge(i,j))).

The recurrence is exhaustive by the unique last occurrence. The diagonal choices add each outer mask independently by union of the unshifted and shifted bitset. Coverage modulo r adds the set of all outer masks r times (including zero). Each translation toggles index bits via disjoint low/high halves: the mask of indices with bit k zero is (2^(2^n)-1)/(2^(2^k)+1) for n off-diagonal coordinates. This is the repeated low-ones/high-zero block mask. All arithmetic is exact nonnegative integers. No probabilistic search or native theorem axiom is used.

For t=5,6, fix a basis and retain at most three occurrences of each extra type. Canonicalize the capped extra multiset by all coordinate permutations. Generate the deletion tree starting from the empty extra multiset: every capped multiset at level j is obtained by adding a type to some level j-1 multiset; if any deletion is not retained then a smaller covering subword already exists. At levels <=4 for t=5 and <=3 for t=6, test exact coverage and remove covering words; at later levels keep every surviving candidate without a coverage test. Thus every noncovering capped multiset is retained. The final empty level proves all longer capped multisets contain a previously removed covering subword.

For every retained capped word that could represent an original with >9 nonzero occurrences (its total length is >9, or some multiplicity hits the cap), test the small-run or independent-run obstruction. Enumerate all subspaces of dimensions <=2 (<=1 in rank six) by adjoining all possible basis vectors. For small-run require dimension one and <=6 outside occurrences. For the other obstruction require dimension <=2 and outside projected length r or r+1 with total XOR zero in the latter case. The projected word spans the quotient, so these conditions give exactly the basis/full-circuit criterion. Cosets are encoded by their minimal integer representative; the xor-zero test is valid because the minimum representative chooses the reduced binary echelon complement (or, equivalently, test membership in W of the sum of the original outside letters). In particular a zero sum of representatives always suffices for a zero quotient sum.

These criteria extend from the cap to the original word. For dimension one, the fixed basis contributes >=t-1 outside occurrences, so there are at most 2 outside extras (at most one in dimension six). For the independent-run criterion the basis contributes >=r outside occurrences, leaving at most one outside extra. Hence every type capped at three is inside the witnessing W; adding more of it has no effect on the projected word or outside count. If no cap is reached and length <=9, the original has <=9 nonzero occurrences. This proves the unbounded structural implication.

Exact output:
```
capped census 5 0 [5, 26, 42, 42, 45, 42, 32, 19, 9, 3, 0] PASS
capped census 6 1 [4, 5, 4, 2, 0] PASS
rank seven single extra coverage: [True, True, True, True, True, True, False] full circuit repeat PASS
```
For t=7 a basis plus a single extra of any Hamming weight 1 through 6 covers modulo two. The full weight-seven type repeated twice also covers. Up to coordinate permutation these are exactly the tested words. Any noncovering word therefore has at most one nonbasis occurrence, proving the claimed small-run exception.

## 5. Independent exact replay of the small tournament bound

[tournament8.cpp](../sims/tournament8.cpp), exact Git blob 9c4d97c731774ab089735f8f8c2d2b25c893d024. Compile C++17 with optimization. Encode a labelled tournament by bit j(j-1)/2+i for i<j, 1 for the backward arc j->i. Enumerate all 7! total orders to obtain transitive masks, then xor every clique mask twice. This gives exactly the masks decyclable using <=2 inversions (empty subsets allow fewer). There are 268800 masks after one inversion and 2014272 of 2097152 after two. To test order eight, fix vertex 7 and invert it with its in-neighbors, making it a source. If the residual mask is marked, done. Otherwise enumerate every unmarked seven-mask m and each of the 128 possible neighborhoods of vertex 7. The original mask is uniquely reconstructed by undoing that inversion; this exhausts all remaining 8-tournaments. For each, the code tries each vertex as source or sink by a single inversion and tests the residual seven-mask in the exact marked set. Every one succeeds.

```
rank 1 count 268800/2097152
rank 2 count 2014272/2097152
tested 10608640 failures 0
```
This independently confirms M(8)<=3, already published in the thesis. M(6)<=2 is a published bound independently kernel-checked by A129. The proof does not claim either small extremal value is novel.

## 6. Status and independent rank-four review

I independently reconstructed A129's rank-four proof, frozen blob 3312a380230bd6684ba45d23c5b6af3978d4a5bf, and used a separate exact DP to check all six dimension-four and all five dimension-five coverage words; all eleven PASS. The whole-word radical calculation is valid even for dependent differences. The rank-four exceptional classes follow by checking the possible extra weights and repetitions, and quotienting by the chosen repeated/independent type leaves the required three independent nonzero runs, giving tmr(L)<=3 via the small-run lemma. The rank-five exceptional basis/full-circuit words have at most five nonzero runs; all larger actual ranks follow by (2). Thus ACCEPT mathematics of the exact rank-four companion. This is independent of the present new rank-five proof and not an additional original count.

The new theorem is a complete computational author proof, not a fully kernel-formalized arbitrary-graph theorem. The exact finite scripts were locally replayed; further independent review and scoped literature comparison of the rank-five extension are required. The published prior rank-one/two additivity (Behague--Gaudart-Wifling, arXiv:2509.10232v2) and severe large-rank nonadditivity (Behague--Cromwell, arXiv:2610.13798v2) are compatible with this theorem. No novelty clearance is inferred from the absence of a web-search match. The direct original C1.12 manuscript and verified count are unchanged. Next: rank six (or an explicit rank-nonadditive witness) and an independent audit of the finite deletion tree/independent-run lemma.

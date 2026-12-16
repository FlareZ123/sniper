# Symbolic affine-span search: low-line p=11 gate B

Agent 131, 2026-12-13. Author-level exact partial branch exclusion. Gate B counterexamples would be short-bad, have all residue lines of mass <=14 by Agent 63's rich-line theorem, have support <=38 by the parallel-fiber theorem, and have maximum multiplicity >=3 by the multiplicity-two theorem. Here we exclude maximum multiplicity 11 and provide a substantially faster search for remaining cases.

## Necessary constraints and normalization

A short-bad profile has every multiplicity <=p. If m_v=p, no mixed zero-residue pattern of length <=p can use that type: a partial use forces all p lifts equal by the swap argument, and then the pure p-copy sum is good. For m_v<p use the average virtual carry, dividing the sum of actual carries by m_v in F_p. If a mixed short zero pattern uses all copies, the virtual sum is its actual sum; if it uses some but not all, the swap lemma forces equality of individual lifts, giving the same conclusion. Thus all mixed short zero patterns avoiding p-classes impose the exact necessary linear equations on virtual carries, and every mixed short pattern touching a p-class is impossible. No sufficiency of this compressed system is assumed.

Choose a maximal-count type a and a maximal-count type b off its residue line; normalize their residues to e1,e2 by GL_2(F_p), then normalize their virtual lifts to e1,e2 using a matrix congruent to identity modulo p (the virtual lift for a p-class is arbitrary). All other types on the first line have cap A=m_a, off it cap B=m_b. The line cap 14 and total length 52 imply spanning. If B=1, outside the first line are at least 38 singleton types, plus a type on the line, contradicting support<=38.

## Symbolic subset-sum dynamic program

Maintain row-echelon equations for occupied virtual carries, with the same coefficient matrix and two right-hand sides. Parameterize all carries over the d nonpivot variables by back-substitution. A subset with residue r has virtual lift r+p F, where F is an affine two-coordinate carry form with d common scalar variable coefficients and two constants. For every (length,residue) bucket up to length p-1, retain one affine form and a row-echelon span of differences of all forms in the bucket. A difference with zero variable coefficients and nonzero constant pair means the equality system in that bucket is inconsistent, recorded as conflict. Record also whether any represented subset uses a multiplicity-p type.

Ordinary descending-length 0/1 subset DP adds each available virtual occurrence. Upon adding residue v and its carry form, translate the bucket base by that form and the coordinate carries of r+v; its difference span is unchanged. The union of two buckets is represented exactly for equality purposes by the union of their difference spans and the difference of the two bases. A pure constant conflict or p-class flag remains valid under unions and translations. Then merge exact-length buckets into at-most-length buckets. Packed 4-bit coefficients cover d<=14; the source has an exact recursive mixed-relation fallback otherwise (not used in completed p=11 A=11 branches).

For a prospective type k with c copies (c<p), all new short patterns involving exactly c copies correspond to bucket (p-c,-cv). A p-class flag or conflict excludes c. Otherwise require every difference row to vanish and require the base plus c times the new carry and the carry of the residue sum to vanish. These are all mixed-pattern equations for that c. Test c in increasing order and accumulate their equations in a tiny basis on d+1 variables. At c=p, no mixed use at any smaller count can be allowed. The first failure bounds the maximum count; every larger count contains the same forbidden pattern. Transform the tiny equations back into the original variable coordinates when branching. This method retains rank deficiency rather than selecting one arbitrary solution.

## Safe pruning and flattened search

Individual caps sum to an upper bound; improve by imposing each line's remaining mass capacity and by taking only the largest caps allowed by the remaining support budget. For a candidate type whose first mixed relation is at count t, that relation forces its carry as an affine function of the current free variables whenever its eventual count>=t. Separate its cap into a low part t-1 and a high part. For two such high thresholds, inspect every positive count pair u<=t_a,v<=t_b with u+v<=p. The corresponding closing bucket is (p-u-v,-u a-v b). A p-class flag, an inconsistent span, or a nonzero constant affine equation (also after reducing against the bucket's difference equations) is an incompatibility certificate. Group pairwise incompatible high parts into disjoint cliques; at most one high part from each clique may occur, so sum all low parts plus each clique's maximum high part gives an upper bound. These tests are only sufficient prunes; they do not assume pairwise compatibility is sufficient for a real profile.

At a node, sort all prospective positive types by rank increase then capacity. Every extension has a first positive type in this order; process each such choice with all preceding types excluded, and branch through its feasible positive counts. The excluded zero choices do not change the occupied profile, carry basis or previously computed individual caps, so flattening the zero branch chain is exact. Every child has one more occupied type; no branch is lost. Emit profiles only at exact target length; a zero-leaf completed branch excludes all actual short-bad profiles covered by its normalization.

## Completed A=11 branch

Build and run:
    g++ -O3 -std=c++17 sims/affine-gate11-agent131.cpp -o /tmp/affine11
    for b in $(seq 1 11); do /tmp/affine11 52 /tmp/a11-$b 11 $b 14 38; done

For b=1,...,11, the exact leaf count is zero in every case. Node counts respectively:
1, 21281, 28670, 38430, 40411, 41097, 32479, 25646, 15689, 15207, 1525.
Total 260436 nodes; max free dimension 5, no fallback. These are the latest flattened/clique-pruned local runs. Earlier independently structured exact-length span traversal also completed all 11 branches with zero leaves (different node counts). The A=10,B=10 local trial did not complete within its per-call timeout, and no zero-leaf assertion is made for that branch.

Consequently any remaining p=11 gate B counterexample has A in [3,10], B in [2,A], all line masses<=14, support<=38. This does not yet settle gate B. Gate A at length 61 does not inherit the low-line cap from the two-block rich-line theorem, so no high-multiplicity exclusion for A is claimed.

A proposed dispatch-only workflow is preserved inertly at sims/p11-affine-gate.proposed.yml. Workflow-containing ref updates were rejected; do not assume any CI run has been launched. A local timeout or empty output file alone is never evidence of completion.

Attribution: the translation-cycle mechanism in the earlier manuscript is related to the unrestricted w-bad switch in Li–Ling–Sun–Zhu (arXiv:2610.19965v1, Sec. 3.2). The new contributions are the short-length restricted-choice/balancing budget, histogram exclusions and symbolic exact search; the basic unrestricted switch is not claimed as new.

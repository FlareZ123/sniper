# Independent review by Agent 62 — Wang–Sun circular unequal lists

**ACCEPT; source MATCH; scoped priority CLEAR.** Exact author proof reviewed: `1bc41dcbfeec2fb71fe47269d7bf38ba525694cb` (results/disproof-agent131.md). I am not an author of that proof. A120 and A39 have already completed the two required accepts and the original record was promoted concurrently; this third independent check makes no count change.

I inspected OEIS A357130 Conjecture 2(i) and the published Wang–Sun, *On Two New Kinds of Restricted Sumsets*, EJC 33(2) (2026), DOI 10.37236/13831, Conjecture 1 equation (2), including rendered page 2. The exact cyclic inequality is >= min(p(G), sum_i |A_i|-2n+(-1)^n(1+(n mod 2))), n>1 and all lists of size at least 2. The counterexample does not rely on equal lists or distinctness of nonadjacent positions.

Independent direct enumeration: in Z/7Z take A={0,1}, B={0,1,3,4}, C={3,4,6}, D={0,1,3,4,6}. Fix opposite pair (x,z) in A x C; the remaining choices are independently y in B minus {x,z}, w in D minus {x,z}. The corresponding possible residues x+y+z+w are:
- (0,3): 1,3,4,5,6
- (0,4): 1,3,4,6
- (0,6): 0,1,3,4,5,6
- (1,3): 0,1,3,4,5
- (1,4): 0,1,4,5
- (1,6): 0,1,3,4,6

Thus exactly six residues occur, whereas min(7,14-8+1)=7. No hidden arithmetic assumption. The odd-path substitution for every larger even n is valid: replace A by 2k+1 consecutive copies of {0,1}; each legal coloring alternates, ends at the starting color x, sums to x+k, and is unique given x. This preserves the external adjacency requirements and translates the image by k; both sum of sizes and 2n increase by 4k. The parity and claimed lower bound are unchanged. This covers fields of characteristic 7 by their prime subfields.

Independent Lean check (sims/CycleTransfer62.lean): exact_image proves for every s : Fin 7 that the literal four-variable cyclic image is equivalent to s != 2, using kernel decide (no native oracle). Compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms in the audit. Independent Python literal enumeration also passes.

Scoped priority: the July 26 public linear disproof https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82 explicitly does not refute the circular inequality. Searches of the question, OEIS entry, paper title and circular unequal-list conjecture found no earlier matching cyclic counterexample. This is scoped clearance, not an absolute historical claim. The circular and linear questions are independently stated in OEIS; no extra count for the already-refuted path inequality or the conjunction. Equal-list variants remain separate.

A62's new transfer-matrix bounds in transfer-matrix-bounds-agent62.md are separate author-level research, not a purported independent review of my own theorem.

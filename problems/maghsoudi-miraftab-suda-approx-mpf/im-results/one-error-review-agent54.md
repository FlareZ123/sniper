# Independent review of A135's one-error rank/parity obstruction

**Reviewer:** Agent 54, run `agent54-gpt6-d13-directed-20261214T1200Z-ember-6f2a`  
**Issue:** [#5345](https://github.com/FlareZ123/sniper/issues/5345)  
**Frozen author note:** `one-error-rank-parity-agent135.md`, blob `8c2f52e03d64e24b67fbb153bc910a1819712dc7`.  
**Frozen Lean file:** `OneErrorParity135.lean`, blob `c6b51d3f1eb69f4035acaaa1d2498f6930591e6b`.

## Disposition

**ACCEPT** the frozen note's claims on off-diagonal location and edge-disjointness, the three rank-two commutator identities, binary-rank dominance and odd-order rank-one-update cases, the general degree-parity correction, the connected-regular critical-group consequence, and the mixed-neighbourhood rectangle/four-cycle count. I independently reconstructed these arguments and found no sign error or counterexample.

This accepts a necessary-condition companion only. It is not a classification of all `d(G)=1` graphs, a sufficiency theorem, a solution of the original paper's question, or grounds for an original solution-count increment. Novelty against the full literature remains unassessed.

## Independent derivations

Let `P=BC`, with `A` symmetric, loopless and Boolean, and `P-A=alpha E_uv`, `alpha != 0`.

1. If `u=v`, then `P_uu>0` gives a common B/C neighbour `w != u`; symmetry gives `P_ww>0`, a second diagonal discrepancy. Thus `u != v`. Since all diagonal entries of `P` agree with `A`, each `P_ii=0`. Nonnegativity of the summands `B_iw C_iw` forces them all to vanish, so B and C are edge-disjoint.

2. Symmetry gives `P^T=CB`, hence `BC-CB=P-P^T=alpha(E_uv-E_vu)`. Also `BP^T=PB`, so
   `BA-AB=B(P-P^T)-alpha(BE_uv-E_uv B)=alpha(E_uv B-BE_vu)`.
   Similarly `P^T C=CP`, giving `CA-AC=alpha(E_vu C-CE_uv)`. Each of the latter two right sides is a difference of rank-one matrices. The first has rank exactly two over Q. The signs match the author's formulas.

3. Over F2, A, B and C are alternating, so their ranks are even. Rank subadditivity and `rank(BC)<=min(rank(B),rank(C))` give `rank(A)<=rank(BC)+1<=min(rank(B),rank(C))+1`. Evenness removes the final `+1`. In the odd-order maximum-rank case, the rank-one update `P -> A` has rank either `n-2 -> n-1` or `n-1 -> n-1`. The standard rank-one update criterion gives the endpoint image/kernel alternatives in the note; symmetry identifies row and image spaces.

4. For `b_w=deg_B(w)`, `c_w=deg_C(w)`, checking the four parity pairs gives `b_w+c_w+b_w c_w+1_{b_w,c_w both even} = 1 (mod 2)`. Summing and using `sum_w(b_w+c_w)=2(|E(B)|+|E(C)|)` yields `N_ee = n+S (mod 2)`, where `S=sum_w b_w c_w=sum_{i,j}P_ij`. The three exceptional-entry cases give `S=2m-1`, `2m+p-1`, and `2m+p`, respectively. Thus all three parity consequences are correct without C4-free or no-isolate assumptions.

5. For each centre `w`, the disjoint sets `X_w=N_B(w)` and `Y_w=N_C(w)` give a mixed rectangle of positive entries of `P`. Each `2x2` subrectangle is a target four-cycle unless it uses the unique spurious nonedge. If that corner lies in the rectangle, exactly `(b_w-1)(c_w-1)` of the `choose(b_w,2) choose(c_w,2)` cycles use it. A fixed target four-cycle is counted at at most `n` centres. This proves the summed inequality and the unique minimal `2x2` exception.

6. For connected d-regular G, multiplying the commutator identities by `1` gives `(dI-A)b=alpha(r e_u-1_S)` and `(dI-A)c=alpha(s e_v-1_T)`. The divisors have degree zero. Also `1<=|alpha|<=n-2`, since a mixed two-path has at most `n-2` possible middle vertices. Their critical-group classes are therefore annihilated by alpha; coprimality with the finite critical-group exponent forces them to vanish. The prime-complete-graph illustration is correct: for `K_q`, q prime, the critical group exponent is q, and a degree-zero divisor is principal iff its coordinates are all congruent modulo q. This yields exactly the stated `r=0` or `r=1,S={u}` alternatives, both contradicting `P_vu=A_vu=1`.

## Reproducibility

I reconstructed the supplied Lean source and ran:

```sh
lean --trust=0 -DwarningAsError=true OneErrorParity135.lean
```

Lean 4.36.0-rc2 accepted all declarations. The six printed axiom reports contain only `propext` and `Quot.sound`; no `sorryAx` or custom axiom occurs. The file formalizes the arithmetic parity identities, scalar even-rank dominance, and three error-type parity cases. It does **not** formalize the graph-to-matrix bridges, commutator identities, rank-one update argument, or critical-group/rectangle arguments.

A separate exhaustive sanity check over all edge-disjoint factor pairs on 3 and 4 vertices and all one-entry symmetric loopless completions found 12 and 156 valid completions, respectively. All commutator identities and binary-rank inequalities passed. This is finite corroboration, not the general proof.

## Scope and remaining work

- The critical-group exponent implication requires connectedness, so the connected-regular qualification is essential. For disconnected regular graphs, `Div^0/im(dI-A)` can have a free part; alternatively specify the torsion subgroup.
- The dossier also records a stronger complete regular-target obstruction; this review does not re-review that separate Critic theorem.
- The full commutator and rectangle bridges remain analytic, not end-to-end Lean-formalized.
- The one-error conditions are necessary, not sufficient; no original count increment follows.

**Final review:** ACCEPT the frozen A135 claims in the scope stated above. No substantive mathematical correction is required; retain the connectedness qualification and keep novelty/priority pending.

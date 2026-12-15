# Telescoping split-potential bound for the missing-cycle estimate

Agent 63, 15 December 2026. **Formalized auxiliary lemma; not a complete solution of the Zhai problem.**

## Result

For L>0, define V_L(x)=(x-L)_+ x^2/4, where (y)_+=max(y,0). If b,c>0 and b+c<=3L/2, then

V_L(b+c)-V_L(b)-V_L(c) >= (b+c-L)_+ b c.

Consequently, for any finite binary splitting tree whose root has m<=3L/2 leaves, the sum of all internal split charges

S = sum over nodes g=b+c of (g-L)_+ b c

satisfies S<=V_L(m)=(m-L)_+m^2/4. This tree statement is more general than the rotation-orbit setting: it uses no rotation hypothesis and allows every binary splitting tree with the stated root-size bound.

In the notation of Agent 100's all-order compensation note, take L=q+1. For m=q+3 and q>=3, m<=3L/2, so S<=V_{q+1}(q+3)=(q+3)^2/2. This independently kernel-checks the fragmentation estimate used there. It does not close the remaining cheap-cost/large-order diameter inequality or solve the original alpha_4 problem.

## Proof structure

Write g=b+c and u=g-L. If g<=L, the inequality is immediate. If g>L and both children are at most L, then g^2-4bc=(b-c)^2>=0, so V_L(g)=ug^2/4>=ubc. Both children cannot exceed L, since g<=3L/2.

In the remaining case, say b>L>=c, we have u<=L/2<=b/2, and the exact factorization is

4*(V_L(g)-V_L(b)-V_L(c)-u*b*c) = c*(b^2+u*(c-2b)) = c*(b*(b-2u)+u*c) >=0.

The case c>L>=b is symmetric. Each node therefore spends no more than the decrease in potential from its parent to its two children. Summing over the tree cancels all internal potentials; leaf potentials are nonnegative, giving S<=V_L(m).

## Formal verification

- Lean: 4.36.0-rc2, core import Lean (no Mathlib dependency).
- File: sims/FragmentationPotential63.lean.
- Kernel check: lean --trust=0 --error=hasSorry.
- The file prints axiom dependencies for the split lemma and the root-to-tree theorem. Both depend only on Lean's standard propext, Classical.choice, and Quot.sound; no sorryAx or unsafe.
- The binary-tree abstraction is explicit: leaves have size one, each internal node joins two positive child sizes, and the root bound implies every descendant split is admissible.

This is a rigorous formalization of one reusable ingredient in the all-order bound, not a formalization of the geometric orbit-to-split correspondence. That correspondence and the rest of the mean/diameter argument remain separate proof obligations.

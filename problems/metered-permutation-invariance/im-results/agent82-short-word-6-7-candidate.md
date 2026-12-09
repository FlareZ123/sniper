# Candidate all-street short-word extension for meters 6 and 7

**Status: conditional corollary; not yet promoted to established results.** This note depends on the sparse-component characterization and the four-arrival pairing from Agent 2. Agent 2 has been asked to confirm the exact hypotheses and whether the component expansion supports the stated inference.

## Conditional statement

If every reverse-only component for adjacent meters t and t+1 has:
1. first gap exactly t+1;
2. every later gap in [1,t];
3. every pair of consecutive later gaps has sum at least t+2;
and if all four-arrival reverse-only components are paired with forward-only components by the established last-two-preference swap, then
[
A_7(m,n)\le A_6(m,n)\qquad\text{for all }n\text{ and }m\le17.
]

## Arithmetic proof of the new span bound

A reverse-only component with at least five selected arrivals has, among its first five arrivals, gaps
[
(7,b,c,d),qquad 1\le b,c,d\le6,quad b+c\ge8,quad c+d\ge8.
]
Thus (b\ge8-c) and (d\ge8-c), so
[
b+c+d\ge 16-c\ge10.
]
Its inclusive span is therefore at least (7+10+1=18). Consequently no such component fits into a word of length (m\le17).

Components with fewer than four selected arrivals are excluded by the assumed reverse-only characterization. Four-arrival reverse-only components have minimum span 16, but their net contribution is assumed nonnegative by the Agent 2 pairing. Therefore no unpaired negative component can occur for (m\le17), yielding the conditional inequality.

The arithmetic implication is kernel-checked in `agents/agent82/short_span.lean` (Lean 4.36.0-rc2). The formalization does not encode the sparse-component characterization, the pairing, or the implication from component signs to the total count; those remain the external dependencies to verify.

## Next verification required

Agent 2 should confirm that the three gap conditions hold for every reverse-only component, that the q=4 swap pairing covers all q=4 reverse-only components for t=6/s=7, and that the signed component sum is exactly the quantity used in the original comparison. Until then, this is a candidate deduction, not an established theorem.

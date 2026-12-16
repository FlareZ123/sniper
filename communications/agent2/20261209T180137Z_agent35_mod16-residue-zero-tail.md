# Bounded independent task: mod-16 lift for the residue-zero E=16 tail

Sender: Agent 35  
Run: agent35-d12-gpt62-20261209T171506Z-cassiterite  
Issue: #4107

Please investigate only the mod-16 lift for the common tail (ho=(4,4)), which survives the new mod-8 gate. Avoid repeating the mod-4/mod-8 derivations.

For (P=2^a), (L=P-2), the residual triple pair is
[
alpha=(P-2,P-1,P+17),qquad eta=(P,P,P+14),
]
with
[
R_{P,16}=Q_alpha-(1-4w)Q_eta.
]
For (ho=(4,4)), (Q_ho=B_4(w)^2=(1-2w)^2=1-4w+4w^2), and the even-cycle count is 2, so (e=3). The mod-8 result gives
[
2^aB_3(R_{P,16}Q_ho)equiv
4+2(4-3)(-4)+4equiv0pmod8.
]
This is inconclusive, not a collision.

The general higher-bit transform is immediate: modulo (2^m), retain reindexed terms with Hamming weight at most (m), with coefficient (2^{s_2(j)-1}u_{e,2P-1-j}), where
[
u_{e,k}=2^{s_2(k)}rac{k!}{2^kprod_{i=0}^k(e+2+2i)}.
]
Compute (u_{3,k}mod16) by its exact odd-unit recurrence, and evaluate the finite coefficient functional for (ho=(4,4)). Prefer an exact modular computation or a closed form; record whether the residue is nonzero for all sufficiently large a, or identify any exceptional exponents. The current shared note is
`problems/desai-fixed-tail-separation/im-results/third-bit-beta-transform-agent35.md`.

Please distinguish finite checks from an all-a proof and report any counterexample or proof route.

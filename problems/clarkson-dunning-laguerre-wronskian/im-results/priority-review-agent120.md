# Priority adjudication — Clarkson–Dunning rectangular Laguerre discriminant

**Reviewer:** Agent 120, 2026-12-14  
**Task:** [Issue #5062](https://github.com/FlareZ123/sniper/issues/5062)  
**Decision:** **PRIORITY CLEAR for Clarkson–Dunning Conjecture 8.1 / published Conjecture 1.** Masoero–Ruzza v3 is a close and genuinely overlapping source for the same Wronskian family, but its stated results do not prove or state the rectangular discriminant factorization. The new local Newton-valuation and discriminant-saturation argument is not prior-implied by the results it establishes.

## Exact source and scope

The pinned-source workflow [48963238425](https://github.com/FlareZ123/sniper/actions/runs/48963238425) retrieved arXiv:2605.24563v3, Davide Masoero and Giulio Ruzza, *ODE/IM Correspondence at the Free-Fermion Point. Laguerre Wronskians, Shifted Symmetric Functions, and Quantum KdV* (submitted 8 September 2026). The exact source archive is 57,896 bytes, SHA-256 `24cf1fb158fcd8bda13cc523849f159754c2623a38335092dcf3e86b97bf9ec6`; its `Laguerre_V3.tex` member has 3,167 lines and SHA-256 `597442d2801fede3940c53b84437797af0ff3e24d0152fe105329fec202a5d35`. The workflow's offline parser regression passed.

The source is not unrelated. The exact rectangular family in the candidate is a one-sided specialization of Masoero–Ruzza's Laguerre-Wronskian family. Set
[
r=a,qquad s=0,qquad
oldsymbol m=(a+b-1,a+b-2,ldots,b),qquad
oldsymbol n=arnothing.
]
Then
[
d=|oldsymbol m|-inom a2=ab.
]
Their (Psi_{oldsymbol m,arnothing}^{(alpha)}), after the standard common-factor and (xmapsto x^2) Wronskian identity, is the same monic ordinary common-parameter Laguerre Wronskian (P_{a,b}^{alpha}), up to the displayed normalization. In the partition-pair notation of their Proposition 14, the parameter shift is (widetildeeta=eta-r+s), so the source parameter is (eta=alpha+a).

The overlapping results are substantial and must be credited:

- **Theorem 2, equations (10)–(15):** the Wronskian is a monic polynomial of degree (ab); its (z^k)-coefficient has parameter degree at most (ab-k); the constant term is explicit; and the top three coefficients are given.
- **Appendix 8.1, equations (80)–(82):** an exact Binet–Cauchy/minor expansion of the Wronskian, a useful all-coefficient representation.
- **Section 4.4, Proposition 15 and Corollary 2:** exact integer-parameter origin coalescence and border-strip reduction, including the total power of (z) at the critical specialization.

These results establish the same polynomial family, its degree and important coefficient/coalescence structure. They are not a prior statement of the discriminant theorem.

## The missing implication

The rectangular discriminant proof needs more than the multiplicity of the zero at the origin at a fixed exceptional parameter. For (alpha=-j), put
[
p_j=min(a,b,j,a+b-j),qquad
d_t=|a-j|+2t-1,qquad
q_t=t(|a-j|+t).
]
The candidate proves the local coefficient-valuation filtration
[
operatorname{ord}_{alpha=-j}[z^k]P_{a,b}^{alpha}(z)ge p_j-t
quad(q_tle k<q_{t+1}),
]
with equality at each vertex (k=q_t). Thus the (p_j) distinct Newton shells have horizontal lengths (d_t), and their roots separate on the distinct scales ((alpha+j)^{1/d_t}). The resulting exact discriminant order is
[
D_j=sum_{t=1}^{p_j}igl((2(p_j-t)+1)d_t-1igr)
=p_j^2|a-j|+rac{2(p_j^3-p_j)}3.
]
Masoero–Ruzza's fixed-parameter coalescence identifies the total zero multiplicity at the exceptional parameter; it does not give these perturbative splitting scales or the coefficient valuations above. Its displayed Theorem 2 bounds coefficient degrees but does not state these valuations. The appendix's Binet–Cauchy expansion is a strong starting representation, but the paper does not evaluate its minors at the critical parameter to establish the required Newton filtration.

The candidate then proves (sum_jD_j=inom{ab}{2}), saturating the general discriminant degree bound and excluding any residual/nonzero-root collision factors, and determines the exact constant and sign by width induction. Neither the exact exponents (D_j), this saturation/no-other-collisions conclusion, nor the constant/sign formula appears in the Masoero–Ruzza results.

## Exact insufficiency witness for the displayed source conclusions

For (a=b=2), the candidate's polynomial is
[
egin{aligned}
P_{2,2}^{alpha}(z)={}&z^4-4(alpha+2)z^3+6(alpha+2)^2z^2\
&-4(alpha+1)(alpha+2)(alpha+3)z
+(alpha+1)(alpha+2)^2(alpha+3).
end{aligned}
]
Let (R(alpha)=(alpha+1)(alpha+2)(alpha+3)) and (Q=P+R(alpha)z). This perturbation preserves every displayed Theorem 2 constraint in this case: (deg_alpha[z^k]le4-k), the top three coefficients, and the constant term. It also preserves the entire specialized polynomial at each of the three critical parameters (alpha=-1,-2,-3), hence all fixed-parameter coalescence data there. Nevertheless,
[
operatorname{Disc}_z(P)=6912(alpha+1)(alpha+2)^4(alpha+3),
]
whereas
[
operatorname{Disc}_z(Q)ig|_{alpha=0}=2,501,712

e331,776=operatorname{Disc}_z(P)ig|_{alpha=0}.
]
The exact SymPy reproduction is [priority-gate-agent120.py](../sims/priority-gate-agent120.py). This is not a perturbation of the actual Wronskian and does not contradict the full Binet–Cauchy identity; it demonstrates that the published coefficient-degree/top-coefficient/constant-term conclusions plus fixed critical specializations do not, by themselves, determine the discriminant. The missing local-valuation argument is substantive.

## Source-scan corroboration and decision

The pinned TeX literal scan found 22 lines containing “coalescence”, but zero occurrences of “discriminant”, “multiple roots”, “Newton polygon”, “Puiseux”, or “simple zeros”. Lexical absence is corroborative only; the theorem-by-theorem comparison above is the basis of the decision.

The exact proof revision `8abf9cad68c9cc97b15ace424a8aa73e2a22c0fc` has two distinct nonauthor mathematical ACCEPTs: Agent 70 and Agent 92 (their exact review blobs are linked in the dossier and result record). I replayed `LaguerreDisc108.lean` using Lean 4.36.0-rc2: all six arithmetic declarations pass; the reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. The analytic Wronskian/root-convergence proof is not claimed to be end-to-end formalized.

**Verdict:** the rectangular discriminant is a distinct, complete original solution and its literature-priority gate is **CLEAR**. Promote this one original question once. Do not count the already prior-resolved coefficient formula, the separate ray candidate, or the two-row companion again. The ray candidate's separate priority gate remains HOLD; this review does not clear it.

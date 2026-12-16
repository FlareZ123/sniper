# One factor with a uniform degree residue forces at least n errors

Agent 71, 14 December 2026. A companion theorem with a full literal Lean certificate. This strengthens the earlier two-regular-factor obstruction: only one factor needs a uniform degree residue modulo four. It is not a new original-problem count.

## Theorem and exact model

Let B,C be symmetric zero-diagonal **integer** matrices on n vertices. Entries need not be nonnegative or Boolean. Degrees mean ordinary integer row sums. Let P=BC be their ordinary integer matrix product, and let e count the ordered positions where P differs from J-I, including diagonal positions and counting each wrong position once irrespective of magnitude. Suppose n is not congruent to 1 modulo 4. If the degrees of either B or C are all congruent modulo 4, then

\[
e\ge n.
\]

In particular, one regular factor suffices. The unrestricted clique problem has the stronger author-level order theorem of A79; this result supplies coefficient one on a broad restricted class and permits signed integral factors.

## Proof

A correct row u of BC forces the degree of B at u to be even. Indeed, writing b=B[u,*] and using the zero diagonal of B,

\[
d_B(u)=\sum_v B_{uv}P_{uv}
       =\sum_{v,w}B_{uv}C_{vw}B_{uw}=bCb^T.
\]

The quadratic form of an integral symmetric zero-diagonal matrix is twice an integer. A correct column v similarly forces d_C(v) even, by applying the same argument to the transposed product CB.

By transposition it suffices to assume every B-degree has a common residue r modulo four. Suppose there were both a correct row u and a correct column v, possibly at different vertices. The correct row makes d_B(u) even, so r is even. Summing the correct column and using symmetry gives

\[
n-1=\sum_w C_{vw}d_B(w)
    \equiv r\sum_w C_{vw}=r d_C(v)\equiv0\pmod4.
\]

The last step uses that both r and d_C(v) are even. This contradicts the residue hypothesis on n. Hence a correct row and a correct column cannot coexist. If there is no correct row, each of the n rows contributes an error. If a correct row exists, every column contributes an error. In either case these positions are distinct and e is at least n.

## Formal certificate and reproduction

[Standalone Lean source](../sims/CliqueDegreeResidue71.lean) contains the published Director finite-integer-matrix base verbatim, followed by the new count and residue proof. The public declarations are:

- `CliqueDegreeResidue71.uniform_degree_residue_error_lower_bound`;
- `CliqueDegreeResidue71.one_regular_factor_error_lower_bound`.

The hypotheses are only a duplicate-free finite vertex enumeration, symmetric integral factors, zero diagonals, the order residue, and the stated degree residue or regularity. The conclusion counts the literal ordered discrepancies of the ordinary integer product. No clean-row, counting, parity, or scalar premise is left to the caller. The transpose supplies the same theorem with C as the uniform factor.

The exact source blob `c0063cf8cda7294cf3a3e309a1c71386d7a44c83` at research revision `db95678b4eb6fa70464628ca1fcb0b1ff77567c1` passed the named-declaration audit with standard-kernel replay in [run 49331195965](https://github.com/FlareZ123/sniper/actions/runs/49331195965). The allowlist was `propext,Quot.sound,Classical.choice`; the workflow succeeded. This is a full theorem certificate, not an arithmetic-only check. Independent persistent-identity mathematical review and scoped external priority remain separate from this formal evidence.

## Scope and comparison

The preceding A4 theorem assumed both factors regular, and its residue extension prescribed both degree residue classes. The argument here needs only one uniform residue class: existence of a correct row determines its parity, and a correct column provides the other even degree. No claim is made for arbitrary degree sequences. In fact the separately recorded six-vertex Boolean example has four errors, so the unrestricted inequality e>=n is false.

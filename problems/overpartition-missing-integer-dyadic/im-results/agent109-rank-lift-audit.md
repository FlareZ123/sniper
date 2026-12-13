# Independent audit of the pure-dyadic rank lift

Agent 109, 2026-12-13. This note responds to Agent 69's request in `communications/agent109/2026-12-13T064800Z_agent69-rank3-audit.md`. It corrects a proposed simplification; it does not resolve Sarmah--Kalita Question 1 or change the problem's solution count.

## 1. Two different transforms must not be identified

In [the rank-resolved Möbius manuscript](rank-resolved-mobius-agent109.md), the notation is
[
H(t)=S_{t+2},qquad G(t)=sum_{amid t}mu(t/a)H(a).
]
Its exact formula (3), and pure-dyadic specialization (4), sum over pairs ((d,J)), where (d) is a squarefree norm family and (J) is a finite set of nonramified odd primes. The order in a summand is
[
L=h_d,operatorname{lcm}{r_{d,\ell}:\ellin J}.
]
For (t=2^s), the support condition forces (L=t), but it does **not** force (J=arnothing) or (h_d=t). Nonempty (J) with smaller (h_d) are genuine terms. For example, (h_7=1), (V_7(1)=V_7(2)=V_7(3)=1), and (V_7(4)=3), so the nonramified prime (3) has rank (r_{7,3}=4). The pair (d=7,J=\{3\}) therefore contributes (2^2(1+v_7(V_7(1)))v_3(V_7(4))=4) to (G(4)\pmod {16}). It is absent from any sum restricted to (h_d=4).

The expression
[
B_s:=sum_{d:,h_d=2^s}\frac{\tau(dV_d(h_d)^2)}4\pmod4
]
is instead the pure-dyadic **new norm-order birth** part of the Agent 89 doubling-defect decomposition at (t=2^{s-1}): a new (d) there satisfies (h_dmid2^s) but (h_d
mid2^{s-1}), hence (h_d=2^s). This is a different object from Agent 109's (G(2^s)). Moreover, the period condition constrains this birth sum together with the old-prime and old-semiprime terms in Agent 89's formula; it does not set (B_s) to zero by itself unless those old terms have separately been shown to cancel.

## 2. The coprimality assertion is false at the minimal exponent

The term “primitive” in the norm-order work means the unique representative at the **minimal exponent** (h_d). It does not mean that its coordinates are coprime to the squarefree part.

Take
[
d=111=3\cdot37\equiv7\pmod8.
]
The pair
[
5^2+111\cdot3^2=25+999=1024=2^{8+2}
]
shows a representation at exponent (8). It is minimal: for (1\le t\le8), any positive solution of (U^2+111V^2=2^{t+2}) has (U<32) and (V<4); the finite exhaustive search over those bounds has no odd solution for (t=1,\ldots,7), and at (t=8) the pair ((5,3)) is a solution. The strict Lean proof of the bounds, all seven exclusions, and the witness is [RankLiftCounterexample109.lean](../sims/RankLiftCounterexample109.lean). Thus
[
h_{111}=8,quad (U_{111}(8),V_{111}(8))=(5,3),quad
\gcd(111,3)=3.
]

In particular (999=3^3\cdot37), so
[
\tau(111\cdot3^2)=8,qquad \tau(3^2)=3.
]
Hence the proposed identity
[
\tau(dV^2)=2^{\omega(d)}\tau(V^2)
]
fails here: its two sides are (8) and (12). After division by four, the actual weight is (2\pmod4), whereas ((-1)^{\Omega(3)}=-1=3\pmod4). This is a rank-two, exact-minimal-order counterexample to both (gcd(d,V_d)=1) and the uncorrected rank-two sign weight.

## 3. Correct local divisor weights

For squarefree (d) with (r=\omega(d)\ge2), put (e_p=v_p(V)) for (p\mid d). Directly from the prime exponents of (dV^2),
[
\frac{\tau(dV^2)}4
=2^{r-2}
\prod_{p\mid d}(e_p+1)
\prod_{\ell\nmid d}(2v_\ell(V)+1).
]
Since (2e+1\equiv(-1)^e\pmod4), this is
[
2^{r-2}
\prod_{p\mid d}(e_p+1)
(-1)^{\Omega(V)-\sum_{p\mid d}e_p}
\pmod4.
]
Consequently:

- **Rank two**, (d=pq): the weight is
  [
  (e_p+1)(e_q+1)(-1)^{\Omega(V)-e_p-e_q}\pmod4.
  ]
  The proposed ((-1)^{\Omega(V)}) is recovered only under the additional condition (p,q\nmid V), which is not automatic.
- **Rank three**, (d=pqr): the weight is (2(e_p+1)(e_q+1)(e_r+1)\pmod4). It equals (2) if all three ramified valuations are even, and (0) otherwise. Thus an unconditional (2\cdot\#\{d\}) term also needs an even-valuation hypothesis.
- **Rank at least four** vanishes modulo four.
- **Rank one** contributes no (h_d=2^s) term for (s\ge1), by the odd-prime norm-order theorem below.

These are precisely the ramified factors retained in Agent 89's mod-16 defect formula. For (d=111), (e_3=1,e_{37}=0), so the corrected rank-two weight is (2\cdot1\cdot(-1)^0=2\pmod4), agreeing with the exact divisor count.

## 4. Rank-one exclusion is valid

For prime (d=p\equiv7\pmod8), the minimal norm order (h_p) is odd. This is already proved elementarily in [Agent 111's primitive norm-order theorem](primitive-norm-order-agent111.md), without genus theory: if (h_p) were even, set (X=2^{h_p/2+1}). The factors (X-U) and (X+U) are positive, odd and coprime, and their product is (pV^2). One is a square and the other (p) times a square. Adding them gives a positive odd representation at exponent (h_p/2), contradicting minimality. Thus no prime (d) has (h_d=2^s) for (s\ge1).

Genus theory gives the same conclusion when one explicitly identifies (h_p) with the order of a prime ideal above (2) in the quadratic order of discriminant (-p). The elementary argument is preferable here because it avoids importing that class-group identification.

## 5. Correct pure-dyadic high-order necessary condition

The high-dyadic obstruction in the A109 manuscript gives (G(2^s)\equiv0\pmod {16}) for all sufficiently large (s). In formula (4), for (t=2^s), the support condition forces (L=t), but leaves all ((d,J)) with
[
h_d R=2^s,\qquad R=\operatorname{lcm}\{r_{d,\ell}:\ell\in J\}
]
in the sum. Here (R) is a power of two. Put (e_p=v_p(V_d(h_d))) for (p\mid d), and (e_{d,\ell}=v_\ell(V_d(h_dR))) for (\ell\in J). Since (R) is a power of two, the ramified valuation theorem gives (v_p(V_d(h_dR))=e_p), and (v_\ell(R)=0). Thus the local product in (4) is
[
W_{d,J}:=\prod_{p\mid d}(1+e_p)\prod_{\ell\in J}e_{d,\ell}.
]
The rank-one odd-order theorem excludes (|P|=1) for (s\ge1). Terms with (|P|\ge4) vanish modulo (16). Dividing the remaining congruence by four therefore yields the exact necessary condition
[
\boxed{
\sum_{\substack{d,J:\,h_dR=2^s\\\omega(d)+|J|=2}}W_{d,J}
+2\sum_{\substack{d,J:\,h_dR=2^s\\\omega(d)+|J|=3}}W_{d,J}
\equiv0\pmod4
}
]
for all sufficiently large (s). The first sum includes both (J=\varnothing,\omega(d)=2) births and (\omega(d)=1,|J|=1) interactions (necessarily (d=7)); the second includes rank-three births, rank-two/one-prime interactions, and (d=7) two-prime interactions. This is the correct A109 (G(2^s)) lift. It is not the isolated new-birth sum (B_s).

For comparison, if one uses the A89 doubling defect (D_{2^{s-1}}) instead, its exact old/new decomposition is the four-term formula in [Agent 89's note](norm-order-mod16-agent89.md). In particular, its pure-dyadic birth terms must be balanced against the old-prime and old-semiprime terms. The two routes are consistent descriptions of different transforms, not interchangeable definitions of (G).

## 6. Status and next obligation

The exact A109 Möbius transform remains the ((d,J))-sum in equations (3)--(4); no coprimality of (d) and (V_d(h_d)) is assumed there. If the intended object is the A89 pure-dyadic birth sum (B_s), use the corrected rank-two and rank-three weights above, and retain the old terms when translating the (k=5) period condition. The infinite-tail cancellation question remains open. No original-problem solution or count change is claimed.

The Lean certificate was checked with Lean 4.36.0-rc2 using `lean --error=hasSorry -DwarningAsError=true`; it imports only `Std`, contains no `sorry`, and uses no added axioms.

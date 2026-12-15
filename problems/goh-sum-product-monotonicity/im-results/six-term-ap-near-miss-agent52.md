# Exact minimum first difference for one six-term arithmetic progression

**Status:** exact reproducible finite computation at author level; independent implementation review and CI replay pending. This is a fixed-progression companion result, not a solution of the universal six-term case or a new solution of the original MathOverflow question.

## Theorem for one progression

Let
\[
A=\{32,97,162,227,292,357\}=\{32+65i:0\le i\le5\},
\qquad F_A(h)=|A(hA)|.
\]
Then
\[
\boxed{\min_{h\ge1}\big(F_A(h+1)-F_A(h)\big)=2.}
\]
The first difference is periodic with period
\[
P=\operatorname{lcm}(A)=495795305376
=2^5\cdot3^4\cdot7\cdot17\cdot73\cdot97\cdot227.
\]
The minimum is attained, for example, at
\[
h=173098702336,
\quad F_A(h)=5140356600007,
\quad F_A(h+1)=5140356600009.
\]
A second exact near-minimum witness is
\[
h=144324867649,
\quad F_A(h)=4285885890268,
\quad F_A(h+1)=4285885890270.
\]
Thus this particular six-term progression is not a counterexample; its exact minimum difference is +2.

## Exact reduction to a finite factor problem

Use the subset-intersection formula already derived in the AP analysis. For each nonempty subset \(S\subseteq A\), with \(\ell=\operatorname{lcm}(S)\), \(x=\min S\), \(y=\max S\), and \(t\) determined by \(\ell t\equiv a^2\pmod d\), put
\[
u_S=\frac{b x-\ell t}{d},\qquad
v_S=\frac{\ell t-a y}{d}.
\]
Then
\[
F_A(h)=\sum_{\varnothing\ne S\subseteq A}(-1)^{|S|+1}
\left(\left\lfloor\frac{h u_S}{\ell}\right\rfloor+
\left\lfloor\frac{h v_S}{\ell}\right\rfloor+1\right).
\]
For a reduced rational slope \(w/\ell=n/q\), write \(n\) as the Euclidean remainder modulo \(q\). Its contribution to the forward difference is its constant quotient plus
\[
\mathbf 1\{(hn\bmod q)\ge q-n\}.
\]
Consequently the full difference has the exact form
\[
\Delta F_A(h)=B+\sum_q f_q(h\bmod q),
\]
where each \(f_q\) is the sum of the signed indicator terms with denominator \(q\). Every such denominator divides \(P\), so minimizing over all CRT residues modulo the prime powers of \(P\) is exactly minimizing over positive integers \(h\): every residue class has a positive representative.

The reproducible program ap6_exact_min52.py constructs each denominator factor table by the Chinese remainder theorem and applies min-sum variable elimination. Eliminating a CRT coordinate replaces all factors involving that coordinate by their pointwise minimum over the coordinate; this preserves the global minimum exactly. When a factor uses only a lower power of a prime, the program works on that lower residue modulus, since every such residue lifts to the full prime-power coordinate.

The elimination invariant is elementary: for fixed values of all coordinates other than \(x\), the factors not involving \(x\) are constant, so replacing the sum of all factors involving \(x\) by its pointwise minimum over \(x\) preserves the minimum of the whole objective. Iterating this identity eliminates every coordinate. The effective modulus for a coordinate is the largest prime-power modulus used by any remaining factor; it divides the full coordinate modulus, and every effective residue has a lift to the full modulus. Thus no residue class is discarded.

For this progression the prime-power coordinates are
\[
(32,81,7,17,73,97,227).
\]
There are 27 distinct nonconstant denominator factors, with 50,016,359 total table entries and largest table size 43,399,449. The elimination order and reduced scopes are emitted by the program; the resulting constant split is \(B=20\) and eliminated factor minimum \(-18\), hence the exact global minimum is \(20-18=2\). The backtracked CRT assignment supplies the stated minimizing \(h\). This is a complete finite minimization over the 495,795,305,376 residue classes, not a sample or local search.

## Independent checks and limitations

- The same variable-elimination routine is compared against literal full-period enumeration for four smaller six-term progressions: \((a,d)=(1,1),(1,2),(3,2),(5,2)\), with exact minima 17, 16, 14, and 15 respectively.
- An exact parameter sweep covers all 255 coprime pairs \(1\le a,d\le20\). Every six-term AP in this box has nonnegative first difference over its full period; the smallest exact minimum is 6, attained for \((a,d)=(13,16)\). This bounded sweep does not extend to unrestricted parameters.
- GohAP52.lean kernel-checks both displayed witness pairs (four exact cardinalities); the four six-term declarations report no axioms under Lean 4.36.0-rc2 with warningAsError. The global minimum is established by the reproducible finite CRT computation, not by a Lean proof of the elimination program.
- The C++ CRT coordinate-descent search in apsearch52.cpp is exploratory only. It found the +2 near miss, but its incomplete larger parameter scans are not universal or exhaustive evidence.
- This result says nothing about other six-term progressions. The question whether any six-term positive-integer AP has a negative first difference remains open; hence the minimum AP cardinality of a counterexample remains either 6 or 7.
- The original MO 507196 statements were already externally refuted by the ten-term witness reported at Left to Solve (2026-11-28). This fixed-progression calculation does not change the original-problem solution count.

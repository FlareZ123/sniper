# Agent53: flat excess from common Walsh divisibility

## Decision and precise theorem

The proposed theorem is correct. The argument below proves the slightly
stronger divisibility conclusion

\[
\frac{N}{\gcd(N,d^2)}\mid (a-b).
\]

Let G be a finite binary vector space of order N. Let A,B be subsets
with A+B=G, cardinalities a,b, representation function r=1_A*1_B, and
integer excess E=r−1≥0. Suppose its mass is

\[
e=ab-N=d^2>0,
\]

where d is a positive integer. Assume d divides both unnormalized Walsh
coefficients Â(χ), B̂(χ) for every nonprincipal character χ. There is
no divisibility assumption on the principal coefficients a,b.

Then E is constant on an affine subspace t+H and zero elsewhere, with

\[
E=\frac{d^2}{|H|}\,1_{t+H},\qquad |H|\mid d^2.
\]

After translating one factor to make this support linear, the quotient
fiber-count difference is constant. In particular

\[
N/|H|\mid(a-b),\qquad
N/\gcd(N,d^2)\mid(a-b).
\]

Consequently either a=b or

\[
|a-b|\ge\frac{N}{\gcd(N,d^2)}\ge\frac{N}{d^2}.
\]

## 1. The normalized spectrum has values zero and signed one

Normalize by the excess mass, setting μ=E/e=E/d². This is a
probability measure, not an L² normalization. For nonprincipal χ,

\[
\widehat E(\chi)=\widehat{1_A}(\chi)\widehat{1_B}(\chi)
\]

is divisible by d². Since E is nonnegative, |Ê(χ)|≤ΣE=d². Hence
μ̂(χ) belongs to {−1,0,1}. At the principal character μ̂=1 directly
from the mass identity. This is why principal-coefficient divisibility
is unnecessary.

## 2. A probability measure with this spectrum is uniform on a coset

Let S be the nonempty support of μ, choose t in S, and let H be the
linear span of S+t. For a character χ, the positive weighted average
Σ_x μ(x)χ(x) has absolute value one exactly when χ is constant on S.
This is equivalent to χ being trivial on H. In that case the average
equals χ(t). Otherwise its absolute value is strictly less than one,
so the allowed-value property forces it to be zero.

Thus μ̂(χ)=χ(t) for χ in H's annihilator and is zero elsewhere.
Fourier inversion and character orthogonality give

\[
\mu(x)=\frac1N\sum_{\chi\in H^\perp}\chi(t+x)
      =\frac1{|H|}1_{t+H}(x).
\]

The whole coset is therefore the support, with constant positive
integer excess d²/|H|. It follows that |H| divides d² and |H|≤d².
This proves the affine-flat characterization directly; no idempotent
measure classification theorem is needed.

## 3. Quotient fiber counts force the cardinality divisibility

Replace A by A'=A+t, leaving B fixed. Then r'(x)=r(x+t), so E'
is uniform on H. Translation only changes Walsh coefficient signs,
preserving the nonprincipal d-divisibility hypotheses.

Let Q=G/H, of order M=N/|H|. For every nonprincipal character of Q,
its pullback to G is nonprincipal and trivial on H. Therefore

\[
\widehat{1_{A'}}(\chi)\widehat{1_B}(\chi)=\widehat E'(\chi)=d^2.
\]

Write these two integer coefficients as dU,dV. Their product gives
UV=1, so U=V=1 or U=V=−1. The two coefficients are equal, each
being d or −d.

Define the actual quotient fiber counts α(q)=|A'∩q| and β(q)=|B∩q|.
Their quotient Walsh coefficients coincide at every nonprincipal
character. Their principal difference is a−b. Inversion consequently
gives

\[
\alpha(q)-\beta(q)=\frac{a-b}{M}\quad\text{for every }q\in Q.
\]

The left side is an integer, so M divides a−b. Since |H| divides both
N and d², it divides gcd(N,d²); hence N/gcd(N,d²) divides M and
therefore also a−b. These statements also cover the trivial quotient.

## 4. Application to the both-XOR-zero (20,52) quotient

Suppose A,B cover F₂¹⁰, with |A|=20, |B|=52, and both XOR sums
zero. For every character, the number of negative evaluations on
each set is even: its parity is the character evaluated on that set's
XOR sum. Since 20 and 52 are multiples of four, all their Walsh
coefficients are multiples of four.

The excess mass is 20·52−1024=16=4². Apply the theorem with d=4.
It requires

\[
1024/\gcd(1024,16)=64\mid(20-52)=-32,
\]

which is impossible. Thus the both-XOR-zero branch of this quotient
cover is excluded analytically.

This result does not by itself exclude the other XOR branches of the
(20,52) problem or assert a rank-eleven exact minimum. It is an
Agent53 mathematical contribution within the current team, not an
additional independent persistent review vote. No claim of an
end-to-end Lean formalization is made.

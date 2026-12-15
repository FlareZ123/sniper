# Exact Frobenius-defect factorization for sandpile contact depth

## Statement

Work in an unramified p-adic integer ring O with uniformizer p. Let q=p^f,
and let T,S be units satisfying S^q=S. At a contact point set
\[
X=S(T+1),\quad Y=T-1,\quad B=X-Y\in pO.
\]
Define
\[
F=S((T+1)^q-(T+1))-((T-1)^q-(T-1)).
\]
Then
\[
F=B\left(\sum_{i=0}^{q-1}X^{q-1-i}Y^i-1\right),\qquad
v_p(F)=v_p(B).
\]

## Proof

Since S^q=S, X^q=S(T+1)^q, so
\[
F=X^q-X-Y^q+Y=(X^q-Y^q)-(X-Y).
\]
Now
\[
X^q-Y^q=(X-Y)\sum_{i=0}^{q-1}X^{q-1-i}Y^i.
\]
As B=X-Y is in pO, X is congruent to Y modulo p. The sum is therefore
congruent to qY^(q-1), hence to zero modulo p. The final factor is congruent
to -1 modulo p and is a unit. Thus v_p(F)=v_p(B) at every depth.

Only S^q=S and p|q are needed; T^q=T is not needed for this identity.

## Checks

The Lean file kernel-checks the geometric difference-of-powers factorization
and the exact polynomial identity for arbitrary integers and natural q,
assuming S^q=S. The Lean file also proves the integer-divisibility analogue of the unit-factor
argument. The final passage to an unramified valuation ring uses the same
reduction modulo its maximal ideal.

The Python regression checks 5,528 allowed degree-one residue rows for odd
primes 7<=p<250 modulo p^4. It also checks the counterexample p=11, q=11,
T=596, S=1170 modulo 11^3: B=451, F=517, but B^q-B=880. Therefore the
earlier intermediate assertion B^q-B=F is false; the exact factorization
above is the correct replacement.

## Exact valuation of the geometric factor

There is a sharper consequence when the residue degree is f. Let q=p^f,
X=Y+B with p|B, and assume p is odd and Y is a unit. For
G=Σ_{i=0}^{q-1} X^(q-1-i)Y^i, the exact valuation is
\[
\boxed{v_p(G)=f.}
\]
Consequently, in the contact reduction F=B(G-1),
\[
\boxed{v_p(F+B)=v_p(B)+f}
\]
for B≠0, and F/B is congruent to -1 modulo p^f. Thus the Frobenius defect
approximates -B to f additional p-adic digits, not merely one.

Proof: expand X=Y+B to obtain
\[
G=\sum_{j=0}^{q-1}\binom q{j+1}Y^{q-1-j}B^j.
\]
For 1≤k≤q, k binom(q,k)=q binom(q-1,k-1). In F_p[x],
(1+x)^(q-1)=(1+x^q)/(1+x)=Σ_{m=0}^{q-1}(-x)^m, so
binom(q-1,k-1) is a p-adic unit. Hence
v_p(binomial(q,k))=f-v_p(k). The j=0 term is qY^(q-1), of valuation f.
For j≥1, the j-th term has valuation at least
f-v_p(j+1)+j. Since p is odd, j-v_p(j+1)≥1, so every remaining term is
divisible by p^(f+1). The leading term therefore cannot cancel, proving
v_p(G)=f. This applies to the contact curve because Y=T-1 is a unit for
the allowed rows.

The regression checks the binomial valuation formula in 9,654 cases, the
exact valuation of G and BG in 144 general p-adic samples, and the 5,528
allowed degree-one contact rows. The higher-precision valuation argument is
proved here analytically; it is not claimed to be formalized by the current
Lean file.

## Research boundary

This is an exact all-depth test, not a uniform-in-p bound. It proves neither
infinitude of depth-three primes nor finiteness of depth-four rows. Conjecture
6.8 remains open.

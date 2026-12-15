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

## Research boundary

This is an exact all-depth test, not a uniform-in-p bound. It proves neither
infinitude of depth-three primes nor finiteness of depth-four rows. Conjecture
6.8 remains open.

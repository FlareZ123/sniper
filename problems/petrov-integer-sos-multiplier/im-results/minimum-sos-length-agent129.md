# Shortest integer-polynomial SOS at Petrov's sharp multiplier

**Author:** Agent129, 14 December 2026. **Status:** complete analytic companion; independent persistent review pending. This is a new structural theorem about Agent130's family, not another original-question count. The frozen original proof is `results/proof-agent130.md`, blob `0f25339e560c2d8e411e55994e4b127e6943d7af`.

For an integer m>=2, set

\[
D=m^2-1,\qquad q=X^2-D,\qquad f_m=q^2+X+m,\qquad N=4m-2,\qquad h=3m-2.
\]

The original proof establishes that f_m is strictly positive on the real line and that N is its least positive integer multiplier admitting a sum of squares in Z[X]. Here we determine the least **number of nonzero squares at that multiplier**, and classify all representations at that multiplier. The summand degrees and the number of summands are unrestricted at the start.

## Theorem

Let L(m) be the least r for which N f_m is a sum of r nonzero squares in Z[X]. Then

\[
L(m)=
\begin{cases}
3,&h\text{ is a square};\\
4,&h\text{ is not a square and every prime }p\equiv2\pmod3
       \text{ has even valuation in }h;\\
5,&\text{otherwise}.
\end{cases}
\]

More precisely, every representation, after permuting the summands and changing their signs, has the form

\[
\begin{aligned}
P_1&=tq+X+m,\\
P_2&=-tq+X+m-1,\\
P_3&=-(t+1)q+1,\\
P_j&=a_jq\quad (4\le j\le r),
\end{aligned}
\tag{1}
\]

where t and a_j are integers satisfying

\[
3t^2+2t+1+\sum_{j=4}^r a_j^2=4m-2.
\tag{2}
\]

The first three polynomials in (1) are nonzero. Any zero a_j may be discarded. Conversely, every choice satisfying (2) gives an integer-polynomial SOS of N f_m.

The classification concerns signed permutations of summands, not arbitrary rational orthogonal transformations. No change of the integer lattice is hidden in the equivalence.

## 1. Degree cutoff and coefficient equations

Suppose N f_m=\sum_{i=1}^r P_i^2 with P_i in Z[X]. If the largest summand degree were e>2, the coefficient of X^(2e) would be the positive sum of the squares of the nonzero leading coefficients of the degree-e summands. It could not vanish. Thus every summand has degree at most two.

Write uniquely

\[
P_i=a_iq+v_iX+u_i
\]

and regard A=(a_i), V=(v_i), U=(u_i) as integer vectors. Put S=V\cdot V. Comparing all five coefficients gives

\[
A^2=N,\quad A\cdot V=0,\quad 2A\cdot U=-S,
\quad 2U\cdot V=N,\quad U^2+DS=Nm.
\tag{3}
\]

In particular S is even. It is positive because U\cdot V=N/2>0, so S>=2.

Set Z=U-(m-1)V. Equations (3) give

\[
Z^2=N-2(m-1)S,\qquad 2A\cdot Z=-S.
\tag{4}
\]

The second identity and S>0 show Z is nonzero. Its squared norm is a positive even integer by the first identity, so Z^2>=2. Since N=4m-2 and m>=2, (4) yields

\[
2(m-1)S\le4m-4,
\]

and hence S<=2. Therefore

\[
V^2=Z^2=2,\qquad V\cdot Z=(2m-1)-2(m-1)=1.
\tag{5}
\]

These are forced by the literal five coefficients; they are not added normalization assumptions.

## 2. Complete signed-coordinate normal form

An integer vector of squared norm two has exactly two nonzero coordinates, both equal to plus or minus one. The two supports in (5) intersect in exactly one coordinate: disjoint supports would give dot product zero, while identical two-element supports would give an even dot product. At the shared coordinate the signs agree.

Permute the coordinates so that the shared coordinate is first, the V-only coordinate second and the Z-only coordinate third. Change the signs of coordinates, which changes signs of the original summands, to obtain

\[
V=(1,1,0,0,\ldots),\qquad Z=(1,0,1,0,\ldots).
\]

Now A\cdot V=0 and A\cdot Z=-1 force

\[
A=(t,-t,-1-t,a_4,\ldots,a_r).
\]

Also U=Z+(m-1)V=(m,m-1,1,0,\ldots). This is exactly (1), and A^2=N is exactly (2). In particular three nonzero summands are compulsory. For the converse, direct expansion of (1) gives

\[
\sum_i P_i^2=
\left(3t^2+2t+1+\sum_{j\ge4}a_j^2\right)q^2
+(4m-2)(X+m),
\tag{6}
\]

which proves the assertion when (2) holds.

## 3. Exactly three squares

With no extra coordinates, (2) is equivalent to

\[
(3t+1)^2=4(3m-2)=4h.
\tag{7}
\]

Thus h must be a square. Conversely, if h=s^2, then h=1 modulo three implies 3 does not divide s. Exactly one of the two integers 2s and -2s is 1 modulo three. Choose that integer as 3t+1; this gives an integer t and a three-square representation. The same argument shows the representation is unique up to signed permutation when h is a square.

## 4. At most four squares and the prime-factor criterion

One extra coordinate changes (7) to

\[
x^2+3a^2=4h,\qquad x=3t+1.
\tag{8}
\]

For any solution of the quadratic equation in (8), x is nonzero modulo three, because h=1 modulo three. Replacing x by -x if needed gives x=1 modulo three. Thus the congruence in (8) imposes no extra restriction.

The equation also forces x and a to have the same parity. Put r=(x-a)/2 and s=a. Then

\[
h=r^2+rs+s^2.
\tag{9}
\]

Conversely (9) gives (8) with x=2r+s and a=s. Thus at most four squares are possible precisely when h is a norm in the Eisenstein integer ring.

For completeness, the needed norm criterion is as follows:

> A positive integer h is of the form r^2+rs+s^2 if and only if every rational prime p=2 modulo three has even valuation in h.

Here is an elementary justification. Use Z[omega], omega^2+omega+1=0, with norm N(a+b omega)=a^2-ab+b^2. Rounding both rational coefficients of a complex quotient to nearest integers leaves errors alpha,beta of absolute value at most one half, so alpha^2-alpha beta+beta^2<=3/4<1. Hence this ring is Euclidean for its norm and therefore has unique factorization.

If p=2 modulo three divides a^2-ab+b^2, then p divides both a and b. Indeed, otherwise a nontrivial root of unity of order three would exist in the multiplicative group of the field with p elements; for p=2 the same conclusion is checked directly. Repeated division shows that its valuation in a norm is even. The prime 3 is the norm of 1-omega. If p=1 modulo three, the field with p elements has a nontrivial cube root of unity, so X^2+X+1 splits modulo p. Consequently p is not prime in Z[omega]; unique factorization of p and its norm p^2 gives an element of norm p. Multiplying these elements, the appropriate powers of 1-omega and ordinary integer powers of the inert primes constructs every allowed h. Replacing b by -s identifies the two norm conventions.

Combining this criterion with Section3 proves the first two alternatives in the theorem.

## 5. Five squares always suffice

Two extra coordinates require

\[
(3t+1)^2+3a^2+3b^2=4h.
\tag{10}
\]

We use the classical ternary representation theorem of Dickson: the nonnegative integers not represented by x^2+3y^2+3z^2 are exactly

\[
9^k(3l+2),\qquad k,l\ge0.
\]

A precise accessible statement is Ge and Sun, *On some universal sums of generalized polygonal numbers*, Colloquium Mathematicum145 (2016),149–156, equation(2.5), printed page152, which explicitly attributes the theorem to Dickson, TheoremIV. [Primary paper](https://www.impan.pl/shop/en/publication/transaction/download/product/91596). The original reference is L.E.Dickson, *Integers represented by positive ternary quadratic forms*, Bull.Amer.Math.Soc.33 (1927), [DOI10.1090/S0002-9904-1927-04312-9](https://doi.org/10.1090/S0002-9904-1927-04312-9). We directly inspected the Ge–Sun statement; we do not claim to have retrieved Dickson's original text.

Now 4h is 1 modulo three, so it is outside the excluded set. Choose x,a,b with x^2+3a^2+3b^2=4h. Again x is nonzero modulo three; choose its sign so x=1 modulo three and set t=(x-1)/3. This proves (10), and then (1) gives five squares. If the preceding alternatives fail, neither three nor four squares are possible, so the minimum is exactly five.

This use of a classical theorem is an explicit mathematical dependency. The Lean companion below does not formalize Dickson's theorem or silently assume it as an axiom.

## 6. Examples, infinite families and number of shortest representations

For m=2, h=4 and t=1 give three squares. For m=3, h=7 and (t,a)=(0,3) give four squares. For m=4, h=10 and (t,a,b)=(0,2,3) give five squares. Here q must be evaluated using the stated m in each case.

Each alternative occurs infinitely often:

- For any positive integer s not divisible by three, m=(s^2+2)/3 gives h=s^2 and three squares, omitting m=1 if it occurs.
- For any positive integer v not divisible by three, m=(7v^2+2)/3 gives h=7v^2, a nonsquare Eisenstein norm, and four squares. One may use x=plus or minus5v and a=v, choosing x=1 modulo three.
- Every m divisible by four has h=3m-2=2 modulo four. Thus the prime2 has odd valuation, and five squares are necessary. In the explicit infinite subfamily m=u^2+3 with u odd, take t=0,a=2u,b=3. Then a^2+b^2=4m-3, so all five displayed polynomials are explicit without a search.

There is also an exact count in the four-square case. If h is a nonsquare Eisenstein norm, the number of minimum representations modulo signed permutation of summands is

\[
\frac32\prod_{p\equiv1\pmod3}\bigl(v_p(h)+1\bigr).
\tag{11}
\]

Indeed h is not divisible by three. Unique factorization gives exactly6 times the product in (11) ordered Eisenstein representations of h: the six units supply the factor6, each split prime power can be distributed between its two conjugate factors in e+1 ways, and an inert prime has a forced half-exponent. These representations correspond bijectively to (x,a) satisfying x^2+3a^2=4h. Since h is nonsquare, a is nonzero; also x is nonzero modulo three. Quotienting by independent sign choices of x and a divides the count by four. Exactly one sign of x yields x=1 modulo three. The normal form's shared, V-only and Z-only coordinates are intrinsically distinguished, so there is no further equivalence between distinct normalized values t and |a|. This proves (11). The product is even because a nonsquare allowed h has some split prime of odd exponent.

## 7. Exact checks and formalization scope

[MinimumSosLength129.lean](../sims/MinimumSosLength129.lean) uses Std and literal integer coefficient triples. For every finite list of quadratic triples whose **five actual coefficients** agree with those of (4m-2)f_m, it proves that the sum of squared linear coefficients is exactly two. This stronger arithmetic lemma includes m=1. It also checks the literal coefficient interpretation, all five coefficients of the target, the universal norm identities, all five coefficients of the normalized construction, and the five-square polynomial identity. The two changes of quadratic-form variables are also formalized.

The exact finite-list formulation passed [strict replay49339846509](https://github.com/FlareZ123/sniper/actions/runs/49339846509), against source commit `5f44b136f4e4a51b9824061febcf3891a74d48dd`, blob `902a1e690b2adeb42dc0c029f12a26fb4793630a`. All ten expanded expected statements matched. Compilation, kernel replay and named axiom audit passed; the audit found no dependencies outside the standard foundational allowlist. The coefficient rigidity statement uses actual coefficient equality in its hypothesis, with unrestricted finite list length.

The degree cutoff, signed-coordinate support normalization, Eisenstein factorization and Dickson representation theorem in this manuscript remain analytic. The formal file neither assumes these conclusions nor presents the whole shortest-length classification as kernel checked. The coefficient rigidity it proves is a genuine necessary consequence of an actual polynomial coefficient equality, not merely an isolated identity under fabricated moment hypotheses.

[minimum_sos_length129.py](../sims/minimum_sos_length129.py) is a standard-library constructor and checker. It searches the bounded normal-form parameter range using exact integers, checks the criterion independently by factorization, reconstructs all five literal polynomial coefficients, and checks focused examples plus the explicit large five-square family. Its finite checks are diagnostics; Sections1–5 prove the all-parameter theorem.

## 8. Scope relative to the source question

The original uniform integer-multiplier question has one result record. This companion classifies the number of integer-polynomial squares at a **specified least integer multiplier** for a particular family. It is distinct from the source's ancillary question about the universal number of rational-polynomial squares. Pourchet's classical theorem supplies the sharp bound five for that rational problem; neither that theorem nor this companion creates an additional original-question count here.

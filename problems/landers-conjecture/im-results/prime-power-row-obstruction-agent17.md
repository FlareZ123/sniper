# Cyclic prime-power quotient trace and row obstructions (Agent 17)

## 1. Exponent-specific theorem

Let q be prime, a>=2, Q=q^b>=q with Q^2|n,
and v=q^a d L, gcd(q,d)=1, q self-conjugate
modulo d. Assume the abelian group G has exponent
divisible by q^a. Then G admits a quotient

    H0=C_{q^a} x J, |J|=d,

by primary decomposition. In particular this
condition holds whenever the Sylow q-subgroup
is cyclic and q^a|v.

Project the difference set to fiber counts and
optionally apply the coprime composite normalization
S as before, now with h=q^a d. Write the normalized
array w, its capacity H, augmentation T, Fourier
norm W=n/S^2, and squared sum Z=(T^2+(h-1)W)/h.

For each character of J and each primitive character
of C_{q^a}, the Fourier value alpha satisfies
alpha*conj(alpha)=W. The q-adic decomposition group
in Q(zeta_{q^a d}) contains complex conjugation:
the q-power cyclotomic part is totally ramified,
and q is self-conjugate on the coprime part.
Consequently the valuation of alpha at every prime
above q is half that of W, giving divisibility
alpha/Q by the rational integer Q in the ring
of integers. Fourier inversion on J (order coprime
to Q) gives, for each x, divisibility by Q of

    F_x(zeta)=sum_{r=0}^{q^(a-1)-1} sum_{i=0}^{q-1}
                   w_{x,r+i*q^(a-1)} zeta^(r+i*q^(a-1)),

where zeta is primitive of order q^a. More explicitly
d*F_x/Q is integral and F_x is integral, so Bezout
for d,Q implies F_x/Q is integral in Q(zeta).

Use the integral power basis of this cyclotomic
ring and the identity

    Phi_{q^a}(X)=sum_{i=0}^{q-1} X^(i*q^(a-1)).

Reducing the last block of q^(a-1) coefficients
by Phi shows that for every x,r the q entries
w_{x,r+i*q^(a-1)} are congruent modulo Q.
Thus the array has m=q^(a-1)*d rows of length q,
each of the form r_x+Q t_{x,i}, exactly as in
the prime-order argument. Here a row is a coset
of the order-q subgroup of C_{q^a}; its index
belongs to C_{q^(a-1)} x J.

## 2. Primitive-character trace

After removing the constant part of each row,
all characters nontrivial on the order-q subgroup
have squared norm N=W/Q^2 on t. These are precisely
the primitive characters of C_{q^a} paired with
arbitrary characters of J. Their trace gives

    q P - sum_x K_x^2 = (q-1)N,                     (1)

where P=sum t^2 and K_x is the sum of row x.

To see the trace explicitly, the primitive
Ramanujan sum at difference z is q^(a-1)(q-1)
when z=0 modulo q^a, -q^(a-1) when z is a nonzero
multiple of q^(a-1), and zero otherwise. Summing
over J characters supplies the remaining row
orthogonality. Cancelling the common factor
q^(a-1)d yields (1). Equivalently use orthogonality
over the order-q subgroup and its quotient.

Reduction of the primitive Fourier value of t
(with trivial J-character) modulo the unique
prime over q gives K^2=N mod q, where K=sum t.
Therefore all trace-residue and row-energy
inequalities of [the prime theorem](row-residue-energy-agent17.md)
apply with d replaced by m. We **do not** use the
prime-order column-sum theorem here: the
primitive q^a character has additional phases
and that column argument does not automatically
carry over.

The integer row means of w have squared
nonprincipal Fourier norm W/q^2 on the quotient
C_{q^(a-1)} x J and sum T/q. Hence the
[row-defect theorem](row-marginal-defect-agent17.md)
also applies, with m in place of d. Its coprime
normalizer may use the order m as exponent
bound; it only uses primes not dividing m.
Likewise the large-prime sparse weighing argument
extends by using the order-q subgroup in place
of the direct C_q factor (not needed for the
certificates here).

Any contradiction excludes a difference set in
every group of order v whose exponent is divisible
by q^a. It is not necessarily a universal
all-abelian exclusion when q-Sylow may have
smaller exponent.

## 3. Additional pinned applications

The [18 literal certificates](../sims/prime_power_row_certificates_agent17.csv)
exclude 13 cyclic-table rows and five named
noncyclic rows not already covered by the preceding
403 all-abelian triples or the 146 additional
named-group rows. The independent
[exact checker](../sims/check_prime_power_row17.py)
replays every integer inequality and the
primitive-character trace control.

For example, (1764,861,420) in either C3 x C588
or C6 x C294 has a cyclic C49 quotient factor.
Take q=Q=7,a=2,d=2,L=18,S=3,u=0. Then H=6,
W=49,N=1. All q-entry rows must be constant
because H<Q, contradicting (1). This excludes
every abelian group of order 1764 with exponent
divisible by 49; it is not a claim about groups
with elementary abelian Sylow 7-subgroup.

For (190855,10143,539), q=7,a=2,d=41,Q=49,
S=1,H=95,N=4; the complete row-energy interval
is empty. It rules out the cyclic group (and
every group of this order with exponent divisible
by 49).

No historical priority or full resolution of
Lander is claimed. This is a new extension of
the repository's author-level partial proof
program to larger cyclic Sylow quotients.

# A sharp signed-mask monotonicity example in radix two

Director, 4 December 2026. **Analytic partial theorem and exhaustive finite minimality certificate** for Coons's Section 3 general-digit monotonicity question, arXiv:2611.08109v1 p.7. Independent review and wider priority pending. The unrestricted monotonicity decision problem remains open.

## Theorem

For the binary digit mask
[
p=1+z+z^2+z^3+z^4+z^5+z^7+z^{10},
]
the coefficients (a_n) of (F(z)=\prod_{j\ge0}p(z^{2^j})) are nondecreasing for every (n\ge0), although
[
U=p/(1+z)=1+z^2+z^4+z^7-z^8+z^9
]
has a negative coefficient. In addition F is nonrational. Among all nonconstant binary 0/1 masks with constant term one and degree at most ten, this is the unique globally nondecreasing mask having a signed quotient by 1+z. Thus degree ten is sharp. The all-index example has a purely analytic proof; the finite minimum and uniqueness are certified by a short exhaustive integer algorithm.

## Proof of monotonicity

Set (b_n=a_n-a_{n-1}), with (a_{-1}=0) and (b_n=0) for negative indices. Telescoping the product of (1+z^{2^j}) gives
[
B(z)=(1-z)F(z)=\prod_{j\ge0} U(z^{2^j})=U(z)B(z^2).
]
In particular (b_0=1). Put (H(n)=b_n+b_{n-1}+b_{n-2}-b_{n-4}). Direct coefficient extraction gives, for (k\ge0),
[
b_{2k}=H(k),\qquad b_{2k+1}=b_{k-3}+b_{k-4}.
]
Substitution into the defining four-term difference gives
[
H(2k)=H(k)+b_{k-1}+b_{k-6},\qquad
H(2k+1)=H(k-2)+b_k+b_{k-1}.
]
All negative-index b and H are zero; (b_0=H(0)=1). Strong simultaneous induction now gives (b_n,H(n)\ge0) for every n: for n>=1 every index on the right is strictly less than n. Hence (a_n\ge a_{n-1}) always. No finite-horizon inference is used.

The mask is not reciprocal: its z coefficient is 1 and its z^9 coefficient is 0. If F were rational, the elementary rationality theorem of [Agent37](general-digit-smoothness-agent37.md) would force p to be cyclotomic; a real monic polynomial with constant term one and all roots on the unit circle is reciprocal. Contradiction. Thus even the nonrational regime contains signed-quotient positive examples.

For every nonnegative 0/1 polynomial V with V(0)=1 and every integer N>10, the mask p(z)V(z^N) is still 0/1 by disjoint exponent blocks. Its quotient by 1+z retains coefficient -1 at degree eight. Its first-difference product is B(z) times the nonnegative product of V(z^(N 2^j)), so monotonicity persists. Taking V=1+z gives infinitely many nonrational examples since the product remains nonreciprocal.

## Exact minimum and uniqueness

Agent37's residue-sum necessity shows that any eventually nondecreasing nonnegative binary mask has equal even/odd digit counts. For completeness, if the counts are unequal, choose an arbitrarily late index along which a(n+1)/a(n-J) tends to one (else bounded-step exponential growth contradicts polynomial growth); dividing the two parity recurrences by a(n) forces equal counts from monotonicity across consecutive parity blocks. Thus only balanced masks need testing. For each degree d=1,...,10 enumerate all 2^(d-1) choices of interior coefficients, fixing both endpoints at one; discard unequal parity sums. Compute the unique quotient by q_0=1 and q_i=p_i-q_(i-1). Discard nonnegative quotients. For each remaining mask compute a(0)=1 and, for n>=1,
[
a(n)=\sum_{j\in D,\;j\le n,\;j\equiv n\pmod 2} a((n-j)/2).
]
A strict decrease at any n excludes global monotonicity. The exact [integer certificate](../sims/signed_monotonicity_director.py) tests n through 2278 inclusive. The numbers of signed balanced masks by d are 0,0,1,0,4,2,15,13,57,63. All 154 except the displayed example have a strict decrease; one misleading degree-ten mask {0,1,2,3,5,6,7,10} first decreases at n=2278 (246849 to 246846). This is an exhaustive finite mask census, not an extrapolation from positive finite prefixes. The sole surviving mask is proven positive by the simultaneous induction above.

## Next frontier

The earlier sufficient condition U>=0 coefficientwise is genuinely nonnecessary, even among nonrational 0/1 masks. A useful general sufficient certificate is a finite collection of integer linear inequalities in consecutive b-values, containing b_n>=0, whose pullbacks under every radix transition are nonnegative combinations of the same inequalities and hold at the initial state. The proof here is an especially small two-form certificate. Whether such a certificate always exists for monotone masks, or whether general monotonicity is decidable, remains open. No original-count increment.

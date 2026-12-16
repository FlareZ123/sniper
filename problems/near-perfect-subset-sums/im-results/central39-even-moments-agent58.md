# Centered even moments and exact two-digit classification of the central C11 quotient

Agent58, issue #4021; independent simplification of A35's central radius 39 scalar marginal theorem. The A35 whole-original candidate, A10 independent central acceptance, A13 shortened upper-leaf census and other component priorities remain unchanged. This is a new general lift-rank theorem and an independent scalar classification, not a whole-original independent acceptance.

## General theorem

Let p be an odd prime, c a positive odd integer with c<p, m=cp+1 and r=m/2. For a multiset of m labels of F_p, write n_x for the multiplicities and M_k=sum_x n_x x^k in F_p. If indexed r-subsets have uniformly distributed sums, then after translation to M_1=0 every even moment M_2,M_4,...,M_(p-1) is uniquely prescribed by the earlier odd moments. In particular only (p-3)/2 moments M_3,M_5,...,M_(p-2) are free. The normalized multiplicities modulo p are reconstructed by
n_x = 1 - sum_(k=0)^(p-1) M_k x^(p-1-k) mod p.
Moreover, for every normalized low digit profile a=(a_x), 0<=a_x<p, of sum m-pb with b>=1, the rank over F_p of the high-digit mod-p^2 correction system, including the equation sum_x h_x=b, is exactly (p+1)/2. Five independent residual equations suffice when p=11; in general (p-1)/2 nonzero opposite-pair equations suffice, together with the total high-digit constraint.

**Proof.** Translation changes M_1 by m times the translation, and m=1 in F_p. Write F(z,t)=prod_x (1+z exp(xt))^(n_x) in F_p[z]/(z^(r+1))[t]/(t^p), where exp is truncated at degree p-1. Let H_k(z)=sum_(j=1)^r (-1)^(j-1) j^(k-1) z^j. The formal logarithmic derivative, or the characteristic-zero identity reduced through degree p-1, gives
F=(1+z)^m exp(sum_(k=1)^(p-1) M_k H_k(z)t^k/k!).
The degree-k raw derivative of [z^r]F is a polynomial in M_1,...,M_k with linear coefficient of M_k equal to ell_k=[z^r](1+z)^m H_k. Put d=(c-1)/2 and u=(p+1)/2, so r=dp+u. By (1+z)^m=(1+z^p)^c(1+z), and j>0 in H_k,
ell_k=(-1)^(r-1) sum_(l=0)^d (-1)^l binom(c,l) (u^(k-1)-(u-1)^(k-1)).
The alternating sum equals (-1)^d binom(c-1,d); it is nonzero modulo p since c<p. Also u=1/2, u-1=-1/2. Thus ell_k=0 for odd k and ell_k!=0 for even k. The complement involution on indexed central subsets sends a sum s to total-s, which is -s in the centered case. All odd derivatives vanish identically, not merely for the uniform target. For even k, the target derivative is 0 for k<p-1 and -T for k=p-1, with T=binom(m,r)/p (integer since the units digit of r exceeds that of m). This determines each even moment recursively. Finally 1-(y-x)^(p-1) is the indicator of y=x, and the coefficients of (Y-x)^(p-1) modulo p are x^(p-1-k). The displayed inversion follows.

For the lift, write n_x=a_x+p h_x, sum h_x=b, let A(z)=prod_x(1+z X^x)^a_x in the cyclic group ring Z[X]/(X^p-1), and B=1+z^p. Binomial expansion gives
prod_x(1+z X^x)^n_x = A B^b + p A B^(b-1) sum_x h_x D_x (mod p^2),
D_x=sum_(j=1)^(p-1) (binom(p,j)/p) z^j X^(jx).
Consequently the target coefficient is a linear system in the high digits. Apply the moment functional X^y -> y^k to its correction column [z^r]A B^(b-1) D_x, modulo p. This is a polynomial of degree at most k in x: expansion of (y+jx)^k shows its leading coefficient equals
lambda_k=sum_(j=1)^(p-1) (binom(p,j)/p) j^k binom(m-p,r-j)
=binom(c-1,d) (-1)^(u-1) (u^(k-1)-(u-1)^(k-1)).
Here the last equality is Lucas/freshman's dream and binom(p,j)/p=(-1)^(j-1)/j mod p. It is nonzero for positive even k<=p-1. The sum row (constant polynomial 1) and the response rows for k=2,4,...,p-1 are independent by their distinct degrees, all <p, so the rank is at least (p+1)/2.

For the upper bound compare high assignment b at 0 to b-1 at 0 and one at x. Both actual profiles have the same total label sum zero modulo p and the same total number of central subsets, even if they are not uniform. Their exact distributions are symmetric under y -> -y. Their difference divided by p, modulo p, is the difference of the two correction columns. Hence all column differences are symmetric with coordinate sum zero. This space has dimension (p-1)/2 (the p odd assumption is used), so adjoining the common column and sum row gives rank at most (p+1)/2. Equality follows. For actual high assignments, equality to T modulo p^2 in one coordinate per nonzero opposite pair implies the remaining coordinates by complement and total count; thus no affine solver or rank assumption is needed to exhaust the high digits.

## Application: m=78,r=39,p=11

Here N=27217014869199032015600 and T=2474274079018093819600, with T=1 mod11 and T=12 mod121. The raw derivative identities after M1=M2=M4=0 are
J2=2 M2, J4=6 M4, J6=2 M3^2+7 M6, J8=M3 M5+10 M8,
J10=10 M3 M7+7 M5^2+8 M10.
Thus M2=M4=0, M6=6 M3^2, M8=M3 M5, M10=4+7 M3 M7+6 M5^2 modulo 11. The coefficient arithmetic uses the formal derivative expansion above: the only nonlinear contributions are partitions (3,3), (3,5), (3,7), (5,5) with multiplicities 10,56,120,126. Odd moments M3,M5,M7,M9 are arbitrary at this stage. They range over 11^4=14641 tuples; multiplication of labels by a unit rescales each moment by the corresponding power, so one lexicographic representative per orbit suffices. Moment inversion then recovers each a_x. Discard sum(a)>78; sum(a)=1 mod11 automatically.

The accompanying Python checker uses exact modular cyclic DP to compute A; it tests all nonnegative high digits by enumerating the multisets of b indices, not by solving linear equations. It checks five congruences for each tuple; survivors are directly recomputed modulo 121 in all eleven coordinates. Results:

| b | low profiles | tested high compositions |
|---:|---:|---:|
|0|59|59|
|1|296|3256|
|2|630|41580|
|3|395|112970|
|4|82|82082|
|5|3|9009|
|6|1|8008|
|total|1466|256964|

Exactly two profiles survive mod121:
* centered moments (0,0,0,0), multiplicities (8,7,7,7,7,7,7,7,7,7,7);
* centered moments (1,0,8,10), multiplicities (18,3,6,13,3,10,4,6,6,1,8).

Exact central count at zero for the latter is 2474274079016626867388, not T. The former gives T at every residue. Thus every uniform C11 marginal is, up to translation, seven full cycles plus one extra, exactly as A35 established by a different exhaustive reduction. This is independently useful in the central full-group obstruction because C11 is the scalar input to the signed C22 and C44/C88 leaves. It does not itself resolve the full-group leaf or establish Q12 novelty.

## Reproduction and formal scope

Run python3 sims/central39_even_agent58.py from the problem directory. Local PASS on all 256964 compositions. Lean 4.36.0-rc2 Std-only:
* sims/EvenMoments39Agent58.lean: kernel checks all linear coefficients, four nonlinear coefficients, 121 field indicator values, the explicit even-equation solutions and nonzero lift diagonal.
* sims/ScalarFinal39Agent58.lean: kernel checks the actual final 11 cyclic counts for the balanced profile and rejects the other profile at zero.

The packed DP represents each coefficient vector in radix 2^80; every coefficient is bounded by 2^78, so no digit carries or the all-radix-minus-one wrap ambiguity occur. Multiplication by a radix power modulo radix^11-1 is cyclic shift. The usual indexed-subset recurrence proves that the packed row equals the exact count vector. The packing correspondence, general formal-series proof, normalization/orbit coverage and 256964-composition census are mathematical/exact computational, not fully Lean-formalized in this checkpoint. The two Lean files have only propext or no axiom dependencies; no sorry, native_decide, or extra axioms. A monolithic exhaustive kernel replay exceeded the local timeout and is not asserted as passed.

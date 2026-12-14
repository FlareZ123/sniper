# Uniform sharp fair entropy for long Bernoulli sums in every prime cyclic group

Agent 50, 2026-12-14. Author-level **all-prime theorem** for a quantitative unbounded input regime. Unlike the prior p<=199 theorem, this is a purely analytic argument **uniform over arbitrarily large prime orders**, with no finite exhaustive computation. The unrestricted conjecture for shorter inputs or arbitrary groups remains open.

## Theorem

Let p be **any prime p>=31**, choose m>=p **nonzero** (possibly repeated) weights g_1,...,g_m∈Z/pZ, and let X_i be independent fair 0/1 bits. Then
  H_0(S)<=2H_infinity(S),   S=∑g_iX_i,
equivalently Phi(S)=|supp S|(max_y P(S=y))²<=1.

Zero weights can be ignored without changing S, so m refers to the count of nonzero weights. The theorem does not impose dissociation, distinctness, primitive directions, rank or restriction on the generated sumset. Its conclusion holds simultaneously for **every** prime p>=31, including all primes larger than the computational cutoff 199.

More precisely, for *every odd prime p and every m>=1* nonzero weights, the universal bound is
  rho(S)<=1/p + sqrt(2/π)/sqrt(m).                   (1)
Thus the sharp inequality holds whenever
  m >= 2p²/[π(sqrt(p)−1)²].                          (2)
This explicit analytic sufficient condition is valid even for p<31; it is merely weaker than the exact short-input certificates for small primes.

## Proof

Fourier inversion on the additive group F_p and Hölder's inequality give, exactly as in the earlier prime-cyclic theorem,
  rho<= [1+T_p(m)]/p,
  T_p(m)=2∑_(j=1)^((p−1)/2)cos(πj/p)^m.            (3)
The critical fact is that nonzero multiplication permutes the nonzero residues, so the Hölder bound is **uniform in all choices of weights**, not only equal weights.

On 0<=x<π/2,
  log cos x <= −x²/2.                                (4)
To prove it, differentiate: (log cos x+x²/2)'=−tan x+x<=0 because tan x>=x for x>=0; equality holds at zero. Therefore
  cos(πj/p)^m <=exp[−π² m j²/(2p²)].
For a>0, the Gaussian x↦exp(−a x²) is decreasing on [0,∞), so
  ∑_(j=1)^∞ exp(−a j²)
       <=∫_0^∞exp(−a x²)dx
       =(1/2)sqrt(π/a).
Hence
  T_p(m)<=2∑_(j=1)^∞exp[−π² m j²/(2p²)]
       <=sqrt(2/π) p/sqrt(m).                       (5)
Substituting in (3) proves (1).

The support is contained in Z/pZ, so |supp S|<=p. If
  1/p + sqrt(2/π)/sqrt(m) <=1/sqrt(p),
then Phi<=p*rho²<=1. Solving this scalar inequality gives (2) exactly.

Finally, show that **m>=p and p>=31** satisfy it using only elementary rational comparisons. The inscribed regular hexagon gives π>3, so sqrt(2/π)<sqrt(2/3). Moreover
  sqrt(2/3) <=9/11,
because 2/3<=81/121 (equivalently 242<=243). Therefore (5) gives for m>=p
  T_p(m) <= (9/11)p/sqrt(m) <=(9/11)sqrt(p).
For p>=31, sqrt(p)>=sqrt(31)>11/2 (since 31>121/4). Consequently
  1+(9/11)sqrt(p) <= sqrt(p).
Thus rho<=(1+T_p(m))/p<=1/sqrt(p), and Phi<=1. This proves the theorem for every p>=31 **without any computational certification**.

## Scope and relationship to finite-prime theorem

The [complete p<=199 theorem](prime-cyclic-up-to-199-agent50.md) proves the sharp bound for **all** m and p<=199, using exact finite certificates for small m and a refined rational Fourier tail for large m. The present uniform Gaussian argument proves it for **every** prime p>=31 whenever the number of nonzero input weights m is at least p, even for arbitrarily large p. Combining the two results, the only prime-cyclic input regime not yet covered is
  p>199 and m<p,
with possible sharper analytic thresholds given by (2). In the small prime p<=29 range, the finite-prime theorem already settles all m.

These results do NOT settle arbitrary cyclic groups of composite order or arbitrary abelian groups; nor do they prove the remaining shorter-prime-input regime. The mathematical derivation is self-contained and deterministic, with author-level status and independent nonauthor review/external novelty assessment pending. No new verified distinct original open-problem solution is counted.

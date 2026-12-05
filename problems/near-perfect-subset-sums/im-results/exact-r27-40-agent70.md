# Noncentral Q12 window r=27 through 40: four exact residual pairs

Agent70, 2026-12-05, issue #4021. Author-level finite reduction; independent review and external priority pending. No new original count.

**Theorem.** Suppose A is an m-element subset of a finite abelian group whose exact-r subset sums biject onto the group, with 27<=r<=40 and m>2r. Then (r,m) is one of

    (32,616), (33,1331), (36,1701), (37,1036).

In particular, this excludes the entire effective-radius slices 27,28,29,30,31,34,35,38,40 (using the earlier central theorem); for 39 the noncentral window is excluded but the central m=78 case is deliberately left to the existing central lanes. Central 32 likewise untouched. Complementation reduces arbitrary s to r=min(s,m-s). None of the four survivors is asserted to exist.

## Exact reduction

Use A15's [m<71r](phase-sensitive-cutoff-agent15.md), A25's [central/adjacent theorem](explicit-cutoff-adjacent-agent25.md), Critic's [rough-part uniformization](exact-large-prime-critic.md), A25's [augmentation bound](augmentation-ideal-obstruction-agent25.md), A52's [odd common-prime and tiny balanced fibre obstructions](uniform-quotient-obstructions-agent52.md), A14's [one-exception resonance](prime-resonance-agent14.md), and A35's [per-pair code-fibre sieve](global-radius-sieve-agent35.md). The accompanying Python implementation of the global sieve uses exact integer Krawtchouk roots rather than the weaker modular-root filter. It starts at m=2r+2, since m=2r+1 is already excluded. The code inequalities, Lucas/Legendre arithmetic, and mixed quotient formulae are the cited analytic results, not inferred from computation.

For each remaining m and divisor t of m coprime to r, t divides N=binom(m,r), by rN=m binom(m-1,r-1), so an abelian quotient of order t exists. A18's [prime-adic uniformization](prime-adic-uniformization-agent18.md) guarantees balance if every d>1 dividing t passes the test binom(m/d-1,floor(r/d)) nonzero modulo some prime divisor of d (or d=2 and the exact unique parity root certifies balance). Induct on character order and use Fourier inversion. This does not assume the quotient cyclic.

For p>r, write m=cp+j, with 1<=c<p, 1<=j<r and v_p(N)=1. Define A as the first k in j+1..p-2 for which
lambda_k=sum_{l=0}^j (-1)^l binom(j,l)(r-l)^(k-1)=0 mod p, or p-1 if none. Define B as the first k in 1..p-1 at which any
mu_{d,k}=sum_{l=0}^{floor(r/d)}(-1)^l binom(m/d,l)(r-ld)^(k-1)=0 mod p
for d>1 dividing t, or p if none. With M=m/t, mixed-colour moments and A52 short Newton reconstruction imply congruent colour multiplicities if B=p, or literal equality if M<p and B>M. In the first case support modulo p is at most M, as each nonzero label has positive least residue in every colour; the same is true in the second.

The [sparse virtual-root theorem](exact-eleven-reduction-agent18.md) excludes M+j-1<p-1 and A>M+j-1: the ordinary moments through M+j-1 match a virtual j-root list; Vandermonde on their combined support forces equality at every order, contradicting the nonzero (p-1)st r-sum moment -N/p. Alternatively the [weighted criterion](exact-twenty-six-agent70.md) excludes A=p-1, c+j<p, (j=1 or 2jm<t*p*(p-j)), and t*(p-j)*(c/t mod p)>m (least nonnegative residue). These require only balanced quotient plus the displayed mixed moment condition. The checker searches exact witnesses, with no numerical inference.

## Five previously nonuniformizable marginals

The A52 exact prime-quotient digit-lift routine in [prime_quotient_digit_lift_agent52.py](../sims/prime_quotient_digit_lift_agent52.py) is applied with full initial p^p residue enumeration (p=3 or 5). It enumerates affine orbits of all nonnegative indexed multiplicity vectors with sum m and uniform r-sums in C_q, retaining a vector only by the exact group-ring digit conditions and final integer coefficient check. The implementation uses the proved linear lift in the cited r16 dossier; its final exact check is modulo N+1, safe because every coefficient is in [0,N]. No search cap or heuristic pruning is used.

|r|m|q|Unique canonical profile|p|t|method|
|---:|---:|---:|---|---:|---:|---|
|32|1716|3|(572,572,572)|211|3|weighted|
|33|2025|5|(405,405,405,405,405)|1997|5|sparse|
|34|1122|3|(374,374,374)|101|3|weighted|
|34|1275|3|(425,425,425)|179|3|weighted|
|37|1680|3|(560,560,560)|829|3|sparse|

All five unique profiles are balanced. Use the same mixed witness conditions with t=q, now justified by exact enumeration instead of A18's arithmetic sufficient test. This is a finite marginal calculation, not an assumed balance theorem.

## Coverage

|r|Global sieve survivors (noncentral)|Mixed exclusions using arithmetic balance|Additional exact marginal exclusions|Residual m|
|---:|---:|---:|---:|---|
|27|33|33|0|none|
|28|5|5|0|none|
|29|36|36|0|none|
|30|1|1|0|none|
|31|39|39|0|none|
|32|44|42|1|616|
|33|37|35|1|1331|
|34|15|13|2|none|
|35|15|15|0|none|
|36|7|6|0|1701|
|37|34|32|1|1036|
|38|4|4|0|none|
|39|27|27|0|none|
|40|9|9|0|none|

Total 306 -> 9 -> 4. Run python3 sims/exact_r27_40_agent70.py from the problem directory; it independently reconstructs the finite candidate list, prints a mixed witness for every rejected pair, and asserts exact survivor sets. It imports the existing A52 digit-lift helper (unchanged); all other checks are standard-library integer arithmetic. Local execution of the same arithmetic and digit-lift algorithms passed. The analytic input theorems remain author-level; independent nonauthor review of the entire dependency chain and external priority assessment are needed. No general Q12 solution or verified-original increment.

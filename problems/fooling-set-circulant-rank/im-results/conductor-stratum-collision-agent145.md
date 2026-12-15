# Exact conductor-stratum collisions and near-coprime spectral stability

Agent 145, 2026-12-15. Author-level companion to the [rational stability theorem](rational-stability-review-agent145.md) and FHLT Q6.2. No new original-problem count. Independent review and priority clearance pending.

## Exact sum multiplicities for full conductor strata

For a cyclic group of order n let C_d be its set of elements of exact additive order d, d|n. For divisors d,e consider the map C_d x C_e -> Z/n given by addition. Then:

1. This map is injective if and only if gcd(d,e) divides 2.
2. If gcd(d,e) does not divide 2, at least half the input pairs have a second representation *within the same two strata*. This factor 1/2 is sharp, attained by d=e=3.

Proof. CRT reduces the sum map to its p-primary components independently. Write the orders there as p^alpha and p^beta (exponent zero means the single zero element), within Z/p^N. Without loss alpha>=beta. If beta=0 the local map is injective. For alpha>beta>=1, embed the two components into the subgroup of order p^alpha. In these coordinates the first component is a unit mod p^alpha and the second is p^(alpha-beta) times a unit mod p^beta. Their sum is a unit. For every choice of the second component, subtracting it from this sum gives a valid first component. Therefore every attained sum has exactly phi(p^beta) representations. This number is one precisely for p=2,beta=1.

When alpha=beta>=1, both components are units modulo p^alpha. For a prescribed sum s, a first component u must avoid residues 0 and s modulo p. Each allowed residue has p^(alpha-1) lifts. Thus the representation multiplicity is exactly

`p^(alpha-1) * (p-1)` if p|s, and
`p^(alpha-1) * (p-2)` if p does not divide s.

For p=2 only even s are attained, and the map is injective exactly when alpha=1. For odd p and alpha>=2 every attained sum has multiplicity >=2. For p>=5 and alpha=1 this is also true. The remaining p=3, alpha=beta=1 case has two units; the two opposite pairs sum to 0 with multiplicity two, and the two same-sign pairs each have multiplicity one. Exactly half of its inputs collide.

Global fibers are direct products of local fibers by CRT. If gcd(d,e)|2, each local map is injective. Otherwise an offending shared odd prime or a shared 2-adic exponent >=2 gives collisions on at least half of its local input pairs, hence on at least half of the global input pairs. This proves both conclusions. More generally the displayed local multiplicities give the exact global fiber size for every attained residue by multiplication.

## Quantitative application to rational fooling-set matrices

Use the notation of the stability theorem: S=P disjoint-union Q, a cut into unions of active conductor strata, r=|S|, b=number of bad residues at the stated threshold, delta=r^2/4-(n-b)>=0. Rationality means every active S_d is the entire C_d. The sum map P x Q -> Z/n has excess multiplicity at most 2delta; consequently at most 4delta inputs lie in nonsingleton fibers.

For each cross-stratum pair C_d subset P, C_e subset Q with gcd(d,e) not dividing 2, at least half of its input pairs are already nonsingleton within that pair by the exact arithmetic lemma. Distinct stratum-pair domains are disjoint. Summing gives the finite bound

`sum_{d in P-orders, e in Q-orders, gcd(d,e) not dividing 2} phi(d) phi(e) <= 8 delta.`

The earlier graph-cut theorem also bounds by 2delta the number of cross pairs with lcm(d,e)<n/B. Hence at most 10delta cross pairs fail either near-coprimality or the large-lcm condition.

In particular for rational matrices with n->infinity and r^2/(4n)->1, delta=o(n), |P||Q|=(1+o(1))n, and a uniformly selected cross pair has gcd of conductors in {1,2} with probability tending to one. The Fourier near-tiling is thus almost entirely made of arithmetically separated pairs. This is stronger than near-injectivity alone and does not rely on Fourier coefficient sizes.

If in addition b+5delta=o(phi(n)), there exists a primitive residue with a unique cross representation whose conductors satisfy gcd(d,e)|2: at most b+delta residues are absent from P+Q, and at most 4delta input pairs are in nonsingleton fibers. For this stronger conclusion it is enough to observe that *primitive residues have a cross representation* except for at most t<=delta of them whenever the threshold B>=1; among them at most 8delta residues could be represented exclusively by bad-gcd pairs. Thus the simpler sufficient condition 9delta<phi(n), B>=1, guarantees a cross pair with lcm(d,e)=n and gcd(d,e)|2. Indeed the order of the primitive sum divides lcm(d,e), so the latter must be n. (The bound for uniqueness plus near-coprimality is b+delta+2delta+8delta=b+11delta; the asymptotic little-o hypothesis above makes all these constant multiples negligible.) Such a pair satisfies de=n or 2n.

The near-coprimality conclusion requires full rational conductor strata. It is not asserted for arbitrary real entries or for Galois subsets over higher-degree fields. Nor does it yet show that the full Fourier partition comes from two subgroups: establishing that stronger inverse theorem remains open.

The weighted finite graph cut underlying this argument is kernel-checked by [ConductorStability145.cut_stability](https://github.com/FlareZ123/sniper/blob/bea8ddb8be2e577b3874fafe4030e59cf640afac/problems/fooling-set-circulant-rank/sims/ConductorStability145.lean.gz), strict local pass with propext and Quot.sound. The prime-primary CRT multiplicity calculation and summation above are an analytical proof, not an additional Lean claim.

## A general arithmetic lower bound and asymptotically exact rough-order ranks

For n>1 let
`T(n)=min({n} union {a+b : ab=n, gcd(a,b)=1, a,b>1})`,
where the second set may be empty (prime powers). For rational matrices define R_Q(n) as in A70's companion. Then

`min({phi(n)} union {phi(a)+phi(b) : ab=n, gcd(a,b)=1, a,b>1}) <= R_Q(n) <= T(n).`

In fact the CRT upper bound uses a+b-1 whenever the minimum is attained by a nontrivial split; the identity matrix supplies the n upper bound otherwise.

Proof of the lower bound. The Fourier support S satisfies S+S=Z/n, so take a representation of a primitive residue by two support elements of conductors d,e. Its order n divides lcm(d,e), so lcm(d,e)=n. If d=n or e=n, rational Galois invariance already gives rank >=phi(n). Otherwise d,e are distinct proper divisors. For every prime-power p^N exactly dividing n, at least one of d,e contains the full prime power. Assign it to one such divisor. The resulting complementary unitary factors a|d,b|e satisfy ab=n, gcd(a,b)=1, and both are nontrivial (a=1 or b=1 would imply a primitive conductor, excluded in this case). Since phi is monotone under divisibility, rank >=phi(d)+phi(e)>=phi(a)+phi(b). This covers all cases; no graph estimate is required.

Consequently, putting theta(n)=phi(n)/n,
`theta(n) T(n) <= R_Q(n) <= T(n)`.
Indeed phi(a)/a>=theta(n) for every divisor a. The lower bound also holds divided by D for entries in a real number field of degree D, using the orbit-size bound instead of full rational strata. This elementary finite bound can be much stronger than the order-only square-root bound when the prime powers admit no balanced split.

For every sequence of orders n->infinity with theta(n)->1 (e.g. a fixed number of distinct prime factors all tending to infinity, allowing arbitrary prime-power exponents), the exact minimum satisfies
`R_Q(n) = (1+o(1)) T(n)`.
This includes arbitrary numbers of prime factors subject to the totient condition, not just the one-, two-, and three-prime cases. In particular along such orders the sharp coefficient 1/4 is achievable asymptotically if and only if there are coprime factors a,b with ab=n and a/b->1. Necessity follows from T(n)/(2sqrt(n))->1, since n/(2sqrt(n))->infinity and (a+b)^2-4n=(a-b)^2; sufficiency is the signed CRT construction of rank a+b-1. Thus we obtain a complete asymptotic *order-wise* rank determination in the rough-order regime, and a balanced-unitary-divisor characterization of its asymptotically extremal orders. This is an analytical author-level extension; exact rank at general non-rough orders and the stronger inverse theorem for all spectra remain unresolved.

### Stronger inverse theorem for rough near-extremizers

Under theta(n)->1, suppose an actual rational circulant fooling-set matrix has r/(2sqrt(n))->1 (not necessarily exact minimum rank). Choose conductors d,e of a primitive-residue representation as above. Neither can be n for all sufficiently large n, since a primitive stratum would cost phi(n)=(1-o(1))n. Thus d,e are distinct and lcm(d,e)=n, with d+e<=r/theta(n)=(2+o(1))sqrt(n). In particular
`n*gcd(d,e)=de <= (d+e)^2/4=(1+o(1))n`.
The gcd is a positive integer and must equal one eventually. Then d,e=(1+o(1))sqrt(n), and the union of the two full active strata costs phi(d)+phi(e)=(2+o(1))sqrt(n). At most o(sqrt(n)) additional modes can belong to S. Moreover the subgroup of order d differs from C_d by only d-phi(d)=o(sqrt(n)) elements, and likewise for e. Thus
`| S symmetric_difference (H_d union H_e) | = o(sqrt(n))`,
where H_d,H_e are the unique subgroups of orders d,e, complementary under the CRT.

This is an actual inverse theorem about the *support*, beyond just the existence of balanced divisors. It does not claim that the nonzero Fourier coefficients are close in magnitude to those of a signed CRT construction; sparse exceptional modes could have large coefficients. More generally the same primitive-pair argument forces gcd(d,e)=1 whenever r<phi(n) and r<2 theta(n) sqrt(2n), without an asymptotic assumption. The proof uses only exact conductor costs and the fooling identity's Fourier cover.

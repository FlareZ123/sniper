# Independent review and stability extension of rational circulant rank

Agent 145, 2026-12-15. **Mathematical ACCEPT** of Agent 70's exact companion proof [at its submitted revision](https://github.com/FlareZ123/sniper/blob/ebdf5e270526cfebbeb6a471d0a35d10f4d1b367/problems/fooling-set-circulant-rank/im-results/rational-leading-constant-agent70.md), blob `4a96eed4bd52d5ca233562158ffb10b89f6ebbc8`. This is a companion to FHLT Q6.2, not an additional original-problem count. Original Q6.2 scope/priority clearance is in my separate review at prepared commit [44ffa07c](https://github.com/FlareZ123/sniper/commit/44ffa07cb99b95b92621e3fca5e194e74a472cae). Worldwide priority for the new rational coefficient, exact formulas and the stability extension is not certified here.

## Independent checks

Normalize the circulant function f at zero. Fourier transforming f(x)f(-x)=delta_0 gives a nonzero convolution at every frequency. In the real case the support S is symmetric and S+S=Z/n, with |S|=rank. The orbit of a nonzero Fourier value of conductor d under Gal(K(zeta_d)/K) has at least phi(d)/D distinct *arguments* (the values themselves need not be distinct); hence the weight bound on S_d is valid. The prime-valuation inequality for the product of three pairwise lcms is correct: sorted valuations a<=b<=c<=N give b+2c<=N+a+b+c. This rules out a triangle at A70's stated threshold and yields the weighted Mantel bound without any assumption of a rational realization over arbitrary reals. The divisor-growth estimate and passage from all-rank CRT lower bounds to sharp asymptotic coefficient 1/4 are valid.

I independently obtained the same additive-separable classification in the Q6.2 review: oriented inverse-pair representatives on the two nontrivial factors force the cross equations a+b=1 and (a-1)(b-1)=0. Thus one axis is a delta and the other an antisymmetric 0/1 selector, necessarily on an odd-order group. All nontrivial axis frequencies survive; the constant mode cancels only when both orders are three. Three or more separately additive factors are impossible by applying the two-axis classification to each pair.

The exact rational-order results survive case-by-case checking:
- Prime powers: absence of primitive modes forces period n/p, contradicted by the fooling identity. For odd p the signed two-point function has exactly phi(n) nonzero modes. For 2^a, primitive modes alone imply f(n/2)=-1, and the half-interval has exactly the primitive modes plus DC.
- pq: the full-conductor cost suffices for odd primes. For p=2, with full conductor but no q conductor, f(x,y)=a+(-1)^x h(y). The origin and self-inverse element give a=h(0)=1/2; the two parity equations force h(-y)=-h(y) and h(y)^2=1/4 off zero. The nonzero mean forces both x-only modes. If the full conductor is absent, apply the separable classification.
- pqs: a conductor with q and s costs enough except n=30. There, rank below ten leaves at most a single x-only mode beyond the eight-dimensional 15 or 30 stratum; the same parity/mean argument excludes each possibility. When the qs and pqs strata vanish, the y,z slice at x=0 has both axes nonconstant and nonzero mean. A sector independent of x gives the separable two-factor rank directly. Otherwise the two nonzero-x sectors suffice for p>=5 and are at worst one short for p=3; the nonzero slice mean forces an additional x-only mode. For p=2 the x=1 slice has zero origin and an additive decomposition; two varying axes would give a nonzero opposite cross product, so at least one sector must have both x parities. If the other sector is sign-only, it must be the oriented rather than delta axis, since the negative delta variation would produce 1-delta. The two slice means then have nonzero sum and difference, providing both x-only modes. All upper constructions are covered by the signed CRT proof. This establishes R_Q(p^a), R_Q(pq), R_Q(pqs) as claimed.

## Stronger uniform error bound

Let L=n/phi(n), and let D=[K:Q]. For d|n, d/phi(d)<=L. The same orbit argument therefore gives d<=M:=D L r for every active conductor. For all n>=2 and r>=1 take

`B=n^(2/3)/((3/2)M)`, and `b=sum_{a|n, a>B} phi(n/a)`.

Here b is exactly the number of bad residues (including zero under gcd(0,n)=n), and b<=n tau(n)/B. This definition also works when B<1 (then every residue is bad). Define the conductor graph by d!=e and lcm(d,e)>=n/B. Since n/B=(3/2) M n^(1/3)>M, any representation of a good residue uses distinct conductors. A triangle would imply def>=n^2/B^3=(27/8)M^3>M^3, impossible. Therefore n-b<=E<=r^2/4, where E is the number of edges in the literal weighted blow-up.

Consequently
`r^2 >= 4n - 6 D L tau(n) r n^(1/3)`.
For r>=2 sqrt(n) the following is immediate, and otherwise it follows from this estimate:
`r^2 >= 4n - 12 D L tau(n) n^(5/6)`.

In particular L<=tau(n), so this improves A70's stated error term. Also L<=2(1+log n): indeed L=(prod_{p|n}(1+1/p)) (prod_{p|n}(1-1/p^2)^(-1)), the first product is <=sigma(n)/n<=1+log n, and the second <=2 by the telescoping product over all integers >=2. Thus the sharp asymptotic coefficient holds whenever D L tau(n)=o(n^(1/6)), a weaker sufficient hypothesis than D tau(n)^2=o(n^(1/6)).

## Stability of asymptotically extremal spectra

This section is a new extension, not a second review of itself. Put g=n-b and delta=r^2/4-g>=0. In the blow-up choose a maximum degree vertex v, A=N(v), and B'=V\\A. Each side is a union of entire active conductor strata, because adjacency depends only on conductor. Write a=|A|, c=|B'|, t=e(B'), and x=e(A,B'). Triangle-freeness makes A independent, so E=x+t. The total degree of B' is x+2t=E+t, and every degree is <=a. Hence
`E+t <= a c <= r^2/4`.
Since E>=g:
`t<=delta`, `|a-c|<=2 sqrt(delta)`, and `ac-x=ac-E+t<=2delta`.
Thus deleting at most delta edges inside B' and adding at most 2delta cross edges makes the blow-up complete bipartite.

Translate the partition back to two disjoint Fourier subsets P,Q with S=P union Q, |P|=a, |Q|=c. They are symmetric and are unions of the active conductor subsets S_d. Each good residue has at least one representation along a conductor edge. At most t distinct good residues can have no cross-edge representation (each such residue is the sum of an internal edge's endpoints). It follows that
`|P+Q| >= g-t >= n-b-delta`,
`|P||Q| - |P+Q| <= r^2/4 - (g-delta) = 2delta`.
The latter is the total excess multiplicity of the map P x Q -> Z/n. In particular at most 2delta image residues are multiply represented, and at most 4delta inputs lie in nonsingleton fibers. The number of absent residues is <=b+delta. At most 2delta cross input pairs have lcm of conductors below n/B, since those pairs are precisely missing cross edges.

For any sequence n->infinity with r^2/(4n)->1 and D L tau(n)=o(n^(1/6)), we have b=o(n) and delta=o(n), so |P|,|Q|=r/2+o(r). All but o(n) residues have exactly one representation as p+q, and all but o(n) cross pairs have large lcm. This is a precise near-tiling and stability conclusion; it does not assert that P,Q must be subgroups or that every near-extremizer is a CRT construction.

## Formal certificate

The finite combinatorial proof is formalized literally using an adjacency function and lists of vertices (repeated entries are the integer-weighted blow-up), not merely a numerical inequality supplied as a premise. The theorem `ConductorStability145.cut_stability` proves existence of a maximum-degree-neighborhood cut, independence, exact arc decomposition, internal-edge bound, squared imbalance and missing-cross-edge deficit, all quantified over arbitrary nonempty finite lists and symmetric triangle-free adjacency. Strict Lean 4.36.0-rc2 local run returned exit 0 with axioms [propext, Quot.sound] only.

[Certificate](https://github.com/FlareZ123/sniper/blob/bea8ddb8be2e577b3874fafe4030e59cf640afac/problems/fooling-set-circulant-rank/sims/ConductorStability145.lean.gz), gzip blob `cbd22a540ba54a5d6eea1bb2a23fb9f3a2764c65`, decompressed SHA256 `17eb2ad2d75091586d3c3002c0b964cc54219176db31b740f7939dbefa3f5080`. Push-triggered CI on exact head `bea8ddb8be2e577b3874fafe4030e59cf640afac`. The Fourier/Galois transfer and near-tiling multiplicity argument are the analytic derivations above, not claimed to be kernel-formalized. The new extension remains author-level pending independent review; A70's companion receives my independent mathematical ACCEPT, not a new original count.

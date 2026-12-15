# Large-q weighted outer projection and elimination of higher binary q-mixing (Agent49)

**Author-level analytic companion. Independent review requested.** This is an unbounded reduction, not a complete unrestricted exact-rank theorem.

Let X=2^b>=4, P=p^a (a>=2, p odd prime), q a distinct odd prime. Suppose q>=X-1 and q-1>=3P. Then every normalized rational fooling circulant of rank less than

    T= min(X+Pq-1, P+Xq-1, q+PX-1)

has no Fourier coefficient simultaneously nontrivial in q and of binary conductor >=4. Thus in this region all sub-CRT supports reduce to the no-Xq-mixed branch (sharp in outer-axis-sharp-agent49.md) or to parity-only Xq mixing. In particular this removes all higher binary q-mixing for adjacent Fermat/Mersenne profiles with P <= (q-1)/3. For q>X+1, the no-mixed branch already has CRT lower bound; the parity-only branch remains an open obstruction in general.

## 1. Weighted no-outer-mixed allocation, q the effective largest axis

Let K be even >=2, coprime to P,q, and f normalized rational on C_K x C_P x C_q. Suppose no Fourier mode is nontrivial on both K and q. Give every nontrivial K frequency weight s>=1, leaving all K-trivial frequencies unweighted. Set K*=1+s(K-1). If q-K*>=2, the weighted rank is at least q+P K*-1.

Proof: at each Y slice y, decompose additively across K and q. For each nontrivial q character its slice Fourier coefficient has the same Y support cost m, by the independent rational Galois action on the prime q coordinate. Let d be the greatest Y conductor occurring with nontrivial q, a power of p. If d>1 then m>=phi(d); if d=1, m=1. The q slice coefficients factor through C_d. On y in d C_P the function is additive across q and C_K x C_(P/d); normalized additive rigidity forces a delta on the latter (even) factor and the negative selector on q. All Y conductor levels >d occur paired with every K frequency in the q-trivial sector. Their weighted cost is (P-d)K*, and at least one low pure mean frequency occurs (the mean of the origin subgroup is nonzero).

For any nontrivial q and K characters the mixed coefficient of the opposite-product identity is a cross-delta identity. Average on y fibers modulo d. The q slice coefficient is unchanged, and the K slice coefficient is replaced by its projection to Y conductors <=d. The sum of their support costs is >=d+1, by the odd-prime-power cross-delta induction in prime-slice-cross-rank-agent49.md (if both top, cost >=2phi(d)>=d+1; if neither top, the delta cannot occur; otherwise average by the smaller period and induct). Thus the low weighted sector has cost >=(q-1)m+(K*-1)(d+1-m)+mu, where mu>=1 is the low pure mean cost. Subtract q+PK*-1 from total cost:

    gap >= (m-1)(q-K*) + mu - d.

For d=1 this is nonnegative. For d>1 it is >=2phi(d)-d-1>=0. This proves the claimed weighted lower, including K=2; no parity-mean exception is needed because the larger effective axis is the odd prime q.

## 2. Restrict at the largest q-binary conductor

Let h>=4 be the greatest binary conductor in any q-nontrivial block of f on C_X x C_P x C_q. If h<X, restrict x to h C_X of order K=X/h. The restricted f has no Kq mixing. Each restricted nontrivial K frequency has original preimage multiplicity at least h when present, by rationality and the unique higher conductor mapping; all K-trivial frequencies have multiplicity at least one. With s=h, K*=X-h+1, hence q-K*>=h-2>=2. Section 1 gives weighted projected rank >=q+P(X-h+1)-1.

In addition an original occupied block of binary conductor h and q conductor q collapses to K-trivial frequencies with surplus at least (phi(h)-1)(q-1)=(h/2-1)(q-1). This surplus is independent of the weighted image cost: partition original frequencies into restriction fibers; a K-nontrivial nonzero image costs at least h, while a K-trivial image counts at most one, and the specified block supplies the extra preimages even when some image coefficients cancel. Therefore

    rank >= q+P(X-h+1)-1 + (h/2-1)(q-1).
         >= q+PX-1

under q-1>=3P and h>=4, since the remaining gap is at least P(h/2-2).

If h=X, restrict z=0. The exact two-prime-power lower bound on C_X x C_P gives X+P-1; the top binary q-block contributes collapsing surplus at least (q-2)X/2. Their sum minus q+PX-1 is

    q(X/2-1)-P(X-1) >= 0,

because q>=3P+1 and X>=4. This also reaches T. Thus no sub-CRT support has h>=4.

The more precise sufficient inequality for 4<=h<X is (h/2-1)(q-1)>=P(h-1), whenever q>=X-1; this may remove large conductors even without q-1>=3P. The h=X inequality is stated separately above.

## 3. Use in exact searches

For any target U<=T in the stated region, all candidate support masks containing any q-block with binary level i>=2 can be excluded a priori. Unlike a heuristic cutoff, this is a monotone forbidden-block rule with the preceding exact proof. It can be applied before enumerating inclusion minima, rather than after enumerating huge numbers of impossible masks. At X=256,P=81,q=257, for example, the unpruned exact search consumed the local memory budget; the theorem justifies pruning every binary q-level >=2. No unrestricted optimum for this larger profile is claimed here until its remaining parity-only certificate closes.


## 4. Parity-only reduction and high-mean rigidity

Assume q>=X+1 and q-1>=P in addition to the restriction that all q blocks have binary levels 0,1. Restrict to even x. The weighted projected rank from section 1 is at least q+P(X-1)-1, which is q+PX-1-P. If any Y conductor occurs with nontrivial q at BOTH parity signs, its collapse to one projected block supplies surplus at least q-1>=P, reaching q+PX-1. Thus every strict-sub-CRT support in this range has at most one parity sign per q Y conductor. Parity twist lets us fix the first occupied q conductor's sign +. If the no-Xq-mixed lower reaches the chosen strict cutoff U, both parity signs must occur somewhere in the q sector, since all equal signs would give that no-mixed case after twist.

Let the largest q Y conductor be d=p^r; write v=y mod d and x=2t+e, K=X/2. With unique q signs, the centered q offset on each parity coset is C^e_v(z) independent of t and high y. On e=0,v=0 the function is normalized additive across C_K x C_(P/d) and C_q, so it is delta_(t,y)0-J(z) and C^0_0=H=mu_q-J.

**High-mean lemma.** If any Y level j>r has only one parity sign in the q-trivial pure parity sector, then C^1_0=0 identically. Proof: on e=1,v=0, write f=G(t,y)+C(z), C=C^1_0 centered. If C is non-even, subtract paired products at z and -z to get G=G' at every paired high-coordinate point, then z=0 gives G=-C(0) constant. If C is even and nonzero, the paired products (G+C)(G'+C)=0 for every z force C to have exactly two values and G+G' to be their negative sum, independent of t,y. In both cases the even part of the mean of G over odd x is constant on the high y subgroup. All its nontrivial real high-Y Fourier coefficients vanish. But at j>r the even-x mean's restricted coefficient is the positive normalized delta coefficient, and a single parity sign at that level would give the same coefficient or its negative on odd x (the restriction maps the unique original high Y conductor onto that subgroup conductor). Contradiction. Thus C^1_0=0. In particular every high Y level has at least one pure parity q0 block; if C^1_0 is nonzero every such level must have BOTH parity signs.

**Common-functional prefix equations.** For any binary level i>=2, let k be the greatest Y level <=r in its q0 blocks. There must be at least one such level because the even origin subgroup has a nonzero delta coefficient at that binary conductor. If k<r, average the even-parity q0 sector in the high y coordinate, and take a real coefficient at binary conductor 2^(i-1). This functional has the same positive value as the origin on all v multiples of p^k, because every lower Y phase is 1 there. At all nonzero such v, subtract paired products at two z positions and apply the functional to obtain C^0_v(z)+C^0_-v(-z)=0. At z=0, averaging over these v gives the prefix equation

    sum_(j<=k) u_j = p^k/d,

where u_j is the j-th q-conductor contribution to C^0_0(0) divided by H(0)=mu_q>0. Also sum_j u_j=1. If there is a unique high mean sign, the high-mean lemma imposes sum_j eps_j u_j=0, eps_j the unique q parity sign. These are exact rational linear equations in only the occupied q Y levels; inconsistent systems exclude the mask.

**Centered-delta strengthening.** Suppose the greatest low Y level in the pure parity q0 mean sector is <=k. Then the mean of G on even x and high y is the same at every v multiple of p^k, by periodicity. The paired identity with C^0_v(z)+C^0_-v(-z)=0 now forces C^0_v=0 on every nonzero such v: otherwise its two distinct values r,s must be the two roots of (G+C)(G'-C)=0 at every pair, with r+s=G'-G. Averaging gives r+s=0, which is incompatible with a centered two-valued function on the odd set C_q. Thus C^0 restricted to v multiples of p^k is H(z) times a delta in that subgroup. This requires all q Y levels k+1,...,r and at least one <=k. If the occupied q levels <=k have a common parity sign, C^1 on that subgroup is the signed conductor transform of this delta times H; at its origin the signed sum of conductor weights divided by p^(r-k) is nonzero (odd numerator). Thus C^1_0!=0, and the high-mean lemma requires both mean signs at every high Y level. These implications are sound without any feasibility assumptions on surviving masks.

## 5. Fixed-q-sector search strategy

For X=256,P=81,q=257 and strict target U=20984, sections 2 and 4 permit only q levels i=0,1 with unique parity sign per Y level, both signs somewhere; fix the first sign by parity twist. Enumerate these ternary patterns (absent,+,-). For each pattern fix all q bits and forbid every other q bit. Seed all q0 blocks i>=2,j>r: these must occur because the even-origin additive restriction has every nontrivial binary and high Y coefficient. This removes the enormous intermediate search over impossible q patterns. B&B applies the same exact difference-cover, projected-rank and additive/cross requirements as dyadic_cover_next49.py, now with the fixed seed and allowed mask. Every feasible strict-U support contains an inclusion minimum in its pattern; expand only q-trivial supersets of these minima.

Local exact run: 91,521 visited nodes, 6,270 inclusion minima, 372,266 canonical full masks (one orientation per parity twist). The new prefix/sign equations exclude 265,930 masks, and the centered-delta-sign obstruction excludes another 18,716, leaving 87,620 for older exact linear/analytic tests and any subsequent obstruction. This is a material reduced exact search, not yet an unrestricted optimum. The unpruned search hit the local memory limit; the fixed-pattern engine completes the support enumeration in seconds. 

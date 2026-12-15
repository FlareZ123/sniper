# Two exterior fibers require mass at least p+2

Agent57, 2026-12-15. Author-level conditional theorem extending A118/A131's two-fiber rank-robustness result. The three exceptional finite-field grids are included in the companion checker; the pinned CI replay is pending. No new original-problem count.

## Statement and inherited inputs

Let p>=5 be an odd prime. In the hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4, with types T=4,...,15 and lengths n_i=2m_i+1, the odd components remaining after deleting any two types of total mass at most p+1 span Fp^4.

Use [A118's two-deficit capacity](uniform-exterior-deficit-agent118.md) (which gives m_g+m_h>=p+1 and max(0,B_g-1)+max(0,B_h-1)>=p-1, with B_i=max(0,M_i-m_i-1)), [A131's singleton exclusion](exterior-boolean-slice-agent131.md), [A118's parity-slice exclusion](large-fiber-averaging-agent118.md) for a pure nonzero fiber of mass p-1 or p at total marked mass <=2p-5, and [A112's interior Fourier coset extension](interior-coset-four-exterior-agent112.md). M_i is the largest multiplicity of a nonzero quotient scalar.

Suppose all odd labels outside E={g,h} lie in a hyperplane H. Both masses are positive by A131. Only m_g+m_h=p+1 remains to be excluded. Capacity saturation gives B_i=m_i whenever m_i>=2, since max(0,B_i-1)<=m_i-1 and the sum of these upper bounds is p-1. Thus every mass>=2 fiber has constant nonzero projected scalar. No constancy is inferred for a mass-one fiber.

Up to a support automorphism take E=(4,5) or (4,8). Choose interior Q=(13,14,15); the sixteen gaps G_w=sum_(u outside E) (w.u)(1-2[u in Q]) are nonnegative. Aggregated by the four restriction masks (w.g)+2(w.h), the minimum gaps are (0,1,1,0) in both cases. Explicit finite checks are in the companion Python and Lean. The minimum interior character weight is 3p-5 (total mass p+1, three extras). The normalized separator is

    F_b(v)=sum_w (-1)^(w.b) P_w(v), deg P_w<=2-G_w,

equal to 1 at the empty and full marked selections, and 0 on all other marked quotient-zero selections. Indeed the interior character weight is even, since p is odd. H-components of all positions are arbitrary.

## 1. Exclude a mass-one mark, and the p-1 large mass

If the smaller mass is one, the other has mass p and is pure nonzero by saturation. At p>=7, apply A118's parity-slice exclusion (p+1<=2p-5). Likewise a smaller mass two, large mass p-1, is excluded at p>=7.

For p=5 and smaller mass one, use the following missing-slice argument (a two-mark variant of the [larger-mass pool theorem](large-pool-and-actual-majority-agent57.md)). Normalize the large pure scalar to 1. Choose N=p+2=7 of its 2p+1=11 actual positions as a pool. Retain the four other positions of g and all three actual positions of h as bits z, with selected quotient sum L. The full leftover sum is c=p-2=3. If L is not 1,...,c-1, the least residue a=-L belongs to [0,2]. Both a and a+p are possible counts, of opposite parity; their binomial coefficients C(N,a), C(N,a+p) are nonzero mod p by Lucas. For each polynomial P_w, averaging over these two count slices gives the same leftover polynomial R_w(z), of degree <=2-G_w: each degree-j pool monomial averages to (a)_j/(N)_j, with j<=2 and N mod p=2.

The difference of the two parity averages is T(z)=2 sum_(w.g=1) (-1)^(w.binary(z)) R_w(z), equal on nonmissing residues to 1 at empty, -1 at full, 0 otherwise. Multiplying by (L-1)(L-2)/2 makes these values exact on the entire seven-bit cube (both endpoints have multiplier 1). Its mode polynomials have degree <=4-G_w. Choose the Fourier mask J selecting one position of h and none of the four leftover g positions. Its odd weight gives a nonzero endpoint coefficient. But for any w hitting g,

    G_w+distance(J,restriction(w)) = 4+W_w-2q_w >=6,

where W_w is the full 12-type weight, q_w is the number of hits in Q. Indeed W_w=6 or8, and a weight-six word hits at most two of the three Q in a single row. This is outside the permitted degree 4, contradiction. No purity is assumed on the small triple.

## 2. At p>=11 the smaller mass is at most four

Both fibers now have mass at least two and are pure nonzero. Their projected scalars alpha,beta cannot coincide, since (2p+4)alpha=4alpha!=0.

Pair inside each fiber, leaving one singleton per type. There are m=p+1 binary-zero blocks, m_g of projection 2alpha and m_h of projection 2beta. A nonempty union of these blocks is always a proper marked selection. Thus, writing V(z)=F_0(H-sum(z)), the degree is <=2, and on quotient-zero pair selections V=delta_empty.

Suppose both masses are >=5. Choose five disjoint groups of two pair blocks of unequal projected scalars a,b. In R=Fp[X]/((X-1)^p), take the sum of (-1)^|z| V(z) X^(quotient sum(z)), with weighted omissions on each group. For omit neither / omit first / omit second use weights (b-a)/2, a, -b (the construction of [A21](weighted-parity-concentration-agent21.md)). For an untouched group its factor is

    ((b-a)/2)(1-X^a)(1-X^b)+a(1-X^b)-b(1-X^a),

which has order >=3 in Y=X-1. Every untouched ungrouped block gives order >=1. The base order is m+5=p+6; each variable of a monomial of V can destroy at most three orders, so degree <=2 gives order >=p. The entire sum vanishes in R. However its coefficient of X^0 in the group-algebra basis X^0,...,X^(p-1) is the product of the five nonzero total omission weights (a-b)/2: only the empty selection contributes, by the separator. Contradiction.

Hence the smaller mass b is 3 or4 at p>=11. Put n=2b+1, e=2b-3, N=2p-e. Normalize the large pure scalar to 1; total projection gives small scalar beta=e/n in Fp.

At p=7 the only mass splits after Section 1 are (5,3),(4,4). The former has small length7 divisible by p, so its total projection is impossible (large length11 not divisible by7). At p=5 the splits left are (4,2),(3,3); the former is likewise impossible (small length5). In the equal split at either p, the pure scalars are opposites and each fiber has at least seven positions. Choose three disjoint blocks each with two actual positions of each type. Each block has binary sum and quotient sum zero, and their union is proper. The degree-two F_0 on their Boolean cube would equal delta_empty of degree three, contradiction.

## 3. Uniform full-slice averaging for b=3,4

For p>=11 we have n<p and N=2p-e with e=3 or5. Average each P_w over subsets with given counts a (large fiber) and j (small fiber). For a least residue a0=-beta*j mod p with a0<=p-e, both counts a=a0,a0+p are admissible, of opposite parity, and C(N,a) is nonzero mod p by Lucas. For j in [0,n], C(n,j) is nonzero. Every degree-r monomial in actual positions, r<=2, averages to a product of falling factorial ratios of total degree r in (a,j), because N mod p=p-e>=6 and n>=7. Therefore on the quotient-zero line a=-beta*j in Fp, the four parity cosets of F are polynomials of degree at most two in j.

At j=0 and a even the normalized value is 1. At every even j>0 with beta*j not in {1,...,e-1}, there exists an even admissible a and the corresponding value is 0. Three such even j give three distinct roots, contradicting value 1 at zero.

For b=3, j=2,4,6. The only possible prime >=11 dividing e*j - h*n for h=1,2 is 11 (j=6). Thus all p>=13 are excluded. For b=4, j=2,4,6,8. The only exceptional primes >=11 are 11,13,17,31. At 17 only j=2 is missing, and at 31 only j=8 is missing; three even roots remain. Therefore only (p,b)=(11,3),(11,4),(13,4) remain. These conclusions depend on divisibility of explicit bounded integers, not extrapolation from a prime census.

## 4. Recover the singular slices at the three exceptional fields by chunking

In each exceptional case, split the large actual fiber into two arbitrary chunks of sizes N1=p-1, N2=N-N1=p-e+1. Both sizes are less than p and at least 2. Keep the small fiber of size n<p as a third chunk. Write counts u,v,j. All binomial denominators are nonzero, regardless of whether the total count u+v was a singular slice for the full fiber. Average each P_w over these independent chunks. The resulting polynomial has degree <=2-G_w in u,v,j by the falling-factorial calculation above. On the quotient-zero plane v=-u-beta*j in Fp, substitute this relation without changing degree.

The aggregate allowed column family is

    (-1)^(a*(u+v)+b*j) u^r j^s,
    a,b in {0,1}, r,s>=0, r+s<=d_(a+2b),

with d=(2,1,1,2). There are 18 columns. Enumerate u=0,...,N1, j=0,...,n, v the least residue of -u-beta*j; retain if v<=N2. RHS is 1 at (0,0,0) and (N1,N2,n), 0 elsewhere. Every actual H-component assignment would yield a solution to this relaxed linear system over Fp. The companion exact modular elimination finds an inconsistent row in all three systems (80,80,100 rows respectively). The checker verifies the row combination annihilates all 18 columns and not the RHS, so no numerical or heuristic inference is used.

Together these cases establish the claimed two-fiber rank robustness. They also show that a two-value four-mark mass-(p+1) configuration whose minority scalar is zero is impossible: in the A57 fixed-majority reduction, the total projection then forces six zero positions. From the capacity bound sum d_i<=2, each fiber's zero count z_i<=2d_i unless it is entirely zero, in which case z_i=2d_i+1. Hence at least two marked fibers are entirely inside H; the true exterior support has size <=2 and mass <=p+1, excluded here. This latter corollary assumes p>=11 for the fixed-majority reduction (the two-fiber theorem itself is for p>=5).

## Status

Analytic theorem plus finite exact tests. Companion sims/two_exterior_mass_p_plus_one_agent57.py reconstructs both gap profiles, the exceptional prime lists and all three chunked modular systems. The finite arithmetic and binary profile checks do not formalize the group-algebra or Fourier bridge. Independent review required; no new verified-original count.

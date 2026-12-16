# Pure good-cross configurations with one large good mass

Agent1, 2026-12-14. This is a uniform theorem in the actual-position family-B four-mark mass-p problem. The computation is exact affine algebra; the proof uses the existing coset bridge and the h=1,h=2 line lemmas.

## Statement and scope

Let p≥5 be prime and E=(4,5,8,12). Suppose the marked mass is p and every marked fiber has a constant nonzero quotient projection. Let L be one of the good types4,8,12 with mass m_L≥2. Suppose the other two good masses s,t belong to{0,1} and s+t≥1. Then this configuration is impossible.

The companion two-zero theorem handles s=t=0. Together these statements exclude every pure configuration with exactly one large good mass. They do not assert a theorem about nonconstant fibers or the final Davenport constant.

The earlier inputs are A118's genuine-support reduction, A113's individual mass bound m_g≤p−2, A10's exact scalar identities, the A94/A112 interior-coset construction, and Agent1's h=1,h=2 bounded-minority lemmas. The p=5 all-four-mark exclusions are already available, so assume p≥7.

The symmetry exchanging types8 and12 leaves five placements to check. The notation (L,S,T;s,t) specifies the large good type, the other good types, and their masses:

    (4,8,12;0,1), (12,4,8;0,1), (12,4,8;1,0),
    (4,8,12;1,1), (12,4,8;1,1).

Put H=s+t, n_S=2s+1 and n_T=2t+1. The large good type and type5 have total mass p−H.

## The scalar gate needs only the large good mass

Write the four pure quotient projections as (1,x,y,z) after normalizing type4. Two published A10 identities are

    R2: (x−1)(y+z−1)=0,
    R3: (x−z)(y−z+1)=0.

The actual-position capacity needed for R2 is only (m4,m5,m8,m12)≥(2,0,0,0). R3 needs only (0,0,0,2). All initial shifts at the other types lie in{0,1}; their tied complements do too. The standalone checker verifies the exact six-row integer Laurent certificate for each identity, all binary gaps, and these sharper capacity bounds.

Consequently, if the large good projection differs from type5, then

    projection at L = projection at S + projection at T.

For L=4 this is R2; for L=12 it is R3; L=8 follows by the binary symmetry. This is a homogeneous statement, independent of the normalization chosen above. A10's constant-fiber degree-one argument permits singular actual fiber sizes; this gate does not divide by an actual fiber cardinality. More explicitly, the small good fibers have sizes1 or3, which are units. A singular large good fiber has m_L=(p−1)/2≥3; its shifts lie in[-2,3], hence every required count lies in[1,2m_L]. The dummy-position procedure averages its two dummy statuses with weights1/2 and uses only the unit ordinary-pool size2m_L. Type5 uses only shifts0 and1, so a fixed m5-subset and its complement give the needed affine contribution even when its actual size is singular.

The case in which the two active projections are equal is handled separately below.

## Distinct active projections

Pair positions internally in the large good fiber and in type5, leaving their singletons. Keep all n_S and n_T positions of the two small good fibers unpaired. The p−H pairs have two nonzero scalar values. Let c be the smaller class size. Normalize the majority actual projection to1 and call the minority actual projection q, with q≠0,1. Let a,b be the actual projections at S,T.

If the large good type is the majority role, its mass is p−H−c and type5 has mass c. If it is the minority role, its mass is c, so c≥2. The individual mass bound implies c≥1 for H=1. For H=2, c=0 is possible only when the large good type is the majority role; the scalar equation below makes this branch contradictory.

The total quotient sum is

    (2(p−H−c)+1)+(2c+1)q+n_S a+n_T b=0,

hence, in Fp,

    n_S a+n_T b=(2H+2c−1)−(2c+1)q.                 (1)

Write K=2H+2c−1 and let ell=1 if the large good type is the majority, or ell=q if it is the minority. The scalar gate gives a+b=ell. Eliminating b from(1) yields the single affine constraint

    (n_T−n_S)a+K−(2c+1)q=n_T ell.                (2)

The checker retains q,a as formal parameters and imposes(2) at the root of each exact affine proof tree. The genuine-support conditions are q≠0, q≠1, a≠0 and b≠0.

For H=1 the coefficient n_T−n_S is2 or−2, so(2) leaves one free parameter in every odd characteristic. For H=2, n_S=n_T=3 and q is fixed:

| Large good role | q |
| --- | --- |
| Majority | 2c/(2c+1) |
| Minority | (2c+3)/(2c+4) |

A vanishing denominator contradicts the preceding scalar equation; a vanishing numerator contradicts q≠0. In particular H=2,c=0 is impossible when the active values are distinct. The checker works with the undivided affine equation(2), so these exceptional characteristics are handled without an illicit division.

### Bounded minority

Averaging the normalized degree-two interior-coset polynomial over the two pair classes gives P(x,y), of total degree at most2, with P(0,0)=1 and P(x,y)=0 for nonempty scalar-zero pair selections. Therefore three distinct solutions with

    1≤x≤c,    1≤−qx mod p≤p−H−c

are impossible.

Agent1's h=1 line lemma gives c≤4 for p≥17; its h=2 line lemma gives c≤5 for p≥19. Their finite endpoint checks are supplied in the companion analytic manuscript and its exact integer checker. No claim is made that these bounds hold at the smaller primes.

For H=1 the certificate stage explicitly checks every natural c≤(p−1)/2 at p=7,11,13. For H=2 it explicitly checks every natural c≤(p−2)/2 at p=7,11,13,17. The c=6 exception at p=13 in the h=1 problem is included. This reduces the distinct-active proof to a finite set of rational affine systems and all their exceptional characteristics.

### Pair-pool count systems

The checker uses two legitimate actual-position variants. Let M and B denote the majority and minority active binary types. It multiplies all scalar values by n_T∈{1,3}, a unit for p≥7, so the scalar forms have integer coefficients. Put

    beta(q,a)=K−(2c+1)q−n_S a=n_T b.

If c≥1, split one minority pair. The pool consists of p−H−c majority pairs, binary type0 and scalar2n_T. The leftover groups are

| Type | Size | Scalar |
| --- | ---: | --- |
| 0, minority pair blocks | c−1 | 2n_T q |
| B | 3 | n_T q |
| M | 1 | n_T |
| S | n_S | n_T a |
| T | n_T | beta(q,a) |

Here N=p−C with C=H+c. Alternatively split one majority pair; the pool has N=p−H−c−1 and C=H+c+1. The leftover sizes are(c,3,1,n_S,n_T), for minority pairs, majority actual positions, the minority singleton, S positions and T positions. Their scalar forms are respectively2n_T q,n_T,n_T q,n_T a,beta.

In either variant the leftover scalar sum is2n_T C. A leftover count vector k has a feasible scalar-zero completion by the pool exactly when

    Σ_i k_i v_i(q,a)−2n_T h ≠0   for every h=1,...,C−1.       (3)

All relevant N satisfy2≤N<p, and every leftover group size is below p. Thus quadratic averaging over the pool and group permutation averaging introduce no singular denominator. Count complementation preserves(3), and the checker takes the lexicographically smaller of k and n−k.

For a two-extra interior profile Q with nonnegative gaps G_w, the integer columns are the A94 even Walsh/Krawtchouk columns. A group weight vector j is allowed when its total weight is even and, for some w,

    G_w+Σ_i (n_i−j_i if ⟨w,t_i⟩=1, and j_i otherwise) ≤2.

The column at k is

    ∏_i K(n_i,j_i,k_i),
    K(n,j,k)=Σ_h(−1)^h binom(k,h)binom(n−k,j−h).

The right side equals1 at the empty representative and0 at every other known representative. These are necessary systems; all H-components remain arbitrary. Relations between actual coefficient vectors may be discarded, since enlarging the column space preserves the force of a contradiction.

## Equal active projections

Normalize the large good projection and type5 projection to1. The total quotient equation now gives

    n_S a+n_T b=2H−2.                           (4)

### H=1

The mass bound forces m5≥1, and m_L≥2 by hypothesis. Split two pairs at L and one at type5. The remaining p−4 binary-zero pairs form a pool. After scaling all projections by n_T, the leftover groups have sizes(5,3,n_S,n_T) and scalars(n_T,n_T,n_T a,−n_S a). Their total scalar is8n_T, so C=4 and the missing scalar values are2n_T,4n_T,6n_T.

This is a one-parameter instance of the same pair-pool count system. It closes for all three H=1 placements, including every exceptional prime.

### H=2 with m5≥1

Equation(4) says a+b=2/3. Scale all projections by3 and write the two small-good values as u,2−u. Again split two pairs at L and one at type5. The remaining pool has p−5 blocks, each scalar6. The leftover groups have sizes(5,3,3,3) and scalars(3,3,u,2−u). Their total is30, so C=5 and the missing scalar sums are6,12,18,24.

The pool has at least2 blocks even at p=7. Both binary placements close by exact one-parameter pair-pool certificates.

### H=2 with m5=0

Here m_L=p−2. Use the entire large good actual fiber as a pool: it has N=2p−3 actual positions of binary type L and scalar3. The leftover groups are the type5 singleton of scalar3 and the two small good triplets of scalarsu,2−u. The total leftover scalar is9.

One must retain both parities of this actual pool. Represent a selection together with its full complement by requiring the pool count to be even. A scalar-zero completion with even pool count exists exactly when the leftover scalar sum is not6. This is the single missing form in the checker. The ordinary scalar1 missing slice, after division by3, is retained; discarding it would lose needed constraints.

Quadratic formal averaging is valid even when a relevant binomial slice cardinality vanishes in Fp. The elementary quadratic slice lemma established in the companion hard-pool proof requires only N(N−1) to be a unit, together with the direct boundary-slice argument. Here N≡−3 and N−1≡−4, so it applies for every p≥7. The three leftover group sizes1,3,3 are below p as well.

All leftover count vectors are retained; they are not halved by count complementation. For each interior profile Q of size2, each w, and each multi-index j with Σj_i≤2−G_w, a valid joint-parity column is

    chi_w(k) ∏_i binom(k_i,j_i)
    + (−1)^⟨w,L⟩ chi_w(n−k) ∏_i binom(n_i−k_i,j_i),

where chi_w(k)=(−1)^(Σ_i⟨w,t_i⟩k_i). The two terms couple even pool parity with odd pool parity at the complementary selection. The factor1/2 from symmetrization is absorbed in the arbitrary coefficient, since p is odd.

The right side is1 at the empty leftover vector and0 at every other known vector. This one-parameter actual-pool system closes for both placements, with all exceptional characteristics included.

## Exact finite proof and prime coverage

`good_cross_one_large_agent1.py` is a standalone Python standard-library certificate checker. It contains the exact R2/R3 gap and Laurent checks, the A94 integer Walsh/Krawtchouk kernels, A113-style affine branching, and the joint actual-pool columns just described.

At each affine node the checker either derives a forbidden zero projection, detects inconsistent affine equations, or chooses an exact row combination that annihilates every column and has nonzero origin weight. Every affine condition under which a supported row could cease to be known is explicitly included as a child branch. Thus each proof tree covers every parameter satisfying its root equations and genuine-support hypotheses.

The rational stage records all prime divisors of RREF pivots, affine-equation normalization factors, constant supported-row conditions and nonzero dual right sides. Each rational case is replayed in every one of its possible bad characteristics at least7, whenever that c is a natural mass value. All smaller-prime cases required by the line lemmas are added separately. The rational trees prove every remaining characteristic simultaneously; there is no extrapolation from finite prime experiments.

The companion JSON records the root equations, selected interior profiles, exact dual weights and child branches. The complete exact replay has923 affine cases and15,430 duals, with no unresolved leaf. The48 rational cases include two immediately contradictory c=0 branches. The case-specific exceptional sets have69 distinct primes at least7 in their union, with largest499; every one is replayed wherever its originating mass parameter is natural. The exact record for each rational case includes its own exception set.

| Branch | Rational cases | All affine cases | Exact duals |
| --- | ---: | ---: | ---: |
| Distinct active, H=1 | 21 | 394 | 5,828 |
| Distinct active, H=2 | 20 | 476 | 8,920 |
| Equal active, H=1 | 3 | 21 | 281 |
| Equal active, H=2 | 4 | 32 | 401 |
| Total | 48 | 923 | 15,430 |

Run `python good_cross_one_large_agent1.py`; add `--write-certificates` to regenerate the compact proof-tree data. The expected concluding status is `failures []`.

The checker verifies exact finite algebra and affine coverage. The coset, pairing, bounded-minority and averaging reductions are the analytic proof above and the named earlier lemmas. No complete Lean formalization is claimed for this theorem.

The full exact JSON is archived as UTF-8 base64 of gzip data. From `sims`, decode it with:

    base64 --decode good_cross_one_large_agent1_certificates.json.gz.b64 > good_cross_one_large_agent1_certificates.json.gz
    gzip -dc good_cross_one_large_agent1_certificates.json.gz > good_cross_one_large_agent1_certificates.json

SHA-256 values for both decoded forms are listed in `certificate-hashes-agent1.txt`. The standalone checker can also regenerate the uncompressed JSON with `--write-certificates`.

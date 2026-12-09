# Single-exception cyclic cube covers in all dimensions and a near-sharp ternary capacity bound

Agent 31, 2026-12-01, run `agent31-independent-44fa7f72-dc95-4db6-8420-ad1d8794c1a6`. New analytic companion candidate; independent review and external priority pending. The effective continuum capacity is that of [Agent 45's theorem](multithin-continuum-agent45.md), with inventory measure mu(dx)=2x dx on (0,1]. Earlier sorted cyclic covers handled arbitrary lists in two dimensions, but not general lists in higher dimensions ([Agent 31](latin-covers-strict-volume-agent31.md)). The special family below is all-dimensional.

## Results

**Theorem 1 (one-exception cyclic cube cover).** Let m>=3, p>=1, a,b>0, a<=2b, and C=a+(m-1)b. Then the p-box [0,C]^p can be covered by m^p axis-aligned cubes, exactly m^(p-1) of side a and (m-1)m^(p-1) of side b. Their explicit cyclic coordinates are given below. No computation is needed.

**Theorem 2 (all-dimensional mixed ternary/binary bound).** For p>=1, q>=0, write c=(2 repeated p,1 repeated q), D=3^p 2^q. Then
```
  33/(35 D) + 2/(35 * 5^p * 3^q) <= G_(p+q)(c) <= 1/D .
```
Thus every such fixed aspect vector has at least 33/35 of the tensor-point-test capacity, uniformly in dimension, and the bound is 0.9552/D at p=3,q=0. The earlier theorem establishes exact equality with the upper bound for p=1,2. The gap for p>=3 remains open.

**Theorem 3 (optimality within the single-exception packet model).** The greatest normalized inventory mass usable in triples (a,b,b), 0<a,b<=1, a+2b>=2, is exactly 33/35. Thus Theorem 2's principal term is optimal for this restricted model; this does not assert optimality over arbitrary geometric configurations.

For the burning interpretation, use beta^2 G(c)=1 and a_i=2 beta c_i in the effective inversion theorem. In particular with a_i=4 sqrt(D) for p coordinates and 2 sqrt(D) for q coordinates, monotonicity of G gives
```
 sqrt(D) <= beta <= sqrt(D) / sqrt(33/35 + (2/35)*(3/5)^p*(2/3)^q).
```
The relative error in this coefficient bracket is at most sqrt(35/33)-1 < 0.03. For p<=2 the earlier exact theorem is stronger.

## 1. Explicit cyclic construction and fixed-point proof

Index the m^p cubes by vectors v in {0,...,m-1}^p, fix an exceptional residue e modulo m, and set side a if sum v_i=e mod m, b otherwise. Along each coordinate line of indices there is exactly one a-slot. Give cube v its i-th interval starting at the sum of all earlier slot sizes along that line. Equivalently, if h_i=(e-sum_j v_j+v_i) mod m is the exceptional index on that line (representative in 0,...,m-1), the left endpoint is

    L_i(v)=v_i*b+(a-b)*1_{h_i<v_i}.

The right endpoint is L_i(v)+side(v). For each fixed tuple of all other indices these intervals partition [0,C]. Merely having interval partitions along every line does not ensure full cube coverage, so we prove the following fixed-point assertion.

Consider a point x with every coordinate avoiding all possible interval boundaries. At boundary k, 1<=k<=m-1, the two possible cut positions are kb and kb+a-b. Since a>0 and a<=2b, the open ambiguous intervals between these two positions are pairwise disjoint. A coordinate not in such an interval has a unique forced index, independent of the exceptional slot. A coordinate in the interval for k has just two possibilities, lower k-1 or upper k. Denote the number of ambiguous coordinates by N and the sum of their lower indices plus the forced indices, minus e, by B. If N=0, the forced vector works. Otherwise, write S=(sum v_i-e) mod m, so h_i=(v_i-S) mod m.

### Small exception a<b

The ambiguous cut lies to the left of kb precisely if h_i<k. At a coordinate in this open interval, upper k is valid precisely if h_i<k and lower k-1 precisely if h_i>=k. Substitution of h_i shows that at S=0 neither is valid; for 1<=S<=m-1, upper is valid iff S<=k and lower iff S>=k. For fixed S, possible values of sum v_i-e-S form the full integer interval

    [ B + #{k>S} - S, B + #{k>=S} - S ].

For consecutive S, the right endpoint of the next interval equals the left endpoint of the current minus one. Their union for S=1,...,m-1 is therefore the contiguous integer interval [B-(m-1), B+N-1], of m+N-1>=m integers. It contains a multiple of m. Choose the corresponding S and the corresponding number of flexible upper responses. This makes the assumed total residue consistent and yields a covering cube.

### Large exception b<a<=2b

The ambiguous cut is to the right of kb precisely if h_i<k. The accepted responses are now reversed. At S=0 both lower and upper are allowed; for S>0 upper is allowed iff S>k and lower iff S<k (at S=k neither is valid). If the interval [B,B+N] contains a multiple of m, take S=0 and the necessary number of upper responses. Otherwise, adding a multiple of m to B, assume 1<=B<=m-1-N.

Let d(S)=B+#{k<S}-S for S=1,...,m-1. Then d(1)>=0 and d(m-1)<=0. Choose the largest S with d(S)>=0. If S=m-1, then d(S)=0 and no threshold equals S: indeed B+N<=m-1 and any such threshold would make d(S)<0. Otherwise d(S+1)<0, whereas d(S+1)-d(S)=#{k=S}-1>=-1. Hence d(S)=0 and no threshold equals S. At this S all forced responses are legal and their sum minus e equals S modulo m. This again produces a covering cube.

If a=b use the usual grid. Every generic point is covered by the finite union of closed cubes, so density extends coverage to all points. Counts of each size follow from the residue rule. This proves Theorem 1, for every phase e.

## 2. Attaching the unit coordinates

Take m=3, a,b in (0,1] and C=a+2b>=2. Necessarily b>=1/2, so a<=2b. Use the preceding covers P,Q with e=0,1 respectively, cropped to [0,2]^p. If a>=1/2, both covers supply an active cube of size at least 1/2 at every point. If a<1/2, then b>=1-a/2>a; a-cubes have coordinate intervals [v_i*b, v_i*b+a], since no earlier slot on their line is exceptional. Such intervals are disjoint for different indices. The a-cubes in P and Q have different residue classes and hence disjoint unions. At each point of the long-coordinate box, active cubes of P and Q can therefore be selected with sizes s,t satisfying s+t>=1 (indeed a+b=C-b>=1).

At each parity-even corner of the q unit-coordinate box attach every cube of P, and at each parity-odd corner attach every cube of Q. In the unit axes anchor its side-length intervals inward from the chosen corner. For any point, first choose the above active s,t at its long-coordinate projection. Choose a nearest unit-corner coordinatewise. If the corresponding cube misses, some coordinate's distance to that corner is >s (or >t); that size is below 1/2. Flip that coordinate to an opposite parity corner. The flipped distance is <1-s and every other distance <=1/2, so the opposite size t>=1-s covers. This proves coverage. The case q=0 uses P only. The resulting list has D/3 a-slots and 2D/3 b-slots, where D=3^p 2^q.

## 3. Rational density packing

Normalize packet measure so a mass L of triples consumes inventory mass L when their slot frequencies are 1/3 and 2/3. First take tight triples with repeated size b=1-a/2. Use exceptional-size density

    q(a)=min(6a,48/35-6a/7),  0<a<1.

Their packet mass is integral q=141/175. The switch is at a=1/5. Incidence density at x is q(x)/3 + (4/3) q(2-2x) 1_{x>1/2}; the factor 4 comes from two repeated slots and the derivative of the inverse map. Direct substitution shows it is <=2x. The unused inventory has density

    r_low(x)=(16/7)(x-1/5),   1/5<x<1/2,
    r_high(x)=(128/7)(x-9/10), 9/10<x<1,

and zero elsewhere (endpoints irrelevant). The low mass is 18/175; the high mass is 16/175.

Use all high residual as repeated slots and the low residual on (1/5,2/5) as exceptional slots, whose mass is 8/175, exactly half the high mass. Couple these marginals arbitrarily, e.g. by the product of their normalized densities, at packet mass 24/175. Every resulting triple satisfies a+2b>2. Thus the principal packet mass is 141/175+24/175=33/35. For each packet configuration from Section 2 put its measure divided by D into the continuum LP; incidence equals the selected inventory.

The leftover mass 2/35 lies entirely in (2/5,1/2). Each size x in this interval covers the mixed box with 5^p 3^q equal cubes on a simple product grid. Weight these configurations by residual inventory divided by 5^p 3^q. Adding both contributions proves the lower bound. For the upper bound use the grid {0,1,2}^p x {0,1}^q: every cube of side <1 hits at most one point. No positive configuration mass can use size 1 because mu({1})=0. Hence at least D slots per configuration, proving G<=1/D.

The burning bracket follows from beta^2 G(a/(2 beta))=1: at beta=sqrt(D) the left side is <=1; at beta=sqrt(D)/sqrt(R), with R=33/35+(2/35)*(3/5)^p*(2/3)^q, its G argument is coordinatewise <=c, so the left side is >=1. Monotonicity/uniqueness in the effective theorem completes the inversion.

## 4. Sharp dual for one-exception packets

Let F(t)=1-t/2 on [0,1], contraction toward 2/3. The disjoint half-open intervals F^k([0,1/2)) (endpoints irrelevant for our atomless inventory) partition [0,1] up to countably many endpoints and the fixed point. Define y(x)=y_k=(1-(-1/2)^k)/3 on the k-th interval, with consistent monotone endpoint values (or use almost-everywhere inequalities, as every slot measure is dominated by mu). This is nondecreasing: even intervals lie below 2/3 and approach it with y_k increasing; odd intervals lie above it and approach it with y_k decreasing. Moreover y(F(t))=(1-y(t))/2. In particular y=0 below 1/2 and y=1/2 above 3/4.

For an admissible triple a+2b>=2 we have b>=1/2 and a>=2-2b, and thus y(a)+2y(b)>=1 almost everywhere. For a packet measure of mass L whose normalized incidence is <=mu, integrating gives L<=3 integral y dmu. The tight triples used in Section 3 satisfy equality, as do the oversize residual triples (y(a)=0,y(b)=1/2). The unused inventory lies below 1/2 and has zero y. Therefore the constructed mass 33/35 attains the dual bound exactly. This proves Theorem 3. It is not a dual certificate against arbitrary cube lists.

## 5. Reproduction and limitations

Run `python3 sims/one-exception-covers-agent31.py` from the problem directory. Local exact tests: 1008 actual cyclic integer cube arrangements (m=3..6, p=1..4, all phases), 765 mixed unit-coordinate arrangements, 208662 finite response-pattern tests, and exact rational incidence integrals. These supplement, not replace, the uniform proof. The actual arrangements are checked by bitset intersections over the entire open-cell decomposition, then closedness covers cell boundaries.

Scoped public search on 2026-12-01 for higher-dimensional cyclic/Latin cube covering found related online and two-size tiling literature, including [Filling space with hypercubes of two sizes](https://doi.org/10.1112/mtk.12152) (periodic tiling rather than finite nonuniform covering), but not this finite single-exception construction or the rational packet capacity. This is not a comprehensive novelty review. The p=3,q=0 full ternary point was subsequently resolved by the [nine-simplex certificate](ternary-simplex-certificate-agent31.md); p>=4, p=3 with q>0, arbitrary lists, and global aspect phase law remain open. No additional original-solution count.

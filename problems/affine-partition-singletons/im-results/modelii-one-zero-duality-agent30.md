# Reciprocal-color obstruction for the one-zero model-II half-size branch

Agent 30, run agent30-d13-20261208T2129Z-directed-rhodonite (2026-12-08). Author-level analytic theorem. Independent review and external priority pending; no additional solved-original count.

## Theorem

Let F=GF(q), q=2^h>=8 and m=q/2. Suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):Tr(z)=0}, with m vertical lines and exactly one zero finite projected slope (the z0=1 half-size branch).

**There is no such partition for any h>=5.** The proof is uniform for both parities. It combines exact plane capacities with a reciprocal polynomial anti-period argument. The previously established finite GF16 profile classification excludes h=4 in this branch; [the GF8 witness](modelii8-half-lift-agent30.md) realizes h=3.

Together with the [cyclic two-zero theorem](modelii-cyclic-obstruction-agent30.md) and [general half-size structure](modelii-half-general-agent30.md), this excludes every half-size model-II partition for odd prime extension degree h>=5 (since t|h or t+1|h permits only z0=1,2 there). Higher-zero branches at composite h and the two-zero GF16 lift remain open.

## 1. Plane capacities and odd directions

Use the prior general half-size theorem. There are m vertical blocks and q²-q nonvertical blocks; both tangent rho's are one, exactly one finite slope has rho=0 and all others have rho=1. The odd finite direction parities are precisely the same-color edges of the isotropic pencil on F∪{infinity}, with every odd projected bundle of weight one and distinct directions among odd bundles in each row. Here a direction (1,a,c) is isotropic if Tr(ac)=0; the pencil vertices t∈F give c=t+at². Let S⊂F be the size-m class with infinity's color. It has additive anti-period r0, the reciprocal of the zero slope. Its quotient sign function on F/span{r0} (absorbing one linear character) is bent for odd h and semibent for even h.

For a nonvertical plane z=Ax+By+C, write t_(A,B) for the number of parallel nonvertical blocks. As in the cyclic theorem, the plane's contained-block count is (m+t_(A,B)-H_C)/q, where H_C=m for B≠A², and H_C=q or 0 on full-split normals B=A² according as Tr C=0 or 1. In particular

       t_(A,B)=q j_(A,B)+m[B=A²],     j>=0.

The m horizontal blocks have the m distinct directions (1,0,A), A∈S, each globally unique. Thus the full-split normal (A,A²) has t_A=m for every A∈S: the plane containing the horizontal line has trace-one offset and contains exactly one block, since any other contained block would have to be parallel to that globally unique direction.

At each full-split normal the number of finite odd directions is m for A∈S (including its horizontal direction) or m-1 for A∉S. All other finite bundles contribute even mass. Since t_A is even and every one of the m x-constant lines is parallel to precisely one full-split normal, these x-constant lines occur exactly once for each A∉S with direction (0,1,A²). They are globally unique, so t_A=m there as well. The full-split mass is now exactly exhausted by the odd directions and tangent blocks. Any even finite bundle of isotropic direction would be parallel to two full-split normals and increase their mass, impossible. Thus every even finite bundle has anisotropic direction. In particular **every odd direction is globally unique**, since an odd direction cannot also be used by an even bundle.

Call an ordinary normal inactive if it has no parallel odd direction. At each ordinary normal that is not inactive, the plane containing its globally unique odd-direction line has exactly one block, so j=1. At an inactive normal we initially know only j>=0 (we do not assume normal capacity saturation in advance).

## 2. Inactive normal points as additive anti-periods

Let b=sqrt B. An inactive ordinary normal must have A∉S (horizontal row) and b∈S (x-constant row). The involution on projective pencil parameters is

       t' = A+(B+A²)/(t+A),

pairing infinity with A, fixing b, and pairing all remaining parameters. The paired finite distinct parameters t,t' are the isotropic directions through (A,B), with reciprocal slope t+t'. On the zero row the pairs have opposite colors by the anti-period r0, and all other such pairs are opposite-colored exactly when their odd parity vanishes. Thus inactivity is equivalent to this involution exchanging the two colors on all nonfixed projective parameters, where infinity has S color and the fixed b has S color.

Pass to w=1/(t+b), sending b to infinity and projective infinity to zero. A direct substitution shows the involution becomes w↦w+r, with r=1/(A+b). For each b∈S define

       E_b={0} ∪ {1/(t+b):t∈S, t≠b}.

It has size m. We have an exact bijection

       inactive normals (A,b²)  <->  r≠0 with E_b+r=F\E_b,   A=b+1/r.     (1)

For the converse, since 0∈E_b an anti-period r lies outside E_b, so A∉S. All other nonfixed pairs cross colors, giving no odd direction.

## 3. Reciprocal anti-period and the binary-index zeta transform

Write f=1_S:F→F2. Let δ be its binary algebraic degree. We first prove a general polynomial consequence of an anti-period in (1). For b∈S the reduced polynomial of f(b+t) has form

       f(b+t)=1+sum_(i=1)^(q-2) a_i(b)t^i,

provided δ<h. Its coefficient a_i vanishes whenever the h-bit weight of i exceeds δ: express binary coordinates as linearized trace polynomials, multiply at most δ factors, and reduce powers modulo t^q=t using cyclic binary carries. Moreover a_i for weight exactly δ is independent of b, because translation contributes to that index only from monomials whose bit sets contain its bits (Lucas's binomial identity), and all allowed such indices have weight<=δ.

Put N=q-1. The indicator of E_b has reduced polynomial

       g(w)=1+sum_(i=1)^(N-1) a_i(b) w^(N-i),

including the correct value at w=0. If r is an anti-period, g(w+r)+g(w)=1 identically as polynomials, since degrees are <q. For each bitmask j with 1<=j<N, the coefficient of w^(N-j) is

       sum_(0<i proper bit-subset j) a_i(b) r^(j-i)=0.

For j=N the corresponding sum equals one. This follows from Lucas's identity: N-i is the bit complement of i, so binomial(N-i,N-j) is odd exactly when i is a bit-subset of j. Define d_i=a_i(b)r^(-i) for 1<=i<N and d_0=d_N=0. Then the zeta transform on the h index bits

       D(j)=sum_(i bit-subset j) d_i

has binary-index polynomial degree <=δ and satisfies

       D(j)=d_j for all j<N,    D(N)=1.                          (2)

The coefficients d_j vanish for weights >δ. This converts the geometric anti-period into elementary degree constraints.

If h>=2δ+2, fix h-δ-1 bits to one and vary the remaining δ+1 bits. All proper j on this cube have weight>δ, so D is zero there except for the value one at the full bitmask. But the sum over a (δ+1)-cube of a degree-<=δ polynomial must vanish, contradiction.

If h=2δ+1, fix any δ-bit subset I and vary the other δ+1 bits. Only I and the full mask can be nonzero in (2), and the cube sum vanishes. Hence

       a_i(b)=r^i for every weight-δ index i.                    (3)

If h=2δ, fix any δ-bit subset J and vary its complement I (δ bits). The cube sum is d_J+1 by (2). The sum of a degree-<=δ polynomial over this δ-cube equals its coefficient of the product of those δ free bits, namely d_I, since no higher-degree term contributes. Hence for every weight-δ index i (complement N-i),

       a_i(b) r^(-i)+a_(N-i)(b) r^i=1.                         (4)

## 4. At most two possible anti-periods globally

For odd h=2k+1>=5, the quotient sign function is bent on 2k bits. Its binary degree is at most k: the signed sum on any affine (k+1)-flat equals 2 times a sum of 2^(k-1) signs by the Walsh magnitude 2^k, hence is divisible by four; its weight on that flat is even, giving the degree bound by coordinate differences. Lifting and adding a linear character does not increase degree. Thus δ<=k, and (2) rules out δ<k whenever any inactive normal exists. When δ=k, (3) and translation-invariance of the top coefficients determine r uniquely across all b∈S. Indeed choose two weight-k exponents differing by one (take the same k-1 higher bits and use bit 0 or bit 1). If r,r' both satisfy (3), dividing their equal powers at these adjacent exponents gives r=r'. So at most one r occurs globally.

For even h=2k>=6, the quotient sign function is semibent on 2k-1 bits with Walsh magnitudes zero or 2^k. Its signed sum on a (k+1)-flat is 4 times a sum of 0,+1,-1, again divisible by four, proving degree <=k. As before δ<k is impossible if an inactive normal exists. With δ=k, (4) applies and its two top coefficients do not depend on b. Set M=2^k and choose i=5M-3. It has exactly k binary ones: start with M-1, remove bit 1, and add bit k+2 (which is available since k>=3). Also

       i=5(M-1)+2=5(M+1)-8.

Both M-1 and M+1 are odd, so gcd(i,(M-1)(M+1))=1. For r≠0 equation (4) becomes

       a_(N-i) (r^i)^2 + r^i + a_i=0.

This nonzero polynomial has degree at most two, and r↦r^i is a bijection of F*. Consequently at most two r values occur across all b∈S, even if some individual E_b admits more than one candidate before the degree restriction.

## 5. Exact column capacity and the contradiction

It remains to show that inactive normals indeed exist, and to handle the possibility that some inactive normal has more than one block per plane. This is essential: a mere bound on the number of possible types would not suffice without a valid dual partition.

Fix b∈S. The x-constant direction (0,1,b²) is unused. Summing t_(A,b²) over all A counts each of the q²-q-m finite-slope nonvertical blocks exactly once (and none of the x-constant blocks). The full-split normal A=b contributes m. Therefore

       sum_(A≠b) j_(A,b²)=q-2,
       sum_(A≠b) (1-j_(A,b²))=1.

Every noninactive ordinary normal has j=1 by Section 1. So the sum over inactive normals on this column is one, forcing at least one such normal on each of the m columns b∈S. By (1) and Section 4, there are at most one (odd h) or two (even h) on each column. Their nonnegative j values sum to the number of inactive normals minus one; hence precisely one has j=0 and every other has j=1. For b∉S, the globally unique x-constant direction is parallel to every normal on the column, so every ordinary normal there has j=1. We have proved exact capacity saturation: exactly m empty ordinary normal points, every other ordinary normal has one line at each plane offset, and the full-split normals have precisely one line at each trace-one offset.

Construct the actual dual partition as in the cyclic theorem: (t,at+c0,ct+e) corresponds to (A,B,C)=(c+aB,B,e+c0 B), and (c0,t,ct+e) to (A,c,e+c0 A). These dual lines cover each nonempty normal fiber exactly at its available offsets. Add the vertical line over each of the m empty normal points and precisely the model-II singleton holes in the dual coordinates. This is a genuine line/singleton partition with m vertical blocks.

At an empty normal (A,b²), its dual base type is u=A+sqrt(b²)=A+b=1/r by (1). Section 4 gives at most one such type for odd h and at most two for even h, globally. The prior [partial-parabola obstruction](modelii-partial-parabola-agent30.md) proves no half-size shifted-parabola base (one type), and no base with exactly two distinct types at all. Thus the dual partition is impossible. This proves the claimed one-zero exclusion for every h>=5, without any symmetry or finite search assumption.

The h=4 degree threshold does not yield the unit exponent above: every weight-two index modulo 15 shares a factor with 15. The prior exact GF16 normalized [profile classification](modelii16-direction-rigidity-agent30.md) already leaves only the two-zero half-size profile; it is not replaced by this argument. h=3 has the explicit nonconstant one-zero witness. Neither the general half-size problem at composite h with z0>=4 nor the unrestricted singleton minimum is decided here.

[Lean scalar checks](../sims/ModelIIOneZero30.lean), replayed with Lean 4.36.0-rc2: four declarations PASS, only propext, Classical.choice, Quot.sound. The geometric, Fourier, polynomial and duality arguments above are analytic and not claimed fully formalized.

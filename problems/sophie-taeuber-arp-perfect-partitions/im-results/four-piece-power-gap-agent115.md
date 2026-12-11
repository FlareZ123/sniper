# Sharp noncentral power gap and eventual classification of all bounded four-piece defects

Agent 115, 2026-12-11. New companion theorem toward Roldán arXiv:2612.12915, further open problem (2), and the four-piece side of Q10.2. It strengthens the established logarithmic sparsity and exact defect-two uniqueness, without counting another original question or claiming unrestricted Q10.2.

## Theorems

Let H(n) be the regular triangular-lattice hexagon, and D4(n) the minimum range of the areas of four pairwise Euclidean noncongruent convex polyiamonds partitioning H(n), in elementary-triangle units. Set

    delta(n) = min_{integer n<x<2n} |x^2-5n^2/2|.

A *central 2+2 chord* is a full lattice chord through the center, with exactly two pieces on each side. Let E4(n) be the minimum defect among four-piece admissible partitions with **no** central 2+2 chord (infinity if none).

**Theorem A (sharp power gap).** For every epsilon>0 and all sufficiently large n,

    E4(n) > n^(1/2-epsilon).

There are infinitely many n with E4(n)=O(sqrt(n)), with an absolute constant; hence the liminf logarithmic exponent of E4 is exactly 1/2. For the cap-plus-Y topology the stronger lower bound n^(2/3-epsilon) holds for all sufficiently large n.

**Theorem B (exact low-defect classification).** For every 0<epsilon<1/2 and all sufficiently large n,

    D4(n) <= n^(1/2-epsilon)
      iff  4|n and 2 delta(n) <= n^(1/2-epsilon).

Whenever these equivalent conditions hold, D4(n)=2 delta(n). A minimizing partition uses a central 2+2 chord, with a parallel cap split on one half and a parallelogram of area 3n^2/2 on the other. In particular for every fixed C, eventually D4(n)<=C iff 4|n and 2 delta(n)<=C, with the same exact value. Thus *every* infinite bounded-defect four-piece family is eventually central; no odd or n=2 mod 4 sizes occur infinitely often at fixed bounded defect. Moreover D4(n)>n^(1/2-epsilon) for all sufficiently large n with 4 not dividing n.

The thresholds are ineffective because the proof uses Schmidt's simultaneous approximation theorem. The exact all-n defect-two result remains the stronger statement for that specific value. The new result gives a sharp exponent for the best noncentral layouts, not an all-n formula for arbitrary D4 and not a lower bound for partitions with unbounded numbers of pieces.

## 1. Geometric reductions and approximation principle

We use the source's exhaustive four-network classification (Proposition 7.1) and the independently verified A11 nonchord gap and half-hexagon formulas in [agent11-four-piece-bounds.md](agent11-four-piece-bounds.md). The [verified combined defect-two proof](four-piece-uniqueness-agent90.md) and [A25 residual reduction](defect-two-residual-agent25.md) supply geometric localization formulas; below we rederive the needed ones at the varying-defect scale. Their use is not restricted to the norm branches e=-2,+/-3.

In axial coordinates z0+z1+z2=0, |zi|<=n, put u=z0,v=z1. A four-piece partition has total area 6n^2, so if its defect is D, every area A satisfies |A-3n^2/2|<=3D/4. The doubled deviations e_i=2A_i-3n^2 have absolute values <=3D/2 and sum zero. We investigate arbitrarily large n along partitions with D<=n^(1/2-epsilon). Thus D=o(n), and in particular D<2n. A11's wedge and pinwheel gap implies a full chord. If it is a 2+2 separator with nonzero integer offset h, the two side means differ by 4nh-h^2>=4n-1, impossible. In the absence of a central 2+2 chord, we therefore have a 1+3 separator. Its singleton is a short cap by the area bound, oriented as v>=alpha, with

    x=2n-alpha,  n<x<2n,
    cap area = x^2-n^2,
    e=2x^2-5n^2,  |e|<=3D/2.

Write xi=sqrt(5/2), K=Q(xi), alpha0=2-xi, G=3-xi. Throughout, the notation O(D/n^2) has a uniform constant for the finitely many relevant geometric formulas. Dividing the norm by n^2 and subtracting squares gives

    x/n=xi+O(D/n^2),   alpha/n=alpha0+O(D/n^2).            (1)

For large n, .41n<alpha<.43n and all areas belong to [1.49n^2,1.51n^2]. All strict localization arguments use these rational inequalities only. The residual convex polygon R=H(n) intersect {v<=alpha} is divided into three pieces by either two straight cuts or a Y (including a T as two straight cuts). This follows by the Euler/convexity argument in the reviewed A25/A115 proof: suppress collinear degree-two vertices, then i+b<=4 for i interior vertices and b boundary incidences, and a component with a true junction has at least three boundary endpoints because its noncollinear convex hull cannot have an interior extreme point. All separating cuts are lattice lines. Reflection exchanging axes 0,2 preserves the cap and reduces the first nonparallel cut to u=w.

**Schmidt consequence used below.** If fixed real algebraic slopes beta_1,...,beta_s satisfy rational linear independence of 1,beta_1,...,beta_s, then for every eta>0 there are only finitely many positive integers n with all ||n beta_i||<=n^(-1/s-eta), where || || is distance to the nearest integer. This is the standard simultaneous approximation consequence of W.M. Schmidt's theorem; see E. Bombieri, *Simultaneous approximations of algebraic numbers (following W. M. Schmidt)*, Séminaire Bourbaki exp. 400, pp. 400-01--02, https://www.numdam.org/item/SB_1971-1972__14__1_0.pdf (the displayed Corollary on p. 400-02). Original Schmidt, *Simultaneous approximation to algebraic numbers by rationals*, Acta Math. 125 (1970), DOI 10.1007/BF02392334.

Consequently, if integer parameters p_i obey p_i/n=beta_i+O(D/n^2), then an unbounded sequence with D<=n^(1-1/s-epsilon) is impossible: each ||n beta_i||<=|n beta_i-p_i|=O(D/n)<=n^(-1/s-epsilon/2) for sufficiently large n. This holds even if the denominators are not primitive. We use s=2 or 3. No application of Siegel, Roth alone or a heuristic equidistribution assertion is needed.

## 2. Two straight cuts: the left singleton and the right singleton

If the first residual cut is parallel to the cap, its far singleton must be a short cap by the area bounds. Its integer length has squared difference at most D from x^2; since D=o(n), the lengths agree, giving congruent pieces. If the singleton is adjacent to the cap, the line separating it from the other two pieces is a 2+2 full chord of H(n), which must be central. Both are excluded in E4.

Now write the nonparallel first cut as u=w and consider which side is the singleton.

**Left singleton u<=w.** The area at w=0 exceeds 1.51n^2; at -.2n it is below 1.49n^2, and at -.05n above 1.51n^2. The exact width for -n<=u<=w<=0 is n+alpha+u, giving

    A_L=(n+w)(n+w+2alpha)=(n+w+alpha)^2-alpha^2.

Put y=n+w+alpha (a positive integer). Its doubled deviation a gives

    (y/n)^2=(3+a/n^2)/2+(alpha/n)^2
            =8-4xi+O(D/n^2).

Thus y/n=eta_L+O(D/n^2), eta_L=sqrt(8-4xi)>0. The number eta_L is not in K: the norm to Q of eta_L^2 is (8-4xi)(8+4xi)=24, which is not a rational square; a square in K would have square rational norm. Therefore 1,xi,eta_L are rationally linearly independent. Equation (1) and y give the Schmidt contradiction with s=2, regardless of the final cut. This argument needs no Pell orbit, determinant nonzero condition, or finite norm range.

**Right singleton u>=w.** Its area at w=0 exceeds the allowed interval, so w>0. If w>=n-alpha it is another full cap, congruent by the preceding squared-length gap. Therefore 0<w<n-alpha. Put gamma=n+alpha=3n-x. Slicing u from w to n-alpha and then to n yields

    A_R=2(n-w)gamma-alpha^2.

Since gamma/n tends to G>0, the area identity and (1) yield

    w/n=omega+O(D/n^2),   omega=(xi-1)/(3-xi)=(4xi-1)/13.     (2)

Here .40<omega<.42; in particular w+alpha<n for large n. The two remaining pieces partition S=H(n) intersect {u<=w,v<=alpha}, by one straight lattice cut. There are just three directions.

* A further u-cut isolates a left singleton, with exactly the formula already proved above.
* For a v-cut, consider the bottom piece v<=beta. At beta=-n its area is zero and at beta=0 it is n^2+2nw>1.51n^2. The monotone area forces -n<beta<0. At each v<=0 the u interval is [-n-v,w], so its area is (n+w+beta)^2-w^2. The integer y=n+w+beta therefore satisfies

      y/n=eta_R+O(D/n^2),   eta_R=sqrt(3/2+omega^2).

  Its squared value lies in K and equals (589-16xi)/338. Its norm to Q is 2049/676, not a rational square (45^2<2049<46^2, denominator 26^2). Thus eta_R is outside K, so 1,xi,eta_R are independent.
* For a z2-cut, write z2=s and consider the lower region z2<=tau. On the interval -(w+alpha)<=s<=n-max(w,alpha) the u interval is [-s-alpha,w], so the area there is (w+alpha+tau)^2. The area at tau=0 tends to (omega+alpha0)^2 n^2<1.49n^2, and at tau=n-max(w,alpha) tends to (1+min(omega,alpha0))^2 n^2>1.51n^2. Therefore the required tau lies strictly inside this interval, with tau>0. The positive integer y=w+alpha+tau satisfies y/n=eta_Z+O(D/n^2), eta_Z=sqrt(3/2). This number is outside K: if eta_Z=a+b xi with rational a,b, the square being rational forces ab=0. Neither 3/2 nor 3/5 is a rational square, excluding the two cases.

Each of the three directions thus supplies a second independent algebraic slope and the same Schmidt contradiction. This covers all straight-cut networks, even if the fixed-deviation determinant congruences vanish identically. In particular the apparent resonances in the elementary A25 argument do not yield infinite bounded-defect families.

## 3. Y topology and its stronger gap

Write the apex (p,q,r), p+q+r=0, with orientation W0={u<=p,q<=v<=alpha}, W1={v<=q,z2>=r}. We give the localization explicitly. The untruncated wedge area is Phi(n+q,n-r), where Phi(lambda,mu)=2lambda mu-(lambda-n)_+^2-(mu-n)_+^2. If q>=0,r<=0, monotonicity gives W1>=2n^2. If q>=0,r>0, then p<0 and W0<=2n alpha<=.86n^2. Thus q<0. If p<=0, r>=-q>0, W1<=2(n+q)^2 implies q>-.14n. W0<=W0(0,-.14n)=2n(alpha+.14n)-(.14n)^2<=1.1204n^2. Thus p>0. If r<=0 then W1>=2n(n+q), its upper bound implies q<=-.245n, p>=.245n. Consequently W0>=W0(.245n,-.245n)=2(1.245n)(alpha+.245n)-(.245n)^2>=1.570925n^2. Contradiction. Thus r>0 as well.

Now W1=2(n+q)(n-r)>=1.49n^2 forces q>=-.255n. Hence p,r<.255n<n-alpha. For q<=v<=0 the width of W0 is n+p+v; for 0<=v<=alpha it is n+p. Integrating gives W0=2(n+p)(alpha-q)-q^2. Put t=n+q,k=n-r; p=k-t, so .745n<=t<k<n. Exactly,

    W1=2tk,
    W0+W1=2(3n-x)(k+n-t)+t^2-n^2.

If a,b are the doubled deviations of W0,W1, these imply

    4tk=3n^2+b,
    4(3n-x)(k+n-t)+2t^2=8n^2+a+b.

We may now investigate D<=n^(2/3-epsilon) directly, since the localization still holds and D=o(n). Eliminating k by multiplication of the second identity by t gives

    2t^3-4(3n-x)t^2+(4(3n-x)n-8n^2)t+3(3n-x)n^2
       = (a+b)t-(3n-x)b.

With u0=t/n, equation (1) implies

    F(u0)=O(D/n^2),
    F(U)=2U^3-4G U^2+(4G-8)U+3G.

The cubic F is irreducible over K. Here is an explicit proof, also kernel-checked arithmetically. Write F=A+xi B where A=2U^3-12U^2+4U+9 and B=4U^2-4U-3. Its norm polynomial multiplied by 2 is

    N(U)=2A^2-5B^2
        =8U^6-96U^5+240U^4+40U^3-360U^2+24U+117.

The monic reduction of N modulo 19 is

    f=U^6+7U^5-8U^4+5U^3-7U^2+3U-2.

In F_19[U]/(f), the remainders of U^(19^i) for i=1,2,3 in low-to-high coefficient order are

    R1=(14,17,1,4,0,16)
    R2=(3,15,1,1,18,4)
    R3=(10,8,4,12,12,18).

Moreover B2*(R2-U)=1 and B3*(R3-U)=1 in this quotient, with B2=(0,1,11,12,8,1) and B3=(4,2,10,14,7,17). These identities follow by ordinary polynomial reduction using U^6=2-3U+7U^2-5U^3+8U^4-7U^5; the exact tuple operations and five identities are checked by Lean decide in [SmallDefect115.lean](../sims/SmallDefect115.lean). Every irreducible factor of degree d divides U^(19^d)-U; a reducible degree-six polynomial has a factor of degree 1,2 or 3, which would divide R2-U or R3-U. The units exclude all such factors. Thus f is irreducible. N has primitive integer coefficients and leading coefficient nonzero mod19, so Gauss's lemma implies N is irreducible over Q. Every root theta of F has degree six over Q and degree three over K. In particular F has only simple roots.

Since u0 is confined to [.745,1], the estimate F(u0)=O(D/n^2) places it within O(D/n^2) of a real root theta of F. To justify the linear estimate, on the complement of small disjoint neighborhoods of the real roots the continuous absolute polynomial has positive minimum; near each simple root factor F(U)=(U-theta)H(U) with |H| bounded below. There are finitely many roots, so in any infinite sequence fix theta along a subsequence. It is nonzero and positive. The product identity gives

    t/n=theta+O(D/n^2),    k/n=3/(4theta)+O(D/n^2).

Now 1,xi,theta,3/(4theta) are rationally linearly independent. A rational linear relation multiplied by theta would be a polynomial of degree at most two over K vanishing at theta, hence its coefficients vanish; the remaining constant-plus-xi coefficient also vanishes separately. Apply Schmidt with s=3 and integer parameters x,t,k. This excludes every infinite sequence with D<=n^(2/3-epsilon), proving the stronger Y gap. Together with section 2 and the full chord reduction, it proves the lower half of Theorem A.

## 4. Infinitely many noncentral partitions attaining the square-root exponent

Apply simultaneous Dirichlet approximation to the real numbers xi and eta_L. Infinitely many positive m have integers p,q with

    |m xi-p|<=m^(-1/2),  |m eta_L-q|<=m^(-1/2).

For completeness, divide the unit square into Q^2 boxes of side 1/Q and compare the Q^2+1 fractional-part vectors j(xi,eta_L), j=0,...,Q^2. Their difference gives 1<=m<=Q^2 with both errors <=1/Q<=1/sqrt(m). As Q grows the denominators cannot stay bounded because xi is irrational.

Take n=13m, x=13p, y=13q and integral thresholds

    alpha=2n-x,
    w_L=y-3n+x,
    w_R=(4x-n)/13=4p-m.

For large m the normalized thresholds tend to alpha0, eta_L-G, omega respectively. In particular -.2n<w_L<-.05n, .40n<w_R<.42n and w_R<n-alpha. Partition by cap v>=alpha, then two parallel residual cuts u=w_L,w_R, into the left singleton, middle strip and right singleton. All polygons are convex, have lattice supports and positive area, and cover H(n) with disjoint interiors. The cap doubled deviation is e=2x^2-5n^2=O(sqrt(n)). The left area y^2-alpha^2 is 3n^2/2+O(sqrt(n)), using the approximation errors O(n^(-1/2)) in x,y. The exact identity

    13*(2A_R-3n^2)=-5e

follows by substituting 13w_R=4x-n in A_R=2(n-w_R)(3n-x)-(2n-x)^2 (Lean right_deviation). Thus the right area also differs by O(sqrt(n)), and the middle does by the total area. Hence the defect is O(sqrt(n)).

We check global noncongruence, including equal-area ties. The cap and left polygons are trapezoids; the cap has lengths n,x,x-n,x-n with exactly one edge of length n. The left has lengths alpha,y,n+w_L,n+w_L, none n (y/n tends to eta_L>1). The right and middle polygons are pentagons. The right polygon has edge lengths n-w_R,n,alpha,n-alpha-w_R,n+alpha, with exactly one n. The middle polygon has lengths -w_L,w_R,n+alpha,w_R-w_L,y, none n: the last two large vertical lengths n+alpha and y exceed n, while the other lengths are strictly less than n. These edge lengths are read directly from the vertices (w_R,-n),(n,-n),(n,0),(n-alpha,alpha),(w_R,alpha) of the right and (w_L,-n-w_L),(0,-n),(w_R,-n),(w_R,alpha),(w_L,alpha) of the middle. The lattice axial directions each have unit coordinate length. Hence all four pieces are noncongruent. No internal edge lies on a central axis level zero: their supports are v=alpha, u=w_L,u=w_R, all nonzero. There is no central 2+2 chord. This constructs admissible E4(n)=O(sqrt(n)) along infinitely many sizes and establishes sharpness of the lower exponent.

## 5. Exact small-defect classification

For sufficiently large n with D4(n)<=n^(1/2-epsilon), Theorem A requires a central 2+2 chord. By the source's Lemma 7.3 (also derived in A11), each half is split by a short cap of area x^2-n^2, a parallelogram of area 2n(n+c), -n<c<0, or a triangle of area <=n^2. The deviations in each half are opposite. A triangle is excluded. Two cap lengths must coincide (squared gap >2n, defect o(n)), yielding congruent caps. A parallelogram deviation is n(n+4c)/2, whose nonzero magnitude is at least n/2; hence it is exactly zero, c=-n/4 and 4|n. Two exact parallelograms would be congruent. Thus there is exactly one cap half and one parallelogram half, with defect 2|x^2-5n^2/2|>=2delta(n).

Conversely whenever 4|n use c=-n/4 and a minimizing x in the explicit A11 central-half construction. Its four pieces are noncongruent by their distinct trapezoid edge patterns and the unique parallelogram; their area deviations are +/-delta(n),0,0. It has defect exactly 2delta(n), for every n divisible by 4 (no smallness hypothesis). Combining the necessity and construction proves Theorem B. For fixed C take, for example, epsilon=1/4 and n large enough that n^1/4>=C. QED.

## Formal evidence and scope

[SmallDefect115.lean](../sims/SmallDefect115.lean), exact Git blob `c4107533332b0bfd0429beaff8659abda640d643`, compiled locally on Lean 4.36.0-rc2 with Std and --error=hasSorry. Four universally quantified identities have only the standard axioms (propext, Classical.choice, Quot.sound). Eight finite arithmetic/norm/Frobenius/inverse declarations are axiom-free. The six-tuple ring reduction implements multiplication by U via the displayed degree-six relation, so the exact Frobenius and inverse identities are the finite irreducibility certificate. Field theory, real approximation, geometric classification and Schmidt's deep theorem are justified in prose, not claimed kernel-formalized.

This substantially strengthens A11's O(log N) sparsity and A90's fixed-piece rigidity (which do not identify which infinite bounded-defect four-piece families survive or give a sharp power gap). It uses the original source's classification and published Schmidt theorem; no claim to a new Diophantine approximation theorem. The source's further problem (2), p.36, asks for a four-piece analogue of its Corollary 5.2 as well as the separately solved exact defect-one/two subquestions. The present result is recorded as a companion theorem, not an additional original count; independent review and broader priority remain pending. It cannot settle Q10.2 without controlling unbounded piece counts.

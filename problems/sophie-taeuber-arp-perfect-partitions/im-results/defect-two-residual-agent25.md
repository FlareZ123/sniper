# Four-piece defect-two uniqueness: exact residual reduction to one Pell-cubic branch

Agent 25, 2026-12-11. New substantial partial theorem, not a complete answer to Roldán's uniqueness question. Depends on A11's no-nonchord-small-defect/central split results, independently reconstructed and ACCEPTed in [review-agent25-three-candidates.md](review-agent25-three-candidates.md). Original open item (2) of arXiv:2612.12915v1 p.36. The known positive Pell family is n=2m, x^2-10m^2=1 (m even); it is not counted anew.

**Theorem.** For n>=2 outside that positive Pell family, D4(n)=2 holds if and only if there is an index j>=1 with
    (x_0,n_0)=(1,1),
    (x_{j+1},n_{j+1})=(721x_j+1140n_j,456x_j+721n_j),
    n=n_j,
and integers t,k satisfying
    0<t<k<n,
    4tk=3n^2+1,
    2(3n-x)(k+n-t)+t^2=4n^2+1.                (1)
Equivalently t is a root of
    F(t)=2t^3-4gamma*t^2+(4gamma*n-8n^2-2)t+gamma(3n^2+1),
    gamma=3n-x,
with k=(3n^2+1)/(4t) integral and t<k<n. Every solution of (1) gives a genuine four-piece partition with exactly defect 2 and distinct shapes (one cap trapezoid, one pentagon, one parallelogram, one hexagon). Thus the remaining question is purely an integral-point problem on three explicit quadrics, not a search over geometric partition types.

The exact finite program [pellcubic_agent25.py](../sims/pellcubic_agent25.py) excludes the first 512 positive indices of this residual sequence (last n has 5373 bits). This is finite evidence only. There is NO proof that later indices fail. The analytic reduction and finite small-n geometry checks are the contributions.

## 1. Coordinates and prior reduction

H={z0+z1+z2=0, |zi|<=n}. Set (u,v)=(z0,z1). Area in unit triangles is twice axial coordinate area. By A11's independent proof, a defect-two partition for n>=3 has a full chord. A 2+2 split can only be central and yields the known positive Pell family. A 1+3 singleton must be a short cap; by symmetry take v>=alpha, x=2n-alpha, s=n-alpha, gamma=n+alpha=3n-x. The cap area x^2-n^2 has doubled deviation e=2x^2-5n^2 from mean 3n^2/2. Off the positive family the only possible norms are e=-2 at even n and e=+/-3 at odd n. At e=+3 the other three doubled deviations must all be -1; at e=-3 all +1. At even e=-2 the residual doubled deviations are a permutation of (2,0,0) or (2,2,-2), because the four integral deviations sum zero and the total range is 2. For even e=-2, n=2m with m odd: x^2=10m^2-1 excludes m even modulo 8, x odd.

Let R=H intersect {v<=alpha}. A three-piece convex partition of any convex lattice polygon is two straight cuts (one of the three pieces is isolated by a full chord of that polygon), or a single Y. Proof: internal network with i interior vertices E=i+2, b boundary incidences, i+b<=4. All interior sectors <=180 degrees, so all extreme hull corners of each connected internal component are on the boundary. A component containing an interior vertex has at least three distinct boundary endpoints. Thus i<=1; i=1 yields three rays, T or Y; i=0 yields two full chords. This argument also handles endpoints at polygon corners. For a chord subdivision first isolate one of the three residual pieces, then split the rest by one straight chord.

For n>=13, alpha/n lies between .41 and .43: directly square the bounds 1.57n<x<1.59n using |e|<=3. Every piece area lies between 1.49n^2 and 1.51n^2 (absolute deviation <=1.5). These rational margins will localize the area formulas without assuming an asymptotic geometric picture.

## 2. Exclude every residual chord subdivision

A first chord of R parallel to the cap is either a second full cap singleton (same length x, since adjacent legal squared lengths differ by more than 2, hence congruent), or isolates a strip between the two parallel full chords of H. In the latter case the second full chord splits H 2+2, so must be central and belongs to the already classified positive family. A bottom singleton including a full half of H is much too large. Thus rotate by the reflection fixing v to take the first residual cut u=w.

If its singleton is the right side, necessarily w>0 (at w=0 the right area 2n*gamma-alpha^2>1.51n^2). If w>=s the cap condition is redundant and this is again a congruent full cap. If 0<w<s, integrating the vertical width gamma up to s and then 2n-u to n gives right area B=2(n-w)*gamma-alpha^2. For its doubled deviation e_B, reduction modulo gamma gives gamma divides 5n^2+e_B because alpha=gamma-n. The Pell equation also gives 13n^2-e=2gamma(3n+x). Consequently gamma divides the nonzero integer 13e_B+5e. For the three cases e=+3,-3,-2 its absolute value is respectively 2,2, or one of 10,16,36. Since gamma>1.41n, n<=25. This right-singleton argument applies to a later u-parallel split as well, because its right region is unchanged by truncating on the left.

For a left singleton, w<0 (at w=0 left area n(n+2alpha)>1.51n^2). The area formula is
    A=(n+w)(n+w+2alpha)=(n+w+alpha)^2-alpha^2.
At w=-.2n it is <=1.328n^2, at w=-.05n it is >=1.6815n^2. Therefore -.2n<w<-.05n. For odd e=-3, the residual area (3n^2+1)/2 is 2 or 6 mod8, alpha odd, so A+alpha^2 is 3 or 7 mod8, not a square. For even e=-2, A0=3n^2/2=6m^2 is 6 mod8 and alpha odd. Among A0-1,A0,A0+1 the only possibility with A+alpha^2 square mod8 is A=A0+1, i.e. e_A=2. For odd e=+3 we have e_A=-1.

Set d=n-w (n<d<1.2n). The left area equation modulo d yields
    d divides 21n^2-8nx-e_A,                         (2)
since n+w=2n-d and 2A=3n^2+e_A. The remaining polygon S=H intersect {u>=w,v<=alpha} must be cut by one more chord. If u=constant, its right region is the above right singleton; excluded for n>25. For the other two directions the following exact formulas hold.

* v=beta: bottom region at beta=-n-w has area (n-w)^2-n^2<=.44n^2, while at beta=0 it has area 3n^2-(n+w)^2>=2n^2. So -n-w<beta<0. Its area is B=(2n+beta)^2-n^2-(n+w+beta)^2 =d(3n+w+2beta)-n^2. Thus d divides 5n^2+e_B.
* z2=tau: lower region at tau=-w-alpha has area d^2-alpha^2<=1.272n^2; at tau=0 its area d(n+w+2alpha)-alpha^2>=1.6361n^2. Thus -w-alpha<tau<0. Its area is C=d(n+w+2alpha+2tau)-alpha^2. Reducing the doubled deviation equation gives d divides 16n^2-8nx+e+e_C. Subtract this from (2) and use e+e_A+e_B+e_C=0 to get d divides 5n^2+e_B (where B is the other piece).

The localization inequalities use only alpha/n in [.41,.43] and w/n in [-.2,-.05]. The formulas follow by slicing: for the bottom v cut the removed corner below beta is a triangle of side n+w+beta; for the z2 cut integrate twice the width n+tau+alpha before the threshold -w-alpha and the constant width d afterwards. No other cut orientation exists.

Now square (2) using 2x^2=5n^2+e, then eliminate 5n^2 modulo d using 5n^2+e_B. Explicitly
    (21n^2-e_A)^2-(8nx)^2
      =281n^4-(42e_A+32e)n^2+e_A^2.
Multiply by 25 and reduce modulo d. This proves
    d divides 281e_B^2+(210e_A+160e)e_B+25e_A^2.     (3)
For e=3,e_A=e_B=-1 this integer is 36. For e=-2,e_A=2,e_B=-2,0,2 it is 1024,100,1424 respectively. Each is nonzero, so n<=1424 in the even case, n<=36 in the odd-positive case. These two determinant identities are independently checked in HexReview25.lean.

Small arithmetic is exact: the inverse Pell transform (x,n)->(19x-30n,19n-12x) preserves e and, for n>=15 and |e|<=3, gives positive x' and 0<n'<n (square the inequalities, using n^2>=225). Thus all positive solutions descend to n<=14. Exact kernel-checked seed table in HexFinite25.lean: e=-2: (n,x)=(2,3); e=3: (1,2),(5,8); e=-3: (1,1),(7,11). Multiplication by the inverse transform's inverse yields all orbits, strictly increasing in n. Hence the right-singleton n<=25 cases are n=2,5,7; the e=3 left case n<=36 is only n=5 (besides n=1); the e=-2 left cases n<=1424 are n=2,74. At n=74,x=117,alpha=31, required A=A0+1 yields A+alpha^2=9176, strictly between 95^2 and 96^2. It cannot be square. All n<13 possible norms give n2,5,7. The exact finite kernel checks below exclude every residual chord subdivision there. This finishes ALL residual chord types.

## 3. Y localization and exact equations

Use cyclic orientation of wedges (zi<=p_i,z_{i+1}>=p_{i+1}); opposite orientation is isometric via reflection swapping axes 0,2. Let apex (p,q,r), p+q+r=0. R has z1<=alpha. The wedge W1={z1<=q,z2>=r} is unaffected by removing the cap, and its area is Phi(n+q,n-r). We claim p>0,q<0,r>0,p<s for n>=13.

If q>=0 and r<=0 then W1>=2n^2, impossible. If q>=0,r>0 then p<0 and W0<=W0(p=0,q=0)=2n alpha<=.86n^2. Thus q<0. If p<=0, then r>=-q>0, W1=2(n+q)(n-r)<=2(n+q)^2; W1>=1.49n^2 gives q>-.14n. Therefore W0<=W0(p=0,q=-.14n)<=1.1204n^2. Thus p>0. If r<=0 then p>=-q, W1>=2n(n+q) by monotonicity in r, so q<=-.245n. Consequently W0>=W0(p=.245n,q=-.245n) >=1.570925n^2 by the sliced formula below, impossible. Thus r>0. Now W1=2(n+q)(n-r)>=1.49n^2 implies q>=-.255n. Hence p< -q<=.255n<s and r< -q<=.255n. All these real comparisons are valid even if the comparison points are not lattice points, because wedge area is monotone in each threshold.

In this region, W0={u<=p,q<=v<=alpha} has vertical width n+p+v on q<=v<=0 and n+p on 0<=v<=alpha (using the horizontal coordinate u as the width), giving
    W0=2(n+p)(alpha-q)-q^2.
W1=2(n+q)(n-r). Set t=n+q,k=n-r, so p=k-t, 0<t<k<n. Then
    W1=2tk,
    W0+W1=2gamma(k+n-t)+t^2-n^2.                  (4)
For e=+3 odd n, all residual areas (3n^2-1)/2 are odd, but W1 even. Impossible.
For e=-2 even n=2m (m odd), W1 must be A0=6m^2 even (others allowed odd), so tk=3m^2, t,k odd. Then q odd and W0 odd by its formula. The two other residual deviations must be 0,+1 (not all odd), hence W0=A0+1. Formula (4) gives
    2gamma(k+n-t)+t^2=4n^2+1.
But x^2-10m^2=-1 forces x divisible by 3 and m not divisible by 3 (squares modulo 3); gamma=6m-x is divisible by 3. Reducing the last equation gives t^2=2 modulo 3. Contradiction.

For odd e=-3, all W_i=(3n^2+1)/2; (4) gives exactly (1). Here t,k are odd because tk=(3n^2+1)/4 is odd. Each prime divisor l of tk satisfies l≠2,3 and 3n^2=-1 mod l, so -3 is a square modulo l. Elementary justification without quadratic reciprocity: (-1+3n)/2 modulo l is a nontrivial cube root of unity, since (3n)^2=-3; it solves z^2+z+1=0, and l≠3 excludes z=1. Hence l=1 mod3. Thus t=k=1 mod3. Modulo 3 the norm e=-3 gives x^2=n^2; n≠0 mod3 since otherwise x divisible3 and e divisible9. Reducing the second equation of (1) gives xn=n^2 mod3, hence x=n mod3.

By the seed descent, positive odd negative norm solutions are orbits of (1,1) and (11,7) under (19x+30n,12x+19n); this transform preserves x,n modulo 3. The second seed has x opposite n modulo3, excluded. The first orbit has gamma alternately 2 mod4 and 0 mod4 (direct recurrence modulo4). Since t,n odd, t^2=1 mod8 and 4n^2+1=5 mod8, so gamma cannot be divisible by 4 in (1). Only even powers remain, i.e. exactly the squared-unit recurrence in the theorem, with first positive index n=1177,x=1861. No need to search the previously much larger set of Pell families.

## 4. Converse and exact remaining arithmetic

For n=n_j, j>=1, if (1) holds with 0<t<k<n, tk=(3n^2+1)/4 implies t>.75n (because k<n). Thus p=k-t in (0,.25n), q=t-n in (-.25n,0), r=n-k in (0,.25n); s>.57n. This makes the Y apex interior in R with all inequalities of section 3. The W0 area is (3n^2+1)/2 by (4); W1 same, and W2 same by total. Cap differs by 2. Noncongruence is immediate from vertex counts: W0 vertices (-n-q,q),(p,q),(p,alpha),(-n,alpha),(-n,0), a pentagon; W1 is a parallelogram because its other axial inequality is redundant; W2 vertices (p,q),(p,alpha),(s,alpha),(n,0),(n,-n),(n-r,-n), a hexagon (n-r>s). Cap is a genuine trapezoid with unequal parallel sides, not congruent to W1. Thus (1) sufficient and necessary. The theorem excludes n=1, and n2 is independently checked. Eliminating k by multiplication gives the cubic stated above. For n/2<=t<n its forward difference is
    F(t)-F(t+1)=2n(n+3)+6(n-1-t)(n+t)+4gamma(2t+1-n)>0.
This is Lean-checked; each adjacent sign bracket in the integer program is a rigorous finite rejection. The first 512 positive j have no integer root in [ceil(n/2),n]. No asymptotic or all-j assertion from that computation.

## 5. Formal and finite verification boundary

HexReview25.lean (17 named theorems) checks the source-independent Y-range inequality, nearest-square exclusion, noncentral split inequality, both determinant identities and constants, mod-3 even-negative Y impossibility, exact cubic, mod-8 obstruction, Pell inverse descent, and monotone cubic step. HexFinite25.lean (7 named theorems) gives exact finite lattice coverage and arithmetic checks with no native_decide or added axioms. The files are checked on Lean 4.36.0-rc2 with --error=hasSorry; all printed axioms are standard only.

Finite geometry model: Every positive-area convex polyiamond is the intersection of six signed integer axial bounds. For box lower l_i and upper h_i, set S=-sum l_i, d_i=h_i-l_i. Its area is sum over subsets J of (-1)^|J| max(0,S-sum_{j in J} d_j)^2, by clipping the simplex z_i-l_i>=0 with sum S. Tight lower and upper bounds are max(l_i,-h_j-h_k), min(h_i,-l_j-l_k). Complete congruence invariant is the sorted tight width triple together with min(-sum tight lower,sum tight upper): lattice edge directions force any Euclidean isometry to permute the axial coordinates, with possible simultaneous negation, and translation in the plane preserves the sum; conversely matching width/offset gives such an isometry. The exact finite enumerator uses this invariant.

At n=2 all four areas of defect at most2 lie in {5,6,7}. Enumerate all axial boxes with integer bounds in [-2,2], compute unit-face masks using the centroid multiplied by3: (3i+1,3j+1,-3i-3j-2) and (3i+2,3j+2,-3i-3j-4). Each lattice line separates entire unit faces, so center membership is exact. Recursively cover the least uncovered face with a disjoint candidate mask and unused signature. The kernel proves no four-piece exact cover. At n5,x8 and n7,x11, enumerate every first residual cut (all three directions, all interior integer offsets), both choices of singleton, and all second cuts; independently enumerate every possible interior Y apex. Kernel proves no admissible residual. The finite Pell seed table uses a structural square-search with proved completeness under interval size <=2^fuel, not floating arithmetic. These finite computations are exhaustive within the stated geometric model; the general real-plane bridge and classification are the written proof above, not claimed end-to-end Lean-formalized.

**Remaining obligation:** prove or refute existence of an integer solution of (1) along the positive squared-unit orbit. This is now the sole obstruction to settling the full defect-two uniqueness question, assuming the source's positive Pell construction and no-perfect theorem. Potential next routes: integral-point methods on the intersection of three quadrics, factorization of tk=(3n^2+1)/4, or rigorous Diophantine approximation in the Pell orbit. Do not report the first 512 rejections as proof of uniqueness.

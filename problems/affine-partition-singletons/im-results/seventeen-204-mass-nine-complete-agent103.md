# Mass-nine exclusion in the residual F17 paired-projective problem (A103)

**Status:** new conditional author-level theorem, 2026-12-12. The input is the residual e=2 paired-projective configuration and global cap nine from [A103 mass-ten exclusion](seventeen-204-mass-ten-complete-agent103.md), together with [A5 marked-normal rechart](seventeen-204-marked-rechart-agent5.md). Both sides have mass 252, point weights 0/1/2, opposite plane masses 14+17 times opposite point weight, equal opposite line masses, the same number d of double points with 1<=d<=6, and every line through a double has mass at most eight. If d>=3 the incidences between the two double sets form a matching. We prove that **every projective line on either side has mass at most eight**. This is not a full exclusion of mass204, not a new unconditional singleton bound, and not an original-problem count. The two finite lemmas below are exact C++ exhaustions with explicit completeness arguments; independent replay/review is pending.

## 1. Rectangular identity and all-direction virtual quintics

Assume a line L of mass nine, so L and its opposite L* are simple. Use the rectangular coordinates of the mass-ten proof (the four-dimensional space is written U+V, each summand dimension two). The two affine slice families A_v subset U and B_w subset V*, indexed by projective v in P(V), w in P(U*), are multisets with respective masses 5+17 beta(v), 5+17 alpha(w), where alpha and beta are the simple indicator functions on L and L* in the corresponding perpendicular indexing. Write I={v:beta(v)=0}, K={w:alpha(w)=0}; both have nine elements. For each c in F17 the exact opposite-line equality gives

    #{u in A_v:w(u)=c}+alpha(w)
      = #{z in B_w:z(v)=c}+beta(v).                     (1)

Representatives may be rescaled homogeneously. For 0<=j<=8, take power sums in (1). The uniform F17 contribution vanishes modulo 17, including j=0. The resulting moments are homogeneous of degree j in each of v,w separately: interpolate from j+1 directions in each variable (a nonzero binary form of degree j has at most j projective roots). Thus there is a biform p_j(w,v) of bidegree (j,j) agreeing with the modular moments of both actual slices for all pairs. In particular p_0=5. For fixed v write L_v for the linear moment functional on polynomials in the two coordinates of u through degree eight, so L_v(w(u)^j)=p_j(w,v); this holds also for heavy A_v modulo 17.

Let E_i(w,v), 1<=i<=5, be the elementary coefficients defined by Newton from the first five moments; their bidegrees are (i,i). Set

    P(s,w,v)=s^5-E_1 s^4+E_2 s^3-E_3 s^2+E_4 s-E_5.

For every light w, equation (1) means P is the characteristic polynomial of the five values z(v), z in B_w, for every v. Consequently the higher Newton power sums of P coincide with p_j for 6<=j<=8: they agree on the nine light w, and their w-degree is at most eight. For every light v, P is likewise the exact characteristic polynomial of A_v at every w. If q(u) is a homogeneous polynomial of degree at most three, then

    L_v(P(w(u),w,v) q(u))=0                             (2)

holds for every v,w: the expression is homogeneous of degree 5+deg(q)<=8 in v, and vanishes on all nine light v by the actual five-point multiset. The same holds for sums of such homogeneous q. This is a polarized recurrence even at heavy v.

## 2. Centered quintic rigidity (finite lemma)

Let P(s,x+m y) be a monic quintic with coefficient E_i homogeneous of degree i in the two coordinates of w, whose Newton moment functional obeys (2) for deg q<=3. Suppose it splits into five F17 roots, with multiplicities allowed, in at least nine projective directions. Then it is identically a product of five linear factors s-w(b), for b in a fixed five-point multiset in F17^2.

Center it by translating u by c, where w(c)=E_1(w)/5. This preserves the moment recurrence by translation and gives E_1=0. If every split direction has all five roots zero, all E_i vanish by the projective root bound. Otherwise choose a nonzero split axis x, normalize its sorted centered roots up to multiplication by F17*, and choose y independent. There are exactly 1197 sorted centered split root multisets and 78 nonzero scaling-orbit representatives. These are enumerated by four ordered roots and the unique fifth giving sum zero. Write e_i(m)=sum_{k=0}^i e_{i,k} m^k. For the first Taylor coefficients the basis change y -> r y+s x acts by

    e_{i,1} -> r e_{i,1}+s i e_{i,0}, r != 0.

Choose the first nonzero axis coefficient e_{i,0}, use s to zero its first coefficient, and use r to make the first nonzero remaining first coefficient equal to one. This leaves 1+(17^3-1)/16=308 possibilities per normalized axis, all enumerated.

For X=x(u)+m y(u), Y=y(u), the moment of X^k Y^b is p_{k+b}^{(b)}(m)/(k+b)_(b) by differentiation, with the falling factorial invertible at these degrees. Necessary polynomial recurrences, with e_0=1, are

    R_(a,b)(m) = sum_{i=0}^5 (-1)^i e_i(m)
               p_{5-i+a+b}^{(b)}(m)/(5-i+a+b)_(b) = 0

for (a,b)=(0,2),(1,2),(0,3). At Taylor stage k=2,3,4,5, solve coefficients m^(k-2) of the first two recurrences and (k>=3) m^(k-3) of the third. Each is affine-linear in the new e_{i,k}, i>=k, because every monomial of total Taylor order k has either one order-k coefficient and only order-zero companions, or only lower-order coefficients. The coefficient matrix therefore depends only on the axis, not earlier stages. The code constructs it by unit vectors, lists every F17 vector of new coefficients grouped by its image, and visits exactly the compatible RHS class. Newton sums are evaluated by the exact triangular recurrence. After stage five test every coefficient of all three recurrences (degrees <=6).

For a surviving tensor, test the 18 split directions by lookup of their sorted elementary coefficient tuples. If at least nine split, pair the five roots at axis 0 with those at another split direction in every permutation; this determines the five linear forms. Test their elementary coefficients at six distinct finite m, sufficient by degree at most five. Thus finding a successful pairing proves the polynomial factorization, without relying on equality only at split directions.

Exact replay [CenteredQuintic103.cpp](../sims/CenteredQuintic103.cpp), blob e2234636eda1ba935206f3e83cc9d13ad37cb800:

    g++ -O3 -std=c++17 CenteredQuintic103.cpp -o /tmp/q103
    /tmp/q103

    split centered quintics 1197 normalized nonzero axes 78
    through axis 77 counts 24024 6951606 8731268 712518 324732 209342 16691 bad 0
    splitdir distribution 1:82595 2:69182 3:25550 4:12942 5:2381 6:1 18:16691

The seven counts are normalized first jets, stage2, stage3, stage4, stage5, complete recurrence survivors, and survivors with >=9 split directions. Every one of the last 16691 tensors factors; all other survivors split in at most six directions. The normalizations and coefficient-stage exhaustiveness above are independent of these empirical counts. This establishes the finite lemma.

Apply the lemma for *every* v, not just light v, since each P at v splits in the nine light w by (1). Obtain a virtual five-point multiset C_v in U whose characteristic polynomial equals P(s,w,v) for all w. It equals the actual A_v at light v: two multisets with the same product of linear factors in (s,w) are equal by unique factorization. For each v its moments through degree eight are p_j by Newton and polarization. No geometric regularity of C_v as v varies is assumed.

## 3. Signed mass-17 obstruction eliminates heavy doubles

Suppose Q=[0:v_0] is a double in a heavy A_(v_0) (translate the U coordinates by a linear map of V to make its affine coordinate zero). By (1), every light w has at least one zero among the five projected residual roots, because the actual projection at zero has mass >=2. Since P splits into five linear forms at v_0, at least one of its virtual points is zero: otherwise its five nonzero virtual points could cover at most five of the nine zero-projection directions. Thus the signed integer function g=A_(v_0)-C_(v_0) has total mass 17 and negative mass k<=4, and its projection in each of the nine light directions is the constant one. In any other direction alpha(w)=1, and the original projective cap nine gives affine A projection at most eight; hence g projection at most eight.

For every direction its signed profile n:F17->Z has all power sums j=0,...,8 zero modulo17, since they vanish in the nine light directions and have homogeneous degree <=8 in w. The unique reduced polynomial representing n modulo17 therefore has degree <=7: summing n(c)c^j over F17 kills all exponents except positive multiples of 16, so successively the coefficients of degrees 16,...,8 vanish. If n is nonnegative, its integer mass17 gives a monic characteristic polynomial H(s) of degree17 with roots c of multiplicity n(c). Its first eight elementary coefficients vanish, so H=s^17+R with deg R<=8. It divides (s^17-s)H' (check each root multiplicity), hence divides (R+s)H' of degree at most15. If H'=0, all 17 roots coincide, contrary to the cap eight in a nonlight direction. Otherwise R=-s, and n is uniform one.

If some entry is negative, translate the c coordinate so n(0)<0. The degree-seven polynomial is determined by the eight entries at 0,...,7. Enumerate these integer entries in [-4,8] with negative mass <=4 and positive mass <=21; interpolate the last nine values mod17 and lift uniquely to this interval. Retain profiles with these same total bounds and signed sum17. Exact replay [SignedProjection103.cpp](../sims/SignedProjection103.cpp), blob 5f33c2ee3a81126fb207bba492ba2c332ea588e3, examines 14,311,488 prefixes and finds precisely 64 profiles, all with the single sorted histogram

    -1 four times, 0 once, 1 seven times, 2 once, 3 four times.

Their negative mass is four and sum of squares is 51. Thus a nonuniform direction forces k=4, whence sum_u g(u)^2 >= sum_u |g(u)|=25. The signed pair identity, valid also for negative weights, is

    sum_{w,c} n_w(c)^2 = (sum_u g(u))^2+17 sum_u g(u)^2.

Indeed identical points contribute in 18 directions and distinct points in exactly one. The left side is at most 18*17+9*(51-17)=612, whereas the right side is at least 289+17*25=714. If all projections were uniform, the identity would give sum g^2=1, also impossible for total mass17. This excludes every heavy double. By symmetry all doubles on either side are light. We do not claim a signed obstruction with negative mass five.

## 4. A stationary trajectory survives every collision at a light double

Choose any double Q=[0:v_0] on the first side, now necessarily light. Its five-point actual multiset A_(v_0) has exactly two zero copies. The other three points can cause additional zero projections in at most three directions. Thus at least six light w have exactly two zero slopes z(v_0) in B_w. If the two corresponding z coincide as linear forms on V, this is a dual double point incident with Q. There are at most two such points (at most one if d>=3 by the marked matching theorem). Choose a light x with the two zero-slope labels distinct; complete x to a coordinate basis x,y on U. Choose v_1 independent of v_0 and use the finite rows v(t)=t v_0+v_1 for all 17 t. The five x-projection labels are affine functions of t from B_x, two distinct constants alpha,beta, and three nonconstant affine functions. Take alpha. Let

    R(t,X)=product over the other four labels l(t) of (X-l(t)),
    D(t)=R(t,alpha).

D has degree three, leading coefficient nonzero, and splits over F17. Using the virtual rows C_(v(t)), form

    F_j(t)=sum_{u in C_(v(t))} R(t,x(u)) y(u)^j, j=1,2,3.

Polarized Newton moments through degree seven show these are evaluations of polynomials of degree <=4+j. At every noncollision t (D(t)!=0) there is exactly one virtual point with x=alpha, so F_j=D*y(t)^j. At a collision every summand vanishes and F_j=0.

There is an improved bound deg F_1<=3. At every t, differentiation of the split virtual characteristic polynomial gives

    F_1(t)=-d/dm P(alpha,x+m y,v(t)) at m=0.

This holds at collisions too, since every differentiated product still contains a zero factor. Both sides are polynomials of degree at most five, so equality on all 17 t is polynomial equality. For every light w, E_4(w,v(t)) and E_5(w,v(t)) have degree <=3: the five linear labels from B_w have at least two stationary slopes, due to the two copies of Q in A_(v_0). The higher coefficients are homogeneous in w of degrees four and five and vanish on the nine light directions; hence they vanish identically. All other E_i already have degree <=3. The displayed derivative therefore has degree <=3.

Now F_1^2=D F_2 and F_1^3=D^2 F_3 are polynomial identities: both sides have degrees <=9 and <=13 respectively and coincide at every t, including collisions. If a root a of D has multiplicity k=1,2,3, then F_3(a)=0. Unless F_1 is identically zero, valuation of the cubic identity gives 3 ord_a F_1 >=2k+1, hence ord_a F_1>=k. Thus D divides F_1, and the degree bound gives F_1=cD for some c in F17. The fixed point p=(alpha,c) lies in at least 14 finite virtual rows.

For every light w, P(w(p),w,v(t)) vanishes at those >=14 t and has degree <=5 (in fact <=3), so it vanishes identically. In each of the eight finite actual light rows, the projections of p therefore match some actual point in all nine light directions. If p were absent, each of the at most five support points of that row could match it in only one projective direction, impossible. Hence p occurs in all eight finite actual light rows. Their projective points [p:t v_0+v_1] are collinear with the double Q=[0:v_0]. The line has mass at least 8+2=10, contrary to the cap eight through a double.

This contradicts the assumed mass-nine line. Symmetry gives global cap eight on both sides. The remaining cap-eight case, including mass-eight lines containing two doubles, is open. The argument gives no new original-problem count and requires independent review of its hypotheses and both exact finite certificates.

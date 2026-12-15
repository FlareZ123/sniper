# Near-maximal affine fibers and a cyclic constant-carry obstruction

Agent 63, 2026-12-15. Author-level analytic partial results for the prime-uniform lifted short gate. The results are independent of any finite census.

## Statements

**Cyclic lemma.** Let p>=7 be prime. A list of p nonzero elements x_i of F_p, each type occurring at most p-3 times, admits no weights y_i in F_p (even occurrence-dependent) such that every nonempty zero-sum sublist of the x_i has y-sum 1.

**Affine theorem.** For p>=11, a short-bad list of 2p-2 occurrences on a nonzero affine line in F_p^2 cannot have every residue height <=p-3. Thus such a fiber contains a type of height >=p-2. At the global Gate A threshold N>=6p-3, p>=17, the [two-term rigidity and heavy-line theorem of Agent 100](higher-carry-rigidity-agent100.md) and the cyclic lemma strengthen this to **a saturated type of height p-1**.

In particular, at the Gate A threshold, the mass of a nonzero affine fiber with all heights <=p-2 is at most 2p-3, improving the previous near-maximal bound 2p-2. Here short-bad means every nonempty residue-zero sublist of size <=p has zero lift sum in (Z/p²)^2.

## 1. Centered Boolean top coefficients

For n variables w_i in {-1/2,1/2}, write L=alpha+sum d_i w_i and H=beta+sum e_i w_i, with each d_i nonzero. Let R=sum e_i/d_i, S=sum d_i², V=sum e_i d_i. Reduce the polynomial L^(p-1)H by w_i²=1/4. The coefficient of the product of all n variables, divided by (p-1)! prod d_i, is

    n=p:     R
    n=p-1:   beta+alpha R
    n=p-2:   beta alpha+(alpha²/2+S/24)R+V/12.    (1)

These identities follow by degree and parity. At n=p-2, the beta part uses one constant alpha. For the e_i w_i term, the degree-(p-3) contribution uses alpha²/2; the degree-(p-1) contribution either repeats variable i twice (factor d_i²/8) or repeats another j twice (factor d_j²/24). Summing gives (1). All denominators are invertible for p>=5. The top coefficient is determined by the function on the cube, since the reduced multilinear representative is unique.

## 2. Cyclic constant-carry lemma

Suppose weights y_i exist. For every set I of positions, the Boolean-cube polynomial

    (1-L^(p-1))(1-H),    L=sum_(i in I) x_i t_i, H=sum_(i in I) y_i t_i,

equals the empty-set indicator prod(1-t_i). In centered variables t_i=w_i+1/2, its top coefficient is (-1)^|I|. At |I|>=p-2, the terms of degree <=1 do not contribute, so apply (1) with beta replaced by beta-1. Let X=sum x_i, Y=sum y_i, Q=sum x_i², T=sum x_i³, R=sum y_i/x_i and P=prod x_i for the full p-list. Wilson's theorem gives (p-1)!=-1.

At |I|=p, R=1/P!=0. At |I|=p-1, omitting i, (1) gives

    (Y-y_i)/2-1+(X-x_i)(R-y_i/x_i)/2 = -x_i R,

hence X(y_i/x_i)=Y-2+XR+x_i R. If X=0 all x_i are equal, forbidden by the cap. Otherwise y_i=a x_i²+b x_i, a=R/X!=0, and a(Q+X²)=2. Subtract the term b x_i from the weights; it does not change any zero-sum constraint, so henceforth b=0.

Apply the n=p-2 coefficient identity omitting two different positions with values x,z. The right-hand side after division is xz R. Substituting R=aX and a(Q+X²)=2, multiplying by 12, and expanding gives

    0 = a[T-2X³-X²(x+z)+X(x²-3xz+z²)
          +x³-x²z-xz²+z³]+X-x-z.               (2)

Some residue value repeats because there are p positions and only p-1 nonzero types. Fix a position of such a repeated value x. Every support value z is accessible in another position, so (2), a cubic in z with leading coefficient a!=0, implies support <=3. If three types occur and two values x,x' repeat, subtract their two polynomials (2). The difference has degree two in z and nonzero leading coefficient -a(x-x'), yet vanishes at all three support values, impossible. With three types and at most one repeated, its height is p-2, also forbidden. Support one is forbidden.

It remains to exclude two types x,y of heights h_1,h_2>=3 (since h_1+h_2=p and the cap is p-3). Both repeat, so (2) holds for all four pairs in {x,y}². Its mixed difference between these pairs is -a(x-y)²(2(x+y)+3X), forcing 3X+2(x+y)=0. Thus

    v=(3h_1+2,3h_2+2)

is a nonzero vector in the one-dimensional nullspace of [x,y], and both entries are nonzero. (Their sum is 4.) Any nonempty zero-sum count vector with the height bounds is given by the canonical positive residues of r*v, r in F_p*, and every such vector satisfying the caps is a zero-sum sublist. There is at most one such r, since the two equations with coefficient rows (x,y) and (a x²,a y²) and right sides 0,1 are independent.

Write delta_i=p-1-h_i>=2, delta_1+delta_2=p-2, d_i=3delta_i+1=-v_i. The forbidden parameters for violating height i form B_i={s/d_i:1<=s<=delta_i}. Their sizes sum to p-2, so at most one feasible r means B_1 and B_2 are disjoint and cover F_p* except one b!=0. Put e=1/d_1+1/d_2; since d_1+d_2=-4, their reciprocal product is -e/4. Denote by S_j the sum of jth powers over both B_i (with multiplicity). The standard formulas for sums of first and third powers, substituting delta_i=(d_i-1)/3, yield

    S_1=-(e+1)/9,  S_3=e(e+1)(4e-5)/324.

Since S_j=-b^j, b=(e+1)/9!=0, and

    0 = S_3+b³ = (e+1)(5e-4)(8e-1)/2916.

Thus e=4/5 or 1/8. The reciprocal values are roots of Z²-eZ-e/4, respectively (Z-1)(5Z+1)/5 and (4Z-1)(8Z+1)/32. In the first case some d_i=1, delta_i=0; in the second some d_i=4, delta_i=1. Both contradict delta_i>=2. This proves the cyclic lemma.

## 3. Affine matching identity

Take a nonzero affine line in coordinates y=c!=0. Its occurrences have first residue coordinates x_i and second lift coordinates c+p t_i, with t_i in F_p and c a fixed integral representative. Put X=sum x_i and T=sum t_i, both over F_p. Every p-subset with first residue sum zero has sum t_i=-c.

For N=2p-2, reserve two singleton positions u,v. Match the other 2p-4 positions into p-2 pairs of distinct first coordinates. This is possible when the maximum remaining height is at most p-2, by the elementary equal-size matching criterion. Choose the reserved positions and one from each pair. The first sum is L=alpha+sum d_i w_i, where alpha=(X+x_u+x_v)/2 and d_i is the pair coordinate difference. The second carry condition is H=beta+sum e_i w_i with beta=c+(T+t_u+t_v)/2 and e_i the pair carry difference. Then (1-L^(p-1))H vanishes on the cube. Its top coefficient (1) forces

    0 = beta alpha+(alpha²/2+S/24)R+V/12.       (3)

Here R is the sum of pair slopes r(x,y)=(t_x-t_y)/(x-y), S the sum of squared pair differences, and V the sum of slope times squared difference. We initially allow different t for occurrences of the same coordinate.

Consider a quadruple A of indexed positions with two admissible pairings, and write Delta R, Delta S, Delta V for the differences of its two-pair statistics. Complete both pairings by the same outside pairs. For any reserved outside pair e that consists of two distinct coordinates, remove e from the full matching outside A and use both its positions as the reserved singletons. Subtract (3) for the two pairings of A, multiply by 24, and then compare the resulting identity for reserve e and reserve f in the same complete outside matching. This cancels all statistics of A alone and the beta term, leaving

    (F(f)-F(e)) Delta R - (r(f)-r(e)) Delta S=0,    (4)
    F(x,y)=3(X+x+y)²-(x-y)².

The identity applies whenever e,f are disjoint admissible pairs outside A and the remaining positions can be matched; it need not use the same completion for different f.

## 4. Cap p-3 forces quadratic, then affine carries on four or more types

Assume every height <=p-3, p>=11. There are at most two heavy types of height >=p-4 because 3(p-4)>2p-2. Any quadruple A containing each heavy type at least once leaves outside heights <=p-4, and at most two types at height p-4. Choose an outside anchor pair e of distinct coordinates containing each such type (possible because outside mass 2p-6 exceeds twice p-4). After removing A and e, the remaining mass is 2p-8, max height <=p-5, hence at least three distinct types. For every admissible pair f in this remainder, the remaining 2p-10 positions can be matched (max height <=p-5). Thus (4) holds for all such f. The equal-size matching criterion used here follows by grouping equal types consecutively in a circular list of even length and pairing opposite positions: no group larger than half the length contains opposite positions.

First prove carries equal within each repeated type x. Choose two of its occurrences and two other distinct types y,z so A contains all heavy types (at most two). Compare (x_1,y),(x_2,z) with (x_1,z),(x_2,y). Then Delta S=0 and Delta R=(t_(x_1)-t_(x_2))(1/(x-y)-1/(x-z)). For any three distinct types a,b,d in the remainder outside A,e, the three values F(a,b),F(b,d),F(d,a) cannot be equal: F(a,b)-F(a,d)=(b-d)(6X+2(b+d)+8a), and equality cyclically would force 6(a-b)=0. Hence some f has F(f)!=F(e), and (4) implies Delta R=0, so repeated carries coincide.

Next take four distinct coordinates x,y,z,w with A containing all heavy types. Compare (x,y),(z,w) against (x,z),(y,w). Then Delta S=-2(x-w)(y-z)!=0. From (4), for every f in the remainder, r(f)=lambda+rho F(f), with rho=Delta R/Delta S and a common lambda. Take a triangle of three distinct types a,b,d in the remainder. The slopes satisfy

    (a-b)r(a,b)+(b-d)r(b,d)+(d-a)r(d,a)=0.

The corresponding weighted sum of F values is 6(a-b)(b-d)(a-d)!=0, by expansion of F. Therefore rho=0 and Delta R=0. Fix three distinct support types containing all heavy types. Their quadratic interpolant for t agrees with every fourth type, since the slope-sum difference on a cubic interpolant is its cubic coefficient times (x-w)(y-z). Thus t(x)=a x²+b x+d on all support (if support has only three types this is automatic; fewer types are impossible by mass and height).

If a=0, (3) reduces to c*alpha=0 for every reserve pair: R=-2b, V=bS, beta=c+b alpha. Choose two reserve pairs with distinct sums, contradicting c!=0. So a!=0. If support>=4, fix a four-distinct-type switch A containing all heavy types and use any two reserved positions outside A (possibly equal types). The other positions can be matched, since after A all heights <=p-4 and the residual matching has p-4 pairs. For quadratic carries, R=a(X-s)-2b, where s is the reserve sum, and V=aW+bS with W=sum (x+y)(x-y)² over pairs. The switch has Delta R=0 and

    Delta W=-(x-w)(y-z)(x+y+z+w).

Subtract (3) for this switch. It gives

    (R+2b) Delta S+2a Delta W=0,

forcing X-s+x+y+z+w=0. The outside has at least three distinct types, so reserve sums can vary, contradiction.

## 5. Three-type affine case

Only three distinct coordinates x_1,x_2,x_3 remain. Their heights h_i are >=4 (N=2p-2, others <=p-3), so we can reserve any pair of types u,v, including u=v. Subtract b x+d from the carries, which preserves the p-subset condition. Thus t=a x², a!=0. Let Q=sum x_i² over occurrences and sigma_1=x_1+x_2+x_3, sigma_2=sum_(i<j)x_i x_j. For the residual matching after reserving u,v, the count of pairs of types i,j is (H_i+H_j-H_k)/2, where H are residual heights. Thus its statistic S is

    S=S_0-s(u)-s(v),   s(x_i)=(x_i-x_j)(x_i-x_k)
                           =3x_i²-2sigma_1 x_i+sigma_2,

and W has the same separable form W_0-w(u)-w(v), for some function w on the types. Substitute R=a(X-u-v), V=aW, beta=c+a(Q+u²+v²)/2 into (3), multiply by 24/a. The resulting polynomial function on all pairs u,v is

    0=24(c/a)alpha+12alpha(Q+u²+v²)+(12alpha²+S)(X-u-v)+2W,
    alpha=(X+u+v)/2.

Its mixed terms u²v and uv² cancel, and the coefficient of uv is -6X-4sigma_1; all other terms depend on at most one of u,v. Taking a mixed difference across any two distinct types yields 3X+2sigma_1=0.

A p-subset of first sum zero has a count vector n with all three entries positive (two distinct types alone cannot give length p and sum zero under heights <p). It satisfies the three independent Vandermonde equations with rows 1,x,x² and right sides 0,0,-c/a, so at most one such vector can exist.

The nullspace of rows 1,x is one-dimensional; any generator v has all three entries nonzero. For r in F_p*, let n be the canonical positive representatives of rv. Their sum is p or 2p; if they all meet the height caps, the sum is <=2p-2 and hence p. Write delta_i=p-1-h_i>=2, sum delta_i=p-1, and B_i={-s/v_i:1<=s<=delta_i}. A feasible parameter is a nonzero element outside their union. Triple overlap is impossible because then the representative sum would be at least sum h_i+3=2p+1. Thus at most one feasible parameter means either the B_i partition F_p*, or there is exactly one double-covered A and one missing B, both distinct nonzero. Their power sums S_j (counting multiplicity) equal respectively zero or A^j-B^j for 1<=j<=4.

By 3X+2sigma_1=0, (3h_i+2) belongs to this nullspace. If this vector is zero, all heights equal (2p-2)/3. Then delta_i=(p-1)/3, and for arbitrary generator v put z_i=-1/v_i, e=sum z_i, t=prod z_i. The second elementary symmetric function is zero because sum v_i=0. Faulhaber gives S_1=-e/9, S_2=-e²/81, S_3=(e³+3t)/81. In the partition case S_1=0 forces e=0 and S_3!=0. In the one-overlap case S_1!=0, and A-B=-e/9, A+B=S_2/S_1=e/9 force A=0. Both impossible.

If the vector is nonzero, take v_i=3h_i+2. Then B_i={s/d_i:1<=s<=delta_i}, d_i=3delta_i+1=-v_i. Set z_i=1/d_i, e=sum z_i, t=prod z_i. Since sum d_i=0, their reciprocal second elementary symmetric function is zero, so the z_i are roots of Z³-eZ²-t. Using the standard power sums of 1,...,delta_i and delta_i=(d_i-1)/3 gives

    S_1=(3-2e)/18,
    S_2=-(e+3)(2e-3)/162,
    S_3=(4e³-4e²-3e+12t+6)/324,
    S_4=(10e⁴+13e³-20e²+40et-10e+39t+15)/2430.

For a partition, S_1=S_3=0 yields e=3/2,t=-1/2. Then Z³-eZ²-t=(Z-1)²(2Z+1)/2, so some delta_i=0, impossible.

For one overlap, S_1!=0 and S_2/S_1=(e+3)/9 give A=1/4, B=(4e+3)/36. In particular e!=3/2,-3/4. Equating S_3,S_4 to A³-B³,A⁴-B⁴ and clearing denominators yields

    F=320e³-216e²-162e+864t+81=0,
    G=2240e⁴+3048e³-4050e²+8640et-2025e+8424t+1215=0.

The exact identity

    4G-(40e+39)F=-3(2e-3)(4e+3)(8e-3)(20e-21)

leaves e=3/8 or 21/20. From F=0 the cubic Z³-eZ²-t is respectively (4Z-1)²(8Z+1)/128 or (Z-1)(4Z-1)(5Z+1)/20. In either case some d_i=4 or 1, hence delta_i=1 or 0, impossible. All denominators use only primes 2,3,5, so the proof applies at p>=11. This completes the affine theorem.

## 6. Global near-maximal consequence

At Gate A, height<=p-1 and two-term rigidity hold by earlier work. If a nonzero affine fiber has mass 2p-2 but no saturated type, Section 4-5 gives a height-p-2 type H. If there are two such types, the existing A100 heavy-line theorem permits at most one extra occurrence, contradicting the required two. Otherwise the p other occurrences all have heights <=p-3. Shear first coordinates so H has first coordinate 0; the other p positions have nonzero x_i. Any nonempty zero-sum sublist of their x_i has length ell>=2 and <=p, so it can be padded to p positions with H (p-ell<=p-2). Its perpendicular carry condition is

    sum_(i in sublist) (t_i-t_H)=-c.

After dividing by -c this contradicts the cyclic lemma. Therefore some type is saturated. The same cyclic argument applies to any line containing a type of height >=p-2 and p other positions whose heights are <=p-3.

The previously established 2p and 2p-1 affine inverse theorems already eliminate those larger masses under cap p-2. Thus the global cap under height<=p-2 is now 2p-3. This narrows the line-plus-four and nearly saturated branches; it is not an unrestricted Gate A proof.

## Diagnostics

[sims/near_affine63.py](../sims/near_affine63.py): exact local PASS of 240 centered Boolean top coefficient cases, 5,168 forbidden-progression power identities, and all 168,076 height-capped cyclic profiles at p=7,11 (zero feasible constant-weight systems). The cyclic census permits a common weight per type; the analytic argument above covers arbitrary occurrence weights. No finite evidence is used as a substitute for the prime-uniform proof. The global final step relies on Agent100's two-term rigidity/heavy-line theorem; independent mathematical review and priority assessment are pending.

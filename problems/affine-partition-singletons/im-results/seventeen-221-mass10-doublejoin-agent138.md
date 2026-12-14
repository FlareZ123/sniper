# Mass-10 double joins excluded in the mass-270 pair (Agent 138)

2026-12-14; author-level conditional theorem and exact finite certificate. Independent review pending. No original-problem count change.

**Theorem.** Under the paired hypotheses of [mass11](seventeen-221-mass11-simple-agent138.md), no mass-10 line on either side contains two or more double points. Thus when d>=2, the prior mass11--14 exclusions and mass15 double-line restriction imply every join of two doubles has mass at most 9. The [nine-direction argument](seventeen-221-mass10-simple-agent108.md) excludes exactly one double as well. No collision-budget hypothesis is needed for this theorem.

## 1. One-sided quintic reconstruction, then full splitting

Suppose L has mass10 with l>=2 doubles and its opposite L* has h doubles (0<=h<=5). Use the rectangular coordinates of [A103's quintic theorem](seventeen-204-mass-nine-complete-agent103.md), but with alpha(w), beta(v) in {0,1,2}, each of sum10. The missing direction sets K and I have sizes 8+l>=10 and 8+h>=8. Off-axis rows A_v and B_w have masses 5+17 beta(v), 5+17 alpha(w) respectively. The exact projection equality for all w,v,c is

    A_v{u:w(u)=c}+alpha(w)=B_w{z:z(v)=c}+beta(v).

Power sums modulo17 give the common biform p_j(w,v) of bidegree (j,j) for 0<=j<=8, with p_0=5. This interpolation is over all 18 directions in both variables (the constant difference vanishes in the power sum). Let P(s,w,v) be the monic quintic whose elementary coefficients come from p_1,...,p_5 by Newton. Since for every w in K the row B_w has mass5, its actual moments satisfy the higher Newton identities, so the Newton powers of P through j=8 equal p_j identically by interpolation on |K|>=10.

First fix w. The moment functional on z in V* satisfies
    L_w(P(z(v),w,v) q(z))=0, deg q<=3,
because this is a homogeneous polynomial in w of degree <=8 vanishing on K, where B_w is an actual 5-multiset. For every v in I the polynomial P splits over F17, by the projection of the actual 5-multiset A_v. Apply A103's centered-quintic rigidity census (same three recurrences, no new finite assumption): the recorded split-direction distribution is 1:82595, 2:69182, 3:25550, 4:12942, 5:2381, 6:1, 18:16691, and every last tensor factors. In particular at least 8 split directions suffice, not just 9; the code counts split directions before its >=9 cutoff. The all-zero centered axis exception is handled by the same projective root bound as A103. Hence for **every** w there is a virtual five-multiset D_w of linear forms on V whose characteristic polynomial is P(s,w,v). This includes the case h=0, where a direct degree-eight recurrence in v would not be justified.

Now fix v. The preceding conclusion gives splitting of P(s,w,v) in all 18 rational w directions. The following independent argument makes the virtual row C_v a genuine five-point multiset in U, without claiming a bilinear alignment of rows.

Factor the homogeneous degree-five monic P in F17[s,w0,w1] into irreducible homogeneous monic factors (all leading coefficients in s are constants because their product is 1). Any degree-d factor, 2<=d<=5, has s-degree d and is separable in s over the rational function field, as char17>d. Its discriminant is a nonzero binary form of degree d(d-1). In each of the 18 rational w directions its monic specialization is split; if it has r distinct roots, the specialized resultant matrix of the factor and its s-derivative has rank deficiency d-r. Hence the discriminant valuation in that direction is at least d-r (a determinant over the local parameter ring is divisible by the parameter to at least its specialized nullity). The corresponding projective points [s:w0:w1] are distinct between different directions; the common pencil center [1:0:0] is not on the curve. Summing yields at least

    18d-d(d-1)

rational points on this plane curve. The Homma--Kim Sziklai bound for a plane curve with no F17-line component is 17(d-1)+1 (the exceptional field F4 is irrelevant). For each d=2,...,5 the former number strictly exceeds the latter. This contradicts irreducibility. Thus P is a product of five monic linear forms in s,w0,w1, defining C_v, including multiplicities. Reference for the classical bound: M. Homma, *On maximal plane curves of degree 3 over F4, and Sziklai's example of degree q-1 over Fq*, J. Algebra Comb. Discrete Appl. 11(2) (2024), 127--138, introduction, DOI 10.13069/jacodesmath.v11i2.273 (summarizes the Homma--Kim series). Alternatively for d<=4 the elementary rational pencil bound suffices.

## 2. Exact signed mass-17 projected-profile obstruction

For a unit-rich v (beta(v)=1), subtract C_v from A_v to form the signed integer function g on AG(2,17). Its mass is17, negative mass k<=5, positive mass 17+k. For every w in K the projection is exactly constant1, since B_w is the actual light five-multiset defining P and therefore defines the same projected multiset as C_v. Every other projection has entries between -5 and 14: A_v has affine row mass <=15-alpha(w)<=14 by the projective cap, and C_v is nonnegative of mass5.

For every direction the projection n has moments of orders 0,...,9 zero mod17. For j>=1 the j-th moment is a homogeneous binary form of degree j in w and vanishes on |K|>=10 uniform directions; order0 is mass17. This forces the unique reduced polynomial giving n modulo17 to have degree<=6, by the power-sum identity (coefficients of degrees16 down to7 vanish). This is an assertion about residue polynomials, not an assumption that signed integer lifts are unique.

The new [exact C++ replay](../sims/Mass10SignedProfile138.cpp) enumerates all such profiles: if any entry is negative, translate so n(0)<0; enumerate literal integer values at 0,...,6, keeping total negative budget5 and positive budget22. Interpolate the remaining residues with exact Lagrange coefficients modulo17. For each of them try **every** lift in [-5,14]: the overlaps residues12,13,14 have two choices, and residues15,16 only negative lifts. Keep total mass17 and negative mass<=5. For nonnegative profiles separately enumerate the seven initial values in [0,14] with sum<=17 and use only nonnegative lifts. The only pruning is by mandatory positive and negative budgets. Results:

* 8,679,980 negative-prefix cases, exactly 24 profiles with n(0)<0, all with the same sorted histogram
  (-3,-1,-1,0,0,0,0,1,1,1,1,1,1,3,3,5,5).
  Negative mass5, sum of squares85.
* 345,852 nonnegative-prefix cases, just the constant-one profile, sum of squares17.

If any nonuniform projection exists, k=5. The negative support of g is simple: if g(P)<=-2, the distinct lines through P in the >=10 uniform directions each need positive mass >=3, hence at least30 total positive mass, exceeding22. Thus the five negative points are distinct. Every nonuniform projection has a -3 entry, which requires a line containing at least three of those five negative points. Each such direction uses at least three distinct pairs of negative points; a pair has only one direction. There can therefore be at most floor(binomial(5,2)/3)=3 nonuniform directions.

But the signed affine pair identity is

    sum_{w,c} n_w(c)^2 = (sum g)^2 +17 sum_P g(P)^2.

Its left side is <=18*17+3*(85-17)=510. Its right side is at least 17^2+17*27=748, using sum g^2>=sum |g|=27. Contradiction. If all projections are uniform, left side306 forces sum g^2=1, impossible for an integer function of mass17. Consequently a unit-rich v cannot exist. This proof does not require simple positive support, so covers repeated virtual or actual points.

## 3. Finish the all-heavy possibility

If h<5, then beta of sum10 with at most4 doubles has at least one unit, contradiction. Thus h=5. If l<5, swap the two projective sides: the new l=5 and new h<5, already impossible. The sole remaining case is l=h=5. There are |K|=13 uniform directions; choose any heavy v (beta(v)=2) and subtract its virtual C_v, as in section 1. The residual g has mass34, negative mass <=5, and projection constant2 in all K, with entries [-5,14] elsewhere. The same moment argument through order12 forces every residue profile to have degree<=3. Run the exact replay with mass34, degree3. All 24,030 prefixes with negative first entry fail; 38,815 nonnegative prefixes leave only the constant-two profile. Thus every projection is constant2. The signed pair identity then forces sum g^2=(18*17*4-34^2)/17=4, impossible for an integer function of mass34. This finishes the proof.

## Input to the one-double argument

The quintic reconstruction in section 1 actually requires only |K|>=9 and |I|>=8, so it also applies to a mass10 line with one double. Its unit rows now have nine uniform directions and projection polynomials of degree<=7. The same exact replay with degree7 gives 51,909,710 negative-prefix cases and 280 signed profiles in four sorted histograms:
* (-3,-1,-1,0,0,0,0,1,1,1,1,1,1,3,3,5,5), 72;
* (-1,-1,-1,-1,-1,0,0,0,0,1,1,1,3,3,3,5,5), 80;
* (-1,-1,-1,-1,0,0,0,0,0,0,0,1,1,1,1,8,9), 64;
* (-1,-1,-1,-1,0,1,1,1,1,1,1,1,2,3,3,3,3), 64.
Nonnegative: 1,081,215 prefixes, only constant1. Negative support is still simple by the uniform pencil bound (3*9>22). However the high profile with 8 and 9 positive entries defeats the preceding square bound. The [common-direction proof](seventeen-221-mass10-simple-agent108.md) resolves this by coupling projections within each slice and then comparing different slices.

All four main censuses and the two frontier censuses were run locally to completion. The finite proof is exact C++17 with no random or optimization tolerances. The geometric splitting uses A103's pinned recurrence census and the classical Sziklai bound; independent review is needed. No end-to-end Lean claim.

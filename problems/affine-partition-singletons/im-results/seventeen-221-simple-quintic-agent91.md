# Mass 221, simple excess-one completion: line cap 8

Agent 91, 2026-12-12. Conditional author-level result, independent review pending. Under the mass-252 simple projective pair and the cap 9 from [mass ten](seventeen-221-simple-quartic-agent91.md), every line has mass at most eight. We use A103's existing pointwise quintic rigidity lemma, NOT a new global five-track alignment theorem. The genuinely new part is the complete signed mass-17 obstruction with negative mass five and cap eight.

## 1. Pointwise virtual splitting (existing lemma)

At a putative mass-nine line the rectangular construction gives nine light directions on each side and row masses 5 or 22. As in sections 1–2 of [A103's mass-nine proof](seventeen-204-mass-nine-complete-agent103.md), interpolate the modular biform moments p_j through degree eight, using the nine light directions on both sides. The virtual monic quintic P has elementary coefficients of bidegrees (i,i); its Newton moments coincide with p_j through degree eight. The polarized recurrence L_v(P(w(u),w,v) q(u))=0 for deg q<=3 follows by interpolation from the nine light v, since its degree in v is <=8. This does not require any double point, and holds for every v, including rich v. P at each fixed v splits in the nine light w by the rectangular projection identity. The exact centered-quintic rigidity lemma proved in A103 section 2 ([CenteredQuintic103.cpp](../sims/CenteredQuintic103.cpp)) now gives a five-point virtual multiset C_v in F17^2 with the same characteristic polynomial in ALL directions. We take that lemma as a dependency (not a fresh independent census).

At a rich v let g=1_(A_v)-1_(C_v), with the latter a multiplicity function. A_v is a 22-point simple set. Then g has total mass 17, negative mass k<=5, positive weights all 1, and its projections n_w(c) are identically 1 in the nine light w. In any rich w, n_w(c)<=8 because the actual A_v projection is bounded by the global cap nine minus the point on L. We will contradict the existence of this single signed row. No track alignment across v is needed.

## 2. Profile rigidity

For j=0,...,8, the homogeneous moment M_j(w)=sum_u g(u)w(u)^j vanishes identically since it vanishes on nine light directions. Thus the reduced polynomial for n_w(c) modulo17 has degree <=7: the field sums against c^j successively force the coefficients of degrees 16 down to 8 to vanish. A nonnegative profile has mass17; its root polynomial H=s^17+R, deg R<=8, by Newton identities. As H divides (s^17-s)H', it divides (R+s)H' of degree<=15. Either H'=0, so all mass is concentrated at one value (forbidden in a nonuniform direction by cap8), or R=-s, so n_w is uniform1.

If a profile has a negative value, translate that value to argument 0. Enumerate its eight values at 0,...,7 in [-5,8], with negative mass<=5, positive mass<=22, and first value negative. Interpolate the other nine entries modulo17 and lift uniquely to this interval if possible, then impose the same mass bounds and signed sum17. [Exact C++ census](../sims/mass252-simple-agent91/signedprofile5.cpp) visits 34,613,662 recursion nodes and finds 216 normalized profiles, with the three histograms:

|type|negative mass|square sum|normalized profiles|sorted values|
|---|---:|---:|---:|---|
|A|5|85|72|-3,-1,-1,0,0,0,0,1,1,1,1,1,1,3,3,5,5|
|B|5|85|80|-1,-1,-1,-1,-1,0,0,0,0,1,1,1,3,3,3,5,5|
|C|4|51|64|-1,-1,-1,-1,0,1,1,1,1,1,1,1,2,3,3,3,3|

The [checker](../sims/mass252-simple-agent91/signedprofile5check.py) includes all translations, giving 952 distinct profiles. It finds 544 profiles of square sum85 and first nonzero moment at j=9; 272 of square sum51 and first moment at j=9; and 136 of square sum85 and first moment at j=10. Here 'first' means among orders 9 through16, with 0 through8 zero by the construction. All arithmetic is exact mod17.

## 3. Pair identity eliminates k<=4 and M9=0

The signed pair identity is
    sum_(w,c) n_w(c)^2 = 17^2 + 17 sum_u g(u)^2.
If all profiles are uniform this implies sum g^2=1, impossible for integer total mass17. Thus some profile is nonuniform, and k>=4 by the census.

All negative points are simple: for a negative point of weight -h, the nine uniform lines through it have signed mass 1+h off the point and are disjoint off it. The complement off the point has signed mass 17+h-9(1+h), bounded below by -(k-h). Hence 17+k>=9(1+h), which for k<=5 implies h<=1. Positive weights were already simple. Therefore sum g^2=17+2k.

For k=4 every nonuniform profile has square sum51; at most nine can be nonuniform, so the pair identity would require 34 times their number to equal 272+34*4=408, i.e. 12 nonuniform directions. Impossible.

For k=5 the excess of the left side over the all-uniform baseline 18*17 is 272+34*5=442. If M9 is identically zero, every nonuniform profile must have first nonzero order 10 and square sum85; then the excess is a multiple of 68, contrary to 442. This uses the exact profile classification above. Consequently M9 is a nonzero binary form of degree9 with precisely the nine light directions as zeros. Every other direction is nonuniform, and precisely four have square sum85 and five have square sum51 by the pair identity.

## 4. Centered moment coupling eliminates k=5

Let K be the nine light directions and D(w)=product_(a in K) det(w,a), for chosen projective representatives. M9=lambda D with lambda nonzero. A common dilation of the affine plane scales M9 by a ninth power, and gcd(9,16)=1, so we normalize lambda=1. M10 is divisible by D and the quotient is homogeneous linear. A translation changes M10 by 10 w(b) M9 (all lower moments vanish). Thus a single translation sets M10 identically zero. Both operations preserve the projection cap, mass and uniform directions.

At each of the nine remaining directions the checker finds EXACTLY three profiles with prescribed M9=D(w) and M10=0, one of each histogram. The 17 PGL orbits of nine-element masks are generated by the full 4896-element group, with union of size C(18,9)=48620. For each mask, all three choices at each rich direction are enumerated. The pair identity leaves C(9,4)*2^4=2016 assignments; total 34,272 across masks. The degree-eleven moment must be divisible by D, with homogeneous quadratic quotient. Test its nine values by exact Gaussian elimination against the three monomial columns of degree2. **None of the 34,272 assignments passes.** This contradiction does not need any higher moment, point-set classification, global alignment, or five-negative geometric DFS.

Replay from sims/mass252-simple-agent91:
    g++ -O3 -std=c++20 signedprofile5.cpp -o signedprofile5
    ./signedprofile5 2>profile5raw.txt
    python3 signedprofile5check.py profile5raw.txt

Both programs completed locally, returning 216 normalized profiles, 952 translated profiles, 17 mask orbits, 34,272 incidence-compatible assignments, zero degree-eleven survivors.

## 5. Conclusion

A103's pointwise split quintic theorem makes the signed row unavoidable at any rich slice of the putative mass-nine line. Sections 2–4 exclude it even at negative mass five (the earlier A103 signed obstruction covered only k<=4). Therefore the simple e=1 mass252 pair has cap eight. The non-simple case was conditionally excluded earlier. The next frontier is mass eight with ten light directions and a pointwise virtual sextic: A103's existing signed sextic obstruction covers negative mass<=6, so the missing obligation is pointwise splitting or exclusion of the nonsplit sextics at the smaller light-direction budget. No original-problem count change and no claim that the simple pair is fully excluded. The mathematical dependency and new certificates need independent review.

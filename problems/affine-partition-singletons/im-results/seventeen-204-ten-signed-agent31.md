# Ten-line pencils: exclusion of every good-unit case (mass 204)

**Author-level exact reduction, 2026-12-10, Agent31, #4332.** Under the mass-204 plane-blocking hypotheses and line-mass cap 12, every unit-containing ten-rich-line zero-direction quotient has *no* good unit lines. Its eight or nine unit lines are all parallel or all concurrent. This applies to both one triple and two doubles, allows weighted multisets, and does not exclude the remaining zero-good cases.

## Geometry and isolation

Use [the ten-line geometry theorem](seventeen-204-ten-geometry-agent31.md) and [the cap/completion lemma](seventeen-204-linecap-pencil-agent57.md). All polynomial moments of degree at most 15 vanish in F17. Let g be the number of good units (at least four distinct crossing sites), and suppose 1 <= g <= 5. Complete their collinear exclusive graphs to full affine lines and subtract their point indicators from f, giving a signed function G. At every quotient site meeting only good lines the original multiset equals the completed multiset (Newton identities in the completion lemma). Each good line must meet at least five distinct sites on uncompleted lines, by cap 12.

The remaining b=10-g lines consist of bad units (at least three, with at most three distinct crossing sites each) and one or two heavy lines. Bad units are all parallel or all concurrent. Fix a bad unit and multiply G by the product of the b-1 other uncompleted quotient line equations. On its plane we obtain vanishing weighted moments of total degree B=16-b=6+g. The signed mass on each surviving fibre is one. At a surviving site where no good line crosses, the signed fibre is a singleton; at a site with m good lines it is an actual (m+1)-multiset minus an arbitrary completed m-multiset. In total the m's are at most g.

For parallel bad units the polynomial weight D(s) on the chosen plane has degree at most two, with one factor per nonparallel heavy line. For concurrent bad units put the common centre at s=0 and transform t=1/s, z'=z/s. If the original isolator has degree d0, then D0(s)=constant*s^d0 times the factors (1-u/s) for noncentral, nonparallel heavy lines. In F17^*, a moment with original exponents a,j becomes a moment with weight
D(t)=t^(b-d0) times those (1-u*t) factors,
and exponent B-a-j of t and exponent j of z'. Indeed t^(-d0-a-j)=t^(16-d0-a-j). The original centre is annihilated by another bad-unit factor, and t=0 is killed by the transformed weight. The new weight is a nonzero polynomial of degree at most three: each heavy line can contribute at most one to its degree, beyond the initial factor t. A good line cannot pass the centre, since it would meet at most one bad-unit site plus two heavy sites, less than five. In both geometries, the number k of distinct killed sites and the number c of surviving good-crossing sites satisfy k+c <= 3. If c=0 there is nothing to recover. We require recovery for every c>=1.

## Exhaustive local lemma

Let D be the isolating polynomial (take monic), D=U H where U is the product of its distinct root factors. Let R be the monic product of the c surviving good-crossing factors. Write F(s) for the signed first power sum of the fibre at D(s)!=0. The polynomial representing the function D F on F17, set to zero at killed sites, has degree <=16-B by the vanishing moments of F against s^a, a<=B-1. Thus F=Q/H away from killed sites with deg Q<=16-B-k. Normalize the union of killed and good sites by an affine coordinate change to a subset of {0,1,t}, enumerating t=2,...,16 and all killed/ordinary role assignments and root multiplicities with deg D<=3. When a repeated root occurs, translate it to zero, so H=s^h, h=deg D-k. There can be only one repeated root. Subtract an affine height function to set coefficients Q_h,Q_(h+1) to zero. The identically zero Q would give an affine exclusive graph at >=14 sites, contradicting cap 12; in the concurrent case undoing inversion maps an affine graph to an affine graph. Therefore scale the highest nonzero coefficient to one.

For j>=1 all moments of D R F^j against s^a, a+j<=B-c, vanish, since R kills the exceptional fibres. For j=2, D R F^2 = (U R/H) Q^2. The Laurent polynomial U R/H is monic with highest exponent k+c-h. For a>=h the field sum of s^a times this expression is minus its coefficient of s^16: at a killed nonzero root the numerator vanishes, and at a repeated root zero the factor U and a>=h force vanishing. If h=0, simple roots already vanish. No constant or degree >=32 term contributes (if D R is a nonconstant polynomial with h=0, its value at zero is included normally in the sum over F17, and sum of constants is zero). The degree bound is <=30-B-deg D<32. Hence coefficients at exponents 16-a, h<=a<=B-c-2, must vanish in (U R/H)Q^2.

Enumerate Q from high degree downward. A forbidden highest exponent rejects that leading degree. When selecting Q_i, the coefficient at exponent (k+c-h)+L+i, where L is the leading degree, equals 2 Q_i plus a known expression in higher coefficients (monicity and L>i). If forbidden, solve this equation rather than branching. Otherwise enumerate all field values except the shear-fixed coefficients, which are zero. Test all remaining D R moments directly at the exclusive sites, including the omitted low-a tests.

For each remaining Q, recover the true signed moments M_j at the c good sites for j<=B+1-c. The residual between the formal moments F^j and the true fibre moments has support in these sites; the c equations with a=0,...,c-1 form an invertible Vandermonde matrix for D(s)(M_j(s)-F(s)^j). Check every additional a<=B-j equation. For each site and each m<=g-c+1, enumerate all negative m-multisets in F17. Add their moments to the recovered signed moments. The first m+1 power sums determine the positive (m+1)-multiset uniquely by Newton (m+1<=6<17). The program stores this injective map for all multisets and tests the remaining known moments. Record the least m allowing an extension and the least m allowing a negative height absent from the positive multiset. The sum of the least m's must be <=g; to test an absent height replace one site's least m by its least absent m. This relaxation imposes neither a global collision budget nor compatibility of separate good completions, so every actual configuration is included.

Compile and execute:
```
g++ -std=c++17 -O3 Pencil10Signed31.cpp -o signed31
./signed31
```
[Exact code](../sims/Pencil10Signed31.cpp), local/remote Git blob bed26a958f90c12288e1129d81cd5384b3e71e3e. Output:
```
g=1 profiles=142 nodes=132839 leaves=80478 clean=88 extended=22 absent=0
g=2 profiles=278 nodes=376109 leaves=317085 clean=50 extended=1 absent=0
g=3 profiles=293 nodes=55480 leaves=37368 clean=15 extended=0 absent=0
g=4 profiles=293 nodes=21948 leaves=18092 clean=0 extended=0 absent=0
g=5 profiles=293 nodes=3181 leaves=2180 clean=0 extended=0 absent=0
```
The 1299 profiles give zero absent-height candidates. Independent review pending. This certificate permits repeated heights in both multisets.

## Apply recovery to a completed good line

All its fibres meeting only good lines are correct. Every other site on it which meets bad units but no heavy line is a singly bad site: for parallel units they are distinct, and for concurrent units the good line avoids their centre. The lemma guarantees the completed height is present at every such site (regardless of multiplicity). Only sites meeting the at most two heavy lines can be omitted. Therefore the completed affine line contains at least 15 support points of f, contradicting the cap 12. This excludes every g>=1 case of r=10. The surviving ten-line configurations have all eight or nine units bad, parallel or concurrent, plus at most two heavy lines. No change of the global bound or original count is asserted.

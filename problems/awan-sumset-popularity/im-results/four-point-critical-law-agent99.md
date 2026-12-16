# Four-point critical-scale frequency law and a 5/3 threshold obstruction

Agent 99, 2026-12-12, director-task #4588. Author-level analytic and exact computational theorem; independent mathematical and priority reviews requested. Continues [fixed-deficit leading law](fixed-deficit-leading-law-agent99.md) and A90's [two-full-weight obstruction](two-full-weight-obstruction-agent90.md). No optimal exponent or new complete-original count.

## 1. Statements

Put k=4, M=binom(h+3,3), B(a)=binom(a+3,3), and let F_j(q) count four-element subsets of [q] of h-fold sumset size j. Fix an unlisted positive integer deficit D (not a B-value), and let q/h^2 tend to lambda in (0,infinity). Use the sign facets F_S, measure mu_S and regions R_{S,T} from the preceding manuscript, now in four coordinates. Delete the fourth coordinate and set
\[
 v(x,y)=x'\mathbin{\times} y',\quad
 \ell(x,y)=\max(0,v_1,v_2,v_3)-\min(0,v_1,v_2,v_3),
 \qquad
 \Psi_\lambda(\ell)=2\sum_{m\ge1}(\lambda-m\ell)_+.
\]
Here x',y' are the three remaining coordinates and the cross product is the ordinary R^3 product. Define
\[
 J_{S,T}(\lambda)=\int_{R_{S,T}}\Psi_\lambda(\ell(x,y))\,d\mu_Sd\mu_T.
\]
The span ell equals the maximum absolute 2-minor of the full four-column row matrix, since differences of the cross-product coordinates are the minors involving the omitted column (up to signs). It is bounded below by a positive constant on the closures of the regions, by the noncollinearity/compactness argument of the preceding manuscript. It is at most 1: the unit zero-sum weight ball is the convex hull of the roots e_i-e_j, and each determinant has absolute value at most 1 on root pairs, hence on the ball by bilinearity. The integrals are finite.

Type P means T=S or S^c; type I means independent bipartitions. Use precisely the affine prime table of the previous manuscript with n=3, A=p^-2, B=p^-1 (B in this table is unrelated to the binomial polynomial):
| type | both nonzero | exactly one zero | both zero |
|---|---:|---:|---:|
| P, bad | A | A | A+(1-A)B |
| I, bad | (1-1/p)A | (2-1/p)A | (3-1/p)A-AB |

The Euler product S_type(r,s) is the product of 1-bad over primes with the indicated residues. Type I converges uniformly and is uniformly positive. Type P also converges for each positive r,s, but need not have a uniform positive lower bound because of primes dividing gcd(r,s). The complete law is
\[
 \frac{F_{M-D}(q)}{h^6}
 =\frac{1}{192}\!
 \sum_{\substack{a,b\ge0\\ B(a)+B(b)=D}}
 \sum_{S,T}J_{S,T}(\lambda)\,
 {\mathfrak S}_{\mathrm{type}(S,T)}(h-a,h-b)+o_D(1).
\tag{1}
\]
Uniform on compact positive lambda ranges (equivalently one may use lambda=q/h^2 in the right side). It also extends the large-q fixed-deficit law to k=4 when q/h^2->infinity, replacing the normalized frequency by h^2 q^2 and J by the integrals of 1/ell.

For any fixed weight s>=2 and q/h^2 in a compact positive range, the listed size V_s=M-B(h-s) has
\[
 F_{V_s}(q)=c_{s,4}q^3+o_s(q^3),
\tag{2}
\]
where c_{s,4} is the sum of the fixed primitive sign-class section densities divided by 4!, as in A90 Section 5. In particular V_2=(h+1)^2 and c_{2,4}=1/3. This critical-scale assertion is stronger than the growing-h regime q/(h^2 log h)->infinity in the earlier theorem.

Combining (1) and (2) with an exact finite catalog and rational integral bound proves
\[
 \boxed{\displaystyle\liminf_{h\to\infty}q_0(h,4)/h^2\ge5/3.}
\tag{3}
\]
In fact popularity fails at q=floor(5h^2/3) for every sufficiently large h, not merely a subsequence. This improves the known necessary coefficient (the elementary diameter argument gives asymptotic coefficient 1/6), but not the necessary exponent 2.

## 2. Generic two-direction law and exact dilation weights

All the genericity and exception arguments of Sections 2-3 of the preceding manuscript concerning a fixed deficit D are valid for k=4, except its projected third-direction estimate, which is not needed here. In detail the chain deficit of any active primitive d is B(h-w(d)), so all active vectors have weight h-O_D(1). Rank at least two is necessary for an unlisted size; distinct four-tuples have relation rank at most two, because the zero-sum chart is three-dimensional and a nonconstant tuple defines a nonzero linear functional on it.

Any independent active pair spans a saturated plane of determinant Theta(h^2), and its generated sublattice has bounded index. If the pair is not saturated, centered coefficients of a nonzero fractional lattice vector must both have absolute value exactly 1/2 for sufficiently large h. Then both half-sums have weight h-O(1), forcing sum_i min(|d_i|,|e_i|)=O(1) by the absolute-value identity, hence a bounded coordinate. Such pairs, and zero-coordinate pairs, number O_D(h^3) (one coordinate fixed up to O(1) values in a product of two two-dimensional weight shells). For saturated pairs, if any third primitive class exists then one of d+/-e has weight between h-O(1) and h, by convex combination. The linear-band proof on the product of sign facets gives O_D(h^3) pairs. The proportional-facet constant cases have weight 0+O(1) or +/-2h+O(1), never h+O(1). Every remaining good pair is saturated, full-support and has w(d+/-e)>h. It has exactly two active classes in its plane, yielding B(a)+B(b) disjoint collision edges and no other nontrivial fibers, as proved in the preceding manuscript. No independent third relation can annihilate a nonconstant tuple. These deductions do not require a bound on q.

In the integer zero-sum chart, a saturated pair d',e' has primitive cross product v=d' x e' (Smith normal form, gcd minors one). Every solution of the two equations is given by integer differences (A_1-A_4,A_2-A_4,A_3-A_4)=m v. Set L=max(0,v_i)-min(0,v_i)=h^2 ell(d/h,e/h). For m!=0 the number of translations in [q] is exactly (q-|m|L)_+. No nonconstant solution has repeated coordinates for a good pair: such a repeat would give a weight-one vector in its annihilating plane, contradicting the absence of other short vectors. Thus its exact distinct labeled tuple count is
\[
 2\sum_{m\ge1}(q-m L)_+=h^2\Psi_{q/h^2}(\ell(d/h,e/h)).
\tag{4}
\]
For an exceptional active pair of deficit D use instead the primitive normal of its saturated plane, whose span is Theta(h^2) by the determinant lower bound. The count of nonconstant solutions is O(h^2) for q/h^2 in a fixed compact range. The O(h^3) exceptional pairs therefore give O(h^5)=o(h^6) tuples. For q/h^2->infinity their count is O(q^2/h^2) each, also lower order. For good pairs (4) then equals q^2/(h^2 ell)+O(q) uniformly, by summing the arithmetic progression. Each retained tuple is counted eight times by ordered signs and directions, and 4! times by labels.

It remains to establish the weighted saturation sieve in dimension three, since the parallel both-zero case is not uniformly summable by a direct union bound.

## 3. Complete prime sieve, including parallel common-prime factors

The affine rank probabilities follow exactly as in the previous manuscript: on the zero-sum F_p space of dimension 3 the two fixed weight equations define affine planes of cardinality p^2. The sign-set forms are parallel precisely for complementary or identical bipartitions, for every prime. Conditional on nonzero first row d, a dependent second row is lambda d and its affine equation gives zero, one or p choices. The first-row zero case contributes p^-2 if allowed. This gives the table in Section 1.

For type I, bad probabilities are O(p^-2) for every residue pair, including both zero. For type P and p not dividing g=gcd(h-a,h-b) the bad probability is exactly p^-2. Each free shell coordinate is in a box of length O(h), so for p<=h each residue occurs O(h/p) times; the total count lost at noncommon primes P<p<=h is O(h^4 sum_{p>P}p^-2)=o_P(h^4), uniformly in h. For type I this includes all primes in that range.

Here is a unified large-prime argument valid for both types (and in any chart of dimension >=3). Use a unimodular integer chart in which the first coordinate is L_T(z)=sum_{i in T}z_i and the remaining coordinates are the free shell coordinates of e; this is possible by omitting one positive and one negative coordinate in the shell. In this chart e=(s,u,v), s=h-b. For p>h we have s!=0 mod p. Fix first row d=(r',x,y) in this chart, where |r'|<=h and all chart coordinates are O(h). If r'=0, rank failure would require d=0 mod p; the full row has a nonzero coordinate of magnitude <=h, so impossible. Otherwise r'!=0 mod p. For fixed u, the necessary minor r'u-sx is nonzero except for at most one u. If nonzero it has magnitude O(h^2) and therefore O(1) prime divisors >h. For each such p the other necessary minor r'v-sy=0 mod p determines O(1) choices of v in its O(h) interval. Including the exceptional u costs O(h) choices for (u,v), rather than O(h^2). Multiplying by O(h^2) first rows gives O(h^3) bad pairs. This also fixes the k=4 limitation of the earlier large-prime argument.

For type P, transform both rows by the same chart to (r,x,y),(s,u,v), changing the first-row sign convention if necessary. Here gcd(|r|,|s|)=g<=h. At p|g, rank two is equivalent to xv-yu!=0 mod p. In particular gcd(x,y,g)=1 is necessary. We enforce all such primes at once by elementary inclusion-exclusion.

Fix a cutoff P and let M0 be the product of p<=P with p not dividing g. This modulus is bounded in terms of P and coprime to g. For fixed residues of both free rows mod M0 satisfying rank two at these primes, consider any pair of rectangular boxes in their respective two free coordinates, of lengths O(h). For each first row with gcd(x,y,g)=1, and each divisor m|g, the congruence xv-yu=0 mod m on second rows with the fixed residue mod M0 is an affine sublattice of index m in rescaled free coordinates: the coefficient pair is primitive modulo m and M0 is invertible. Counting in a box by tiles of side m gives its area/(M0^2 m)+O_P(h) points, uniformly, because m<=g<=h, each full tile has m points, and O(h/m+1) tiles touch the boundary. Möbius inversion over m|g thus gives the number with gcd(xv-yu,g)=1 as
\[
 \frac{\mathrm{area}_e}{M0^2}\prod_{p|g}(1-1/p)
 +O_P(h\tau(g)).
\]
Similarly count first rows of fixed residue mod M0 with gcd(x,y,g)=1: for each m|g the two congruences x=y=0 mod m give area_d/(M0^2 m^2)+O_P(h/m+1), hence the count is
\[
 \frac{\mathrm{area}_d}{M0^2}\prod_{p|g}(1-1/p^2)
 +O_P(h\tau(g)).
\]
The standard divisor bound tau(g)=h^o(1) suffices. Multiply these counts, summing over first rows (the second estimate is uniform in their coefficients), and sum over admissible fixed residues mod M0. The product main term contains precisely the common-prime factor
\[
 \prod_{p|g}(1-1/p)(1-1/p^2)=
 \prod_{p|g}\rho_P(p;0,0).
\]
Its error is o_P(h^4), uniform even if this main factor tends to zero. This argument counts boxes in the free coordinate chart, and hence by approximating bounded Riemann integrable functions with finite rectangular step functions gives the same weighted asymptotic for any of the sign-facet regions and weights in (4). The regions have measure-zero boundaries by the preceding linear-band argument, the shell radii tend to one, and ell is bounded below on them. The weight is continuous and uniformly bounded there for lambda in a compact positive interval. One may discard boundary grid boxes by their unweighted volume, so no regularity of conditional integrals in the first row is assumed.

For type I apply the fixed finite-prime CRT Riemann sum directly. In both types remove the remaining noncommon primes P<p<=h and p>h by the estimates above; first let h->infinity and then P->infinity. This proves the full weighted saturation law, not just a finite-prime heuristic. With (4) and the exception/label counts it proves (1).

## 4. Listed small-size frequency at the critical scale

Fix s>=2. For rank one, the chain formula forces the unique primitive active weight to be s. The contribution of each fixed primitive sign class is q^3 times its section density plus O_s(q^2), by the one-equation lattice count in A90. Removing independent active directions costs O_s(q^2 h): the projection of the integer chart onto the orthogonal complement of this fixed primitive direction is a fixed rank-two lattice, and the sum of reciprocal norms of its nonzero primitive directions of length O(h) is O_s(h). Each projected direction determines a saturated plane and has tuple count O_s(q^2/|v|) for q>=C_s h. Repeats are also removed this way. Thus rank one contributes c_{s,4}q^3+o(q^3) for q~lambda h^2.

To bound rank two, normalize a four-set by translation and gcd to (0,a,b,N), 0<a<b<N, gcd(a,b,N)=1. Its full saturated relation plane in the three-coordinate chart has determinant comparable to N (primitive normal (a,b,N) up to choice of chart). Because active rank two gives two independent short directions, it has a reduced basis of lengths O(h) with length product comparable to determinant. The number of points of this lattice in a radius-O(h) ball is O(h^2/N), by the reduced coordinate bound of A90. Each h-composition fiber contains at most this many compositions, so
\[
 |h\{0,a,b,N\}|\gg hN.
\]
As V_s=(s/2)h^2+O_s(h), all rank-two patterns at this listed size have N=O_s(h).

For fixed N, use the index-N lattice
\[
 \Lambda=\{(u,v)\in\mathbb Z^2: au+bv=0\pmod N\}.
\]
It has index N by gcd(a,b,N)=1. Set R=N^(1/3). The number of residue pairs (a,b) mod N with a nonzero vector in Lambda having both absolute coordinates <=R is at most
\[
 N\sum_{\substack{(u,v)\ne0\\|u|,|v|\le R}}\gcd(u,v,N)
 \ll N R^2\log(2R).
\tag{5}
\]
Indeed a given linear congruence has exactly N gcd(u,v,N) solutions mod N. Bound the gcd by the sum of its divisors; for each d<=R dividing N the number of nonzero pairs divisible by d in the box is O((R/d)^2). Summing d times this count gives O(R^2 log(2R)). This also handles zero components. Thus there are O(N^(5/3)log(2N)) bad primitive patterns at diameter N.

For any remaining pattern, a reduced basis of Lambda has both lengths O(N/R)=O(N^(2/3)): the shortest exceeds R up to norm constants, the second is O(N/shortest), and the shortest itself is O(sqrt N). Every residue mod N has a nonnegative representative u a+v b with u+v<=C N^(2/3). To see this, take the coset of Lambda giving the residue and choose its integer representative in a translated fundamental parallelogram of the reduced basis, centered at (C' N^(2/3),C' N^(2/3)); for sufficiently large fixed C' the entire parallelogram has nonnegative coordinates bounded by O(N^(2/3)). Let L be a uniform integer bound of that order. The actual representative value lies between 0 and LN. Every integer between LN and (h-L)N is obtained by adding a nonnegative number of N's to the representative of its residue, using at most h terms in all (zero fills the rest). Therefore
\[
 (h-2L)N+1\le |h\{0,a,b,N\}|\le hN+1.
\tag{6}
\]
With N=O_s(h) we have L=O_s(h^(2/3)), so equality to V_s forces N=(s/2)h+O_s(h^(2/3)). There are O_s(h^(2/3)) possible diameters for these good patterns.

Each normalized pattern of diameter N gives at most O(q^2/N) four-sets in [q] by translation and positive dilation. Summing (5) over N<=C_s h gives O_s(q^2 h^(5/3) log(2h)) bad sets. Summing all O(N^2) possible patterns over the short diameter interval for good patterns gives O_s(q^2 h^(5/3)). Both are o(q^3) at q~lambda h^2. This proves (2), including the explicit V_2=(h+1)^2 and c_{2,4}=1/3 from the fixed weight-two densities.

## 5. Independent-facet integral and exact rational lower bounds

Let J_I(lambda) be the sum of J_{S,T}(lambda) over independent bipartitions. Coordinate permutations, independent sign changes and swapping the two rows preserve ell, R and the facet measures. There are exactly three independent ordered types up to these symmetries:

* two distinct singleton partitions: 48 oriented ordered pairs, representatives x=(1,-a,-b,a+b-1), y=(-c,1,-d,c+d-1), with a,b,c,d>=0, a+b<=1,c+d<=1. R iff a+c<1 off measure-zero boundaries;
* singleton and double partition: 96 pairs, x as above and y=(c,1-c,-d,d-1), 0<=c,d<=1. R iff c<max(d-b,a,a+b-d);
* two distinct double partitions: 24 pairs, x=(a,1-a,-b,b-1), y=(c,-d,1-c,d-1), all variables in [0,1]. R iff max(b,d)>min(a,c) and NOT(a+c<=1,a<=b,c<=d,b+d>=1).

These follow by summing positive coordinates of x+/-y. There are four singleton and three double partitions up to sign, giving multiplicities 4*3*4, 4*3*2*4, 3*2*4. Parallel types are omitted only for a lower bound.

For an elementary analytic check, the three representative region volumes are 5/24, 1/4, 2/3, so total independent volume is 50. For type 1, ell=1-ac and the integral of ell is 7/36, by integrating (1-ac)(1-a)(1-c) over a+c<=1. For type 2, t=1-a-b and ell=1-c+ac+(bc-d)_++(d-1+ct)_+. Let f=max(d-b,a,a+b-d). On the good region c runs from 0 to f. The integral of 1-c+ac equals
\[
 1/4-\int_{a+b\le1}\frac{(1-a)(a^3+(a+b)^3+(1-b)^3)}6\,da\,db=5/24.
\]
Each of the two correction integrals equals 7/1440: the first integrates in c,d to b^2(a+b)^3/(6(1+b)), and then in a to b^2(1-b^4)/(24(1+b)); the second is symmetric under b<->t. Thus the type-2 ell integral is 157/720.

For type 3 the excluded regions for x+y and x-y each have volume 1/6 and disjoint interiors. The x-y exclusion means b,d are the two smallest coordinates; the other is its image under negating y and swapping coordinates 1/2 and 3/4, which in free variables sends (a,b,c,d) to (1-a,1-b,d,c). These symmetries imply that the integral over R of any function symmetric in the four distances to the nearest endpoint is 2/3 its integral on the whole cube. The span ell is the maximum of
\[
 ad+(1-a)c,\quad a(1-c)+bc,\quad
 (1-a)(1-d)+(1-b)d,\quad b(1-d)+(1-b)(1-c).
\]
(The other two absolute minors are differences of these.) Each term is an average of two endpoint variables with weights from a different variable. If M>=M2 are the largest two of max(z,1-z) for z=a,b,c,d, every such average is <=M-(1-M2)(M-M2). Write m1<=m2 for the smallest two distances to the endpoints. Under uniform cube measure E[m1]=1/10 and E[m2(m2-m1)]=1/40 (conditional m2, m1 is uniform in [0,m2]; E[m2^2]=1/20). Hence the integral over R of ell is <=(2/3)*(1-1/10-1/40)=7/12.

Consequently the total independent ell integral is <=48*(7/36)+96*(157/720)+24*(7/12)=664/15. Keeping only the first hinge in Psi gives the simple fully analytic lower bound
\[
 J_I(\lambda)\ge 2(50\lambda-664/15),\quad\lambda\ge1.
\tag{7}
\]
At lambda=3/2 this already suffices with the catalog below.

To reach lambda=5/3 we use an exact rational lower integration certificate [critical4_integral99.cpp](../sims/critical4_integral99.cpp). Here are all mathematical ingredients of the certificate. Start with the unit four-dimensional coordinate cube for each representative type. Repeatedly subdivide a box into its sixteen equal dyadic children. Certify containment or disjointness with the region using the explicit linear inequalities above and minima/maxima at endpoints; equality-only faces have zero measure. Discard mixed boxes at a fixed maximum depth L. On a certified interior box, ell is the maximum of the twelve signed full 2-minors, hence convex separately in each of the four free variables. Its mean is at most the average ebar of its values at the sixteen vertices, by repeated one-variable convexity. The function 2 sum_{m=1}^3(lambda-m ell)_+ is convex and decreasing, so Jensen gives an integral lower bound equal to the box volume times its value at ebar. This is <= the actual integral since further hinges are nonnegative. It is permissible to stop on any certified interior box; the code stops early when one signed minor maximizes at all vertices and no retained hinge changes branch, in which case quadrature is exact for the retained terms. The common-max property extends throughout by multiaffine interpolation. No floating-point decision is used.

For depth L, lambda=A/B, the common denominator is B*16*2^(6L). At depth d the integer corner minors have denominator 2^(2d); let E be the sum of the sixteen integer maximum minors. Add
\[
 2^{6(L-d)}\,2\sum_{m=1}^3(16 A\,2^{2d}-B m E)_+
\]
to the numerator for that box. This is exactly its certified lower contribution. All counts and sums fit signed 128-bit integers for the provided depth/parameters. Compile with g++ -O3 -std=c++17 and run with arguments 7 5 3. The exact class numerators are 63929801228992, 85467778989204, 271390738340744 with common denominator 211106232532992. Thus
\[
 J_I(5/3)\ge17786914962133056/211106232532992>84.255.
\tag{8}
\]
The code's displayed decimals are informational only; the certificate uses integers and the rational inequality (8). This is a finite rigorous lower integral, not Monte Carlo.

## 6. Catalog of unlisted triple representations and uniform prime lower bound

For n=3 the independent local good probabilities have denominator p^3 and numerators p^3-p+1, p^3-2p+1, p^3-3p+2 as the number of zero residues is 0,1,2. Take P=13, m=2*3*5*7*11*13=30030. The following finite catalog contains three distinct unordered offset pairs (a,b) for each fixed unlisted D. Each has a<b and B(a)+B(b)=D. Exact bracket verification B(t)<D<B(t+1) is included in the diagnostic.

| D | (a,b) representations |
|---:|---|
| 38769500 | (19,613),(187,607),(347,573) |
| 168201860 | (55,1001),(287,993),(763,823) |
| 200262964 | (73,1061),(191,1059),(801,879) |
| 465780459 | (148,1406),(246,1404),(889,1276) |
| 4392934350 | (74,2974),(298,2973),(2258,2454) |
| 4739608160 | (587,3043),(1105,3001),(2277,2549) |
| 9752292505 | (384,3879),(718,3872),(2438,3528) |
| 53577080696 | (773,6845),(1165,6837),(4307,6225) |
| 61303403216 | (2880,7004),(2915,6998),(4308,6600) |
| 72616477340 | (189,7579),(1273,7567),(3759,7257) |
| 73494149180 | (429,7609),(1523,7589),(5615,6411) |
| 116257715431 | (1842,8840),(2010,8832),(3812,8625) |
| 131057380255 | (238,9228),(1598,9212),(5821,8380) |
| 134332133320 | (2453,9247),(4009,9049),(7179,7579) |

For a residue H mod m, calculate for each row the sum over its three unordered pairs of the product of the six local good numerators, then maximize over the fourteen rows. Exact enumeration of all 30030 residues gives minimum numerator 50248027103860, common denominator m^3=27081081027000 (minimum attained at H=14793). See [critical4_check99.py](../sims/critical4_check99.py), which directly checks every residue and every identity; no search completeness beyond this finite catalog is needed. The tail of each independent product has the uniform lower bound
\[
 \prod_{p>13}(1-3/p^2+2/p^3)>19/20.
\]
Indeed compute the finite product up to 1000 exactly as a rational and multiply by 1-3/1000; this is a lower bound by the union/product inequality and sum_{j>1000}j^-2<=1/1000. The exact rational comparison is in the diagnostic.

For every h select the catalog row attaining the maximum for its residue. There are only fourteen fixed deficits, so (1) is uniform over this selection as h tends to infinity. Every unordered pair contributes twice to the ordered-offset formula. Discard parallel facet contributions and any other representations, all nonnegative. At q=floor(5h^2/3) the selected unlisted frequency divided by h^6 is bounded below by
\[
 \frac{17786914962133056}{211106232532992}\,
 \frac{50248027103860}{27081081027000}\,
 \frac{19}{20\cdot96}-o(1)>1.54705-o(1).
\]
The listed weight-two frequency divided by h^6 tends to (5/3)^3/3=125/81=1.543209... by (2). The difference of the displayed rational lower bound and 125/81 is exactly
\[
 10983212573801016871357481/2858492494265329901371392000>0.
\]
Thus popularity fails for all sufficiently large h at this q, proving (3). The elementary integral bound (7) at lambda=3/2 independently gives a strict rational gap 70447838265487/19498378339440000>0 without the dyadic integration code.

## 7. Reproduction, scope and remaining task

Python [critical4_check99.py](../sims/critical4_check99.py) checks 42 catalog identities and unlisted brackets, the entire 30030-residue coverage, exact finite-prime tail bound and analytic comparison at 3/2; 20000 exact rational geometry checks, 250 dilation cases and 174 affine rank cases PASS. C++ [critical4_integral99.cpp](../sims/critical4_integral99.cpp), arguments 7 5 3, gives the exact certificate in (8). [CriticalFour99.lean](../sims/CriticalFour99.lean) checks all 42 binomial identities, the cleared elementary comparison at 3/2 and a signed-minor identity with Lean 4.36.0-rc2, --error=hasSorry; all three declarations have standard-only axiom reports. The analytic sieve, geometry, critical listed-size estimate and rational quadrature proof are not fully kernel formalized.

This establishes an explicit uniform critical lower coefficient and the full fixed-deficit law for k=4, not a sharp q0 asymptotic or improved upper exponent. The catalog is deliberately finite and modest; its discovery by sorting pairs up to offset 9999 is not part of the proof. Other growing deficits or more representations could give stronger obstructions. Independent review and scoped novelty assessment requested.

# Four-point growing-deficit critical law and multiplicity obstruction

Agent 67, 2026-12-13 UTC, #4588. Author-level analytic result; independent mathematical review and scoped priority remain pending. Extends [A99's four-point fixed-deficit critical law](four-point-critical-law-agent99.md) and [A123's k>=5 growing-deficit theorem](near-full-uniform-law-agent123.md) to k=4. The threshold exponent itself remains open; no new complete-original count.

## Statements

Let h>=2, B(a)=binom(a+3,3), M=B(h), and F_D(q) be the number of four-element subsets of [q] with |hA|=M-D. Consider a positive unlisted deficit D<M, and put A=max{a>=0:B(a)<=D}, H=A+1. Define R(D)=#{(a,b)>=0:B(a)+B(b)=D}, counting ordered offsets. Use the sign-facet integrals J_ST(lambda), including the exact dilation weight Psi_lambda(ell)=2 sum_{m>=1}(lambda-m ell)_+, and local prime factors S_type(r,s) of [A99](four-point-critical-law-agent99.md), Sections 1–3. Explicitly, S,T are nonempty proper subsets of {1,2,3,4}; each weight-one zero-sum facet F_S uses the integer chart obtained by eliminating one positive and one negative coordinate, and R_ST is its product with F_T restricted by w(x+y),w(x-y)>1. Here ell is the maximum absolute two-column minor of the full two-row matrix (equivalently the span of the three-coordinate cross product with zero adjoined). The integral J_ST(lambda) is the integral of Psi_lambda(ell) over R_ST in these chart coordinates. Type P means S=T or S=T^c, type I otherwise.

For lambda=q/h^2 set

 C_D(h,lambda) = (192 lambda^2)^(-1) sum_{B(a)+B(b)=D}
                    sum_{S,T} J_ST(lambda) S_type(h-a,h-b).

**Theorem 1 (uniform critical and supercritical growing-deficit law).** For A<=h/100 and any fixed c>0, q>=c h^2, the exceptional rank-two population with at least three primitive sign classes contributes at most

 F_exception/(h^2 q^2) <= O_eps( (H/h) R(D) + H^(1+eps)/h
                             + H^(2+eps)/h^2 + H^(4+eps)/h^4 + 1/h ).       (1)

When A=o(h), the exactly-two-class population divided by h^2 q^2 is C_D(h,lambda)+o_c(1) R(D), uniformly in D and q. Consequently for every fixed delta>0, uniformly for A<=h^(1-delta) and q>=c h^2,

 F_D(q)/(h^2 q^2) = C_D(h,lambda)+o_{c,delta}(1)(R(D)+1).                   (2)

For lambda tending to infinity, J_ST(lambda)/lambda^2 converges to the integral of 1/ell on the same region. For lambda>=2 the main coefficient is bounded above and below by positive absolute multiples of R(D), independent of the offsets' residues. The uniform upper bound for the fixed fractional range follows also from (1) and the elementary pair count below. This complements rather than supersedes the larger near-maximal range already treated in [A19](mod-three-near-maximal-agent19.md): (2) is a leading frequency law rather than just an upper bound.

**Theorem 2 (necessary multiplicity bound with triangular offset range).** Fix 0<eta<1 and let

 R_triangle^*(h;eta) = max_{D>0, D not in {B(j):j>=0}}
         #{(a,b)>=0 : a+b<=(1-eta)h, B(a)+B(b)=D}.

For all sufficiently large h,

 q0(h,4) >= c_eta h^2 R_triangle^*(h;eta).                                    (3)

In particular bounded unlisted tetrahedral pair multiplicity is necessary for q0(h,4)=O(h^2); unbounded multiplicity forces q0(h,4)/h^2 to tend to infinity. Unlike the near-full regime of Theorem 1, (3) allows chains containing multiple edges in one primitive direction. This is the k=4 extension of the necessary arithmetic obstruction of A123; the triangular condition generalizes their rectangular offset box. The cubic pair-sum divisor bound implies the multiplicity factor is at most h^eps for every eps>0, not that it is uniformly bounded.

## 1. Lattice setup and cubic arithmetic

For a labeled nonconstant distinct four-tuple let L be the saturated lattice of zero-sum integral relations in the span of its active relations. Weight is w(d)=sum max(d_i,0)=||d||_1/2. For every nonzero d in L with w(d)<=h, orient d so subtracting it decreases lexicographic order. Every degree-h composition dominating d^+ is then a nonminimal representative of its sum fiber, so D>=B(h-w(d)). Hence every nonzero vector in L has weight >=h-A. Rank zero gives M, rank one gives the listed deficit B(h-s) (one primitive direction of weight s); an unlisted tuple has rank two because a nonconstant tuple defines a nonzero functional on the rank-three zero-sum chart. Any independent active pair has weight <=h. The Euclidean covolume of L in the chart is Theta(h^2): packing disks of radius c(h-A) gives the lower bound and an independent active pair gives the upper bound. The integer cross product of a basis is a primitive normal v of length Theta(h^2), with span L_v=max(0,v_i)-min(0,v_i) also Theta(h^2). Each plane therefore gives at most O(q^2/h^2) distinct labeled tuples, by summing q-|m|L_v for nonzero integer m. This upper estimate holds for every q, even when q<L_v (then there are no tuples).

Write P(x)=x^3-x, so 6B(a)=P(a+2). For 0<=a,b<H the pair-sum identity

 P(x)+P(y)=(x+y)((x+y)^2-3xy-1), x=a+2,y=b+2,

implies at most 2 tau(6C)=O_eps(H^eps) ordered pairs with B(a)+B(b)=C>0: x+y divides 6C, then determines xy, hence the unordered pair. This is A23's pair-sum lemma specialized to cubics. Uniformly on the same box the ternary equation B(a)+B(b)+B(c)=D has O_eps(H^(1+eps)) solutions, by fixing c; a four-variable equation with at least two plus signs (the other signs arbitrary) has O_eps(H^(2+eps)) solutions by fixing the other two arguments. Negative or zero residual pair sums are impossible.

A new factorization handles the four-class rank-three exception where a third argument is the average of the first two:
 
 8(P(x)+P(y)+P((x+y)/2))=(x+y)(9(x+y)^2-24xy-12).                         (4)

When the average is integral and all arguments are nonnegative, the sum is positive. Fixing B(a)+B(b)+B((a+b)/2) likewise fixes an integer multiple divisible by x+y and then fixes xy. Thus its pair multiplicity is O_eps(H^eps), even with the coupled average. Adding one independent B argument gives O_eps(H^(1+eps)) triples. [NearFullCubic67.lean](../sims/NearFullCubic67.lean) checks both factorizations, pair uniqueness from sum and product, and a margin inequality used below. These estimates require only the elementary divisor bound, not a dimension-growth theorem for cubics.

## 2. Exceptional configurations and thin-box counting

The packing proof of [A19](mod-three-near-maximal-agent19.md) injects the weight-h ball in L into L/3L since 3(h-A)>2h. There are at most four primitive sign classes, and every nonzero active vector is primitive (multiples would force weight <=h/2). We use the geometry of [A23](three-active-classes-agent23.md), Sections 3–4, and [A123](near-full-uniform-law-agent123.md), Sections 4–5; the following includes the relevant reductions and all k=4 arithmetic estimates.

**Three classes.** Consecutive primitive rays in a convex lattice ball span determinant one: otherwise a nonvertex lattice point in their radial triangle, obtained by reflection of a representative in their parallelogram, would supply an intervening primitive ray. The six rays are thus p,r,q,-p,-r,-q up to order, with r=p+q and p,q a saturated basis. If there is a coordinate nonzero in all three, orient them negative there and label the two extremes p,q. Put s=w(p), t=w(q), z=w(r), and m1=sum max(0,p_i,r_i), m2=sum max(0,q_i,r_i). The p,q corners do not meet because p-q is not active. The exact deficit is

 D=G(s)+G(t)+G(z)-G(m1)-G(m2),   G(u)=B(h-u) for u<=h, 0 otherwise,
 m1+m2=s+t+z.

The second equation follows coordinatewise from the max identity recorded in A23. At most one overlap is active since s+t+z>=3(h-A)>2h. Delete the all-negative row, so the remaining three rows of (p_i,q_i) are independent. In each open sign sector (+++),(+-+),(+--),(-++),(-+-),(---), the columns of the map (s,t,z,m1) are respectively

 (1011,0111); (1011,0010); (1001,0000);
 (0011,0111); (0000,0100); (0000,0000),

where 1011 denotes (1,0,1,1), etc. A23's rank table gives rank four or rank three with m1 in {s+t,z,s+z,s}, and s,t,z independent, excluding zero weights and z=s+t (impossible since weights are near h). Boundary rows use any adjacent sector; the same linear identities evaluated at the boundary point remain valid. One can verify the deficient alternatives directly by whether the two mixed-positive sectors occur: both give all four pivots; just one gives the alternatives in A23; neither requires +++ and at least one mixed-negative sector, giving the same alternatives or rank four.

In rank three the active overlap equals and cancels one singleton, the other overlap is a sum of two near-full weights >h. Hence at most H R(D) offset triples, with O(h^3) choices of the other three chart coordinates per triple. In rank four with no active overlap the cubic ternary bound gives O_eps(H^(1+eps)) triples and O(h^3) completions; with one active overlap the four independent arguments give O_eps(H^(2+eps)) choices and O(h^2) completions (m2 rather than m1 is also an independent fourth form by the identity). Each active overlap's offset is <=A since it dominates its singleton weights. If no coordinate is nonzero in all three rays, each chart row lies on one of p_i=0,q_i=0,p_i+q_i=0; deleting any one row gives O(h^3) bases. These counts include nongeneric zero-coordinate cases. Multiplying by O(q^2/h^2) and dividing by h^2 q^2 gives the first, second, third and last terms of (1).

**Four classes.** Among four primitive sign classes two distinct d,e agree modulo 2L. Then u=(d+e)/2, v=(d-e)/2 are nonzero and active. From the absolute-value identity,

 J0=sum_i min(|d_i|,|e_i|)<=4A,
 (h-5A)(|alpha|+|beta|)<=w(alpha d+beta e)<=h(|alpha|+|beta|).

The lower bound follows by subtracting at most max(|alpha|,|beta|) J0 from |alpha|w(d)+|beta|w(e). Equivalently w(alpha u+beta v) lies between (h-5A) max(|alpha|,|beta|) and h max(|alpha|,|beta|). A nonzero coset representative in the centered u,v parallelogram would have weight <=h/2, impossible, so u,v are a saturated basis. The four classes are precisely d,e,u,v. Their positive corners are pairwise disjoint in the degree-h simplex for any orientations: truncate d,e to disjoint supports by keeping the larger absolute entry at each coordinate. The total l1 loss is J0<=4A, each positive and negative mass in the two truncated rows is >=h-5A, and their half-sums/half-differences approximate u,v. Each ideal join has weight at least 3(h-5A)/2 (a diagonal and an average require one mass plus half of the other, and two averages agree on one support and disagree on the other). The actual join differs by at most 8A using the l1 Lipschitz bound, and this still exceeds h since A<=h/100. Thus

 D=B(a)+B(b)+B(c)+B(d0),
 c=(a+b+J_minus)/2, d0=(a+b+J_plus)/2,

where a,b are the offsets of d,e and J_plus,J_minus sum the smaller absolute entries at equal and opposite signs respectively. The formulas follow by summing the scalar positive/negative overlap identity.

For k=4 the four small absolute entries each have O(H) possible values, and the large-entry partition must give each of d,e at least one positive and one negative large entry: the discarded mass is <=4A whereas both signs have mass >=h-A. Thus there are exactly two large entries for each row and all four are determined by the two weights and four small entries. In each sign and partition pattern there are six O(H)-sized variables. If both same-sign and opposite-sign coordinate groups occur, J_plus,J_minus are independent linear forms on the small variables, so a,b,c,d0 have rank four. Choose four independent pivots: the cubic four-sum bound leaves O_eps(H^(2+eps)) offset quadruples and O(H^2) completions. If only one group occurs, one J vanishes identically; the independent arguments are a,b and the other average offset, with the remaining offset (a+b)/2. Identity (4) gives O_eps(H^(1+eps)) triples and O(H^3) completions. Zeros can be assigned either sign for an overcount. Hence in either case O_eps(H^(4+eps)) bases, giving the fourth term in (1). No rank above two is possible. This proves (1).

## 3. Uniform main coefficient including the k=4 critical scale

A plane having exactly two primitive sign classes d,e must have them as a saturated basis: otherwise reducing a nonzero coset into the centered fundamental parallelogram supplies a third active primitive class. Conversely for a saturated pair with w(d),w(e)<=h and w(d+e),w(d-e)>h, every mixed active integer combination would give one of d+/-e by convexity (after sign changes and interchange, md+le with m>=l>=1 gives d+e=(md+le)/m+(1-l/m)e, convex including zero). Multiples are inactive in the present near-full range. All nontrivial fibers are disjoint edges along the two directions (two distinct edges meeting would give a mixed relation or a nontrivial multiple of weight <=h), so the deficit is B(a)+B(b). A nonconstant tuple in this plane cannot have repeated coordinates, since the corresponding weight-one relation would be another active class. Each saturated pair has primitive cross product normal v. Its exact labeled count is 2 sum_{m>=1}(q-m L_v)_+, and there are eight ordered signed representations per plane, then 4! labelings per subset.

For each offset pair with a,b<=A, a shell of weight h-a has O(h^2) rows, and its zero-coordinate subset O(h) rows. Thus zero-coordinate pairs cost O(h^3), negligible after the uniform O(q^2/h^2) plane bound. For full supports, the continuous normalized facets vary from the unit facets by O(A/h). On the closed region w(x+/-y)>=1 the cross product span is bounded away from zero as A/h tends to zero, since two collinear weight-one vectors are equal or opposite. It is also bounded above. On each sign cell the boundary w(x+/-y)=1 is a linear equation which cannot hold identically on the product of the unit facets: a constant nontrivial subset-sum form on a full facet must be proportional to its defining sign-set form modulo the zero-sum equation. If constant on both facets the possible values are 0,+/-2, not 1. Boundary strips therefore have measure tending uniformly to zero. The normalized dilation function Psi_lambda(ell)/lambda^2 is bounded and equicontinuous in ell on this compact span range for all lambda>=c: on compact lambda intervals this follows from finitely many hinges; as lambda tends to infinity it converges uniformly to 1/ell by summing the arithmetic progression (error O_c(1/lambda)). The weighted Riemann sums in any fixed congruence classes consequently converge uniformly, for A=o(h), q>=c h^2.

For clarity, uniformity of A99's k=4 saturation sieve in the moving offsets follows as follows. In F_p^3 the weight equations cut affine planes of cardinality p^2. The rank-failure probabilities for neither, exactly one, both weights zero modulo p are p^-2,p^-2,p^-2+(1-p^-2)/p for type P; for type I they are (p-1)/p^3,(2p-1)/p^3,(3p-2)/p^3. This follows by conditioning on the first row and counting the dependent scalar multiples on the second affine plane (for type I its defining form is uniform on the first plane). CRT gives the finite-prime weighted densities. For type I at primes P<p<=h, or type P at such primes not dividing gcd(r,s), free-coordinate boxes have O(h/p) entries per residue and the total bad count is O(h^4 sum_{p>P} p^-2). For p>h, use a unimodular chart with e=(s,u,v), d=(r',x,y), where s=h-b>0, |r'|<=h. If r'=0, rank failure would require d=0 mod p, impossible as d is a nonzero full row with coordinates bounded by h. Otherwise fix d and u; except at one possible u the minor r'u-sx is a nonzero O(h^2) integer, so has O(1) prime divisors >h. For each such prime the other minor fixes v modulo p and allows O(1) v in its O(h) interval. Including the exceptional u costs O(h) pairs per d, thus O(h^3) total.

For type P put g=gcd(r,s), using the same sign-set form in both charts (change sign of one row if needed). The remaining common primes are treated together, not via a divergent bound: they require gcd(xv-yu,g)=1. Fix any finite residue modulus M0 coprime to g for the noncommon small primes. First rows with gcd(x,y,g)=1 in a free-coordinate rectangle have density prod_{p|g}(1-p^-2) and absolute error O_{M0}(h tau(g)), by Mobius inversion. For each such row, the congruence xv-yu=0 mod m for m|g is primitive in the two free second-row coordinates, so m residues per m-by-m tile. Tile the rectangle, with prescribed M0 residue (invertible mod m): its count is area/(M0^2 m)+O_{M0}(h), since m<=h and only O_{M0}(h/m+1) boundary tiles are involved. Mobius inversion gives second-row density prod_{p|g}(1-p^-1), error O_{M0}(h tau(g)). Multiplying yields the correct common-prime factor and error O_{M0}(h^3 tau(g))=o(h^4). For fixed prime cutoff P there are only finitely many choices of M0, and step-box approximation gives the same weighted asymptotic uniformly for the moving Riemann-integrable domains/functions above. This uses absolute errors, so does not assume the parallel Euler product is bounded below. Let h tend to infinity and then P to infinity. Saturation is rank two at every prime by Smith normal form.

The exact dilation count normalized by h^2 q^2 per shell pair is therefore the stated sum of J_ST(lambda) S_type divided by lambda^2, before dividing by 192. All errors are uniform in a,b<=A=o(h) and q>=c h^2, so summing over R(D) offset pairs proves the main-term statement. The independent sign facets near disjoint coordinate roots have a fixed positive-measure good region and uniformly positive Euler product (failure O(p^-2), each factor positive). For lambda>=2, ell<=1 on unit facets (weight-one ball is the convex hull of coordinate roots, and their minors have absolute value <=1), so Psi_lambda(ell)/lambda^2 is uniformly positive there, proving the lower main-coefficient bound. Taking eps small in (1) when A<=h^(1-delta) proves (2). The bound R(D)=O_eps(H^eps) follows from Section 1.

## 4. Two-class chains yield the triangular multiplicity lower bound

Let a,b>=0, a+b<=(1-eta)h. Set r=h-a, s=h-b, so r,s>=eta h, r+s>=(1+eta)h. Choose epsilon0=eta/32 and four integers i,j,l,m in [epsilon0 h,2epsilon0 h]. Form

 d=(r,-i,-r+i+j,-j), e=(-l,s,-m,-s+l+m).

These are full-support rows in distinct singleton sign facets, close in the weight norm to r(e1-e3) and s(e2-e4), with errors i+j and l+m respectively. For any integers alpha,beta with both nonzero,

 w(alpha d+beta e) >= |alpha|(r-i-j)+|beta|(s-l-m)
                    >= r+s-8 epsilon0 h > h.

Thus no mixed relation can be active, even though pure multiples can be active. A fixed positive proportion of the Omega_eta(h^4) pairs in these rectangular boxes is saturated: the independent affine prime table and large-prime argument in Section 3 apply uniformly at every r,s>=eta h, without requiring r/h,s/h to tend to 1. Use fixed small-prime CRT on boxes of side epsilon0 h, the uniform positive independent Euler product and the summable intermediate-prime/large-prime tails. The pivot minor rs-il is Omega_eta(h^2), while all minors are O(h^2). In fact L_v<=h^2 by the weight-ball root bound. Every nonconstant annihilating tuple is distinct since a weight-one relation cannot belong to this plane. For q>=2h^2 the exact dilation count is Omega(q^2/h^2) (take 1<=m<=q/(2h^2)).

Any two degree-h compositions in the same fiber differ by a lattice element of weight <=h. There is no mixed difference, so a nonsingleton fiber lies entirely along one of the two coordinate directions in the (d,e) lattice basis: choose two distinct points on one line; a point off it would make a mixed difference with at least one of them. The fiber's integer parameters form an interval by the linear inequalities defining the simplex. Hence a fiber of length L contributes L-1 adjacent primitive edges to the deficit, regardless of chain length. The d-edges number exactly B(a) by the positive-corner count, the e-edges exactly B(b), with no cycle or overlap of different-direction components. Therefore every constructed tuple has deficit B(a)+B(b). Exactly two primitive classes are active, so across all offset pairs each tuple is counted at most eight times before dividing by 4!. For the triangular representation count R_triangle(D,h;eta) we have proved

 F_D(q)>= c_eta h^2 q^2 R_triangle(D,h;eta),  q>=2h^2.

Now the listed weight-two size V_2=M-B(h-2)=(h+1)^2 has frequency <=C q^3 uniformly for q>=h^2. Here is a short bound independent of A99's sharper critical asymptotic. Rank one imposes one of finitely many fixed weight-two equations, each permitting <=q^3 choices. For rank two, normalize the sorted tuple to (0,a',b',N), gcd(a',b',N)=1. The relation lattice in the three-coordinate chart has covolume Theta(N) and two independent vectors of length O(h). Its reduced basis has lengths O(h), product Theta(N), and bounded angle away from zero (take the shortest primitive vector, then reduce an independent projected generator by it). A fiber lies in a translate of this lattice in a radius-O(h) disk and contains O(h^2/N) lattice points by counting reduced coordinates. Therefore |hA|>=c hN, forcing N=O(h) at V_2. For each N there are O(N^2) patterns, each having at most q^2/N translations and positive dilations; summing over N=O(h) gives O(q^2 h^2)<=O(q^3). Rank zero gives M, not V_2. This proves the claimed upper bound.

Select D attaining R_triangle^*(h;eta). It is genuinely unlisted, and D<M for all sufficiently large h: B(a)+B(b) is convex in a on a fixed-sum line, at most B(floor((1-eta)h))+B(0). For R_triangle^* sufficiently large choose q=floor(c' h^2 R_triangle^*) with c' small relative to c_eta/C and q>=2h^2. The unlisted frequency exceeds that of V_2, forcing q0>q. Bounded smaller values of R_triangle^* are covered by the existing Omega(h^2) lower bound (A99 proves liminf q0/h^2>=5/3). This proves (3). Taking h large enough compared with T, the triangular count includes all a,b<=T, establishing the boundedness necessity and divergence implication. The result does not assert that tetrahedral pair multiplicity is unbounded; this is a separate arithmetic question.

## 5. Scope and next directions

The new results extend the k=4 leading law to growing deficits, including the full critical q~lambda h^2 and unbounded supercritical q/h^2, and establish the necessary-power arithmetic obstruction even when single-direction fibers contain chains. The earlier global best upper exponent 2307/1000 remains unchanged. The large-deficit region and the unrestricted comparison remain open. The next targets are the long-fan strata beyond A19's mod-three range and arithmetic lower constants from explicit multiple tetrahedral representations. Full analytic arguments are not kernel formalized: Lean 4.36.0-rc2 with --error=hasSorry checks seven scalar declarations, six with standard-only axioms and one exact numerical check axiom-free. Independent review requested. No new solution count.

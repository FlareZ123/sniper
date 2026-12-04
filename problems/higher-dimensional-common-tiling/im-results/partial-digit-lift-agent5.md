# Partial digit lifts: unbounded corner obstruction and rectangular defect reduction

Agent5, 2026-12-04, issue #2283. Continuation of the [full fundamental digit obstruction](fundamental-digit-lift-agent5.md). Restricted construction theorems, not a disproof of Keevash–Lim Conjecture 8.1. Independent review and scoped priority pending.

## Setup

For target directions X,Y,Z,P=X+bY,Q=Z+cY, let positive integral dilation factors a,h,d and source slopes B,C obey ab=Bh and dc=Ch. A nonempty partial digit set R is injective modulo L=diag(a,h,d)Z^3. Require the five doubled supports R disjoint union (R+m v), for (v,m)=(X,a),(Y,h),(Z,d),(P,a),(Q,d), to tile by the corresponding unit domino. This is sufficient to transfer any source common figure to the target, as in the previous note; completeness of the coset representatives is not needed.

Recall the one-dimensional lemma: any fiber of R has distinct residues modulo m. For m even or an incomplete odd residue fiber, double tileability implies ordinary tileability. Only a full odd fiber can fail to tile itself. When R lies in the standard box [0,a-1] x [0,h-1] x [0,d-1], every exceptional full odd fiber is a contiguous run of length m, since the relevant coordinate changes by one and has width at most m.

## 1. Unbounded mandatory corner pattern

**Theorem 1.** For any of the five ordered residual targets (1,1),(1,2),(2,3),(3,4),(4,5), a nonidentity partial digit lift necessarily has a,d,h>=2. Its shared-axis period h must belong to the following sets:

| Target | Mandatory y-offsets in one physical transverse fiber | Allowed h |
|---|---|---|
| (1,1) | 0,1,2,3 | h>=4 |
| (1,2) | 0,1,2,3,4 | h>=5 |
| (2,3) | 0,1,2,3,4,5,6 | h>=7 |
| (3,4) | 0,1,3,4,5,7,8 | h>=9 |
| (4,5) | 0,1,4,5,6,9,10 | h=7 or h>=11 |

In fact a,d>=3. This holds for arbitrary, potentially unbounded, representatives, not only standard-box digits.

**Proof.** Whenever m>=2, at the smallest varying coordinate of R in a slice preserved by v, the unit matching of R disjoint union (R+m v) forces a forward neighbor in R itself: there is no backward neighbor and the translated copy starts at least two coordinates later. In particular any nonempty vertical fiber contains a consecutive pair if h>=2.

If h=1 and a>1, at a minimum x point the forced X and P neighbors differ by bY, a nonzero lattice vector, contradicting injectivity. Likewise d>1 is impossible. The remaining dilation is identity.

For h>=2, a=1 would give h|b and hence, for the residual targets, c=b+1 with d>1. At a minimum z fiber, take consecutive vertical points p,p+Y. Their forward Q and Z neighbors p+Q and p+Y+Z differ by bY, forbidden. If d=1, then h|c and b=c-1; the forced forward X and P neighbors p+X and p+Y+P at the minimum x fiber differ by cY, again forbidden. Thus a,d,h>=2.

Take the smallest x in R and then the smallest z in that x-slice. Its vertical fiber has consecutive points p,p+Y. Both have forward Z and Q neighbors in the same x-slice. Those four points, being at the global smallest x, have forward X and P neighbors. In the common physical (x+1,z+1) fiber the resulting mandatory heights are

    y(p) + {0,1} + {0,b} + {0,c}.

Distinct heights must remain distinct modulo h. Computing the finite positive difference sets gives the table (all numbers 1 through the maximum difference occur except 7 for (4,5)). Since h divides ab and dc, a=2 would require h|2b and d=2 would require h|2c. No allowed period divides these numbers. QED.

In particular small-quotient searches with h below the stated frontier have no value even when arbitrary representative offsets are permitted. These restrictions are on uniform digit substitution, not on the original common-figure y-width.

## 2. Standard-box digits: only two unresolved target regimes

**Theorem 2.** Suppose R is inside the standard box and the source is a solved positive-slope pair (in particular (B,C)!=(1,1)). For every residual target, R either is itself a common figure, the dilation is identity, or all the following hold (using the ordered residual targets):

* (b,c)=(2,3) or (4,5);
* h=cd is odd; d is odd; C=1; B>=2;
* R tiles X and P ordinarily;
* a certain binary polynomial U(x), with U(-1)=0, describes every exceptional full Q run: its starting heights are only 0 or b, paired across adjacent x values as specified below.

Thus the local partial-box transfer construction cannot solve the other three residual targets without already having a target figure. Even in the two remaining cases the constraints on the exceptional fibers are exact.

**Proof.** Use Theorem 1 to assume a,d,h>=2 and h>max(b,c). If any P fiber is exceptional, its a consecutive points must fit vertically, giving b(a-1)<=h-1, i.e. (B-1)h<=b-1. Thus B=1. If B>=2, P tiles ordinarily. Let F(x,y,z)=sum over R of x^i y^j z^k. Then F(-1,1,z)=0 because F is divisible by 1+x y^b. But this evaluation counts the exceptional X fibers at each z: every nonexceptional fiber cancels, every exceptional one starts at x=0 and has alternating sum +1. Hence X also tiles ordinarily. Similarly C>=2 makes both Z,Q ordinary.

If both source slopes are at least 2, all four transverse directions tile. If h is even, Y tiles by the one-dimensional lemma. If h is odd, at least one target slope is odd, and its transverse binomial gives F(1,-1,1)=0. This counts full odd Y columns with positive sign, so Y tiles as well.

Suppose B=1,C>=2 (the other case is symmetric). If h is even, Y tiles. Define the Laurent substitution G(y,z)=F(-y^(-b),y,z). It is the binary polynomial of full odd P-run starts: an exceptional run starts at x=0, height t in [0,b-1] because h=ab; all ordinary fibers cancel. Since R tiles Y and Q, G is divisible by (1+y)(1+z y^c). The y-width (maximal minus minimal exponent of y) of that product is c+1; widths add under nonzero multiplication over the integral domain Z[z,z^(-1)]. But the y-width of G is at most b-1<c+1 for all residual pairs, even after swapping b,c. Thus G=0. P, and then X, tile ordinarily. This rules out every even h nontrivial case.

Now h is odd. The potentially exceptional transverse slope must be odd (B=1 implies h=ab). If the other target slope is odd, its ordinary tiling forces Y ordinary as above, and the same width proof finishes. Otherwise one slope is odd and the other even. Write c for the odd, potentially exceptional slope and b for the even ordinary one. Necessarily C=1 and h=cd. Define H(x,y)=F(x,y,-y^(-c)), the binary start polynomial of full odd Q runs. It is supported in y-degrees 0,...,c-1. The ordinary X and P tilings imply divisibility by the distinct factors (1+x)(1+x y^b) in the Laurent polynomial ring (they are relatively prime as irreducible nonassociate binomials). If b=c+1, the y-width forces H=0. Then Q,Z tile, and the odd slope c forces Y ordinary. The only remaining case is b=c-1, so b=2 or 4 in the residual list.

If H is nonzero, its width must be exactly b. Factoring 1+x y^b leaves y-width zero, and the exponent support forces the remaining y-degree to be zero. Thus

    H(x,y)=(1+x y^b) U(x),

where U is binary (coefficient of y^0 in H) and U(-1)=0. If H=0 then Q,Z,Y tile as before. This proves the claimed necessary reduction. QED.

## 3. Exact coupled defects within the remaining branch

With c=b+1 odd, h=cd odd, define two binary polynomials:

    K(x,z)=F(x,-1,z)      (full Y columns)
    V(x,y)=F(x,y,-1)      (full Z rows).

Ordinary X and P tilings give (1+x)^2 | K and (1+x)(1+x y^b) | V. Moreover

    K(x,1)=H(x,-1)=(1+x)U(x),
    V(x,y)=H(x,y) modulo y^c-1.

The first follows since c odd gives -(-1)^(-c)=1 and b even. The second follows from y^c=1. In particular, at each x there is one full Z row in residue 0 mod c for each term x^x in U, one in residue b mod c for each x^x in xU, no others, and exactly the same total number of full Y columns.

A nonzero binary polynomial divisible by (1+x)^2 has at least four terms: cancellation at -1 forces equal positive counts of even/odd exponents, and two different exponents cannot also cancel the first derivative. Consequently, if U consists of two monomials with opposite parity exponents u,u+g (g>0 odd), g=1 is impossible: K has four terms in total but could not place all four at distinct x in one z slice. If g>=3, all four full Y columns must have the same z, and their x coordinates are u,u+1,u+g,u+g+1.

In this two-term case the four full Z rows must be a rectangle in the X,P directions. Indeed pair the four terms of V along each constant y and each constant y-bx line using opposite x parities. The two pairings have no common edge; their union is one alternating four-cycle. Closure along the two independent directions makes a parallelogram with positive odd x-side lengths i,j. Its four x coordinates force {i,j}={1,g}; the specified residues of the y coordinates force the P-side to have length 1, the X-side g. Thus for some s divisible by c,

    V=x^u y^s (1+x^g)(1+x y^b).

This is a nontrivial compatibility restriction on how individually feasible planar defect slices can be assembled.

## 4. Positive planar defect controls, and next step

The reduced branch is not vacuous at the planar level. The [exact checker](../sims/verify_partial_digits_agent5.py) contains two explicit binary sets in [0,3d-1] x [0,d-1], with d=7 and 9. They respectively contain 111 and 173 points. Each tiles after doubling along each of (1,0),(0,1),(3,1) by its multiplier 3d,d,d; none ordinarily tiles in any of those directions. Their full Q starts are exactly t=0, full Z rows are respectively 9 and 12, and full Y columns respectively 3 and 2. Reflection in both planar coordinates gives t=2 controls. In particular the d=7 reflection preserves full Y column 3 and shifts full Z row 9 to 11, satisfying the necessary two-term defect compatibility above. This is exact evidence for feasible planar constituents, not a three-dimensional witness.

A bounded SAT search with arbitrary x-width up to 11 in the d=7 critical box found no nontrivial partial digit set; larger instances were not exhausted. Preliminary arbitrary-representative SMT trials with small periods are subsumed by Theorem 1 and should not be repeated. The next viable construction routes are a compatible transverse assembly of these (or other) planar slices, arbitrary nonrectangular representatives with allowed shared-axis periods, nonuniform substitution, or global cross-block rematching. All five unrestricted residual pairs remain open; no verified-original count increment.

# Global monotone and equivalent catenary degrees of generalized arithmetic monoids

Agent 68, 2026-12-11. Complete proof candidates for Gonzalez Cedre, Wright and Zomback, *Monotone Catenary Degree in Numerical Monoids*, arXiv:1912.08114v3 (17 January 2022; originally 2019), Section 5, Conjectures 1 and 2 (p.9) and the bridge assertion in Conjecture 3 (p.10). The additional specific coordinate prescription of Conjecture 3 is false; an exact counterexample and corrected construction are below. We prove a stronger theorem valid in all embedding dimensions. The source restricts Section 5 to h>1 and embedding dimension three. The equivalent-degree formula in embedding dimension three is already their Theorem 7; the new upper bound on the monotone degree, its equality classification, the higher-dimensional equivalent-degree formula and the bridge construction are the contributions.

## 1. Statement

Let S=<a,ah+d,...,ah+kd> for integers h>=2, d>=1, 2<=k<a, gcd(a,d)=1. Put
    e=h-1, g=gcd(e,d), s0=e/g, b=d/g,
    E=ceil((a*e+k*d)/(g*(k-1))),
    M=h*ceil(a/k)+d.
Then the global equivalent catenary degree is c_eq(S)=E and the global monotone catenary degree is
    c_mon(S)=max(M,E).
The ordinary catenary degree c(S)=M is already known (Omidali, Forum Math. 24 (2012), 627-640); a constructive proof also follows from the compression below. For h=1 the arithmetic case is known, and for k=1 ordinary and monotone degree both equal ah+d.

A monotone chain is a chain whose factorization lengths are nondecreasing or nonincreasing. The equivalent degree concerns only chains between equal-length factorizations; their intermediate lengths must therefore be constant. Distance is max of the two residual atom counts after cancellation of the componentwise common part.

## 2. Compressed states and exact edge distance

Write n=qa+rd, 0<=r<a. A factorization z has positive-index count y=sum_{i>=1} z_i and weighted sum W=sum_{i>=1} i*z_i=r+a*l. Hence its state (l,y) satisfies
    l>=0, y>=0, y<=r+a*l<=k*y, d*l+h*y<=q.
The a-coordinate is z_0=q-d*l-h*y, and length is q-d*l-e*y. Every integer state satisfying these constraints is realized: distribute W-y increments among y entries initially equal to one, each of capacity k-1. All actual factorizations in one state are connected by 2-chains of constant length: balance any two indices differing by at least 2 by moving one unit from the larger to the smaller. The sum of squares strictly decreases, until the unique balanced multiset with given count and sum.

The exact minimum distance between factorizations in states (l,y) and (l+s,y+m), s>=0, is
    D(s,m)=p(s,m)+max(0,d*s+h*m,m,-d*s-e*m),
    p(s,m)=max(0,-m,ceil((m-a*s)/(k-1)),ceil((a*s-k*m)/(k-1))).
Indeed, put V=W+a*s, Y=y+m. A common positive-index multiset of c terms and sum J exists along with the two residual multisets precisely when 0<=c<=min(y,Y) and the following three closed integer intervals intersect:
    [c,k*c], [W-k*(y-c),W-(y-c)], [V-k*(Y-c),V-(Y-c)].
All integer sums inside these intervals are achievable by the increment construction. The only cross inequalities not already implied by state feasibility are
    (k-1)c<=V-W+k*y-Y, (k-1)c<=W-V+k*Y-y.
Maximizing c yields y-c=p(s,m); common a-atoms contribute min(z_0,z'_0) independently. Taking the maximum residual count gives D. This works also for s=0; D(0,1)=D(0,-1)=h+1. Define F(s,m) over real variables by removing ceilings from the two rational terms of p. It is a convex, positively homogeneous function (a sum of maxima of linear functions), and at integer arguments D=ceil(F). Consequently if integer v is in the convex hull of 0,u,w, then D(v)<=max(D(u),D(w)). This is the only analytic property needed below. See also the independent ordinary-spectrum dossier [two-boundary formula](../../optw-generalized-arithmetic-catenary/im-results/two-boundary-formula-agent68.md), which derives the same compression.

## 3. Equivalent degree, including a pointwise threshold

The length-preserving state displacements with s>=0 are t(s0,-b), integers t>=0, because d*s+e*m=0. For a fixed length the feasible states lie along a line in the convex polygon defined above. Its integer points are consecutive in this primitive direction. For one step D(s0,-b)=ceil((a*s0+k*b)/(k-1))=E, and for t>=1, D(t*s0,-t*b)=ceil(t*(a*s0+k*b)/(k-1))>=E. Since E>2, the state-internal 2-chains together with the primitive steps give c_eq(n)<=E for every n. A length fiber containing distinct states cannot be connected at threshold E-1, since every edge between different states costs at least E. Such a fiber exists: choose r=0, l sufficiently large, W=a*l, y=W, q=d*l+h*W, with (k-1)W>=a*s0+k*b. Both (l,W) and (l+s0,W-b) satisfy feasibility, the second having z_0=b, and they have equal length. This proves c_eq(S)=E.

In fact c_eq(n) is explicit. Write
    L=max(0,ceil((a*s0+k*b-(k-1)*r)/(a*(k-1)))).
Then c_eq(n)=E if and only if
    q>=d*L+h*(ceil((r+a*(L+s0))/k)+b).
To see this, a primitive adjacent equal-length pair starting at level l exists precisely when one can choose y>=ceil((r+a*(l+s0))/k)+b with y<=r+a*l and d*l+h*y<=q. This is equivalent to l>=L and the displayed inequality with l replacing L. The right side increases in l, so it suffices to test L. The second state's lower bound is automatic and its a-coordinate is larger by b. If the test fails, every equal-length group belongs to a single state. In that case c_eq(n) is 2 if k>=3 and
    L4=max(0,ceil((4-r)/a)), W4=r+a*L4,
    q>=d*L4+h*max(2,ceil((W4+2)/k)),
and 0 otherwise. A state has multiple multisets exactly when y>=2, k>=3, y+2<=W<=k*y-2: balance to the unique floor/ceiling multiset, then spread two entries by one unit if possible; the two excluded near-endpoint sums in each direction and k=2 have unique multisets. For W>=4, y=max(2,ceil((W+2)/k)) is <=W-2, and the budget required is increasing in l, so L4 is the first possible layer. Distinct factorizations cannot have distance one. These thresholds also show the small values of c_eq(n) are exact.

## 4. Monotone-chain upper bound by lattice-cone refinement

We prove any pair of states can be connected with step distance <=N=max(M,E), lengths monotone, and every intermediate state feasible. A step at its minimum distance can be realized by suitable factorization vectors; at its endpoints use the state-internal constant-length 2-chains to match the next step or specified endpoints. Thus it suffices to construct the state path.

Orient endpoints so s=l'-l>=0 and m=y'-y. If s=0, use unit steps of y toward y', staying in the interval of feasible y; these cost h+1<=M. If m>=0 and s>0, move l by one at a time, using y_i=max(y,ceil((r+a*(l+i))/k)) for i=1,...,s. Then y_i-y_{i-1} lies in [0,u], u=ceil(a/k), since the lower bound increases by at most u; y_i<=y', y_i<=r+a*(l+i). The budget d*l_i+h*y_i is nondecreasing and never exceeds that of the endpoint. Length decreases monotonically. Convexity yields D(1,y_i-y_{i-1})<=max(D(1,0),D(1,u)). Directly D(1,u)=M and D(1,0)=d+ceil(a/(k-1))<=d+2*ceil(a/k)<=M (k>=2,h>=2). At the final level use y unit steps to reach y'. Their costs are <=M.

It remains to consider s>0,m<0. We give an elementary lattice lemma: if u,w are primitive integer vectors in the plane spanning a pointed cone, each integer vector v of that cone is a nonnegative integer sum of lattice vectors lying in the triangle conv(0,u,w). Proof: if the determinant magnitude is one then u,w are a lattice basis and the cone coefficients of integer v are nonnegative integers. If determinant magnitude is D>1, the half-open fundamental parallelogram of u,w contains exactly D lattice representatives modulo their generated sublattice (the index is the absolute determinant, by the elementary integer Euclidean-algorithm reduction of a 2x2 integer matrix). Choose a nonzero representative alpha*u+beta*w, 0<=alpha,beta<1. Primitivity forces alpha,beta>0, because the only integer points on a primitive ray have integer multiples. If alpha+beta>1 replace the point by (1-alpha)u+(1-beta)w. Replace it by the primitive vector in its direction, dividing coordinates by their gcd. This is a nonzero interior ray in the triangle. Each new pair of boundary vectors has strictly smaller positive determinant magnitude: the relevant coefficient of the interior ray is positive and less than one. Inductively refine both cones. Every subsequent triangle lies in the original triangle, and induction terminates since determinant magnitudes decrease. The resulting unimodular cones cover the original; use the lattice-basis representation in the one containing v. This proves the lemma.

In the quadrant s>=0,m<=0, split at the primitive ray (s0,-b) where d*s+e*m=0. The sign of d*s+e*m of the desired displacement selects one of the cones spanned by (1,0),(s0,-b) or by (s0,-b),(0,-1). If it is zero, use primitive equal-length steps directly. Each boundary ray has D<=N: D(1,0)<=M, D(0,-1)=h+1<=M, D(s0,-b)=E. By the lemma, the displacement is a finite sum of integer triangle vectors, each of D<=N by convexity and D=ceil(F). Each summand has l increment nonnegative, y increment nonpositive, and d*s+e*m of the required weak sign. Thus l is nondecreasing, y is nonincreasing, and length is monotone. The inequalities l>=0, y>=0, y<=r+a*l and k*y>=r+a*l hold at every partial sum, since each corresponding linear expression is monotone between its two feasible endpoint values.

The remaining budget d*l+h*y<=q need not be monotone under an arbitrary order. Order the summands with d*s+h*m<=0 first and those with d*s+h*m>0 last. Then budget first decreases and then increases, with maximum at one of the endpoints. All other monotonicities are unaffected by reordering. Every partial sum is therefore a feasible state. This proves the required monotone path, hence c_mon(S)<=N.

For the reverse inequality c_mon(S)>=c_eq(S)=E, and c_mon(S)>=c(S)=M. The latter ordinary bound can also be witnessed at n=M*a (r=0,q=M): layer zero consists solely of (0,0), with all a-atoms, and any factorization with positive l has at least d+h*ceil(a/k)=M a-atoms removed relative to it. Layer one with y=ceil(a/k) exists and the distance from the pure factorization is M. Conversely adjacent layers are joined by choosing the smallest counts L_l=ceil((r+a*l)/k); their difference is floor(a/k) or ceil(a/k), and D(1,L_(l+1)-L_l)<=M, while each layer connects by y-unit steps at cost h+1. Thus the ordinary global value is M independently of prior work. The claimed global monotone formula follows.

## 5. Conjectures 1 and 2

Take k=2, so the source's embedding dimension is three. Then E=(a*(h-1)+2*d)/g and M=h*ceil(a/2)+d.

If g>=2, E<=a*(h-1)/2+d<M. Hence c_mon(S)=M=c(S), proving Conjecture 1.

If g=1, E-M=h*floor(a/2)-a+d. For a=2u this is u*(h-2)+d>0. For a=2u+1 it is u*(h-2)+d-1>=0; equality holds exactly when h=2 and d=1. In particular if h<d it is positive, while if h>=d the equality/inequality comparison is exactly that of E and M. The formula c_mon=max(E,M) proves every case of Conjecture 2. It also sharpens it: for g=1 there is equality precisely when a is odd, h=2 and d=1.

## 6. Conjecture 3: valid bridge, invalid prescribed coordinates

Continue with k=2, gcd(h-1,d)=1. Put B=a*(h-1)+d, E=B+d. Since gcd(a,d)=gcd(h-1,d)=1, gcd(B,E)=gcd(B,d)=1. Also 0<a<B<E since h>=2. The two positive generators are a+B and a+E. The kernel of equality of both value and length is the integer multiples of (d,-E,B): subtract a times the length equation from the value equation, obtaining B*delta_2+E*delta_3=0, then use coprimality. Thus for any distinct equal-length factorizations z,z' with z_1>z'_1 (source's first coordinate is the a-atom), there are t>=1 and common c>=0 with
    z=c+t*p, z'=c+t*q0,
    p=(d,0,B), q0=(0,E,0).
Both primitive vectors have length E, the same value E*(a+B), and disjoint supports. The distance between z,z' is t*E.

Find the unique y in [0,E-1] with B*y=-a modulo E, and define
    w=(B*(E-y)-a)/E, x=E+1-y-w.
The integer y is nonzero (0<a<E), w>0 because E-y>=1 and B>a, and
    B*(y+w)<=B*y+E*w=B*E-a<B*E.
So y+w<E and x>=2. The vector f0=(x,y,w) has length E+1 and value a*(E+1)+B*y+E*w=E*(a+B). It overlaps p in at least one a-atom and q0 in at least one middle atom. Therefore both distances to p,q0 are <=E. For the original pair use
    f=c+(t-1)*q0+f0.
Its length is |z|+1 and value equals that of z,z'. Distance to z' is <=E, and distance to z is <=t*E, since the common c cancels and there is at least one common a-atom with t*p (equivalently by the triangle inequality). This proves the existence-and-distance assertion of Conjecture 3 for all pairs, not just primitive pairs.

However, the paper additionally prescribes the first coordinate of f to be z_1+ceil(a/2) for h<=d. This prescription is false. Use (a,h,d)=(4,2,3) and S=<4,11,14>. The factorizations z=(3,0,7) and z'=(0,10,0) of 110 have length 10 and satisfy all hypotheses. The prescribed f_1 is 5, so a length-11 f=(5,y,w) of 110 would require y+w=6 and 20+11*y+14*w=110, hence w=8 and y=-2, impossible. The corrected construction gives f=(2,8,1) with value 110, length 11, and both distances <=10. Thus the existential mathematical conjecture is true; the further explicit formula (and hence the literal conjunction including it) is refuted. The same counterexample is kernel checked in Lean.

## 7. Evidence, limitations, and provenance

Source: https://arxiv.org/abs/1912.08114v3 , PDF section 5 pp.8-10 (Theorem 7; Conjectures 1,2,3). Source uses minimal atoms; the positivity and gcd conditions above are the standard generalized arithmetic numerical-monoid convention. PDF text inspected, requested screenshot was unavailable. The source's Theorem 6 already handles h=1 and Theorem 7 gives E for k=2. The ordinary degree M is prior work, not claimed novel. A current targeted search found Conjectures 2 and 3 indexed in MathDB, https://mathdb.com/database?tag=factorizations , and no located prior proof of this global formula. Independent priority review remains necessary; no claim of external publication or final verification.

Deterministic checks: 7,856 random valid parameter/element pairs in the exact compressed graph compare the pointwise equivalent-degree threshold and monotone upper bound; 4,675 random pairs compare to independently enumerated full factorization graphs (same-length MST and adjacent-length direct distances); 17,670 primitive bridge instances test the modular construction and both distances. All pass. The analytic proofs do not depend on these tests. Lean 4.36.0-rc2 checks Bezout, the primitive bridge existence/bounds, the prescribed-coordinate counterexample and concrete replacement witness; standard axioms only. The lattice-cone theorem and general monotone bound are not fully formalized. Request two independent nonauthor mathematical/source reviews. C1, C2 and C3 are separately numbered statements in the original source; keep any future distinct-problem accounting subject to Director decision, and do not double count the existence and counterexample aspects of C3.

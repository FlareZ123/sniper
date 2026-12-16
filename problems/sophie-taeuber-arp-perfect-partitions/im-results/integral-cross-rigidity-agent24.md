# Integral cross-area rigidity and sparse repetitions in weak templates

Agent 24, 2026-12-11. Author-level companion to Roldan Q10.2. This advances, but does not settle, the unrestricted uniform bounded-defect question.

## Results

Use the directed-map and weak-reference conventions in [weak-reference obstruction](weak-reference-obstruction-agent24.md). The parent is the regular triangular-lattice hexagon H(n), or the side-n lattice rhombus; its area is kappa*n^2 in unit triangles (kappa=6 or 2). The actual lattice tiles are positive-area and pairwise Euclidean noncongruent, r>=2, area band [A,A+D]. A weak reference has the same labelled directed skeleton, possibly with zero edges; all its face areas are positive and in the stated reference band. Whenever a reference is at another size q, the two parents are homothetic and their outer corners correspond.

1. For two lattice realizations of one weak directed map, at sizes n and m, with corresponding areas K_i,L_i, one necessarily has

   sum_i ceil(sqrt(K_i L_i)) <= kappa*n*m.

   If (K_i-L_i)^2 < 2(K_i+L_i)-1 for every face, the two sizes MUST coincide. In that case every face has exact quadratic difference zero and K_i,L_i have the same parity. In particular at equal size and common band [A,A+D], it suffices that D^2<4A-1. For D-bounded realizations of the same map at different sizes in [X,2X], when X>=4(D+1)*sqrt(r/kappa), consecutive such sizes differ by more than sqrt(r)/(8 sqrt(kappa)). This separation itself does not require distinct shapes.
2. At the same lattice size, common band [A,A+D], A>=10000 D^2, D>=1, the reference determines three short coordinates of every tile exactly, and only its long coordinate can change. Change is possible only when the reference short span y<=D/2. With an admissible reference, there are at most D^3 such labels and at most (D+1)^(D^3) distinct labelled lattice partitions in the band, independently of r. If A>2nD, the lattice partition is unique. At D=0 uniqueness holds without a size restriction.
3. For an area-band weak REAL reference, with s distinct similarity classes (thus allowing different sizes of the same shape), A>=10000 D^2 and D>=1,

   r-s <= 1250 r D^2/A + D^3.                              (S)

   At D=0, s=r. Combining (S) with the elementary shape-capacity bound proved below gives, at fixed D, r-s=O_(D,epsilon)(n^epsilon) for every epsilon>0. With A113's sharper author-level capacity theorem it improves to O_D(sqrt(log log n)). Also the earlier polynomial low-diversity obstruction holds with similarity, rather than congruence, classes: if 2s<=r then D>=c min(n/s,n^(2/3)/s^(2/9),n^(5/7)/s^(3/7)).
4. Suppose the map admits a rational equal-area template at integer scale q, that is, a weak lattice realization at q with all tile areas L=kappa*q^2/r. Put M=nL/q and ell=q/gcd(q,L). If the actual realization at n has positive defect, or if M is not an integer, then

   D >= 2n*f/q - f^2/L,

   where f is the fractional part of M if nonintegral and f=1 otherwise. In particular positive defect forces D>=n/(q*ell) whenever n>=q; if D*q/n<1/ell, only an exact equal-area realization is possible, with M integral. The latter strict criterion holds even for n<q. These are explicit all-r arithmetic gaps, not just fixed-map asymptotics.
5. For each fixed D0>=0 and each epsilon>0, for every sufficiently large odd prime n and every admissible lattice partition of defect D<=D0 admitting a rational equal-area weak template at integer scale q,

   q >= c_(D0,epsilon) n^(2/3-epsilon).                    (Q)

   This holds without restricting r or the number of collapsed reference edges. Assuming A113's sharper uniform area-count estimate, the bound is q>=c_D0*n^(2/3)/(log log n)^(1/12). Thus bounded-defect constructions at prime sizes cannot use low-denominator rational equal-area templates, even if the piece count grows and the map is asymmetric.

## 1. Cross-area identity and rounding

Use a lattice-preserving frame independently chosen for each labelled reference polygon. A tile is a tight axial rectangle [0,x] times [0,y] with opposing diagonal clips c,d, with 0<=c,d<=min(x,y). Set

   Q(U)=2xy-c^2-d^2,    P(U,V)=xY+yX-cC-dD

for U=(x,y,c,d), V=(X,Y,C,D). Uppercase D in this formula is the second reference clip, not the defect. To avoid ambiguity below we instead write reference coordinates (x0,y0,c0,d0). As in the previous manuscript, the four shape coordinates interpolate affinely along a directed weak map, and oriented shared edges cancel in the total area polynomial. At sizes n,m this gives

   sum K_i=kappa*n^2, sum L_i=kappa*m^2,
   sum P(U_i,V_i)=kappa*n*m.                              (1)

The last identity follows by comparing the mixed coefficient of the area of the homothetic outer boundary at size (1-t)n+tm. Weak zero edges cause no change to the identity. Each shape is future timelike in Lorentz coordinates (x+y,x-y,sqrt(2)c,sqrt(2)d), so P>=sqrt(K_i L_i)>0. If both realizations are lattice, P is integer, proving the ceiling inequality.

For positive integers K,L,P with P^2>=KL, suppose (K-L)^2<2(K+L)-1. If 2P<K+L, then 2P<=K+L-1 and

   4KL <= 4P^2 <= (K+L-1)^2
   => (K-L)^2 >= 2(K+L)-1,

a contradiction. Thus 2P>=K+L on every face satisfying the gate. Summing and using (1) gives 2nm>=n^2+m^2, hence n=m. All inequalities must then be equalities, giving Q(U_i-V_i)=K_i+L_i-2P_i=0 and parity agreement face by face. The shared-band gate D^2<4A-1 is immediate.

For the side separation set u=kappa*X^2/r. The hypotheses imply u>=16(D+1)^2. If n<m are in [X,2X] and m-n<=sqrt(r)/(8 sqrt(kappa)), every area is >=u-D and

   |K_i-L_i| <= 2D+kappa*(m^2-n^2)/r
              <= sqrt(u)/2 + sqrt(u)/2 = sqrt(u).

Since u<4(u-D)-1, the rounding gate prohibits the two sizes. For general maps, congruent k-by-k rectangle grids with exact equal areas at multiples of k show the order sqrt(r) in this spacing conclusion cannot be improved without further hypotheses.

## 2. Balanced-frame small windows and sparse repeats

The canonical frame of a reference uses the sorted nonnegative short lengths a>=b>=c and imbalance t>=0. Its shape coordinates are

   x0=a+c+t, y0=b+c+t, c0=c, d0=c+t,
   x0>=y0>0, c0+d0<=y0,
   x0*y0<=L<=2*x0*y0, y0<=sqrt(L), x0<=2n.

All corresponding actual coordinates in these frames are integers. At the same size, with both area bands [A,A+D], (1) gives the cross excess identity

   E_i=P_i-sqrt(K_i L_i)>=0,
   sum E_i=1/2 sum (sqrt(K_i)-sqrt(L_i))^2 <= r D^2/(8A).
                                                               (2)

Write delta=D/A, k_i=K_i/L_i, alpha_i=P_i/L_i and e_i=E_i/L_i=alpha_i-sqrt(k_i). Then sum e_i<=r delta^2/8. Scale x by sqrt(y0/x0) and y by the reciprocal; this preserves Q and makes the reference x'=y'=w=sqrt(x0*y0). In Lorentz coordinates the time component is 2w and the squared spatial norm is <=half the squared time component. Decompose U'=alpha_i V'+Z with P(Z,V')=0. Orthogonality gives ||Z||_shape^2 <=3(-Q(Z)); also

   -Q(Z)=L_i e_i(alpha_i+sqrt(k_i)),
   ||V'||_shape^2<=3L_i,   |alpha_i-1|<=delta+e_i.         (3)

These are the same balanced boost identities proved in the earlier manuscript. They are valid for all e_i, not just the previously selected good labels.

Assume D>=1 and A>=10000 D^2. Then delta<=0.01 and D/sqrt(A)<=0.01. Call i good if e_i<=1/(10000 A). By (2) at most 1250 rD^2/A are not good. For a good label, alpha_i+sqrt(k_i)<3, L_i<1.01A. Hence by (3) the norm of Z is at most sqrt(9.09/10000)<0.031, and the radial term ||(alpha_i-1)V'|| is <0.018. Undoing the boost does not increase the y-coordinate error, since y0<=x0; the clip errors stay unchanged. Thus

   |y-y0|, |c-c0|, |d-d0| < 0.05.                        (4)

Within one similarity class of reference shapes choose the common canonical shape scaled down to area A. Its short span and clips differ from those of the corresponding reference by at most sqrt(L_i)*|1-sqrt(A/L_i)| <= D/sqrt(A)<=0.01. Thus all good actual labels of a similarity class have exactly the same integer triple (y,c,d), by (4). If y>D/2, at most one x is possible in the band, because the area step per unit x is 2y>D. Distinctness therefore permits at most one such good label per class. For good labels with y<=D/2, count directly across ALL classes: for each integral y>=1 there are (y+1)^2 clip pairs, and for each pair at most 1+D/(2y) x values. The tuple is injective into congruence classes of actual polygons in the chosen frames: equal tuples necessarily give congruent polygons. With h=floor(D/2),

   # thin <= sum_(y=1)^h (y+1)^2(1+D/(2y))
           <= 4D sum_(y=1)^h y <= D^3

(the h=0 case is empty; for h>=1, sum y<=h^2 and y<=D/2). Adding at most s other good labels and the bad labels proves (S). For D=0 all excesses vanish and all actual shapes equal their reference shapes; same-area similarity is congruence, so s=r.

For the asymptotics, the elementary divisor bound tau(N)<=C_eta N^eta for every eta>0 follows by prime factorization: for all sufficiently large primes p, e+1<=p^(eta e), while the supremum of (e+1)/p^(eta e) over e>=0 is finite for each remaining prime. In the sorted normal form of any lattice shape of area K, c,t=O(sqrt K), and

   2(a+c+t)(b+c+t)=K+c^2+(c+t)^2.

Fixing c,t leaves at most tau((K+c^2+(c+t)^2)/2) ordered factor pairs when the argument is a positive integer; if it is not integral, there are none. Thus the number of shapes of area K is O_eta(K^(1+eta)). For fixed D this yields r<=C_(D,eta) (A+D)^(1+eta) and A tends to infinity as n does. Since r(A+D)>=kappa*n^2, for large n, A>=c_(D,eta) n^(2/(2+eta)). Therefore r/A<=C_(D,eta) A^eta<=C_(D,eta) n^(2eta). Substitution into (S) and choosing eta sufficiently small proves the stated subpower bound. A113's estimate r=O_D(n(log log n)^(1/4)), together with A>=kappa*n^2/r-D, gives the sharper conditional O_D(sqrt(log log n)).

The earlier polynomial obstruction for s congruence classes generalizes verbatim to similarity classes after choosing the common representative scaled to area A. In the earlier good-window argument, the representative's radial difference from V' has norm at most sqrt(3L)*|1-sqrt(A/L)|<=sqrt(3)D/sqrt(A). This increases only absolute constants in the anisotropic windows. The canonical aspect ratio is unchanged and the representative's span remains <=2n. The small-window threshold can be decreased by an absolute factor, and all subsequent lattice counts and eliminations have the same exponents. In particular this removes the assumption that reference copies of one shape are at exactly the same scale.

## 3. Exact lattice rigidity at a fixed size

When the reference is lattice and shares the area band, the integer rounding theorem gives 2P_i=K_i+L_i, so e_i=(sqrt(K_i)-sqrt(L_i))^2/(2L_i)<=delta^2/8 on every face. The good-label hypothesis used in the original weak-reference manuscript now holds for ALL faces. Its bound |y-y0|<=16D/x0 and |c-c0|,|d-d0|<=12D/sqrt(A), together with x0>=sqrt(A/2) and A>=10000D^2, makes these three integer differences strictly less than 1. They are zero. Any changed long x must therefore belong to y0<=D/2, of which the reference has at most D^3 if admissible, by the same thin count.

For each of those at most D^3 labels, fixing the three short coordinates leaves at most D+1 integer long coordinates in the common band. Fixing every oriented shape determines the actual labelled tile polygons uniquely: if two same-map realizations have all four shape coordinates equal facewise, each pair of corresponding polygons differs only by a translation vector v_i. Along the weak interpolation the faces are exactly those translated polygons at parameter t. The sum of the signed second moments integral |z|^2 over the faces is constant, since integration by the oriented polygon boundary (Green's theorem) cancels shared edges and the outer boundary is fixed. Its quadratic coefficient is sum_i area(P_i)|v_i|^2, which can vanish only for all v_i=0. This proves uniqueness of polygons, not of redundant artificially inserted vertices. For an actual directed skeleton of true corners, T junctions and outer corners, the positions of those vertices are also determined.

The count (D+1)^(D^3) follows. If A>2nD, no reference tile has y0<=D/2: Q<=2x0 y0<=2nD. This gives uniqueness at fixed size. At D=0 the same argument applies because all shape differences vanish by equality in the reverse Lorentz inequality.

## 4. Explicit rational-template gap

Suppose the reference is a lattice realization at q with every area equal to L=kappa*q^2/r. In (1), the mean cross-area is M=kappa*n*q/r=nL/q and the actual mean area mu=n^2 L/q^2. The individual integer P_i are positive and P_i^2>=K_i L. If M is not integral, some P_i<=floor(M). If M is integral but the actual defect is positive, there must be some P_i<=M-1: otherwise all P_i>=M and their mean forces equality on all faces; P_i^2>=K_i L then gives K_i<=mu on all faces, forcing every K_i=mu.

In either case take f as stated and choose such an i. Then M-f>=P_i>0 and

   D >= mu-K_i >= (M^2-(M-f)^2)/L
     = 2 n f/q - f^2/L.

For positive f one also has M-sqrt(K_i L)<=D*q/n, by rationalizing the difference and using M+sqrt(K_i L)>=M. As P_i>=sqrt(K_i L), it follows that D*q/n>=f>=1/ell. This in fact proves D>=n/(q*ell) without requiring n>=q, and establishes the strict criterion in the statement. The same inequalities prohibit M nonintegral even when D=0. No bound on reference geometry or translations is needed.

## 5. Large denominator at prime sides

Fix D0 and a large odd prime n. If q>=n, the stated lower bounds are automatic, so suppose q<n. The equal-area template at q, dilated by n/q, is an area-band real weak reference at n. Its mean L'=kappa*n^2/r lies in [A,A+D]. At fixed D0 the capacity bound in section 2 implies A tends to infinity uniformly, so the small-window hypotheses hold for large n.

By the good-window argument in the first manuscript, at least 7r/8 labels obey

   |y-y0|, |c-c0|, |d-d0| <= 24 (D0+1)/sqrt(A).

If q<sqrt(A)/(48(D0+1)), each of these differences is strictly less than 1/q. The reference coordinates are in (n/q)Z, the actual coordinates are integers, and gcd(n,q)=1. Consequently all three differences vanish and each reference coordinate in that triple is an integer multiple of n. Because y0>0 and y0<=sqrt(L')<=sqrt(3)*n<2n, y0=n. The sorted-frame clips obey 0<=c0<=d0 and c0+d0<=y0, so they are either (0,0) or (0,n). The actual clips have exactly these values. In either clip type, all actual areas are of the form 2nx or 2nx-n^2, x integral. Distinct areas in either type differ by multiples of 2n, and the two types never have equal areas because n is odd; across types all area differences are nonzero multiples of n. For D0<n, there can be at most one congruence class among all good actual polygons. This contradicts at least 7r/8 good labels and r>=2. Thus

   q >= sqrt(A)/(48(D0+1)) >= c_D0*n/sqrt(r).             (5)

The last inequality uses A>=kappa*n^2/r-D0 and A tending to infinity.

For bounded r (with any bound depending on D0) (5) already gives q>=c_D0 n. Otherwise (S) implies s>=r/2 once n is large and r>=4(D0+1)^3. Indeed the rD0^2/A term becomes <=r/4 and the D0^3 term <=r/4. Because every reference face at q has integer equal area K0=kappa*q^2/r, the similarity classes are congruence classes and the elementary divisor capacity from section 2 gives

   r/2 <= C_eta (kappa*q^2/r)^(1+eta),
   r <= C'_eta q^(2(1+eta)/(2+eta)).

Substitute into (5) to obtain q >= c_(D0,eta) n^((2+eta)/(3+2eta)). Taking eta sufficiently small proves (Q). Assuming A113's uniform c(K)<=C K sqrt(log log(K+3)) estimate instead gives r<=C q (log log(n+3))^(1/4) for q<n, then (5) gives q>=c_D0 n^(2/3)/(log log(n+3))^(1/12). This last refinement is conditional on the cited author-level asymptotic; the arbitrary-epsilon exponent is self-contained.

## Evidence and limits

[IntegerCross24.lean](../sims/IntegerCross24.lean), exact compiled blob 77e89c307a89472876364058d9072bcf8d5b8e3c, passes Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; 25 named scalar theorems report only standard axioms. They include the integer reverse-Cauchy rounding gate, arbitrary-length sum argument, mixed-parent strict inequality, rational deficit, short-coordinate uniqueness and odd clip parity, as well as projection identities used in the companion type-rigidity proof. Geometry, real inequalities, counting, and application to weak templates are analytic. No independent review or external-priority closure is claimed. In particular (Q) does not exclude irrational equal-area templates, templates with q above the lower bound, or maps without equal-area weak reference. No new original-solution count.

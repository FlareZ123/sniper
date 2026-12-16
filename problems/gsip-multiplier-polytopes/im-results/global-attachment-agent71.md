# Corrected global cell attachment and regular-sublevel comparison for GSIP

Agent 71, 2026-12-04. Author-level proof; independent review and external priority pending. This is a global consequence and extension of the corrected local theory in [nonlinear-morse-and-genericity-agent71.md](nonlinear-morse-and-genericity-agent71.md), exact prerequisite blob `0cadc6d9bb2bdfa7053af15d26370f96d20e0704`. It does not assert an additional original-problem count. The classical deformation/attachment statements and comparison between original and relaxed feasible sets are already in Shikhman's 2011 dissertation, §3.4, Theorems 3.4.1–3.4.3; what changes here is the validity under aggregate regularity, including nonsimplicial multiplier polytopes, with the corrected dimensional index and compact-band hypotheses.

## 1. Statement

Use the notation of the prerequisite. In particular let X=Mmax be the closed relaxed feasible set {x: sigma(x,y)>=0 for every y}, sigma=max over i=0,...,s of g_i, and let M be the original feasible set {x: g_0(x,y)>=0 for every y in Y(x)}, where Y(x)={y:g_i(x,y)<=0 for i>=1}. Assume Assumption B (local boundedness of Y), C² data, and Sym-MFCQ at every x in X. Write X^b={x in X:f(x)<=b}, M^b=M intersect {f<=b}. A level is regular if its relaxed feasible fiber contains no relaxed KKT point. Write X[a,b]=X intersect {a<=f<=b}.

**Theorem C (deformation and corrected attachment).**
1. If X[a,b] is compact and contains no relaxed KKT point, then X^a is a strong deformation retract of X^b.
2. Suppose X[c-e,c+e] is compact for some e>0 and every KKT point in it is aggregate-regular. Then the KKT points in the band are finite. For any critical value c in its interior, for all sufficiently small eps>0, X^(c+eps) strongly deformation retracts onto X^(c-eps) with one embedded closed disk for each KKT point x_j at level c. The disk has dimension

       I_j=QI_j+sum_h dim Delta_h(x_j),

   and its boundary is its exact intersection with X^(c-eps). The disks are pairwise disjoint; their interiors do not meet X^(c-eps). A zero-dimensional disk has empty boundary. Between regular levels with a compact band and exactly one critical value, this is a cell-attachment homotopy equivalence of pairs, by the first assertion. Multiple critical points at the same value are allowed.
3. If X^b is compact and a<=b are regular, the natural inclusions of pairs

       (S^b,S^a) -> (M^b,M^a) -> (X^b,X^a),

   where S^v={x: sigma(x,y)>0 for every y, f(x)<v}, are homotopy equivalences of pairs (for a=b read this as a single-space assertion).
4. Consequently, if every relaxed sublevel X^b is compact and all relaxed KKT points are aggregate-regular, each regular sublevel of the original or relaxed problem has the homotopy type of a finite CW complex with one cell per relaxed KKT point below that level, in the corrected dimension. For any coefficient field, with C_b(t) the index-count polynomial and P_b(t) the Betti polynomial of either sublevel, there is a polynomial Q_b with nonnegative integer coefficients such that

       C_b(t)-P_b(t)=(1+t)Q_b(t).

   In particular the usual weak and strong Morse inequalities hold. All claims concern regular levels for comparison with the possibly nonclosed original feasible set.

The proof below supplies the deformation step independently of any smoothness of the local topological Morse chart. We use only local strictly decreasing homotopies and a finite compact-band descent construction.

## 2. Inward directions from the lower multiplier cone

For x in X, let A(x)={y:sigma(x,y)=0}. Since a zero of sigma has all g_i<=0, A(x) is a closed subset of Y(x) and locally bounded, hence compact. For y in A(x), let I(x,y) be its active indices; there is a nonempty normalized balancing polytope

    Delta(x,y)={gamma>=0 : gamma supported on I(x,y), sum gamma_i=1,
                           sum gamma_i grad_y g_i(x,y)=0}.

Existence follows from lower minimality of sigma at y: a separating direction lowering all active functions would contradict sigma>=0 everywhere. Include zero coordinates for inactive indices. The set

    V(x)={sum gamma_i grad_x g_i(x,y): y in A(x), gamma in Delta(x,y)}

is compact when A(x) is nonempty: the graph in compact A(x) times the standard simplex is closed, including the support condition, which can be written gamma_i g_i(x,y)=0. Sym-MFCQ provides xi with xi dot v>0 for all v in V(x), so the lower bound is uniform positive. The convex cone C(x)=cone V(x) is closed: a convergent sequence of conical combinations has uniformly bounded sum of coefficients by dotting with xi, and compactness of conv V(x) gives a limit representation. For A(x) empty set C(x)={0}.

If x is not a relaxed KKT point, grad f(x) is not in C(x). Closed convex-cone separation gives d with grad f(x) dot d<0 and v dot d>=0 for all v in V(x). When V(x) is nonempty, add a sufficiently small positive multiple of xi to make all v dot d strictly positive while preserving the strict objective descent. When V(x) is empty take d=-grad f(x), which is nonzero at a non-KKT point.

Here is the key uniform inward lemma, also valid without the objective condition:

**Inward lemma.** Suppose d has v dot d>0 for every v in V(x) (vacuous when A(x) is empty). Then there exist a neighborhood U of x and tau>0 such that for every x' in X intersect U and 0<t<=tau,

    sigma(x'+t d,y)>0 for every y in R^m.

If grad f(x) dot d<0, shrink U,tau so f(x'+t d) is strictly decreasing in t on [0,tau], uniformly in x' in U.

Proof. Assumption B gives a uniform radius R bounding Y(x'') for x'' in a fixed neighborhood of x. For any lower variable outside the closed radius-R ball, some g_i(x'',y)>0 for i>=1. Thus only the compact lower ball matters. At each y_0 in A(x), the strict linear system in eta in R^m

    grad_x g_i(x,y_0) dot d+grad_y g_i(x,y_0) dot eta>0
                    (i in I(x,y_0))

is feasible. Indeed, the strict alternative for affine linear inequalities would otherwise give a nonzero nonnegative multiplier gamma supported on I with sum gamma_i grad_y g_i=0 and sum gamma_i grad_x g_i dot d<=0. Normalization contradicts the hypothesis. Choose one eta_y0. On a sufficiently small product neighborhood of (x,y_0), all inactive functions stay strictly negative and all active directional derivatives in direction (d,eta_y0) stay strictly positive. Choose a smaller lower ball about y_0 and a larger concentric ball contained in this neighborhood. Compactness of A(x) supplies finitely many smaller balls covering it. The complement of their union in the compact radius-R lower ball has strictly positive sigma at x, uniformly by compactness, and retains it for all x'' sufficiently near x.

Shrink U,tau so x'+td stays in the common upper neighborhood and so t||eta_y0|| is less than the difference of the two lower radii for each of the finite choices. If y is in a smaller ball for y_0, put y'=y-t eta_y0. Feasibility of x' gives sigma(x',y')>=0. Inactive indices of I(x,y_0) have negative g_i at (x',y'), so some active index i has g_i(x',y')>=0. Integration of its strictly positive directional derivative along the segment from (x',y') to (x'+td,y) gives g_i(x'+td,y)>0. Together with the compact complement and the outer-radius argument this proves the claim. If A(x) is empty, the compact lower ball has uniformly positive sigma at x; the same argument gives a whole upper neighborhood of strict feasibility, and any fixed d works for small enough t. Strict objective descent follows from continuity of the directional derivative of f. QED.

In particular X is the closure of its strict-feasibility subset: use a Sym-MFCQ direction or the already strict neighborhood. The strict subset is open, by the same uniform compact-ball positivity argument. It lies in M, and M is contained in X (a negative sigma would exhibit a lower feasible y with g_0<0). Hence X=cl M here without any additional closure assertion. Non-KKT points admit local continuous homotopies H(x',t)=x'+td within X with strict objective descent for positive time. This works even if the active lower set is infinite or lacks the local reduction.

We will also use closedness of the relaxed KKT set in X. If KKT points x_n tend to x in X, express each grad f(x_n) as a nonnegative combination of at most n_upper vectors in V(x_n) by conic Caratheodory (zero gradient permits the empty combination). Here n_upper is the upper dimension, not the sequence index. The vectors and all underlying lower variables lie in a bounded compact region by Assumption B, and every limit of underlying pairs (y,gamma) belongs to the graph defining V(x). When A(x) is empty, no nearby active lower variables exist, by compactness, and the gradients must be zero. Otherwise the Sym-MFCQ direction at x has a uniform positive lower dot product with all nearby V(x_n), as follows by contradiction and subsequence compactness. Dotting the KKT representations with this fixed direction bounds their total weights, and passage to a subsequence proves the KKT relation at x. This proves closedness.

## 3. Compact-band deformation using local homotopies

We record a topological lemma to avoid invoking differentiability of the normal-form homeomorphism.

**Lemma.** Let Z be a closed subspace of Euclidean space and F:Z->R continuous. Suppose K={z in Z:a<=F(z)<=b} is compact. At every z in K assume there exist a relative open neighborhood U_z, a positive tau_z, and a continuous map H_z:U_z times [0,tau_z]->Z with H_z(w,0)=w such that t->F(H_z(w,t)) is strictly decreasing for every w in U_z. Then Z^a strongly deformation retracts from Z^b.

Proof. If K is empty the sets coincide. Otherwise choose a finite family U_i and continuous cutoffs chi_i:Z->[0,1] with compact supports in U_i, with at least one chi_i(z)>0 for every z in K. Such cutoffs come from finitely many small nested Euclidean balls. Let the ith global homotopy be

    Phi_i(w,s)=H_i(w,s tau_i chi_i(w))   (w in U_i),
               w                       (outside U_i),

for 0<=s<=1. It is continuous, since the support lies in U_i, and each path is either stationary (chi=0) or strictly F-decreasing. Let Phi be the composition of all terminal maps Phi_i(.,1) in order. For every z in K, F(Phi(z))<F(z): if equality held, every step would have had no decrease, hence no movement, and a positive cutoff at the original z would give a contradiction. By compactness and continuity, F(z)-F(Phi(z)) has a positive minimum delta on K.

Truncate each local homotopy at the first time F reaches a; starting points with F<=a are fixed. The resulting global homotopy is continuous. Here are the details: on a positive-cutoff neighborhood the time is the smaller of the requested time and the first hitting time (if any). Strict monotonicity and continuity of F along the untruncated path imply continuity of this capped time at an interior crossing by the two-sided intermediate-value argument, and at a crossing at the terminal time by its one-sided version. If a sequence of initial F-values tends to a from above at a point of positive cutoff, strict decrease at every fixed positive time at the limit forces the truncated time to tend to zero. At a zero cutoff the requested time itself tends to zero, so the resulting point tends to its initial point. Points of F<a are locally fixed. Thus truncation is continuous jointly in initial point and homotopy parameter.

The truncated maps fix Z^a and preserve Z^b. After a full pass, any point still above a followed the untruncated maps and dropped F by at least delta. Choose an integer N with N delta>b-a. Concatenate N full passes of the truncated homotopies. Every point of Z^b is then in Z^a, since otherwise all N pass-starts lay in K and the cumulative drop contradicts F>a. The concatenated homotopy fixes Z^a throughout. This is a strong deformation retraction. QED.

Apply the lemma to Z=X,F=f and the strict descent homotopies from §2. This proves Theorem C(1).

## 4. Corrected cell attachment at an arbitrary critical level

The KKT set is closed by §2 and each aggregate-regular KKT point is isolated by the local stability conclusion in the prerequisite (or by its proof, with unchanged data). A closed isolated subset of a compact band is finite. Thus around any critical value c in the interior of the compact band there is an interval with no other critical value.

Choose disjoint local normal-form neighborhoods of the finitely many x_j at level c. The prerequisite gives, on each such neighborhood relative to X, a homeomorphism to a neighborhood of the origin in

    R^(I_j) times R^(P_j) times [0,infinity)^(ell_j)

under which f=c-u+v, where u=||xi||² for the negative coordinates and v=||eta||² for all the positive coordinates, including the nonnegative ones. The chart need only be a homeomorphism. Take eps>0 sufficiently small that no other KKT level is in [a,b]=[c-eps,c+eps] and each compact set u+2v<=2eps lies in the interior of its chart. Use a smooth nonincreasing cutoff mu:[0,infinity)->[0,infinity) with

    mu(0)>eps, mu(t)=0 for t>=2eps, -1<mu'(t)<=0.

Such a function is obtained by integrating backwards a smooth nonnegative function supported in [0,2eps) with value <1 and integral >eps, e.g. one nearly constant 3/4 except near the right endpoint.

On each chart define the modified continuous function

    F=c-u+v-mu(u+2v),

and define F=f elsewhere. The supports lie compactly inside disjoint charts, so this is globally continuous on X. It satisfies F<=f and X_F^b=X_f^b: on the support, v<eps so f<b already, and off the support the two functions coincide. The band {a<=F<=b} is compact because it is a closed subset of X[a,b] for f (F>=a implies f>=a, and the upper sublevel equality gives f<=b).

The band has the local descending homotopies required in §3. Outside the supports and their chart neighborhoods use §2, because every critical point of f at the central level is inside a chart and the interval contains no other critical value. Inside a chart, including the region where mu=0, F is strictly decreasing in u and increasing in v:

    partial F/partial u=-1-mu'(u+2v)<0,
    partial F/partial v=1-2mu'(u+2v)>0.

The origin has F=c-mu(0)<a. At any other chart point, if u>0, increase xi by the factor 1+t (fix eta); if u=0 then v>0, decrease eta by 1-t (fix xi), with t small. For a neighborhood of the chosen point these maps stay in the chart, respect the orthant, and strictly decrease F in t. They are continuous even though the chart is not smooth. A point outside all chart neighborhoods has a neighborhood disjoint from the supports, so the f-descent there is also F-descent for a sufficiently small local motion. The compact-band lemma proves a strong deformation retraction of X^b onto X_F^a, fixing the latter.

It remains to identify X_F^a. In the jth chart define

    D_j={eta=0, ||xi||²<=eps}.

It is a closed I_j-disk (point if I_j=0). Since u+mu(u) is strictly increasing and mu(0)>eps, D_j lies in X_F^a. Its intersection with X^a is exactly its boundary u=eps (empty for I_j=0). Its interior lies above a. All points of X_F^a outside X^a belong to the cutoff supports. On each support set

    v_final=min(v,max(u-eps,0)).

Keep xi fixed and radially scale eta to have squared norm v_final, with the zero vector fixed. Interpolate the squared norm linearly from v to v_final (equivalently multiply eta by the corresponding nonnegative square root). This is continuous even at eta=0, since the norm can only decrease. All intermediate points stay in the chart because u+2v does not increase; the formula is needed only on the cutoff supports, which lie in the prescribed compact chart region. F does not increase, so the path remains in X_F^a. It fixes X^a and the disks. When u>=eps the final point is in X^a; when u<eps it lies in D_j. At the support boundary any point of X_F^a has f=F<=a, hence v_final=v and the homotopy is identity. Thus the local homotopies paste continuously with the identity outside the supports. This is a strong deformation retraction of X_F^a onto X^a union all D_j.

Concatenating the two retractions proves the claimed strong deformation retraction. The disks are disjoint by construction; the union with X^a has precisely the topology of attachment along their boundaries. Indeed X^a is closed in the union, the finite disks are compact and hence closed, and the pasting lemma on this finite closed cover gives the pushout topology. For larger regular endpoint intervals with the same one critical value, use C(1) on the critical-free subbands to obtain the pair homotopy-equivalence form of attachment. For the lower endpoint, replacing X^(c-eps) by its strong deformation retract X^a in an attachment preserves homotopy type of the pair: attach the disks by the composed boundary maps; the homotopy of the original boundary maps to the retracted ones extends over the disk collars, or equivalently use the homotopy-pushout property of the sphere-to-disk cofibration. This proves Theorem C(2), including its relative version. No smooth chart extension to the ambient space is required.

## 5. Original versus relaxed regular sublevel pairs

Assume X^b compact and a<b regular. Define strict sets S^v as in the theorem. By §2, S^v is open in the upper space, S^v subset M^v subset X^v. We construct a homotopy of the pair (X^b,X^a) ending in (S^b,S^a), preserving both intermediate pairs (M^b,M^a) and (S^b,S^a) throughout.

The subset of X^b of points with nonempty active lower set or f=a or f=b is compact. For the active-set condition, closedness follows from a limit of active lower variables in the local bounded lower ball. At each of these points x:

* If f(x)=a or b, regularity means x is not KKT. Choose the simultaneous inward and f-descent direction from §2. Choose a small upper neighborhood and time bound away from the other level (as a<b), so that the local straight-line motion preserves both closed sublevels and both strict level inequalities wherever they already hold. At the level in question positive time makes the inequality strict.
* At every other point of this compact subset, choose a Sym-MFCQ inward direction, and shrink the neighborhood/time so no motion can reach either level a or b. All relevant strict and closed level inequalities are preserved. 

In each case every positive-time motion sends every feasible point in the neighborhood to strict feasibility. In particular each such local motion maps X^b points in its support and moving for positive time into S^b, and maps X^a points there into S^a. The same holds for all partial positive times. Cover the compact subset by finitely many such neighborhoods with continuous cutoffs of compact support within them, positive somewhere at every point of the subset. Use exactly the global cutoff homotopies of §3 (no objective truncation needed). They preserve X^b and X^a and, because positive movement lands in strict feasibility and the corresponding strict sublevel, preserve M^b and M^a as well as S^b and S^a.

After one full finite pass every point of X^b belongs to S^b, and every point initially in X^a belongs to S^a. To check this, for an upper-sublevel point, once it moves it is in S^b and remains there; for a point of the lower sublevel, the same statement holds with S^a. If the respective terminal membership failed, the point never moved, so it remains at its original location, where active lower set is nonempty or the relevant endpoint level is attained. That point is covered by a positive cutoff and therefore would have moved, a contradiction. (A point initially above a may move to f=a, but this is irrelevant to its upper-set membership and cannot happen for a point already below a because strict lower-sublevel membership is preserved.)

This proves a homotopy of pairs ending in a map R:(X^b,X^a)->(S^b,S^a), with all intermediate maps preserving both smaller pairs. Hence the inclusion of the strict pair into the relaxed pair is a homotopy equivalence with inverse R. Its restrictions prove the same for the inclusion of the strict pair into the original pair and the inclusion of the original pair into the relaxed pair. For a=b use the same proof with only one distinguished level. This proves C(3). We do not assert this for a critical endpoint level; the corresponding strict-descent direction may not exist.

## 6. Morse inequalities and cell counts

If every relaxed sublevel is compact and X nonempty, f has a global minimum: take any feasible point and minimize f on its compact lower sublevel. If X is empty all assertions are vacuous. In any sublevel there are finitely many KKT points by closedness and isolation. The global minimum is KKT by the strict descent lemma. For any regular b, start from an empty sublevel below the minimum, use C(1) between consecutive critical values and C(2) across each of the finitely many critical levels. This gives a finite cell-complex homotopy type with one cell per KKT point below b of dimension I_j. To see the precise CW statement inductively, replacing an existing sublevel by a homotopy-equivalent CW complex and attaching a finite disjoint union of disks along the composed boundary maps preserves the homotopy type, by the sphere-to-disk cofibration/homotopy-pushout fact used in §4. C(3) transfers the regular sublevel homotopy type to the original feasible set.

For a direct numerical form of the Morse inequalities, use homology over a field. In a single attachment band let m_k be the number of k-cells, let A,B be its lower and upper relaxed sublevels, and let r_k be the rank of the connecting map H_k(B,A)->H_(k-1)(A), with r_0=0. The relative homology has dimension m_k in degree k: excision for the disk attachments, or the cellular relative chain groups of one-stage attachments, gives one generator per attached disk, all relative boundaries zero. The long exact sequence yields

    m_k - (beta_k(B)-beta_k(A))=r_k+r_(k+1).

Summing in k and then over bands (critical-free bands contribute zero), the differences telescope and the right side is (1+t) times a polynomial with nonnegative integer coefficients. This proves C_b-P_b=(1+t)Q_b and all asserted Morse inequalities. C(3) supplies the same Betti numbers for the original sublevel at regular b.

## 7. Source scope and remaining checks

The direct dissertation text, Shikhman, Topological aspects of nonsmooth optimization (2011), pp.128–129 (PDF pages 131–132), Theorems 3.4.1–3.4.3, describes deformation, cell attachment, and the homotopy equivalence of original and relaxed feasible sublevels at regular levels. Its hypotheses include the Compactness Condition and global Sym-MFCQ, bounded relaxed feasible set in the stated global theorem, and the then-defined nondegenerate KKT points. Source URL https://d-nb.info/1018219897/34 (retrieved 2026-12-04); PDF screenshot attempts failed, extracted theorem text available. The classical one-cell theorem and comparison of feasible sets are therefore not asserted as new ideas. Our contribution is the self-contained extension to the corrected aggregate-regular class, including nonsimplicial multiplier polytopes and the corrected index, using compact bands or sublevels rather than global boundedness where indicated, and simultaneous same-level disks and pair comparison. The logical prerequisite is the exact normal form/stability proof above; this note supplies global descent and attachment rather than assuming it. Direct journal full text, external priority, and independent mathematical reviews remain pending; no verified-count increment.

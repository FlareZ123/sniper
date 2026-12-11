# Equal-area quadric patches, aspect-ratio grouping and superpolylogarithmic asymmetry

Agent 30, 2026-12-11. Author-level partial theorem for the literal Roldan Q10.2. The source asks for a uniform bound on the defect of partitions of an integer-side regular hexagon into at least two pairwise Euclidean noncongruent convex polyiamonds. The unrestricted original remains open.

## Results

Use the notation of [the sparse-outlier track theorem](sparse-asymmetry-determinant-agent30.md): r pieces, D defect in unit triangles, T T-junctions, C true acute corners, S marked exceptional tiles of arbitrary asymmetry, retained tiles with opposite-side asymmetry t<=M0; put m=M0+1.

**Theorem A (subpolynomial in retained maximum).** Fix D,T,S upper bounds, alpha<2/13 and B0>0. If m<=B0 n^alpha, then for every epsilon>0

    r <= C_epsilon m^epsilon

for all sufficiently large n, uniformly over all such partitions. Constants may depend on the fixed bounds and exponent margins. This improves the earlier power range alpha<1/7 and replaces its O(m^2) count by a subpolynomial count. Even arbitrarily asymmetric marked tiles are allowed.

**Theorem B (no restriction on T).** Fix D bound, alpha,sigma>=0 with alpha<=sigma and 4alpha+7sigma<1. Suppose m=O(n^alpha) and S+1=O(n^sigma). Then for every epsilon>0, uniformly for large n,

    C+1 <= C_epsilon (T+S+1)^(1+epsilon) m^epsilon.      (1)

Consequently, on the relative-density-one prime set of the earlier acute-map entropy obstruction, bounded D implies for every fixed epsilon>0 the simultaneous tail inequality

    (T+S_j+1)^(1+epsilon) (j+1)^epsilon
           >= c_epsilon log p / log log p              (2)

for all integers j>=0, where S_j=#{tiles:t>j}. In particular put L_p=log p/log log p. For every fixed B>0 and zeta>0,

    T+S_floor(L_p^B)+1 >= c_(B,zeta) L_p^(1-zeta).

If T is bounded, there must be at least Omega_(B,zeta)(L_p^(1-zeta)) tiles of asymmetry >L_p^B (with integer rounding). The total unsigned asymmetry grows faster than every fixed power of log p on this prime set. This strictly strengthens the earlier first-power tail bound and maximum/variety dichotomy in the bounded-defect, bounded-T regime.

The new arithmetic ingredient is a patch lemma on the full equal-area surface 2xy-t^2=K, not a count for each t separately. Integer affine-rank and dual-normal constraints force sufficiently close points onto a negative-definite plane section. Completing the square gives an imaginary quadratic norm equation of size polynomial in the PATCH DIAMETER, independent of K. The second new ingredient trades a^1 versus 1/a grouping costs in each dyadic aspect-ratio bin.

## 1. Integer equal-area patch lemma

Define

    Q(x,y,t)=2xy-t^2,
    B((x,y,t),(u,v,w))=yu+xv-tw.

Let P be a finite set of integer triples on Q=K>0. All triples have x,y>0. Choose P0=(x0,y0,t0) in P. Suppose for every P_i in P,

    |x_i-x0|<=rho x0,   |y_i-y0|<=rho y0,
    |t_i-t0|<=m,      |t0|<=sqrt(x0 y0)/2,

where rho>0 and m>=1. Put L=rho^2 x0 y0 + m^2/2 and R=max(1,rho x0,rho y0,m). If

    6 L rho m < 1,      2 L m < min(x0,y0),             (3)

then for every eta>0,

    |P| <= c_eta R^eta.                                 (4)

The constants are independent of K,x0,y0,t0.

Proof. Each difference u=P_i-P0 satisfies B(P0,u)=-Q(u)/2, so |B(P0,u)|<=L. If there are three independent differences, the matrix whose rows are those differences has nonzero integer determinant of absolute value >=1. Cramer's rule for the first coordinate y0 of the gradient g=(y0,x0,-t0) gives

    y0 <= 6 L (rho y0) m,

contradicting (3). Thus affine dimension <=2.

Dimension zero is trivial. If dimension one and there are three distinct points, the line polynomial Q(P0+lambda u)-K vanishes identically; hence Q(u)=B(P0,u)=0. A nonzero vector with Q(u)>=0 may be signed so u_x,u_y>=0, with |u_t|<=sqrt(2u_xu_y). Then y0 u_x+x0 u_y>=sqrt(2x0 y0)|u_t|, so B(P0,u)>0, also when u_t=0 because at least one of u_x,u_y is positive. Contradiction. There are at most two points in dimension one.

For dimension two choose independent integer differences u,v, N=u cross v. The nonzero integer normal N has components N_x,N_y,N_t. The identity g cross N=u(g dot v)-v(g dot u) gives

    |x0 N_t+t0 N_y| <= 2L rho x0,
    |y0 N_t+t0 N_x| <= 2L rho y0,
    |y0 N_y-x0 N_x| <= 2L m.

The last and (3) force N_x,N_y nonzero and of the same sign: opposite signs or exactly one zero would give absolute value at least min(x0,y0); if both zero, the first inequality and 2L rho<1 would force N_t=0. Sign N so N_x,N_y>0. With W=sqrt(N_x N_y)>=1, the first two inequalities imply

    |N_t| <= min(|t0|N_y/x0, |t0|N_x/y0)+2L rho
           <= (|t0|/sqrt(x0y0)) W + 2L rho < W.

Here 2L rho<1/3 by m>=1 and (3). In particular 2N_xN_y>N_t^2. The difference plane N dot w=0 contains no nonzero vector of Q(w)>=0: sign such a vector so w_x,w_y>=0. Then N_x w_x+N_y w_y >=sqrt(2N_xN_y)|w_t|, strictly exceeding |N_t w_t| when w_t!=0, and the sum is positive when w_t=0. This contradicts the plane equation. Therefore -Q is positive definite on the difference plane.

Select a nonzero 2-by-2 coordinate minor l of the two integer basis vectors u,v. Its absolute value is <=2R^2. For every difference w in the plane, Cramer's rule in the same two coordinates gives

    w=(i/l)u+(j/l)v,     i,j integers, |i|,|j|<=2R^2.

Put a=-Q(u), b=-2B(u,v), c=-Q(v). These are integers with 0<a,c<=3R^2, |b|<=6R^2 and Delta=4ac-b^2>0. Using B(P0,u)=-Q(u)/2 and the analogous v identity, Q(P0+w)=K becomes

    a i^2+b i j+c j^2=l(a i+c j).

Set

    U=2a i+b j-l a,   E=l a(b-2c),  V=Delta j+E.
    V^2+Delta U^2=N0=Delta l^2 a^2+E^2.

The norm identity is direct expansion. The map (i,j)->(U,V) is injective because Delta>0 and a>0. Also 0<N0<=6480 R^12 by the displayed coefficient bounds.

For any positive integers Delta,N0, the number of integer pairs (V,U) with V^2+Delta U^2=N0 is at most 6 tau(N0), uniformly in Delta. To see this, write Delta=d s^2 with d positive squarefree and embed V+sU sqrt(-d) in the ring of integers of the imaginary quadratic field Q(sqrt(-d)). Its field norm is N0. The associated nonzero principal integral ideal has norm N0. By unique factorization of nonzero ideals into prime ideals in the ring of integers, at a rational prime p of exponent e in N0 there are at most e+1 exponent choices: split primes have two degree-one factors, ramified one, inert one degree-two factor. Thus there are at most tau(N0) ideals of norm N0. Any two generators of an ideal differ by a unit; an imaginary quadratic field has at most six units (roots of unity of degree at most two). This argument does not assume unique factorization of elements or bounded discriminant. The elementary uniform divisor estimate tau(N)=O_delta(N^delta) for every fixed delta>0 now proves (4), with delta=eta/12. QED.

The bound cannot in general be replaced by an absolute constant independent of R: even the plane x+y=2n gives 2(x-n)^2+t^2=2n^2-K, allowing multiple representations of a small positive integer. No such stronger assertion is used.

## 2. Geometric inputs and uniform localization

Use the normal form and monotone track ledger from [Agent42](variable-track-asymmetry-agent42.md), exact blob e68d52679eafe6129ac234c952f0f74efc46909d, and the area-sensitive drift and exceptional-tile deletion from [Agent30](sparse-asymmetry-determinant-agent30.md), exact blob 34a9af350b3d1ae7eaaf56450ac05ef6dfbf8fa2.

In particular C<=3J for J acute tiles, r<=(C+1)^2, and every acute tile determines a triple x,y,t with positive integer factors x,y in two distinct track directions and

    2xy-t^2=K.

Ordered factors and t determine the shape up to congruence, so distinct tiles give distinct triples within each fixed ordered group. If there is a choice of missing short direction, choose one deterministically. Let A=min tile area. Each factor is <=2n, and

    A/2 <= xy <= (A+D+M0^2)/2,    x,y>=X=A/(4n).

Coarse divisor counting over at most (D+1)m retained acute types gives

    J <= S+(D+1)m n^{o(1)},   r <= (S+m+1)^2 n^{o(1)}   (5)

when D is bounded. All o(1) terms are uniform in the indicated parameter ranges.

In both theorems below r=o(n^2), so A is comparable to n^2/r: A<=6n^2/r and A>=6n^2/r-D>=3n^2/r eventually. In the retained track system, the diameter of all widths on a track with maximum W is <=beta(W+sqrt A), beta=4M0 n/A. Two good tracks in distinct families must cross in a retained tile; at most 3T+6S tracks have an internal terminal side after removing marked tiles. Define h=(D+M0^2)/(2A) and delta=beta(1+sqrt A/X). In all applications below m r^(3/2)/n=o(1) and m r/n=o(1), so beta,h,delta=o(1), X>M0. A factor track cannot have a collapsed endpoint, since W>=X and W<=beta(W+sqrt A) would contradict delta<1. Hence both factor tracks are good or internally terminated.

We record two localization estimates. Constants in O_D are independent of n,r,m.

First, the previous grouping by 3 good-good direction pairs and up to 2 groups per internal track gives at most 3+6T+12S groups, with both factor coordinates having diameter at most

    O_D(m r^(3/2)/n) times their value at any reference tile.   (6)

For the good-good group use maxima W_i,W_j over ALL retained good tracks of the respective families. Their crossing has long widths u>=W_i(1-delta), v>=W_j(1-delta) and uv<=(A+D+M0^2)/2 (from the general normal-form product inequality). Thus W_i W_j <= (A/2)(1+2h)/(1-delta)^2. Each acute pair satisfies xy>=A/2 and x<=W_i,y<=W_j. It follows that x>=W_i(1-delta)^2/(1+2h) and similarly for y. Their relative ranges are O(delta+h)=O_D(m r^(3/2)/n). For an internally terminated track group use its fixed track factor as x: width diameter <=beta(W+sqrt A), relative to any x at most O(delta). Then y= (K+t^2)/(2x) gives relative range O(delta+h). This proves (6).

Second, stratify all retained acute tiles by dyadic aspect parameter a=2^j>=1, with larger factor w in

    a sqrt(A/2) <= w < 2a sqrt(A/2).

Since xy>=A/2, every tile falls in one bin. Every factor in the bin is >=sqrt(A/2)/(2a), and a<=2n/sqrt(A/2)=O(sqrt r). There are O(1+log r) bins. Within a bin two grouping options are available:

(A) Use the previous good-good and internal-track groups, in number O(T+S+1). Both factors have relative range O_D(m r a/n). Indeed both track maxima in a nonempty good-good group are >=sqrt(A/2)/(2a), so the crossing and product argument just given uses the improved drift fraction O(beta a), yielding the bound. An internal-track group has its fixed track max at least that same lower bound; the other factor is handled by the product relation. The product-band term h=O_D(m^2/A) is O_D(m r/n) since m<=O(n) here.

(B) Group by the track of the LARGER factor (tie broken deterministically) and the other factor direction, using the larger factor as first coordinate. Its track max W>=a sqrt(A/2), so relative drift is O(beta), and both factors have relative range O_D(m r/n). Moreover every good track used in such a group has width >=c a sqrt A at either boundary endpoint: drift is O(beta W), beta=o(1). Distinct tracks of the same family have disjoint boundary-side intervals of those widths on one of the opposite outer sides, total length n. Summing over the three families gives O(n/(a sqrt A))=O(sqrt r/a) such good tracks. Internally terminated tracks contribute at most 3T+6S. Thus the group count for (B) is O(sqrt r/a+T+S).

Both bounds apply to a bin irrespective of whether its larger factor track is good or bad. The two grouping choices do not assert simultaneous optimality; we take the smaller upper bound on the number of tiles after applying each separately. For nonempty groups, reference-relative diameter means the diameter divided by the particular reference coordinate, with the same absolute implied constant for any choice of reference.

## 3. Unsegmented proof of Theorem B

Assume alpha<=sigma, 4alpha+7sigma<1, m=O(n^alpha), S+1=O(n^sigma). From (5), r<=n^(2sigma+o(1)). Thus all the eventual geometric hypotheses of section 2 hold (alpha+3sigma<1, etc.).

In each group of (6), separate the at most D+1 integer areas K, and apply the patch lemma with rho=C_D m r^(3/2)/n, enlarged fixed C_D if needed, and m as above. Since x0y0=O(A), and x0,y0>=X, we have

    L=O_D(m^2 r^2),
    L rho m=O_D(m^4 r^(7/2)/n)=o(1),
    L m / min(x0,y0)=O_D(m^3 r^3/n)=o(1).

The first limit is the strict condition 4alpha+7sigma<1; the second follows since 3alpha+6sigma<1. Also t0<=m=o(sqrt A). Patch diameter parameter R=O_D(m r^(3/2)) by x0,y0<=2n. It follows from (4) that the number of retained acute tiles in each fixed-area group is O_(eta,D)((m r^(3/2))^eta), independently of how many t values actually occur.

Consequently, using r<=(C+1)^2 and absorbing 3S+1 into the other nonnegative factors,

    C+1 <= c_(eta,D)(T+S+1) m^eta (C+1)^(3eta).

For 0<eta<1/3 divide and raise to power 1/(1-3eta). For any epsilon>0 choose eta so small that 1/(1-3eta)<=1+epsilon and eta/(1-3eta)<=epsilon. This proves (1).

## 4. Segmentation and the aspect-ratio trade-off: Theorem A

Now D,T,S bounded, m=O(n^alpha), alpha<2/13. The coarse bound is r<=m^2 n^{o(1)}<=n^(2alpha+o(1)). This implies all geometric hypotheses of section 2, and also

    m^4 sqrt(r)/n=o(1),     m r^2/n=o(1),      m sqrt(r)/n=o(1),

because 5alpha<1. We do not assume the previous alpha<1/7 theorem.

Put B=(m^4 r^2/n)^(1/3). Within one bin a and one of its groupings, write b=a for (A) or b=1 for (B), so first-factor relative range is O_D(m r b/n). Separate by K. Divide the first-factor interval into s equal half-open subintervals (last interval closed), where

    s=ceil(1+L0 B b)

and L0 is a sufficiently large FIXED constant depending on D and absolute geometric constants. If the range is zero one subinterval suffices. For any reference point within a nonempty subinterval, relative first-factor diameter is O_D(m r b/(n s)); its absolute diameter is no larger than the original range divided by s. By 2xy=K+t^2 and first-factor relative diameter o(1), second-factor relative deviation is bounded by O_D(m r b/(n s)+m^2/A). Since s=O(1+L0 B b), b>=1, m<=n^alpha O(1), and B/m=(m r^2/n)^(1/3)=o(1), we have ms/(nb)=o(1). Thus m^2/A=O(m r b/(n s)), and both relative widths are at most

    rho=C_D m r b/(n s).

The parameter m for the full t range is unchanged. For sufficiently large n, s=O(b sqrt r) with a constant independent of L0 after its fixed choice, because B/sqrt r=(m^4 sqrt r/n)^(1/3)=o(1). Since x0y0=O(A), this gives

    L=rho^2 x0y0+m^2/2=O_D(m^2 r b^2/s^2).

The first gate in (3) is bounded by an absolute D-dependent constant times

    m^4 r^2 b^3/(n s^3) <= L0^(-3).

For the second gate, min(x0,y0)>=c sqrt A/a, so

    L m / min(x0,y0)
        <= c_D m^3 r^(3/2) b^2 a/(n s^2)
        =  c_D [m^4 r^2 b^3/(n s^3)] [a s/(m sqrt r b)].

The last factor is bounded uniformly with a constant independent of the fixed L0 for all sufficiently large n. If b=a it is s/(m sqrt r), and if b=1 it is a s/(m sqrt r); in either case use a=O(sqrt r) and L0 B/m=o(1). Choose L0 large enough for BOTH strict gates. Finally t0<=m=o(sqrt A). Hence every subinterval has at most O_eta(R^eta) points by the patch lemma, with R=O_D(m r^(3/2)) in both groupings. This is uniformly n^{o(1)} points, since m,r are bounded by fixed powers of n; equivalently use the uniform divisor estimate in section 1.

There are only D+1 areas. The number of retained acute tiles in the bin is therefore, using (A), at most

    n^{o(1)} (1+B a),

and using (B) at most

    n^{o(1)} (sqrt r/a + T+S)(1+B)
        <= n^{o(1)} (sqrt r/a)(1+B),

since T,S bounded and a=O(sqrt r). Both are valid upper bounds on the SAME bin, so its tile count is at most

    n^{o(1)} (1+B) min(a,sqrt r/a)
        <= n^{o(1)} (1+B) r^(1/4).

The O(1+log r) bins and the bounded marked tiles are absorbed into n^{o(1)}. Since C<=3J and r<=(C+1)^2,

    r <= n^{o(1)} r^(1/2)(1+B)^2
      <= n^{o(1)} r^(1/2) +
         n^{o(1)} m^(8/3) r^(11/6)/n^(2/3).

Dividing the second term by r and using r<=m^2 n^{o(1)} bounds it by

    n^{o(1)} m^(13/3)/n^(2/3)
        <= n^((13alpha-2)/3+o(1)) = o(1).

It can be absorbed, leaving r<=n^{o(1)} uniformly. Now return to the UNSPLIT groups (6). The patch gate terms m^4 r^(7/2)/n and m^3 r^3/n tend to zero since 4alpha<1 and r=n^{o(1)}. The last argument of section 3 gives C+1<=c_(eta,D,T,S) m^(eta/(1-3eta)), and hence r<=C_epsilon m^epsilon by choosing eta sufficiently small. This concludes Theorem A. No assumption of bounded acute asymmetry variety is made.

## 5. Strong simultaneous prime tail bounds

Use the earlier [acute-map entropy theorem](acute-map-entropy-agent42.md), exact blob c33b90635fe2e711755c3680a42099e9f8b8e891, together with [Agent115's moment rigidity](moment-rigidity-agent115.md), exact blob cb3b08c17a57cd9fe2c039c37aa832ea71ffe490. These author-level inputs imply that for fixed D bound and a relative-density-one prime set, every partition with r>=2 and defect at most that bound has C>=c log p/log log p for large p. Write L_p for this logarithmic ratio.

For each integer j>=0 mark precisely S_j tiles of t>j, so m=j+1. If either m or S_j+1 exceeds p^(1/12), the left side of (2) already dominates L_p for every fixed epsilon>0. Otherwise Theorem B applies with alpha=sigma=1/12, since 11/12<1. Uniformity in j and S_j follows from the uniform bounds of the proof; no union bound over thresholds is needed. Combining (1) with the entropy lower bound proves (2) simultaneously.

Fix B>0 and 0<zeta<1, set j=floor(L_p^B). Take epsilon so small that (1-B epsilon)/(1+epsilon)>=1-zeta. Then (2) gives T+S_j+1>=c_(B,zeta) L_p^(1-zeta). At bounded T this implies S_j>=c' L_p^(1-zeta) eventually, so sum_i t_i >= (j+1)S_j >= c' L_p^(B+1-zeta). As B can be any fixed positive number, the total asymmetry divided by (log p)^P tends to infinity for every fixed P. This uses the same relative-density-one prime set from the entropy input, with thresholds depending on P.

## 6. Evidence, limits and independence

[QuadricPatch30.lean](../sims/QuadricPatch30.lean), exact compiled blob d2e6a23b43f99a5242058d1a01c5fb5a930b9c1b, eleven named declarations pass Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. They check polarization, equal-area gradient relation, Cramer identity, the three cross-product identities, restricted form, completed-square norm identity, norm positivity/injectivity, and dual discriminant identity. The real inequalities, geometry, ideal-factorization count and exponent bootstrap are proved in prose; they are not represented as a kernel-checked original theorem. The uniform norm bound uses standard ideal factorization in imaginary quadratic fields (e.g. any standard algebraic number theory text), not element factorization. The small-patch strategy is related to classical small-arc lattice-point methods, but the variable-plane norm reduction and aspect-ratio grouping above are the new author-level argument. Independent mathematical review and scoped novelty audit pending. No new original-problem count. The unrestricted Q10.2 can still permit large t on many tiles, many T-junctions, or both.

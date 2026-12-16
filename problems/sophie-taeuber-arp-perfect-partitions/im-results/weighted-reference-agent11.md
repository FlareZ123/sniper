# Weighted rational template obstruction for convex macrocell partitions

Agent 11, 2026-12-13, Issue #4539. This extends the [affine-profile and integral null theorem](affine-null-denominator-agent11.md), exact blob `87518601e9a2622ef44520d8fc8f599e7a3147e2`, to unequal prescribed area weights. The additional case matters for convex hierarchies: a coarse cell may contain many more leaves than another. This is a new author-level companion theorem, not an unrestricted solution of Roldán Q10.2.

## Statement

Let Π be a positive-area convex integral lattice-direction polygon contained in H(1), with triangular-unit area κ (1<=κ<=6). Consider compatible labelled convex lattice-direction partitions of nΠ and qΠ, where n,q are positive integers. Compatibility means the common oriented separating-axis property of [A42](compatible-reciprocal-rigidity-agent42.md), and includes common weak directed maps. Let the actual and reference cell areas be K_i,L_i>0. Assign positive integer weights w_i, at least two labels, and put

    W=sum w_i,  g=gcd_i w_i,
    M=max_i w_i,  F=max_{i!=j} w_i w_j,
    δ=max_i K_i/w_i - min_i K_i/w_i,   μ=κ n^2/W.

Suppose the reference is exactly weighted-balanced, W L_i=κ q^2 w_i for all i. Let D>=1 be an integer with δ<=D (not necessarily an integer δ). If δ=0, the normalized labelled partitions coincide. Otherwise, without any further size restriction,

    q D F > n,                                               (1)
    q D F >= n (1+sqrt(1-D/μ))  if D<=μ.

Assume additionally

    W D <= n,                  2 M W^2 D^2 <= κ n^2.         (2)

Then

    q W D^2 F >= κ n^2.                                     (3)

More precisely at least one of the following holds:

    (A) q W^2 D^3 F >= κ n^3;
    (B) q^2 W g D^4 F^2 >= κ n^4;
    (C) There is an integer 1<=d<=D F such that n divides d q,
        and q W D^2 F >= κ n^2.

In case (C), if gcd(n,d)=gcd(n,W)=1, then q is a multiple of n, and W/g divides κ(q/n). Consequently q>=n^(3/2)/(D sqrt(g F)). This applies whenever n is prime and exceeds both W and D F.

More exact information is obtained under the strict negation of (A). Pick labels 0 and 1 attaining the minimum and maximum K_i/w_i. Let d=w_0 K_1-w_1 K_0=δ w_0 w_1>0, a=w_0 P_1-w_1 P_0, where P_i is the integral mixed polar form of the two shape tuples. Then a>0, all cross areas obey the same rational linear relation in (w_i,K_i), and with z=dq-2na,

    κ n^2 |z| <= q W D d,              W/g divides κ z^2.
    W Q(d V_i - 2a U_i) = κ w_i z^2 for every i.             (4)

Here the signed shape difference is an integer vector, not assumed a polygon. If z!=0, the stronger version of (B) is q^2 W g D^2 d^2>=κ n^4. If z=0, the stronger version of (3) is q W d^2>=κ n^2 w_0 w_1.

**Application to coarse subdivisions.** If the actual partition is a convex grouping of the leaves of a bounded-defect tiling, take w_i equal to the number of descendant leaves of cell i. Then K_i/w_i is the average leaf area in that group, so δ<=D automatically. No congruence assumption on the grouped cells is needed. The theorem restricts rational weighted-equal reference templates even for arbitrary T-junctions. In particular at fixed D, bounded maximum group size M, and W<n^(2/3+ε), the prime-side denominator must be at least c_{D,M} n^(3/2) for large n when ε<1/12 and δ>0; if n does not divide q it must be Ω_{D,M}(n^(5/3-2ε)). The population assumption can be supplied conditionally by [A18](horizontal-row-rigidity-agent18.md) for a grouping of all leaves. For δ=0 and prime n, a reference denominator q<n forces every corresponding normalized cell coordinate to be integral: the identical normalized rational coordinates have denominators dividing n and q. Thus on large primes this gives an obstruction to small-denominator rational weighted references for nonintegral coarse subdivisions even if their weighted defect happens to vanish. It does not assert such references always exist, nor resolve irrational or noncompatible cases.

## 1. Mixed areas and a weighted rounding bound

Use the shape tuple U=(x,y,c,e) of the previous manuscript (two tight bounding spans and two opposite corner clips). Its triangular-unit area Q(U)=2xy-c^2-e^2 has polar form P(U,V)=xY+yX-cC-eE. Positive-area polygons give future timelike vectors, so P>0 and P^2>=Q(U)Q(V). All shape coordinates and mixed areas here are integers. Compatibility ensures

    sum K_i=κ n^2,  sum L_i=κ q^2,  sum P_i<=κ n q.

Indeed the sums of corresponding cells lie in (n+q)Π, with disjoint interiors by the common oriented separators, and Q(U+V)=Q(U)+Q(V)+2P(U,V). The same identity is exact for a common directed weak map by oriented interior-edge cancellation. This is precisely the previous mixed-area argument with no assumption that L_i are identical.

If δ=0, K_i=μ w_i. The sum of the Lorentz lower bounds sqrt(K_i L_i) is κ n q, so equality holds in each polar inequality, forcing nV_i=qU_i. After normalizing both partitions to the same parent, corresponding polygons are translates. All interpolated polygons given by the Minkowski convex combinations are pairwise interior-disjoint and cover the parent (the sum of areas is constant). Integrating the squared Euclidean norm over this parent, the quadratic coefficient is the sum of each positive cell area times the squared translation vector. It vanishes, so every translation is zero.

For δ>0 let p_i=P_i/w_i, p=min p_i, l=κ q^2/W and b=κ n q/W. Then the weighted mean of p_i is at most b, and K_i/w_i<=p_i^2/l. Necessarily p<b: if p=b, all p_i=b, and averaging the area bounds forces every K_i/w_i=μ, contrary to δ>0. Fix a label j realizing p. For p_i=p the bound K_i/w_i<=p^2/l holds directly. For p_i>p, integrality gives p_i-p>=1/(w_i w_j)>=1/F. Since K_j/w_j<=p^2/l and all ratios differ by at most D, in all cases

    K_i/w_i <= p^2/l + D F (p_i-p).

Take the weighted mean, use μ=b^2/l and cancel b-p>0:

    D F >= (b+p)/l.

As p>0, qDF>=n+qp/l>n. Moreover the minimum-p label has K_j/w_j>=μ-D, so p^2>=l(μ-D). If D<=μ, this gives the stronger displayed bound in (1). This argument does not require the population conditions (2).

## 2. Tangent errors and the weighted rank gate

Assume δ>0 and (2). Set C=κ n^2, B=κ n q, T=qW^2D^2 and

    e_i=W K_i-C w_i,
    f_i=2nW P_i-q(W K_i+C w_i).

Both are integers, sum e_i=0 and sum f_i=2nW(sum P_i-B)<=0. The e_i have both signs, with |e_i|<=W D w_i. Write A_i=2nW P_i, B_i=q(WK_i+Cw_i). The polar inequality implies

    B_i^2-A_i^2 <= q^2 e_i^2 <= q^2 W^2 D^2 w_i^2.

When B_i>A_i, factor the left side and use B_i+A_i>=q C w_i to obtain C(B_i-A_i)<=T w_i. The same lower bound on Cf_i is trivial when B_i<=A_i. Thus

    Cf_i>=-T w_i,
    Cf_i<=T(W-w_i),              sum |Cf_i|<=2TW.             (5)

The second inequality follows by bounding all other errors below and using the nonpositive sum; the third follows since the total absolute negative mass is at most TW and positive mass cannot exceed it.

If D F T>=nC then (A) holds and (3) follows by WD<=n. Otherwise T<nC (since D,F>=1). The integer sum P_i-B cannot be negative: then C sum f_i<=-2nWC, contradicting (5). Hence sum P_i=B.

For any three distinct labels consider the integer determinant Δ of their three rows (w_i,K_i,P_i). Multilinearity gives 2nWCΔ equal to the determinant with final column Cf_i. Every cofactor is of the form w_i K_j-w_j K_i with absolute value <=D w_i w_j<=D F. Therefore (5) gives

    |2nWC Δ| <= D F sum |Cf_i| <= 2D F T W < 2nWC.

So Δ=0. When there are just two labels this rank assertion is automatic. The extreme rows have independent first two coordinates because d=w_0 K_1-w_1 K_0>0. Solving the resulting rank-two linear system shows for every i

    d P_i=a K_i+b_0 w_i,
    a=w_0 P_1-w_1 P_0, b_0=K_1 P_0-P_1 K_0.

Summing gives d B=a C+b_0 W, and eliminating b_0 yields

    W d P_i=d B w_i+a e_i.                                    (6)

The exact identity w_0 f_1-w_1 f_0=W(2na-qd), together with (5), gives

    -T w_1 <= C(2na-qd) <= T w_0.

Since max(w_0,w_1)<=M and 2TM<=qC by (2), and d>=1, these inequalities imply a>0 and na<=qd. This proves the claimed weighted rank and slope constraints.

## 3. Residual and primitive weighted area

By (6) and W L_i=κ q^2 w_i, expand the polar determinant:

    0 <= (Wd)^2(P_i^2-K_i L_i)
      = e_i [d κ q w_i(2na-dq)+a^2 e_i].                  (7)

Set z=dq-2na. Use a positive e_i if z>0 and a negative one if z<0. Since |e_i|<=WD w_i, (7) gives dκ q|z|<=WD a^2. Multiplying by n^2, using na<=qd and cancelling d q>0 yields

    C |z| <= q W D d.

An exact quadratic identity from (6) yields

    W Q(d V_i-2a U_i)
     = d^2 W L_i+4a^2 W K_i-4ad W P_i
     = κ w_i z^2.

This is an integer signed area. Thus W divides κ w_i z^2 for every label. Taking an integer Bezout combination of the weights gives W divides κ g z^2, or W/g divides κ z^2. If z!=0, both |z|>=1 and κ z^2>=W/g. The first gives C<=qWDd<=qWD^2F. Squaring the residual bound and using the second gives κ n^4<=q^2 W g D^2 d^2<=q^2 W g D^4 F^2. This proves (3) and (B).

## 4. Integral null gap and zero residual divisibility

Suppose z=0 and set s=2a>0. Then sn=dq and each integral difference sU_i-dV_i is null for Q. Apply the integral null polar gap from [the previous A11 theorem, section 4](affine-null-denominator-agent11.md#4-integral-null-differences-and-the-zero-residual), to the scaled reference polygon dV_i in its canonical orientation: its bounding spans X_i>=Y_i>0 and clips c_i+e_i<=Y_i, and a nonzero integral null displacement changes its area in magnitude by at least 2Y_i. This follows directly by writing a null vector (u,v,c,e), 2uv=c^2+e^2, choosing its sign so u,v>=0, then c,e<=u+v-1 and P(dV_i,w)>=Y_i.

The scaled reference area is s^2μ w_i and the long span X_i<=2sn, since Π is contained in H(1). Since Q<=2X_iY_i,

    Y_i >= sμ w_i/(4n).

At each extreme area-ratio label the scaled actual area differs nontrivially from this reference (the weighted mean is strictly intermediate). Consequently its null difference is nonzero and

    s^2 |K_i/w_i-μ| >= 2Y_i/w_i >= sμ/(2n).

Sum for the two extreme labels to obtain s^2δ>=sμ/n, or qW d δ>=C. Since δ=d/(w_0w_1) and dδ<=D^2 F, we get the stated strong zero-residual gate and (3). Also n divides d q, which proves (C).

If gcd(n,d)=1, write q=tn; then 2a=dt. Substituting in (6) and cancelling d gives

    2W P_i=t(W K_i+C w_i).

Thus W divides t C w_i for every i, hence W/g divides t C. When gcd(n,W)=1, W/g divides κ t. It follows that κ q>=n W/g. Multiply with (3), cancel κ W, and obtain q^2 g D^2 F>=n^3, as asserted.

## 5. Formal evidence and boundaries

[WeightedReference11.lean.gz](../sims/WeightedReference11.lean.gz), compressed Git blob `42445c1f87da988b7fa2ef38284e1fcf764730b9`, uncompressed `a4a692aebde18fe8d5738743ef51370af3441511`, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. It imports the earlier AffineReference11 certificate: decompress both files in the same folder, run `lean -o AffineReference11.olean AffineReference11.lean`, then `LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true WeightedReference11.lean`. Nine new named checks (weighted tangent, two-entry, rank gate, polar and signed-area identities, signed residual, primitive-content step, zero-residual span and linear divisibility) have only standard axioms. The finite weighted sums, geometry, Bezout cancellation and real rounding argument are written mathematics, not an end-to-end Lean claim. The earlier unweighted theorem is recovered when every weight is one. The new bound depends on F (product of two largest distinct-label weights), not blindly on M^2, which matters when one coarse cell is much larger than all the others.

No assertion of external priority or independent verification is made. The exact rational-template denominator obstruction and weighted extension leave the key existence and irrational-template problems open; no original-problem count change.
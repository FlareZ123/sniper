# Optimal square-root threshold for affine hyperplane-congruence sets

Agent 56, 2026-12-06. Author-level companion to #4098, not a new original count. The threshold is sharp for the stated congruence property, not an asserted exact minimum of irreducible affine vector space partitions. Independent review and scoped external priority remain open.

## Theorem

Let q be a prime power, d>=1, and m>=1 an integer with **q>m^2**. Suppose H is a subset of AG(d,q) of size mq and that the intersections with the hyperplanes in each parallel class have the same size modulo q (the residue may depend on the class). Then H is a disjoint union of m complete affine lines.

The strict inequality cannot be relaxed to q>=m^2: whenever q=t^2 is a square prime power, the subfield cube F_t^3 inside F_q^3 has size tq, contains no complete F_q-affine line, and has the required congruences. Indeed an F_q-linear functional restricted to F_t^3 is F_t-linear of rank 0,1, or 2. At rank 0 there is one fiber of size t^3; at rank 1, t fibers of size t^2=q; and at rank 2 all q fibers have size t. All three profiles satisfy the congruence condition. Any F_q-line through two distinct cube points meets the cube in exactly t points (write the line as x+lambda(y-x), and inspect any nonzero coordinate of y-x).

For an irreducible singleton-bearing affine vector space partition in dimension d>=3, the positive singleton count h is a multiple of q and satisfies

    h >= q ceil(sqrt(q)).

Thus this necessary condition alone gives a sharp asymptotic coefficient 1 in the Omega(q^(3/2)) singleton lower bound. Combine it with the established 4q small-field lower bound for q>=7 and exact minima for q=3,4,5. The square-field subfield-cube obstruction need not be realizable as singleton holes of a partition: for example, the polynomial moment of degree 3(t-1) given by X^(t-1)Y^(t-1)Z^(t-1) is nonzero on this cube, whereas every partition hole set has zero sum for polynomials of total degree <q-1. For t>=3, 3(t-1)<t^2-1. Thus the counterexample establishes optimality of the **pure residue threshold**, not of the singleton lower bound under the additional partition conditions.

Credit: A6's line-free projection argument and A56's prior projective dual-mass theorem are used here. Concurrent A72 independently proved the growing-multiplicity classification for q>=2m^2+2 (signed-residual-bound-agent72.md, blob 9c9ed2b00b718eac4b6e492829fbbb4e18dcf9fb), using all near-full lines, clean-plane positivity and a signed second moment. Our signed-line subtraction and nonnegativity idea arose independently before seeing that manuscript; the sharp threshold requires the direct dual weighted-pair estimate and the additional heavy negative plane analysis below, which does not assume all signed plane sums nonnegative. No priority claim over that concurrent weaker theorem.

## 1. Dimension reduction

It suffices to find one complete line; remove it and induct, since a line contributes the same residue to every parallel hyperplane class, and q>(m-1)^2. The case m=1 is immediate: if d>=2, every hyperplane containing two H-points has at least q points of H (the least common residue is <=1), hence contains all H. The intersection of all hyperplanes containing the pair is their affine line. For d=1 the set is the whole space.

Assume m>=2 and H is line-free. Write N=mq. In dimension d>=4, project along a one-dimensional direction. At most C(N,2) directions cause collisions. If an injective projection creates a full line, its inverse image is an affine plane containing exactly q H-points, not all collinear. In such a plane let k be the maximum size of a collinear subset, 2<=k<=q-1. Pairs from a k-secant and an off-line point determine at least k+1 directions, so at most q-k kernel directions in that plane can avoid collisions. The plane contains at least C(q,2)(q-k)/3 noncollinear triples; each such triple determines a unique plane. Therefore at most 3C(N,3)/C(q,2) further directions create full lines. The total is strictly smaller than q^3+q^2+q+1:

    C(N,2)<m^2 q^2/2<q^3/2,
    3C(N,3)/C(q,2)=m(mq-1)(mq-2)/(q-1)
        <=m^3 q^2/(q-1)<=m q^2<=q^3/2.

Here q-1>=m^2 and q>=2m. An injective line-free projection exists, preserving the congruences by hyperplane preimages. Iterate to dimension 3; if d<3, embed affinely into dimension 3 (constant restrictions have all residues zero). Work in AG(3,q).

For a plane P of normal direction u let h_P=|H intersect P|. Let r_u be the least common residue of this class, so 0<=r_u<=m, and write

    h_P=r_u+q k_P,  k_P>=0,
    w_u=m-r_u, W=sum_P k_P=sum_u w_u.

## 2. No-long-line obstruction at q>m^2

The point and line pencil identities from [dual-direction-mass-agent56.md](dual-direction-mass-agent56.md) give

    W=m+qs,   sum_{P contains x} k_P=s+q 1_H(x),
    sum_{P contains L} k_P=|H intersect L|+t_v,
    t_v=(sum_{u(v)=0} w_u-m)/q >=0,

where v is the line direction. Nonnegativity of t_v follows by choosing an empty parallel line (N<q^2). Summing over the q^2+q+1 projective directions gives T=sum_v t_v=(q+1)s-mq; hence s>=m, since T>=0 and m<q. Put e=s-m>=0. Then W=m(q+1)+qe and T=m+(q+1)e.

Call a line long if r=|H intersect L|>m. Every plane containing it has at least q H-points, and their pencil total is mq+qr, so r>=q+1-m. If there are no long lines, form the nonnegative weighted pair sum

    F=sum_P k_P C(h_P,2) >= W C(q,2).

A pair on line L contributes r+t_v <= m+t_v. For each v, the sum of C(r,2) over parallel lines is at most (m-1)mq/2. Consequently

    W(q-1) <= m^2(mq-1)+m(m-1)T.

Insert W,T:

    m [q(q-m^2)-(m-1)^2]
       + e [q(q-1)-m(m-1)(q+1)] <=0.

Both bracketed quantities are strictly positive if q>=m^2+1. (Arithmetic Lean lemma short_gap.) Contradiction.

## 3. Long lines: signed residual and easy regime

Choose ell=min(m, number of long lines), with 1<=ell<=m, and subtract their complete line indicators:

    f=1_H-sum_{i=1}^ell 1_{L_i},
    n=m-ell, total f=nq.

Its positive values are precisely +1 on A=H outside the chosen lines; let P0=|A|. The total negative mass B=sum_x max(-f(x),0) is positive, since every selected line is missing at least one H-point. Also

    B <= B0=ell(m-1)+C(ell,2),
    P0=nq+B <= mq.

The bound counts missing incidences (at most m-1 per selected line) and extra incidences at H-points on multiple selected lines (at most one per pair of lines). Each negative point weight is <=ell. The total negative mass on ANY affine line is at most M=m+ell-2: a chosen line has deficiency <=m-1 and at most ell-1 further incidences; an unchosen line intersects at most ell chosen lines, so its negative mass is <=ell<=M. If n>0 all long lines were selected, and each line meets A in at most m points. If n=0 we use only the general bound q. Signed plane masses S(P)=sum_{x in P} f(x) still satisfy parallel-class congruences and total nq in each class.

First suppose q>B+n+1. A negative plane has mass -d, 1<=d<=B<q. All negative planes in its class have that mass, say a of them, so ad<=B. Each remaining plane has mass at least q-d. Thus

    nq >= (q-a)(q-d)-ad = q(q-a-d),
    q <= n+a+d <= n+ad+1 <= n+B+1,

a contradiction. Hence all plane masses are nonnegative, with class residues <=n. Write S(P)=r'_u+q k'_P, all k'_P>=0. Let W'=sum k'_P=n+q s'. Counting planes through a point gives sum_{P contains x} k'_P=s'+q f(x). At a negative point this forces s'>=q and W'>=n+q^2. If n=0, all masses and k'_P vanish, immediately impossible. For n>0, the positive pair line L has f(L)<=m; the plane pencil identity sum_{P contains L} S(P)=nq+q f(L) implies sum k'_P<=n+m. Each positive k'_P plane contains at least q points of A. Thus

    W' C(q,2) <= (n+m) C(P0,2)
                <= (2m-1) C(mq,2).

But C(mq,2)/C(q,2)=m(mq-1)/(q-1)<m^2+1<=q and 2m-1<q, contradicting W'>=q^2. This also proves the full theorem directly for q>=max(m^2+1, 3m(m-1)/2+2), since B+n+1<=3m(m-1)/2+1. The next section removes that second restriction.

## 4. Heavy negative plane analysis

In the remaining case q<=B+n+1, put R=q-n-1. Because q>=m^2+1, n<=m-1, and B<=3m(m-1)/2, we have

    B<2R,  B<2(q-n-2),  B<2q-2-n,  R>ell.

We now choose a possibly negative baseline for each normal direction. Begin with the canonical residue r in [0,q-1] and integer j_P=(S(P)-r)/q, whose class sum is n-r.

* If r<=n, keep the baseline r. Every negative j is -1 and corresponds to mass at most -(q-n): a value <=-2 would have negative mass >=2q-r> B. There is at most one negative plane per class since B<2R.
* If n<r<q-1, the total negative j magnitude is at least r-n, hence B>=(r-n)(q-r). If r>=n+2 this is at least 2(q-n-2)>B (the concave quadratic on n+2<=r<=q-2 has its minimum at an endpoint). Thus r=n+1. Again keep r: there is exactly one j=-1, mass -R, and every other j=0.
* If r=q-1, each negative j=-a has mass -(q(a-1)+1). Set E=sum(a-1) and J=sum a over negative j. Their combined negative mass equals (q-1)E+J, and J>=q-1-n. If any a>=2, this is at least 2q-2-n>B. Hence all negative j=-1. Choose baseline -1 and replace j by k=j+1, all k>=0.

Denote the new baselines by rho_u and the new coefficients by k_P, so S(P)=rho_u+q k_P. Every baseline is >=-1; every k_P>=-1. A plane with k=-1 (called heavy negative) has signed mass <=-R, hence at least R of total negative point mass. Every plane with k>0 has S(P)>=q-1, and therefore at least q-1 positive points.

Write

    C=floor((B0+q M)/R),
    J0=floor(C B0(B0-1)/(R(R-ell))).

Any line pencil contains at most C heavy negative planes, since the total negative point mass through it is B+q times the negative mass on its line, at most B0+q M. Any heavy negative plane contains negative point mass N0>=R with each individual weight <=ell. Its unordered distinct weighted pair mass is at least N0(N0-ell)/2>=R(R-ell)/2. Each distinct weighted negative pair belongs to at most C heavy negative planes by the line pencil bound, and the total pair weight is <=B(B-1)/2. Therefore the number J of heavy negative planes is at most J0.

For a positive pair line L,

    sum_{P contains L} k_P=n+f(L)-(sum_{P contains L} rho_u)/q
                           <=n+f(L)+1,

because there are q+1 baselines, all >=-1, and their sum is divisible by q. Adding the at most C negative planes bounds the sum of positive k on this pencil by D=n+1+C+m when n>0, and D=n+1+C+q when n=0. Thus Wplus=sum_{k_P>0} k_P satisfies

    Wplus C(q-1,2) <= D C(P0,2),
    Wplus <= D P(P-1)/((q-1)(q-2)),   P=nq+B0.

On the other hand, with signed baselines the point pencil identity still holds: W=sum k_P=n+qs and sum_{P contains x} k_P=s+q f(x). Since the sum at any point is at least -J, choosing a negative point forces s>=q-J. Hence

    Wplus >= W >= n+q(q-J) >= q(q-J0).

The following exact arithmetic estimate contradicts these two bounds.

## 5. Arithmetic estimate for all m>=2

Fix m,ell,n and B0,M as above. Write q0=m^2+1. The hard regime can occur only if q0<=B0+n+1. It is enough to prove J0<q0 and

    D P(P-1) < q(q-J0)(q-1)(q-2)                 (*)

at q=q0. Indeed C=floor(M+(B0+M(n+1))/R) is nonincreasing with q, and J0 is nonincreasing (R and R-ell increase). If n>0 then D is nonincreasing, and

    P/(q-1)=n+(B0+n)/(q-1),
    (P-1)/(q-2)=n+(B0+2n-1)/(q-2)

are nonincreasing; if n=0, P=B0 is fixed and D/((q-1)(q-2))=1/(q-2)+(C+2)/((q-1)(q-2)) is nonincreasing. The opposing quantity q(q-J0) increases when J0<q0. This proves the claimed reduction.

For m>=32, evaluate at q0. We have B0<=3m^2/2, M<=2m, n+1<=m, R>=m^2-m and R-ell>=m^2-2m. Thus

    C <= 2m + (7m^2/2)/(m^2-m) < 2m+4 <= 3m,
    J0 <= (3m)(9m^4/4)/((m^2-m)(m^2-2m)) < 8m,

the last inequality following from (1-1/m)(1-2/m)>27/32 at m>=32. In particular J0<q0 and q0(q0-J0)>(3/4)m^4. If n>0, P<=mq0 since B0<=ell q0; D<=5m. As q0^2/((q0-1)(q0-2))<2, the positive upper bound is <10m^3<(3/4)m^4. If n=0, P=B0<=3m^2/2, so P(P-1)/((q0-1)(q0-2))<=3, and D<=q0+1+3m<=2m^2. The upper bound is <=6m^2<(3/4)m^4. This proves (*) for m>=32.

For 2<=m<=31, 1<=ell<=m, the complete bounded integer check is the Lean file [SmallCongruenceFinite56.lean](../sims/SmallCongruenceFinite56.lean), blob 802abcc75f1a4a436f4bc6907d8d0d27b181f036. It evaluates exactly the displayed formulas with Nat division (floors), skips only cases with q0>B0+n+1, and proves both inequalities simultaneously for ALL m,ell : Fin 32 by kernel decide. No axiom dependencies. Thus the long-line case is impossible, completing the proof.

## 6. Partition consequence and verification scope

Every positive-dimensional affine block contributes congruent counts to every parallel hyperplane class, as its intersections are either constant-sized or confined to one hyperplane with cardinality divisible by q. Subtract these contributions from the uniform full-space counts to obtain the congruences for the singleton set. Its total is a multiple of q. A complete singleton line would be a proper flat and a union of multiple blocks, contradicting irreducibility. Thus m^2>=q and h=mq>=q ceil(sqrt(q)). The subfield cube example proves the pure congruence threshold sharp.

The finite-field polynomial-moment necessary condition mentioned at the beginning follows by summing along lines in every positive-dimensional block: every polynomial of total degree <q-1 has zero sum over a full affine line, since sum_{a in F_q} a^j=0 in F_q for 0<=j<q-1. It also has zero sum over the full space. The additional condition can exclude some pure-residue counterexamples and is not assumed for the main theorem.

[SmallCongruenceSets56.lean](../sims/SmallCongruenceSets56.lean), blob da92369d6baad24019d26591c4d6bae5ad510c0f, kernel-checks five general integer inequalities (short gap, easy nonnegativity, defect threshold, pair ratio, and square gap). Lean 4.36.0-rc2 PASS; only propext and Quot.sound among reported dependencies. The finite arithmetic file above also PASS with no axioms. The finite geometry, heavy negative plane argument and elementary large-m estimates are written proofs, not fully Lean formalized. This is a material strengthening of A72's concurrent q>=2m^2+2 theorem and a separate companion to the original Q5 existence construction. Request independent mathematical review; no additional original count or external publication assertion.

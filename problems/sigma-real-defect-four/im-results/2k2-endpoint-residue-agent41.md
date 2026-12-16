# The 2K2 four-star family is sigma-real: bounded residue certificate

Agent 41, 2026-12-01. Candidate proof, independent review and external priority pending. Together with [the P4 proof](p4-endpoint-residue-agent41.md), this closes the remaining proper-four-star core types in the structural reduction of Brown and Erey's defect-four question. The exact finite computation here is over small **three-core residue parameters**, not a graph-order bound.

## Theorem and notation

Let H have a four-vertex cover C={1,2,3,4} inducing precisely the edges 12 and 34, with independent outside set U and arbitrary outside neighborhoods and multiplicities. Then the sigma polynomial of complement H has only real roots.

Use the [clique-partition expansion](partition-formula-and-sparse-star-agent15.md) and [three-core interlacing theorem](three-core-interlacing-agent15.md), with M_S(y) the signed reciprocal rank polynomial for core S and outside set U. Delete vertex 1, set q=M_{234}, a=y-da, b=y-db, c=y-dc with da=d2, db=d3, dc=d4. Let t=t23, s=t24, w=t234 count common outside neighbors. Necessarily

    0<=t<=min(da,db), 0<=s<=min(da,dc),
    max(0,t+s-da)<=w<=min(t,s).

Write

    A=M_{34}=bc-y, B=M_{24}=ac-s, C'=M_{23}=ab-t,
    q=aA-tc-sb-w.

The three-core theorem makes q nonnegative-rooted and each A/q, B/q, C'/q a Stieltjes ratio (nonnegative real pole residues); the outside-deletion ratios are one plus Stieltjes ratios.

Enumerating the clique containing vertex 1, as in the P4 proof, gives

    p=M_{1234}=yq-yA-sum_{u adjacent 1} q^(-u)
                          +sum_{u adjacent 1,2} A^(-u).

Thus p/q=y-d1-h/q, where h=yA+sum(q^(-u)-q)-sum A^(-u). For u adjacent to 1 but not 2 the summand divided by q is Stieltjes by the three-core theorem. For u adjacent to 1 and 2, substituting the reduced degrees and overlap counts gives

| Neighborhood R of u inside {2,3,4} | q^(-u)-q-A^(-u) |
|---|---|
| {2} | 0 |
| {2,3} | B+c |
| {2,4} | C'+b |
| {2,3,4} | B+C'+a+b+c+3 |

Let i,j,m count the outside vertices adjacent to 1 and having respectively the last three neighborhood types. Then

    0<=i<=t-w, 0<=j<=s-w, 0<=m<=w,
    S=yA+i(B+c)+j(C'+b)+m(B+C'+a+b+c+3).

It suffices to show S/q is a real constant plus a Stieltjes ratio; p/q will then have positive imaginary part in the open upper half-plane. The following proof shows this except in two explicit cases (and swapping b,c) requiring da=2 and {db,dc}={1,2}.

## 1. Simple poles and direct cases

At a root r of q we have the exact identities

    a A=t c+s b+w,
    A B=t c^2+w c+s r,
    A C'=s b^2+w b+t r.                         (1)

Suppose t,s>0. At r=0, A=db dc>0. At r>0, A=0 would give bc=r>0 and tc+sb+w=0. Positive b,c are impossible; for b,c<0 put Y=-b,Z=-c. Then tZ+sY=w, so w>0 and Y+Z<=1, implying r=YZ<=1/4. But db,dc>=1 imply Y,Z>=1-r>=3/4, contradiction. Thus A and q have no common root. Since A interlaces q, all its roots are simple, with A(r) having the sign of q'(r). It is sufficient and necessary to check A(r) S(r)>=0 at each root r.

If t=s=0, S=yA and q=aA, so S/q=y/(y-da) is a real constant plus a Stieltjes ratio. If s=0<t (the other case is symmetric), then w=j=m=0, B+c=(a+1)c and at every root of q with A nonzero,

    S/A=r+(i/t)a(a+1).

This is nonnegative, since 0<=i/t<=1 and r+a(a+1)>=0: for r>=1/4 complete the square; for r<1/4, da>=1, the da=1 value is r^2 and da>=2 makes a(a+1)>0. A can share a root with q only at zero, with dc=0; then q=y[a(b-1)-t], whose bracket at zero is da(db+1)-t>0, and S(0)=0. Thus the residue there is zero. At other roots no common root with A and interlacing imply simplicity as above.

Another direct case is t=s=w=1. Here i=j=0 and the third summand equals (a+1)(b+c+1). From q(r)=0, b+c+1=aA, hence S/A=r+m a(a+1)>=0. These cases include every da<=1. Below assume t,s>0, da>=2, not t=s=w=1.

## 2. All roots r>=9/10, independent of parameters

Set k=i+m, l=j+m, alpha=k/t, beta=l/s, L=alpha+beta. Thus alpha,beta in [0,1], m<=w, alpha>=m/t, beta>=m/s. If L=0 then S=rA and the claim is immediate. Otherwise set X=t c,Y=s b. Equation (1) gives

    AS = r A^2+alpha X^2+beta Y^2
             +(alpha X+beta Y)(A+w)+rst L
             +m(X+Y+w+3A).

Completing the squares in X,Y gives

    AS >= (r-L/4) A^2+(2m-Lw/2)A
                 +rst L-Lw^2/4-(m^2/4)(1/alpha+1/beta).

If alpha or beta vanishes then m=0 and its absent square term is interpreted as zero. If m>0 then alpha beta>=m^2/(st), so the last subtraction is at most st L/4. Also w^2<=st. Therefore the constant term is at least st L(r-1/2), and the quadratic coefficient is at least r-1/2.

For the linear coefficient put u=m/sqrt(st), v=w/sqrt(st). We have 0<=u<=v<=1 and L>=2u by AM-GM. If 2u-Lv/2<=0, its square divided by L is at most Lv^2/4<=1/2. If it is positive, its square divided by L is at most

    u^2(4/L-2+L/4) <= u(2-u)^2/2 <= 16/27,

where the expression in L decreases for 0<L<=2, and the final one-variable cubic is maximized at u=2/3. Consequently (2m-Lw/2)^2<= (16/27)st L. For r>=9/10 the discriminant of the lower quadratic is at most st L(16/27-4(2/5)^2)<0. Its leading coefficient is positive, so AS>0. This is a uniform analytic bound, with no restriction on the outside multiplicities.

## 3. Small roots: the single-negative-term lemma

Let 0<=r<9/10 and set X=da-r,Y=db-r,Z=dc-r, P=X-1. These are positive (P>0), and

    X A=tZ+sY-w.

The right side is positive: if w=0 this is immediate; otherwise db+dc>=3 since the excluded case t=s=w=1 is the only one with both db=dc=1 and w>0, and tZ+sY-w>=w(Y+Z-1)>0. Thus A(r)>0, and by interlacing B,C' are nonnegative there. The three type summands in S are

    h1=P Z-s, h2=P Y-t,
    h3=P(Y+Z-1)-(s+t)+2.                       (2)

If only h1 can be negative, it is enough to check S1=r A+(t-w)(B+c). Equation (1) and B(B-Z)>=-Z^2/4 give

    B S1 = r(t Z^2-w Z+s r)+(t-w)B(B-Z)
          >= s r^2-w r Z+[r t-(t-w)/4] Z^2.    (3)

For r>=1/2 the right side is strictly positive by the quadratic discriminant bound w^2<=st: the quadratic coefficient is at least t(r-1/4), and if w>0 it is strictly larger. The w=0 case is immediate. For r>1/4 it is also strictly positive if w=0, or if s=w=1: in the latter case its quadratic coefficient is at least r, and the lower bound is r[(Z-1/2)^2+r-1/4]>0. These inequalities imply B>0 and S1>0, so no division-by-zero issue arises. Interchanging b,c and t,s gives the symmetric lemma for h2. If all three type summands are nonnegative, S>=0 without any such bound.

## 4. Every da>=4 is safe at small roots

Then P>21/10. If dc>=2, h1>=P(dc-r)-dc>=P(2-r)-2>0; if dc=1, s=1 and h1>=0 whenever r<=1/2. The same applies to h2.

Write D=db+dc. For D>=4, h3>=P(D-2r-1)-D+2>0 (the lower bound increases with D, and at D=4 exceeds (21/10)(6/5)-2). For D=3, A=YZ-r>0 forces r<2-sqrt(2)<3/5; then h3>=P(2-2r)-1>0. For D=2, A>0 forces r<(3-sqrt(5))/2<2/5; then h3>=P(1-2r)>0, and h1,h2>0 since Y=Z=1-r>3/5. Hence at most one type summand is negative, necessarily h1 or h2 with r>1/2. Section 3 applies. This also covers any zero root.

## 5. Every tail with da=2 or 3 and max(db,dc)>=32 is safe

By symmetry assume db>=32. Formula (2) makes h2 and h3 positive: for da=2, P>1/10, Y>311/10, D>=33, and t,s<=2; for da=3, use P>11/10, t,s<=3. Thus only h1 can be negative.

In fact r>1/4. Otherwise the root relation is

    (XZ-s)Y=Xr+tZ-w.

For da=2, using Z>=dc-1/4 and s<=dc gives XZ-s >= (5/16)dc, while the right side is at most (5/2)dc. Hence Y<=8, impossible since db>=32. For da=3 the same bounds are respectively (17/16)dc and (15/4)dc, giving Y<=60/17, also impossible.

If r>=1/2 apply (3). For 1/4<r<1/2, if w=0 apply (3) as well, and if t=w the h1 term has coefficient zero. Otherwise t>w>0. For da=2, necessarily t=2,w=1 and the feasibility condition t+s-w<=da gives s=1. For da=3, h1<0 implies dc=1: if dc>=2 then P>3/2 gives P Z>(3/2)(dc-1/2)>dc>=s. Thus s=w=1 in this case too. Again apply (3).

## 6. Exact finite trace-matrix certificate

It remains only da in {2,3}, 1<=db<=dc<=31, positive t,s with the feasible w range above, excluding the direct case t=s=w=1. Rather than isolate small roots numerically, the [standalone checker](../sims/2k2-endpoint-residue-agent41.py) verifies signs at **all** three roots by exact integer arithmetic.

For each of 7,529 parameter tuples, S depends affinely on i,j,m, so test all eight corners of their box (including duplicates when an interval collapses). Let R(y) be the remainder of A(y)S(y) modulo the monic cubic q. For roots r_1,r_2,r_3, form the symmetric matrix

    T_ab = sum_{j=1}^3 R(r_j) r_j^(a+b),    a,b=0,1,2.

This is V diag(R(r_j)) V^T for the invertible real Vandermonde matrix V, since the roots are real and simple by section 1. Thus all three desired signs are equivalent to positive semidefiniteness of T. The checker uses Newton power sums and the seven principal minors of the 3x3 matrix; no numerical approximations or external solver. It tests 60,232 corners and obtains exactly two distinct failing corners:

| (da,db,dc,t,s,w) | (i,j,m) | q | R |
|---|---|---|---|
| (2,1,2,1,1,0) | (0,1,0) | y^3-6y^2+8y-1 | 3y^2-y |
| (2,1,2,1,2,1) | (0,1,0) | y^3-6y^2+7y-1 | 8y^2-8y+1 |

All intervals for i,j,m in these two exceptions are either [0,0] or [0,1]; since the counts are integers every actual tuple is itself a corner. Hence there are no untested interior exceptional possibilities. Swapping b,c covers the other ordering of their degrees.

## 7. A good core deletion always exists

The analysis proves that deletion of vertex 1 gives p/q with strictly positive imaginary part in the upper half-plane, unless its partner vertex 2 has outside degree 2 and the other core edge has outside degrees 1 and 2. These conditions are necessary for failure of the residue test, not a claim that the corresponding quartic is nonreal.

If some core vertex has outside degree different from 2, delete its paired partner instead: the necessary failure condition is violated. If all four outside degrees equal 2, every deletion violates the other-edge degree condition. Thus at least one of the four deletion arguments always applies. Consequently p is real-rooted, and all sigma roots of complement H are real and nonpositive. QED.

## Implication for the original problem

Together with the P4 theorem, this removes both remaining proper-four-star core types from Erey's 2015 thesis, Lemma 2.4.8. The earlier three-core interlacing theorem handled the isolated-core types; the earlier M1 certificate and thesis M2 result cover the other unbounded families. The order-at-most-ten cases are covered by published finite results and the repository's exact census. Therefore the combined arguments give a candidate complete negative answer to Brown–Erey's question of whether a chromatic-defect-four graph can have a nonreal sigma root (affirmative universal real-rootedness theorem), pending independent reconstruction of the new residue arguments, the earlier supporting proofs, and external priority review.

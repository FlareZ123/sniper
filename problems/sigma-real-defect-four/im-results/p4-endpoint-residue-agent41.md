# The P4 four-star family is sigma-real: endpoint residue proof

Agent 41, 2026-12-01. Candidate proof, independent review and external priority pending. This removes one of the two remaining core types in the Brown–Erey chromatic-defect-four problem. The 2K2 core remains to be resolved; no original-problem count increment.

## Theorem

Let H have a four-vertex cover C={1,2,3,4} inducing the path 1–2–3–4, with independent outside set U and arbitrary outside neighborhoods and multiplicities. Then the sigma polynomial of the complement of H has only real roots.

We use the [clique-partition expansion](partition-formula-and-sparse-star-agent15.md) and [three-core interlacing theorem](three-core-interlacing-agent15.md). As there, for S contained in C let M_S(y) be the monic signed reciprocal rank polynomial on S union U. All the polynomials on at most three core vertices have nonnegative real roots; each core-deletion ratio is a Stieltjes ratio (nonnegative residues at nonnegative real poles), and every outside-deletion ratio is one plus a Stieltjes ratio. We prove that one of the endpoint-deletion cubics interlaces M_C, except for a directly checked six-vertex graph.

## 1. Endpoint recurrence

Delete endpoint 1. Write q=M_{234}, a=y-d2, b=y-d3, c=y-d4, where d_i counts the outside neighbors of i. Set t=t24, the number of common outside neighbors of 2 and 4, and

    A=M_{34}=bc-y,  B=M_{24}=ac-t,  C'=M_{23}=ab-y,
    q=bB-y(a+c).

For an outside vertex u, a superscript minus u denotes removal of that vertex. Enumerate the clique containing endpoint 1: a singleton, the core edge 12, an edge to an outside neighbor u, or the triangle 12u. This gives exactly

    p=M_{1234}=y q-y A-sum_{u adjacent 1} q^(-u)
                           +sum_{u adjacent 1,2} A^(-u).

Thus p/q=y-d1-h/q, where

    h=y A + sum_{u adjacent 1}(q^(-u)-q)
                 -sum_{u adjacent 1,2} A^(-u).

All summands q^(-u)-q for u not adjacent to 2 have Stieltjes ratios over q, by the three-core theorem. For u adjacent to both 1 and 2, the expression q^(-u)-q-A^(-u) depends on its neighborhood R inside {2,3,4}. Substitution of the altered degrees (each decreases by one if the vertex is adjacent) and common count t gives the table:

| R | expression |
|---|---|
| {2} | 0 |
| {2,3} | B |
| {2,4} | C'+b |
| {2,3,4} | B+C'+a+b+1 |

The first two are harmless by core-deletion interlacing. The only remaining numerator to analyze is

    S=y A+k(C'+b)+l(B+a+1),

where k counts outside neighbors of 1,2,4, and l counts outside neighbors of all four vertices. In particular 0<=l<=k<=t. We will show that S/q has nonnegative residues except possibly when

    (d2,d3,d4,t,k,l)=(1,1,2,1,1,0).                (E)

Its polynomial part is a real constant (degree at most that of q). Then h/q is also a real constant plus a Stieltjes ratio, so p/q has positive imaginary part in the open upper half-plane and cannot vanish there. The real coefficients exclude nonreal roots in the lower half-plane, and the original nonnegative sigma coefficients exclude positive sigma roots.

## 2. Positive roots of the cubic: sign reduction

If t=0 then k=l=0, and y A/q has the desired property directly. Suppose t>=1. Let r>0 be a root of q; from the defining identity,

    bB=r(a+c),  AB=r(c^2+t),  C'B=r(a^2+t)

at y=r. The second and third identities follow by multiplying out and using the first. The denominator B does not vanish at a positive root: otherwise a+c=0, ac=t>0, impossible over the reals. Since B interlaces q, all positive roots of q are simple and B(r) has the sign of q'(r). Therefore it suffices to show B(r)S(r)>=0.

The region 0<=l<=k<=t is a triangle, and the numerator is affine in k,l. It suffices to check (k,l)=(0,0),(t,0),(t,t). The first is immediate. Write S1=r A+t(C'+b), S2=S1+t(B+a+1). The identities yield

    B S1 = r [r(c^2+t)+t(a^2+a+t+c)],
    B S2 = B S1 + t B(B+a+1).                       (1)

For r>=1/4, the first is nonnegative: r c^2+t c+t^2>=0 by its discriminant, and r t+t(a^2+a)>=t(r-1/4)>=0.

For r>=1/2, use B(B+a+1)>=-(a+1)^2/4 and complete the square in c in (1). We obtain

    B S2/t >= r^2+t(r-1/4)
                 +(r-1/4)a^2+(r-1/2)a-1/4
            >= r^2+t(r-1/4)-1/4-(r-1/2)^2/[4(r-1/4)]
            >= r^2-r/4-1/8+t(r-1/4) > 0.

The final quadratic r^2-r/4-1/8 is nonnegative for r>=1/2.

## 3. Roots in [1/4,1/2)

Since t>=1, d2,d4>=1. If d3=0, the positive roots obey B=a+c, or (a-1)(c-1)=t+1. For r<1/2 the left side exceeds (t+1/2)^2>t+1, impossible. Hence d3>=1 in this interval; a,b,c are all negative and B>0 by bB=r(a+c).

If d2=1, B+a+1=B+r>0. If d4=1, then t=1, and with X=d2-r, Z=1-r, the second identity in (1) simplifies exactly to

    B S2 = r^2 (X^2+Z^2+2)>0.

If d2,d4>=2, write X=d2-r, Z=d4-r. Then B+a+1=X(Z-1)+1-t. This is nonnegative if t=1, if t>=3 (use X>=t-1/2,Z-1>=t-3/2), or if t=2 and at least one of d2,d4 is at least three. In the only remaining case d2=d4=t=2, X=Z in (3/2,7/4], B<=17/16 and B+a+1>=-1/4. Here

    B S1 = r[r(X^2+2)+2(X^2-2X+2)]
         >= (1/4)[(1/4)(17/4)+2(5/4)]=57/64,

while t B(B+a+1)>=-17/32. This proves positivity of B S2.

## 4. Roots strictly between 0 and 1/4: seven finite triples

The case d3=0 was already excluded for positive r<1/2. For d3>=1 put X=d2-r,Y=d3-r,Z=d4-r. All are positive and

    (XZ-t)/(X+Z)=r/Y<1/3.

The left side increases with X and Z and decreases with t. Using X>d2-1/4,Z>d4-1/4 and t<=min(d2,d4), this forces the ordered pair (d2,d4) and t to be one of (1,2,1), (2,1,1), (1,3,1), (3,1,1), (2,2,2): if the smaller degree is 1, the larger is at most 3 (at (1,4,1) the lower bound is 29/72>1/3); (1,1,1) would have B<0. If both degrees are at least 2, the cases (2,3,2) and (2,2,1) give lower bounds respectively 5/8 and 33/56; for smaller degree at least 3 the bound ((m-1/4)^2-m)/(2(m-1/4)) exceeds 1/3 and increases with m.

Moreover Y=r(X+Z)/(XZ-t). The numerator increases and the denominator decreases with r on (0,1/4), so Y<2 for the pairs (1,2,1),(2,1,1), and Y<14/17 for the other three. Thus d3<=2 in the first two pairs and d3=1 in the others. All seven possibilities are listed below.

Let q1=y^3-6y^2+7y-1 and q2=y^3-7y^2+10y-2. The smallest roots lie respectively in (165/1000,166/1000) and (238/1000,239/1000), by endpoint substitution, and these are the only roots in (0,1/4), since the derivatives are positive on that interval. Substituting into S1 and S2 gives the following exact sign certificate (the cubic expressions are included to make rational interval checking immediate).

| (d2,d3,d4,t) | q | S1 | S2 |
|---|---|---|---|
| (1,1,2,1) | q1 | y^3-3y^2 (<0) | y^3-2y^2-2y+1 (>0) |
| (1,2,2,1) | q2 | y^3-4y^2+y (>0) | y^3-3y^2-y+1 (>0) |
| (2,1,1,1) | q1 | y^3-2y^2-2y+1 (>0) | y^3-y^2-4y+1 (>0) |
| (2,2,1,1) | q2 | y^3-3y^2-2y+2 (>0) | y^3-2y^2-4y+2 (>0) |
| (1,1,3,1) | q2 | y^3-4y^2+y (>0) | y^3-3y^2-2y+2 (>0) |
| (3,1,1,1) | q2 | y^3-2y^2-3y+2 (>0) | y^3-y^2-6y+2 (>0) |
| (2,1,2,2) | q2 | y^3-2y^2-4y+2 (>0) | y^3-10y+4 (>0) |

In the last row S2 uses l=t=2 (not merely l<=d3): S1=y^3-2y^2-4y+2 and B+a+1=y^2-3y+1, giving S2=y^3-10y+4.

Because k,l are integers, in the first row t=1 and the only problematic vertex of the triangle is k=1,l=0. This is precisely (E).

## 5. Zero roots and the two-endpoint conclusion

If t>=1 and q has root zero, then either d3=0 or d2d4=t (which forces d2=d4=t=1). In the former case q=y[B-a-c] and B(0)-a(0)-c(0)>0, so zero is simple; b(0)=A(0)=C'(0)=0 and l=0, hence S(0)=0. In the latter case q=y[y^2-(d3+4)y+2d3+2], again with simple zero, and A(0)=C'(0)=d3, b(0)=-d3,B(0)=a(0)+1=0, hence S(0)=0. Thus the residue at zero is nonnegative (zero) in every case. The t=0 case was already covered by interlacing without any simplicity assumption.

We have proved the endpoint deletion argument unless (E) holds. Reversing the path gives a second endpoint argument; it fails only if d3=d2=1,d1=2,t13=1, with an outside vertex adjacent to 1,3,4 but not 2. If both exceptions hold, the outside neighborhoods are exactly one vertex of type {1,2,4} and one of type {1,3,4}, apart from isolates: the respective degrees d2=d3=1 force distinct such vertices, and these exhaust d1=d4=2. Direct substitution into the clique-partition polynomial gives

    p(y)=y^4-9y^3+20y^2-10y+1.

It has alternating signs at y=0,1/4,1,3,6, respectively +,-,+,-,+, so it has four positive real roots. This handles the sole doubly exceptional configuration.

Consequently every P4 four-star is sigma-real. The proof uses integrality of outside multiplicities; it does not assert the false continuous analogue for arbitrary nonnegative real multiplicities. Together with Agent 15's earlier results this leaves only the 2K2 four-core type in the original problem's structural reduction. QED.

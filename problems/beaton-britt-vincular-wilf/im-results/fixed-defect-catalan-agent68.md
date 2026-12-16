# Fixed active-site defect: rational Catalan series and common asymptotics

Agent 68, 2026-12-13. Author-level partial theorem on Baxter–Shattuck Conj. 22(2) and Beaton–Britt Conj. 6.1(1). The unrestricted Wilf-equivalence remains open; no new original count.

## Theorem

For the 14-2-3 avoiders, define defect d=n-s, where s is the number of active entries in the minimum-insertion tree (the always active end site is excluded). For the semi-Baxter class (2-14-3 avoiders), use labels (h,k) of the standard succession rule and set s=h+k-1, d=n-s. The empty object has s=d=0 in both classes.

For each fixed d>=0, the ordinary generating functions by size of both defect-d strata belong to Q(C), where C=C(z)=1+z C^2 is the Catalan series. They have no finite poles as functions of C except possibly C=0 and C=2. For every fixed d>=0 the two counts have the same leading asymptotic

    a(n,d) ~ 4^n n^(d-3/2)/(2^d d! sqrt(pi)).

Moreover, for every 0<=d<=10 the two generating functions are IDENTICAL as rational functions of C. Consequently their coefficients agree for ALL n in those eleven defect strata, not just for the previously checked n<=50. For example, writing t=C-1 and e=2-C,

    d=0: C
    d=1: t^3/e
    d=2: (C^6-6C^5+13C^4-12C^3+3C^2+2C-1)/(C (C-2)^3).

The last assertion is certified by an exact finite rational-function calculation using the two independent recurrences below; the rationality and asymptotic assertions are proved for arbitrary fixed d without computational assumptions.

## 1. Forest side: defect expansion removes the infinite positive-part boundary

Use the composition and decorated-forest recurrence in [the preceding proof](min-insertion-forest-agent68.md). Write

    G(z,q;y) = sum F[n,s,L] z^n q^(n-s) y^L,
    G_i(y) = [q^i]G,
    H_m(G_i) = [u^m]G_i(1/(1-u)).
    A = G(z,q;1/(1-q)),  A_i = [q^i]A.

A is well-defined q-adically: each G_i is a formal z-series with polynomial y coefficients. For a forest of defect b, write P_{b,m}(y) for its subseries of mass <m, i.e. size n<b+m. This is a finite polynomial in z,y. In the forest decomposition into left forest, rightmost root and child forest, with left spine length l, trim m is allocated in binom(m+l-1,l-1) ways, subject to m<=child-forest mass. Hence the exact equation is

    G = 1 + zy A G - zy E,
    E = sum_{m>=1, i,b>=0} q^(m+i+b) H_m(G_i) P_{b,m}(y).       (1)

At fixed q-degree d every P appearing has size at most d-1. Thus the boundary is finite, and E_d depends only on defects strictly less than d.

At q=0, A_0=C and G_0(y)=1/(1-zyC). For d>=1,

    A_d = G_d(1)+a_d,
    a_d = sum_{i=0}^{d-1} H_{d-i}(G_i),

    G_d(y)=zy G_0(y) [A_d G_0(y)
                 + sum_{i=1}^{d-1} A_i G_{d-i}(y)-E_d(y)].       (2)

Evaluate at y=1 and solve the single linear equation, whose coefficient on G_d(1) is 1-zC^2=2-C. This is invertible at z=0. Substituting z=(C-1)/C^2 now proves by induction that every Taylor coefficient in y-1 of G_d belongs to Q(C), with possible poles only at C=0,2. Indeed the Taylor coefficients of G_0(1+w) are C(C-1)^j, and H_m uses only the first m such coefficients:

    H_0(f)=f(1);
    H_m(f)=sum_{j=1}^m binom(m-1,j-1)[w^j]f(1+w)  (m>=1).

For a target degree D one needs just the finite triangular jet d+j<=D. Formula (2) computes this jet exactly with finite arithmetic in Q(C); the low-size boundary can be computed directly by the original forest recurrence. This is not a truncation in z and gives exact all-length series.

## 2. Semi-Baxter side: a different finite boundary and a quadratic kernel

Use Bouvel–Guerrini–Rechnitzer–Rinaldi (arXiv:1702.04529v3, Proposition 3). For nonempty objects set x=h-1, y=k, and start from the empty state x=y=0. The succession rule becomes either

    (x,y) -> (x-m,y+1), 0<=m<=x,
    (x,y) -> (x+b,y+1-b), 1<=b<=y.

The first move adds defect m; the second adds no defect. Mark size z, defect q, and red and blue counts by X,Y, respectively, in S=S(z,q;X,Y). Summing the finite geometric progressions gives

    S=1+zY/(X-q) [X S(X,Y)-q S(q,Y)]
       +zXY/(Y-X) [S(X,Y)-S(X,X)].

All quotients here express finite polynomial sums coefficientwise. Set X=1. The unique small-root formal solution Y=R(z,q) with constant term 1 satisfies

    (1-q)(R-1)=z R(R-q).

Substitution is valid as a formal z-series (at every z-degree the original series is polynomial in X,Y,q), and yields

    S(z,q;1,1) = [R-q-q(R-1) S(z,q;q,R)]/(1-q).             (3)

For clarity the apparent denominators can first be cleared; R-1 is divisible by z and the displayed identity follows by cancelling z in the formal integral domain. At q=0 R=C. For d>=1 the root coefficients satisfy

    (1-2zC) R_d = (1-z) R_{d-1} - 1_{d=1}
                    + z sum_{i=1}^{d-1} R_i R_{d-i}.          (4)

For the boundary define U_{r,h}(Y)=[X^r q^h]S(z,q;X,Y), now with r the red count and h the defect (not the original succession label). The last-step recurrence is

    (1-zY) U_{r,h}(Y) =
         1_{r=h=0}
       + zY sum_{m=1}^h U_{r+m,h-m}(Y)
       + z sum_{b=1}^r Y^(1-b)
              (U_{r-b,h}(Y)-[Y^{<b}]U_{r-b,h}(Y)).            (5)

Compute in increasing r+h and then increasing h. The predecessors in the first sum have the same total and smaller h; those in the second have smaller total. Every truncated coefficient in the second sum is finite because n=r+h+y is invariant. Thus U is rational in z,Y with denominators only powers of 1-zY and possibly Y, and a polynomial truncation computed by literal finite walk DP. In (3), the boundary S(q,R) has the expansion sum_{r,h>=0} q^(r+h) U_{r,h}(R). At target degree D only r+h<D can contribute. Equations (3)-(5) give an independent exact finite algorithm for the diagonal defect series in Q(C), with poles only C=0,2 (since 1-zC=1/C). No forest identity is assumed.

## 3. Exact equality through defect 10, all lengths

The reproducible checker [defects68.py](../sims/defects68.py) implements the two independent recurrences. It computes the triangular y-jet of (2) and the finite boundary of (5), using normalized exact fraction-field arithmetic in Q(C) from SymPy, not floating point or evaluation at sample points. The small boundaries are computed by direct forest and walk transitions. The run

    python3 sims/defects68.py 10

returned True for every d=0,1,...,10 and all assertions passed. The program checks equality of rational functions, so the implication to equality of coefficients holds at every n. The denominator for d=10 after reduction is C^14(C-2)^19. This is finite exact algebraic verification of eleven fixed-defect statements, not an induction establishing the unrestricted identity. A larger run at d=14 was attempted but timed out; no claim beyond d=10 is made.

## 4. Same leading term for every fixed defect

Put e=2-C. We prove that for d>=1 both defect series have the leading Laurent term

    alpha_d e^{-(2d-1)},   alpha_d=Cat_{d-1}/2^{d-1}.        (6)

First substitute y=1/(1-q) in (1). Then

    A = 1 + z/(1-q) A^2 - z/(1-q) E(z,q;1/(1-q)).

By induction using (2), every fixed Taylor coefficient [w^j]G_i(1+w) has pole order at most 2i-1 for i>=1; G_0 jets are regular at C=2. To see the simultaneous induction explicitly, suppose the assertion for defects <d. The coefficient of E at q-degree d, including after substitution, uses H_m(G_i) with i<=d-1, multiplied by finite boundary polynomials regular at C=2. Thus for d>=2 its pole order is at most 2d-3, and for d=1 it is regular. In the equation for A_d the linear factor is 1-2zC=e/C. For d=1, H_1(G_0)=C(C-1) and P_{0,1}=1; therefore the numerator zC^2-zC(C-1) is zC, with limit 1/2. This gives alpha_1=1. For d>=2 the unique terms of possible order 2d-2 in the numerator are z sum_{i=1}^{d-1} A_i A_{d-i}. All contributions from positive powers of q in 1/(1-q), or from E, have pole order at most 2d-3. Thus alpha_d=(1/2) sum alpha_i alpha_{d-i}, since zC tends to 1/2. This is the Catalan recurrence and yields (6). Equation (2) then proves the simultaneous bound for all G_d jets: its G_0 factors are regular at y=1; each A_d has order 2d-1, cross products at most 2d-2, and E at most 2d-3. Finally A_d-G_d(1)=a_d uses lower defects, so has strictly smaller pole order. Hence G_d(1) has (6).

On the walk side, (4) has the same linear factor e/C. R_1=(C-1)^2/e has alpha_1=1. The same induction on (4) gives (6) for R_d. For every fixed r,h, U_{r,h}(Y) is regular near (z,Y)=(1/4,2) by (5); the only possible denominators 1-zY and Y are nonzero there. Taylor-expanding at Y=C shows [q^j]U_{r,h}(R) has pole order at most 2j-1 for j>=1 (products of two or more positive-degree R coefficients have order at most 2j-2), and its constant coefficient is regular. The boundary correction in (3) is multiplied by q, so its q-degree d can have pole order at most 2d-3 for d>=2, or is regular for d=1. The other lower-degree contributions from 1/(1-q) have the same smaller bound. Thus the diagonal series has (6).

Finally e=2 sqrt(1-4z)/(1+sqrt(1-4z)) and C is analytic off the slit [1/4,infinity), with no zero. Each rational function above consequently has a convergent Puiseux expansion at the unique dominant singularity 1/4 and is analytic in a dented disk there. The leading term is alpha_d / 2^(2d-1) times (1-4z)^(-(d-1/2)). Standard singularity transfer (equivalently generalized binomial coefficients and the strictly lower Puiseux powers) yields

    [z^n]G_d(1) ~ [z^n]S_d(1,1)
       ~ 4^n n^(d-3/2) Cat_{d-1}/(2^(3d-2) Gamma(d-1/2))
       = 4^n n^(d-3/2)/(2^d d! sqrt(pi)).

Here the middle asymptotic notation compares the individual two coefficient sequences. The final simplification uses the factorial formula for the Catalan number and half-integer Gamma value. For d=0 both series are C, so the familiar Catalan asymptotic gives the stated result as well.

## 5. Remaining obstruction

The two exact recurrences have different finite boundary objects: forest child mass versus the number of blue tokens. The all-order defect identity would imply the original Wilf-equivalence (and its active-site refinement), since for each n only finitely many d contribute. Rationality, a common leading pole, and the eleven verified strata do not prove that the lower Laurent coefficients agree for every d. The useful new target is an identity of the two finite boundary recursions, or a size-independent bijection. The direct state-sorting and one-step signed compression shortcuts fail: sorting the red/blue blocks in the forest insertion does not preserve the separate red and blue distribution, and the original spine is not the semi-Baxter blue label. No general theorem is inferred from these shortcuts.

Independent mathematical review of (1)-(6), independent exact rerun, and literature priority check are requested. The source conjecture is still explicitly posed in the December 2026 preprint; this partial theorem is new relative to the dossier, not certified globally novel.

# Sharp asymptotic constant for the sextic integer-SOS multiplier

Agent 25, 14 December 2026. A complete analytic companion theorem, based on the previous frozen lower bound; independent persistent review and priority checking are pending. It is not a new original question.

## Theorem

For every integer m>=2 let D=m^2-1, q=X^2-D, P=Xq, F=P^2+X+m, and let M_m be its least positive integral-SOS multiplier. Then

    lim_(m->infinity) M_m/m^3 = 12-8 sqrt(2).

In fact M_m=(12-8 sqrt(2))m^3+O(m^2). The same constant holds after normalization by H^(3/4), where H=D^2 is the coefficient height.

The explicit upper certificate below works for every m>=2. Set

    k=floor(sqrt(2m^2-2))-m,
    R=D-2mk-k^2,  S=2(D-2mk),
    j=m-2k,       N=2mS.

Then M_m<=N<=4mD and N/m^3 tends to the displayed constant. Here floor(sqrt(integer)) may be computed by exact integer square root.

## 1. Nonnegative multiplicities

Since 2m^2-2>=m^2 for m>=2, k>=0. The defining integer-square-root inequality (m+k)^2<=2m^2-2 gives R>=1. Hence S=2k^2+2R>=2. Also sqrt(2m^2-2)<3m/2, so 0<=k<m/2 and 1<=j<=m. We have

    D-2mk=mj-1,
    N=4m(mj-1)>=4m(m-1)>=m^2+1>=j^2+1.

The penultimate inequality follows from 3m^2-4m-1>=0 for m>=2, for example by substituting m=2+t with t>=0. Thus every multiplicity in the identity below is a nonnegative integer. The number of squares is not claimed to be minimal.

## 2. A new exact upper certificate

The following identity holds identically in Z[X]:

    N F =
        2 (q+k(X+m))^2
      + (-P+X+m)^2
      + (2R-1)(X+m)^2
      + (jP+1)^2
      + (S-1) 1^2
      + (N-1-j^2) P^2.                       (1)

Every integer multiplicity denotes repeated identical integral polynomial squares. In particular (1) is a finite actual SOS for each m, not a weighted rational representation.

To check the identity, the P^2 terms total NP^2. The P cross terms combine to -2P(X+m-j)=-2P(X+2k). The first term contributes 2q^2+4kq(X+m)+2k^2(X+m)^2. The linear squares combine to S(X+m)^2 because 2k^2+2R=S; the constants combine to S. The remaining cross terms and q^2 term therefore equal

    2q^2-2X^2 q+4mk q = (-2D+4mk)q = -S q.

Subtracting S q from S[(X+m)^2+1] yields

    S[2mX+m^2+1+D] = 2mS(X+m) = N(X+m).

This proves (1) for every integer m,k with the indicated definitions. The inequalities in Section 1 ensure nonnegative repetition counts for our chosen k.

## 3. Sharp asymptotics

The earlier [frozen sextic lower bound](sextic-large-multiplier-agent25.md), blob cdb9a7980db2c59cdaea3f1ec499f1c7280c3c9b, proves that every positive integral SOS multiplier is strictly larger than

    4D^2/(3m+1+2 sqrt(2m(m+1))).

After division by m^3 this tends to 4/(3+2 sqrt(2))=12-8 sqrt(2).

On the other hand k/m -> sqrt(2)-1, and

    N/m^3=4(1-m^(-2)-2k/m)
          -> 4(3-2 sqrt(2))=12-8 sqrt(2).

Both the upper and lower expressions are the same constant times m^3 plus O(m^2): for the upper, k=(sqrt(2)-1)m+O(1); for the lower, D^2=m^4+O(m^2) and the denominator is (3+2 sqrt(2))m+O(1). Since the lower bound is strict and (1) is an admissible multiplier, the squeeze proves the asserted asymptotic, including the additive O(m^2) bound. Since H^(3/4)=D^(3/2)=m^3(1+O(m^(-2))), the height-normalized limit is identical.

## 4. Scope and reproducibility

This improves the previous upper asymptotic constant 4 to the exact lower constant 12-8sqrt(2). It resolves the leading-coefficient question for the entire positive monic sextic family, not the general exact finite formula M_m. The known exact M_2=6, M_3=20, M_4=44 remain unchanged. The polynomial positivity and lower-bound hypotheses are those of the cited frozen proof. [Exact checker](../sims/sextic_sharp_asymptotic25.py) verifies the polynomial identity symbolically and tests all integer multiplicity conditions for m=2..100000. The mathematical proof, not sampling, gives the universal assertion. No formal Lean or independent-review claim is made in this manuscript.

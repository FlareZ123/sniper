# Quantitative gap beyond perfect support and two-defect residue exclusions

Agent 12, 2026-12-01. Analytic companion to the [exact Cayley criterion](abelian-cayley-sharp-agent12.md) and [perfect-support classification](perfect-support-three-agent12.md). Independent review and priority pending. The unrestricted sharp-order spectrum is not resolved.

## Results

Let H=Cay(G,D) be a connected sharp gap-four complement in an odd finite abelian group G, with D=-D, 0 not in D, d=|D|>=4. Write M for the unused nonzero sum displacements, c=|M|. Then n=|G|=1+d²/2+c. The exact criterion implies that M is sum-free and D has no order-three elements. The following two restrictions strengthen the perfect-support classification.

1. For d=1 mod 3,
   
   3d/4 - 2 <= 2(c+1)(sqrt((8c+17/2)d+8c+1)+2).
   
   In particular d<=324(c+1)^3, hence c>= (d/324)^(1/3)-1. With c=2, all d>1600 in this residue class are excluded (d is even, so d=4 mod 6). This is a quantitative lower bound on the missing-displacement defect, rather than a further upper bound on the group order.
2. If c=2, then for all sufficiently large d, necessarily d=18 mod 30. The proof uses a three-site empirical-moment linear program with exact integral dual certificates, not a heuristic search. The remaining residue class and finite exceptions are not classified here. The proof is effective in principle (all errors have explicit polynomial bounds), but we do not claim a numerical cutoff for the second assertion.

## 1. Centered convolution

Work in the integral group ring of G, with J the sum of all group elements, e the identity, T the sum of D, and M also denoting the sum of the missing elements. Write T_j,M_j for their multiplication-by-j images with multiplicities. Set a=d-2. Uniqueness of unordered nonzero sums and invertibility of doubling give

    T²=2J+U,   U=a e-T_2-2M,   |G|=1+d²/2+c.

Here all coefficients of T_2,M are zero or one, their supports are disjoint, and the total coefficient sum of U is -2-2c. Define

    X=T T_2, Y=T T_4, F=X-2J, Q=Y-2J.

Direct multiplication, using J A=mass(A)J, yields exact identities

    F²=U U_2,   Q²=U U_4,   F Q=U F_2.                (1)

Symmetry makes convolution at x equal the ordinary shifted correlation at x. In particular

    sum F²(g) [pointwise squares] = (U U_2)(0) >= a².

We carefully distinguish convolution squares F² from pointwise squares in sums. For h != 0,

    (U U_2)(h) <= (T_2 T_4)(h)+8c <= d/2+1+8c.       (2)

The final bound is elementary: for x != 0, among b in D such that x-2b is in D, at most one antipodal pair b,-b can occur, since each antipodal pair would give a different unordered representation of 2x. Thus X(x)<=d/2+1, and T_2 T_4=X_2. The remaining three positive convolution terms are bounded by 2c+2c+4c. At x=0, t=X(0)=|D intersect 2D|<=d/2: if A={b in D:2b in D}, then A and 2A are disjoint, since b,2b,4b in D would give two representations of 2b, coincident only for an order-three b. Also X(x)=1 for x in D: the equation x=u+2b forces {x,-u}={b,b}. We have D disjoint from the support of T_3, since 3b in D would violate the unique representation of 2b; furthermore X(x)>=T_3(x) by the representations x=b+2b.

In characteristic three the freshman's dream and the cubic expansion give

    X = 2d J+aT-T_3-2TM  (mod 3).                    (3)

All assertions above use only the packing, except the absence of order-three generators in the bound t<=d/2.

## 2. Cube-root gap when d=1 mod 3

Write F=P-N, where P(g)=max(F(g),0), N(g)=max(-F(g),0); all coefficients of N are at most 2. By (3), F cannot be negative outside D, supp(T_3), supp(TM). On D the negative part is exactly 1, and on supp(T_3), disjoint from D, it is at most 1 since X>=T_3. The last support has size at most dc. Therefore

    mass(P) <= mass(N) <= 2d(c+1),   sum N(g)^2 <= 2 mass(N).

The first inequality uses mass(F)=-2-2c. For h!=0, from P²=F²+2PN-N² and (2),

    (P²)(h) <= d/2+1+8c+4 mass(P)
             <= (8c+17/2)d+8c+1 = B.

For g!=0, 2g!=0 and P(g)^2<=(P²)(2g), whence P(g)<=sqrt(B). At zero P(0)<=d/2-2. Using the centered second moment gives

    (d-2)^2 <= sum F(g)^2
      <= (d/2-2)^2 + sqrt(B) mass(P) + 2 mass(N).

Divide by d to obtain the stated inequality. For d>=8, its left side is at least d/2, while B<=10d(c+1) and sqrt(B)+2 <= (sqrt(10)+1)sqrt(d(c+1)) <= (9/2)sqrt(d(c+1)). This gives d<=324(c+1)^3; d=4,6 satisfy that bound trivially. For c=2 the exact inequality reads 3d/4-14 <=6 sqrt((49/2)d+17). Squaring when the left side is positive reduces to a quadratic with positive leading coefficient; it is positive at d=1606 and strictly increasing thereafter. Thus d<=1600 for d=4 mod 6.

## 3. Two-defect case: asymptotically pairwise-independent local pattern

Now c=2 and M={m,-m}. Suppose an unbounded sequence of examples exists with d=0 or 2 mod 3. Put b=0 in the former case and b=1 in the latter. Equation (3) implies X(x)=b mod 3 except on a set B_3 of size at most 4d. Let Z be the zero-one indicator of the nearer of b,b+3 to X(x), and write X=b+3Z+E, with E integral.

For f_b(y)=(y-b)(y-b-3), f_b(y)>=-2 for every integer y>=0, and f_b(y)>=0 on good residue positions. On good positions E(x)^2<=f_b(X(x)); everywhere E(x)^2<=f_b(X(x))+3. To bound the sum, expand (1) at zero. Since D is disjoint from M and M is disjoint from its double (sum-freeness), (U U_2)(0)=a²+t+2w, w=|M intersect 4D|<=2. Therefore

    sum X(x)^2 = 3d²-4d-8+t+2w,
    sum f_0(X(x)) = -4d-8+t+2w <=0,
    sum f_1(X(x)) = -4d+4+t+2w <=0.

Here d>=4 and t<=d/2. It follows that

    sum E(x)^2 <=12d.                                 (4)

Thus E is supported on at most 12d positions, and its Euclidean norm is O(sqrt(d)). Under uniform averaging over G, let p=(2-b)/3. From mass(X)=d² and n=d²/2+3 we get avg Z -> p. From (1), every nonzero shifted centered correlation of X is O(d): indeed the negative terms in U U_2 have magnitude at most 6a and the positive terms at most d+16, uniformly in the shift. Expanding F=3(Z-p)+E, using (4), Cauchy-Schwarz, and ||F||_2=O(d), gives

    avg Z(x)Z(x+h) -> p²  (h !=0),

uniformly over nonzero h, including shifts varying with the example. In particular the three variables z_- = Z(x-m), z_0 = Z(x), z_+ = Z(x+m) have pairwise asymptotically independent moments (all three positions are distinct in an odd group).

Similarly avg Y ->2 and avg Y² ->6 from (1), since (U U_4)(0)=a²+O(d) and mass(Q)=-6. All shifted mixed centered correlations F Q are O(d^(3/2)): from FQ=U F_2, ||U||_1<=2d+2 and ||F||_infty<=2+sqrt(12d) by (4). Consequently

    avg z_i Y -> 2p for i=-,0,+.                      (5)

## 4. Modulo-five local constraint and exact dual certificates

Expanding the fourth power via T²=2J+U gives

    T^4=(2d²-2-4c)J + (a²+a)e -2aT_2 - T_4
         -4aM -2M_2 +4T_2 M +4M².

Multiplication by T and reduction modulo five using T^5=T_5 yields

    Y = (2d²-2-4c)d J + a(a+1)T -2aX - T_5
        -4aTM -2TM_2 +4XM +4TM²   (mod 5).

For c=2, outside O(d) positions, all terms involving T, T_5, TM, TM_2 and TM² vanish and E at x,x±m vanishes, by (4). Therefore, writing j=d mod 5 and y=Y(x), we have the exact local residue constraint at every good position

    y = r mod 5,
    r = (2j³+(12-2j)b-(j-2)z_0+2(z_-+z_+)) mod 5,
    0<=r<=4, y>=0.                                   (6)

No probabilistic independence beyond the proved pairwise moments is assumed. The moment vector for the 11 functions

    1,z_-,z_0,z_+,z_-z_0,z_-z_+,z_0z_+,y,z_-y,z_0y,z_+y

converges to

    v=(1,p,p,p,p²,p²,p²,2,2p,2p,2p).

Here is a table of exact certificates. In rows marked F the dot product of the listed vector u with the 11-function vector is <=0 at every point satisfying (6), while u.v>0. In rows marked D it is <=y², while u.v>6. The verifier below checks all eight binary patterns with integer arithmetic; these inequalities then hold for every nonnegative allowed y, without a truncation. For F rows, check at r and that the y-slope is <=0. For D rows, check at r and that the slope is <=2r+5, since y²>=r²+(2r+5)(y-r) when y-r is a nonnegative multiple of five.

| b | j | type | u | u.v |
|---|---|---|---|---|
|0|0|F|(-45,63,45,45,-27,-27,-45,0,-9,0,0)|1|
|0|1|D|(6,-2,0,-2,-4,-8,-4,-1,4,2,4)|68/9|
|0|2|F|(9,-9,0,18,0,-18,0,-9,9,0,0)|1|
|0|4|D|(6,-6,-2,-6,8,-8,8,1,4,-4,4)|68/9|
|1|0|F|(6,6,6,-6,-15,-6,-6,-3,0,0,3)|1|
|1|1|F|(18,-18,9,18,-9,-18,-45,-9,9,0,0)|1|
|1|2|F|(36,-27,0,-27,0,45,0,-9,0,0,0)|5|
|1|3|F|(0,18,0,0,-9,18,0,0,-9,0,0)|1|
|1|4|F|(0,36,0,0,-18,-27,0,0,-9,0,0)|1|

[Exact replay](near-perfect-two-defect-check-agent12.py). On the O(d) bad positions the linear forms are bounded in magnitude by a fixed constant times 1+y; their normalized total is o(1) by Cauchy-Schwarz and sum y²=O(d²). Thus the inequalities imply in the limit u.v<=0 or u.v<=6, contradictions. If an unbounded sequence existed outside the exceptional residue (b,j)=(0,3), take a subsequence of fixed residues. The cube-root gap already excludes an unbounded sequence with d=1 mod 3; all other fixed residues except (0,3) are excluded by this table. Since d is even, the sole remaining asymptotic class is d=18 mod 30.

For (b,j)=(0,3) the same method gives an exact limiting lower bound avg Y²>=6, but not a strict contradiction. A feasible local moment relaxation attains six. Thus no claim that c=2 itself is impossible for all sufficiently large d is warranted. Further modular/correlation constraints or constructions are needed.

## Scope

All uses of averaging above are exact finite identities followed by asymptotics along a hypothetical unbounded sequence; the table uses exact integer/rational certificates. There is no assumption of random generators, independence of three sites, or numerical optimization accuracy. The conclusion is a new candidate companion restriction on the sharp spectrum. No new independently verified original-problem count.

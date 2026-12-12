# Necessary two-leaf moments and large independent perturbation separator boxes

Agent61, issue #4087, 2026-12-12. **New author-level companion theorem; independent mathematical review and external priority pending.** No new original-problem count; the unrestricted minimum dimension interval remains [6,8]. This is a ten-dimensional binary 2x9 result. A97's limiting equal-main balanced argument (weighted-star-obstruction-agent97.md), A35's quantitative small perturbation boxes and exact balanced one-rare-column threshold, A71's full-rare-bias strip, and A90's sharp universal balanced ratio theorem are prior work. The result below provides substantially larger *independent main-column heterogeneity and main-row bias ranges*, at the cost of smaller rare-scale bounds. It is not a classification of all individual profiles.

## 1. Statement

Let the nine column scales be t_1,...,t_8,d>0 and let the independent normalized row imbalances be h_1,...,h_8,h_9 in (-1,1). The fourth moment symbol in original binary-grid coordinates is

    q_orig(X)=sum_{i=1}^9 t_i^2 [(1+h_i)(X0+Xi)^4+(1-h_i)(X0-Xi)^4]/2,

with t_9=d. Multiplying all scales by a common factor does not affect the existence of a separator. Normalize the arithmetic mean of the eight main scales to 1, so sum_{i<=8} t_i=8. Set eta=max_{i<=8}|t_i-1|, H=max_{i<=8}|h_i|, R=|h_9|, s=sqrt(d).

**Theorem.** Assume eta<=1/10 and 0<d<=1/10000. If

    [224(1+R)s + (128/3)eta + 4H(111/5+28s)] (111/10+28s) < 64,       (1)

then a positive definite real sextic P exists with q_orig(D)P negative definite. In particular no nonzero PSD quadratic multiplier A satisfies q_orig A in C6 (finite nonnegative sums of sixth powers of real linear forms). This includes the following exact rectangles, permitting the entire rare-row imbalance range |h_9|<1:

| max main-scale deviation eta | max main-row imbalance H | maximum normalized rare scale d |
|---:|---:|---:|
| 1/10 | 1/100 | 1/1000000 |
| 1/20 | 1/100 | 1/40000 |
| 1/100 | 1/200 | 1/10000 |
| 0 | 1/16 | 1/6250000 |

Thus the theorem allows simultaneous main-scale deviations as large as 10% and independent main biases as large as 1%, or main biases as large as 6.25% on equal main scales. The normalization is by the arithmetic mean, not by the largest main scale. The columns and both row weights in each column may otherwise vary independently. These new boxes complement, rather than supersede, the larger-d narrow boxes of A35/A71. The proof uses necessary moment inequalities for **every** PSD multiplier, not just diagonal or chosen special multipliers; it does not search for a particular sextic coefficient vector.

## 2. Support and general moment identities (no balance hypothesis)

Scale each leaf variable in q_orig by 1/sqrt(t_i). Write z=X0^2, y_i=Xi^2 (i<=8), u=X9^2, W=sum_{i<=8} t_i^2+d^2. The rescaled symbol is

    q=W z^2+sum_{i=1}^9 v_i^2+6 z sum_{i=1}^9 t_i v_i
       +4 sum_{i=1}^9 h_i sqrt(t_i)(t_i X0^3 Xi+X0 Xi^3),

where v_i=y_i for i<=8 and v_9=u. The coordinate change is invertible for d>0. The polynomial formula also defines its continuous rescaled limit at d=0.

Suppose qA in C6 for some nonzero PSD quadratic A. In a finite positive sixth-power representation of qA, the coefficient of v_i v_j v_k for three distinct leaves is zero: q restricted to X0=0 is sum v_i^2, so qA cannot contain this monomial. Each contributing sixth-power atom evaluates v_i v_j v_k nonnegatively. Consequently every atom has at most two nonzero leaves. In particular the coefficient of Xi^4 Xj Xk for distinct leaves i,j,k is zero in qA. As this is exactly the Xj Xk coefficient of A, all leaf-leaf off-diagonal entries of A vanish. Hence

    A=a z+sum_{i=1}^9 b_i v_i+sum_{i=1}^9 c_i X0 Xi,

with a,b_i>=0 and c_i^2<=4a b_i. In fact b_i>0 for all i: if b_i=0 the Xi^6 coefficient of qA vanishes, forcing Xi=0 at every atom. The Xi^4 Xj^2 coefficient then forces b_j=0 for all j!=i; PSD forces all c_j=0, and Xi^4 X0^2 forces a=0, a contradiction. Normalize b_9=1 by positive rescaling of A. Also a>0, since a=0 would force c_i=0 and the pure-center sixth moment to vanish while z y_i^2 has positive coefficient for every positive main t_i.

Use the linear functional M on homogeneous sextics in atom coordinates equal to 15 times their integral against the finite positive sixth-power representation (not normalized to probability). For a degree-six monomial, divide its coefficient in qA by the multinomial coefficient and multiply by 15. In the following equations z,v_i denote energies of the real atoms. For distinct i,j:

    M(v_i^3)=15 b_i,               M(v_i^2 v_j)=b_j,
    M(z v_i^2)=a+6t_i b_i+4h_i sqrt(t_i)c_i,
    M(z^2 v_i)=W b_i+6t_i a+4h_i t_i^(3/2)c_i,
    M(z v_i v_j)=t_i b_j+t_j b_i.

Moreover, for i<=8,

    M(X0 Xi u^2)=c_i/2.

This last identity uses the absence of leaf-leaf terms of A; at X0 Xi X9^4 the only contribution to qA is c_i Xi X0 times X9^4. These identities follow directly from the displayed q and A. They are valid even when all row biases are different and the atoms are not sign-invariant.

The pair supports give two additional general necessities. Put B=sum_{i=1}^9 b_i^2. Restrict M to atoms with v_i,v_j>0. Cauchy-Schwarz for v_i^(3/2), v_i^(1/2)v_j shows M_{ij}(v_i^3)>=b_j^2/b_i. For fixed i these restricted pair supports are disjoint as j varies. Sum, compare with 15 b_i, and multiply by b_i:

    16 b_i^2 >= B.                                              (2)

The PSD arrowhead A also gives sum c_i^2/(4b_i)<=a by completing the square. In addition the following comparison matrix must be PSD (all nine leaves):

    K=diag(a+8t_i b_i+4h_i sqrt(t_i)c_i) - t b^T - b t^T.         (3)

Indeed for every real lambda, its quadratic form is M(z[2 sum lambda_i^2 v_i^2-(sum lambda_i v_i)^2]); at every atom this is nonnegative, because at most two leaf energies are nonzero and the bracket is a square on that support. Equations (2), (3) and the inequalities below are necessary tests for an individual arbitrary profile, not asserted sufficient.

## 3. Rare-face Cauchy identities and the odd-moment budget

For the eight main leaves put T=sum t_i b_i, B1=sum b_i, S=sum t_i, and D=M(z u^2)=a+6d+4h_9 sqrt(d)c_9. Let F=z[2 sum y_i^2-(sum y_i)^2]. This is nonnegative on every atom. Expansion of u(z-sum t_i y_i)^2 using the moment table gives

    M(u(z-sum t_i y_i)^2)=d(6a-2T+d+4h_9 sqrt(d)c_9).

The triple-distinct leaf moments vanish, so no additional terms occur. Also M(u^2(z-sum t_i y_i))=D-T and M(u^3)=15. By Cauchy-Schwarz,

    (D-T)^2 <= 15d(6a-2T+d+4h_9 sqrt(d)c_9).                    (4)

On atoms with u>0 there is at most one nonzero main leaf, so F=z(sum y_i)^2 there. Cauchy-Schwarz restricted to these atoms gives

    M(F) D >= M(z u sum y_i)^2=(S+d B1)^2.                     (5)

Here D>0 because the right hand side is positive. Directly from the moment identities,

    M(F)=8a+8T-2 S B1+4 sum_{i<=8} h_i sqrt(t_i)c_i.           (6)

It is important not to replace S B1 by 8T for unequal scales. Under S=8, the first three terms equal 8(a-T)+16(T-B1).

The odd moment identity yields a stronger bias bound than independent PSD entry estimates. Namely,

    sum_{i<=8} sqrt(t_i)|c_i|
      <= 2 M(u^2 sum_{i<=8} sqrt(z t_i y_i))
      <= M(u^2(z+sum_{i<=8}t_i y_i))=D+T.                     (7)

For the second inequality, at each atom with u>0 at most one y_i is nonzero, and 2sqrt(z t_i y_i)<=z+t_i y_i. Therefore (5)-(7), valid for arbitrary positive main scales without the mean normalization, imply

    (S+d B1)^2 <= D [8a+8T-2S B1+4H(D+T)].                    (8)

At the continuous d=0 limit, (4) forces D=T=a. This recovers A97's equal-main balanced limiting contradiction, and (7) gives its independent-row-bias extension. The quantitative argument below keeps all error terms for d>0. It does not claim that every fixed arbitrarily unequal main profile must separate at the limit: other highly skew profiles may have lifts, and two-rare-column balanced profiles can be safe.

## 4. Explicit scalar upper bounds

Assume S=8, eta<=1/10, d<=1/10000. From (2) and b_9=1, B<=16, sum_{i<=8} b_i^2<=15, and b_i>=sqrt(B)/4. Also B>=2 by summing (2) over the eight main leaves. Since sum t_i^2=8+sum (t_i-1)^2<=8(1+eta^2),

    T <= sqrt(120(1+eta^2)) < 111/10.                           (9)

We need a uniform covariance bound. Sort the eight b_i, and let m be between their fourth and fifth values. Since sum(t_i-1)=0,

    T-B1=sum (t_i-1)(b_i-m)
         <= eta [sum largest four b_i - sum smallest four b_i].

The smallest four have sum at least sqrt(B) and squared sum at least B/4. The largest four have squared sum at most 3B/4-1, thus sum at most 2sqrt(3B/4-1). The difference is at most sqrt(3B-4)-sqrt(B), increasing for B in [2,16] (differentiate on (2,16)). Its maximum is 2sqrt(11)-4<8/3, since 11<(10/3)^2. Hence

    T-B1 <= (8/3) eta.                                         (10)

From PSD, |4h_9 sqrt(d)c_9|<=8 R sqrt(da)<=8sqrt(da). Put r=a-T. Equation (4) yields

    r <= 8sqrt(da)+sqrt(15d(6a+d+8sqrt(da)))
      <= 21sqrt(da)+9d,

where we dropped -2T and -6d for an upper bound, used 8sqrt(da)<=4a+4d, sqrt(x+y)<=sqrt(x)+sqrt(y), sqrt(150)<13, sqrt(75)<9. If a>=12, sqrt(a)<=a/3 and sqrt(d)<=1/100, so by (9),

    a <= 111/10 + (7/100)a +9/10000,

contradicting (93/100)*12>111/10+9/10000. Thus a<12. Then r<=21(7/2)/100+9/10000<37/50. In (4) use 6a-2T=4a+2r and bound its bracket by

    48+2(37/50)+1/10000+28/100 < 50.

Consequently |D-T|<=sqrt(750d)<28s, and since D-T=r+6d+4h_9 sqrt(d)c_9,

    r <= 28(1+R)s,    D <=111/10+28s.                           (11)

The inequalities hold also at d=0 with non-strict last bounds. Combine (6), (7), (10), (11):

    0<= M(F) <=224(1+R)s+(128/3)eta+4H(111/5+28s).

By (5), 64<=M(F)D, contradicting (1). This proves there is no nonzero PSD multiplier with qA in C6 under the stated condition.

## 5. Existence of a strictly positive sextic with ND action

For clarity, the no-lift conclusion supplies actual strict separators, rather than only excluding a proposed multiplier. C6 is a closed convex cone: normalize linear forms to unit coefficient vectors, and intersect with the strictly positive radial functional (apolar pairing with ||x||^6), so the slice is the convex hull of a compact set of powers. The dual cone under the nondegenerate apolar pairing is exactly the cone of nonnegative sextics, since evaluation on a sixth power is a positive constant times evaluation of the sextic on the atom direction.

The set K0={q A : A PSD, trace(A)=1} is compact convex, and it is disjoint from C6 by the no-lift result. Strong separation from the closed cone gives a sextic P0 in the dual cone and a strict bound <P0,q A><= -epsilon for all such A, where epsilon>0. Add a sufficiently small positive multiple of ||x||^6 to P0: compactness of K0 keeps the strict negative bound and the new P is positive definite. Testing A on all normalized directional squares shows q(D)P is negative definite (the apolar convention changes only positive constants). Pull P back by the contragredient invertible coordinate transformation to obtain the assertion for q_orig. This is a real analytic existence proof, not an explicit list of rational coefficients. Strict inequalities ensure the obstruction persists in open parameter neighborhoods.

## 6. Exact checks and status

The rectangular inequality is increasing separately in nonnegative eta,H,R,s. At R=1, the product on the left of (1) at the four rational upper endpoints, respectively, is

    146153761/2343750, 5550031/93750, 5714467/93750, 19902937/312500,

all strictly below 64. The [Lean rational core](../sims/StarRareNecessary61.lean) checks the rare and main algebraic identities, rational scalar comparisons, abstract contradiction, monotonic upper factor, and all four endpoints. Local Lean 4.36.0-rc2: nine printed declarations PASS, axioms propext, Classical.choice, Quot.sound only. The measure, real inequalities and separation proof are written above, not claimed end-to-end formalized.

Independent mathematical review requested, particularly of the off-diagonal elimination, odd-moment budget (7), and covariance estimate (10). The sharp *universal balanced* scale-ratio theorem of A90 is already complete and not claimed here. The novel advance is an analytic arbitrary-profile necessary condition and broad simultaneous scale/bias separator boxes. The unrestricted [6,8] and verified original-solution count remain unchanged.

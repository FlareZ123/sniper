# Appell recurrence and a linear heterogeneous free-coordinate range (Agent 32)

Author-level strengthening of [rotated ordinary hyperbolicity](rotated-cone-free-range-agent32.md). It replaces the loss q sqrt(C_8) by sqrt(q C_8), proves a uniform **linear** free-coordinate range, and does not assume the squared-variable hyperbolicity conjecture.

## 1. Statement

Clip capacities at the positive integral slice level k. Let a_i<k (i=1,...,r) be all active capacities, C=sum a_i<=k, and let f=q+1 be the number of free capacities equal to k. Put Q=q+1, K=k-C/2, C_8=sum min(a_i,8). For q>=2, the following entirely rational sufficient conditions imply that h* is constant or has only simple negative zeros:

    16 K > 49 Q,
    64 (K-Q/2)^2 > 27 q (Q+3 C_8).                    (T)

In particular, for **every k>=32 and q<=k/8**, the conclusion holds for arbitrary heterogeneous active capacities and multiplicities with C<=k. The q=0,1 cases are already established. This result is independent of the finite-degree squared-variable certificates, which give a broader region for each proved small degree. For large k it improves the preceding square-root free-coordinate range to a fixed positive fraction of k.

## 2. A dimension-uniform Appell root bound

Use the monic centered-difference polynomial P_q(z,w,u) of [the original cone manuscript](squared-hyperbolicity-agent32.md), Section 1. For fixed real w,u_i, write

    h_i²=w²-u_i²,
    M=max(|w|,max_i |u_i|),
    V=Q w²+sum_i u_i².

We prove the bound

    max{|z|: P_q(z,w,u)=0}
      <= max(3 q M/pi, sqrt(27 q V)/8).                (1)

This holds for all real w,u and arbitrary r, including when some h_i² are negative. It improves the earlier second-moment envelope when many small coordinates contribute to V. If M=0 then P_q=z^q and the statement is immediate.

The exact generating symbol (with D=r+Q) is

    P_q=q! [t^q] exp(zt) G(t),
    G(t)= [((wt/2)/sinh(wt/2))^D]
           product_i [sinh(h_i t/2)/(h_i t/2)].

This follows from the centered progression coefficient identity and the normalized centered-difference operators, as in the original cone manuscript. It is an identity of Taylor coefficients; the square-root signs of h_i do not matter. Let log G(t)=sum_(j>=1) b_j t^(2j), defined formally at t=0. Euler's sine product gives

    b_j=(-1)^(j-1) zeta(2j)/(j (4 pi²)^j)
              [sum_i (w²-u_i²)^j - D w^(2j)].

In fact the bracket equals -Q w^(2j)+sum_i[(w²-u_i²)^j-w^(2j)]. Both w²-u_i² and w² belong to [-M²,M²], so the mean value theorem gives absolute difference <=j u_i² M^(2j-2). Using zeta(2j)<=zeta(2)=pi²/6,

    |2j b_j| <= (j V/12) (M/(2 pi))^(2j-2).           (2)

The crucial cancellation in the bracket avoids a factor r multiplying the baseline w^(2j). No restriction on r or the real step sizes is used.

For this fixed G, introduce its auxiliary Appell sequence A_n(z)=n![t^n] exp(zt)G(t) for 0<=n<=q. Thus A_q=P_q and A_0=1. Differentiating the generating function yields the exact recurrence

    z A_n=A_(n+1)-sum_(1<=j,2j<=n+1)
                  2j b_j (n)_(2j-1) A_(n+1-2j).

At a root z of A_q, scale A_n by B^n with B>0 and choose an index n in 0,...,q-1 at which |A_n(z)/B^n| is maximal. The maximum is nonzero since A_0=1. The recurrence and triangle inequality (A_q=0 at the top row) imply

    |z| <= B + sum_j |2j b_j| (n)_(2j-1) B^(1-2j)
         <= B + q V/(12 B) sum_(j>=1) j (qM/(2 pi B))^(2j-2).

Choose B=max(3qM/(2pi),sqrt(27 q V)/16). Then qM/(2pi B)<=1/3 and the geometric derivative sum is at most (1-1/9)^(-2)=81/64. Thus

    |z| <= B + 27 q V/(256 B) <= 2 B,

which is exactly (1). This is a self-contained scaled recurrence (equivalently Hessenberg row-sum) bound, not an asymptotic approximation. No hyperbolicity is needed for (1) itself; ordinary hyperbolicity will be used to apply it to a rotated complex zero.

## 3. Rotation and transfer ellipse

Recall from the previous [rotated cone result](rotated-cone-free-range-agent32.md) that for a residual Ehrhart root m, with t=-m, R=|t|>0, c=Re(t)/R and omega=conj(t)/R, the real coordinates of the rotated complex zero are

    Re(omega z)=Q c/2-K R,   w'=c,
    u_i'=Re(omega u_i),     u_i(m)^2=1-(1+a_i m)^2,

and they obey

    |Q c/2-KR| <= lambda(w',u'),
    (u_i')² <= min(1,a_i R(1+c)).                      (3)

Here lambda is the largest real z-root of P_q with the indicated real parameters. The first inequality is Gårding's ordinary hyperbolicity-cone exclusion; it follows because any complex zero has its real span disjoint from the open hyperbolicity cone. The second follows by writing (omega u_i)^2=a_i R(2 omega-a_i R) and using the exact squared difference 4(c a_i R-1)^2, as proved in the earlier manuscript. In particular M<=1 for these real rotated coordinates.

Combining (1) and (3), writing A=sqrt(27)/8, yields

    K <= Qc/(2R) + max(3q M/(pi R), A sqrt(q V/R²)),
    V=Q c²+sum_i (u_i')².                              (4)

We show that (T) forces all nonreal residual roots into the deficit-one weighted Euler ellipse

    (alpha-1/2)^2+2 beta²<1/2,    m=-alpha+i beta.

Put s=sqrt(2). If this ellipse fails, the exact factorization of its difference from 1/2 gives

    R(s-c)>=1/2, hence 1/R<=2(s-c).

Also, as in the preceding rotated proof,

    sum_i (u_i')²/R² <= sum_i min(1/R²,a_i(1+c)/R)
      <= (s+1)^2 C_8/2 < 3 C_8.                         (5)

Indeed 1/R²<=4(s+1)^2, and 2(1+c)(s-c)<=(s+1)^2/2; taking their per-coordinate minimum gives the cap at eight. The strict rational comparison follows, for example, from s<36/25.

Consider the two terms in the maximum of (4).

* If the first term dominates, then K<=(Qc/2+3q/pi)/R. Its parenthesized coefficient must be positive. Using 1/R<=2(s-c), pi>3, and completing a square,

      K <= (Qc+6q/pi)(s-c)
         < (Qc+2q)(s-c)
         <= Q(s+2q/Q)^2/4
         < 49 Q/16.

  This contradicts the first condition of (T), since q<=Q and s<3/2.

* If the second term dominates and c>=0, then c/(2R)<=c(s-c)<=s²/4=1/2, and c²/R²<=1. By (5),

      K <= Q/2 + A sqrt(q(Q+3 C_8)),

  contradicting (T).

* If the second term dominates and c<0, put a=-c/(2R), so 0<a<=s+1<5/2. Then by (5),

      K <= -Q a + A sqrt(q(4Q a²+3 C_8)).

  But (T) implies

      (K+Qa)^2 - (27/64) q(4Q a²+3 C_8)
      = K²-(81/64)q C_8 + 2KQa + Q(Q-27q/16)a²
      >= K²-(81/64)q C_8 + Qa(2K-11q a/16) > 0.

  In the last step use Q>=q, K>Q/2+A sqrt(q(Q+3C_8)) for the first positive difference, and K>49Q/16 with a<5/2 for the last factor. This is again a contradiction, even if the nonreal root has positive real part.

Therefore every nonreal pair satisfies the strict deficit-one ellipse.

A residual real root cannot be positive: c=-1 would give u_i'=0 in (3), so lambda(-1,0)=(q-1)/2, while Qc/2+lambda=-1<0. The polynomial E has E(0)=1, so zero is not a root either. If a negative real residual root had R>=1, then c=1, M/R<=1, and V/R²<=Q+r<=Q+C_8. Equation (4) gives

    K <= Q/2 + max(3q/pi,A sqrt(q(Q+C_8))),

contradicting (T): the first term is at most Q/2+q<49Q/16 and the second is covered by the second condition. Thus every residual real root -alpha has 0<alpha<1. The active factors have roots -1/a_i in [-1,0).

The [sharp weighted Euler transfer](equal-active-complex-disks-agent32.md), Section 1, now applies directly starting from a positive constant polynomial at degree deficit one. All real factors have allowed 0<alpha<=1 and all nonreal pairs satisfy the strict deficit-one ellipse. Each insertion preserves constant or simple negative numerator zeros; the deficit never decreases, and the ellipse threshold is nondecreasing. This proves (T) without any codegree calculation or need for a finite residual.

## 4. Explicit linear range

If k>=32, q<=k/8, then Q=q+1<=5k/32, C_8<=C<=k, K>=k/2. In particular

    49Q/16 <=245k/512<k/2<=K.

Moreover K-Q/2>=27k/64, while

    (27/64) q(Q+3 C_8)
       <= (27/64)(k/8)(101k/32)
       =2727 k²/16384
       <2916 k²/16384=(27k/64)^2.

Hence (T) holds. This is the claimed uniform linear-in-k result for all heterogeneous active profiles. In particular it covers regimes with r and q both growing linearly in k, including arbitrary many capacity-one and capacity-two active entries and arbitrary other active entries whose total is <=k.

## 5. Audit, limits, and next route

[Lean scalar audit](../sims/PrismAppell32.lean): six strict kernel-checked declarations for the recurrence constants, negative-c square identity and the rational linear cutoff. Four are axiom-free; the other two use only standard Lean axioms. The analytic generating function, recurrence, cone and transfer arguments are given above, not claimed Lean-formalized.

This replaces the preceding q sqrt(C_8) sufficient estimate by a q+sqrt(q C_8) estimate, using the full log-symbol rather than only the root second moment. It does not settle the unrestricted original (C>k and the remaining central q/k interval remain open), and no original count change is claimed. Independent review and scoped external priority remain open. Potential further improvements: optimize the recurrence scaling parameter for a given q,V,M, use the actual codegree ellipse rather than the universal deficit one, or exploit signed higher cumulants to bound the maximum root more sharply. None of these is needed for the proved linear range.

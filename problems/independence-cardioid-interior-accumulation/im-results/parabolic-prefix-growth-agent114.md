# Uniform parabolic prefix-growth bound for the binary residual (Agent 114)

**Status:** new conditional analytic theorem; independent review and external priority not adjudicated. Applies to every finite exact cusp ancestry prefix, including the half-plane boundary of the cone. It strengthens the A16 strict-cone branch-moment bound; it does not prove the full binary closure dichotomy.

## Hypotheses from the dossier

Fix a nonreal activity lambda, and suppose the closure W=1+K of binary occupation ratios is proper and unbounded. Use A73's closure reduction, A16's cusp ancestry and sharp two-letter obstruction, and A84's contact reflection. Thus 0, infinity belong to W; 1+S is contained in W, which is contained in S together with infinity, for a closed cone S of aperture omega in (pi/2,pi]. Its bisector is nu. There is a unique approach direction g at 0, with |g|=1; u=lambda/(|lambda|g). Every nondegenerate substitution G_t(v)=1+t/v, t=lambda/w with w finite nonzero in W, preserves W spherically. In addition every allowed t satisfies

    |t| - Re(t conjugate(u)) <= 1+Re(u).

The preceding facts are used as hypotheses, not reproved here. In particular for every finite nonzero w in W, setting z=1/w gives

    |z| - Re(g z) <= C,    C=(1+Re(u))/|lambda|.

C>0: the cone has both a strictly positive and a strictly negative angular endpoint, and the difference of their magnitudes is strictly between -pi and pi. For w=infinity use z=0. Write P for this closed parabolic region. In coordinates x+iy=g z, its exact description is x>=-C/2 and y^2<=2 C x+C^2 (square the inequality |z|<=x+C).

## Prefix identity

Take any finite exact branch c_0=0,c_1,...,c_m in the cusp ancestry, with c_j finite and nonzero and 1-c_j in W finite nonzero for j>=1. At each step t_j=-(1-c_{j-1})c_j is an allowed substitution coefficient: if d_j is the sibling, c_j d_j(1-c_{j-1})=-lambda, so t_j=lambda/d_j. Let H_n=G_{t_1} composed with ... composed with G_{t_n}. All these maps preserve W, are nondegenerate, and H_n(c_n)=0.

Define b_1=S_1=1 and for n>=1,

    b_{n+1}=b_n c_n/(1-c_n),    S_{n+1}=S_n+b_{n+1}.

Then as a rational identity (with its ordinary spherical extension),

    1/H_n(v)=S_n+b_n c_n/(v-c_n).                         (1)

For n=1 this is v/(v-c_1)=1+c_1/(v-c_1). The induction step uses

    G_{t_{n+1}}(v)-c_n=(1-c_n)(v-c_{n+1})/v.

Substituting in (1), and splitting v/(v-c_{n+1}) as 1+c_{n+1}/(v-c_{n+1}), proves the claim. In particular S_n=1/H_n(infinity), S_{n+1}=1/H_n(1), and H_n'(c_n)=1/(b_n c_n). These are identities even when a value of H_n is infinity (its reciprocal is zero). The only pole of (1) is c_n.

## Uniform disk inside the reciprocal horn

Fix n and put w=1-c_n, a nonzero element of S. For v=1+s with s in S, (1) gives

    1/H_n(1+s)=S_n+b_{n+1}/(1+s/w).

The closed Euclidean disk centered at |w|nu of radius |w|/4 is contained in S: the distances from its center to the two boundary lines equal |w|sin(omega/2)>|w|/sqrt(2). This argument holds also for the half-plane. Divide the disk by w; its center d_0 has modulus 1 and nonnegative real part, since the argument of w is at most omega/2 away from nu. Thus the disk of possible 1+s/w has center d=1+d_0 with sqrt(2)<=|d|<=2 and radius 1/4. It does not contain zero. Inversion sends it exactly to the closed disk centered at k=conjugate(d)/D of radius rho=(1/4)/D, where D=|d|^2-1/16. This follows by multiplying the circle inequality by the squared modulus of the reciprocal variable and completing the square. Here |k|<=1 (|d|^2-1/16>=|d| for |d|>=sqrt(2)) and rho>=1/16. Every v=1+s used above belongs to W and differs from c_n.

Consequently P contains the disk of center Z_n=S_n+b_{n+1} k and radius |b_{n+1}|/16. Rotate by g and use the two vertical endpoints of that disk. Averaging the parabolic inequalities cancels the mixed term, giving, for B=|b_{n+1}|,

    (B/16)^2 <= 2 C Re(g Z_n)+C^2
               <= 2 C (|S_n|+B)+C^2.                    (2)

This is a finite necessary inequality at every depth and for every branch, with no compactness of the contact ancestry required.

## Polynomial growth and all-branch derivative-product lower bound

From (2),

    B^2 <= 512 C B+512 C |S_n|+256 C^2.

If B^2<=a B+q^2 with a,q>=0 then B<=a+q (otherwise B(B-a)>q^2). Taking square roots in the nonnegative term and using subadditivity of sqrt gives

    B <= 528 C+sqrt(512 C |S_n|) <= M sqrt(1+|S_n|),
    M=528 C+sqrt(512 C)>0.

With y_n=sqrt(1+|S_n|), the recurrence implies

    y_{n+1}^2 <= y_n^2+M y_n <= (y_n+M/2)^2.

Since y_1=sqrt(2), induction gives the simultaneous explicit bounds

    |S_n| <= (sqrt(2)+(n-1)M/2)^2-1,
    |b_{n+1}| <= M(sqrt(2)+(n-1)M/2),
    product_{j=1}^n |(1-c_j)/c_j|
       >= 1/[M(sqrt(2)+(n-1)M/2)].                     (3)

The last identity follows by telescoping the b recurrence and taking absolute values. All constants depend only on C, not on the branch or n. In particular the liminf mean of log|(1-c_j)/c_j| is nonnegative, with an explicit finite-depth error O(log(n)/n). This recovers the A16 strict-cone long-word conclusion and extends it to every half-plane branch, without extracting subsequences or bounding |c_j|. The finite truncation values H_n(infinity) and H_n(1), if finite, have modulus at least the reciprocal of the corresponding quadratic bound for |S_n| or |S_{n+1}|. They cannot converge to the root faster than order n^(-2).

## Sharper half-plane and exact finite extension gates

For omega=pi, S={s:Re(s conjugate(nu))>=0}. Put h=Re(w conjugate(nu)). The reflected-contact theorem supplies a wide (>pi) local interior sector at w, hence h>0, since W is contained in S. The reciprocal of the translated half-plane w+S is, after adding zero, exactly the disk of center conjugate(nu)/(2h) and radius 1/(2h). Indeed Re(conjugate(nu)/z)>=h is equivalent to Re(nu z)>=h|z|^2. Thus (1) forces the *entire* disk of center Z=S_n+b_n c_n conjugate(nu)/(2h) and radius R=|b_n c_n|/(2h) into P. At a minimum,

    R^2 <= 2C Re(g Z)+C^2.

More generally for any disk of center Z and radius R in the reciprocal horn, its exact inclusion condition is

    Re((conjugate(eta)-g) Z)+R |conjugate(eta)-g| <= C
    for every unit eta.

This follows from |z|=max_{|eta|=1} Re(conjugate(eta) z) and the elementary support function of a disk. These constraints retain the entire prefix and can therefore be used in recursive ancestry pruning rather than merely testing each parent-child triple independently.

## Scope, reproducibility, next obligation

The field algebra, disk-inversion identity, parabola and quadratic inequalities are machine-checked in [ParabolicPrefix114.lean](../sims/ParabolicPrefix114.lean): Lean 4.36.0-rc2, strict hasSorry and warningAsError checks, twelve named axiom reports, all standard-only. Spherical geometry and the recurrence argument are supplied as conventional proofs. No assumption of convergence or of compact contact sets is made. The remaining obligation is to show that some branch violates the lower bound (3), or that its exact disk gates cannot coexist with the full binary cusp tree. The previously verified BBP original is unaffected; no additional original-solution count.

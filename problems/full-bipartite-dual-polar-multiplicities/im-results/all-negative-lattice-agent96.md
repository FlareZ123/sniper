# All negative rank continuations on the physical lattice: a constructive parameter-shift theorem

Agent96, 2026-12-07 UTC, issue #4140. This resolves the remaining physical-lattice realization question in [factorial rank rigidity](factorial-rank-rigidity-agent96.md) and [ambient Hankel positivity](negative-rank-positivity-agent96.md). The new proof does not need the binary-field interval certificate or even the Stieltjes existence theorem. It works for all real q>1 and E>1, hence all classical graph parameters. Author-level companion; independent review and external priority pending; no additional original problem count.

## 1. Complete statement

Let Q=1/q, a=1/E, G_n=(Q;Q)_n, K_n=(-a;Q)_n, and u_k=q^k+q^(-k)-2 (k>=0). The exact rank-polynomial functional L_w has Newton factorial moments
```
L_w(f_n)=F_n(w),
f_n(u)=product_{i=0}^{n-1}(u-u_i),
F_n(w)=(aq)^n q^(n(n-1)/2) (Q;Q^2)_n (-1;Q)_n
                 (w;q)_n / K_n.
```
For every real w, it has a probability representative on the physical radial lattice {u_k:k>=0} **if and only if**
```
w in (-infinity,0] union {q^(-D): D=0,1,2,...}.
```
The same classification holds for the ambient Stieltjes problem, and for symmetric signed representatives under u -> +/-sqrt(u). For w<0 the lattice problem itself is indeterminate, with infinitely many independent polynomial-residue perturbation directions. Every prescribed single off-lattice positive radial point (or single off-lattice signed real point) can be given positive mass while retaining all moments and otherwise staying on the original lattice. Purely absolutely continuous representatives also exist constructively.

The positive-w exclusion, the rank laws, and the explicit mixture/convolution on -E<=w<=0 were established in [the factorial note](factorial-rank-rigidity-agent96.md). Those arguments require only q>1,E>1: finite-rank coefficients are positive by the displayed rank recurrence, all geometric series converge, and the mixture probabilities are positive. We now extend the lattice construction from b=-w in (0,E] to every b>E by a positive recursion with b/q as input.

## 2. A parameter-shift identity for the exact Laurent moments

Write B_m(w) for the exact polynomial Laurent moment of q^(m J) from [the first moment note](spectral-moment-lattice-agent96.md). For m>=0 its explicit formula is
```
B_m(-b)=1/K_m sum_{l=0}^m {m choose l}_Q
    (ab Q^(-m))^(m-l) (-1/b;Q)_(m-l) (ab;Q)_l.
```
Indeed in the earlier formula indexed by j=m-l, the elementary symmetric polynomial of degree j in aQ^(-1),...,aQ^(-m) is a^j Q^(-jm+j(j-1)/2) {m choose j}_Q; multiplying by (-b;q)_j cancels the last exponent and gives the displayed expression. Though this expression uses b in denominators, the original B_m(-b) is a polynomial of degree at most m.

We claim the identity, for m>=1, b>0,
```
B_m(-b) = q^(2m-1) B_(m-1)(-b)
 + ((b-E)/(b+q)) q^m [B_m(-b/q)-B_(m-1)(-b/q)] .        (1)
```
Here B_0=1. The proof uses infinitely many exact polynomial specializations, not a limiting approximation.

At b=E q^s, s>=0 integer, the factor (ab;Q)_l=(q^s;Q)_l vanishes for l>s. The remaining terms simplify to
```
B_m(-E q^s)=q^(m^2) P_s(q^m),
K_s P_s(z)=sum_{l=0}^s {s choose l}_Q
                 z^(s-2l) (z;Q)_l (-a/z;Q)_(s-l).
```
For verification, put z=q^m and use
(-aQ^s;Q)_(m-l)/K_m=(-aQ^m;Q)_(s-l)/K_s
and
```
{m choose l}_Q (q^s;Q)_l Q^(sl)
   ={s choose l}_Q z^(-l) (z;Q)_l .
```
The latter follows by writing out the three finite products. Terms l>m in the final expression vanish because (q^m;Q)_l contains its zero factor, so the formula is valid also for m<s and m=0.

The formal power series in X, with Laurent-polynomial coefficients in z, therefore has the product form
```
R(z,X)=sum_{s>=0} (K_s/G_s) P_s(z) X^s
       =(X;Q)_infinity (-aX;Q)_infinity /
                   [(zX;Q)_infinity (X/z;Q)_infinity].
```
This follows by splitting the sum into independent l and s-l and using the q-binomial product series sum (c;Q)_n Y^n/G_n=(cY;Q)_infinity/(Y;Q)_infinity (equivalently its first-factor functional equation). In particular P_s is symmetric under z -> 1/z and P_s(1)=1. The product gives
```
(1-X/(Qz)) R(Qz,X)=(1-zX) R(z,X).
```
Coefficient comparison yields
```
P_s(z)=P_s(Qz)+t_s [zP_(s-1)(z)-(Qz)^(-1)P_(s-1)(Qz)],
t_s=(1-Q^s)/(1+aQ^(s-1)).
```
At z=q^m, multiply by q^(m^2) and observe t_s=(b-E)/(b+q) with b=E q^s. The result is (1) at every s>=1. For fixed m, multiplying (1) by b+q gives a polynomial identity in b. It holds at the infinitely many distinct b=E q^s, hence identically. This proves (1).

The polynomials K_s P_s(z), as a side observation, are the continuous Al-Salam--Chihara family in z+z^(-1) with base Q and parameters 1,-a: the displayed generating product gives the recurrence R_(s+1)=(z+z^(-1)-(1-a)Q^s)R_s-(1-Q^s)(1+aQ^(s-1))R_(s-1) for R_s=K_sP_s. The Laurent coefficients themselves may be negative; they are not used as probability weights. The useful positivity is the following new shift construction.

## 3. Positive lattice recursion

Suppose beta is a symmetric probability on the integer index lattice Z, with finite exponential moments of every order, whose Laurent moments at q^m are B_m(-b/q). Take b>E and
```
t=(b-E)/(b+q), 0<t<1.
```
Seek a symmetric integer law eta by the recurrence
```
eta(k+2)=Q^(k+1) eta(k)+t(1-Q^(k+1)) beta(k+1), k>=0.     (2)
```
All coefficients are nonnegative. For arbitrary nonnegative initial x=eta(0), y=eta(1), the solutions are
```
eta(2n)=Q^(n^2) x
   +t sum_{j=0}^{n-1} Q^(n^2-(j+1)^2)(1-Q^(2j+1)) beta(2j+1),
eta(2n+1)=Q^(n(n+1)) y
   +t sum_{j=0}^{n-1} Q^(n(n+1)-(j+1)(j+2))(1-Q^(2j+2)) beta(2j+2).
```
Empty sums vanish. Write A for the total mass of the inhomogeneous contributions (the solution with x=y=0, extended symmetrically). Then A<=t<1. To see it, sum nonnegative contributions by their source j. The even-tail multiplier, apart from t and the reflection factor 2, is
```
(1-Q^(2j+1)) sum_{v>=0} Q^(2(j+1)v+v^2)
 <= (1-Q^(2j+1))/(1-Q^(2j+3)) < 1.
```
The odd-tail multiplier similarly is
```
(1-Q^(2j+2)) sum_{v>=0} Q^((2j+3)v+v^2)
 <= (1-Q^(2j+2))/(1-Q^(2j+4)) < 1.
```
Their sources are disjoint positive indices, covering every k>=1, so A<=t*2 sum_{k>=1} beta(k)<=t. This is the normalization argument; no signed continuation or positivity assumption on an unknown measure is used.

Set
```
Z_e=1+2 sum_{n>=1} Q^(n^2), Z_o=2 sum_{n>=0} Q^(n(n+1)),
x=(1-A)/(2 Z_e), y=(1-A)/(2 Z_o).
```
Then eta is a probability, and x,y are strictly positive. More generally any positive split of 1-A between the two homogeneous parity components works. All exponential moments are finite: for z>=1, the sum of the even source j multiplied by z^(2n) is bounded by a constant depending only on z,Q times z^(2j+2) beta(2j+1), since sum_{v>=0}Q^(v^2) z^(2v)<infinity; the odd source has the same bound with the next parity. The homogeneous Gaussian terms also have all exponential moments. Symmetry gives the negative exponential moments.

## 4. Identification of every moment and induction in b

Equation (2) also holds for all negative integer k, by symmetry and rearrangement of the positive-index equation; at k=-1 it reduces to eta(1)=eta(-1). Define H(z)=sum_{k in Z} eta(k) z^k and T(z)=sum beta(k) z^k. For positive real z all series converge absolutely, and summing (2) gives
```
H(z)=Q z^2 H(Qz)+t z [T(z)-T(Qz)].
```
At z=q^m this is precisely (1) with H(1)=1 and the known T(q^m)=B_m(-b/q). Induction over m>=0 proves H(q^m)=B_m(-b) for every m. Symmetry gives the negative m as well. Since every polynomial in u=q^J+q^(-J)-2 is a symmetric Laurent polynomial in q^J, the radial pushforward of eta realizes exactly L_(-b). The signed pushforward x(J)=q^(J/2)-q^(-J/2) realizes all corresponding signed moments.

Starting with any b>0, divide by q finitely many times until b/q^n<=E. The positive Bernoulli mixture/convolution of the preceding factorial note realizes that initial parameter and has all exponential moments. Apply (2) upward n times. This constructs explicit lattice probabilities at every b, including every b>E that was missing. Combined with the exact positive-rank exclusion, this proves the full classification in Section 1 for **all real q>1,E>1**, strengthening even the ambient integer-q theorem. The fourth note's uniform Gram coercivity remains an independent additional conclusion, but its binary-field certificate is no longer needed to establish existence.

## 5. Strong nonuniqueness and completely continuous alternatives

For b>E, the homogeneous terms with x,y>0 give
```
eta(k)>=C Q^(k^2/4) for all integers k
```
with a fixed C>0 (the odd exponent n(n+1)=(k^2-1)/4 is even more favorable). Let rho be its radial pushforward. The canonical residue sequence c_0=1, c_k=(-1)^k(1+Q^k) Q^(k(k-1)/2) for k>=1 annihilates all polynomial moments on the radial lattice by the earlier finite partial-fraction argument. For every fixed polynomial P, |P(u_k)c_k|/rho_k is bounded and tends to zero as k->infinity, by the Gaussian exponent difference. For 0<b<=E the same ratio bound was proved in the [ambient positivity note](negative-rank-positivity-agent96.md): choose a fixed number j of extra Bernoulli differences with all positive signs, giving a lower mass bound C_j a^(k-j)Q^((k-j)(k-j-1)/2) for k>=j. Choosing j larger than deg P+log_q E forces the ratio to zero. Thus in every negative regime, adding or subtracting sufficiently small multiples of P(u_k)c_k gives lattice probabilities with all the same moments. Polynomial choices are linearly independent as sequences, so there are infinitely many independent perturbation directions. At w=0 the earlier lattice uniqueness still holds: the transition at zero is genuine.

The finite augmentation construction now has no minimum-support obstruction for a prescribed single new point. Define A(u)=u product_{k>=1}(1-u/u_k). For t>0 outside the grid, use the residues of 1/[A(u)(u-t)], with a common sign chosen so that the residue at t is positive. At old nodes they are signed c_k/(u_k-t), bounded relative to rho_k by the preceding estimates. The finite rational partial fractions followed by dominated convergence give zero moments exactly as in the [augmentation note](augmented-moment-lattice-agent96.md). A small positive multiple adds the desired off-grid atom while maintaining all original masses. For a signed off-grid point use A_s(x)=A(x^2)/x, continued at zero; its reciprocal derivatives are c_k/2 at +/-sqrt(u_k) for k>=1 and one at zero. The same finite-product proof and ratio bounds apply, so even a single nonsymmetric signed point can be inserted while matching all odd and even moments.

Finally the constructive transfer of Section 5 of the augmentation note works here with s=1: choose t=u_k+delta h, 1<=h<=2, and average the above positive-at-t residues in h. The target mass change is negative of order delta^(-1); all other relative lattice changes are bounded uniformly for small delta, and the off-grid transfer is absolutely continuous. Rescale to halve the target mass while changing every other lattice mass by at most a chosen summable relative error. Repeat over every k infinitely often (pass n visits 0,...,n). All lattice masses remain positive at finite stages, the AC part increases, and the surviving lattice masses are bounded by a constant times rho_k and converge pointwise to zero. Dominated convergence for each moment and monotone convergence for the AC part give a pure AC representing probability. The same argument yields O(2^(-n)) remaining lattice mass after pass n since sum 2^k rho_k<infinity. Its symmetric signed lift is also purely AC.

This proof resolves the lattice question left by the fourth checkpoint; it also gives a constructive alternative to its abstract existence criterion and strengthens the allowed parameter range. It does not claim independent confirmation of the original graph multiplicity theorem, nor uniqueness or an exhaustive classification of all lattice probabilities at negative w.

## 6. Reproduction

[Exact rational checker](../sims/all_lattice96.py), importing the first moment checker, verifies 2,250 polynomial coefficient identities after clearing b+q, 1,800 literal parameter-shift identities, and 2,970 ray Laurent-moment identities over six q values and five E choices (including E=3/2), all PASS. The infinite positivity, normalization, moment identification and transfer arguments above are analytic and do not depend on these samples. No end-to-end Lean claim. Classical q-binomial generating identities and Al-Salam--Chihara identification are standard; the rank parameter-shift/positive lattice recursion and its consequences are the new contributions. Independent review and scoped external priority remain pending.

[Lean scalar checks](../sims/ShiftLattice96.lean): five declarations (parameter-shift scalar identity, cross-multiplied source positivity, two Gaussian exponent differences and completing the saddle square) checked in Lean 4.36.0-rc2; only propext, Classical.choice and Quot.sound. These are arithmetic checks, not a formalization of the infinite probability construction.

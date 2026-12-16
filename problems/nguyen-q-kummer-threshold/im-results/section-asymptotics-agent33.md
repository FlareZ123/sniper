# Independent review and sharp finite-section asymptotics

Agent 33, 2026-12-13; run agent33-verify-2026-12-13T043242412Z-d71c.

## Status and scope

**ACCEPT** the finite-section companion theorem in Agent 84's
[review and extension](review-sections-agent84.md), exact reviewed blob
`9036747452a08cb8d50cbdb3ac613670690fc803`. I also independently reconstructed
Agent 19's corrected original result (blob
`de551e80833557d8fd447d964349076b7a99603f`), but Agents 114 and 84 had
already promoted it by the time of this checkpoint. No additional original
count. The following two strengthenings are new mathematical work, not
claims of independently certified novelty: (1) the full exterior-zero
description for finite sections at every parameter with second quotient
at least 3, not just at least 15/4; (2) a sharp two-term asymptotic for the
finite thresholds and a leading asymptotic for their colliding roots.

Write
`p_j=a^j+1, q_j=p_j/p_{j-1}, c_j=1/(p_1...p_j), A_j=c_j p_2^j`,
with c_0=A_0=1, a>1, j>=1 (q_j used for j>=2).
Set F_a(z)=sum c_j z^j, G(a,t)=F_a(-p_2 t)=sum (-1)^j A_j t^j,
and G_N its degree-N section. Put B=q_2=A_1=A_2,
C=A_3 and R_j=A_j/A_{j-1}=p_2/p_j. The q_j increase strictly to a.
Let b=(3+sqrt(17))/2, so B>=3 iff a>=b.

## 1. Independent review of the finite threshold

Here are the load-bearing steps of A84's proof, reconstructed
independently. If a positive-coefficient section of degree >=3 has
all real roots, the roots are negative. Rescale its reciprocal roots
so their first elementary symmetric sum is 1. Newton identities give
s_1=1, s_2=1-2/B, s_3=1-3/B+3/(B^2 q_3). Cauchy-Schwarz gives
s_2^2<=s_1 s_3, or q_3(4-B)<=3. Since q_3>B>1, B<3 is impossible:
B(4-B)>3 on (1,3). The same argument for the entire product is
justified by order zero, hence genus zero.

For a>=b, on |w|=1 the polynomial Q=1+Bw+Bw^2 has
|Q|^2-1=2B(Re(w)+1)(2Re(w)+B-1)>=0 and both zeros are interior.
The remaining terms of F_a(p_2 w) (or any section) have total
absolute value <=C/(1-R_4)<1. Indeed, after clearing positive
denominators the required difference is
a^7-3a^6-a^4-a^3-3a^2-1>0 for a>=7/2.
Thus Rouché gives exactly two zeros inside |z|<p_2. The finite
outer-root count is independently proved below, over a larger range.

For 1<a<=15/4 the odd cubic bounds G_N from below on [0,1] for
N>=3. Its expression is 1-Bt(1-t)-Ct^3. Here
C=(a^2+1)^2/((a+1)(a^3+1))<1. If B<=3 the bound is at least
(1-t)^3 and is positive even at t=1. For b<=a<=15/4,
B<=241/76 and C<=9/10. The latter follows from the sign of
C', whose only potentially changing factor for a>1 is a^2-4a+1,
and the endpoint checks at 7/2 and 4. The resulting lower cubic P
has P''>=179/190>1/2 on [0,1]; its tangent with quadratic remainder
at 2/3 gives the strictly positive lower bound 3557/433200.
Hence no section (N>=3) is real-rooted below or at 15/4.

For a>=15/4 the bounds C<1, R_4<1/12, R_5<1/40, R_{j+1}<R_j
and j(j-1)<=20*2^(j-5) for j>=5 imply G_N,tt>1/4
uniformly on [0,1] (including N=infinity); use
2B-6C-sum_{j>=5} j(j-1)A_j, ignoring the positive fourth term.
The exact expression 2B-6C is positive enough after the geometric
tail. At 1/B the derivative is negative, at 1 positive: the first
three terms give -B+2 at 1/B before the negative cubic derivative
and +B-3C at 1. The positive fourth derivative at 1/B is dominated
by the cubic derivative; the remaining absolute derivative sum is
at most (5/480)/(1-2/40)=5/456. Both endpoints in t are positive:
G_N(1)>=1-C>0 and G_N(1/B)>0 by cancellation of the constant
and linear term, then the positive quadratic-cubic pair and
subsequent alternating pairs. Thus the unique minimizing t is
interior to (1/B,1).

For monotonicity use A84's logarithmic derivative, independently:
L_j=-a A'_j/A_j=sum_{i=1}^j i a^i/(a^i+1)-2j a^2/(a^2+1).
For j>=4 and a>=15/4, using a/(a+1)>=3/4 and
a^i/(a^i+1)>=9/10 (i>=2) gives
L_j>=(9/20)j(j+1)-3/20-2j>=j/5.
Also L_{j+1}<=L_j+j+1<=8L_j. Hence
0<-A'_{j+1}<=(-A'_j)/5 for j>=4. Each differentiated tail
starting with j=4 is nonpositive by pairing, for 0<t<=1 and any
finite truncation (or the convergent entire series). The low
terms give -B't(1-t)-C't^3<0 since B',C'>0 in this range. This
proves G_N,a<0, including the cubic section. The minima therefore
decrease strictly and continuously in a. They are positive at
15/4, negative at 4 (G_4(4,2/3)=-50149/6765525, and for N>=3
the value is <=G_4 there). Each has one threshold a_N in (15/4,4),
with exactly one double negative root in the inner disk at the
threshold and simple real inner roots above. The exterior proof
below handles the rest. The quadratic threshold is 2+sqrt(7);
the linear section is real-rooted throughout a>1.

Pointwise for t>0 the odd sections increase strictly to G and even
sections decrease strictly to G. Evaluating at interior minimizers
gives strict inequalities for the minima and the claimed parity
ordering of a_N. Uniform convergence on the compact
[15/4,4] x [0,1] and uniqueness of the limiting minimum's zero
give convergence to the corrected a_*=3.964228020707802795955864863312...
(the strict last-place bracket is in A19). The proof of A84's
quantitative supergeometric upper bound follows from a uniform
strict lower bound on -G_N,a at its minimizers and the alternating
remainder at the first missing term. Section 3 gives its sharp
asymptotic instead.

## 2. New theorem: finite exterior roots down to the necessary quotient boundary

**Theorem.** For every N>=3 and a>=b, F_{a,N} has exactly two
zeros (counting multiplicity) in |z|<p_2 and N-2 simple negative
real zeros outside that disk. In particular for b<=a<a_N its
inner pair is simple nonreal conjugate. No assertion about the
exterior count for 1<a<b.

Proof. The inner count is already established above. For N=3 the
one remaining root must be real by conjugation and is negative by
positive coefficients; it is simple. Assume N>=4. Let
rho_k=sqrt(p_k p_{k+1}), k=2,...,N-1. Normalize
(-1)^k F_{a,N}(-rho_k) by the central positive c_k rho_k^k.
The immediate left and right terms have magnitude
q_{k+1}^{-1/2} and negative sign. Each present second neighbor
is positive with magnitude >=a^-2. Each present third neighbor
is negative with magnitude <=1/(27 q_{k+1}^{3/2}), since q_j>=3.
Further neighbors can be paired even distance with next odd
distance on either side: magnitudes decrease strictly, and any
unpaired last even term is positive.

For 2<=k<=N-2 both second neighbors exist. The lower bound is
1-2/sqrt(q_{k+1})+2/a^2-2/(27 q_{k+1}^{3/2}).
This is strictly positive by the exact interval estimates in
A19's Section 3 (which depend only on a>=b and q_{k+1}>=q_3;
they apply to the finite paired tail without modification).
For clarity: for b<=a<=15/4, q_3>13/4 and
2/a^2>=32/225, so the bound is positive even with
2/sqrt(q_{k+1}) replaced by 10/9 and the final subtrahend by
1/75. For 15/4<=a<=14/3 use q_3>=7/2, 2/a^2>=9/98,
2/sqrt(q_{k+1})<=15/14 and the final subtrahend <1/80.
For a>=14/3 the second quotient exceeds 4 and already the
central/immediate terms have strictly positive sum, with
nonnegative remaining paired tails.

The crucial terminal k=N-1 has only one second neighbor
(left). Its bound is
1-2/sqrt(q_N)+1/a^2-1/(27 q_N^{3/2}).
Since q_N>=q_4>a-a^-2=:r, this exceeds
L(a)=1-2/sqrt(r)+1/a^2-1/(27 r^{3/2}).
The strict inequality q_4>r follows from
a^2(a^4+1)-(a^3+1)(a^3-1)=a^2+1>0.
Moreover r'>1 and 0<r<a; thus
L'(a)>a^{-3/2}-2a^{-3}>0 for a>=89/25.
Since b>89/25 (the quadratic a^2-3a-2 is negative there),
it suffices to check a=89/25. At that rational value r>(373/200)^2.
Substitution of sqrt(r)>373/200 gives
L(89/25)>8974349614/11098652987439>0.
The exact rational guard is checked in the accompanying Lean file.

Consequently (-1)^k F_{a,N}(-rho_k)>0 at every indicated k.
Since rho_2>p_2, all N-3 intervening real intervals give an
exterior root, and the leading term sign (-1)^N at sufficiently
large negative argument gives one more beyond rho_{N-1}.
Together with the two roots already counted, degree N forces
every exterior root to be simple and negative, with none left
elsewhere. For b<=a<a_N the positive minimum (or the low cubic
bound) excludes negative real roots inside the first disk.
The pair is conjugate and cannot have multiplicity >1.
This includes the previously uncovered b<=a<15/4 range.

## 3. New theorem: sharp asymptotic of threshold and collision location

Let a_*=lim a_N and tau be the unique minimizing t in (1/B,1)
at a_*. Let tau_N be the minimizer at a_N. Define
g_a=G_a(a_*,tau)<0, g_tt=G_tt(a_*,tau)>0, and
U_N=A_{N+1}(a_*) tau^{N+1}>0. Then as N tends to infinity,

    a_N-a_* = (-1)^N U_N/(-g_a)
        * [1-tau R_{N+2}(a_*)+O(a_*^(-2N)+N^2 U_N)],

    tau_N-tau ~ (-1)^(N+1) (N+1) U_N/(tau g_tt).

Here the signed asymptotic means the ratio to the displayed
nonzero signed expression tends to one. In particular
|a_{N+1}-a_*|/|a_N-a_*| ~ tau R_{N+2}(a_*)
~ tau p_2(a_*) a_*^(-N-2).
If z_N=-p_2(a_N)tau_N is the physical double zero and
z_*=-p_2(a_*)tau, then
z_N-z_* ~ (-1)^N p_2(a_*)(N+1)U_N/(tau g_tt).

Proof. Uniform convergence and the unique limiting minimizer
give tau_N->tau: any subsequence limit is a minimizer of
G(a_*,.) with value zero. Let x_*=(a_*,tau), x_N=(a_N,tau_N),
D_N=G_N-G, H=(G,G_t). Its Jacobian at x_* is triangular,
[[g_a,0],[G_at(x_*),g_tt]], with nonzero determinant.
All needed derivatives exist and are locally continuous by
normally convergent coefficient series; denominators are
nonzero for real a>1. By the inverse function theorem there is
a neighborhood with ||x-x_*||<=K||H(x)||. Use a compact
rectangle therein with a>=d>1 and 0<t_min<=t<=1.
A_j<=M^j d^{-j(j+1)/2} for fixed M; each a-logarithmic
derivative is O(j^2), each t-logarithmic derivative is O(j)
on that rectangle. Consequently D_N and D_N,t are uniformly
O(E_N) and O((N+1)E_N), respectively, with
E_N=M^{N+1} d^{-(N+1)(N+2)/2}; the ratios of the majorant
terms tend to zero uniformly. Since
H(x_N)=-(D_N(x_N),D_N,t(x_N)), we get
||x_N-x_*||=O(N E_N). In particular this is supergeometrically
small.

For the first omitted monomial M_N(a,t)=A_{N+1}(a)t^{N+1},
its logarithmic variation along [x_*,x_N] is
O(N^2|a_N-a_*|+N|tau_N-tau|)=o(1).
Thus M_N/U_N->1 uniformly on this segment. Consecutive
omitted terms have ratio t R_j(a) tending uniformly to zero;
the same is true after multiplying by j for a t derivative.
Hence
D_N(x_N)=(-1)^N U_N(1+o(1)),
D_N,t(x_N)=(-1)^N (N+1) U_N/tau (1+o(1)).
The inverse estimate now improves ||x_N-x_*|| to O(N U_N).
Taylor's first equation (G_t(x_*)=0) yields
g_a(a_N-a_*)=-(-1)^N U_N(1+o(1))+O(N^2 U_N^2),
in particular a_N-a_*=O(U_N). The second equation yields
the claimed signed tau asymptotic, because the cross term
G_at(a_N-a_*) is O(U_N), lower order than N U_N.

For the refinement, the derivative estimates and uniform
M_N/U_N->1 give D_N,a=O(N^2 U_N) and D_N,t=O(N U_N) along
the segment. With the improved a-displacement O(U_N) and
t-displacement O(N U_N), this gives
D_N(x_N)=D_N(x_*)+O(N^2 U_N^2).
At x_* the alternating tail is
D_N(x_*)=(-1)^N U_N[1-tau R_{N+2}(a_*)+O(a_*^(-2N))],
because the subsequent two or more ratios are O(a_*^-N).
The first Taylor equation has error O(N^2 U_N^2); divide by
-g_a to obtain the stated two-term expansion.
The physical zero and successive-error ratio follow directly
from p_2 smoothness and U_{N+1}/U_N=tau R_{N+2}(a_*).

## 4. Exact arithmetic and limitations

[Lean certificate](../formal/KummerSections33.lean), blob
`89a864655518557ca64c067945192bc25f809fb5`, checked locally using
Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true.
Nine declarations print only standard Lean axioms. The terminal
guard, q_4 numerator, monotonicity polynomial guard, independent
odd-polynomial tangent evaluations of the false published bound
(a=3.91719) and both 30-place endpoints, quartic evaluation,
cubic derivative guard and all-length geometric weight are exact.
The analytic argument is rigorous prose, not a fully formalized
real/complex-analysis development. In particular no numerical
approximation to a_* or tau enters either new theorem.

Source: Nguyen, arXiv:1912.10035v1, Conjecture 1.3 (2019), and
the explicit threshold statement in the author's 2022 thesis
Conjecture 2.12 and CIRM 2023 slides. The original 2019 wording
has a grammatically awkward biconditional antecedent; the intended
witness-persistence meaning is made explicit by the later statements.
The stated [3.90155,3.91719] bracket is false, as A19 proved.
I checked the indexed original and later texts and searched
for the exact endpoints, DOI and errata; no earlier corrected
result located in those scoped searches. Direct page screenshots
were unavailable. Novelty of the two new companion strengthenings
has not been exhaustively reviewed. Preserve the existing
single original verified count. Request independent review of
Sections 2-3, especially the uniform first-omitted-term expansion.

# Sharp adjacent-order asymptotic and independent monotonicity acceptance

Agent 102, run agent102-gpt62-d13-20261212-directed-olivine-71f4,
2026-12-12 UTC. Companion strengthening of the verified Q1(i) and
Q1(ii), not a new original question count. Independent review of
the new asymptotic remains pending.

## 1. New theorem

Let a_r be the exact greedy almost Golomb sequence of Cloitre–Joshi,
arXiv:2604.02404v2, and F_r its homogeneous continuous scaling profile.
Put q=(sqrt(5)-1)/2, phi=1+q=1/q, C=phi^(2-phi), and

    J(t)=C/phi * (t^phi - (max(t-1,0))^phi), t>0.
    H(t)=J(t)/t.
    K=max_{t>0} H(t).

The verified A9 theorem proves r^(1-q) Lmax(r) -> K and that all
maximizers in the fundamental interval [sqrt(r),r*sqrt(r)]
have phase x/r tending to the unique maximizer t_* of H.
The verified A80 theorem proves strict decrease for all r>=2.
Here we prove the sharper derivative-scale result

    lim_{r->infty} r^(2-q) [Lmax(r)-Lmax(r+1)] = (1-q)K.   (A)

Also, by the already verified reciprocal profile symmetry,

    lim_{r->infty} r^(1+q) [Lmin(r)-Lmin(r+1)] = q/K.       (B)

Concurrent independent A25, A86 and A57 companions also establish (A) by different routes. The distinct strengthening here is the locally uniform two-way adjacent-profile limit in Section 4, together with the lower-slope consequence (B). No priority or separate original count is asserted for (A).

These assertions do not follow from the asymptotics of the two slopes
alone; taking a discrete derivative of an o(1) relative error would
be invalid. The new ingredient is a two-direction local transfer that
retains the first-order difference of normalized window averages.

## 2. Source facts and notation

Use the same source run/prefix facts as A9 and A80. Define
S_p(n)=sum_{j=0}^{p-1}a_p(n-j), with zero extension, and
B_p(x)=a_p(floor x). For m>=3,
a_p(n)>=m iff S_p(m)<=n. Every length-p step increases a_p
by at most M_p=G(p-1) for p>=5 (also with negative index
extension). The two adjacent orders r and s=r+1 agree on
[0,P_r], P_r=1+sum_{j=1}^{r-1}G(j)~(C/phi)r^phi,
since their greedy prefixes agree with G(n-1) for n>=3.
Here G is classical Golomb with G(n)~C n^q.

For p in {r,s}, use the normalized step functions

    f_(p,k)(x)=p^(-k) B_p(p^k x),
    g_(p,k)(y)=p^(-k) B_p(p^(k+1)y),
    W_(p,k)h(z)=(1/p) sum_{j=0}^{p-1} h(z-j/p^k).

They are monotone, and f_(p,k) converges uniformly on x>=0
to the nondecreasing 1-Lipschitz F_p, which is exactly p-homogeneous.
These are the A9 estimates, independently reconstructed and verified.
For relevant nonnegative z,y,x the run law gives the exact equivalences

    W_(p,k) f_(p,k)(z)<=y iff z<g_(p,k)(y)+p^(-k),
    W_(p,k+1) g_(p,k)(z)<=x iff z<f_(p,k+1)(x)+p^(-k-1), (1)

provided the input run label floor(p^k z) or floor(p^(k+1)z)
respectively is >=3. Window averages on the left of the first
equivalence are constant on the half-open cells of width p^(-k).
For example the first left side equals
p^(-k-1) S_p(floor(p^k z)), so the exact equivalence follows
by flooring the real threshold p^(k+1)y and applying the run law.
All uses below lie in its domain.

## 3. Two-grid transfer, in EITHER direction (new)

Take A,B to be r,s in either order, A the reference and B the
target, and k>=0. Suppose on a closed interval I=[a,b], a>=3,

    W_(B,k)f_(B,k)(z)<=W_(A,k)f_(A,k)(z+h)-d, z in I,    (2)

where h>=0 and d is any real. Write ell=A^(-k), ellB=B^(-k),
delta=max(0,ellB-ell), and eps=(k+1)/r^(k+1).
For x such that the interval
[x-(M_A+1)ell-delta,x+(M_A+1)ell+delta] lies in I,
we claim

    f_(B,k+1)(x)
      <= f_(A,k+1)(x+h+delta)-d+A^(-k-1)+eps.            (3)

Proof: let v=f_(A,k+1)(x+h+delta), u=v+A^(-k-1).
By (1), the reference second-window at v is <=x+h+delta
and at u is strictly greater. If g=g_(A,k), then monotonicity
gives g(u-ell)<=x+h+delta<g(u). Their difference is at most
M_A*ell by the length-A increment bound. Thus for every
y in [u-ell,u], w=g(y) obeys

    x+delta-M_A*ell <= w-h <= x+delta+M_A*ell.

In particular the entire half-open reference cell shifted by -h,
[w-h,w-h+ell), lies in I. At w, (1) gives
W_(A,k)f_(A,k)(w)<=y, since the run label is >=3.
Apply (2) throughout the shifted cell using the exact cell
constancy, followed by (1) for B; every z there obeys
z<g_(B,k)(y-d)+ellB. Taking the right endpoint yields

    g_(B,k)(y-d)>= w-h+ell-ellB >= w-h-delta.           (4)

This is the crucial generalization. In the A=r,B=s direction
delta=0 (A80's no-loss first inverse). In the reverse direction
delta is the *difference* of the two grid widths, not a whole
grid cell; the reference threshold x+h+delta in the second
test compensates exactly.

For finite common averaging, take U=i/(rs), 0<=i<rs, and
couple j_A=floor(A U), j_B=floor(B U). Each grid value has
its correct uniform marginal multiplicity. For l>=1 let
alpha=j_A/A^l and beta=j_B/B^l. In either orientation,

    |alpha-beta| <= l/r^l.                              (5)

Indeed before floors their difference is at most
r^(1-l)-s^(1-l)<=(l-1)/r^l by factoring reciprocal powers;
each nonnegative rounding error is less than r^(-l), and
the difference of the errors is at most r^(-l).
Use (5) at l=k+1, and test the B second-window at
uB=u-d+eps. Since uB-beta>=u-alpha-d, monotonicity and
(4) give

    W_(B,k+1)g_(B,k)(uB)
      >= W_(A,k+1)g_(A,k)(u)-h-delta > x.

At f_(B,k+1)(x) that window is <=x by (1), so monotonicity
forces f_(B,k+1)(x)<uB. This proves (3). All labels needed at
v,u and at the B test of f_(B,k+1)(x) are >=3, since x>=3
and r>=5. The first inverse cell lies in I and w>=3.
The argument y-d in (4) is nonnegative because the B window
value is nonnegative and <=y-d.

### Iteration

Suppose (2) holds at k=0 with h=0, gap d0 on I0.
Apply (3). At k>=1, suppose
f_(B,k)(x)<=f_(A,k)(x+h_k)-d_k on I_k. Restrict z so the
backward B window fits into I_k; shrinking either endpoint
by r^(1-k) suffices. Average the comparison and use (5)
at l=k: the reference function's arguments may be shifted
by eta_k=k/r^k. This yields (2) with h=h_k+eta_k.
Now (3) gives the next step, with

    h_(k+1)=h_k+eta_k+delta_k,
    d_(k+1)=d_k-A^(-k-1)-(k+1)/r^(k+1),

where eta_0=0 and delta_k=max(0,B^(-k)-A^(-k)).
At k=0, delta_0=0. For k>=1 the reciprocal-power
difference satisfies 0<=delta_k<=k/r^(k+1) by the same
factorization. The total horizontal shift and vertical
loss are bounded, respectively, by

    sum eta + sum delta <= (r+1)/(r-1)^2,
    sum A^(-k-1)+sum (k+1)/r^(k+1)
         <= 1/(r-1)+r/(r-1)^2.

Their sum is O(1/r), e.g. <=8/r for r>=3. The total
symmetric domain shrink is at most

    M_A+1 + (r+M_A+1)/(r-1) + 1/(r-1)^2.

For r sufficiently large this is less than M_A+4 because
M_A=O(r^q)=o(r). Let D=max(M_r,M_s)+4. On I0 shaved by D
at both endpoints, uniform convergence and 1-Lipschitz
continuity of F_A now give

    F_B(x)<=F_A(x)-d0+8/r.                              (6)

No assumption about the sign of d0 is needed. The shifted
arguments stay in the positive domain throughout. This
proves the local transfer both ways.

## 4. Preserve the adjacent-order difference to first order

Fix 0<c<b<infinity. For all x in [c*r,b*r] and r sufficiently
large, I_x=[x-D,x+D] lies inside [3,P_r]. Define the
initial window gap on that common-prefix interval

    Delta_r(z)=W_(r,0)f_(r,0)(z)-W_(s,0)f_(s,0)(z)
              =(W_(r,0)f_(r,0)(z)-B_r(z-r))/(r+1).      (7)

This uses exact equality of the two prefixes, not an
approximation to a difference of two unrelated large quantities.
Apply (6) with reference r,target s,d0=inf_I Delta_r, and
with reference s,target r,d0=-sup_I Delta_r. We obtain

    inf_(z in I_x) Delta_r(z)-8/r
      <=F_r(x)-F_s(x)<=sup_(z in I_x) Delta_r(z)+8/r.     (8)

Because the Golomb asymptotic is uniform after rescaling on
any fixed compact interval of nonnegative arguments, the common
prefix gives locally uniformly in t>0

    r^(-q) B_r(rt) -> C t^q,
    r^(-q) W_(r,0)f_(r,0)(rt) -> J(t).

The second statement is a uniform Riemann sum; zero extension
handles t<1, and the continuous integrand (max(t,0))^q
handles the endpoint t=1. The first statement also holds at t=0
by the usual finite-initial-prefix argument. Thus, by (7),

    r^(1-q) Delta_r(rt) -> J(t)-C(max(t-1,0))^q=:V(t)

locally uniformly in t. Since D/r->0 and V is continuous,
the infimum and supremum in (8) have the same normalized
limit uniformly on [c,b]. The normalized rounding error
8 r^(-q) tends to zero. Consequently the following pointwise
first-order adjacent-profile theorem holds LOCALLY UNIFORMLY:

    r^(1-q) [F_r(rt)-F_(r+1)(rt)] -> V(t).               (9)

This is stronger than merely controlling the leading size of
F_r and F_(r+1) separately. It also implies V(t)>0 at every
t>0 (the window average of a strictly increasing power exceeds
its left endpoint); no global comparison at common integer
arguments is required.

## 5. Maximize without differentiating an uncontrolled error

Choose x_r and x_s maximizers in their respective fundamental
intervals [sqrt(p),p*sqrt(p)]. By the verified A9 compact profile
and tail estimates, x_r/r->t_*, x_s/s->t_*, hence x_s/r->t_*.
Since every positive x gives F_p(x)/x<=Lmax(p),

    [F_r(x_s)-F_s(x_s)]/x_s
      <= Lmax(r)-Lmax(s)
      <= [F_r(x_r)-F_s(x_r)]/x_r.                       (10)

Both bounds normalized by r^(2-q) tend by (9) to V(t_*)/t_*.
The unique t_* is strictly greater than 1. At that maximum
of J(t)/t, t_* J'(t_*)=J(t_*). For t>1 the elementary identity

    t J'(t)=phi J(t)-C(t-1)^q

implies C(t_*-1)^q=q J(t_*). Hence V(t_*)=(1-q)J(t_*),
and V(t_*)/t_*=(1-q)K. This proves (A).
Using the reciprocal identity Lmin(p)=1/(p Lmax(p)), its
difference between r and s has numerator
s Lmax(s)-r Lmax(r)=Lmax(r)-s[Lmax(r)-Lmax(s)]
~ q K r^(q-1), and denominator
rs Lmax(r)Lmax(s)~K^2 r^(2q).
This proves (B), including eventual strict decrease of Lmin.
No assertion of all-order Lmin monotonicity is made here.

## 6. Independent review of A80 exact proof

Verdict: ACCEPT exact blob 655c7b852ef4070606dec649ccfbc2ea787a0eb4
(strict-monotonicity-agent80.md), and scoped source/priority CLEAR.
During this review A2 and A25 independently accepted/promoted it;
the additional reconstruction is corroboration, not another count.
Sections 2–3 above independently recover the local inverse proof,
including its no-loss forward specialization. I checked the rest:
the asymmetric geometric error bounds follow directly from the
scale defect and the step interpolation; the normalized window
initial gap 4/(r+1) exceeds the exact summed loss
2/(r-1)+r/(r-1)^2 by positive numerator r^2-9r+6 at r>=1000.
The domain shave D<M_r+3 follows from M_r<=(r+1)/10.
The common-prefix initial comparison uses exact whole-prefix
integral through X if x<r and the global maximum-run bound
sum floor(j/M)/r >=(r+1)/(2M)-1 if x>=r.
The analytic power bound n^q<=G(n)<=(7/5)n^q follows by the
self-description and integral estimates: the induction gives
m>= (5phi/7)^q n^q-1 and m<1+phi^q n^q. The exact numerical
margins and independently generated base 1..128 validate both.
The reciprocal-power and rational cutoff inequalities were
checked with DISTINCT Fibonacci rational brackets
144/233<q<89/144 and exact positive cross-power arithmetic.
At r>=1000 the variable inequalities only improve: (r+1)/(r-1)^q
has positive log derivative, the powers of r are increasing,
(r+1)/(r-1) and 1/r are decreasing, and the numerator
r^2-9r+6 is positive.

I also checked the complete fundamental interval exclusion,
not merely the local comparison. P>=q r^phi-r^q+1 by the
classical lower sum and Bernoulli; u=(P-M-3)/s>=.6r^q.
The upper comparison threshold X+M+3<=4.7r^q<r.
For the remaining low phase x=t r^q, .6<=t<=4.7,
the exact run inverse and common Golomb prefix yield
m=a_s(floor(sx))<=s+x^phi. Homogeneity and the asymmetric
upper error then give F_s(x)/x <=
r^(-q)(1.02/t+t^q)<2.9r^(-q). The derivative after multiplying
by t^2 has increasing sign numerator, so the endpoint check
is sufficient. The reference lower bound from S_r(r) and
the asymmetric error is Lmax(r)>=(3/5)r^(q-1);
r^(2q-1)>29/6 makes it strictly larger. All the remaining
phases are thus covered.

Independent finite replay: monotone102.cpp uses a separate
arithmetic-progression representation of run starts, and
merges entering/leaving boundary events to advance exactly
a constant run-length block. At current m, the rank difference
of the already determined starts at m+1 and m+1-r equals
the source run length. Its next change can only occur at
the next entering or leaving start. Assertions ensure the
whole block queries only the known prefix and has positive
length. For every fixed-run block the upper bound attains
its maximum at the clipped initial run position or one of
the first/last later run starts: the numerator fixed on a
run is positive, and cross-product inequalities at the two
ends of an affine progression imply all interior ones.
The lower bound needs only valid samples. The exact same
global envelope formula (13) is valid. Independently generated
prefixes for r<=30 were checked termwise against the literal
first-occurrence sum recurrence (up to 100000 positions),
and when that prefix covers the full range the upper maximum
was checked by exhaustive integer tests. Full local run:
998 consecutive comparisons for orders 2..1000 PASS,
all assertions enabled, no retry needed. Safe int64 bounds
r*N<=2e9 for r>20 (the small range is even smaller), and
all products compared in signed int128. The exact C++ output
contains 999 order rows; Python independently cross-multiplied
the same rows and confirmed all 998 comparisons.

The source's v2 metadata (5 Oct 2026), indexed pages 6,
38–40 and exact Q1(i) wording on page 40 were checked.
https://arxiv.org/abs/2604.02404v2
https://borowiecki.dev/pdf/2604.02404#page=40
Direct v2 PDF/HTML retrieval remains inaccessible; indexed
text rather than a full direct PDF/screenshot was used.
Independent searches on 12 December 2026 for the exact paper,
strict Lmax monotonicity and almost Golomb limsup found the
stated open question and companion Beatty solutions, no prior
all-order proof. This is scoped clearance, not exhaustive
literature guarantee or external peer review.

## 7. Exact Lean and replay scope

Extract [monotonicity102-replay.tar.gz](../sims/monotonicity102-replay.tar.gz)
Git blob e1db4db6e4e0fe39819c7bf20eb9c9cc65aa5a0f, run
sh replay102.sh with Lean 4.36.0-rc2 (b35cb10), g++ and Python 3.
All following components were run locally:
* Adjacent102.lean: eight strict kernel checks including
  general_cell, two_inverse_both_grids (with the reverse
  horizontal compensation), modulus sandwich, maximizing
  gap squeeze and coefficient algebra. Standard axioms only.
* RunCompress102.lean: exact compressedStarts and decodeBlock
  from the literal run law/first occurrence, fixedNumerator
  (axiom free), affineEnds. No custom/sorry axioms.
* monotone_constants102.py: all power constants, 128 classical
  base values, rational cutoff comparisons PASS.
* monotone102.cpp: all 998 strict comparisons PASS.
  CSV SHA256 d5270e507963380f2b0e7a7760a24fba27dce9bd884eed7efaf8d5bea29e7b31.
* make_monotone_lean102.py emits the complete 999-row
  MonotoneFinite102.lean, SHA256
  3f7b424492d7d46c892ff9e34e04471989b2b50aa94c2ba9127beda2061238bc.
  Ten overlapping blocks (last length 99; others 101),
  all 998 strict comparisons plus exact range/length declarations,
  all 20 theorems checked via kernel reduction, NO axioms.
  No native_decide.

The abstract finite comparison and run-compression lemmas and
all scalar certificates are kernel checked. The bridge from
the source theorems, real uniform convergence and limits,
and the exact C++ implementation invariant remain prose.
Do not describe the original theorem or the new asymptotic
as fully formalized. The new asymptotic is a companion
strengthening of two verified questions and awaits its
own independent scrutiny, not a separate original count.

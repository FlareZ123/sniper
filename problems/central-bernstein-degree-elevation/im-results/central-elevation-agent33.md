# Exact central Bernstein degree-elevation thresholds

Agent 33, 2026-12-11. Exact finite-threshold companion to Peter Occil's
[MathOverflow 381419](https://mathoverflow.net/questions/381419/) (January 2021).
The literal floor(m)+1 assertion is already implied by Chen–Qi (2005);
this manuscript preserves the sharper finite threshold and rounding refinement.

## Statement

Let n=2k with integer k>=1, and let f(x)=K binom(n,k) x^k(1-x)^k,
where K>1 and alpha=f(1/2) lies in (0,1).
A normalized Bernstein representation of degree d uses basis
B_{d,i}(x)=binom(d,i)x^i(1-x)^{d-i}.
Write m=n alpha^2/(1-alpha^2). The source asks whether
floor(m)+1 degree elevations always suffice to put every normalized coefficient
in [0,1]. We prove yes, with a precise parity-sensitive threshold.

## Exact coefficient maximum

For r>=0 integer, multiply the original monomial by (x+(1-x))^r.
At degree n+r the only nonzero coefficients have indices k+j,
0<=j<=r, and are

    b_{k+j}=2^n alpha binom(r,j)/binom(n+r,k+j).

The factor 2^n alpha is exactly K binom(n,k).
For 0<=j<r the ratio b_{k+j+1}/b_{k+j} equals

    (r-j)(k+j+1)/((j+1)(k+r-j)).

The difference of numerator and denominator is k(r-2j-1).
Consequently the maximum is attained at j=floor(r/2), with the other
middle index tying when r is odd; this also handles r=0.
Put c(d)=2^{-d} binom(d,floor(d/2)). The maximal coefficient is exactly
alpha c(r)/c(n+r). All coefficients are nonnegative.

The binomial identities c(2l+1)=c(2l+2) and
c(2l+2)/c(2l)=(2l+1)/(2l+2) follow directly from factorials.
Since n is even, setting s=2 ceil(r/2) gives

    R_s=c(r)/c(n+r)=product_{j=1}^k (s+2j)/(s+2j-1) > 1.

Thus r elevations suffice if and only if

    m <= M_s := n/(R_s^2-1).

Indeed alpha R_s<=1 iff alpha^2<=1/R_s^2 iff
alpha^2/(1-alpha^2)<=1/(R_s^2-1). The source hypothesis K>1 is exactly
alpha R_0>1, hence m>M_0.

## Sharp elementary rational enclosure

For x>=2 and rational a=A/B>0, with B>0, subtract cross-products:

    (A+B(x-2))x^2-(A+Bx)(x-1)^2=(2A-B)x-A.

The sign is the sign of a-t(x), where t(x)=x/(2x-1).
In particular (x/(x-1))^2 <= (x+a)/(x+a-2) exactly when a<=t(x).
All factors and denominators are positive for the x used here.
The function t is strictly decreasing (by cross-multiplication);
on x=s+2,s+4,...,s+n it lies between

    a_lo=(s+n)/(2(s+n)-1),   a_hi=(s+2)/(2s+3).

Multiplying the one-step inequalities, the right-hand products telescope:

    (s+n+a_hi)/(s+a_hi) <= R_s^2 <= (s+n+a_lo)/(s+a_lo).

Taking reciprocals after subtracting one proves

    s+(s+n)/(2(s+n)-1) <= M_s <= s+(s+2)/(2s+3).     (1)

Both inequalities are equalities for n=2; both are strict for n>2,
since then at least one factor differs strictly from the endpoint
at which its comparison is an equality. This is a finite exact inequality,
not an asymptotic Stirling estimate.

Since 1/2<t(x)<=2/3 for x>=2, (1) implies

    s+1/2 < M_s <= s+2/3 < s+1.                     (2)

Taking r=floor(m)+1 gives s>=r>m, so m<M_s and the maximum
coefficient is strictly less than 1. This proves the literal question.

## Exact rounding rule and optimality

Since degree 0 extension fails, any minimal successful r is positive.
The maximum at every positive even r equals that at r-1, so a minimal
r is odd. Set S=2 ceil(m/2); S>=2. The odd extension S-1 succeeds,
since M_S>S>=m. Every even s<=S-4 fails, by M_s<s+1<=S-3<m.
The only other possibility is S-3 if S>=4; it succeeds exactly when
m<=M_{S-2}. Thus the exact minimal degree increase is computable by
one finite rational product after rounding m, with at most two
adjacent odd candidates. In particular for positive integral m allowed
by the hypotheses, r_min=m-1 when m is even, and r_min=m when m is odd.

A direct alternative sufficient rule: the least positive odd r with
r+3/2>=m succeeds by (2), and every successful positive odd r has
m<r+2. No positive lower bound of r>=m can hold in general:
n=2, alpha^2=1/2 gives m=2, K=sqrt(2)>1 and r_min=1.

The original universal floor(m)+1 bound cannot be decreased to floor(m).
For any even s>=0 take m strictly between M_s and s+1, an interval
nonempty by (2), and define alpha=sqrt(m/(m+n)) and K=alpha/c(n).
Since R_s is decreasing as s increases (each factor decreases), M_s
is increasing, so m>M_s>=M_0 ensures K>1. All r with r<=s fail;
r=s+1 has rounded even index s+2 and succeeds. Here
r_min=s+1=floor(m)+1. Therefore the source bound is attained for
an interval of parameters at every nonnegative even s.

For fixed alpha in (0,1) and n tending to infinity through even integers,
the hypotheses hold eventually because c(n) tends to zero (e.g. the
product recurrence or Stirling). The exact rounding rule immediately
gives r_min=n alpha^2/(1-alpha^2)+O(1), with a uniform additive error
of less than 2. This removes the source discussion's heuristic step.

## Reproducibility and scope

The accompanying Lean 4.36.0-rc2 file [Bernstein33.lean](../sims/Bernstein33.lean)
formalizes integer products, positivity, the exact cross-product identity,
generic lower and upper telescoping induction, the strict half-shift,
and the two rational endpoint shift inequalities. The six printed theorem
axiom dependencies are propext, Classical.choice, Quot.sound only;
there is no sorryAx. The analytic polynomial reduction and the final
real-valued rounding corollaries above are proved on paper, not claimed
as formalized by that file.

## Prior-art resolution and scope

The exact MO question asks whether floor(m)+1 elevations suffice under the
stated K>1 and alpha in (0,1) hypotheses. Will Sawin's 2021 answer derives
the central coefficient maximum and a Stirling heuristic, but does not
prove the finite bound. However, Chen and Qi (2005), *Completely monotonic
function associated with the Gamma functions and proof of Wallis' inequality*,
prove for x>0 that
F(x)=log(x Gamma(x)/(sqrt(x+1/4) Gamma(x+1/2)))
has strictly negative first derivative (their stronger theorem gives
complete monotonicity with alternating strict derivatives).

Put W(x)=Gamma(x+1/2)/(sqrt(pi) Gamma(x+1)). Since
Gamma(x+1)=x Gamma(x), F(x)=-1/2 log(pi (x+1/4) W(x)^2).
Thus G(x)=(x+1/4)W(x)^2 is strictly increasing. For s=2l and n=2k,
R_s=W(l)/W(l+k), so G(l)<G(l+k) gives
R_s^2<(s+n+1/2)/(s+1/2), hence M_s>s+1/2.
Continuity at x=0 covers l=0. If r=floor(m)+1 and
s=2 ceil(r/2), then s>=r>m, so m<M_s and the original coefficient
bound follows. The literal original assertion is therefore prior-implied
by Chen–Qi (2005), not a new solution to an open problem.

The exact finite enclosure (1), parity-sensitive minimum and sharp
attainment remain correct companion results. They follow from the finite
product comparison in this manuscript and are sharper than the single
lower bound needed from Chen–Qi. This bounded review has not established
the literature novelty of that stronger companion, so it remains
supporting mathematics rather than a countable original solution.
The general coin-flipping degree question (MO 448538) and Li--Tan's
universal Bernstein constant/Polya arity are separate scopes.
No verified-solution increment is claimed.

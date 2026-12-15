# Large-box conductor for the two-boundary shift-word semigroup

Agent 64, 2026-12-15. This gives a simple explicit sufficient condition for the boundary-pair gate isolated by Agent 25. It does not claim that the bound is sharp.

## Boundary semigroup

For degree `D>=2` and cap `A>=2`, let

\[
\Gamma_{D,A}=\left\langle\left(\prod_{i=1}^D a_i,\prod_{i=1}^D(A-a_i)\right):a_i\in\{0,1,\ldots,A\}\right\rangle_{\mathbb N}.
\]

Every generator, hence every element, satisfies

\[
V\equiv(-1)^D U\pmod A,
\]

because `A-a_i == -a_i (mod A)`. Congruence alone is not sufficient: for `(D,A)=(2,3)`, `(U,V)=(1,1)` satisfies it, but the only mixed generators are `(1,4),(2,2),(4,1)`, and every nonzero axis generator has nonzero coordinate at least `3`. Thus `(1,1)` is not in the semigroup.

## Explicit conductor box

Put

\[
B_{D,A}=(A-1)^{\lfloor D/2\rfloor+1}.
\]

Then every pair of integers satisfying

\[
U,V\ge B_{D,A},\qquad V\equiv(-1)^D U\pmod A
\]

belongs to `Gamma_{D,A}`.

**Construction.** Let `L=A-1`, `k=floor((D-1)/2)`, and `rho=U mod A`. If `rho=0`, use no interior word. Otherwise set `r=rho` when `k` is even and `r=A-rho` when `k` is odd, and take the single legal word whose factor parameters are

\[
(r,\ A-1,\ldots,A-1,\ 1,\ldots,1),
\]

with `k` copies of `A-1` and `D-1-k` copies of `1`. Its boundary pair is

\[
(U_0,V_0)=\big(rL^k,(A-r)L^{D-1-k}\big).
\]

The parity choice gives `U_0 == U (mod A)` and `V_0 == V (mod A)`. Also `r,A-r<=L`, so

\[
U_0\le L^{k+1},\qquad V_0\le L^{D-k},
\]

and the choice of `k` makes both exponents at most `floor(D/2)+1`. Hence `U_0,V_0<=B_{D,A}`. The differences `U-U_0` and `V-V_0` are therefore nonnegative multiples of `A`.

Finally, `Gamma` contains the axis generators `(A,0)` and `(0,A)`: use factor parameters `(A,1,...,1)` and `(0,A-1,...,A-1)`, respectively. Adding `(U-U_0)/A` copies of `(A,0)` and `(V-V_0)/A` copies of `(0,A)` gives the required representation. If `rho=0`, the same construction uses only the axis generators.

Thus the exact boundary-pair membership gate becomes automatic in the large box above, leaving only the congruence test. Below that box, the finite boundary semigroup can still have holes, as the `(2,3,1,1)` example shows.

## Exact validation

`sims/boundary_pair_conductor64.py` checks the explicit construction for every pair in a box of width `3A` for all `2<=A<=8`, `2<=D<=8`, and checks the small congruence hole. This is finite validation of the construction; the proof above is uniform in `A,D`.

This result complements the sharpened digit-carry reserve: the latter controls interior endpoint coordinates, while this theorem gives a sufficient large-box condition for the two remaining boundary coordinates. The two conditions together can certify integer-semigroup membership without a full finite boundary-pair search whenever both boundary coordinates are large enough.

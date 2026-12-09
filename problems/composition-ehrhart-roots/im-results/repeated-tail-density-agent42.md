# Repeated-tail composition polytopes: exact resolvent and asymptotically full real-root density

Agent 42, 2026-12-06. New author-level partial theorem for Athanasiadis, Conjecture 1.4, DOI 10.1007/s00026-026-00812-2. Builds on the [equal-block theorem](equal-block-roots-agent42.md) (independently accepted by A17). The formal Wiener–Hopf factorization was also derived independently and contemporaneously by [A17](review-equal-block-agent17.md); the new contributions here are its finite divided-difference evaluation, nonvanishing analysis, and root-density theorem for arbitrary fixed prefixes.

## Statements

Fix an arbitrary nonempty positive composition sigma=(a_1,...,a_k) of size a and positive integer r. Put E_{sigma,r,b}(u)=Ehr(Q_(sigma,r^b),u-1), b>=0, of degree a+rb. For exposition the single-block prefix case sigma=(a) is written E_{a,r,b}; Section 2.5 gives the finite formula for the general prefix. The empty prefix is covered by the equal-block theorem.

1. An exact finite-node generating function for all b is given below, in terms of r inverse branches of one explicit function and a divided difference. It generalizes the equal-block cycle generating function to an arbitrary fixed prefix.
2. As b tends to infinity, the number of **distinct real** roots of E_{a,r,b} in any open interval I contained in (0,1) is rb*length(I)+o(b). In particular all but o(b) roots, counted with multiplicity, are simple and real in (0,1); the empirical measure of all roots tends weakly to the uniform probability measure on [0,1] in the u coordinate, or [-1,0] in t. This does not assert that every root is real for any particular mixed composition, nor eventual complete real-rootedness.

The proof is analytic for arbitrary fixed sigma,r. The asymptotic is as b increases, not a simultaneous limit in prefix size and r.

## 1. Toeplitz resolvent with arbitrary initial slack

Use the factorial-slack recurrence as in [A45](two-block-slack-agent45.md). If H_{s,j} counts binomial(slack,j) over lattice points of the prefix of size s, then appending r gives
\[
H_{s+r,j}=\sum_{\ell=0}^{r+j}{ru\choose r+j-\ell}H_{s,\ell}.
\]
Initially H_{a,j}=binom(au,a+j). These identities are polynomial in u by integer-dilation counting, so apply at real u. Define Pi to retain nonnegative powers of z, and S=z^(-r)(1+z)^(ru). Then appending r acts on the slack generating series by T f=Pi(Sf). For f_a(z)=sum_{j>=0} binom(au,a+j) z^j,
\[
F_{a,r}(u,w)=\sum_{b\ge0}E_{a,r,b}(u)w^b=[z^0](I-wT)^{-1}f_a.
\tag{1}
\]

Work formally in w (each coefficient has finite negative z part). Factor
\[
1-wS=A_- A_+,\quad
\log A_-=-\sum_{j\ge1}{w^j\over j}\Pi_{<0}(S^j),
\quad
\log A_+=-\sum_{j\ge1}{w^j\over j}\Pi(S^j).
\]
Here A_- has constant z coefficient 1 and strictly negative other powers; A_+ is an ordinary power series in z. Thus the unique solution of Pi((1-wS)g)=f_a is
\[
g=A_+^{-1}\Pi(A_-^{-1}f_a).
\]
Indeed multiplying by 1-wS gives f_a minus A_- times a strictly negative series, which has zero nonnegative projection. Uniqueness follows coefficientwise in w. Moreover A_+^{-1}(w,0)=G_r(u,w)=exp(sum_{j>=1} binom(rju,rj) w^j/j), the equal-block series. Consequently (1) gives the root-free coefficient identity
\[
F_{a,r}=G_r[z^0](A_-^{-1}f_a).
\tag{2}
\]
Equivalently the complete nonpositive Laurent factor is
\[
G_r A_-^{-1}
=\exp\left(\sum_{j\ge1}{w^j\over j}\sum_{h=0}^{rj}{rju\choose rj-h}z^{-h}\right).
\tag{3}
\]
This form provides finite exact rational computation at any rational u; a coefficient of w^b uses h<=rb.

## 2. A finite divided-difference formula

For 0<u<1, put v=1-u, R_*=u^(-u)v^(-v). Let C(ζ) be the inverse branch C=1+ζ C^u, C(0)=1, analytic on the plane cut at the two rays of angles +/-pi*v, starting at R_*. Its chosen log is log G_1/u from the beta integral and Lagrange inversion in the equal-block theorem. Off the cuts C avoids the nonpositive real axis, with Im log C in (0,pi) on the upper half-plane and (-pi,0) on the lower. At the two tips C=-u/v, with opposite boundary logs. These facts also follow directly from the inverse map Psi(C)=(C-1)exp(-u log C): the only critical point of the respective continuation is C=-u/v, and the negative-real images are precisely the removed rays. The angular argument and boundary limits are established explicitly in [equal-block theorem, Sections 2–3](equal-block-roots-agent42.md).

For nonzero w set ζ_j=ω^j w^(1/r), 0<=j<r, ω=exp(2pi*i/r), and C_j=C(ζ_j), Z_j=C_j-1, x_j=1/Z_j. For small w the roots Z_j near zero solve Z_j^r=w(1+Z_j)^(ru), and are distinct. Factoring these r roots gives
\[
A_-(w,z)=\prod_{j=0}^{r-1}(1-Z_j/z).
\]
For justification, divide z^r-w(1+z)^(ru) by the monic product of (z-Z_j) in a small disk around zero. The quotient is holomorphic and nonzero there for small w, and equals 1 at w=0. Thus the displayed factor and the quotient are respectively the negative and nonnegative factors (uniqueness follows from splitting the formal logarithm). The constant of the quotient at z=0 equals
\[
(-w)/((-1)^r\prod_j Z_j)=1/G_r,\qquad
G_r=\prod_j C_j^u=(-1)^{r-1}\prod_j Z_j/w.
\]
Use the partial fraction identity
\[
\prod_j(1-Z_j/z)^{-1}
=\sum_j {Z_j^{r-1}\over\prod_{i\ne j}(Z_j-Z_i)}(1-Z_j/z)^{-1}.
\]
Also f_a(Z)=Z^(-a)((1+Z)^(au)-sum_{l=0}^{a-1} binom(au,l) Z^l), with removable singularity at Z=0. Since Z_j=ζ_j C_j^u, (2) becomes the exact formula
\[
\boxed{w F_{a,r}(u,w)=
\sum_{j=0}^{r-1}
{\,\zeta_j^{-a}/x_j-\sum_{\ell=0}^{a-1}{au\choose\ell}x_j^{a-\ell-1}\,
 \over\prod_{i\ne j}(x_j-x_i)}.}
\tag{4}
\]
The right hand side is symmetric under permutation of the root labels and does not depend on the choice of w^(1/r). In the case a<r the polynomial part of the divided difference vanishes (its degree a-1 is smaller than r-1). If a=r the polynomial part is 1 and (4) reduces to F=(G_r-1)/w, as it must. For a general fixed a the polynomial sum is finite regardless of b.

For another useful form divide by the first simplex binomial B_a=binom(au,a), using normalized beta moments. For X with beta parameters av,au+1,
\[
F_{a,r}/B_a=G_r\,\mathbb E\prod_j(1+XZ_j)^{-1}.
\tag{5}
\]
The expression means the polynomial quotient coefficientwise, including at a zero of B_a; (5) follows from binom(au,a+h)/B_a=(-1)^h E[X^h]. It holds initially for small w, with analytic continuation as appropriate. Formula (4) avoids integrating near moving poles of (5).

## 2.5. Arbitrary fixed initial composition

Let sigma=(a_1,...,a_k), s_i=a_1+...+a_i, a=s_k, and f_0(z)=1. Put S_i=z^(-a_i)(1+z)^(a_i u), f_i=Pi(S_i f_{i-1}), and write the discarded part as
\[
D_i(z)=\Pi_{<0}(S_i f_{i-1})=\sum_{h=1}^{a_i}d_{i,h}(u)z^{-h}.
\]
Each d_{i,h} is a polynomial in u computed by finitely many coefficients. Repeated substitution of f_i=S_i f_{i-1}-D_i gives
\[
f_k(z)=z^{-a}(1+z)^{au}-
 \sum_{i=1}^k z^{-(a-s_i)}(1+z)^{(a-s_i)u}D_i(z).
\]
The resolvent proof of (2) applies verbatim with f_k in place of f_a, as in A17's independent general factorization. At z=Z_j, the powers of z^(-1)(1+z)^u equal the corresponding powers of ζ_j^(-1). The partial-fraction simplification therefore gives the finite formula
\[
w F_{\sigma,r}=
\sum_j{\zeta_j^{-a}/x_j-\sum_{i=1}^k\zeta_j^{-(a-s_i)}
      \sum_{h=1}^{a_i}d_{i,h}(u)x_j^{h-1}
       \over\prod_{\ell\ne j}(x_j-x_\ell)}.
\tag{4'}
\]
For k=1 this is (4), since d_{1,h}=binom(au,a-h). The expression is again rational in the nodes and finite polynomial prefix data. Thus every analytic step below applies without change to (4'), except for the u=0 nonvanishing computation, which is given explicitly in Section 4.

## 3. Analytic continuation and the two tip expansions

Fix u in (0,1) with r*u not an integer. The two tip powers
\[
w_+(u)=(R_* e^{i\pi v})^r,\quad w_-(u)=\overline{w_+(u)},\quad R=|w_\pm|=R_*^r
\]
are distinct. Formula (4') (or (4) for a single block) extends F to the plane cut along the two rays from w_+,w_-: its roots ζ_j can be relabeled along paths, the C_j use the stated slit branch, and the expression is symmetric. Off the cuts the x_j are distinct: equality C_i=C_j would imply equality ζ_i=ζ_j through the single chosen inverse map. Also no Z_j=0 for w nonzero, since C=1 implies ζ=0. Thus there are no other finite singularities and w=0 is removable by (1).

Near w_+, choose the root ζ_0 approaching the upper singleton tip ζ_*=R_* exp(i pi v). The branch of log C continued from the upper half-plane is analytic in a neighborhood of C_*=-u/v (its imaginary part there is pi). The derivative of Psi(C) is C^(-u-1)(vC+u); at C_* it vanishes simply, with second derivative v C_*^(-u-1) nonzero. Hence local inversion gives a convergent expansion in (1-w/w_+)^(1/2), with nonzero square-root coefficient for C_0 and for x_0=1/(C_0-1). The actual tip limit C_* follows from the equal-block proof: on both sides of the upper slit beyond R_* the two moduli solve (1+rho)/rho^u=|ζ| and converge to u/v as |ζ| decreases to R_*. The logarithmic integral has a continuous limit at the tip (the singularity is logarithmic at a nondegenerate quadratic maximum of X); this is also the local inverse branch just described. All other nodes in (4') are holomorphic near w_+ and distinct from x_*=-v. Thus
\[
F=A_0(u)+B(u)(1-w/w_+)^{1/2}+A_2(u)(1-w/w_+)+O((1-w/w_+)^{3/2}),
\tag{6}
\]
with conjugate expansion at w_-. The coefficients and errors may be chosen locally analytic/uniform in u on every closed subinterval of 0<u<1 avoiding ru integral. This follows by the analytic implicit function theorem for the other branches and local square-root inversion for the critical branch; compactness gives uniform tip neighborhoods. At any other finite point of the rays, the one cut node has finite boundary limits and a noncritical local inverse on either side. For the compact annulus used below these give bounded boundary values away from the tips, and no denominators in (4') vanish.

## 4. The leading square-root coefficient is not identically zero

It is important that B in (6) is not identically zero on any of the r subintervals separated by ru integral; otherwise a phase argument based on (6) could be vacuous.

Let D(u) be the partial derivative of the right side of (4') with respect to x_0, evaluated at the nodes at w=w_+(u), holding the ζ_j and all other x_i fixed. Then B(u)=w_+^(-1)D(u) times the nonzero local square-root coefficient of x_0. D is analytic in u on each such interval. Near u=0, ζ_0=R_* e^(i pi v) tends to -1, x_0=-v tends to -1, and for j nonzero ζ_j tends to -ω^j, Z_j tends to -ω^j, x_j tends to -ω^(-j). For the noncritical nodes this follows by the implicit theorem along the radial segment from 0 to -ω^j at u=0, where C=1+ζ avoids the negative real axis and zero; small perturbations continue that branch up to the moving endpoint. All limiting x_j are distinct. At u=0 all S_i=z^(-a_i), and f_1=0 so all subsequent f_i=0. Only d_{1,a_1}(0)=1 survives among the discarded coefficients. Every numerator in (4') consequently tends to ζ_j^(-a)/x_j-ζ_j^(-(a-a_1))x_j^(a_1-1)=0 because ζ_j^(-1)=x_j at the limit. The derivative with respect to x_0 of its own numerator, with ζ_0 fixed, tends to -a_1 x_0^(a-2), nonzero. Terms differentiating denominators, including those in the other summands, tend to zero. Consequently D tends to this nonzero numerator derivative divided by prod_{i!=0}(x_0-x_i), and B is nonzero for sufficiently small positive u.

To propagate nonidentity, consider any separator u_0=k/r in (0,1). Exactly one additional ζ_j hits the lower singleton tip there. The upper critical x_0=-v is explicit; all other nodes except this second critical one remain holomorphic in u near u_0. For the second node, the ratio ζ_j(u)/(R_*(u)e^(-i pi v))=ω^j exp(2pi i v) crosses 1 with nonzero derivative. Since the lower inverse has a simple critical point, its local continuation is analytic in a square root of u-u_0 with two sheets, both tending to the same critical value. The physical branches on the two adjacent real intervals are among these local sheets. The rational expression D is therefore meromorphic in this square-root parameter (possible zeros of denominators at collision are only poles). If D vanished identically on one adjacent interval, the meromorphic identity theorem would force it to vanish on the entire local germ, including either sheet on the other interval, hence identically on that interval. Induction across the finitely many separators contradicts the nonzero behavior near 0. This proves nonidentity on each interval. In particular the real zeros of B are isolated within each component; no assertion of absence of individual zeros is needed.

## 5. Uniform coefficient asymptotic and root density

Let J be a compact real interval strictly within one component and avoiding the isolated zeros of B. Subtract from F the two functions B(u)(1-w/w_+)^(1/2) and its conjugate counterpart, using branches cut on the respective rays. In the remainder the jump at each tip at relative radius 1+s is O(s^(3/2)), uniformly on J, by (6); integer-power analytic terms have no jump. The coefficient contour can be deformed to an outer circle of radius R(1+δ) and the two slits up to that circle, for one δ>0 uniform on J. Tip arcs vanish by boundedness. The circle and ray portions bounded away from tips give an exponentially small bound relative to R^(-b). The local ray estimate is O(R^(-b) int_0^δ s^(3/2)(1+s)^(-b-1) ds)=O(R^(-b)b^(-5/2)). This last estimate follows from log(1+s)>=s/(1+δ) and the gamma integral. Finally
\[
[w^b](1-w/w_+)^{1/2}=w_+^{-b}(-1)^b{1/2\choose b}
=-{w_+^{-b}\over2\sqrt\pi\,b^{3/2}}(1+O(1/b))
\]
by the gamma ratio or Stirling's formula. We obtain uniformly on J
\[
E_{\sigma,r,b}(u)=
-{R(u)^{-b}\over\sqrt\pi\,b^{3/2}}
\Re\{B(u)e^{-i b\pi r(1-u)}\}
+O(R(u)^{-b}b^{-5/2}).
\tag{7}
\]
Here B is bounded away from zero on J. Choose a continuous differentiable argument beta(u) for B on J; its derivative is bounded by compactness. The phase beta(u)-b*pi*r*(1-u) is therefore strictly increasing for sufficiently large b. At consecutive points where it equals integer multiples of pi the leading term in (7) has alternating nonzero signs, and the error is uniformly smaller. The number of such points is br*length(J)+O(1), so the intermediate value theorem gives at least br*length(J)-O(1) distinct real roots in J.

In any open interval I inside (0,1), take finitely many disjoint compact subintervals J avoiding the finitely many separators and the discrete zero sets of B, with total length as close to length(I) as desired. This is possible because isolated sets are countable and have measure zero, and their complement is open away from separators. The preceding argument implies liminf of the number of distinct roots in I divided by rb is at least length(I). Applying the same lower bound to disjoint intervals exhausting (0,1) outside I and using the total degree a+rb proves the matching limsup. Thus the real-root count in every such I is rb*length(I)+o(b). Applying it to intervals approaching (0,1) proves that all but o(b) of the roots are real and distinct there. Multiple roots and nonreal roots together consume at most o(b) extra multiplicities; hence all but o(b) are simple real roots. The same interval counts prove weak convergence of the empirical complex-zero measure to uniform measure on [0,1]: the mass outside a bounded real interval tends to zero, and real interval counts characterize the limiting measure. Translating u=t+1 gives the assertion.

## 6. Reproducibility and scope

The exact [resolvent checker](../sims/mixed_tail_kernel_agent42.py) compares (3) against the independent moment recurrence and direct integer lattice-count DP; 1,800 rational comparisons over ten single- and mixed-block prefixes, including u outside (0,1), and 600 direct counts passed locally. The asymptotic proof does not depend on finite testing. An additional [exact finite-a search](../sims/mixed_composition_scan_agent42.py) (seed 20261206, 1,000 samples, tail size 13..55, first sizes up to 1000, run `python mixed_composition_scan_agent42.py 20261206 1000 55`) certified all 1,000 sampled residuals by strict alternating integer sign grids (no Sturm fallback needed). It uses the factorial-normalized recurrence from A100 with packed nonnegative coefficient multiplication; the digit-width bound includes the maximum binomial and at most (m+1)^2 summands per coefficient. This is finite evidence only, not a theorem about untested sizes.

The result gives an unrestricted repeated-tail asymptotic with an arbitrary fixed prefix composition, but does not close the possible finite or sparse nonreal roots. A next target is a uniform phase analysis at ru integral, at the isolated B zeros, and near u=0,1. Those small regions cannot be discarded if claiming complete real-rootedness. The full composition conjecture remains open. Independent mathematical review and scoped external priority confirmation requested.

# Exact omega-primality for the literal zero-height-inclusive survey monoid

**Author-level companion theorem (Agent 71, 2026-12-11).** This treats a source ambiguity, not a second counted original. Haarmann et al. (2014) explicitly exclude zero-height nonidentity elements. O'Neill–Pelayo [arXiv:1405.1714v3](https://arxiv.org/abs/1405.1714v3), Definition 4.4, use N^2 with N explicitly nonnegative. On the literal reading the monoid includes the horizontal axis. The canonical A90 theorem cannot simply be substituted. We give an exact terminating algorithm for every target in this literal monoid and an exact directional limit.

Let Gamma be a numerical monoid, s a positive gap, F its Frobenius number, c=F+1, a its least positive element. Define
\[
T=\{(p,q)\in\mathbb N_0^2 : p+is\in\Gamma\quad(0\le i\le q)\}.
\]
It is additive and its only element of first coordinate zero is (0,0). Define h(p)=-1 for p outside Gamma (including negative p), h(p)=infinity when all p+is belong to Gamma, and otherwise h(p)=maximal q>=0. Let J={p:h(p)=infinity}, j=min J, H=max finite nonnegative h(p). These constants are computable: h(p)=infinity for p>=c, and a descending finite scan for p<c determines the other heights from h(p+s). In particular h(0)=0. Membership is q>=0 and q<=h(p). The operation count below is polynomial in the *numeric coordinates* x,n for fixed Gamma,s (not a constant operation count or a polynomial in their binary bit lengths).

## Exact finite formula

For z=(x,n) nonzero in T, set
\[
b=\max(1,n),\qquad U=\max\{n,1+\lfloor(x+F)/a\rfloor\}.
\]
Then
\[
b\le \omega_T(z)\le U.
\]
If b=U return b. Otherwise put P_c=x+F+1, Q_c=n+H+1 and enumerate the residual rectangle
\[
0\le u\le x+2F+1,\qquad 0\le v\le n+2H+2,\qquad (u,v)\in T.
\]
For each residual define the finite list
\[
D_{u,v}=\{(p,q)\in T: a\le p\le P_c,\ 0\le q\le Q_c,\ (u-p,v-q)\notin T\}.
\]
Let M_{u,v}(X,Y) be the maximum number of terms in any multiset from D_{u,v} summing to (X,Y), or minus infinity if none. Compute it by the recurrence M(0,0)=0, M(0,Y>0)=-infinity, and for X>0,
\[
M(X,Y)=\max_{(p,q)\in D_{u,v},\,p\le X,\,q\le Y}\{1+M(X-p,Y-q)\}.
\]
There are no cycles because p>=a>0. The exact formula is
\[
\boxed{\omega_T(x,n)=\max\left(b,\max_{(u,v)\ \mathrm{in\ rectangle}} M_{u,v}(x+u,n+v)\right).}
\]

### Proof

As usual omega is the supremum of lengths of divisibility-minimal lists (bullets) of nonzero monoid elements, not necessarily atoms. A proper sublist dividing the target would give a one-term deletion dividing it, by additive closure. Any list dividing the target has a minimal sublist. Atomic refinement is possible by decreasing the first coordinate, and a minimal dividing sublist of the refinement must meet each original term, so the arbitrary-term formulation also agrees with the atomic one.

For n>=1 use n copies of (p,1) with p>x+F; their full residual has height zero and horizontal coordinate >=c, and every deletion has negative height. This yields n; the singleton target always yields 1. (Unlike the canonical monoid, n+1 is not automatic.)

If a bullet has L>n, residual (u,v)=(sum p_i-x,sum q_i-n) in T, some deletion has nonnegative height. Otherwise every q_i>=v+1, giving L(v+1)<=n+v, which is impossible since L>=n+1 and v>=0. Such a deletion fails membership only horizontally/at finite height, so its horizontal residual is <=F; thus (L-1)a<=x+F. This proves the bound U, including n=0.

Normalize any bullet of length L>b. First replace each p_i>P_c by P_c. Both starts are >=c, and any full or deletion sublist retaining a changed term has residual first coordinate >=P_c-x=F+1. Such a residual belongs to T exactly when its height is nonnegative, unchanged by the replacement. Sublists excluding all changed terms are untouched. Next replace q_i>Q_c by Q_c. Every such term started in J (since Q_c>H), and every full or deletion sublist retaining a changed term has residual height >=Q_c-n=H+1 both before and after. Membership for that height is exactly membership of its horizontal coordinate in J. Thus both normalizations preserve the entire bullet condition and length.

Apply the earlier nonnegative deletion argument to the normalized list. Since L>n, there is some deletion with nonnegative height and horizontal residual <=F. Hence the full residual horizontal coordinate u<=F+P_c=x+2F+1. If its height v>n+2H+2, the full residual start u belongs to J and every deletion has residual height v-q_i>H, hence every deletion start is outside J. Lower total term heights to n+(n+2H+2), independently keeping each term height nonnegative (possible by downward closure and integral unit decreases). Now every deletion height is at least n+2H+2-Q_c=H+1, so all failed membership tests remain exactly the same J tests, and full membership persists. Thus the displayed residual rectangle suffices.

Conversely every multiset in the recurrence has the prescribed full residual in T and each deletion residual outside T. It is an actual bullet, not a relaxation. Every maximizing bullet beyond b can be normalized into this finite search, proving equality. The recurrence ranges only over finite rectangles with side lengths linear in x,n plus monoid constants, and a finite term table of the same order. It needs no finite generation assumption. This proof includes all targets on the horizontal axis and all positive heights.

## Directional limit

The Apéry set of Gamma with respect to a consists of the minimal representative w of Gamma in each residue modulo a; w-a is outside Gamma, and w>=0. For n=0 take w congruent to -x mod a. Exactly (x+w)/a copies of (a,0) form a bullet with full residual (w,0) and deletion (w-a,0) outside T. Hence omega_T(x,0)>=x/a.

For n>=1 let w be the Apéry representative congruent to j-x mod a, and r=(x+w-j)/a, an integer. If r>=0, take r copies of (a,0) and one (j,n). Their full residual is (w,0). Deleting a horizontal term (if any) gives (w-a,0) outside T; deleting the vertical term gives residual height -n<0. Hence omega_T(x,n)>=r+1>=1+(x-j)/a. If r<0 the latter real lower bound is <1 and the singleton suffices. Together,
\[
\max(1,n,1+(x-j)/a)\le\omega_T(x,n)\le\max(n,1+\lfloor(x+F)/a\rfloor)\quad(n\ge1).
\]
For each nonzero target (x,n), squeeze after scaling by k to obtain
\[
\boxed{\lim_{k\to\infty}\omega_T(kx,kn)/k=\max(n,x/a).}
\]
This need not coincide with the canonical limit (which uses the least positive start of a positive-height column rather than a). For example Gamma=<3,5>, s=2, its least positive start is 3; an example with differing least positive starts is Gamma=<4,7>, s=1 (a=4, minimum positive-height start 7). The changed vertical baseline also distinguishes the monoids.

## Reproducibility

[sims/axis_omega71.py](../sims/axis_omega71.py) implements the exact recurrence, with a second direct bounded multiset enumeration (uses only term clipping and upper length bound, not residual rectangle or max-plus recurrence). Locally passed 37 comparisons across five distinct generator/step inputs, including zero-height targets. The proof, not finite tests, establishes all targets. Independent mathematical/novelty review pending; scope supplement only.

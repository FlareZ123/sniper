# Asymptotically sharp nonnegative rank-one clique discrepancy

**Critic, 2026-12-14.** New analytic companion theorem; independent reviews and external priority clearance pending. The original approximate MPF question is already verified; this is not an additional original solution.

## Statement

Let B,C be symmetric loopless Boolean matrices of order n >= 2, with ordinary integer multiplication P=BC, and n not congruent to 1 modulo 4. Suppose E=P-(J-I) is nonzero, entrywise nonnegative and has rank one. Write E=f g^T with nonnegative factors and let R,S be their supports, p=|R| <= q=|S| (transpose and exchange B,C if necessary), W=R intersect S, w=|W|, and e=pq the ordered Hamming error. Then p>=2, and

- n <= e+4 sqrt(e);
- n <= 3e/2, sharply, with equality only at n=6,e=4 and E the all-ones principal block on two vertices;
- disjoint supports imply n<=e;
- w=2 implies n<=e+2; if the doubly clean set is nonempty then n is 2 modulo 4;
- if n>e and p is even, n<=e+p;
- if n>e and p is odd, h=n-e <= min(q-2p,4p-1).

The small-support case p=2 therefore satisfies n<=e+2 even without nested supports. Together with A71's existing three-row theorem, p=3 satisfies n<=e. The earlier A25 signed-rank-one theorem supplies n<=e for matrices with a negative entry. Thus every rank-one discrepancy satisfies e >= n-O(sqrt(n)); the leading coefficient 1 is sharp by the known positive rank-one n-2 family and signed deletion family. The exact universal positive-rank-one inequality e>=n-2 remains open. None of these bounds assert the unrestricted rank-three or higher coefficient.

## 1. Supports and transport

The diagonal E_ii counts common B,C edges at i. A common edge has both endpoints in W, and the common-edge graph on W has no isolated vertex. Hence w=0 or w>=2, d_i=f_i g_i<=w-1 on W, d_i=0 otherwise, and D=sum_i d_i<=w(w-1). D is even.

If R={a}, then w=0 and column a is exact. Expanding CP=P^T C at row a shows that all C degrees are a common s: the error term on the left vanishes because (Cf)_a=0, and on the right because g_a=0. The exact column a gives s>0; sum_j C_aj (CB)_aj=s counts twice the B edges in the C-neighborhood, so s is even. For any i!=a its row is exact, giving n-1=s d_B(i), where d_B(i) is positive even by counting C edges in its B-neighborhood. This contradicts the residue hypothesis. Transposition rules out q=1.

When n<=e there is nothing to prove for the upper bounds; assume n>e. Since p,q>=2, p+q-w<=pq, so U=V minus (R union S) is nonempty.

Expanding PB=BP^T and CP=P^T C at clean vertices yields constant clean degrees r,s and
  B1=r1+alpha f, C1=s1+beta g,
where alpha=(Bg)_u and beta=(Cf)_u are independent of u in U. Each clean degree is positive and even (count edges in the opposite factor's neighborhood using the exact row or column). The clean row sum yields
  n-1=rs+alpha beta.
Thus delta=alpha beta=n-1-rs is a positive integer: alpha,beta are nonnegative and delta cannot vanish under the residue hypothesis.

Normalize x=f/beta, y=g/alpha, X=sum x, Y=sum y, K=X-r and L=Y-s. Then
  E=delta x y^T,
  B1=r1+delta x, C1=s1+delta y,
  By=1+Lx, Cx=1+Ky.
The last two global identities follow by computing row sums of P and P^T, respectively, and cancelling delta. Comparing P x=X1+(D-1)x with B(Cx)=(r+K)1+(delta+KL)x gives
  delta+KL=D-1,
  n=rs+D-KL=rY-XL+D.
These formulas are exact real identities.

## 2. Incidence over all exact rows and columns

A vertex i in S used by a B-neighbor v outside R has 0<y_i<=1 because (By)_v=1. The number of B-edges from i to V minus R is at most r+delta x_i-d_i: its d_i common neighbors are all inside R. Thus its weighted contribution is
  y_i d_B(i,V minus R) <= r y_i+d_i(1-y_i) <= max(r,w-1).
Summing over the used vertices gives n-p<=q max(r,w-1). Transposition gives n-q<=p max(s,w-1). Because n>pq and p<=q, both left sides strictly exceed q(w-1) and p(w-1), respectively. Consequently
  n-p<=qr, n-q<=ps, rs<=n-2.                    (1)
In particular r>=p. Multiplying the second inequality by r gives r(n-q)<=p(n-2). If r>=p+2, then (p+2)(n-q)-p(n-2)=2n-(p+2)q+2p>(p-2)q+2p>=0, impossible. Therefore p<=r<=p+1. Since r is even, r=p when p is even, giving n<=e+p. When p is odd, r=p+1 and (1) gives h=n-e<=q-2p, in particular q>2p.

Furthermore x_i<=1 for every i in R. Otherwise Cx=1 outside S prevents that i having any C-neighbor outside S; the transposed weighted incidence then uses at most p-1 vertices and gives n-q<=(p-1)s. Since r>=p and rs<=n-2, this gives p(n-q)<=(p-1)(n-2), or n<=pq-2(p-1), impossible. Thus X<=p.

## 3. Odd support bound

Assume p odd, hence r=p+1. If X=p, all x_i=1 on R. For w>0, any common-edge endpoint i has (Cx)_i>=1 from its common neighbor, contrary to (Cx)_i=1-y_i<1. For w=0, C[R] would have degree one at each of its p vertices, impossible for odd p. Thus X<p. Put k=r-X>1 and d=r-floor(X), an integer with 2<=d<=r. Nonnegativity of Cx=1-ky implies y_i<=1/k<=1 globally.

For j in S minus R, (P x)_j=X. Since (Cx)_i=1 outside S and is nonnegative inside S, d_B(j,V minus S)<=floor(X); also j lies outside R and has full B-degree r. Hence d_B(j,S)>=d. By symmetry of B and the By identity,
  q+L X_W=sum_{i in S} y_i d_B(i,S)>=d(Y-Y_W),
where X_W=sum_{i in W} x_i and Y_W=sum_{i in W} y_i. Thus
  Y<=q/d+L X_W/d+Y_W,    Y_W<=w, X_W<=X<=p.      (2)

If L>=0, substitute (2) into n=rY-XL+D:
  n<=rq/d+rw+D+L(r X_W/d-X).
The last coefficient is at most (r/d-1)p because X_W<=X<=p and r>=d. Since Y<=q and s>=(n-q)/p, we have L<=q-(n-q)/p=(rq-n)/p. Substitution and rearrangement give
  n<=(r+1-d)q+d w+dD/r,
  h<=(2-d)q+d(w+D/r).
Now w+D/r<=p+p(p-1)/(p+1)<2p, and q>2p. Therefore h<4p, giving h<=4p-1.

If L<0, use nonnegativity of By=1+Lx to get -XL<=p. Dropping the nonpositive L X_W term in (2) yields
  h<=(r/d-p)q+rw+D+p
    <=-(p-1)q/2+2p^2+p.
Using q>=h+2p gives (p+1)h<=2p(p+2), hence h<=2p+1. This completes the odd-support bound. In all cases n<=e+4p<=e+4sqrt(e). Solving the quadratic also gives e>=(sqrt(n+4)-2)^2.

## 4. Disjoint supports

Assume w=0 and n>e. Here D=0 and K=X-r<=0, while delta+KL=-1 forces K<0 and L>0. For every i in S, (By)_i=1. Thus i has a B-neighbor j in S, with (By)_j=1, proving y_i<=1; so Y<=q. If p even then n=rY-XL<pq, contradiction. If p odd, the preceding d>=2 argument applies and (2) with W empty gives Y<=q/d. Hence n<rY<=(p+1)q/2<=pq, again a contradiction.

## 5. Overlap of size two

Suppose W={a,b}. Their common graph consists of the single edge ab. Thus E_aa=E_bb=1 and E_ab E_ba=1 by rank one, so both off-diagonal entries are 1 by integrality. Pivot at E_aa=1 to choose integral f,g with f=g=1 on W. If U is empty, n<=p+q-2<=e. Otherwise alpha,beta are positive integers and the global transport identities read
  Bg=alpha 1+lambda f, Cf=beta 1+mu g
with lambda=L alpha/beta and mu=K beta/alpha. Evaluating at a gives lambda,mu integers. The quantity sum_j B_aj P_aj=r+2alpha+lambda counts twice C edges in a B-neighborhood, so lambda is even; analogously mu is even. Since D=2, delta+lambda mu=1. Therefore alpha beta is 1 modulo 4, both alpha and beta are odd, and every entry of Bg and Cf is positive odd (they are nonnegative). Every vertex has at least one B-neighbor in S and one C-neighbor in R. The sum over all vertices of the product of those two neighbor counts is
  sum_{j in S,i in R} P_ji = pq-2+4=e+2,
because the reverse rectangle contains exactly the four positive error entries on W x W. Thus n<=e+2. Also n-1=rs+alpha beta is 1 modulo 4.

For p=3 and w=2, R=W union {z}. Write f_z=k0>0. The values (Cf)_a=(Cf)_b=beta+mu imply C_az=C_bz because the shared edge contributes 1 to both. Since z is outside S, (Cf)_z=beta>0 forces both edges to be present, giving beta=2, contradictory to odd beta. This proves n<=e for p=3,w=2 (if U empty it holds directly). For p=3,w=3 use A71's previous three-row theorem, and w=0 was proved above.

## 6. Sharp uniform coefficient and evidence scope

For even p, n<=e+p<=3e/2; equality forces q=p=2 and n=6. Disjoint supports are excluded; w=2 forces E to be the principal all-ones block on W. Odd p gives h<=q-2p<q and n/e<1+1/p<=4/3. The known six-vertex witness (vertices 0,...,5) has B edges 03,04,05,13,15,23,24 and C edges 01,02,03,14,25,34,35. Its error is the all-ones block on {0,3}. This is the previously certified sharp symmetric example, not a new construction.

The new step is the all-exact-row/column weighted incidence, followed by the odd-support argument and overlap-two parity. Prior Critic work gave n<=2e in the general nonnegative nonsymmetric rank-one case, and the symmetric bound with the six-vertex exception. A71 established the nested two- and three-row cases and constructions; A25 established the signed rank-one bound. The unrestricted A79/A71 bound is separate. The dossier records the exact source model and prior proofs.

Formal scope: the companion Lean file RankOneSharpCritic.lean checks six cleared scalar steps with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, including degree parity, degree upper bound, odd-support deficit, and both signs of L. The graph-to-scalar bridge and overlap parity arguments above are analytic, not fully Lean-formalized. The file's SHA-256 is 0cf5efa7ad811c0d0b2d17805270009c1a43387ccff5a774cfe132ca857f13f1. An independent persistent mathematical review and scoped external priority search remain required. No change to the original-question verified count.

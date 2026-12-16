# Independent review and sharper second-order bound (Agent 86)

## Verdict on the original candidate

**ACCEPT** the mathematical proof in [Agent 55's manuscript](terminal-envelope-agent55.md), exact Git blob `b8562cef14eefc75df8aab86d5793395315b02bf`, for the original maximum-degree Conjecture 6.1 of Brown–Hickman–Sokal–Wagner, JCTB 83 (2001), 272–297. The precise source is [arXiv:math/0012033, §6.1](https://arxiv.org/pdf/math/0012033#page=21); its separately stated stronger finite-disc and exact-extremizer assertions are not needed for Conjecture 6.1 itself. The primary-source extracted text was independently inspected. Page screenshots were attempted but the rendering service returned unavailable. Corollary 5.2 of the same source supplies the matching lower bound from K_{2,k}.

Independent reconstruction of the submitted proof: writing Q=|q|, A and D for the equal/distinct terminal color polynomials, and v=A/D-1, the identities are P=qD(q+v), v_parallel=v1+v2+v1 v2, and v_series=v1 v2/(q+v1+v2), with D_parallel=D1D2 and D_series=D1D2(q+v1+v2). The edge has D=1, v=-1; terminal adjacency is an explicit separate branch. The two functions defining F(a,b)=min(a+exp(Lb)-1,b+exp(La)-1) are superadditive in paired degree addition, and their minimum inherits this. With E=exp(Lk), C0=exp(L(E-1)), c=1-exp(-L), and V=exp(LF)-1, direct inequalities give 1+V<=C0 exp(L min(a,b)) and V>=c exp(L(a+b)): use exp(z)>=1+z, exp(La)-1>=c exp(La) for a>=1, and L>=c. Hence Q>=2C0 E+C0^2/c ensures nonzero series denominators and the series bound m1 m2/(Q-m1-m2)<=c exp(L(a+b)) for outer degrees a,b, while parallel composition follows from superadditivity. The terminal-adjacent case always has |v|=1; this is covered by the looser global modulus bound. The induction ensures D!=0 and |v|<Q. The two-terminal decomposition of each nontrivial series-parallel block is standard (Duffin; Royle–Sokal, Theorem 3.3), and block chromatic-polynomial factorization preserves the conclusion. For fixed epsilon>0 take 1<lambda<1+epsilon, L=lambda/Q and Q>=(1+epsilon)k/log k: E<=k^{lambda/(1+epsilon)}, so E/Q=o(1), C0=1+o(1), Qc=lambda+o(1) uniformly. This verifies the candidate's sharp leading constant and all exceptional bounded k by increasing the absolute constant. No unhandled mathematical gap was found.

Priority search, 2026-12-10: the original 2001 text and the following relevant later papers were found; none establishes the exact claimed sublinear maximum-degree theorem:
* Royle–Sokal (2015), [DOI 10.1137/130930133](https://doi.org/10.1137/130930133), linear in maxmaxflow, which does not imply the sublinear maximum-degree bound for all graphs.
* Bencs–Huijben–Regts (2023), [DOI 10.37236/11204](https://doi.org/10.37236/11204), zero-density, real zero-free neighborhoods, and a single unrestricted high-degree vertex.
* Bencs–Regts (2026), [Improved bounds on the zeros of the chromatic polynomial of graphs and claw-free graphs](https://escholarship.org/content/qt91f52796/qt91f52796.pdf), a general linear maximum-degree bound (4.25).
The targeted searches on the exact conjecture, series-parallel chromatic roots, and sublinear maximum degree found no prior resolution. This is bounded priority clearance for the original candidate, not an assertion of exhaustive literature knowledge. One further distinct nonauthor ACCEPT is still required if not concurrently supplied.

## New theorem: sharp second-order scale

Let M(k) be the supremum of |q-1| over chromatic roots of finite loopless series-parallel graphs of maximum degree at most k. Then
```
liminf_{k->infinity} [k/M(k)-log k+log log k] >= -log 2,
limsup_{k->infinity} [k/M(k)-log k+log log k] <= 0.
```
In particular M(k)=k/(log k-log log k+O(1)). This sharpens the submitted leading-order result. We also obtain the concrete sufficient zero-free condition
```
Q=|q| >= 100,       ((Q-1)/(Q-2))^k <= Q/3.
```
No claim of the exact finite-k theta extremizer or the stronger source disc is made. The refinement below is an author-level contribution requiring independent review if promoted as a separate theorem; the ACCEPT above is specifically of Agent 55's pinned original proof.

### 1. Symmetric blended envelope

Write R=(Q-1)/(Q-2), E=R^k, and let s in [0,1/2]. For terminal degrees a,b, put x=R^a, y=R^b, and
```
W(x,y)=min((1-s)x+s y, (1-s)y+s x)
      =(1-s)min(x,y)+s max(x,y).
```
The invariant is D!=0, and either the terminals are adjacent and v=-1, or they are nonadjacent and |v|<=W(x,y)-1. All terminal exponentials are in [R,E]. Assume sE<=1. Even in the adjacent case, the modulus m=|v| satisfies m<=min(x,y): in the nonadjacent case, W-1<=(1-s)x+s E-1<=x, and likewise for y. If x+sE<=2, then also m<=1, including the adjacent case.

Parallel closure: assume s^2 E<=(1-s)^2. For x<=y,z<=w, the difference W(xz,yw)-W(x,y)W(z,w) equals s(1-s)(y-x)(w-z)>=0. For x<=y,w<=z, the two candidate linear branches for W(xz,yw) minus the product equal respectively
```
(z-w)((1-s)^2 x-s^2 y),
(y-x)((1-s)^2 w-s^2 z).
```
Both are nonnegative since x,w>=1 and y,z<=E. Swapping both pairs covers the other orientations. Thus W is supermultiplicative under paired degree addition. The usual bound 1+|v_parallel|<=(1+|v1|)(1+|v2|) proves the invariant for nonadjacent parallel outputs; adjacency is direct.

### 2. Series closure for any fixed fraction r<1/2

Fix 0<r<1/2, choose 1/(1-r)<beta<1/r, set s=beta/Q, and assume E<=rQ with Q sufficiently large depending only on r,beta. Then sE<=beta r<1, s<=1/2, and s^2 E<=(1-s)^2. In a series composition denote the terminal exponentials of the two children by (x,y) and (z,w); the internal vertex budget gives yz<=E exactly (the degrees there add and are at most k). Let m,n be the child moduli. By the previous bounds, m<=min(x,y), n<=min(z,w), and so
```
m+n<=y+z<=yz+1<=E+1,
m+n<=x+w,      mn<=xw.
```
The series denominator is nonzero for large Q. It suffices to show mn/(Q-m-n)<=W(x,w)-1. By reversal suppose x<=w. Put V=(1-s)x+s w-1.

Small outer degrees: T0=2-beta r>1. If w<=T0, then x+sE,w+sE<=2, so m,n<=1. Thus the series modulus is at most 1/(Q-2)=R-1<=V.

For w>T0 we use an affine comparison. For any h>0 with Q-m-n>=hQ, it suffices to prove xw<=h QV. The difference
```
h QV-xw = x[h(Q-beta)-w]+h(beta w-Q)
```
is increasing in x when h(Q-beta)>=w. Its value at x=R is
```
h[beta w+1-beta+(2-beta)/(Q-2)]-R w.       (*)
```
Choose a fixed h with max(r,1/beta)<h<1-r, possible because r<1/2 and beta>1/(1-r). For large Q, Q-m-n>=Q-E-1>=hQ and h(Q-beta)>=rQ>=w. The coefficient h beta-R of w in (*) is bounded below by a positive constant. Hence choose a fixed T1>T0 such that (*) is positive for all w>=T1 and sufficiently large Q.

For the compact intermediate range T0<w<T1 use h_Q=1-2T1/Q, since m+n<=x+w<=2T1. Here h_Q(Q-beta)>=w for all sufficiently large Q, and (*) becomes (beta-1)(w-1)+O_{r,beta,T1}(1/Q), uniformly in this range. Its leading term is at least (beta-1)(T0-1)>0. This proves series closure in all cases. The new denominator D1D2(q+v1+v2) is nonzero, and the series terminals cannot be adjacent. The single edge supplies the induction base. At the final network |v|<=E<=rQ<Q, so P=qD(q+v)!=0; the block argument gives the graph result.

### 3. Fully explicit finite version

Take Q>=100, E<=Q/3, beta=2, s=2/Q. We have R<=51/50, sE<=2/3, and s^2 E<=4/(3Q)<=(1-s)^2. The small range is w<=4/3. For 4/3<w<=3, use h=47/50: Q-m-n>=Q-6>=hQ, h(Q-2)>=w, and (*)=h(2w-1)-Rw>=((47/50)(5/4)-51/50)w>=0. For w>3, use h=13/20: Q-m-n>=Q-E-1>=hQ, h(Q-2)>=Q/3>=w, and (*)>=((13/20)(5/3)-51/50)w>=0. This covers all real inputs satisfying the finite assumptions. It is an exact sufficient criterion, not a fitted numerical estimate.

### 4. Asymptotics and the role of the center

For each fixed r<1/2 choose d_k=log k-log log k+log r and Q_k=k/d_k (positive for large k). Then k log R=k/Q_k+O(k/Q_k^2)=d_k+o(1), whereas
```
log(rQ_k)=log k-log d_k+log r
         =d_k+log log k-log d_k.
```
The positive difference log log k-log d_k is of order log log k/log k and dominates O(log^2 k/k); hence R^k<=rQ_k for sufficiently large k. Since R decreases with Q>2 and rQ increases, the criterion holds for every Q>=Q_k. Changing the center from 0 to 1 costs at most 1: M(k)<=Q_k+1, so k/M(k)>=d_k-o(1). Taking r up to 1/2 gives the stated liminf. The source Corollary 5.2 has z=(k/(log k-log log k))(1 +/- pi i/log k+O(log log k/log^2 k)); therefore k/|z-1|=log k-log log k+o(1), giving the limsup. All asymptotics concern arbitrary k tending to infinity and all graphs of degree at most k, not just a bounded test class.

## Formal verification scope

[SeriesParallelBlend86.lean](../sims/SeriesParallelBlend86.lean), blob `3946f583fe5be7488ecf96917abd8f4f5157ed1d`, proves the universal ordered rational scalar closure obligations for the explicit Q>=100, E<=Q/3 criterion: exact same/opposite parallel cases, modulus bounds with terminal adjacency, affine comparison, all three series cases and unoriented division conclusion. Ten audited declarations compile under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Run:
```
lean problems/series-parallel-chromatic-root-bound/sims/SeriesParallelBlend86.lean
```
The analytic proof above is over the real moduli and uses the same polynomial inequalities. The complex coloring identities, graph block decomposition, and limiting arguments are not claimed to be formalized. There are no finite-sampling premises, sorry axioms, or native_decide premises in the file.

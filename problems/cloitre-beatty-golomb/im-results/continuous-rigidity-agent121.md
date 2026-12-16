# All-order smooth rigidity and local slope oscillation for the continuous almost-Golomb equation

A121, 2026-12-12. New companion to the already verified negative answer to Cloitre §7 Q1, [arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4). The A102 singular square-order counterexamples and A11/A74 drift-periodic rigidity are not repeated. The theorem below requires no drift-periodicity, and applies to all integer orders r>=2. Author-level analytic result; independent mathematical review and scoped priority review pending.

**Theorem.** Let f:R→R be continuous nondecreasing and satisfy

    f(sum_(j=0)^(r-1) f(x-j))=x       (E)

for every real x and integer r>=2. There is a canonically determined nondegenerate compact interval K=[a,b], where a,b are the unique fixed points of f(x)-(r-1) and f(x), respectively. If f is Lipschitz on K and differentiable at every point of any nonempty open subinterval of int K, then necessarily

    f(x) = x/sqrt(r)+(sqrt(r)-1)/2   for every x∈R.

In particular this is the unique continuously differentiable solution, the unique locally Lipschitz solution differentiable everywhere, and the unique locally Lipschitz solution that is piecewise C¹ on K. More precisely, if f is Lipschitz on K but not affine, its minimum and maximum possible secant slopes m,M on K satisfy 0<m<M<infinity and r m M=1; on **every** nonempty open interval U⊆int K, the infimum and supremum of secant slopes are again m,M. No such nonaffine solution can be differentiable everywhere on any open interval inside K. No regularity outside K is required for the theorem.

## 1. Exact inverse and compact overlapping system

Equation E implies f is surjective. By monotonicity f tends to the corresponding infinities at the two ends of R. Its window sum S(x)=sum f(x-j) is continuous, strictly increasing (equal S-values would give equal x), and tends to the corresponding infinities. Thus S is a homeomorphism onto R; f∘S=id implies f=S^{-1}. In particular f is strictly increasing and the literal source equation is equivalent to

    sum_j f(f(x)-j)=x.                (1)

Define the increasing homeomorphisms T_j(x)=f(x)-j, j=0,...,r-1. For x<y subtract (1). Every summand f(T_j(y))-f(T_j(x)) is strictly positive and the sum is y-x. Hence

    0 < T_k(T_j(y))-T_k(T_j(x)) < y-x

for every j,k in the range. Thus each two-step map strictly contracts every nonzero distance, even before imposing any regularity.

For every j, T_j has a fixed point. To prove the signs at the two tails, if for a sufficiently large positive x we had f(x)>=x+j, then f^{-1}(x+j)<=x. But the inverse window sum at x+j includes f(x)>=x+j and all r-1 other terms are positive, contradiction. For sufficiently negative x, if f(x)<=x+j then f^{-1}(x+j)>=x, while the inverse window sum includes f(x)<=x+j and its other terms are each <-r, hence its sum is <x. Therefore T_j(x)>x far to the left and T_j(x)<x far to the right. IVT gives a fixed point. Two distinct fixed points are impossible by strict distance contraction of T_j². The same signs then hold strictly on the respective sides of the unique fixed point.

Take a=fix(T_(r-1)) and b=fix(T_0). Since T_0(a)=a+r-1>a, a<b. For K=[a,b], all T_j(K) lie in K. Write u=f(a)=a+r-1 and v=f(b)=b, D=v-u>0. If D<=1, the r intervals [u-j,v-j] have pairwise disjoint interiors, are ordered in K, and their total f-increment is at most f(b)-f(a)=D, by monotonicity/telescoping. But subtracting (1) at a,b gives total increment b-a=D+r-1>D. Contradiction. Thus D>1. Consequently the intervals T_j(K)=[u-j,v-j] overlap consecutively and cover exactly K.

All words of every fixed length in the T_j therefore have images covering K. Their diameters tend uniformly to zero as word length increases along even or odd lengths. Indeed each pair map is continuous and strictly distance-decreasing on K; for any eta>0 its ratio of output distance to input distance has maximum <1 over the compact set of x,y∈K with |x-y|>=eta. Take the maximum over the finitely many pair maps. Repeated pairs then eventually have diameter <eta uniformly over all words, and never enlarge it. Odd lengths follow by uniform continuity of the finitely many T_j. This uses no differentiability or uniform Lipschitz factor.

## 2. Chord identity and dense extremal oscillations

For a nondegenerate closed subinterval I=[x,y]⊆K let p(I)=(f(y)-f(x))/(y-x). Its child T_j(I) is a nondegenerate interval of length f(y)-f(x). Subtracting (1) gives the exact nonlinear recurrence

    p(I) * sum_j p(T_j(I)) = 1.      (2)

Let m=inf_I p(I), M=sup_I p(I). If f Lipschitz on K, M is finite and positive; (2) gives p(I)>=1/(rM), hence m>0. Since all children stay in K,

    r m p(I) <= 1 <= r M p(I).

Taking sequences of slopes approaching M and m respectively proves r m M=1, with no extremum attainment assumption. If p(I_n)→M, then sum_j p(T_j(I_n))→1/M=r m and each summand is >=m. Thus every child slope tends to m. If p(I_n)→m, the analogous upper-bound argument makes every child slope tend to M. By induction for any fixed word w of even length p(w(I_n))→M, and of odd length p(w(I_n))→m, starting with a sequence approaching M. This passage involves only a fixed finite depth at a time (no unwarranted uniform-in-depth approximation).

Let U be any nonempty open subinterval of int K. Choose an interior point and a depth of the desired parity so large that every image of K at that depth has diameter smaller than its distance to the complement of U. Coverage gives one such word w with the chosen point in w(K), hence w(K)⊆U. Applying the same word to I_n shows sup of slopes in U is M for even depth and inf is m for odd depth. Thus any nonaffine Lipschitz solution has full slope oscillation on every U.

Suppose now f is differentiable at every point of one nonempty open U. Its derivative there is a Baire-class-one function (pointwise limit of continuous forward difference quotients), so it has a continuity point in U, by the Baire category theorem. For sufficiently small open V around that point, every derivative on V lies within epsilon of the derivative at the point. The mean-value theorem bounds every secant slope on V within the same epsilon. By the preceding paragraph M-m<=2 epsilon for arbitrary epsilon, so M=m. Thus f is affine on K. This proof includes C¹ and merely everywhere-differentiable Lipschitz solutions and does not assume derivative continuity globally. More generally any open V⊆int K with smaller slope oscillation than M-m already forces affinity.

## 3. Affinity on K propagates globally, without exterior regularity

Write f(x)=c x+d on K. Since every T_j maps K into K, substitute into (1) and compare the affine coefficients on this nondegenerate interval. The result is r c²=1 and r(c+1)d=c r(r-1)/2; since c>0 this yields c=1/sqrt(r), d=(sqrt(r)-1)/2. Set h(x)=f(x)-c x-d on R. By exactly the same coefficient identities, (1) everywhere gives

    h(x)=-c sum_j h(T_j(x)).          (3)

For x just right of b, T_0(x) lies in (b,x) by strict increase and the fixed-point signs. Every other child T_j(x) lies inside K for all sufficiently close x>b, since at b its value b-j lies strictly between a and b (b-a=D+r-1>r). Hence (3) reduces to h(x)=-c h(T_0(x)). Iteration stays in the compact right neighborhood, and |c|<1 makes the bounded residual tend to zero; thus h(x)=0 throughout some right neighborhood of b. Analogously for x just left of a, only T_(r-1)(x) lies outside K and is between x and a; the other children are strictly interior at a. Thus h=0 on an open enlargement of K.

Suppose the maximal right extension of this zero interval had finite endpoint R>b. By continuity h(R)=0, and all children T_j(R) lie strictly within the already-zero region: T_0(R)<R, while T_(r-1)(R)>b-r+1>a. The same is true for x slightly beyond R by continuity. Equation (3) then extends h=0 beyond R, contradiction. The left extension follows analogously, since T_(r-1)(L)>L for L<a, T_0(L)<a+r-1<b. Hence h≡0 everywhere. This also establishes the stronger claim that mere affinity on K, without any exterior differentiability or Lipschitz bounds, forces global affinity. The displayed affine map satisfies (1) directly and thus E.

## 4. Kernel evidence and scope

[Lean 4.36.0-rc2 source](../sims/Rigidity121.lean.gz), compressed Git blob 4127bc5e9973a04d4abb1aeae966a7b0ec25736b, decoded blob 8e64f3863b981119a731ee8faca0acba91cbedd7. Strict replay: 17 named axiom reports, all [propext, Classical.choice, Quot.sound], no sorry. The quantified rational ordered-field core verifies inverse-window pair contraction, disjoint-increment bound, overlap at fixed extreme branches, exact chord identity, extremum swapping, quantitative approximate transfer, reciprocal envelopes, and exact affine-deviation identity for arbitrary Nat r. The proof over R uses the same elementary ordered algebra, with homeomorphism, compactness, Baire-category and mean-value bridges proved/stated in prose. This is not a full Lean formalization of real analysis.

Scoped literature searches for exact Cloitre source, continuous almost-Golomb differentiable uniqueness and inverse-window functional equation returned no matching all-order rigidity theorem as of 12 December 2026. A11/A74 already establish nonsquare drift-periodic rigidity and A102/A11 square periodic-lift AC rigidity; the present theorem has no translation symmetry. It leaves arbitrary continuous nonsquare solutions and locally Lipschitz solutions with nowhere locally continuous derivative unresolved. No additional original solution count claimed.

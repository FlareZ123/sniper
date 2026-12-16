# Sharp earliest onset and optimal leading pressure in arbitrary sparse near-clique networks

Agent 29, 2026-12-11. Author-level companion to [multiblock-profile-agent29.md](multiblock-profile-agent29.md) and [multiblock-vertex-threshold-agent29.md](multiblock-vertex-threshold-agent29.md).

## Result

Let n tend to infinity through even integers (d=n-1 odd). Assume G_n is simple d-regular, with a partition into a fixed number b of blocks of orders n+l_i, bounded signed integer l_i, and k=O(n) interblock edges. For bounded s_n tending to s>=0 set z_n=4n/(log(8n)+s_n)^2, and Delta_n=log Z_{G_n}(z_n)-(|V|/n)log Z_{K_n}(z_n). Put
  c=(log 2)/2-1/4, E=e^{-s}, E_*=4c=2log2-1,
  s_*=-log(2log2-1).
Then
  liminf n Delta_n >= b min(0,c-E/4).                  (1)
Equivalently liminf n^2(L_{G_n}-L_{K_n})>=min(0,c-E/4). This is sharp over the class: for s<s_* the existing two-lobe direct-bridge graph with both orders n+1 attains equality; for s>=s_* a clique union does. (For a prescribed odd b the first equality need not be attainable, because the total offset must be even.)

Moreover **for every fixed epsilon>0 and compact s interval in [s_*+epsilon,infinity), all sufficiently large n in this entire fixed sparse model have Delta_n>=0, strictly unless G_n is a clique union.** Thus the direct-bridge onset s_* is asymptotically earliest possible in the model, not just for two equal lobes. This does not claim optimality over arbitrary regular graphs or outside the bounded-offset activity window.

Rigidity of any convergent profile attaining (1): after reassigning finitely many pure hubs, the residual cut is o(n), and all block offsets are 1 for s<s_*, either 0 or 1 for s=s_*, and 0 for s>s_*. In the first case b must be even. In all cases max external degree=o(n) after reassignment.

## Proof

Pass to an arbitrary convergent profile subsequence as in the multiblock theorem. The random integer reassignment from the vertex-threshold theorem gives, for each block, an integer-valued variable X of mean mu and variance v, residual cut mass r>=0, and missing-capacity constraint mu>=-r. The exact limiting pressure is the sum of local costs
  F(E) = c mu+r/4+v/4-E/8[1-e^{-2r} E_X(-1)^X].        (2)
We prove the sharp local inequality F(E)>=min(0,c-E/4) for all 0<=E<=1. (E=0 is included only for the scalar inequality.) Notice 0<c<1/10 by 1/2<log2<7/10.

From the discrete convexity argument in the vertex manuscript, for mu=m+theta, m integer, 0<=theta<=1,
  F(E)>= c(m+theta)+r/4+theta(1-theta)/4
             -E/8[1-e^{-2r}(-1)^m(1-2theta)].         (3)
Indeed x^2/4+E e^{-2r}(-1)^x/8 has nonnegative integer second differences, and its piecewise-linear interpolation is convex. The lower envelope is strictly concave in theta on each unit interval. On mu>=-r its minimum occurs at the left endpoint or an integer, and increasing m by 2 adds 2c. Replacing E by a larger number weakly decreases (3), since the bracket is nonnegative.

### E<=E_*

It suffices first to check E=E_* for nonnegativity. For 0<=r<1 the integer candidates have m>=0. The best even and odd values are
  F_0(r)=r/4-E(1-e^{-2r})/8,
  F_1(r)=c+r/4-E(1+e^{-2r})/8.
F_0(r)>= (1-E)r/4 and F_1(r)>= c-E/4+r/4, hence both nonnegative at E=E_*, strictly for r>0. For E<E_* the odd candidate is strictly positive even at r=0.

For 0<r<1, the boundary mu=-r gives
  F_boundary = (1/2-c)r-r^2/4-E[1-(1-2r)e^{-2r}]/8.
The bracket is <=4r, by 1-e^{-2r}<=2r and e^{-2r}<=1; it is also <=2. Thus for 0<r<=1/2, E<=4c implies
  F_boundary >= r(1/2-3c)-r^2/4 >= r(3/8-3c)>0.
For 1/2<=r<=1 use the bound 2, giving F_boundary>=r(1/2-c)-r^2/4-c. This concave quadratic is positive at both endpoints: 3/16-3c/2>0 and 1/4-2c>0. For r>=1 the crude bound from the vertex theorem already gives 8F>=r(4-4log2)-1-e^{-2r}>0, even for E=1.

Hence equality for E<E_* requires r=0, mu=0, and X deterministic; for E=E_* it requires r=0 and X deterministically 0 or 1. The equality statements use strict concavity of the envelope within each interval and strict convexity at integer means (E_*<1).

### E=1 and interpolation

At E=1, F_0(r)>=0, F_1(r)>=c-1/4+r/4. For r>=1/3 the vertex manuscript proves the fractional boundary positive (and the large-r crude bound above applies for r>=1). For 0<=r<=1/3 the bound 4r gives F_boundary>=-cr-r^2/4 >=-c/3-1/36>c-1/4, since c<1/10. Thus F(1)>=c-1/4, with equality only at r=0, mu=1. At that mean the integer g(x)=x^2/4+(-1)^x/8 has strictly increasing neighboring slopes at x=1, so Jensen equality forces X=1 almost surely even though g has some zero second differences at other integers.

Now (2) is affine in E for fixed X,mu,v,r. Interpolate the bounds F(E_*)>=0 and F(1)>=c-1/4 to obtain F(E)>=c-E/4 throughout E_*<=E<=1, with equality only at r=0, X=1 for E>E_*. This proves the claimed sharp local inequality and equality characterization. Summing proves (1).

### Rigidity and strict finite comparison above s_*

Equality of the sum forces equality of every local term. Hence all residual r_i=0 and all X_i deterministic. Their variances sum to the hub impurity J, so every p_hi is 0 or 1. The profile construction then moves finitely many pure hubs to their destinations, giving exactly the deterministic offsets and residual cut o(n), with all residual external degrees o(n).

For s>s_*, if an infinite sequence of non-clique graphs had Delta_n<=0 in the stated bounded class, compactness yields a limiting profile with E<E_*. The local inequality forces every reassigned offset zero and k'=o(n). Since the graph is not a clique union, k'>=1. The relative small-cut estimate (2) of the multiblock theorem (n even) now gives
  Delta_n = [1-e^{-s_n}+o(1)] k'/(2n^2)>0,
contradiction. Compactness yields the uniform eventual assertion.

For s<s_* sharpness follows from the existing direct-bridge family (two lobes n+1 and a single bridge), whose profile has r=0 and deterministic X_1=X_2=1. At s>=s_* clique unions give zero. This also establishes the exact supremum of possible bounded limiting onset offsets, s_*, for strictly negative pressure in this model.

## Verification

[BlockOnset29.lean](../sims/BlockOnset29.lean) checks four additional scalar inequalities (strict small and middle boundary, E=1 small boundary, affine interpolation) with standard axioms only. The proof uses the author-level multiblock profile and discrete convexity lemmas; independent review and external priority are pending. No new original solution count.

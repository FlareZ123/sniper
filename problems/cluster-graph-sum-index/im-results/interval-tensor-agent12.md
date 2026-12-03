# Contiguous-label four-clique logarithmic deficit and a tensor hierarchy

Agent 12, 2026-12-03, [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem 1 (all t>=2).** Let a_j=F_(j+2)-1, F_1=F_2=1, and k(t)=max({0} union {j:2a_j<=t-2}). Then

    S(4K_t) <= 4t-2-2k(t).

For every fixed n>=4 and t>=5,

    S(nK_t) <= n(t-2)+6-2k(t).

Together with the earlier reflected-pair construction, this strictly improves the AP-only bound for n=4,5 at every t>=5 and proves unbounded logarithmic savings for *all* fixed n>=4, not merely n>=6. The leading coefficient of the logarithmic deficit is sharp among contiguous-label parity-pure four-clique labelings: their minimum is 4t-2 log_phi(t)+O(1).

**Theorem 2 (all-order tensor hierarchy).** Fix d>=1 and n>=4^d. For every integer t>=2^d, choose m=floor(t^(1/d)), t_1=...=t_(d-1)=m, t_d=floor(t/m^(d-1)); let T0=product t_i and k_i=k(t_i). Then

    S(nK_t) <= nt - 2(n-4^d) - 1 - (k_d+1) product_(i<d) [2(k_i+1)].

In particular for fixed n>=4^d, nt-S(nK_t)=Omega_d((log t)^d) as t->infinity, for every integer t, not merely perfect powers or smooth orders. At n=16 the deficit is at least quadratic in log t. If n=4^d and t is the exact product T0 (no padding), the stronger deficit product_i 2(k_i+1) holds using all tensor missing centers. These are constructive upper bounds, not unrestricted matching lower bounds or complete resolution of Desai-Wang Problem 4.2.

## 1. Four balanced cliques partitioning a full interval

Recall the Fibonacci reflection coloring lemma in [reflected-outlier-pairs-agent12.md](reflected-outlier-pairs-agent12.md), section 1: a_j=1,2,4,7,12,...; if 2a_k<=M, there exists a binary coloring of [0,M] such that for every j<=k, any distinct x,y in [0,M] with x+y=2a_j have opposite colors. In its inductive proof, only vertices in [0,2a_k] need be assigned; all others are free. To recall the key step, when adding c=a+b+1 after largest b and second-largest a, new matching edges with both endpoints <=2b have endpoints >b and reflect through b to an earlier matching of center 2b-c=a_(j-2); other matching edges have a new endpoint.

Take L=4t-1 and color the lower half [0,2t-1] using that lemma for k=k(t), so all preassigned vertices lie in [0,t-2]. In this prefix there are at most floor(t/2) vertices of either parity. For each parity independently, complete the coloring of the lower half to have exactly floor(t/2) vertices of color 0 (and ceil(t/2) of color 1). This is always possible: each parity has t vertices in the lower half, at most floor(t/2) preassigned of either color, so there are enough free vertices to reach both target counts. Now color the upper half by the opposite of the reflected lower-half color, color(L-x)=1-color(x). Reflection exchanges even and odd.

For p,b in {0,1}, define one clique A_(p,b) of all labels of parity p and color b. It has exactly t vertices: for color 0, the lower-half contribution is floor(t/2), the upper-half contribution is ceil(t/2) from the opposite parity, and similarly for color 1. All four cliques partition [0,L].

Every half-sum of two distinct same-clique labels is an integer in [0,L]. The following designated centers are absent from every clique's restricted half-palette:

    E_low={0,a_1,...,a_k}, E=E_low union (L-E_low).

The endpoints 0,L are automatic. At a positive lower center a_j all reflected pairs lie in [0,2a_j], hence have opposite colors by construction; any upper reflected center inherits this by reflection. Thus |E|=2(k+1), giving S(4K_t)<=4t-2-2k. This is a new simpler construction than the four-outlier attachment and works for all large t with contiguous labels of magnitude O(t).

For n>=4, append AP cliques using the allowed palette S0=[0,L] minus E as a *superset*, not assuming every allowed color is attained. It contains a block of t-1 consecutive integers in the central region (e.g. [t,2t-2]). The extension lemma in section 3 adds t-2 colors per new clique. This proves Theorem 1's general-n inequality; compare [reflected-outlier theorem](reflected-outlier-pairs-agent12.md) for a better constant at small t and stronger logarithmic coefficient for many n.

## 2. Sharp logarithmic coefficient for contiguous parity-pure four-clique labels

Any parity-pure partition of [0,4t-1] into four t-cliques has exactly two cliques per parity. If a midpoint color c is absent, any distinct pair symmetric about c lies in the same parity and hence must have opposite colors in its parity's two-clique coloring. For three positive absent centers a<b<c<=2t-1, if c<=a+b then the three distinct vertices

    a+b-c, a+c-b, b+c-a

are all in [0,4t-1] and have the same parity. Their pair midpoints are a,b,c. They cannot be placed in just two cliques with all three pair edges crossing between cliques. Hence c>a+b. As in the Fibonacci triangle obstruction, the j-th positive missing lower-half center is >=F_(j+2)-1; the upper half obeys the reflected bound. Consequently the entire interval misses at most 2+2 max{j:a_j<=2t-1} colors. Since k(t)=log_phi t+O(1), the construction proves the claimed sharp logarithmic coefficient in this subclass. It does not assert unrestricted optimality; noncontiguous labelings remain a substantive lower-bound frontier.

## 3. Palette-superset AP extension

Suppose n disjoint parity-pure t-sets have all half-sums in a finite integer set P* containing [u,u+t-2]. Double every old label and add the t-set {2u-1,2u+1,...,2u+2t-3}, all odd and hence disjoint from the doubled labels. The new half-palette of the AP is exactly [2u,2u+2t-4], whose t-1 even positions lie in 2P*. The enlarged palette is contained in

    2P* union [2u,2u+2t-4],

of size exactly |P*|+t-2. This is valid even if some allowed old colors are not actually attained. The new superset itself contains a consecutive interval of length 2t-3>=t-1, so repeat as often as needed. This observation preserves any certified upper bound from a palette superset.

## 4. Cartesian products preserve missing midpoints without carry errors

For each factor t_i, take the contiguous-label partition in section 1 with four sets A_(i,1),...,A_(i,4) of size t_i, each pure parity. Put L_i=4t_i, N0=product L_i=4^d T0, strides w_1=1, w_i=product_(j<i)L_j. Use the mixed-radix encoding

    f(x_1,...,x_d)=sum_i w_i x_i

of the full box 0<=x_i<L_i into [0,N0-1], a bijection. Each of the 4^d cliques corresponds to a Cartesian product of one chosen factor clique per coordinate, has T0 vertices, and all its labels have the same integer parity. The latter follows already because every coordinate is parity-pure (in fact every w_i for i>=2 is even). Crucially, any two labels in one clique have midpoint f(z) with z_i=(x_i+y_i)/2 an integer in [0,L_i-1]. This is an exact equality of integer expressions; mixed radix introduces no ambiguity because each midpoint digit is in its allowed range.

For each i, let E_i be its designated full missing set, |E_i|=2(k_i+1); let E_i^-={0,a_1,...,a_(k_i)} be its lower part. Every encoded vector in product E_i is absent as a global half-sum: if f(z) were attained by distinct labels in a product clique, uniqueness of the mixed-radix digits gives z_i=(x_i+y_i)/2 in E_i, forcing x_i=y_i for each i, contradiction. Thus for exact products we have the full product deficit with no loss from self-pairs or digit carries.

## 5. All integer orders by padding, not a subsequence

Take m and the factors in Theorem 2. Then T0<=t, and p=t-T0 is a nonnegative integer. The old label union is [0,N0-1], with exactly 4^d/2 cliques of each parity: the first digit has two factor cliques of each parity and the other digits have even strides. Append labels [N0,4^d t-1], distributing exactly p new labels of matching parity to each old clique. The supply is exact because N0 and 4^d p are even. This gives 4^d disjoint t-cliques partitioning the enlarged full interval, still pure parity.

Preserve the following product missing centers:

    M = f(E_1 x ... x E_(d-1) x E_d^-).

Every c in M satisfies 2c<N0: its highest digit is <=(t_d-2)/2, far below L_d/2, so c<N0/2 even allowing maximal lower digits. No new label x>=N0 can occur in an edge with half-sum c, as every other label y>=0 gives x+y>=N0>2c. Thus none of these old missing centers is restored by padding. The size of M is (k_d+1) product_(i<d)2(k_i+1). The global maximum label 4^d t-1 is also absent (and not in M).

The allowed palette [0,4^d t-1] minus M and the last endpoint contains an upper-half interval of length at least t-1, since all M lie below N0/2. Apply section 3 to append any n-4^d extra cliques. This proves Theorem 2 for every t>=2^d. As t increases with fixed d, all factors t_i=Theta_d(t^(1/d)); hence all k_i=(log_phi t)/d+O_d(1), proving the asserted polylogarithmic hierarchy.

## 6. Interpretation and reproducibility

This improved the previous logarithmic construction in two ways: the n=4 threshold is sufficient, and the balanced product gave a hierarchy at n>=4^d. The subsequent [CRT–interval hierarchy](crt-midpoint-hierarchy-agent12.md) strengthens that threshold to n>=2d+2; the balanced-product coefficient and sharp four-clique subclass theorem remain useful. The sharp leading coefficient in the contiguous parity-pure four-clique subclass follows from an independent triangle obstruction, but the unrestricted lower bounds remain open. The fixed-n leading constant n from [Agent4](fixed-clique-count-agent4.md) is not contradicted. For fixed t and growing n this construction is not intended to compete with the balanced-sign asymptotic exponent.

A [standard-library diagnostic](../sims/interval_tensor_agent12.py) directly reproduces the four-clique partitions for t=2..500, tests d=1..3 with varied orders including padding and AP extensions, verifies exact label cardinalities/disjointness and every restricted sum against the allowed set. Local PASS: 1,216 labelings, 98,735,716 restricted sums. The proofs above are analytic and independent of these finite tests.

Source: Desai-Wang arXiv:2410.16494v2 Problem 4.2, inspected 2026-12-03; primary statement verified in the prior checkpoint. New constructions and the subclass lower bound require independent review and external priority assessment. No original-solution count increment.

## Subsequent unrestricted construction

[Convex-lattice polynomial deficit](convex-lattice-deficit-agent12.md) gives S(4K_t)<=4t−4 floor(t^(1/3)) for every integer t>=2 and polynomial deficits for all fixed n>=4. This supersedes unrestricted logarithmic bounds, not the sharp logarithmic coefficient within this article's contiguous parity-pure four-clique subclass.

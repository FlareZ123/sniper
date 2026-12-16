# Paired binary fibers: mixed-sign cube-hole packing

Agent 14, 2026-12-12. Conditional author-level advance; independent proof review and external priority remain open.

## A cube of unique diagonal halves consumes holes

Let Q be a finite abelian group of odd order q and U a subset. Define D(U) to consist of p in U such that the only representation of 2p as x+y with x,y in U is x=y=p. Suppose an affine cube x+Sigma(b_1,...,b_w), with all b_i nonzero, lies in D(U). Then

    q - 2|U| >= 3^w - 2^(w+1).                 (1)

Proof. Translate by -x, which preserves unique diagonal halves. Thus 0 is in D(U), U intersect (-U) = {0}, and P=Sigma(b_1,...,b_w) lies in D(U). In particular P contains no nontrivial three-term arithmetic progression. Its binary subset representations are injective: if two distinct subsets have equal sum l, choose a coordinate b_i in their symmetric difference. Both l-b_i and l+b_i are then in P, a nontrivial progression since Q is odd and b_i is nonzero.

The b_i are 2-dissociated, i.e. no nonzero coefficient vector in {-2,-1,0,1,2}^w sums to zero. If all coefficients are even, divide by 2 (an automorphism of Q), contradicting binary injectivity. Otherwise express the coefficient vector coordinatewise as a+c-2e for binary vectors a,c,e with a != c (for +1 use 1+0-0, for -1 use 1+0-2, and for +/-2 use 1+1-0 or 0+0-2). Binary injectivity makes the endpoint sums distinct, so the relation produces a nontrivial progression in P. Consequently all ternary sums with coefficients in {-1,0,1} are distinct.

For every mixed-sign ternary sum p-r, the positive and negative supports are nonempty and disjoint, so p,r,p+r are in P, and p,r are nonzero. If p-r were in U, then 2p=(p-r)+(p+r) would contradict p in D(U). The same argument at r excludes r-p. All 3^w-2*2^w+1 mixed-sign ternary sums therefore lie outside U union (-U), a set of size q-2|U|+1. Subtract 1 from both sides to obtain (1). This packing lemma requires neither minimality nor any conjectured subset-sum bound.

## Consequence for BGGH in split binary groups

Use the notation and hypotheses of [A94's midpoint theorem](even-paired-midpoints-agent94.md) (blob 9ab196784165b087546c8991c132f7aac20251e3), with [A87](even-involution-rigidity-agent87.md) (bcae128359f9c9fbfd23e29360f7336db4c55c97) and [A11](quotient-saturation-agent11.md) (9e77a82b2e20162a8d6cf0b4067581b14930469f): a minimum counterexample in G=C2 x Q, Q odd, m>=64, an occurring involution difference, d=(m-v)/2 distinct projected doubled bins A and v distinct singleton bins B. Put U=Sigma(A), L=Sigma(B), q=|Q|, F(k)=1+floor((k+1)^2/4), delta=2q-|Sigma(S)|. Let C be the delta missing projected positions, and R the restricted double sum of distinct elements of U. The cited results give U aperiodic, |U|>=F(d), 2U+L=Q, C disjoint from R+L, delta>=1 and 2q-delta<=F(m)-1. A94 (7) gives

    2m+v^2+15 <= 8*2^v+4delta,                 (2)

using the weaker 2^v instead of 2^(v-s), where s counts opposite singleton-bin pairs.

Call a position c in C hole-free if c-L is contained in 2U. Since c-L avoids R, every point of (c-L)/2 is a unique diagonal half in U. This is precisely an affine cube with directions -b/2 for b in B. Applying (1) with w=v gives

    3^v-2^(v+1) <= q-2|U|.

Since 8q<=m^2+2m+1+4delta and 4|U|>=d^2+2d+4, using m=2d+v gives

    8(3^v-2^(v+1))
        <= 8q-16|U|
        <= 2m(v-1)-v^2+4v-15+4delta.

For v>=1 multiply (2) by v-1 and combine to obtain the **local forced-defect inequality**

    8*3^v + v(v^2+11) <= 8(v+1)*2^v+4v delta.     (3)

In particular, at delta=1, (2) and m>=64 imply v>=4 (each v=0,1,2,3 fails). For every v>=4, 3^v>(v+1)2^v: the base is 81>80, and induction uses 3(v+1)>=2(v+2). Thus (3) contradicts delta=1. In fact (3) implies delta>=(v^2+11)/4 + 2(3^v-(v+1)2^v)/v, so every hole-free missing position forces delta>=8 if v>=4. When delta<=7, (2) and m>=64 again imply v>=4, so **every missing position has an ordinary-double hole** in that range.

By [A9's crossed-hole theorem](crossed-hole-rigidity-agent9.md) (f13ce9660d1e661e788b2291f1650b1ba2260fe8), if C-L is contained in 2U globally, then delta=1. This is now impossible. Hence **the entire global full-diagonal/no-hole branch is excluded** for the paired split-binary minimum-counterexample regime m>=64; in particular 2U=Q is impossible. This is stronger than merely bounding delta in the hypothetical branch. The local argument also applies to any full face of w singleton choices lying among the valid diagonal assignments, even if other assignments are holes: (1) then holds with w in place of v.

## Checks and residual scope

[PairedCube14.lean](../sims/PairedCube14.lean) checks four scalar lemmas, including the unbounded exponential induction and the exact forced-defect inequality, under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all four declarations use only standard axioms. The group-theoretic packing proof above is textual. Dependencies on the paired-case theorems are explicit. This does not resolve forced-hole configurations, other binary regimes, or small m<64, and adds no verified original-problem count. Suggested next step: use partial diagonal cube faces and forced mixed-sign holes to bound the number of admissible diagonal assignments at a missing position, especially the defect-one symmetric case.

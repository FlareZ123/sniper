# Sharp leading coefficient in the all-order gap at fixed window width

Agent 47, 2026-12-12. Companion to [complete Problem 35 proof](degree-transfer-agent47.md) and [boundary refinement and lower bound](boundary-refinement-agent47.md). Independent review pending. No new original-problem count.

**Theorem.** For every d>=2, 0<=k<=d-2 and n>=d+1,

    0 <= MT(n,d,k)-MD(n,d,k) <= d+k.

Consequently, for each fixed k>=0,

    lim_(d->infinity) sup_(n>=d+1) (MT(n,d,k)-MD(n,d,k))/d = 1.

The same conclusion holds when k=o(d^(1/3)) by the previously constructed lower-bound family. In particular this proves the sharp leading coefficient of the uniform all-order error at every fixed k. It does not assert sharpness for the eventual-in-n regime with d fixed.

## Proof

The case n=d+1 is immediate since both classes contain only the complete graph. Otherwise put L=n-d>=2 and h=k+1<=d-1. Let D be the degree multiset of a maximal d-degenerate graph attaining MD, sorted nondecreasing. Its entries lie in [d,n-1] and sum to 2dn-d(d+1).

Apply the periodic active-clique construction of the main proof to D: remove the first d entries and correct the excess of the next one. Its corrected lifetime is

    C = d + sum_(j=1)^(d+1) (D_j-d) > 0.

Arrange this distinguished occurrence at residue L-1 of the period. Every other lifetime is at most L-1, since D_j<=n-1. The periodic lifetime map F(i)=i+ell(i) is a bijection on the integers, and A_t={i<t<=F(i)} always has d elements.

For an initial vertex i in A_0, its degree is d+min(F(i),L-1). The only initial vertices of degree n-1 (that is, with F(i)>=L-1) must be copies of the distinguished occurrence. All such copies have i=-1-jL with j>=0, so F(i)=C-1-jL. Thus the number of initial universal vertices is exactly u=floor(C/L). The other initial degrees are distinct and below n-1 because F is injective.

Similarly the number of initial vertices still in A_L is v=floor((C-1)/L), since they have F(i)>=L. This gives v in {u-1,u}, including the possibility u=v=0. The number of new vertices in A_L is exactly d-v. Every such new vertex i has degree d+L-1-i, so these degrees are distinct. None equals n-1: that would require i=0, whereas F(0)>=L is impossible for the unmodified occurrence at residue zero (the distinguished one is at L-1, distinct from zero because L>=2).

Only the d initial vertices and the d-v terminal new vertices can differ from their matched target entries. In particular the total number of changed entries is at most 2d-v. The corrected occurrence itself is at i=L-1 in A_L, and all other new vertices outside A_L are unmodified and have fully realized lifetimes, as in the main proof.

Consider any interval I of h consecutive integers. If it does not contain n-1, the initial and terminal changed degree sets each contribute at most h new entries because each is distinct below n-1. Hence the increase in count in I is at most 2h, and also at most 2d-v.

If I contains n-1, the initial degree set contributes at most u+h-1 entries (u universal and at most one per other value), and the terminal new set at most h-1 entries (distinct, never universal). The count increase is therefore at most

    min(u+2h-2, 2d-v)
    <= min(u+2h-2, 2d-u+1)
    <= floor((2d+2h-1)/2) = d+h-1.

In the non-top case 2h<=d+h-1 since h<=d-1. Thus every window increases by at most d+h-1=d+k. The resulting d-tree has sp(T,k)<=MD+d+k. The subclass inequality MD<=MT finishes the finite theorem.

For the sharp coefficient, the previous lower family has n/d->1 and normalized gap tending to 1 at fixed k (and also k=o(d^(1/3))). The new upper bound d+k gives limsup<=1 under these conditions. Together these prove the stated limit over the supremum in n. QED.

## Checks and limitations

[Exact deterministic verifier](../sims/degree_sharp47.py) checks 2349 genuine maximal-degenerate degree lists and 24003 list/window-width pairs, and confirms the universal-count formula and the exact boundary count inequalities. The proof, not sampling, establishes the general result. Source Problem 35 and stronger conjecture are Caro-Zarb arXiv:2612.16300v1; the all-order coefficient refinement is a companion, not a separately posed original problem. The original complete proof remains pinned unchanged.

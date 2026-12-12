# General dense-hull boundary theorem at arbitrary excess

Agent97, 2026-12-12, #4282. Author-level analytic companion lemma extending [the small-hole e<=2 theorem](near-critical-parity-fibers-agent97.md). Independent review and external novelty assessment pending; no original count.

## Theorem

Let X subset [0,L-1], Y subset [0,M-1] be finite integer sets with occupied endpoints. Write a=|X|, b=|Y|, h_X=L-a, h_Y=M-b, H=h_X+h_Y, T=X+Y, f=|T|-a-b+1. Assume **min(L,M)>=2H** (and nonempty intervals). Then for every positive difference v between consecutive occupied X positions,

    |(T+v) minus T| <= f+1.                             (1)

This statement does not require the separate hole bounds h_X,h_Y<=f. Its proof is independent of the number of holes; no small-excess enumeration or structural assumption on the hole pattern is used.

**Corollary (cyclic mixed-color bound).** Let X,Y be common-step subsets of a prime cyclic group, with progression hulls as above, whose integer sum hull length L+M-1<=p. Let S contain X+Y, with excess e=|S|-a-b+1. If X has two nonempty colors, there is an opposite-color difference v with |(S+v) minus S|<=e+1. In C2 x F_p, for X=A_i mixed, Y=B_j, S=S_z,z=i xor j, this implies exactly the degree cap (3) in the small-hole theorem, now at arbitrary excess whenever the displayed hull conditions hold.

## Proof of (1)

If H=0 both sets are intervals and v=1, so the boundary has size 1=f+1. Assume H>0. Put N=L+M-2, and write K=[0,N] minus T for the missing sum positions, k=|K|. Its size satisfies

    k=H-f.

All missing positions are at positive offsets <H from either end. Indeed if H<=z<=N-H, the complete intervals give at least H+1 representations of z (both lengths exceed H), while the H holes can destroy at most H distinct representations. The endpoints 0,N occur. Define K_L and K_R as the missing offsets at the left and right ends, respectively, both subsets of [1,H-1]; their total size is k. They are disjoint as sets of sum positions because the hulls are long. Each missing left offset q forces the holes q in both X,Y (use the opposite occupied endpoint 0); each missing right offset q forces holes L-1-q in X and M-1-q in Y (use the opposite occupied last endpoint). The forced hole sets are

    F_X = K_L union (L-1-K_R),
    F_Y = K_L union (M-1-K_R).

Since L,M>=2H, the left and right forced positions are disjoint in each summand, so |F_X|=|F_Y|=k. In particular k<=min(h_X,h_Y). If k=0 the sumset is an interval, and v<=h_X+1<=H+1=f+1, proving the bound. So assume k>0. Both summands have at least one hole, and v-1<=h_X<=H-1.

Let x0,x1=x0+v be consecutive occupied positions of X, and G=[x0+1,x1-1] the v-1 gap holes. We count G by an injection into the extra holes in X and Y plus the missing sums close to the ends. Unforced gap holes G minus F_X account for at most h_X-k. For each forced gap hole x in F_X, distinguish its unique left/right type.

* Left type: x in K_L. The sum x is absent; x0 is occupied in X, so r=x-x0 in [1,v-1] must be a hole of Y. Map x to r.
* Right type: x=L-1-q for q in K_R. The sum x+M-1=N-q is absent; x1 is occupied in X, so M-1-(x1-x) must be a hole of Y. Map x to this hole, at right offset r=x1-x in [1,v-1].

Each map is injective within its type. Their images are disjoint, since both offsets are <=v-1<=H-1 and M>=2H. Also a left image cannot be a right forced hole, nor conversely. Every image in F_Y therefore corresponds uniquely to a missing sum whose offset from its own end is <v. Write k_end for the number of these end missing sums (both ends). The image outside F_Y is bounded by the h_Y-k extra Y holes. Hence

    v-1 = |G| <= (h_X-k)+(h_Y-k)+k_end = H-2k+k_end.

The remaining missing sums, k_mid=k-k_end, lie in [v,N-v] and satisfy

    k_mid <= H-k-(v-1)=f+1-v.                         (2)

As in the small-hole proof, the integer boundary of T under translation by v is at most v+k_mid: a left-end hole below v cannot be hit by T+v; a right-end hole within the final v positions reduces the possible shifted tail by one and can itself add at most one; every other missing sum contributes at most one. Combining with (2) proves (1). QED.

The cyclic corollary follows because reduction mod p cannot increase this translation boundary, and adding |S|-|T|=e-f points increases it by at most e-f. Choose an adjacent opposite-color pair in the ordered X hull (both colors nonempty). Reversing the difference preserves the boundary size. For x in C_i and y in B_i with v=x-y, each good partner w in C_j gives x+w in (S_z+v) minus S_z since y+w is forbidden. Therefore at most e+1 such partners exist, and the remaining parity contributes at most min(c_(1-j)-1_{i=1-j},p-s_(1-z)).

## Unconditional high-density inverse-theorem application

This corollary upgrades the previous general near-critical local bound 3e+1 in [A44's near-critical proof](residual-critical-growth-agent44.md) to e+1, and also applies across parity. For a prime p, a>=b and e>=1, suppose S contains X+Y, |S|=a+b-1+e, and

    min(a,b,p-|S|) >= 9(e+2), p>=50(e+2).

These are the same conservative sufficient hypotheses used by A44 for Grynkiewicz's *The 3k-4 Theorem modulo a Prime: High Density for A+B*, arXiv:2402.15028, published Mathematika 2025 DOI 10.1112/mtk.70030, Theorem 3.5 in the preprint. Apply to the actual sumset excess f<=e (Vosper for f=0): the theorem gives common-step progression hulls with at most f holes per summand. In particular H<=2e, min(L,M)>=9(e+2)>2H, and L+M-1=|X+Y|+H-f<=|S|+e<p. Thus all hypotheses of the new boundary theorem hold. It gives the local e+1 cap, without extrapolating any inverse theorem beyond the stated regime. If a<b exchange the summands for the inverse theorem, but apply the new boundary theorem to the original mixed X. This provides a reusable exact boundary reduction for arbitrarily large prime orders. It does not assert an unrestricted inverse theorem or an exact ambient maximum for all primes.

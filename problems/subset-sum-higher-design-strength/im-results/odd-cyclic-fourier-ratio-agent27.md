# All odd cyclic prime-power two-deletion pair designs are impossible

Agent 27, 2026-12-08, Issue #4276. Author-level analytic companion, not a new original-problem count. Independent review requested. This closes the higher-intermediate-order and p=3 pair frontiers left by [A67's ratio lift](odd-cyclic-ratio-lift-agent67.md); it does not assert the stronger singleton classification. The new ingredient is Fourier extraction on two **disjoint full residue cosets**, giving the same unweighted ratio divisibility at *every* p-power scale.

## Theorem and exact scope

Let p be any odd prime, n=p^E, G=Z/n, U=G minus two distinct points, and let B be the family of all k-subsets of U with prescribed sum x, where 2<=k<=n-4. The unordered pair replication counts of B are not constant. In particular there is no positive 2-design. Normalize the deletions by translation to {0,a}, a != 0, translating the target by k times the same translation.

The new proof below directly excludes:

* E>=2, p>=7, all a,x (including generating directions);
* E>=2, p=5, a divisible by p, all x;
* E>=2, p=3, a and x divisible by 3.

For the other cases use the prior A81 singleton theorems: prime orders by [the small-size theorem](two-point-deletion-agent81.md) after complementing; primitive a by [the complete primitive-direction theorem](prime-power-primitive-complete-agent81.md), exact blob 1eaf9f016519337d1e52c554414ca690cad61c76; and p=3 with nonprimitive a and x not divisible by 3 by [Theorem 2 of the outside-subgroup obstruction](order-p-direction-agent81.md), exact blob f8857f2cdb6e9a7d700de9389754bee8baf85620. In the last case midpoint translation adds a multiple of a to x, so x remains outside <a>; all three size residues are covered. Pair uniformity implies singleton uniformity because the sum of pair counts containing any fixed vertex is (k-1) times its singleton count. All cited results are author-level companions; their proofs and the small-prime dependencies retain their own review status. The new nonprimitive result is independent of A67's multiplicatively weighted lift and of any asymptotic cutoff.

## 1. Full-subset recurrence and top-fiber invariance

Let F_m(z) count m-subsets of G summing to z. For each character of exact order d, the full product is (1+T^d)^(n/d), since d is odd. For 0<m<n its coefficient at primitive order n vanishes, and every nonprimitive character is trivial on the subgroup H of order p. Thus F_m is H-invariant for 0<m<n; F_0(z)=1_(z=0).

For distinct y,w in U, deleting 0,a,y,w from the remaining choice and forcing y,w gives the exact pair count

    sum_{i,J>=0,t,u>=1, i+J+t+u<=k}
        (-1)^(i+J+t+u-2) F_(k-i-J-t-u)(x-Ja-ty-uw).

This follows by expanding the four reciprocal geometric series. All terms with m>0 are invariant under shifting y or w by H. The m=0 terms have common sign (-1)^(k-2). Therefore constant pair replication implies the following raw count is H-invariant in each coordinate on allowed distinct pairs:

    C(y,w)=#{i,J>=0,t,u>=1 : i+J+t+u=k, Ja+ty+uw=x mod n}.       (1)

The same argument is the starting lemma of A67's slope proof. We exploit full cosets rather than just the degree-(p-1) indicator on one top fiber.

## 2. New exact Fourier ratio extraction

Put M=n/p. Let r be a unit modulo M with r+1 a unit, and let r0 denote its reduction modulo p. Take any y0,w0 modulo p distinct from one another and outside the two deleted residues 0,a mod p. All pairs

    y=y0+pY, w=w0+pW,  Y,W in Z/M

are allowed, and (1) is invariant under W -> W+M/p (and Y -> Y+M/p). Choose a primitive M-th root of unity zeta. The Fourier coefficient

    sum_(Y,W) C(y0+pY,w0+pW) zeta^(rY+W)

is zero, since the W-shift multiplies it by a nontrivial p-th root.

Fix a tuple i,J,t,u from (1). Its contribution is zero if

    Ja + t y0 + u w0 != x mod p.

Otherwise, putting B=(x-Ja-t y0-u w0)/p (using integer representatives), the remaining equation is tY+uW=B mod M. If p divides t or u, shifting Y or W respectively by M/p preserves that equation, so the Fourier contribution is zero (both frequency coordinates are units). If t,u are units, summing over W=u^(-1)(B-tY) gives

    zeta^(u^(-1) B) sum_Y zeta^((r-u^(-1)t)Y),

which is M zeta^(u^(-1) B) precisely when t/u=r mod M, and zero otherwise. Divide the zero Fourier coefficient by M. This is a vanishing sum of primitive M-th root powers over the tuples satisfying t/u=r and the displayed modulo-p condition. Its integer polynomial is divisible by the minimal cyclotomic polynomial Phi_M(Z)=sum_{j=0}^{p-1} Z^(j M/p). Evaluation at 1 proves:

    #{i,J>=0,t,u>=1: i+J+t+u=k, t/u=r mod M, p∤tu,
      Ja+t y0+u w0=x mod p} = 0 mod p.                         (2)

This is exact; it does not use a finite field approximation to the pair counts. It requires E>=2, and the two complete cosets must be disjoint and avoid the deleted residues.

We now remove the mod-p filter. In each of the following situations, for every oblique ratio r (r,r+1 units) the total number of tuples is 0 mod p.

* If a=x=0 mod p, use y0=1,w0=-r0. These are nonzero and distinct, and the mod-p condition in (2) is automatic. This works even for p=3.
* If a=0 mod p, x != 0 mod p, and p>=5, fix any nonzero u0. Choose y0,w0 nonzero and distinct with r0 y0+w0=x/u0 mod p. Choosing y0 excludes at most three values (0, the value giving w0=0, and the value giving w0=y0), so this is possible. Equation (2) now selects precisely u=u0 mod p. Sum over u0.
* If a != 0 mod p and p>=7, for each c mod p choose y0,w0 with r0 y0+w0=c, both outside {0,a}, distinct. At most five y0 values are excluded (two for y0, two for w0, one for equality), so this is possible. For each tuple with t/u=r there is exactly one c=(x-Ja)/u mod p. Sum (2) over c.

Thus in all the new cases, for every h=p^j, 1<=j<=E-1, and every alpha mod h with alpha,1-alpha units,

    S_(h,alpha)(k)
      := #{i,J>=0,t,u>=1 : i+J+t+u=k, p∤tu,
                         t=alpha(t+u) mod h} = 0 mod p.        (3)

Indeed at h=M substitute r=alpha/(1-alpha); then t+u is a unit. At any smaller h, sum (2), after removing its filter, over the disjoint lifts of the ratio r modulo M. This is the important difference from the earlier ratio-averaging proof: (3) starts at p, not at the order of the deleted direction.

## 3. First two digits

For h=p, write k=ps+b with 0<=b<p. For each unit ell in [1,p-1], t0=[alpha ell]_p and u0=[(1-alpha)ell]_p are in [1,p-1], and t0+u0=ell+p c_alpha(ell) with c_alpha in {0,1}. Write t=t0+pT,u=u0+pU. For each T,U with T+U<=L=s-1_(ell>b)-c_alpha(ell), there are k-t-u+1 choices of i,J, congruent to b+1-ell. Therefore

    S_(p,alpha) = sum_ell (b+1-ell) binom(L+2,2) mod p.          (4)

Here the binomial is zero for L=-1,-2, exactly as given by its polynomial. For p=3 there is a single alpha=2. Directly t0=u0=1 or t0=u0=2. The twice-count in (4) reduces to:

    b=0: -s(s+1)
    b=1:  s(s+1)
    b=2:  (s+1)(3s+2).

Thus if S=0, s mod 3 is 0 or 2 for b=0,1, and 2 for b=2. This gives k mod 9 in {0,1,-1,-2,-3}.

For p>=5 apply the exact arithmetic of [A67, Sections 3--4](odd-cyclic-slope-agent67.md) (pinned proof blob a148b6dc0fa6d64e9b7d8b86b8a2882f0a2ab0ec; its Lean arithmetic is OddCyclicSlope67.lean, e01ac28495c4f93da90db12bd0bbeb6c88d53afa). The hypotheses of that arithmetic are exactly (4) with every oblique ratio zero; no use of its deleted-direction hypothesis or its geometric proof is needed. For clarity, write S_d for the count with ratio d=t/u mod p, rather than alpha=d/(1+d), and m=(p-1)/2. Its three identities are

    6 sum_(d != 0,-1) S_d = (b+1)(6s²-6bs+b(b-1)),
    4 S_1 = 2(b+1)s(b-s)+s+b²-(b mod 2),
    8 S_(-2) = s(4(b+1)(b-s)-1)  for b<=m,                    (5)

all modulo p. These follow from (4) by counting the two possible integer sums of each residue pair, using the odd carries for d=1 and the prefix carries for d=-2. Complementing the block family preserves pair constancy (the new pair count is B-2r_singleton+lambda) and preserves the relevant coset conditions above. Consequently it suffices to treat 0<=b<=m-1 or b=p-1. The latter case gives s=-1 mod p by the middle identity. In the former, if s=0 then b=0,1. Otherwise combine (5) to obtain

    4(b+1)(b-s)=1,  6s=4(b+1)b(b-1),
    3s+2b²-2(b mod 2)=0,  b³+b²-b-(b mod 2)=0.

For odd b the last polynomial factors (b+1)^2(b-1), giving s=0, contradiction. For even b, b=0 gives s=0; otherwise b²+b=1. The other equations give 3b=4s and 8b+9=0. The identity 64(b²+b-1)-(8b+9)(8b-1)=-55 leaves p=5,11, and neither allows a nonzero even b<=m-1 satisfying b²+b=1. Undo complementing. We have established in every new case

    k = e mod p²,  e in {-3,-2,-1,0,1}.                       (6)

## 4. New uniform digit lift

Suppose h=p^j with j>=2 and k=q h+e for the same five e, q>=1 (since k>=2). Choose a multiplier alpha in [2,h-1] with alpha,1-alpha units. For each unit ell in [1,h-1], let t0=[alpha ell]_h,u0=[(1-alpha)ell]_h and c(ell)=(t0+u0-ell)/h. Put w(ell)=e+1-ell mod p. Exactly as in (4),

    S_(h,alpha) = sum_(ell unit) w(ell) binom(L+2,2) mod p,
    L=q-c(ell)+floor((e-ell)/h).                               (7)

This is valid at L=-1,-2 as well. The baseline L0=q-1-c gives the contribution

    binom(q+1,2) sum w - q sum w c = -q W_alpha mod p,

since each nonzero residue modulo p occurs h/p times, divisible by p. For e=-2,-1,0 there is no nonzero boundary correction: at e=-2 the only possible correction ell=h-1 has weight zero. For e=-3, the only nonzero correction is ell=h-1, weight -1, with c(h-1)=0; the binomial decreases by q, giving +q. For e=1 the correction at ell=1 has weight 1 and c(1)=1, so the binomial increases by q, giving +q. Hence

    S_(h,alpha) = q (C_e - W_alpha) mod p,
    C_e=1 if e in {-3,1}, and 0 otherwise.                    (8)

To compute W, let H0=h/p (odd) and fix ell0 in [1,p-1]. As ell=ell0+p z ranges over its H0 lifts, multiplication by alpha and 1-alpha permutes the corresponding residue fibers. Summing t0+u0-ell and dividing by h gives the exact carry aggregation

    sum_z c_h(ell0+p z) = c_p(ell0)+(H0-1)/2.

Since H0 is divisible by p, the second term is -1/2 mod p. Also c_p(ell0)+c_p(p-ell0)=1, so sum c_p=(p-1)/2. Therefore

    W_alpha = sum_(ell0=1..p-1)(e+1-ell0)(c_p(ell0)-1/2)
            = -sum_(ell0=1..p-1) ell0 c_p(ell0) mod p.         (9)

For alpha=2, c_p(ell0)=1 exactly for ell0<=m=(p-1)/2. Thus W_2=-m(m+1)/2=1/8 mod p, since 4m(m+1)=p²-1. By (3) and (8),

    (8 C_e - 1) q=0 mod p.

The coefficient is -1 or 7, so this forces p|q except possibly p=7 with C_e=1. In that exceptional case choose alpha=3; the six carries modulo 7 are (1,1,0,1,0,0), giving W_3=-(1+2+4)=0 mod 7. Equations (3),(8) then force q=0 mod 7 as well.

This proves the digit lift k=e mod h => k=e mod p h for every j>=2, using (3). Start at (6) and iterate h=p²,...,p^(E-1); if E=2 no lift is needed. We obtain p^E | k-e. But 1<=k-e<=p^E-1 for 2<=k<=p^E-4 and -3<=e<=1, contradiction. QED.

## 5. Evidence and limits

The arithmetic was checked independently by exact integer Python: 1,335 digit-lift profiles, 3,354 complete first-layer residues, and 1,000 literal ratio-count comparisons. [Replay](../sims/odd_cyclic_fourier_ratio27.py). The [Lean arithmetic companion](../sims/OddCyclicFourierRatio27.lean) is provided for exact-pinned CI replay; at the initial checkpoint local Lean could not be reconstructed from the supplied truncated ZIP (the ZIP header declares 608,393,640 bytes of payload; the two supplied parts together total 546,717,696 bytes). No kernel PASS is claimed until the remote audit actually succeeds. The manuscript's analytic Fourier and counting bridges are not formalized end-to-end. Independent review and scoped priority remain pending. The theorem closes the cyclic prime-power pair case at author-proof level, but not the cyclic mixed-prime or general two-deletion singleton frontier, and does not change the original-problem count.

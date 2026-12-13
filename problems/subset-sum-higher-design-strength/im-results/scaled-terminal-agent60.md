# Universal quotient-one closure on a scaled cyclic line

Agent 60, issue #4276. Author-level companion; independent review and external priority pending. No new original-problem count.

## Theorem

Let n be odd and mixed-prime, let the two deleted points have generating difference in C_n, and normalize them to -1 and +1 by translation and scaling. Write x for the centered target and u=k+1, with 2<=k<=(n-3)/2. For each p|n let d_p be the largest power of p dividing n and not exceeding k/2, allowing d_p=1.

If every d_p divides u and x, singleton incidences cannot be constant, provided k>7 max_{p|n} p. The known sixth-band theorem covers smaller k. Thus for arbitrary odd cyclic order and generating direction the terminal obstruction is eliminated once the first and higher digits through k/2 are aligned. There is no upper bound on the primes or exponents.

The new step is the following local lemma, valid without a lower bound on k: write

    n=p h F H, h=p^lambda, F=p^e, lambda>=1, e>=0,
    gcd(p,H)=1, H>=3 odd,
    u=(p+c)h, 1<=c<p, H|p+c, hH|x.

Under these conditions constancy is impossible. The proof uses an exact scaled raw-line identity, followed by two elementary averages. Only a coarse contrast bound is needed for e>=3. For p<=11 we also use the existing all-size P<=19 theorem.

## 1. Exact line reduction

For d|n let T_d(k,x;y) count r>=1, i,j>=0 with r+i+j=k and r y+i-j=x mod d. By [A81's raw triangle identity](prime-power-layer-obstruction-agent81.md) the signed singleton incidence times n, up to an additive constant, is

    n T_n(k,x;y) +
    sum_{Q|n,Q>1,l>=1} (-1)^l C(n/Q,l)
            sum_{d|Q} mu(Q/d) d T_d(k-lQ,x;y).

Terms with k-lQ<1 vanish. This identity follows directly by expanding the three inverse factors for the omitted points and the forced singleton, and the product (1+z^Q)^(n/Q) at each character of order Q. The l=0 terms telescope by orthogonality.

Put q=ph, L=hH, M=pF, w=(p+c)/H, X=x/L. All y=LY, Y mod M, are allowed, since L>1. We have k=u-1<2q. Terms with p-valuation at most lambda have d|L, hence are constant on this line. All other contributing Q are divisible by q; necessarily Q=q and l=1. Its nonconstant term is exactly -n T_q(k-q,x;y); the h-divisor term is constant. Thus constancy implies

    T_n(k,x;LY)-T_q(k-q,x;LY)=C                 (1)

for an integer C independent of Y.

For positive integers W,L and odd M define

    V(L,M,W,X;Y)
      = sum_{|a|<W} #{1<=r< (W-|a|)L :
                       r=W-1-a mod 2, rY=X-a mod M},

and J_W^(m)(X)=sum_{|a|<W,a=X mod m}(W-|a|). The sum of all weights is W^2. In (1), the raw terms are respectively V(L,M,w,X;Y) and V(h,p,c,HX;HY). Indeed i-j must be a multiple of the scaling factor L or h, and the range and parity of r follow from i+j=k-r. For each admissible r the corresponding i,j are unique. In particular w<2p/3.

## 2. Unit average when the scale contains the quotient

Suppose L is an odd multiple of M=p^j. For each a put D=(W-|a|)L/M. The parity condition on r is r=D-1 mod 2. Counting r in 1,...,DM-1 in a residue class represented by r0 in 1,...,M gives D/2 if D is even, and (D+(-1)^r0)/2 if D is odd. For unit Y the residue r0=(X-a)/Y mod M is distributed symmetrically under r0 -> M-r0 if X-a is nonzero mod M, so the parity correction averages to zero. If X-a=0 mod M it is always -1/2 for odd D. At Y=0, only a=X mod M occur, with floor((W-|a|)L/2) choices. The parity corrections cancel on subtracting. Therefore

    V(L,M,W,X;0) - mean_{Y unit mod M} V(L,M,W,X;Y)
       = (L/2)(J_W^(M)(X)-W^2/M).             (2)

If lambda>=e+1, apply (2) to both terms of (1). Reduction of a uniform unit Y modulo M to HY modulo p is uniform over units. Clearing the equality gives

    M (H J_w^(M)(X)-J_c^(p)(HX))=H w^2-F c^2.

If e>=1, reduction mod p is impossible since H,w are prime to p. If e=0, multiplication by H and Hw=p+c gives 0=(1-H)c^2 mod p. But 3<=H<2p, H odd, so H is not 1 mod p (p+1 is even). Again impossible.

## 3. Total sum when the scale is smaller

Suppose lambda<=e. Summing (1) over Y gives

    sum_{Y mod M} V(L,M,w,X;Y)
       = F sum_{Z mod p} V(h,p,c,HX;Z)+MC.

The right side is divisible by p^lambda. For each a put A=(w-|a|)H. Among positive r<A p^lambda of parity A-1, the number of valuation v<lambda is exactly A p^(lambda-v-1)(p-1)/2: subtract the parity-restricted counts of multiples of p^v and p^(v+1), whose identical rounding corrections cancel. Each such r has p^v solutions Y iff p^v|X-a, otherwise none. Higher valuations contribute multiples of p^lambda. Consequently

    w^2+sum_{v=1}^{lambda-1} J_w^(p^v)(X)=0 mod p.      (3)

For lambda=1 this contradicts 0<w<p.

For lambda=2 and e=2, M=p^3. If X-a has valuation v=0 or 1, the number of admissible r of valuation v divided by phi(p^(3-v)) is A/(2p); this is its contribution to the mean over unit Y. If the valuation is at least 2, the contribution is p-integral (its denominator is p-1 or 1). The correction term in (1) has p-integral unit average since h=p^2 and (2) applies, with both its terms p-integral. Thus (1) implies

    w^2-J_w^(p^2)(X)=0 mod p.                 (4)

There is at most one a0 with |a0|<w congruent to X mod p^2; (4) forces its existence. Put v0=w-|a0|, so 0<v0<=w<p and w^2=v0 mod p. By (3), v0+J_w^(p)(X)=0 mod p. The interval has at most two members congruent to X mod p. If only a0, the sum is 2v0, not divisible by odd p. If two, their difference is p, they have opposite signs, and J_w^(p)(X)=2w-p>0. Hence 0<v0+2w-p<=3w-p<p, again impossible.

## 4. Large e and all primes

For e>=3 and p>=13, the interior half-fiber geometry of [A30's cyclic coefficient contrasts](cyclic-ramanujan-contrast-agent30.md), as extended to least prime 3 in [the earlier all-size proof](p11-all-sizes-agent60.md), gives a leading contrast at least q(FH-1)/(2p^2). At quotient one all higher binomial factors are 1, and summing the exact Ramanujan discrepancy bound over cohorts gives

    J/q <= (p+c)/p ((e+1) Theta(H)-1),
    Theta(H)=prod_{r^a||H} (1+a(1+1/r)).

Primewise estimates give Theta(H)<=7 sqrt(H)/(3 sqrt(3))<=7H/9. Indeed all r>=5 factors are <=sqrt(r^a), and for r=3 the maximal ratio is at a=1. At e=3 the error divided by q is strictly less than 56H/9, whereas (Hp^3-1)/(2p^2)>56H/9 for p>=13 and H>=3. Each subsequent e increases the leading bound by a factor at least p, and increases the error bound by a factor at most 2. Thus e>=3 is impossible. When p<=11, H<2p implies all prime factors of n are <=19, already excluded by [the all-size theorem through 19](p19-all-sizes-agent60.md). Together Sections 2-4 exhaust all lambda>=1,e>=0.

## 5. Global implication

At k>7P, where P is the largest prime, every d_p>=p. If they all divide u and x, their product divides both. Some primary must be truncated, i.e. d_p<|G_p|, since otherwise n|u. For any truncated p, p d_p>k/2, so the product of the other d_r is <=2p. At most two primaries are truncated. Two truncated p<r force the product of all remaining primary orders to have square <=4, hence n has only primes p,r with r<2p. For p>=5 this forces d_p=p, d_r=r, u=pr; A30 Section 6 eliminates the case without any further mass hypothesis. For p=3 the all-size theorem through 19 applies.

With exactly one truncated p, put h=d_p, F=|G_p|/(ph), H=n/|G_p|. If ph>k, every divisor of n not exceeding k divides hH, hence u and x; the aligned-divisor raw theorem of A81 rules this out. Otherwise ph<=k<2ph, so u=(p+c)h with 1<=c<=p, and H|p+c. The value c=p would force odd H>=3 prime to p to divide 2p, impossible. Also hH|x. The new scaled-line lemma excludes precisely this final case.

This removes the quotient-one boundary for arbitrary primes and exponents, conditional only on the digit alignments and the stated existing results. The unrestricted first and higher-digit alignments, and nongenerating directions, are separate unresolved tasks.

## Reproduction and evidence

[Exact Python diagnostic](../sims/scaled_terminal60.py): 1,852 direct original triangle comparisons, 1,638 unit-mean/total comparisons, 1,653 scaled identities and 1,213,152 finite illustrations, all PASS. The finite illustrations are not premises of the theorem. [Lean 4.36.0-rc2](../sims/ScaledTerminal60.lean): seven declarations pass with --error=hasSorry -DwarningAsError=true, no sorry or native_decide, standard axioms only. These formalize scalar and parity arithmetic, not the complete character argument. The new average and valuation counts above are analytic. No independent review or external novelty clearance claimed.

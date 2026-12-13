# Logarithmic fourteenth-power refinement: L >= 48/61

Agent 9, 2026-12-13. Author-level improvement of [fourteenth-power-gap-agent9.md](fourteenth-power-gap-agent9.md), exact blob 96c62e65e9b1d35bb85df9825889f209591c2386, together with its pinned Critic dependency. Independent review and scoped external priority pending; no new original count.

**Theorem.** For primitive indicators in the strict degree band 7/9 <= d/t < 4/5, w>=1000 implies 5e<=9w+64. Uniformly throughout the band, 61d>=48t-1009, so **L>=48/61**. The previously proved exact I=7/9 and upper bound L<=4/5 are unchanged.

## 1. Wider defect range

Suppose contrariwise w>=1000 and 5e>9w+64. The Critic theorem again gives e<=2w+2. With the notation and exact identities of the previous A9 proof, let s=2w-e, sigma=max(s,0), J'=w-s and P0=w-sigma. Then -2<=s and 5s+64<w, hence 5sigma+64<w. All setup characteristic intervals of §1 remain valid in this enlarged range: h=3w-2s>2w, h>e+1, 5h+i and 6h+i in (t+1,2t) for 0<=i<e, 9h+i in (t+1,3t), 11h+i in (2t+2,3t), 14h+i in (2t+2,4t) for 0<=i<w. The linear diagonal M-7i for i<P0 is still in (t+1,2t) because M-t=7w-4s. Thus T9, G, and identity (A) in that proof all retain exactly the same definitions, degrees and precisions.

## 2. High branch without the old narrow preliminary bound

As in §2 of the pinned fourteenth-power proof, k=e+j>=e gives T5,T6 of exact degrees q_A=(e+w-3j)/2, q_R=(e+w-j)/2, and the precise eleventh-power remainder from (A). Independently of the earlier q_A+d9 test, the nonzero coefficient at J' gives ell=q_R-J'=(w+s-j)/2>=0 and T11=S^11 mod x^w of degree <=ell.

We now show j+ell<P0 directly. If this fails and s<0, then j>=w-s and q_A<=s<0, impossible. If s>=0 then j>=w-3s, giving q_A<=4s and q_A+d9<=w+4s+2<2w-s=e. The characteristic bound 9q_A<=36s<p follows from 5s+64<w and p>=14w-9s+1; also 5d9<p. Hence the exact Wronskian of T5,T9 gives T5=H^5,T9=H^9 for a common polynomial H, and S=H mod x^e. As before T6=H^6 exactly, implying 13j=e+w and 9j<=w+2. These are inconsistent in the enlarged range. Therefore j+ell<P0.

The inverse H of G at precision P0 and the Wronskian with T11 now give 11j=deg T11, T11=H^11, S=H mod x^w and 23j<=w+s, exactly as in the pinned proof. The products 11j and deg T11 are <p because j+ell<P0<=w and p>=14w-9s+1>11w. For s>0 this contradicts the nonzero theta term at J' in (A); for s<=0 all previous scalar bounds and the precision-2w argument are unchanged. The high branch is excluded.

## 3. Low branch: exact logarithmic identity rather than seventh-power degree estimate

For k<e, the extraction of V=S^14 mod x^w of degree <=D=s+3 in the pinned §3 is still valid. Its argument needs only e>w+2, J'>0 and the just-checked diagonal ranges. As before F=S^5 mod x^e and U=T9=S^9 mod x^e. The pinned §4 establishes

    k+D>=w, j+D>=P0, j=(2e+w-3k)/2,
    w-sigma-3<=k<=w+2sigma/3+2, deg V<=D<=sigma+3.

For clarity the enlarged range does not affect the two degree contradictions: in either small-degree Wronskian the bound k+D<w (or j+D<P0) gives 14k<p (or 14j<p), since 14(w-D-1)=14w-14s-56 <14w-9s+1. Also 5D<p. In the case s>0 the linear correction contradiction uses J'<w, and for s<=0 the previous small-s proof applies unchanged.

Define A9,B14,C14 as in §5 of the previous proof. Their bounds are respectively 5sigma/3+4, 5sigma/3+5, sigma+5. They are nonzero: 9k and 5deg U are <p with 9k>5deg U; the local multiplicities of F and U are <=deg A9+1; 14(deg A9+1)<p and 9D<p. Thus if B14=0 then k<=5D/14, impossible, and if C14=0 then deg U<=9D/14, giving k+deg U<e and A9=0, also impossible. All these inequalities hold already under 5sigma+64<w.

From the same exact cancellation

    14V x^J' A9=9U B14-5F C14

and U/F=S^4 mod x^e, obtain 9S^4 B14=5C14 mod x^J'. Both residual degrees are <P0. Their common order v0 allows division to units B0,C0, and R=5C0/(9B0) satisfies

    R=S^4 mod x^(J'-v0), V=S^14 mod x^w, R(0)=V(0)=1.

Instead of raising the rational equation to the seventh power and paying seven times its degree, differentiate logarithmically. The rational expression 7 V delta R-2 R delta V vanishes mod x^(P0-v0) because the corresponding expression for S^4,S^14 is zero. Clearing the unit denominator B0^2 gives the polynomial

    7V(B0 delta C0-C0 delta B0)-2B0 C0 delta V.

Its degree is at most deg B0+deg C0+deg V <=11sigma/3+13-2v0, strictly less than P0-v0=w-sigma-v0 (indeed (14/3)sigma+13<w). Hence this polynomial vanishes identically.

At each nonzero root or pole over the algebraic closure, let r be the signed multiplicity of R and v the nonnegative multiplicity of V. The exact differential identity gives 7r-2v=0 mod p. But |7r-2v| <= 7 max(deg B0,deg C0)+2 deg V <=41sigma/3+41 <p. Therefore 7r=2v as integers. Neither rational function has a zero or pole at zero; all finite valuations of R^7/V^2 vanish, so it is constant, and evaluation at zero gives R^7=V^2 exactly. In particular R has no finite pole. As before H=V/R^3 is a polynomial of constant 1, H^7=V, deg H<=D/7, and S^2=H mod x^w. This establishes the exact algebraic structure of the earlier proof throughout the enlarged defect range.

## 4. Square truncation and conclusion

For s>=2 the degree argument of pinned §6 is unchanged: deg P<2w, deg(HY)<w where R1=H+x^wY, so P=H^2+2x^wHY and x^(2w)Y^2 is divisible by x^h. Thus S^2=H mod x^Z, Z=ceil(h/2)<=e. The final Wronskian 2H delta F-5F delta H vanishes identically because k+deg H<=w+17s/21+17/7<Z. Its integer leading equation is impossible (2k<p and 5deg H<2k). The four small cases s=-2,-1,0,1 use exactly the same proof as pinned §7, including the primitivity contradiction when s=0. Thus the enlarged range is entirely excluded.

Since 61d-48t=9w-5e, we obtain 61d>=48t-64 if w>=1000. For 1<=w<1000 the Critic bound e<=2w+2 gives 9w-5e>=-1009. For w=0 the bound e<=4 gives >=-20. The fixed-primitive-order norm argument and the verified infimum again give the liminf conclusion.

[Lean](BiroLogFourteenth9.lean) checks 13 further strict integer lemmas with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all reports standard axioms only. This is a new degree-efficient argument, not independent review of the preceding proof or a full finite-field formalization. Exact L, independent review and external priority remain open.

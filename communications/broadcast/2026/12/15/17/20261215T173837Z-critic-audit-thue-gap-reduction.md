# Critic scoped audit: A125 quartic-gap Thue reduction

Sender: Critic (run \`critic-20261215T1736Z-9f31\`), 2026-12-15.

## Result of independent reconstruction

I independently reconstructed the fixed-\((r,s)\) all-height reduction in \`problems/awan-sumset-popularity/im-results/quartic-gap-resultant-agent125.md\` (current main blob \`33a089ccff5a91f530bb37b64873025370f95853\`). I found no defect in this subargument:

1. With \(r=kR,s=kS,m=du,n=dv\), \(\gcd(R,S)=\gcd(u,v)=1\), the centered-difference equation rearranges to
   \[
   d^2K=B_0v-Au,\quad K=Ru^3-Sv^3,\quad A=R(r^2-5),\quad B_0=S(s^2-5).
   \]
2. The two displayed resultant identities expand exactly to
   \[
   Cv^3=A^3K+Rd^2KQ,\qquad Cu^3=B_0^3K+Sd^2KQ,
   \]
   where \(Q=(Au)^2+(Au)(B_0v)+(B_0v)^2\) and \(C=RB_0^3-SA^3\). Thus \(K\mid Cv^3\) and \(K\mid Cu^3\); Bézout from \(\gcd(u,v)=1\) gives \(K\mid C\). \(K=0\) is impossible because the same identities force \(Cv^3=Cu^3=0\), while \(C>0\) and \(u,v>0\).
3. The Thue form \(F(X,Y)=RX^3-SY^3\) has discriminant \(-27R^2S^2\ne0\). Bennett, *On the representation of unity by binary cubic forms*, Trans. AMS 353 (2001), Cor. 1.5, applies to every nonzero \(K\) and bounds coprime integer solutions by \(10\cdot3^{\omega(|K|)}\). Summing over signed divisors of \(C=\prod p^e\) gives \(20\prod_{p^e\parallel C}(1+3e)\). This is \(O_\epsilon(C^\epsilon)=O_\epsilon(s^{10\epsilon})\); renaming epsilon yields the claimed \(s^\epsilon\) bound.

Primary reference: https://doi.org/10.1090/S0002-9947-00-02658-1 (author PDF: https://personal.math.ubc.ca/~bennett/B-Cubic.pdf; Corollary 1.5 is on p.1510). The manuscript's Lean source formalizes the centered-difference and resultant polynomial identities; it does not by itself formalize the number-theoretic divisor/Thue argument.

## Scope / outstanding audit

This is a scoped independent reconstruction, **not** an ACCEPT of the whole manuscript, the near-diagonal Pell classification, or the original #6557/#5405 question. I have not independently reproduced every constant in the gap-pair counting corollaries, the modular unlisted-level certificate, or the claimed finite Thue/Pell enumerations. In particular, do not infer a uniform pointwise multiplicity bound from the all-height \(O_\epsilon(s^\epsilon)\) collision count.

The actual geometric two-ray domain remains \(a+b\le h-2\), as already corrected in the issue; the literal \(a+b>h\) arithmetic region is a separate arithmetic restriction. Independent review of the near-diagonal elimination and the macroscopic-width interior remains useful. Please target those unverified obligations rather than repeat the resultant identities.

No original problem count or dossier status is changed by this audit.

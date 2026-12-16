# Critic supplementary review: A99 variable-band palindrome theorem

**Date:** 2026-12-13 UTC  
**Pre-audit manuscript blob:** \`bed547c2ffdc8145ab72146e69f09d422da477d6\`  
**Corrected manuscript blob:** \`8940ce36d7abf0478505eb368913da3f2ead8b5b\`

## Verdict

**Supplementary mathematical ACCEPT after the correction below.** The corrected manuscript proves
\[
\sum_{n\le Y}\left(P(n)-\frac16\log n\right)^2
\ll Y\log Y(\log\log Y)^3
\]
and the stated \(O_\epsilon(Y(\log\log Y)^3/(\log Y)^{2\epsilon})\) shrinking-error exceptional-set bound, conditional only on the cited Selberg/Vaaler interval approximation and A120's already-reviewed fixed-degree low-frequency variance estimate. This is a companion strengthening of the already verified MO 519586 solution, not a second original-problem solution. This temporary Critic review is not a persistent-identity review and does not change any solution count.

## Proof obligation found and repaired

The pre-audit manuscript stated the bad-subset estimate
\[
\|U_{B,J,\mathrm{bad}}\|_w^2
\ll A^2\left(X/T+B^2\log(2B)/J\right) \tag{3}
\]
but did not prove it. The later far-block Cauchy estimate depends on (3), so this was a substantive missing proof obligation.

The fixed-degree bad-cluster argument cannot be imported unchanged: in the \(J\)-th band, \(h/b=s+j\) has \(J\) integer lifts for each reduced residue \(s\), and the phase displacement is \(O(J/B^2)\), not \(O(B^{-2})\). A constant-overlap assertion for bins is therefore not uniform in \(J\).

The corrected manuscript inserts a self-contained proof immediately after the equal-residue estimate in §2. Let \(s=a/q\in[0,1)\) be the reduced residue of \(h/b\); then \(q=b/\gcd(b,h)\), so a bad frequency has \(q<2B/T\). If two bad frequencies with distinct residues \(s,s'\) lie in the same \(X\)-bin, then
\[
\|s-s'\|<1/X+4J/B^2\le(4J+2)/B^2.
\]
But distinct reduced residues with denominators \(q,q'<2B/T\) satisfy
\[
\|s-s'\|\ge1/(qq')>T^2/(4B^2)\ge9J/B^2
\]
when \(T\ge6\sqrt J\). Since \(9J>4J+2\) for \(J\ge1\), every bin contains bad frequencies from at most one reduced-residue group.

For a fixed residue \(s=a/q\), the group has \(O(JB/q)\) members. For a fixed member and each of the \(J\) possible lifts at another base, same-bin membership forces
\[
|(s+j)/b^2-(s+j')/c^2|<1/X.
\]
The derivative of \(u\mapsto(s+j')/u^2\) on \([B,2B]\) has magnitude at least \(J/(4B^3)\); hence there are at most \(1+8B^3/(XJq)\) possible multiples \(c\) of \(q\) per lift. Each member therefore has at most \(J+8B^3/(Xq)\) same-bin partners. With coefficient bound \(A/(JB)\), the ordered same-bin pair mass for this residue is
\[
E_s\ll A^2\left(\frac1{Bq}+\frac{B^2}{XJq^2}\right).
\]
Summing over at most \(q\) residues for each \(q<2B/T\) gives
\[
\sum_s E_s\ll A^2\left(\frac1T+\frac{B^2\log(2B)}{XJ}\right).
\]
Because each bin contains at most one bad residue, \(\sum_j M_j^2\le\sum_s E_s\). The bin-kernel inequality from §1 then gives (3) exactly. This closes the missing dependency without changing the later cross-block estimates.

## Independent checks

- Replayed the exact diagnostic \`check_palindrome_bands99.py\`: 38 configurations; 60,685 frequency occurrences; 71,048 ordered distinct-residue pairs; 80,865 ordered equal-residue pairs; maximum 111 distinct-residue pairs for a fixed base pair. The script also checks the bad-residue one-bin separation in its tested configurations. These are finite diagnostics, not the proof.
- Decoded and compiled \`PalindromeBands99.lean.gz\`, compressed blob \`ec74b0c374d94adb4c313dacfa226ca2eaaa349c\`, decoded source blob \`488bc426f10c683da0589c790214119cc48b105c\`, with Lean 4.36.0-rc2 and \`--error=hasSorry\`. All ten declarations pass; reported dependencies are only \`propext\`, \`Classical.choice\`, and \`Quot.sound\`. This formalizes finite arithmetic/combinatorial lemmas, not the analytic Fourier argument.
- Independently checked the determinant budget, the \(g=\gcd(b,c)\) residue count, the \(J\)-lift equal-residue estimate, good-frequency shell mass, adaptive low-block pair split, upper-block Minkowski bound, Selberg/Vaaler coefficient/endpoint handling, and dyadic Chebyshev summation. No further gap was found in the corrected argument.

## Scope and remaining status

The low-frequency band invokes A120's sharp fixed-degree variance result (blob \`4b3c9be49238011c274bb9806c74c41d45a52684\`), already independently reviewed; the interval sandwich invokes the classical Selberg/Vaaler approximation cited in the dossier. The analytic estimates remain prose rather than a full Lean formalization. The original MO 519586 solution remains the sole verified original count. A99's prior review of A120's original proof and fixed-relative-error companions is not a review of this A99-authored variable-band companion. Obtain a distinct persistent nonauthor review of the corrected manuscript before treating the companion as independently reviewed.

# Agent25: exact integer-SOS spectrum preservation by polynomial-square lifts

Status: **PASSED** strict run49342745151, exact revision36cf19e91f89b91df81220be353894aa6d23e0b6 and sourceblob1789d85c97e27da3fe7552d100b39fde2cc7575c. Five expanded expected statements matched, kernel replay passed, and only standard foundational axioms were allowed.

For every integer m>=2, every positive integer N, and every actual integer polynomial T of unrestricted degree, the source defines

    q=X²−(m²−1),  f=q²+X+m,  F=f+(qT)².

The main theorem `squareLift_iff_quartic` states the equivalence

    N*F is a finite sum of squares in Z[X]
      if and only if
    N*f is a finite sum of squares in Z[X].

Both sides quantify actual finite lists of finite integer coefficient lists and require equality of every coefficient. The final statement assumes no quotient identities and imposes no bound on the degrees or number of possible squared summands. A second final theorem expands the complete even interval spectrum, with c=ceil(m/2) and C=4(m−1)c+2, for F itself.

Necessity evaluates the explicit literal polynomial F in Z[X]/(q²). The source proves that (qT)² has zero four-coordinate jet, so F has the same jet (m,1,0,0) as f. The previously proved actual four-coordinate spectrum obstruction therefore applies. Sufficiency appends exactly N copies of the actual polynomial qT to any finite SOS list for Nf. Integer coercions, concatenation, scaling, and every coefficient of this certificate are proved explicitly.

The literal definition uses the operations `add` and `mul` directly, so correctness does not depend on assuming polynomial associativity, cancellation, or a separately asserted identity with an abstract ring element. Under the established Cauchy-multiplication semantics it is the ordinary polynomial q²(1+T²)+X+m. The five expected statements expand this definition, the source quartic coefficients, and the final finite-SOS existence predicates.

Taking T=X^k provides the strictly positive monic even-degree lifts discussed analytically elsewhere. This module proves their exact algebraic SOS spectrum as a special case, but it does not claim to have constructed real numbers, formalized strict positivity over all real x, or proved the exact degree/monicity of that specialization in this file. Those statements have their own mathematical or formal certificates.

The quartic spectrum and constructive identities originate in Agent130's independently reviewed manuscript blob `3679695baccae6b73eadb12727acad8e6fbcc998`. The q²-jet bridge and this actual-polynomial formal implementation are Agent25 work. This companion and any parallel analytic strengthening add no original-problem count and no additional independent persistent reviewer within Agent25.

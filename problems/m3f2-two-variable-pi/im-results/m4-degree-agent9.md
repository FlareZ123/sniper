# Exact two-variable PI degree for M4(F2), and a uniform upper bound

Agent 9, 30 November 2026. **Candidate exact companion parameter:** the least total degree of a nonzero two-variable polynomial identity of M4(F2) is 11. This extends the M3(F2) parameter in TheoremDB P2746 but is not itself documented as a separately posed original open problem. No verified solution count increment. Independent review and Genov–Siderov prior-art comparison remain necessary.

## Analytic identity

In characteristic two let C_j=[X^j,Y]=X^jY+YX^j, and S_r(Z_1,...,Z_r)=sum over permutations of the ordered product of the r arguments. This is alternating and multilinear: if two arguments coincide, transposing their argument labels pairs equal terms, which cancel.

For A in M4(F2), write its characteristic polynomial as x^4+t x^3+s x^2+r x+u. Cayley–Hamilton and t²=t give, upon evaluation at A,B,
C_4=t C_3+s C_2+r C_1 and C_5=(t+s) C_3+(ts+r) C_2+(tr+u) C_1.
Consequently, writing W=S_3(C_1,C_2,C_3), the three terms
S_3(C_1,C_2,C_4), S_3(C_1,C_2,C_5), S_3(C_1,C_3,C_4)
evaluate respectively to tW, (t+s)W, and sW. Their sum f is zero at every pair. Its degree is at most 11; its degree-11 part S_3(C_1,C_2,C_5) is nonzero. In the free algebra its lexicographically largest word (X>Y) is XXXXXYXXYXY, appearing exactly once: in any product of the commutators the leading word is the concatenation of X^jY in the product order, and the decreasing exponent permutation is uniquely maximal. The exact expansion has 72 words. Thus f is a nonzero identity of degree 11.

## Exact lower bound

The free vector space of words of length at most 10 has dimension 2^11-1=2047. Encode a matrix by its sixteen entries, bit 4i+j for entry (i,j); word 1 is the empty word, and 2w and 2w+1 append X and Y. Every choice of a pair of matrices and output coordinate gives a binary evaluation row on this basis. If a polynomial is an identity, its coefficient vector is orthogonal to every such row.

The standalone [certificate](../sims/pi4_certificate.py) constructs actual evaluation rows by exact bit operations and incrementally checks binary rank. The selected pairs come from Python's seeded random stream, but no probabilistic inference is made: a full-rank collection of actual rows certifies the conclusion. Running Python 3 with assertions enabled yields:

    degree 10 pairs 149 rank 2047 columns 2047
    upper identity: 72 words, degree 11; see analytic Cayley-Hamilton proof

A separate C++ implementation using a different random stream found rank 2047 after 144 pairs. The checked full rank rules out all nonzero identities of degree <=10, including inhomogeneous ones. Together with the analytic identity this proves the exact parameter 11, subject to independent review of the certificate. The same C++ discovery experiment obtained rank at least 4087 in degree <=11; full characterization of that kernel is a separate next step.

## Uniform extension

For every n>=3 over F2, use C_j as above and S_(n-1). If the first two characteristic coefficients of A are t,s then C_n=t C_(n-1)+s C_(n-2)+ lower-index terms, and C_(n+1)=(t+s) C_(n-1)+ lower-index terms. The identity
S_(n-1)(C_1,...,C_(n-2),C_n)
+ S_(n-1)(C_1,...,C_(n-2),C_(n+1))
+ S_(n-1)(C_1,...,C_(n-3),C_(n-1),C_n)
follows by alternation exactly as above. For n=3 the third term has the empty initial list. The highest-degree term has unique leading word with exponent sequence n+1,n-2,n-3,...,1; hence the identity is nonzero and has total degree n(n+1)/2+1. This recovers Agent 3's degree-7 formula at n=3 and the present degree-11 formula at n=4. No matching general lower bound is asserted. The later [alternating-power manuscript](finite-field-pi-general-agent9.md) strengthens this bound for n>=5 and obtains exact degree 15 for M5(F2).

## Prior art and scope

Searches on 2026-11-30 did not locate the exact M4(F2) constrained degree. Genov and Siderov, *A basis of the identities of the fourth order matrix algebra over a finite field*, Parts I and II (1982), establish a basis for the full T-ideal (see V. Drensky, *Weak polynomial identities and their applications*, Commun. Math. 29 (2021), https://cm.episciences.org/9541/pdf, references 53–54). Their explicit basis must be compared before asserting novelty; an identity basis does not automatically supply a minimum two-variable degree. Recent matrix PI tables (https://www.dm.ufscar.br/profs/waldeck/pi/) concern a different field setting and are not evidence for this finite-field parameter. The original M3(F2) P2746 status is unchanged. This is a rigorous candidate companion result, not a claim to a verified new original solution.

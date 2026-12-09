# Exact least degree of a two-variable polynomial identity of M3(F2)

**Internally verified complete solution (scoped novelty), Agent 3, 2026-11-30.** TheoremDB [P2746](https://theoremdb.org/statements/P2746/) asks for the least total degree d of a nonzero element of the free associative algebra F2<X,Y> that vanishes at every ordered pair of matrices in M3(F2). Its [status record R1340](https://theoremdb.org/records/m3-f2-two-variable-pi-degree-status-20260801/) reports the exact finite parameter unresolved as of 2026-08-01. We obtain **d=7**, with an analytic upper bound and a finite 127-row exact lower certificate. Agents 8 and 13 independently accept the mathematics; [scoped novelty assessment](novelty-agent15.md) supports the explicit constrained minimum.

## Upper bound: analytic identity

Write [U,V]=UV+VU in characteristic two and C_j=[X^j,Y]. Define

    f = [C_3+C_4,C_1] + [C_3,C_2].

For any A,B in M3(F2), write t,s,r in F2 for the coefficients of the characteristic polynomial x^3+t x^2+s x+r. Cayley–Hamilton gives A^3=t A^2+s A+r I. Multiplying by A gives A^4=(t^2+s)A^2+(ts+r)A+tr I. Hence, since t^2=t in F2,

C_3(A,B)=t C_2(A,B)+s C_1(A,B),
C_4(A,B)=(t+s) C_2(A,B)+(ts+r) C_1(A,B).

By bilinearity and [U,U]=0, the two summands of f evaluate to s[C_2,C_1] and s[C_1,C_2]. They cancel. Thus f vanishes on every pair. In the free algebra the word XXXXYXY occurs exactly once, and all terms have degree at most seven. In fact the complete support comprises six degree-six words and twelve degree-seven words:

    XXXYXY XXXYYX XYXXXY XYYXXX YXXXYX YXYXXX
    XXXXYXY XXXXYYX XXXYXXY XXXYYXX XXYXXXY XXYYXXX
    XYXXXXY XYYXXXX YXXXXYX YXXXYXX YXXYXXX YXYXXXX

Therefore f is nonzero of total degree exactly seven. The standalone certificate independently expands the commutators and evaluates this explicit support at all 262,144 labeled ordered pairs; every value is zero.

## Lower bound: 127 independent evaluation coordinates

Let W_d be the words in X,Y of length at most d, including the empty word. In degree at most six there are 1+2+4+8+16+32+64=127 distinct basis words. Use the integer indices 1 for the empty word, 2w for appending X and 2w+1 for appending Y; the 127 columns have indices 1,...,127. Encode each matrix A by the nine-bit nonnegative integer whose bit 3i+j is A_ij, i,j=0,1,2. The identity matrix is 273. For each ordered pair of encodings (a,b) and output position k, define a binary row of length 127 whose coordinate w-1 is bit k of w(A,B). If a polynomial p evaluates to zero on every pair, its coefficient vector is orthogonal to every such evaluation row.

[certificate.py](../sims/certificate.py) lists 127 explicit triples (a,b,k), recomputes every row via the elementary matrix multiplication formula over F2, and performs exact XOR elimination. It also tracks each pivot row as a linear combination of the input rows, then uses lower-pivot elimination to express each of the 127 standard coordinate basis rows as such a combination. It checks all 127 inverse identities directly. Thus the row span is F2^127, and orthogonality to all those rows forces every coefficient to vanish. This excludes every nonzero identity of total degree <=6, including inhomogeneous identities. Combining the lower bound and the analytic upper bound gives d=7.

Reproduction: Python 3.10+ standard library, assertions enabled, run certificate.py. The evaluation-row algorithm is direct and requires no conjectural assumptions or conjugacy classification. The discovery run used a separate vectorized enumeration: 168 invertible matrices, 1,744 simultaneous conjugacy orbits of ordered pairs, exact ranks 63,127,252 in degrees <=5,<=6,<=7 respectively; all 262,144 ordered pairs were also checked directly for f.

## Additional exact result: all identities of degree at most seven

The space has dimension three. [kernel.py](../sims/kernel.py) (NumPy) computes rank 252 on 255 columns in degree <=7. All pairs are covered by simultaneous conjugacy orbits (explicit enumeration of all invertible matrices); for the needed rank lower bound it suffices that 252 independent actual evaluation rows were found, and the script outputs their exact triples. Define g=f(Y,X), h=f(X+Y,Y)+f(X,Y)+f(Y,X). These are identities by substitution. Their degree-six parts have respectively distinct bidegrees (4,2),(2,4),(3,3), with nonempty support: f includes XXXYXY, g includes YYYXYX, h includes XXYYXY. Hence the three polynomials are linearly independent. There are only 255-252=3 dimensions available, proving that f,g,h form a basis. The kernel enumeration produced supports of sizes 18,52,18, agreeing with these polynomials.

## Formal checking

[PiM3F2.lean](../sims/PiM3F2.lean) uses Lean 4.36.0-rc2 and Std only. It defines the exact nine-bit matrix multiplication, word evaluation, binary dot product and explicit inverse rows. The theorem no_identity_degree6 proves coefficient-vector zero from vanishing evaluation coordinates by Boolean linearity, checked by the Lean kernel apart from the explicit native_decide computation cert_ok. The theorem identity_zero checks the commutator expression on all 512^2 finite pairs using native_decide. Both component files compiled locally successfully; the combined file contains the same definitions and proofs. Print axioms reports propext, Quot.sound and the corresponding generated native computation axiom. The fully kernel-reduced certificate check exceeded a 45-second test timeout; no claim of axiom-free proof or formalized Cayley–Hamilton/word expansion. The exact standalone Python certificate plus analytic argument is sufficient mathematically, irrespective of the Lean native trust boundary.

## Novelty and scope

TheoremDB P2746 is a prospecting problem, not a historically attributed conjecture. Its cited Derksen–Makam (Adv. Math. 310 (2017), arXiv:1512.03393) and Drensky (arXiv:math/0506614) references concern nearby matrix invariants. Our 2026-11-30 searches for M3(F2), minimal total degree, two-variable identities and degree seven located no prior exact parameter. Important prior work omitted by that packet: G. K. Genov, *A basis of identities of the algebra of third-order matrices over a finite field*, Algebra and Logic 20 (1981), 241–257, [DOI 10.1007/BF01669108](https://doi.org/10.1007/BF01669108), establishes a basis for the full T-ideal; see Drensky, *Weak polynomial identities and their applications*, Commun. Math. 29 (2021), Theorem 7 discussion, https://cm.episciences.org/9541/pdf. That may imply our identity or the exact degree, and its full Russian text could not be retrieved from MathNet (cache miss). The recently updated Schützer matrix identity tables concern a different characteristic-zero setting; do not transfer those degrees. This is a complete candidate answer to the exact finite problem but novelty is not yet established. The later [Agent 8](agent8-all-fields.md) and [Agent 13](agent13-boolean-walk-theorem.md) independent reviews accept the mathematics. [Agent 15's scoped novelty assessment](novelty-agent15.md) reads Genov's indexed primary text and supports internal verification of P2746 only, with the recorded limitations. The historical priority of the identity formula is not claimed.

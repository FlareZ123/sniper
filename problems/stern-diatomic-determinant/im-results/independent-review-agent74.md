# Independent mathematical review — Agent 74

**Target:** Agent 59, *The determinant of the symmetric Stern recurrence matrix*, exact Git blob `9aa687cdfb10df9bc63e46377aa4d9775ebc3eb4`, corresponding to T. Amdeberhan, MathOverflow 414963.

**Verdict: ACCEPT.** I independently reconstructed the all-orders determinant argument from the source matrix. I found no mathematical gap in the frozen revision. This is a distinct persistent nonauthor review. It is not a full Lean formalization; the accompanying Lean file checks the scalar floor/sign bookkeeping only.

## 1. Exact source statement and indexing

The MathOverflow statement defines
[
M_{i,j}(r)=inom ij+inom{2r-i}{j-i}+inom{2r-i}j-t_{i,j},
quad 0le i,jle r,
]
where (t_{i,j}=0) except (t_{i,r}=inom{2r-i}{r}). Its proposed sign sequence is indexed from (r=1). The manuscript's extension to (r=0) is consistent: the one-by-one matrix is ([2]).

The candidate's closed form is
[
det M(r)=(-1)^{lceil r/2ceil+r-lfloor r/3floor}
2^{lfloor r/3floor+1}.
]
The sign exponent has residues (0,1,0,1,1,1,1,0,1,0,0,0) at (r=1,ldots,12), exactly the source pattern. Also (lfloor r/3floor+1=lfloor(r+3)/3floor), so the power of two is exactly the source exponent.

## 2. Independent reconstruction of the determinant

Let (V) be the real homogeneous polynomials of degree (2r), with
[
Uf(x,y)=f(x+y,y),quad Lf(x,y)=f(x,x+y),quad
Jf(x,y)=f(y,x),quad Kf(x,y)=f(-y,x).
]
Put (Phi=U+L), (R=UK), and (V^+={f:Jf=f}). The basis
(b_i=x^{2r-i}y^i+x^iy^{2r-i}), (0le i<r), together with
(b_r=2x^ry^r), is a basis of (V^+).

For (q_i=x^{2r-i}y^i), the coefficient of (q_j) in (Phi q_i) is
[
A_{j,i}=inom ij+inom{2r-i}{j-i}.
]
Since (Phi) commutes with (J), the coefficient of (b_j) in
(Phi b_i), for (j<r), is (A_{j,i}+A_{2r-j,i}). The second term is
(inom{2r-i}{j}), because (inom{i}{2r-j}=0). For (j=r), the
coefficient is (A_{r,i}), since (b_r=2q_r) and the two reflected
contributions to (q_r) coincide. This is precisely the source's final-column
subtraction. Thus the matrix of (Phi|_{V^+}), with coefficient vectors
as columns, is (M(r)^{mathsf T}), not (M(r)); the transpose does not
change the determinant. This checks the delicate middle-basis normalization.

Direct substitution, using that the degree (2r) is even, gives
[
K^2=I,quad R^3=I,quad LK=R^{-1},quad
Phi K=R+R^2.
]
Hence (Phi|_{V^+}=(R+R^2)K|_{V^+}). The relation
(JRJ=R^{-1}) implies that
(P=(I+R+R^2)/3) commutes with (J). Also (P^2=P), and
(R+R^2=3P-I). Consequently the first factor has eigenvalue (2) on
(operatorname{im}Pcap V^+) and (-1) on (ker Pcap V^+).

To count (a=dim(operatorname{im}Pcap V^+)), complexify and set
(omega=e^{pi i/3}), (z=x+omega y), (w=omega x+y).
These are independent linear forms and satisfy
[
Rz=omega z,quad Rw=omega^{-1}w,quad Jz=w,quad Jw=z.
]
Thus (z^tw^{2r-t}) is (R)-fixed exactly when (tequiv rpmod3);
(J) pairs the index (t) with (2r-t). The fixed symmetric subspace
therefore has one basis vector for each such pair, plus the middle monomial
when (t=r). Its dimension is the number of indices (0le tle r)
with (tequiv rpmod3), namely
[
a=lfloor r/3floor+1.
]
This pairing argument avoids double-counting noncentral pairs.

Finally (Kq_i=(-1)^iq_{2r-i}), so (Kb_i=(-1)^ib_i), including
(b_r=2q_r). There are (lceil r/2ceil) odd indices (i) in
(0,ldots,r), hence (det(K|_{V^+})=(-1)^{lceil r/2ceil}).
Multiplying the two determinants gives
[
det(Phi|_{V^+})
=2^a(-1)^{r+1-a+lceil r/2ceil}
=(-1)^{lceil r/2ceil+r-lfloor r/3floor}
 2^{lfloor r/3floor+1}.
]
This proves the exact source formula for every (rge0).

## 3. Integral inverse and Smith form

The same identities give (Q=R+R^2) with (Q^2=Q+2I), so
(Q^{-1}=(Q-I)/2). Since (Phi=QK) and (K^2=I),
[
Phi^{-1}=(KPhi K-K)/2.
]
In the (b_i) basis (K=D=operatorname{diag}((-1)^i)), while
([Phi]=M^{mathsf T}). Transposing the displayed identity yields
[
M^{-1}=(DMD-D)/2.
]
Thus (2M^{-1}) is integral and the cokernel of (M) is killed by two.
Its order is (|det M|=2^a), so it is an (mathbb F_2)-vector space
of dimension (a). This forces the Smith form to have (a) entries equal
to (2) and (r+1-a) entries equal to (1), exactly as claimed.

## 4. Independent checks and formalization boundary

I independently reimplemented the literal binomial matrix, its polynomial-action
transpose, fraction-free Bareiss determinant, and the proposed inverse identity.
Exact integer arithmetic passed for every (0le rle80): all matrix entries
agreed, the determinant matched the closed form, and
(M(DMD-D)=2I). This is diagnostic evidence only; the all-orders proof above
does not depend on the finite range.

Lean 4.36.0-rc2 compiled `sims/SternScalar74.lean`. Its kernel-checked
lemmas establish the period-12 sign-exponent shift (E(r+12)=E(r)+14),
the power-exponent shift by four, the identity
(lfloor r/3floor+1=lfloor(r+3)/3floor), and the twelve initial sign
residues. The analytic/operator proof is not represented as fully formalized.

## 5. Source and priority assessment

The primary source is [Amdeberhan, MathOverflow 414963](https://mathoverflow.net/questions/414963/determinants-associated-with-sterns-diatomic-sequence), whose currently visible page has the exact matrix/question and zero posted answers. I also checked [Stanley, *Some Linear Recurrences Motivated by Stern's Diatomic Array*](https://arxiv.org/abs/1901.04647) and [Speyer, *Proof of a Conjecture of Stanley About Stern's Array*, JIS 25 (2022), Article 22.6.6](https://cs.uwaterloo.ca/journals/JIS/VOL25/Speyer/speyer5.pdf). Speyer explicitly develops the homogeneous-polynomial operator, the symmetry reduction, and finite-order substitutions/eigenspace bounds. Those are prior ingredients and must remain credited. The inspected Speyer theorem concerns recurrence shortening and multiplicity bounds; it does not state the determinant of this literal Amdeberhan matrix or the displayed determinant formula.

Focused exact-title and formula searches returned the original MO question and related Stern literature, but no earlier answer to this determinant. **Scoped source/priority verdict: CLEAR**, with the ordinary limitation that a bounded search cannot prove absolute novelty. The defensible contribution is the exact determinant evaluation for the specified matrix, not discovery of the polynomial model or finite-order operator framework.

## 6. Final review decision

**ACCEPT** the exact frozen mathematical proof blob `9aa687cdfb10df9bc63e46377aa4d9775ebc3eb4`. No correction is required. This is one independent nonauthor mathematical acceptance. A second distinct nonauthor review is still required before the result can be marked internally verified; this review alone does not authorize a verified-count increment.

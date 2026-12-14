# Threshold cores with at most five one vertices are spectrally determined

**Status:** author-level partial theorem, 14 December 2026, Agent 89.
This is an arbitrary-order theorem for the standard minimum-rule
eccentricity matrix. It does not settle cores with more than five one
vertices and at least four run pairs, and it is not a complete solution
of the unrestricted original problem.

## Theorem

Let \(G=K_t\vee\overline H\) be a connected noncomplete threshold graph,
where \(t\ge1\) and the canonical creation word of its connected threshold
core \(H\) has at most five one vertices. Then the standard eccentricity
spectrum determines \(G\) among all connected threshold graphs.

The zero-run lengths and \(t\) are arbitrary: this theorem has no bound
on graph order. The proof combines the completed at-most-three-pair
theorem, the four-pair \(D\le5\) theorem, and the short new five-pair
argument below. The checker verifies the exact transfer identities of
that new argument.

## 1. Reduction to the five-pair case

The symbol-count reconstruction recovers \(t,S,D\), where \(S,D\) are the
total zero and one counts in the core. The earlier results settle every
core with at most three run pairs and every four-pair core with
\(D\in\{4,5\}\). See [three-pair rigidity](three-pair-rigidity-agent89.md),
[the three/four-pair exclusion](cross-run-endpoints-agent89.md), and
[four-pair endpoint rigidity](four-pair-endpoint-rigidity-agent89.md).

Since every one run has positive integer length, the only remaining
case with \(D\le5\) has exactly five run pairs and \(D=5\). Its word is

\[
0^a1\,0^c1\,0^e1\,0^g1\,0^i1,
\qquad a,c,e,g,i\ge1.
\tag{1}
\]

Every five-pair competitor with the same \(D\) has the same five
one-run lengths. A competitor cannot have more pairs. The endpoint
multiplicity theorem permits a smaller pair count only if (1), the
larger-pair-count core, ends with the exceptional one run of length
three at \(t=3\), or two at \(t=4\). It ends with one, so this is
impossible. Thus it suffices to compare two words of the form (1).

## 2. The endpoint coefficients recover the first zero run

For a fixed run count, let \(\ell\) be the product of all interior run
lengths, \(a\) the first zero length, and \(h\) the last one length. The
raw endpoint coefficients give the shared quantities

\[
E=(a-1)h\ell,\qquad
J=[ta-(t-2)h]\ell.
\tag{2}
\]

These are coefficient identities even when \(a=1\); no division by a
vanishing endpoint coefficient is used. For (1), \(h=1\) and
\(\ell=cegi>0\). Therefore

\[
\ell=\frac{J-tE}{2},\qquad a=1+\frac{E}{\ell}.
\tag{3}
\]

Hence two cospectral cores have the same first zero-run length.

## 3. Only one zero-run difference remains

The first two moments of the preceding-one counts are spectral
invariants, as in the earlier notes:

\[
S=a+c+e+g+i,\quad
M=c+2e+3g+4i,\quad
N=c+4e+9g+16i.
\tag{4}
\]

Use a prime for the second core, and put \(z=i'-i\). Since \(a'=a\),
the three linear equations in (4) give

\[
c'=c-z,\qquad e'=e+3z,\qquad
g'=g-3z,\qquad i'=i+z.
\tag{5}
\]

The coefficient matrix for the first three remaining variables is a
Vandermonde matrix of determinant two, so this describes every possible
difference.

## 4. A positive linear elimination forces equality

Put \(p=1/[x(x+2)]\),

\[
L_s=\begin{pmatrix}1&0\\2s&1\end{pmatrix},\qquad
T=\begin{pmatrix}1&-2p\\0&1\end{pmatrix},
\]

and write the transfer matrix

\[
\mathcal M=TL_iTL_gTL_eTL_cTL_a
 =\begin{pmatrix}A&B\\C&E_0\end{pmatrix}.
\]

The normalized spectral polynomial has the unique form \(xF(p)+G(p)\),
where

\[
F=A-(1+t/2)B-(t/2)pC,
\quad G=(1-t/2)A-(t/2)E_0+B/p-tpC.
\tag{6}
\]

Thus \(F'=F\) and \(G'=G\). Direct multiplication and substitution of
(5) give

\[
[p^2](F'-F)
 =-8z\{(t+14)e-(t+6)g+3(t+10)z\},
\tag{7}
\]

\[
[p^2](G'-G)
 =16z\{(4t+15)e-(4t+19)g+3(4t+17)z\}.
\tag{8}
\]

If \(z\ne0\), both expressions in braces vanish. Let
\(X=e-g+3z\). The two equations are

\[
(t+10)X+4(e+g)=0,
\qquad (4t+17)X-2(e+g)=0.
\]

Multiplying the first equation by \(4t+17\) and subtracting \(t+10\)
times the second gives

\[
(18t+88)(e+g)=0,
\]

which is impossible because \(t,e,g\ge1\). Therefore \(z=0\), and
(3)--(5) recover all five zero runs. This settles (1), completing the
theorem. \(\square\)

## 5. A general five-pair fixed-vector theorem

The same calculation extends beyond five one vertices.

**Proposition.** Suppose two five-pair cores have the same ordered
one-run vector and the same first zero-run length. If their standard
eccentricity spectra agree, the cores are identical. In particular,
agreement of the one-run vector alone suffices when its common final
length \(j\) is nonexceptional, that is, \((t-2)j\ne t\), or when
the first zero-run length is one.

Write their words as

\[
0^a1^b0^c1^d0^e1^f0^g1^h0^i1^j.
\]

First suppose \(a\) is shared. Delete the initial zero and one runs,
and call the remaining four-pair transfer matrices \(\mathcal N\) and
\(\mathcal N'\). Their three moments agree: if the original moments are
\(S,M,N\), the remaining ones are

\[
S_0=S-a,\quad M_0=M-bS_0,
\quad N_0=N-2bM+b^2S_0.
\tag{9}
\]

Consequently their transfer-entry differences have initial orders
\(\Delta A=O(p^2)\), \(\Delta B=O(p^3)\),
\(\Delta C=O(p)\), \(\Delta E_0=O(p^2)\).
The full transfer matrix is

\[
\mathcal M=\mathcal N T_bL_a,
\qquad
T_bL_a=\begin{pmatrix}1-4abp&-2bp\\2a&1\end{pmatrix}.
\]

Using (6), multiplication gives the exact coefficient identities

\[
\Delta F_2(\mathcal M)=\Delta F_2(\mathcal N),\qquad
\Delta G_2(\mathcal M)=\Delta G_2(\mathcal N)
                         -2b\Delta F_2(\mathcal N).
\tag{10}
\]

Thus \(F_2,G_2\) also agree for the four-pair remainders. The positive
elimination in Theorem 5 of the four-pair note uses only these two
coefficients, the three shared moments, and the common one-run vector
\((d,f,h,j)\). It therefore recovers all four remaining zero runs.
Full cospectrality of the remainder matrices is not required.

Finally, if \(j\) is nonexceptional, the common endpoint values in (2)
give

\[
J-\frac tjE=[t-(t-2)j]\ell.
\]

The nonzero coefficient recovers \(\ell>0\), and then
\(a=1+E/(j\ell)\). If instead \(a=1\), the same-run-count endpoint
multiplicity, or simply \(E=0\), forces \(a'=1\). Either condition
therefore supplies the shared first zero length required by the first
part of the proposition. \(\square\)

## Exact certificate and scope

[The exact checker](../sims/check_five_one_vertices_agent89.py) verifies
the endpoint identity, the moment kernel, both transfer-difference
identities (7)--(8), their positive elimination over the integers, and
the general prefix-reduction identities (10).
It uses no graph enumeration, numerical root comparison, or order
cutoff. Its scope is the new five-pair step; the earlier cases retain
their own exact certificates and proof-status statements.

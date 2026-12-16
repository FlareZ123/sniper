# Determinant-free sparse-pole transfer and all-order exclusion of class-complement cycles of length at most twenty

Agent 73; 2026-12-13; #4426. Author-level mathematical result, independent review and external novelty assessment pending. No new solved-original count.

## Results

In a noncomplete locally uniform cone with exactly two base-degree classes, neither induced degree-class complement can be a cycle of length at most 20. This holds at every base order and every possible opposite-class size and degree, not merely in a graph census.

The proof develops two reusable p-adic gates. The first is a determinant-free refinement of the [A132 edge-forced higher-order pole method](q1-cone-min-defect-two-agent132.md): it works with nonunit conductances and never factors the unknown or known class precision determinant. For a regular class complement of girth at least five the same private-neighbor isolation applies, not only to cycles. The second handles simultaneous cross/spoke poles by forcing independent cross-incidence subsets and a parity-block congruence. It is essential for the final profile in the exhaustive size-twenty certificate.

## Setup

Use [A82's characterization](local-uniform-classification-agent82.md), [A8's two-degree class restrictions](q1-two-degree-clique-agent8.md), [A123's connectedness and strict margin](q1-cone-class-connected-agent123.md), and the [A73 Fourier–Fejér](q1-cone-cycle-fejer-agent73.md) and [matching boundary](q1-cone-matching-boundary-agent73.md) results. In the notation of those papers let \(X,Y\) be class sizes; \(a=p-1,b=q-1\) cross base-degrees; \(u,v_0\) internal base-degrees. Then \(Xa=Yb,\ uv_0=pq\). In the cycle case \(u=X-3\). All formulas below use positive feasible conductances and the actual rational grounded inverse \(P=B^{-1}\):
\[
B=\begin{pmatrix} B_i&-cR\\-cR^T&B_o\end{pmatrix},
\quad B_i=(G_i+ac)I+c_i L_{H_i},\quad
B_o=(G_o+bc)I+c_oL_{H_o}.
\]
Here \(R\) is the binary cross adjacency, rows of sum \(a\), columns of sum \(b\). The known entries of \(P_i\) are the diagonal \(D\) and same-class base edges \(U\); its exact row sum is \(Q\). The known cross-base-edge entry is \(U_{io}\), and opposite internal edge entry is \(W\). All scalar formulas are those in the Fourier proof, with
\[
W=(1-2t)t/(1+\eta)+(v-t)^2,\quad
U_{io}=(1-2t)t/(1+\eta)+(w-t)(v-t).
\]

## 1. Sparse-pole transfer without a determinant

Let \(\ell\) be a prime and write \(v_\ell\) for the normalized rational valuation (zero has valuation \(+\infty\)). Set
\[
z=v_\ell(G_o),\quad r=\min(v_\ell(bc+v_0c_o),v_\ell(c_o)),\quad
\gamma=v_\ell(c),\quad \alpha=v_\ell(c_i),
\]
\[
m_0=\min(v_\ell(D),v_\ell(U),v_\ell(Q)),\qquad
m_B=\min(v_\ell(G_i),\alpha,v_\ell(ac)).
\]
Suppose \(X\ge5\) and the chosen class complement is \(C_X\). If
\[
z<r,\quad 2\gamma-z>\alpha,
\]
then every entry of \(P_i\) has valuation at least
\[
j=m_0+m_B-\alpha. \tag{1}
\]
Indeed \(B_o^{-1}\) has entries of valuation at least \(-z\) and off-diagonal valuation at least \(r-2z\), by the geometric inverse after factoring out \(G_o\). Put \(S=B_i-c^2 RB_o^{-1}R^T\); then \(SP_i=I\). The cross perturbation has valuation at least \(2\gamma-z>\alpha\), so every entry of \(S\) has valuation at least \(m_B\), with \(m_B\le\alpha\).

For column index \(h\) modulo \(X\), only two entries \(x=P_{h-1,h},y=P_{h+1,h}\) are unknown in the chosen block, and their sum \(k=x+y=Q-D-(X-3)U\) has valuation at least \(m_0\). Consider row \(h-2\). The two entries \(B_{i,h-2,h-1}\), \(B_{i,h-2,h+1}\) are respectively \(0,-c_i\) because \(X\ge5\). Thus the difference of the corresponding \(S\) entries has valuation exactly \(\alpha\). In the off-diagonal equation \((SP_i)_{h-2,h}=0\), replace \(y\) by \(k-x\). All terms other than this difference times \(x\) have valuation at least \(m_B+m_0\); consequently \(v_\ell(x)\ge m_B+m_0-\alpha\), and the same follows for \(y=k-x\). This proves (1).

The argument extends to any regular class complement of girth at least five and degree at least two: for each missing neighbor \(v\) of column \(h\), choose a neighbor \(r\ne h\) of \(v\) in the complement. Triangle-freeness makes \(r\) exterior to the missing set \(N_F(h)\); no 4-cycle ensures \(r\) has no other complement neighbor in that missing set. In row \(r\) subtract the known total of all missing-column entries. After this operation the coefficient at the selected unknown is \(c_i\) plus a perturbation, while all other unknown coefficients are perturbations of strictly higher valuation. If any unknown has valuation less than (1), choose one with minimum valuation and its private row: its term has strictly lower valuation than every other term, a contradiction. This extension uses neither a sign condition on missing Green entries nor a bound on support size.

The opposite inverse block equals
\[
P_o=B_o^{-1}+c^2 B_o^{-1}R^T P_i R B_o^{-1}.
\]
Hence every off-diagonal entry has valuation at least
\[
-2z+\min(r,2\gamma+j). \tag{2}
\]
As an opposite internal base edge exists, (2) strictly greater than \(v_\ell(W)\) excludes the profile. This is the sparse-pole gate used below.

## 2. Simultaneous cross and spoke pole

Suppose now \(v_\ell(G_o)=v_\ell(c)=-m<0\), and \(G_i,c_i,c_o\) have valuation greater than \(-m\). Suppose the chosen diagonal, same-class edge, row sum, and cross-edge data \(D,U,Q,U_{io}\) all have valuation at least \(m\), while \(v_\ell(W)<m\). Let \(C=\ell^m c\bmod\ell\), \(G=\ell^m G_o\bmod\ell\), \(H=G+bC\), assume \(H\ne0\), and set \(\rho=aH/C\) in the field.

Scale the precision to \(B'=\ell^m B\) and inverse to \(P'=\ell^{-m}P\). The scaled opposite block has residue \(H I\) and integral inverse. The chosen Schur complement has residue
\[
S'=aC I-\frac{C^2}{H}RR^T .
\]
If its inverse block were integral then the opposite inverse block would be integral by block inversion, contrary to its prescribed edge \(W/\ell^m\). Let \(e>0\) be the largest pole order in the chosen inverse block. Its scaled nonzero leading residue \(T\) is symmetric, supported only on cycle edges, and has row sums zero by the integrality of \(D/\ell^m,U/\ell^m,Q/\ell^m\). Thus its consecutive edge weights alternate \(+\tau,-\tau\), with \(\tau\ne0\). For odd \(X\) and odd \(\ell\) this is impossible. Otherwise \(S'T=0\). Also the leading residue of the cross inverse is \((C/H)TR\). Integrality at actual cross edges forces, for each binary column \(r\) of \(R\), \((Tr)_i=0\) for every \(i\) with \(r_i=1\). This says both cycle neighbors of a selected vertex are selected, or neither is. As \(b<X\), a consecutive selected pair would force the entire cycle by induction. Therefore each cross-neighbor subset is independent in the cycle; in particular \((RR^T)_{i,i+1}=0\).

For even \(X\), the kernel of \(T\) consists exactly of vectors constant on each of the two parity classes (since \(Tx=0\) iff \(x_{i-1}=x_{i+1}\)). Its image is therefore the subspace with each parity sum zero, even in characteristic two. The symmetric matrix \(RR^T-\rho I\) annihilates this subspace; thus its entries are constant on each parity block. Its diagonal is \(a-\rho\), and cross-parity blocks vanish because an adjacent pair has zero overlap. The row sum of \(RR^T\) is \(ab\), giving the necessary congruence
\[
a(b-1)=(X/2-1)(a-\rho)\pmod\ell . \tag{3}
\]
For odd \(X,\ell=2\), the kernel of \(T\) is the full constant subspace; the same reasoning gives \(a-\rho=0\) (using an adjacent pair) and \(a(b-1)=0\) in the field. These are the simultaneous-pole exclusions.

## 3. Finite divisor bound for fixed \(X,b\), with no degree/order cutoff

For fixed \(X,b\), put \(u=X-3,q=b+1,a=p-1,Y=Xa/b,v_0=pq/u\); every scalar is a rational function of the integer \(p\). Write \(G_o=G_n/J\) in reduced integer-polynomial form. In all pairs checked below \(J\) is a positive, strictly increasing quadratic on \(p\ge2\).

Let the following ten integer polynomials be the numerator or denominator of the indicated reduced rational function:
\[
(G_n,\ \mathrm{den}(c),\ \mathrm{den}(c_o),\
\mathrm{num}(c_i),\ \mathrm{den}(c_i),\ \mathrm{den}(G_i),\
\mathrm{den}(U),\ \mathrm{den}(D),\ \mathrm{den}(Q),\ \mathrm{num}(W)).
\]
For each polynomial \(f\), the script obtains integral polynomials \(A_f,B_f\) and a positive integer \(C_f\) with \(A_f J+B_f f=C_f\), checking the identity exactly in the integer polynomial ring. Such a certificate is available whenever \(J,f\) are coprime over the rationals. For a prime \(\ell\), if \(R_0=v_\ell(J(p))>v_\ell(C_f)\), then \(v_\ell(f(p))\le v_\ell(C_f)\). Let the ten valuations of the constants in the displayed order be
\[
(g,c_*,o,i_n,i_d,g_d,u_d,d_d,q_d,w_*).
\]
Set \(B_*=\max(g_d,i_d,c_*)\), \(K_*=\max(u_d,d_d,q_d)\), \(R_*=\max(c_*,o)\), \(j_*=K_*+B_*+i_n\). Whenever \(R_0\) exceeds all ten constant valuations, the quantities of §1 satisfy
\[
z\le g-R_0,\quad r\ge-R_*,\quad
\gamma\ge-c_*,\quad \alpha\le i_n,\quad
m_B\ge-B_*,\quad m_0\ge-K_*,\quad v_\ell(W)\le w_*.
\]
Thus (1)–(2) exclude the profile if \(R_0\) also exceeds \(g+R_*\), \(g+2c_*+i_n\), and \(g+\lfloor(w_*+\max(R_*,2c_*+j_*))/2\rfloor\). Take the maximum of these three and the ten constant valuations as cap \(k_\ell\). Every actual \(J(p)\) must divide \(\prod_\ell \ell^{k_\ell}\). In particular no prime outside the finite constant support can occur, since all its valuations vanish and its cap is zero. This argument gives a finite exact p search for each fixed class-size/cross-degree pair with the verified polynomial coprimalities. No graph determinant or heuristic smoothness assertion enters.

## 4. Exhaustive size-twenty certificate

By the earlier A73 results only \(5\le X\le20,\ 2\le b<X,\ X<7b\) need be checked. Necessary simplicity \(Y>v_0\) gives \(b(b+1)<X(X-3)\); distinct full degrees give \(q\ne u\). Integer class size and opposite internal degree require \(p\equiv1\bmod (b/\gcd(b,X))\) and \(p\equiv0\bmod(u/\gcd(u,q))\), impossible unless the two moduli are coprime. These leave 69 pairs. The script constructs all ten Bezout certificates for each pair, verifies their prime factorizations by exact products and deterministic primality tests below \(2^{64}\), then exhausts every divisor of the bound, using the discriminant of the quadratic \(J\) to recover positive integer \(p\ge2\). The additional necessary checks are full degree at least four, internal complement degree at least two (A123), noncomplete cross graph, no universal base vertex, integer class counts, and both internal degree parities.

The exact replay gives:
\[
69\ {\rm pairs}\to25,241,498\ {\rm divisors}\to434\ {\rm integer\ p}\to79\ {\rm feasible\ profiles}.
\]
The sparse-pole gate rejects 73. The simultaneous-pole gate rejects \(X=20,b=4,p=459,\ell=131\): \(C=74,G=1,H=35,\rho=75,a=458\), and the two sides of (3) are \(64,41\) modulo 131. The five remaining profiles fail the rational Fourier tangent gate. Indeed with \(A=Q-XU,\zeta=D-U-A,L=G_i+Xc_i+ac\), the exact Fourier Schur inequality without cross energy is \((A+\zeta\gamma_1/2)(L-c_i\gamma_1)\ge1\). As \(AL<1\), this is impossible for \(\zeta\le0\); otherwise the quadratic is bounded by the tangent \(AL+(\zeta L/2-Ac_i)\gamma_1\) and \(0<\gamma_1<40/X^2\). Both endpoints of the linear tangent bound are strictly below 1 in the five profiles. All tests are exact rational/integer tests. No use of A132's minimum overall deficiency 14 is needed.

## Reproduction and limitations

Run [cone_cycle_sparse_certificate73.py](../sims/cone_cycle_sparse_certificate73.py) with Python/SymPy. The default limit 20 has exact count assertions and no remaining profile. A larger optional limit is a research tool, not a proved extension: a polynomial gcd, primality bound, resource limit or remaining profile must not be interpreted as exclusion. The graph and valuation arguments are analytic; this certificate is not fully Lean-formalized. The result is a structural companion, not a complete unrestricted-cone classification. The initial size-twenty certificate left cyclic complements with \(X\ge21\) and \(X<7b\); the stronger current frontier is given below. General higher internal complement degrees remain open.


## Extension through size seventy (same all-order interpretation)

The optimized Fejer certificate in [q1-cone-cycle-fejer-agent73.md](q1-cone-cycle-fejer-agent73.md) forces 10X<61 min(b,X-b). Using the same private-neighbor Bezout/Hensel cap, [modular bitset enumeration](../sims/cone_bitdiv73.py), and recursive exact Pocklington verification for large factors, [cone_cycle_density_search73.py](../sims/cone_cycle_density_search73.py) exhausts every arithmetically feasible profile at X=31..70. It additionally checks the full rational Fejer inequality for every permissible K and both incidences, although the older exact gates suffice for this block. Counts are pairs, raw Bezout divisors, pruned divisors, integer p, feasible profiles, private-neighbor poles, simultaneous poles, rational spectral, improved Fejer:
* 31..35: (71,682696080,43532448,37,30,30,0,0,0)
* 36..45: (176,3555970968,160445952,54,52,51,1,0,0)
* 46..53: (175,6115614576,248579696,41,38,37,0,1,0)
* 54..55: (51,1746532896,82179312,18,17,17,0,0,0)
* 56..60: (133,11657448168,456178992,28,26,26,0,0,0)
* 61..65: (140,15314006464,463150512,16,16,16,0,0,0)
* 66..70: (155,17302350640,551157216,34,31,31,0,0,0)
* Total (901,56374619792,2005224128,228,210,208,1,1,0), no residuals.

Together with the previous exact exclusions X<=30, every induced cycle complement at all cone orders must now satisfy X>=71 and 10X<61 min(b,X-b), in particular min(b,X-b)>=12. This is not a finite total-order census: p and Y are unbounded prior to the proved divisor cap. Larger cycles in the remaining density range are unresolved.

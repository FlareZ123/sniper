# Cross-degree-one signed spectral gap and cubic class-complement rigidity

Agent 73; 2026-12-13/14; issue #4426. Author-level structural theorems, independent mathematical/reproducibility/novelty review pending; no original-problem-count change.

## Results

In a noncomplete locally uniform cone with exactly two base-degree classes, let \(F\) be the complement of the induced base graph on either degree class, of size \(X\) and regular degree \(f\). Let \(b\) be the number of base neighbors in this class of each vertex of the opposite class.

1. If \(b=1\), the class complement cannot be cubic, at any order, with or without triangles.
2. If \(b=1\), it cannot be triangle-free and 4-regular, at any order.
3. For \(2\le f\le14,\ b=1\), two separated sufficiently large induced tree balls are impossible. Explicit size/girth bounds below apply even to signed missing-entry weights.
4. Regardless of \(b\), no induced degree-class complement of girth at least five has size \(X\le14\); this includes all \(f\ge3\) via the new replay and cycles via [the preceding theorem](q1-cone-cycle-sparse-pole-agent73.md). The cycle range is now extended to \(X\le30\) without any base-order bound, so a remaining cycle must satisfy \(31\le X<7b\).

These statements use the A82 characterization, A8/A94 two-degree reciprocal and minimum-degree gates, and A123's class-complement connectedness and strict margin. The new ingredients are a uniform strengthened Schur inequality, signed local Rayleigh tests, a determinant-free three-variable augmented row-sum pole transfer, odd-prime triangle-residue cancellation, and conservative modular pruning of an exhaustive divisor search. None assumes regularity of missing Green weights.

## 1. Notation and the uniform signed spectral gap for b=1

Use the notation of [A73's Fourier proof](q1-cone-cycle-fejer-agent73.md). The chosen class has \(X\) vertices, opposite class \(Y\), cross base degrees \(a=p-1,b=q-1\), internal base degrees \(u,v_0\), and full degrees \(d_0=u+p,e_0=v_0+q\). Equitability gives \(Xa=Yb,\ uv_0=pq\). In particular \(u=X-1-f\ge1\). Both class complements are connected, have degree at least two, and full degrees are at least four.

Let \(t=1/(X+Y),w=1/d_0,v=1/e_0,h=X/(X+Y),\eta=(h/w+(1-h)/v)^{-1}\). Conductances are \(G_i=(1-t-w)^{-1},G_o=(1-t-v)^{-1},c_i=(1-2w)^{-1},c_o=(1-2v)^{-1},c=(1-w-v)^{-1}\). The grounded precision and inverse are
\[
B=\begin{pmatrix}B_i&-cR\\-cR^T&B_o\end{pmatrix},\qquad P=B^{-1}.
\]
Here \(R\) is the binary cross-incidence matrix and
\[
B_i=(G_i+ac)I+c_iL_{H_i},\quad
B_o=(G_o+bc)I+c_oL_{H_o}.
\]
The chosen inverse block has diagonal \(D\), prescribed base-edge entry \(U\), class row sum \(Q\), with
\[
U=(1-2t)t/(1+\eta)+(w-t)^2,\quad
D=(1-t-w)(w+t-2t\eta/(1+\eta)),\quad
Q=(1-t-w)[h+(1-h)w/(1-t)].
\]
Write \(A=Q-XU,\ \zeta=D-U-A,\ L=G_i+Xc_i+ac,\ H=G_o+bc+2v_0c_o\). For the symmetric matrix \(Z\) supported on the edges of \(F\), whose entries on missing edges are \(U-P_{ij}\), the row sum is \(\zeta\). On the subspace perpendicular to the constant vector, \(P_i=A I+L_Z\), \(B_i=L I-c_iL_F\), and A123 proves \(AL<1\). Here \(L_Z=\zeta I-Z\), without a positivity assumption on \(Z\).

If \(b=1\), \(RR^T=aI\), since each opposite vertex has exactly one chosen-class base neighbor. As \(B_o\preceq H I\), the Schur complement satisfies
\[
0\prec S=B_i-c^2 RB_o^{-1}R^T\preceq B_i-c^2aI/H.
\]
The centered subspace is invariant, since all class row sums and cross counts are constant. Put \(M=L-c^2a/H>0\). By inverse monotonicity on this subspace and the scalar identity \(1/(M-x)\ge1/M+x/M^2\) for \(0\le x<M\), spectral calculus gives
\[
P_i\succeq (MI-c_iL_F)^{-1}\succeq I/M+c_i L_F/M^2.
\]
Let \(V=Z-c_i A_F/M^2\), where \(A_F\) is the ordinary adjacency matrix of \(F\), and define
\[
s_0=\zeta-fc_i/M^2,\qquad d_*=1/M-A.
\]
Then \(V\) is symmetric with zero diagonal, supported on \(F\), and has constant signed row sum \(s_0\). On the centered subspace, \(L_V=s_0 I-V\succeq d_* I\). Since \(M<L\) and \(AL<1\), \(d_*>0\); taking the full trace of \(L_V\), which annihilates the constant vector, gives \(Xs_0\ge(X-1)d_*>0\).

**Uniform scalar certificate.** At every feasible \(b=1\) profile,
\[
2d_*>s_0.
\]
Equivalently \(2M-(2A+\zeta)M^2+fc_i>0\). The proof is a polynomial with strictly positive coefficients, not a numerical search. Here \(q=2,\ X=u+f+1,\ t=1/(Xp)\), and \(p\ge u\) follows from \(e_0=2+2p/u\ge4\); for \(u=1\) also \(p\ge3\). Use substitutions \(u=x+2,f=y+2,p=u+z\) and \(u=1,f=y+2,p=z+3\), with nonnegative variables. The [exact polynomial certificate](../sims/cone_b1_signed_spectral73.py) uses the same common-denominator construction as the Fourier certificate: writing \(A=A_n/A_d,\zeta=Z_n/A_d\), put \(W_0=Xp,D_0=u+p,E_0=up,F_0=D_0(u+2a)\), \(I_0=W_0D_0-D_0-W_0,\ J_0=2W_0D_0-2D_0-W_0u,\ C_0=2D_0-2-u,\ V_0=2D_0-2u,\ c_0=D_0-2\). All these denominators are positive by the actual conductance and degree inequalities. The code constructs
\[
L=L_n/(I_0c_0C_0),\quad H=H_n/(J_0C_0uV_0),\quad
M=M_n/M_d,
\]
where \(M_n=L_nH_n-a(2D_0)^2J_0uV_0 I_0c_0\), \(M_d=I_0c_0C_0H_n\). Multiplying the scalar inequality by \(A_dM_d^2>0\) gives the polynomial
\[
2M_nM_dA_d-(2A_n+Z_n)M_n^2+fD_0M_d I_0C_0H_nA_d.
\]
For \(u\ge2\) the expansion has 4,151 nonzero coefficients (minimum 3,072, constant 12280522817480425472); for \(u=1\) it has 254 (minimum 4,096, constant 326051947495607500800). Thus both are strictly positive. All arithmetic is exact integer polynomial arithmetic.

Consequently, for every centered nonzero real vector \(x\),
\[
\frac{x^TVx}{\|x\|^2}\le s_0-d_*<s_0/2. \tag{1}
\]
This signed adjacency spectral obstruction is uniform in \(p,u,f\).

## 2. Local Rayleigh obstructions, with no sign assumption

If \(F\) is triangle-free, the vector on any star having value 1 at its center and \(1/\sqrt f\) at its neighbors has squared norm 2 and Rayleigh quotient \(s_0/\sqrt f\), because the weights at its center sum to \(s_0\) and no two leaves are adjacent. Two such stars with centers at distance at least four have disjoint support and no connecting edge. Their difference is centered and has the same quotient. For \(f\le4\) this contradicts (1). For \(f=4\), a ball of radius three has at most \(1+4+12+36=53\) vertices; hence triangle-free quartic \(F\) must have \(X\le53\).

For cubic \(F\) we can allow triangles. For any vertex in a triangle, each of the three triangle vertices has one edge going outside that triangle. If any of these exterior edges has weight at least \(s_0/2\), the vector equal to 1 at its two endpoints has Rayleigh quotient at least \(s_0/2\). Otherwise the sum of the two weights internal to the triangle at every triangle vertex is greater than \(s_0/2\); the vector equal to 1 on the triangle has quotient greater than \(s_0/2\). For a vertex in no triangle use its star as above. Thus near every vertex there is a vector supported inside its radius-two ball, with quotient at least \(s_0/2\) and positive coordinate sum.

If the cubic graph is triangle-free, \(X>22=1+3+6+12\) already gives two separated stars. If it contains a triangle, obtain one vector supported on a triangle or edge \(K\) by the preceding rule. The distance-three neighborhood of an edge has at most \(2+4+8+16=30\) vertices, and that of a triangle at most \(3+3+6+12=24\). If \(X>30\), take a vertex at distance at least four from \(K\); its radius-two local support is separated from \(K\) by distance at least two. A nonzero linear combination of the two local vectors has coordinate sum zero. Since their supports are disjoint with no connecting edge, its Rayleigh quotient is at least \(s_0/2\), contradicting (1). Therefore **every cubic \(F\) at \(b=1\) has \(X\le30\)**, irrespective of triangles.

A more general signed tree-ball test: in an induced tree ball of radius \(r\) of an \(f\)-regular graph the layer sizes are 1, then \(f(f-1)^{k-1}\). The sum of signed \(V\)-weights between layers \(k,k+1\) is \((f-1)^k s_0\), by induction using the exact row sum and the absence of edges within layers. A radial vector with value \((f-1)^{-k/2}\) on layer \(k\) has quotient
\[
s_0\frac{2r\sqrt{f-1}}{f-1+rf}.
\]
For \(2\le f\le14\), choose any integer \(r\ge(f-1)/(4\sqrt{f-1}-f)\), since the denominator is positive. Two such balls with centers at distance greater than \(2r+1\) contradict (1). In particular for \(b=1\) and girth at least \(2r+2\), one must have \(X\le1+f\sum_{k=0}^{2r}(f-1)^k\). No entrywise sign condition is used.

For the finite quartic search a single centered star also supplies an exact rational gate: its uncentered values are 1 and four copies of \(1/2\), squared norm 2 and coordinate sum 3. Subtract its constant projection. Its quotient is \(s_0(X-9)/(2X-9)\), so a profile is impossible if this exceeds \(s_0-d_*\).

## 3. Augmented local pole transfer

Let \(\ell\) be a prime and use normalized rational valuations \(v_\ell\), zero of valuation \(+\infty\). Use \(z=v_\ell(G_o), r_0=\min(v_\ell(bc+v_0c_o),v_\ell(c_o)),\gamma=v_\ell(c),\alpha=v_\ell(c_i), m_0=\min(v_\ell(U),v_\ell(D),v_\ell(Q))\). Suppose \(z<r_0\). The same geometric inverse as in the [private-neighbor theorem](q1-cone-cycle-sparse-pole-agent73.md) gives \(B_o^{-1}\) entry valuations at least \(-z\), off-diagonal at least \(r_0-2z\). Write \(E=c^2RB_o^{-1}R^T\); every entry has valuation at least \(e_*=2\gamma-z\). Set
\[
\Lambda=G_i+(u+1)c_i+ac,\quad B_i=\Lambda I-c_iJ+c_i A_F,
\]
where \(J\) here denotes the all-ones matrix.

For column \(h\) of \(P_i\), the unknowns \(x\) lie at the \(f\) positions in \(T=N_F(h)\); their sum \(k=Q-D-uU\) has valuation at least \(m_0\). The off-diagonal rows \(T\) of \((B_i-E)P_i=I\) give
\[
(\Lambda I+c_i A_{F[T]})x=r
\]
where all right-hand entries have valuation at least
\[
r_*=\min(\alpha+m_0,e_*+m_0,e_*+j_{\min}),
\]
with \(j_{\min}\) the minimum unknown valuation in that column. This follows by moving the known class sum and known diagonal/base-edge terms, and all of the perturbation \(E P_i\), to the right.

If \(F\) is triangle-free, \(A_{F[T]}=0\). Put \(C=v_\ell(\Lambda)\), \(m_B=\min(v_\ell(G_i),\alpha,v_\ell(ac))\le C\). If \(e_*>C\), then \(j_{\min}\ge r_*-C\); the last term \(e_*+j_{\min}\) cannot attain the minimum defining \(r_*\), unless all unknowns vanish (which already satisfies the bound). Thus every entry of \(P_i\) has valuation at least
\[
j=m_0+m_B-C. \tag{2}
\]
This extends the private-neighbor pole transfer to triangle-free graphs with 4-cycles, without any determinant of a whole class.

If \(F\) is cubic, its neighborhood graph has at most two edges (a triangle would make the whole connected component \(K_4\), contrary to \(X\ge6\)). Set \(\lambda=v_\ell(\Lambda), \mu=v_\ell(\Lambda-c_i)\), \(C=\max(\alpha,\lambda,\mu)\). The augmented local equations imply \(j_{\min}\ge r_*-C\) in all three neighborhood types:

* Empty: each \(\Lambda x_i=r_i\).
* One edge 12, isolated 3: \(v_\ell(x_3)\ge r_*-\lambda\); from \((\Lambda-c_i)x_1=r_1-c_i(k-x_3)\), the bound on \(x_1\) is \(r_*-\mu-\max(0,\lambda-\alpha)\). The same holds for \(x_2\). If \(\lambda>\alpha\), the ultrametric equality \(\mu=\alpha\) applies; otherwise the maximum term is zero. Hence the shift is at most \(C\).
* Path 123: the center equation gives \((\Lambda-c_i)x_2=r_2-c_i k\). If \(\lambda<\alpha\), its denominator has valuation \(\lambda\), so \(x_2\), and then both endpoints, have valuation at least \(r_*-\lambda\). If \(\lambda\ge\alpha\), adding the endpoint equations gives \((2c_i-\Lambda)x_2=r_1+r_3-\Lambda k\). Both candidate right-hand sides have valuation at least \(r_*\); at least one of the two denominators has valuation at most \(\alpha\), since their sum is \(c_i\). Then \(x_2\) has valuation at least \(r_*-\alpha\), and each endpoint at least \(r_*-\lambda\).

If \(e_*>C\) we again eliminate the last term in \(r_*\) and obtain the uniform bound \(j=m_0+\alpha-C\) for all entries of \(P_i\).

**Odd-prime improvement.** For odd \(\ell\), \(C=\max(\alpha,\lambda)\) suffices. The only omitted resonance is \(\lambda=\alpha,\mu>\alpha\), when \(\Lambda/c_i=1\bmod\ell\). Suppose some missing entry has valuation less than \(m_0\), and let \(j_{\min}\) be the global minimum. Scale the chosen block by \(\ell^{-j_{\min}}\) and reduce modulo \(\ell\). Its nonzero leading residue \(T_0\) is symmetric, supported on the missing edges, with zero row sums; the perturbation divided by \(c_i\) vanishes by \(e_*>\alpha\). For every column its local vector solves \((I+A_{F[N_F(h)]})x=0\). For the empty neighborhood and the path this matrix is invertible (path determinant \(-1\)); for the one-edge type the kernel consists of \((t,-t,0)\). Hence any nonzero residue edge must be in a triangle, with the two edges of the triangle at either endpoint having opposite nonzero residues. Symmetry propagates this to all three triangle edges, and their row sums give \(2t=0\), impossible in odd characteristic. Thus \(j_{\min}\ge m_0\), exactly the claimed improved bound.

In either case, the opposite inverse block is \(P_o=B_o^{-1}+c^2 B_o^{-1}R^T P_i R B_o^{-1}\). Every off-diagonal entry has valuation at least
\[
-2z+\min(r_0,2\gamma+j).
\]
If this exceeds \(v_\ell(W)\), with \(W=(1-2t)t/(1+\eta)+(v-t)^2\) the prescribed opposite base-edge entry, the profile is impossible. The opposite internal degree \(v_0>0\) ensures such an edge exists.

For simultaneous equal-order cross/spoke poles at \(b=1\), use A13's cross-star gate: if \(v_\ell(G_o)=v_\ell(c)=-m<0\), other conductances have valuation greater than \(-m\), set \(C_1=\ell^m c\bmod\ell,\ G_1=\ell^m G_o\bmod\ell\), \(H_1=G_1+C_1\). If \(aC_1G_1H_1\ne0\) in the field, the scaled opposite block has residue \(H_1I\), and the chosen Schur block has residue \(aC_1G_1 I/H_1\) because \(RR^T=aI\). Both are invertible, so all inverse entries have valuation at least \(m\). A prescribed \(W\) of smaller valuation is a contradiction.

## 4. Finite, exact arithmetic search without a bound on p or total order

For each fixed \((X,f,b)\), regard \(p\) as an integer variable; \(u=X-1-f,\ q=b+1,\ Y=X(p-1)/b,\ v_0=pq/u\). Write \(G_o=G_n/J(p)\) in reduced integer-polynomial form (this \(J(p)\) is a polynomial, not the all-ones matrix). On feasible \(p\), \(J(p)>0\): the positive conductance denominator \(1-t-v\) stays positive as \(p\) increases, so \(J\) has no real zero on that ray and its leading coefficient is positive. The script checks \(J\) has degree one or two and is strictly increasing on positive integers. As in the preceding cycle certificate, a Bezout identity \(A_f J+B_f f=C_f>0\) with integer polynomials certifies \(v_\ell(f(p))\le v_\ell(C_f)\) whenever \(v_\ell(J(p))>v_\ell(C_f)\).

For triangle-free \(F\) the ten-polynomial list in the earlier private-neighbor divisor bound is changed only by replacing the numerator of \(c_i\) by the numerator of \(\Lambda\). Its exact proof then applies to (2) with the same cap formula. For cubic \(F\) use the eleven polynomials (numerators/denominators are reduced):
\[
G_n,\ \mathrm{den}(c),\mathrm{den}(c_o),\mathrm{num}(c_i),\mathrm{den}(c_i),
\mathrm{den}(U),\mathrm{den}(D),\mathrm{den}(Q),\mathrm{num}(W),
\mathrm{num}(\Lambda),\mathrm{num}(\Lambda-c_i).
\]
Let their Bezout-constant valuations be \(g,c_*,o,i_n,i_d,u_d,d_d,q_d,w_*,l_a,l_b\). For odd primes ignore \(l_b\) (set it zero). Put \(K=\max(u_d,d_d,q_d),R_*=\max(c_*,o),C_*=\max(i_n,l_a,l_b)\). If \(v_\ell(J(p))=n\) exceeds the relevant individual constant valuations, then
\(z\le g-n,\gamma\ge-c_*,r_0\ge-R_*,C\le C_*,m_0\ge-K,\alpha\ge-i_d,v_\ell(W)\le w_*\).
The cubic pole transfer excludes every exponent exceeding all the individual valuations and
\[
g+R_*,\quad g+2c_*+C_*,\quad
g+\left\lfloor (w_*+\max(R_*,2c_*+K+i_d+C_*))/2\right\rfloor.
\]
Outside the finite support of the Bezout constants the cap is zero. Thus every \(J(p)\) divides the finite prime-power product. The code constructs and verifies all integer Bezout identities and factorizations; primality is checked deterministically below \(2^{64}\). No polynomial with a common nonconstant factor is silently accepted.

The [shared exact search](../sims/cone_small_complement73.py) adds conservative exponent pruning, to avoid excessive divisor storage. The necessary congruences are \(p=1\bmod(b/\gcd(b,X))\) and \(p=0\bmod(u/\gcd(u,q))\); they are compatible only when these moduli are coprime, yielding one residue \(r_p\bmod M_p\). For each prime with positive cap, factor out the content of \(J\) at that prime; enumerate roots of the primitive quadratic or linear polynomial modulo \(\ell\) and lift them. A root \(x\bmod\ell^E\) lifts to \(x+\ell^E t\) exactly when \(J_0(x)/\ell^E+J_0'(x)t=0\bmod\ell\). The code uses all solutions (retaining all remaining exponents if a singular lift would be too large). The quadratic root count is checked by Euler's criterion. Roots inconsistent with the forced \(p\) congruence are discarded.

For each root ball, any polynomial's valuation is exactly known if its residue is nonzero modulo \(\ell^E\), otherwise it is at least \(E\). If total valuation of \(J\) is known to be at least \(n>v_\ell(C_f)\), the Bezout identity also supplies the upper bound \(v_\ell(C_f)\) on that polynomial. Subtract numerator/denominator intervals to bound each rational scalar. If the sufficient strict pole inequalities hold using these conservative bounds, **every** descendant of this root ball is impossible and the ball is removed. Otherwise its exponent is retained, whether or not a lift of exactly that valuation exists. Hence pruning only overapproximates the true possible prime exponents; no valid profile can be lost. In particular no presumed factorization of \(J(p)\) at a guessed \(p\) is used.

Split the surviving prime powers into two disjoint supports. For each product \(x\) from the first and \(y\) from the second, the necessary congruence \(xy=J(r_p)\bmod M_p\) is solved as a single residue of \(y\) modulo \(M_p/\gcd(x,M_p)\) when compatible. This is just an efficient enumeration of all allowed products. For quadratic \(J=A_2p^2+B_2p+C_2\), \(p\) is recovered from the exact discriminant \(B_2^2+4A_2(xy-C_2)\); a small square-residue sieve only discards nonsquares, then integer square root checks the square exactly. The linear case is immediate. The remaining integrality, simplicity, parity, degree and class-size tests are those of the previous certificate.

## 5. Exact outcomes and reproduction

Run the scripts from sims/ with Python and SymPy. The column counts below are (size/cross-degree pairs, raw Bezout divisors, pruned divisors, integer p satisfying congruences, feasible profiles, pole-transfer exclusions, simultaneous-pole exclusions, real spectral exclusions).

* `python3 cone_b1_signed_spectral73.py`: both positive-coefficient certificates.
* `python3 cone_small_complement73.py cubic1`: \(X\le30\), 12 / 8,122,360 / 1,719,206 / 27 / 25 / 24 / 1 / 0. No residual. The analytic bound proves cubic exclusion at every order, not a bounded-order graph census.
* `python3 cone_small_complement73.py tri4_1`: \(8\le X\le53\), 46 / 134,160,800 / 12,247,640 / 62 / 55 / 53 / 1 / 1. No residual. The last real case is \(X=25,f=4,b=1,p=40\), excluded by the centered single-star bound; the simultaneous-pole case is \(X=8,f=4,b=1,p=6,\ell=13\). Triangle-free quartic exclusion is therefore at every order.
* `python3 cone_small_complement73.py girth14`: \(f\ge3,\ f^2+1\le X\le14\), 16 / 947,062 / 84,194 / 30 / 22 / 22 / 0 / 0. No residual. The bound \(f^2+1\le X\) is the ordinary girth-five Moore bound (one vertex, its \(f\) neighbors, and \(f(f-1)\) distinct distance-two vertices).
* `python3 cone_small_complement73.py cycle 21 25`: 43 / 86,956,736 / 6,237,672 / 19 / 18 / 18 / 0 / 0.
* `python3 cone_small_complement73.py cycle 26 30`: 70 / 313,773,416 / 18,585,272 / 42 / 39 / 39 / 0 / 0. Together with the preceding size-twenty and \(b=1\) results, this gives the size-thirty cycle exclusion.

The proof is analytic plus exact integer/rational certificates, not fully Lean-formalized. The scalar spectral polynomial and finite divisor searches were replayed locally. The complete unrestricted two-degree cone problem remains open; in particular cubic class complements with \(b\ge2\) above the small girth range, quartic complements with triangles, and larger cyclic complements remain to be investigated. The general signed spectral theorem for \(b=1\) is available for further topology exclusions.

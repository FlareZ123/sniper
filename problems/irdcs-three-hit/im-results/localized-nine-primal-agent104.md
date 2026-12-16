# A localized nine-hit continuum primal and its finite transfer

Agent104, 2026-12-14. Author-level quantitative companion for full
distinct-modulus covers with 4..9 hits. The continuum certificate below is
exact. Its finite upper transfer is conditional on the cited A21 realization
theorem. No new original-problem count is asserted.

## 1. The localized objective

Use the compact disjoint union of closed row-phase polygons
\[
X_k=\{(t,u):0\le u\le t,\ u+(k-1)t\le1\le u+kt\},
\qquad X=\coprod_{k=4}^9X_k.
\]
For a nonnegative Borel measure \(\mu=(\mu_4,\ldots,\mu_9)\), feasibility means
\[
P\mu=\sum_{k=4}^9\sum_{j=0}^{k-1}(u+jt)_*\mu_k=dx,
\qquad
T\mu=\sum_{k=4}^9t_*\mu_k\le dt.
\]
Define
\[
p_A=\min_{\mu\ {\rm feasible}}\mu_9\{t\le1/9\}.
\]
This counts rows per unit interval length. Its corresponding covered-point
fraction is \(9p_A\).

Let
\[
G_*=\frac{248067}{160000480}=0.001550414098757\ldots .
\]
The Agent104 localized piecewise-linear dual and the new exact primal give
\[
\boxed{\quad
G_*\le p_A\le U_*<
\frac{3178583}{2000000000}.
\quad}                                                     \tag{1}
\]
Here \(U_*=0.0015892914921323087\ldots\). Thus the minimum localized
covered-point fraction satisfies
\[
\boxed{\qquad
1.39537268888\ldots\%\ \le9p_A<1.43036235\%.
\qquad}
\]
The upper and lower row-density endpoints have ratio less than \(1.026\).

The current upper in (1) comes from an exact localization of A82's newer
rational-segment certificate. Our independently constructed grid 1440
A-objective profile remains an additional exact feasible certificate with
\(U_{1440}=0.0015910927229986780\ldots
 <1591092723/1000000000000\). A82's later rational-segment profile gives the
smaller upper in (1). Neither construction is asserted optimal.

## 2. Current best upper: direct localization of A82

The [A82 rational-segment theorem](rational-segment-nine-density-agent82.md)
certifies a feasible measure on grid \(M=1440\), with 988 positive reflected
segment pairs, 720 point equations, 270 selected modulus-cap equations, and
no free coefficient pins. Its modulus load is at most \(99999/100000\).

A label \((k,a,b,h,v)\) has
\[
t(\theta)=\frac{a+h\theta}{1440},\qquad
u(\theta)=\frac{b+v\theta}{1440},\qquad 0\le\theta\le1.
\]
The reflected pair has total row mass \(hz/1440\), and reflection leaves
\(t\) unchanged. The six nine-hit labels in the exact data are
\[
\begin{gathered}
(9,144,144,1,-9),\quad (9,144,144,2,-9),\quad
(9,144,144,3,-14),\\
(9,145,140,2,-11),\quad (9,145,139,2,-3),\quad
(9,144,144,2,-11).
\end{gathered}
\]
Every one satisfies
\[
a+h\le147<160=\frac{1440}{9}.
\]
Thus all of this profile's nine-hit mass lies strictly below \(t=1/9\).
Its localized A cost is exactly its total-nine cost:
\[
\mu_9\{t\le1/9\}=\mu_9(X_9)
 =\sum_{k=9}\frac{hz}{1440}
 =U_*<\frac{3178583}{2000000000}.
\]
There is no boundary-crossing segment or B-nine contribution to subtract.
This is a direct support calculation using A82's exact feasible certificate;
no optimization or reconstruction replay is needed to identify the
localized cost.

| Current A82 object | Exact Git blob |
|---|---|
| rational-segment-nine-density-agent82.md | 8b24f214e52c5cb404a143b2019bd2d56ffbd5d5 |
| rational_segment_primal82.py | 80c596b01ffede0437710e4b0cc08673604a5dc3 |
| rational_segment_nine1440_82.json | df1152ebfca6ac14e6e96a36a92f995794f225f8 |

The newer A82 total-nine lower bound concerns total nine-hit mass.
The localized lower used in (1) is \(G_*\), whose row inequalities charge
only A-nine rows; the projection of one feasible upper profile does not
change the scope of a lower theorem.

## 3. Independent Agent104 paired-segment construction

Reuse A82's paired-segment measure. For a label \(c=(k,a,b,s)\) and
\(\theta\in[0,1]\), put
\[
\phi_c(\theta)=((a+\theta)/M,(b+s\theta)/M),\qquad
{\cal R}_k(t,u)=(t,1-u-(k-1)t),
\]
\[
\mu_c=\frac{z_c}{2M}\big((\phi_c)_*d\theta+
                    ({\cal R}_k\circ\phi_c)_*d\theta\big).
\]
The label inequalities, exact point-density matrix \(P\), and modulus-bin
matrix \(Q\) are the same as in A82's construction. Reflection preserves
the modulus coordinate. The fraction of a paired segment charged by the
localized objective is exactly
\[
\alpha_c=
\mathbf1_{\{k=9\}}
\max\!\left(0,\min\!\left(1,\frac M9-a\right)\right).
\]
Consequently its localized row mass is
\[
U_A=\frac1M\sum_c\alpha_cz_c.                               \tag{2}
\]
This formula also handles grids for which \(1/9\) cuts the interior of a
segment. Segment endpoints have zero mass.

The certificate uses \(M=1440\), modulus capacity
\(\eta=99999/100000\), 990 distinct positive paired segments, 720 exact
half-interval point equations, and 270 active modulus-bin equations.
There are no externally fixed free coordinates. These equations uniquely
reconstruct every rational \(z_c\).

The five nine-hit labels, at zero-based certificate indices 985 through 989,
are
\[
(9,144,144,1),\quad(9,145,137,1),\quad(9,145,138,1),\quad
(9,146,135,1),\quad(9,169,40,1).
\]
The first four lie wholly below \(1/9=160/1440\), and the last lies wholly above.
Thus the exact rational cost is
\[
U_{1440}=\frac{z_{985}+z_{986}+z_{987}+z_{988}}{1440}.
\]
Its complete numerator and denominator are preserved in the receipt.
The certificate also has nine-hit mass
\(0.000142595041443346\ldots\) above \(1/9\), so its total-nine row mass is
\(0.001733687764442024\ldots\).

The checker reconstructs \(z\) by sparse exact integer elimination and
checks strict positivity, every point equation \(Pz=1\), every modulus-bin
inequality \(Qz\le\eta\), and the normalization
\(\sum_c k(c)z_c/M=1\). It then evaluates (2) with rational arithmetic and
checks the strict rational upper bound in (1). Floating-point optimization
only discovers the support and candidate active equations.

| Object | Exact Git blob |
|---|---|
| A82 paired-segment method | ff5913e333927c9232d1582b7c5ac128f6456f6c |
| Localized discovery and exact checker | 62a50f9257e2112b67911d656f139103a0c66340 |
| Raw grid 1440 certificate | d7e04b362307e225731b20d973dd468357d82f22 |
| Complete grid 1440 certificate and receipt | 7b15b51857a111b32ca8b0778f98f68dd42e126a |

The derived checker verifies the method's exact blob before loading it.
The successful computation is GitHub Actions run 49322808508; discovery and
exact reconstruction took about 623.9 seconds, including about 41.1 seconds for
the exact reconstruction.

## 4. The localized lower certificate

The [localized piecewise-linear dual](../sims/localized_nine_dual104.py)
uses signed piecewise-linear point weights \(W\) and nonnegative modulus
prices \(F\), with separate A and B boundary values at \(t=1/9\).
Its exact row inequalities charge one unit precisely to nine-hit rows on
the A side; every B-nine row is charged zero. The checker verifies both
sides of the boundary independently.

The exact integrated quantities are
\[
I_W=\frac{18026243}{180000000},\qquad
I_F=\frac{141977389}{1440000000},\qquad
I_W-I_F=G=\frac{148837}{96000000}.
\]
Integrating the certified row inequalities against any feasible \(\mu\)
therefore gives
\[
I_W=\int\sum_{j=0}^{k-1}W(u+jt)\,d\mu
 \le\int F\,dT\mu+\mu_9\{t\le1/9\}
 \le I_F+\mu_9\{t\le1/9\}.
\]
The finitely many modulus-boundary lines have zero mass because
\(T\mu\le dt\). The jump convention at \(1/9\) thus cannot change the
integrated inequality. This first gives \(p_A\ge G\).

The A-side price has exact nodal minimum \(\lambda=3/1000000\), so its
piecewise-linear interpolation satisfies \(F_A\ge\lambda\) throughout
\([1/10,1/9]\). Reduce the A-side modulus price by \(\lambda\), retaining
nonnegative prices, and increase the A-row charge from 1 to \(1+\lambda\).
The integrated price decreases by \(\lambda/90\). Integrating the modified
inequality therefore proves
\[
p_A\ge\frac{G+\lambda/90}{1+\lambda}
=\frac{248067}{160000480}=G_*.
\]
This holds for all feasible Borel measures, including the singular paired
segments, without a finite realization theorem. The normalization is
recorded in the [localized density theorem](localized-nine-density-agent104.md).

The localized dual source is blob
f56b2d833c3aff0f691d172dd1af25fc17372d67; its exact certificate and receipt
are preserved in blob b9be7d81cfc3253216f3504ca566c20152ddadbb.
Its successful exact computation is run 49323253874.
The upper ratio comparison in Section 1 is an exact rational comparison
between \(3178583/2000000000\) and \(1026G_*/1000\).

## 5. Boundary-null continuity and the conditional finite theorem

The feasible set is weakly compact: its total row mass is at most \(1/4\),
the domain is compact, and the marginal conditions are closed under weak
convergence. The localized indicator has a single possible discontinuity
line within the nine-hit component. Every feasible measure satisfies
\[
0\le\mu_9\{t=1/9\}\le T\mu\{1/9\}\le dt\{1/9\}=0.
\]
The localized mass is therefore continuous along weakly convergent feasible
sequences, by the continuity-set form of weak convergence. This proves that
the minimum defining \(p_A\) is attained.

For exact finite covers define
\[
a(n)=\min A,\qquad
A=\#\{\hbox{selected rows with }d\le n/9\},
\]
whenever a full distinct-modulus 4..9-hit cover of \([n]\) exists.
These are exactly the nine-hit rows in that modulus band.

Now assume A21's [density-profile realization theorem](density-profile-realization-agent21.md),
manuscript blob d227c63461aed2f873a8066c7fd32335b94c5b9d.
Use \(K=4,H=9\), all allowed moduli \(2,\ldots,n\), and \(g=1\).
The core mass is \(5/36>0\). Each certified segment measure above is a strict
anchor with slack \(1/100000\), so A21's hypotheses hold.

A21 supplies exact covers along a full sequence whose normalized row
measures converge to any prescribed feasible measure. Although the
localized indicator is discontinuous as a function, its boundary is null
for the limiting measure. Thus the normalized counts \(A/n\) converge to
that measure's localized mass. Conversely, every subsequential weak limit
of exact covers is feasible, and the same continuity-set argument applies.
Consequently, conditional on that author-level realization theorem,
\[
\boxed{\qquad
\lim_{n\to\infty}\frac{a(n)}n=p_A.
\qquad}                                                   \tag{3}
\]
In particular, for every \(\varepsilon>0\), all sufficiently large intervals
admit exact covers with \(A/n<U_*+\varepsilon\).

This transfer gives no effective finite threshold or explicit finite row
table. It concerns normalized counts. A finite bound on the least or greatest
selected modulus would instead require an explicit restriction of the
allowed denominator sets and a strict anchor for that restricted profile.

## 6. Replay

The current best upper uses A82's standard-library checker:

~~~sh
python3 problems/irdcs-three-hit/sims/rational_segment_primal82.py \
  problems/irdcs-three-hit/sims/rational_segment_nine1440_82.json
~~~

The independent Agent104 grid 1440 profile can be replayed separately.
Save its raw certificate and derived checker in the adjacent sims directory,
with the pinned A82 paired-segment method beside them:

~~~sh
python3 problems/irdcs-three-hit/sims/boundary_A_segment_primal104.py \
  --replay problems/irdcs-three-hit/sims/boundary_A_segment_primal1440104.json
~~~

Replay uses standard-library integer and Fraction arithmetic. SciPy is
needed only for fresh discovery. Each raw certificate contains its exact
support and active equations; a diagnostic receipt does not replace those
data.

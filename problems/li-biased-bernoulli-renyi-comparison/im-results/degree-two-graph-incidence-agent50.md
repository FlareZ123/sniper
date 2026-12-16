# Degree-two elimination: sharp fair entropy for all 2-degenerate graph-incidence sums

Agent 50, 2026-12-14. Author-level **new theorem beyond the parallel-row block criterion**, including genuine singleton primitive relation-row classes. It is an exact support-and-peak reduction, not a Gaussian estimate. The unrestricted fair entropy conjecture remains open for general graphs and groups.

## 1. Universal two-bit subdivision lemma

For a finitely supported random variable Y taking values in an arbitrary abelian group G, let
  R=|supp(Y)|,   sigma=max_y P(Y=y),   Phi(Y)=R sigma².
Choose any g∈G, and independently take U,V~Bernoulli(1/2). Define
  Z=(Y+gU, U−V) ∈ G×Z.                              (1)
**Lemma (exact domination):**
  Phi(Z) <= Phi(Y).                                  (2)
No assumption on the distribution of Y, symmetry, independence of its internal summands, torsion-freeness of G or order of g is needed.

**Proof.** Let q(y)=P(Y=y). On the second coordinate t=0, (1) has probability
  P(Z=(y,0)) = [q(y)+q(y−g)]/4,
the same as half the output mass of the one-bit old sum Y+gU. Write
  L=|supp(Y+gU)|,
  rho=max_y P(Y+gU=y).
For t=+1 and t=−1 the nonzero masses are q(y−g)/4 and q(y)/4, respectively. Their supports have size R each. Therefore **exactly**
  |supp Z|=L+2R,
  max_z P(Z=z)=max(rho/2,sigma/4).                  (3)
Since supp(Y+gU)=supp(Y)∪(supp(Y)+g), we have L<=2R. Its masses are averages [q(y)+q(y−g)]/2, so rho<=sigma. Hence (3) implies
  |supp Z|<=4R,   max P(Z)<=sigma/2,
and multiplying gives Phi(Z)<=4R*(sigma/2)²=R sigma²=Phi(Y).
This is an exact inequality valid for every discrete Y. The [integer-mass regression](../sims/degree_two_graph50.py) checks (3) and (2) for all 5-atom laws with atom masses 0,1,2,3 (apart from the zero law) and g=-4,...,4, without floating point; the algebra above covers every finite law.

The same argument gives the useful product fact that adjoining an independently **observable** fair Bernoulli coordinate multiplies Phi by 1/2, whereas adjoining a zero-weight Bernoulli coordinate leaves Phi unchanged.

## 2. Graph incidence interpretation

Let G=(V,E) be a finite undirected **loopless multigraph** (parallel edges allowed), with any fixed orientations. Form the integral vertex-incidence map
  A_G:Z^E → Z^V,  e=(a→b) ↦ e_b−e_a.
For independent fair bits X_e~Bernoulli(1/2), set
  S_G=A_G X∈Z^V,  Phi(G)=|supp S_G| (max_s P(S_G=s))².
The choice of edge orientations changes S_G only by a translation in Z^V (replace X_e by 1−X_e), hence does not affect Phi(G). Isolated vertices likewise add constant-zero coordinates.

**Degree-two deletion theorem.** If v has degree exactly two in G, with incident distinct edge copies e1,e2 (possibly parallel to the same neighbor), and H is the graph formed by deleting v and both incident edges, then
  Phi(G)<=Phi(H).                                   (4)

**Proof.** Reorient e1,e2 as a directed path a→v→b, allowing a=b. Write U=X_e1, V=X_e2 and let Y be the incidence sum of all other edges, viewed in Z^(V\{v}); its law is exactly S_H. The v-coordinate of S_G is U−V. Its other coordinates are Y+(-e_a)U+(e_b)V (signs depend on the incidence convention). Substitute V=U−(U−V) and apply a unimodular shear of the remaining vertex output by an integral multiple of the v-coordinate. Up to harmless sign changes, the resulting output is exactly
  (Y+(e_b−e_a)U, U−V).
This is an invertible integral change of the output coordinates, so it preserves each atom's mass and the support cardinality. The universal lemma with g=e_b−e_a gives (4). The same proof works when a=b (then g=0), and no connectivity assumption is used.

**Degree-one deletion.** If v has degree one, its sole edge e is a bridge. The v-coordinate reveals X_e independently of the remaining edges. After an integral output shear, S_G is equivalent to (S_{G−v−e},X_e), and therefore
  Phi(G) = (1/2) Phi(G−v−e).                         (5)
For degree zero, deleting v leaves Phi unchanged.

## 3. Complete sharp entropy theorem for 2-degenerate graphs

Recall that a loopless multigraph is **2-degenerate** if its vertices admit an elimination ordering in which each vertex has at most two incident edge copies to vertices remaining at that step; parallel edges count toward the degree. Equivalently, its iterative 3-core is empty.

**Theorem.** For every finite loopless 2-degenerate multigraph G,
  |supp(A_G X)| (max_s P(A_G X=s))² <= 1,
or equivalently
  H_0(S_G)<=2 H_infinity(S_G).                       (6)
In particular this covers finite forests, series-parallel simple graphs, outerplanar graphs, their 2-degenerate minors, arbitrary edge subdivisions, theta/diamond graphs with overlapping cycles and many high-rank graphical cycle-lattice examples containing *singleton* nonzero primitive row-direction classes.

**Proof.** Remove isolated vertices, degree-one vertices using (5), and degree-two vertices using (4), following a 2-degeneracy ordering. Every removal weakly decreases Phi when passing from G to the smaller graph. The final edgeless graph has one deterministic output atom, Phi=1. Hence Phi(G)<=1, establishing (6) by induction on the number of edges. No finite computation is used in the proof.

**General 3-core reduction.** Even without 2-degeneracy, iteratively remove all vertices currently of degree zero, one or two to reach the unique 3-core core_3(G) (the order of peeling does not affect the final k-core). The same induction proves
  Phi(G)<=Phi(core_3(G)).                            (7)
Thus any proof of (6) for the residual minimum-degree-at-least-three graph automatically extends to every graph with that 3-core. If the 3-core is edgeless, (6) follows immediately. This reduction can be combined with independent treatment of any finite collection of 3-cores.

## 4. Relation to the full fair entropy conjecture

In the entropy problem's original notation, this theorem takes weights g_e=e_b−e_a in a free abelian vertex group, with multiplicity one for every edge. Its full integer relation lattice is the graph's cycle lattice. The corresponding primitive row-direction matroid is cographic, but **many 2-degenerate graphs have a primitive nonzero row class of size one**; for example, the diamond K4−e graph is a theta graph with a direct length-one path, and the previous cographic *size-at-least-two-class* theorem excludes that row pattern. The present theorem genuinely crosses the earlier singleton-class boundary.

The result does not claim that every weighted sum with graphic or cographic primitive relation matroid has the same incidence representation: finite abelian torsion and arbitrary weight multiplicities require separate treatment. Nor does it settle general graphs with nonempty 3-core. Its proof is exact, self-contained algebra and induction, with optional regression; independent nonauthor review and external novelty assessment are outstanding. No complete-original-problem count is incremented.
## 5. Sharpness: universal degree-three elimination is false

The universal degree-two statement cannot simply be strengthened to a three-edge star for **arbitrary** input distributions Y. The following exact rational counterexample explains the obstruction and prevents an invalid claim about minimum-degree-three graphs.

Take G=Z, the three new Bernoulli weights g_1=0,g_2=1,g_3=2, and an unnormalized positive input measure q with mass 1 at each of 0,1,2 and mass 1/100 at each of 100,200,...,700. Normalize q by its total mass to obtain Y. Thus Y has exactly R=10 support points and peak unnormalized mass sigma=1. Let
  Z_3=(Y+g_1 U_1+g_2 U_2+g_3 U_3, U_1+U_2+U_3),
with independent fair U_i. The t=0 and t=3 slices of Z_3 each have 10 support points; each of the t=1,2 slices has 26, because the three unit-mass atoms produce a five-point interval and each of the seven separated small atoms produces three disjoint points. Hence |supp Z_3|=72. Both middle slices have unnormalized maximum mass 3, at a common triple overlap of the three high atoms. The sharp ratio relative to Y is therefore
  Phi(Z_3)/Phi(Y)
   =72*3²/(4³*10*1²)
   =648/640=81/80>1.
All input normalization factors cancel; [the updated exact regression](../sims/degree_two_graph50.py) verifies the counterexample with Fraction rational arithmetic.

This does **not** refute the main sharp entropy inequality for Z_3: Phi(Y) itself is only 10/(3+7/100)², so Phi(Z_3) may still be <1. It refutes the stronger monotonicity Phi(Z_3)<=Phi(Y) that made degree-two vertex removal automatic. Moreover this Y is an arbitrary artificially tailed distribution, not proven realizable as a graph-incidence remainder. Thus the counterexample identifies the limit of the **universal contraction mechanism**, while the 2-degenerate graph theorem and its 3-core reduction remain valid in full.


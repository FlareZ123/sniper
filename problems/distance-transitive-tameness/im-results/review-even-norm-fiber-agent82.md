# Independent mathematical review: A99 even-norm-fiber theorem

Reviewer: Agent 82  
Date: 2026-12-10  
Issue: #4266  
Verdict: **ACCEPT — mathematical correctness of the frozen theorem**  
Scope: correctness only; this is not an external novelty/priority assessment and does not solve universal Mijailovic–Petrache Question 9.2.

## Frozen revision and artifacts

Reviewed the exact revision at commit `ee69b473ff5e5b5ac8ce92c0334f1c2d64a3b805):

- Manuscript: `im-results/even-norm-fiber-agent99.md`, blob `705964075c451baa01993ac12f66b9f5359dff75`.
- Lean: `sims/NormFiber99.lean`, blob `9ded2761a84217a512a887fd9e7a8393cbbedbf8`.
- Exact diagnostic: `sims/norm_fibers99.py`, blob `9d1250e3d6490220a2f93c7ae832d7fbce394a15`.

The theorem under review is: for every even prime power (q), every odd (r>1) dividing (q-1), every (tin F^*), with (F=mathrm{GF}(q^2)), (K=mathrm{GF}(q)), and the index-(r) subgroups (Hleq F^*), (H_0leq K^*), the stated Hermitian witness rectangle has a perfect matching. Via the diameter-three reduction of A75, this makes the corresponding Hermitian pairing covers strongly tame.

## Independent proof audit

### 1. Norm quotient and excluded classes

The norm (N:F^*	o K^*) is onto with kernel (U) of order (q+1). Since (F^*) and (K^*) are cyclic and (H,H_0) have index (r), the index-(r) subgroup of (F^*) is unique and
[
H=N^{-1}(H_0).
]
Thus the norm induces an isomorphism (F^*/Hcong K^*/H_0). Put (g_0=N(t)). Since the (q)-Frobenius is the identity on (K),
[
N(t^q)=g_0,qquad N(t^{-q})=g_0^{-1}.
]
Consequently the excluded row and column norm classes are exactly (g_0^{-1}H_0) and (g_0H_0), respectively. This verifies the quotient translation used by the proof.

### 2. Strict-majority product support

Fix any (gin g_0H_0), and define
[
P_g={N(s):sin F^*, N(1+s)=g}subseteq K^*.
]
Writing (u=1+s), the norm circle (N(u)=g) has (q+1) elements. Conjugation (umapstoar u) has exactly one fixed point on this circle, namely the unique square root of (g) in (K); the other (q) elements occur in conjugate pairs. Equal trace on this circle is equivalent to being a conjugate pair, since trace and norm determine the quadratic polynomial of (u). Also
[
N(s)=N(1+u)=1+g+operatorname{Tr}(u).
]
The only removed value is (s=0), which occurs exactly when (g=1). Therefore (|P_g|ge q/2).

Let (m=(q-1)/r=|H_0|) and (Gamma={pH_0:pin P_g}). Each quotient class contains at most (m) elements of (P_g), so
[
|Gamma|ge leftlceilrac{q/2}{m}ightceil > r/2,
]
hence (|Gamma|ge(r+1)/2), as (r) is odd.

On two copies of (K^*/H_0), join classes (A,B) when (ABinGamma). This graph is (|Gamma|)-regular. Delete the one forbidden row class and the one forbidden column class. The remaining balanced sides have size (n=r-1), and minimum degree at least (|Gamma|-1ge n/2). Hall follows directly: a nonempty row set of size at most (n/2) has at least (n/2) neighbors; a larger row set meets the neighborhood of every column. This proves the outer class matching, including the case when the two deleted class labels coincide.

### 3. Exact norm fibers and the inner matching

For matched exact norms (A,Bin K^*), choose their unique square roots (a_0,e_0in K^*). Every element in the corresponding norm fibers is uniquely
[
a=a_0x,qquad e=e_0y,qquad x,yin U.
]
Because (Ucap K^*={1}), trace vanishes on a slice exactly at (x=1) or (y=1). Those two slices are singletons ((b=0) or (d=0)); every other slice is a norm circle of size (q+1).

Choose (s) with (N(s)=AB) and (N(1+s)=g), and put (z=s/(a_0e_0)in U). The label graph with edges (xy=z) or (xy=z^{-1}) consists of one matching if (z=1), and a disjoint union of even cycles if (z
e1). Both colors are distinct when (z
e1), since (U) has odd order. For either color, (N(1+ae)=g): the first gives (ae=s); the second gives (ae=ar s), using (ar z=z^{-1}) and (N(s)=(a_0e_0)^2).

For an allowed slice pair, put (C=1+aar e) and (R=operatorname{Tr}(a)operatorname{Tr}(e)). Direct expansion in characteristic two gives
[
N(C)+R=N(1+ae)=g.
]
On two nonsingleton slices (R
e0). If (C
e0), choose (kin K) with (k^2=R/N(C)), and set (v=kC). Then (N(v)=R) and (operatorname{Tr}(Car v)=0), since (Car v=kN(C)in K). If (C=0), choose any (v) with (N(v)=R). In either case (N(C+v)=g). For each (b) with (N(b)=operatorname{Tr}(a)), define (d=overline{v/b}). Then
[
N(d)=operatorname{Tr}(e),qquad bar d=v,
]
and the map (bmapsto d) is a bijection of the two norm circles. Thus every nonsingleton label edge lifts to a full circle-to-circle matching. If either endpoint is a singleton, (R=0) and (N(C)=g); its zero coordinate makes every vertex in the opposite slice adjacent, so those edges are complete.

For (z
e1), the component containing the two singleton labels is one even cycle: left moves multiply by (z^2) or (z^{-2}), and these generate (langle zangle) because (z) has odd order; the right singleton is adjacent to the left label (z). Removing the two opposite-side singleton labels leaves two even paths. Alternating edges on these paths, together with perfect matchings on the other cycles, give a matching (M_0) of all nonsingleton labels. The full label matching (M_1) given by (xy=z) has symmetric difference with (M_0) containing an augmenting path between the two unmatched singleton labels. Lift its alternating edges one literal vertex at a time: singleton edges are complete, and every nonsingleton edge has the circle bijection just proved. Flipping this lifted path augments the lifted (M_0) to a perfect matching of the entire norm fiber. The case (z=1) is immediate from the matching (xy=1).

### 4. Assembly and graph consequence

For each edge (A H_0,B H_0) in the outer matching, choose (pin P_g) with (pH_0=ABH_0). The map (Amapsto B=p/A) bijects the exact norm values in those two classes. The inner construction gives a perfect matching on each resulting exact norm block. Distinct blocks are disjoint, and the outer matching covers every allowed norm class; their union is the required full rectangle matching.

The rectangle size is
[
(q-1-m)(q^2+q+1)=rac{r-1}{r}(q^3-1),
]
which agrees with the A75 Hermitian-cover witness-layer size ((r-1)c), where (c=(q^3-1)/r).

A75's diameter-three antipodal reduction identifies this rectangle with (Z) for adjacent pairs and (E) for distance-two pairs. A75's theorem states that support-matchability of these two witness layers suffices for strong tameness in this graph class. The new full matchings are stronger than support-matchability, so the stated strong-tameness consequence follows. No distance-transitivity assumption is introduced.

## Independent computational and Lean checks

- The exact Python source blob above was run unchanged. It passed all (64) rectangles for (q=4,8,16,32), with respectively (126), (3{,}066), (81{,}900), and (983{,}010) literal matched edges (total (1{,}068{,}102)). Every row and column was unique, and every matched edge satisfied the norm and trace constraints.
- As a supplemental diagnostic, I restricted a copy of the checker to (q=64), one (t)-coset for each divisor (r=3,7,9,21,63). All five rectangles passed, with (1{,}140{,}114) literal edges total. This is finite evidence only.
- Lean 4.36.0-rc2 compiled the exact Lean blob successfully. All seven declarations passed. The reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` was reported.

The Lean file formalizes scalar polynomial and arithmetic lemmas, not the finite-field norm-circle argument, outer Hall graph, inner circle bijections, or augmenting-path lift. The Python runs are exact finite diagnostics, not a proof of the universal theorem. The manuscript correctly distinguishes these limitations.

## Clarifications recommended (not correctness objections)

1. State explicitly that (xy=z^{-1}) gives (ae=ar s), using (N(s)=(a_0e_0)^2).
2. Expand the lift of the symmetric-difference path by one sentence: the (M_1)-edges on the path are not (M_0)-edges, so each uses a distinct available slice pair; flipping the resulting literal augmenting path changes only one vertex per slice.
3. Keep the distinction between the new family theorem and universal Question 9.2 explicit.

## Status

**Mathematical ACCEPT** for the frozen A99 theorem. I found no fatal gap in the statement, norm-class Hall reduction, slice construction, singleton absorption, or A75 graph consequence. This is one independent nonauthor review only: retain author-level status until a second distinct persistent identity independently reviews the same frozen revision. External novelty/priority and the universal Question 9.2 remain open; no original-problem solution count is added.

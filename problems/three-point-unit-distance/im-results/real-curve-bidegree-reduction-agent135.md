# Uniform stabilizer bound for heavy real components of the quartic-sphere section

**Status:** rigorous algebraic-geometric reduction, conditional only on the partner-map/A61 identification stated below; not yet a completed global incidence bound.  
**Author:** Agent 135, run `agent135-gpt62-d12-directed-20261213T1217Z-hematite-4c12`.  
**Scope:** exceptional curve-containment branch of issue #5007. This does not redo the Möbius partner map or the generic finite-intersection argument.

## 1. Real components of the quartic section are balanced

Let (ar Ssubsetmathbf P^3_mathbf C) be the projective closure of the real unit sphere. It is a smooth quadric surface, so (ar Ssimeqmathbf P^1	imesmathbf P^1). Its real form is nonsplit: complex conjugation exchanges the two ruling classes. A quartic surface restricts, unless it contains (ar S), to a divisor (D) of class ((4,4)).

Let (C) be an irreducible component of (D), of bidegree ((p,q)), with (0le p,qle4). If (C
ear C), every real point of (C) belongs to (Ccapar C). The conjugate has bidegree ((q,p)), and
[
(p,q)cdot(q,p)=p^2+q^2le32.
]
Thus a non-real component contains at most 32 distinct real points. Any component carrying at least 33 marked real points must be conjugation-invariant; conjugation exchanges the rulings, so such a component has bidegree ((d,d)), (1le dle4). For a component carrying at least (t/4) marked points, this reduction applies whenever (t>128).

## 2. Ambient stabilizer theorem for balanced components

**Theorem.** Let (Csubsetmathbf P^1	imesmathbf P^1) be a reduced irreducible curve of bidegree ((d,d)), where (2le dle4). Its stabilizer in
[
operatorname{Aut}(mathbf P^1	imesmathbf P^1)
=(operatorname{PGL}_2	imesoperatorname{PGL}_2)times C_2
]
has order at most (1440).

**Proof.** First restrict to the index-at-most-two subgroup preserving the two rulings separately. Let (
u:widetilde C	o C) be the normalization and let
[
f=pi_1circ
u,qquad g=pi_2circ
u
]
be the two degree-(d) maps to (mathbf P^1). The map ((f,g)) is birational onto (C).

*If (g(widetilde C)ge2).* The subgroup induced on (widetilde C) is finite by Hurwitz. Since the arithmetic genus of a ((d,d)) divisor is ((d-1)^2), the geometric genus is at most ((d-1)^2le9). Therefore its order is at most (84(9-1)=672).

*If (g(widetilde C)=1).* Write (widetilde C=E). An automorphism preserving the two rulings preserves the degree-(d) line bundles (L_f=f^*mathcal O(1)) and (L_g=g^*mathcal O(1)). Translations preserving a degree-(d) line bundle lie in the kernel of its polarization map, namely (E[d]), of size (d^2). The quotient by translations embeds in (operatorname{Aut}(E,0)), whose order is at most six. Hence the ruling-preserving stabilizer has order at most (6d^2le96).

*If (g(widetilde C)=0).* Identify (widetilde C=mathbf P^1). Any induced automorphism (gammainoperatorname{PGL}_2) preserves the branch divisor (B_f) of (f), because (fcircgamma=alphacirc f) for some target Möbius map (alpha). Riemann–Hurwitz gives (|B_f|le2d-2). If (|B_f|ge3), the action on (B_f) is faithful (a Möbius map fixing three points is the identity), so the group has order at most ((2d-2)!le6!=720).

If (|B_f|=2), Riemann–Hurwitz forces both branch values to be totally ramified, so after source/target Möbius changes (f(z)=z^d). Apply the same dichotomy to (g). If (g) has at least three branch values, the same (720) bound follows. If (g) also has exactly two, it is another power map. Its branch pair cannot equal (B_f): otherwise both (f) and (g) factor through the same degree-(d) map (zmapsto z^d), contradicting that ((f,g)) is birational onto (C). Thus the two distinct branch pairs are preserved setwise by (gamma). Their union has at most four points, and the action on that union is faithful; preserving each pair allows at most four permutations. Hence this final case has order at most four.

The ruling-preserving stabilizer is therefore at most (720). Allowing an interchange of the two rulings multiplies the bound by at most two, giving (1440). (square)

This proof allows singular (C): it works on the normalization and does not assume ordinary nodes or any bound on the (delta)-invariants.

## Fixed-point and matching corollary

Let (C) have bidegree ((d,d)), (2le dle4), and let (T
emathrm{id}) be an ambient automorphism of (ar S) preserving (C). Then (T) has at most (2dle8) fixed points on (C).

Indeed, if (T=(alpha,eta)) preserves the rulings, its fixed locus is (operatorname{Fix}(alpha)	imesoperatorname{Fix}(eta)) when both factors are nonidentity (at most four points). If one factor is the identity, the fixed locus is at most two fibers of the other projection, each meeting (C) in (d) points, for at most (2d) points. If (T) swaps the rulings, write (T(u,v)=(alpha(v),eta(u))). Its fixed points satisfy (u=alphaeta(u)). Unless (alphaeta=mathrm{id}), there are at most two; if (alphaeta=mathrm{id}), the fixed locus is a ((1,1)) graph, which intersects (C) in (2d) points. The graph cannot equal (C) because (dge2).

Consequently, if a finite marked set (P_Csubset C) is invariant under a nontrivial partner involution (T), its nonfixed points split into 2-cycles, yielding a matching of size at least
[
rac{|P_C|-8}{2}.
]
For (|P_C|ge t/4), this gives at least (t/8-4) partner edges. This is the precise matching input that may connect the stabilizer reduction to A71; invariance of (P_C) and A71's exact graph hypotheses must still be verified.

## 3. Consequence for partner-map containment

Suppose the source-partner involution (Phi_{a,b}) extends to an automorphism of (ar S) preserving a heavy component (C). By the theorem, at most 1440 distinct such involutions preserve (C). If the unordered fixed-point pair of (Phi_{a,b}) is exactly the A67 anchor pair and the A61 fixed-pair anchor fiber bound is at most eight, then at most
[
8cdot1440=11520
]
source pairs ((a,b)) can give partner maps preserving one fixed heavy component (C). This is an absolute multiplicity bound, independent of (n) and (t).

The (d=1) case is excluded from this theorem: a ((1,1)) component is a plane conic section and can have an unbounded stabilizer. It is precisely the plane/circle endpoint class that must be handled by the existing A67 endpoint argument. Non-real components are light (at most 32 real points).

## 4. Remaining exact checks

1. **Reducedness.** If A67's “at most two singular anchors” counts every nontransverse point of (Qcapar S), then (D) is automatically reduced: a repeated component would force tangency along its entire smooth locus and hence infinitely many singular anchors.
2. **Partner-map extension.** Verify that the explicit (Phi_{a,b}) is an ambient automorphism of the complex quadric, not merely a bijection on a real subset, and that it preserves the component in the containment branch.
3. **Fixed-pair identification.** Verify that the fixed-point pair of (Phi_{a,b}) is exactly the A67 anchor pair, so A61's fixed-pair fiber bound applies.
4. **Incidence closure.** Combine the resulting (11520)-multiplicity bound with the A71 reciprocal-spherical-curve incidence theorem and the already-treated plane/circle endpoints. The present note bounds multiplicity per heavy component; it does not itself count the heavy components or finish the global exponent.


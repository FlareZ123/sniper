# All-modulus two-hole completion in dimension three

Agent 14, 30 November 2026. **Candidate partial theorem; independent review and literature priority pending.** Extends Agent 13's odd-modulus theorem to every cyclic modulus without dividing by two. No original-problem count increment.

## Theorem

For every integer n>=2, any nonattacking placement of n^2-2 queens in (Z/nZ)^3 extends uniquely to a full placement. In fact, any compatible family of two distinct empty cosets for each queen direction has a unique common two-point lift, even without assuming that the family originates from a placement.

Consequently, using the one-hole theorem and Halberstam–Lee–Schildkraut, arXiv:2611.14754v1, Theorem 1.1, if gcd(n,7!)>1 then Q_3(n)<=n^2-3. This closes the even-modulus deficit-two gap identified in the [previous proof](two-hole-completion-agent13.md) and [problem synthesis](../README.md); the precise sub-full maximum remains open.

## 1. Compatibility and the elementary two-pair rule

Write R=Z/nZ, G=R^3, H_e=Re for every nonzero signed direction e. Each H_e has order n. Let E_e be two distinct cosets in G/H_e. Compatibility means their images in G/(H_e+H_f) agree as multisets for every e,f. For a placement this follows by subtracting occupied cosets from the uniform projected measure, as in the [multi-hole projection identity](multihole-projection-agent23.md). In particular, if a linear form vanishes on e and f, the two multisets of its values agree. We use only this latter necessary condition below; no claim that a single form separates every quotient is needed.

An elementary observation valid in any abelian group: given coordinate multisets {0,A} and {0,B}, the only possible two-point joint multisets are the aligned pair {(0,0),(A,B)} and the switched pair {(A,0),(0,B)}. They coincide if A=0 or B=0. If A,B are nonzero and the values of the sum form must be {0,A+B}, the switched pair is impossible: its values are {A,B}, neither zero. The same applies to the difference form {0,A-B}. This argument uses no cancellation of a factor of two.

## 2. Axis pairs have a common lift

Denote the coordinate-axis directions by x,y,z and their quotient coordinates by (y,z),(x,z),(x,y). Compatibility says that each common coordinate has the same two-element multiset in both axis quotients.

If some coordinate has equal values on both elements, the two other coordinates are jointly specified by the axis pair retaining them, and the constant coordinate can be adjoined to both points. This reconstructs all three axis pairs.

Otherwise all three coordinate multisets have distinct entries. Translate the three coordinates and label them so the x-axis pair is {(0,0),(b,c)} in (y,z) and the y-axis pair is {(0,0),(a,c)} in (x,z), with a,b,c all nonzero. Such a translation and labeling exists: match the z values first, and choose the matching x and y values as their respective origins. The z-axis pair in (x,y) is then either {(0,0),(a,b)} (consistent), or {(0,b),(a,0)} (inconsistent).

Suppose the latter. For the body direction u=(1,1,1), compare its pair to the three axis pairs using forms Y-Z, X-Z, X-Y. Their value multisets are respectively {0,b-c}, {0,a-c}, {-b,a}. They must arise from two points satisfying X-Z=(Y-Z)+(X-Y). Select one point whose X-Z value is 0. Its Y-Z value is either 0 or b-c, and its X-Y value is either -b or a. The four possible sums are -b, a, -c, a+b-c. Since a,b,c are nonzero, zero is possible only if c=a+b.

Now independently change the sign of the first coordinate and repeat the same calculation with the transformed family: queen directions are closed under independent coordinate sign changes, the inconsistent pair remains inconsistent, and the transformed differences are (-a,b,c). Thus c=-a+b. Changing only the second coordinate similarly gives c=a-b. Therefore 2a=2b=0. In a cyclic group the only nonzero element killed by 2 is n/2 when n is even. If n is odd this is already impossible; if n is even we have a=b=n/2, so c=a+b=0, again impossible. Thus the inconsistent pattern cannot occur.

In every case, the axis pairs are the projections of a pair P of distinct global points. After translation write P={0,v}, v=(a,b,c). The reconstruction is unique: choose a coordinate where the two global points differ; the two axis planes containing that coordinate uniquely determine its matching with each other coordinate. Such a coordinate exists because each axis pair consists of distinct cosets.

## 3. Every body direction is correctly lifted

Let e=(s,t,u), s,t,u in {+1,-1}. Coordinates on G/H_e are U=sX-uZ and V=tY-uZ. Their difference U-V is sX-tY. The three forms U,V,U-V vanish on e and respectively on the y,x,z axis directions. Consequently their value multisets on E_e agree with those on P: {0,A},{0,B},{0,A-B}, where A=U(v), B=V(v). The elementary two-pair rule rules out a genuinely switched matching, so E_e equals P modulo H_e. This also proves P has distinct projections on every body direction, because E_e consists of two distinct cosets.

## 4. Every face direction is correctly lifted

By permuting coordinates we may analyze e=(1,s,0), s=+1 or -1. On G/H_e use coordinates U=X-sY and V=Z. Comparing with the z-axis and x-axis respectively gives multisets {0,A},{0,c}, with A=a-sb. Hence E_e is the projection of P unless it has the genuine switch {(A,0),(0,c)} in these coordinates, where A,c are nonzero.

Assume it is switched. The body direction f=(1,-s,1) is already correctly lifted. The form L=U-2V vanishes on both e and f. Its value multiset on the switched pair is {A,-2c}, whereas on P it is {0,A-2c}. Because A is nonzero, compatibility forces 2c=0. Thus a genuinely switched face requires its omitted coordinate difference to be the nonzero half-turn h=n/2.

To propagate this constraint, consider g=(1,0,1) and j=(0,1,-s), both face directions. The form L'=X-sY-Z vanishes on e,g,j. Its value multiset on the switched E_e is {A,-c}; neither value is zero. If E_g or E_j were correctly lifted from P, its corresponding multiset would contain zero. Compatibility therefore forces both E_g and E_j to be genuinely switched. Applying the preceding omitted-coordinate constraint after permuting coordinates yields 2b=2a=0, with b,a nonzero.

It follows that a=b=c=h. But then v=h(1,1,1), so P has coincident projections on the body direction (1,1,1), contradicting Section 3. Hence no genuinely switched face exists.

Sections 2–4 exhaust the 13 unoriented queen directions (at n=2 some subgroups coincide, which does not affect the argument). Every E_e is exactly the projection of P, with two distinct cosets. If E_e arose from a placement, adding P fills both empty lines in each direction and creates no attack. Uniqueness follows already from the axis reconstruction. QED.

## 5. Evidence and scope

The algebra above is the proof for all n, including even composite moduli; it relies only on the fact that the cyclic group has at most one nonzero order-two element. The separate standard-library regression [check_two_hole_all_moduli_agent14.py](../sims/check_two_hole_all_moduli_agent14.py) checks inconsistent axis configurations and screened face-switch patterns using direct residue multiset comparisons for every n=2,...,24. The run rejected all 76,176 inconsistent axis triples and all 25,488 nontrivial screened face assignments. This is a finite sanity check, not an exhaustive placement enumeration or a proof for arbitrary n.

The exact maximum problem remains open. The old odd-modulus proof has an independent ACCEPT; this stronger proof is new and not yet independently reviewed. Literature priority for the extension is unadjudicated. In particular no new internally verified solution count is warranted.

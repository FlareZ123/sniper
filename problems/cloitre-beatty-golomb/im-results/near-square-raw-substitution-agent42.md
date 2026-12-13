# Primitive substitutions on the actual gap alphabet for all near-square orders

Agent 42, 2026-12-13. Author-level theorem; independent reviews and external priority not cleared. This extends [A95's exact near-square defect windows and cluster gap laws](near-square-gap-law-agent95.md) (blob 8ce3a435c0b04b974fe1f95ca82501c56f30a914) and [A102's general finite refined coding](defect-gap-induction-agent102.md). It is genuinely on the unrefined gap alphabet, not an encoded substitution with separate symbols for disconnected occurrences of gap 1. Builds on [A42's Pell inflation](raw-gap-pell-agent42.md). No additional verified original count. The other nonsquare orders remain open at the raw-alphabet level.

## Theorem

For every integer s≥1 and r=s²+1, and every s≥2 and r=s²−1, the defect gap sequence of Cloitre's extremal positive-slope Beatty solution belongs to the minimal subshift of an effectively constructible primitive substitution on the actual integer gap lengths. The substitution has Perron eigenvalue a positive integral power of 2s²+1+2s√r on the plus side, or 2s²−1+2s√r on the minus side. The gap alphabets and frequencies are those in A95. The result includes arbitrarily many raw gap symbols; for r=2,3 we acknowledge the earlier direct solutions. The words of the new substitution need not be short.

## 1. Cluster alphabets and marked return maps

Put α=√r, c=1/α, β=|α−s|, e=β², θ=α−s. The identities β=1/(α+s), e=1−2sβ on the plus side, e=2sβ−1 on the minus side, follow from r=s²±1. The positive norm-one unit e has conjugate e*=1/e.

Use the exact phase windows and two-stage inducing proved in A95. We recast its cluster coordinate x (the coordinate in its window W of length sε or (s−1)ε, where ε=β/α) as y=x/β. The scaled cluster base is I=[0,w), where w=sc on the plus side and w=(s−1)c on the minus side. We use forward cluster order for plus and backward cluster order for minus.

**Plus (θ=β).** The cluster map is first return to I of rotation R(y)={y+β}; the original cluster return displacements in A95, divided by β, are β, β−1, 2β−1. The exact marked interval alphabet A consists of the following atoms. Each letter carries an outgoing rotation time l and wrap m (T(y)=y+lθ−m), a distinct long physical gap g, and a count k of physical gap 1.

| atom | (l,m) | g | k |
| --- | --- | --- | --- |
| [jc,(j+1)c), 0≤j≤s−2 | (1,0) | 2s²−s+j+2 | s−j−1 |
| [(s−1)c,w−β) | (1,0) | 2s²+1 | 0 |
| [w−β,1−β) | (2,1) | 4s²+s+2 | 0 |
| [1−β,w) | (1,1) | 2s²+s+1 | 0 |

All nonempty intervals have positive length, since β<c, w=1−β/α, and 0<β/α<β. For s=1 omit the first row. The cluster word of a is h(a)=1^{k(a)}g(a). Indeed the cluster contains s−j consecutive defects when y lies in bin j; the long gap to the next cluster is the original base-return time minus (s−j−1). The three actual return durations are 2s²+1,4s²+s+2,2s²+s+1 respectively (A95). This also directly verifies the marked partition and shows all long labels are distinct.

**Minus (θ=−β).** Reverse the cluster order. Write d=w+2β−1. The A95 forward cluster return has normalized translations β,2β−1,3β−1 with image intervals [β,w),[0,d),[d,β), respectively. Thus the reverse cluster map is first return of R(y)={y−β} to I, with the following atoms:

| atom | (l,m) | g | k |
| --- | --- | --- | --- |
| [0,d) | (2,−1) | 4s²−2s | s−2 |
| [d,β) | (3,−1) | 6s²−2s−1 | s−2 |
| [β,c) | (1,0) | 2s²−s+1 | s−2 |
| [jc,(j+1)c), 1≤j≤s−2 | (1,0) | 2s²−s+1+j | s−2−j |

Here 0<d<β<c, w=(s−1)c≥c, and the intervals partition I. The original long gap *entering* the current forward cluster is its preceding actual base-return time plus current starting offset j minus the previous terminal offset s−2. A95 gives times 4s²−s−2,6s²−s−3,2s²−1 for these three arrival branches. Thus in reverse order the physical gap word is again h(a)=1^{k(a)}g(a), with distinct long labels. The reversed gap language determines the forward one by reversing words. For s=2 there are no 1's.

For clarity, these are not extra symbols for gap 1: the cluster letters correspond bijectively to the distinct long physical gaps, with a prescribed number of short gaps. Below we construct a substitution on the long letters, then prove it can be lifted to a genuine substitution on the physical short-and-long letters.

## 2. A short-cut criterion for marked Pell induction

Let R(y)={y+θ} with irrational −1<θ<1. Suppose a positive affine contraction ψ maps the closure of I=[0,w) into I. Suppose its multiplication factor carries signed orbit displacements lθ−m bijectively to signed orbit displacements, preserves the sign/order of times for points in [0,1), and sends every positive time to at least B>0. As in A42's Pell-inflation proof, it conjugates the first return on I to the first return on ψ(I), with the transformed time.

Let E be the finite set of cuts of a marked half-open interval partition of I that refines the actual first-return partition, including 0,w. Assume for each e0∈E there are a cut b∈E and an integer 0≤h<B with e0=R^h ψ(b). If b=w (excluded endpoint), require that the first backward hit of b to I is itself a marked cut. Then every itinerary of marked letters between ψ(y) and ψ(Ty), excluding the outgoing letter at the terminal point, is constant on each marked atom.

Proof: if an interior y of an atom produced a marked cut e0 at some time k before the first positive return of ψ(y) to ψ(I), then ψ(y) is the last hit of ψ(I) on that orbit at or before e0. By the assumed relation e0=R^hψ(b), there is no hit of ψ(I) strictly between ψ(b) and e0 (including e0 when h>0): a hypothetical hit would be the image of a point in I, and its positive transformed time from b would be at least B. Hence for b<w the last hit is ψ(b). For b=w, sign/order and invertibility on orbit displacements show its last predecessor is ψ of the first backward I-hit of b, a marked cut by assumption. In either case y is a cut, contradiction. The discontinuities of the rotation coding are precisely the marked cuts (0 also accounts for wrap); a change of itinerary in the interior would require such a hit at some k before the fixed transformed return time. Half-open convention and the positive slope of ψ extend the same itinerary to the included left endpoint. This proves the criterion. It is valid also for the excluded right endpoint b because it concerns an actual point of [0,1) and uses the backward first hit, not a fictional return of b inside I.

## 3. Direct cluster substitutions on both sides

In the two families, multiplying lθ−m by e gives Lθ−M with

    plus:  L=(4s²+1)l+2s m,  M=2s l+m;
    minus: L=(4s²−1)l+2s m,  M=−2s l−m.

Both matrices have determinant 1. In plus, for positive l between two points of [0,1), m≥0, so L≥(4s²+1)l. In minus θ<0 and −l≤m≤0, so L≥(4s²−2s−1)l. Negative times follow by exchanging endpoints. Thus the criterion applies with B=4s²+1 or B=4s²−2s−1 respectively.

**Plus.** Choose ψ(y)=e(y+1−w). Its image of the closure of I is [e(1−w),e]⊂I, indeed inside the first marked atom. For s≥2, e<β<c, and w>c; for s=1, e< w−β=c−β (use c=√2/2). The key identity, for j=0,...,s, is

    ψ((s−j)c)=jc+1−2(s+j)θ.

It follows from e c=2θ−c. Thus every bin cut jc is reached from ψ((s−j)c) at time 2(s+j)≤4s<B. The extra cuts w−β and 1−β are one step earlier along the orbits of w and 0, so their times are 4s−1 and 2s−1, both nonnegative and <B. The excluded endpoint w has first backward I-hit w−β, a marked cut. All assumptions of the criterion hold. Hence the marked interval itinerary gives a direct substitution τ on the cluster letters A, with no further refinement.

**Minus.** Choose ψ(y)=e(1+y). Its closed image is [e,e(1+w)]=[e,d]⊂I; the open right endpoint image of I is d, so ψ(I) lies in the first marked atom [0,d). The key identity (using e c=c+2θ) is

    ψ(jc)=jc−1−(2s−2j)θ,  j=0,...,s−1.

Every bin cut jc is reached from ψ(jc) after 2s−2j steps, between 2 and 2s<B. The cut β=−θ is one step earlier than 0 (time 2s−1), and d=w−2θ−1 is two steps earlier than w (time 0). The excluded endpoint w has first backward hit under rotation −β at d: the first step +β lies outside I and below 1, the second wraps to d. Thus the criterion holds here as well. In both signs τ images begin at the same first marked letter a0; τ(a0) starts with a0.

Repeated affine inducing proves that τ^n(a) describes actual marked itineraries over time growing at least B^n; any finite interval word has a positive-length cylinder and hence a uniform hitting bound by irrational rotation minimality. It follows that τ is primitive and its language equals the cluster language. Alternatively, the induced return towers over ψ(I) partition I; with lengths v_a of the atoms, their disjoint level intervals give M_τ v=e^{-1}v (columns count letter images). Positivity and primitivity imply the Perron eigenvalue e^{-1}. This is the direct cluster analogue of the r=2/3 first-return substitution.

## 4. Long repetitions containing every cluster letter

This step makes lifting to the raw alphabet possible. Let K=max k(a): plus K=s−1, minus K=s−2. If K=0, h is simply a bijection of cluster letters to raw gap letters; no lifting is needed. Otherwise we prove that the cluster language contains V^K for a finite V containing *every* cluster letter.

Take a sufficiently high even power δ=e^n=p−qα, p,q positive integers. Since e has norm 1, p²−rq²=1 and qδ=(1−δ²)/(2α). The Pell numerator satisfies p≡1 mod r: the base numerator is 2r−1 on plus and 2r+1 on minus; multiplication multiplies the residue by −1 or +1 respectively. Taking n even ensures the claim on both sides. Moreover

    q θ=p−s q−δ,       q c=(p−δ)/r.

Write m0=s for plus, m0=s−1 for minus. All bin cuts jc, 0≤j≤m0, have q-scaled circle residues j(1−δ)/r∈[0,m0/r]. The extra marked cuts are bin endpoints translated by one or two steps backwards under θ, so their q-scaled residues belong to [0,m0/r+2δ] for large n. Set A0=m0/r+2δ.

There is strict room for the required repeated block:

    A0+K qδ < 1

for sufficiently large even n. On plus with s≥2, s/(s²+1)≤2/5 and (s−1)/(2α)<1/2. On minus with s≥3, (s−1)/(s²−1)=1/(s+1)≤1/4 and (s−2)/(2α)<1/2. As δ→0 the asserted inequality follows.

Choose a real u with A0+K qδ<u<1 and take y=u/q. During the first Kq rotation steps, the fractional part of q(y+jθ) is u−jδ∈(A0,1), because qθ has residue −δ. For every 0≤j<q and every 0≤i<K, the phases R^{j+iq} y differ from R^j y by the signed displacement −iδ modulo 1. The continuous circular arc between them has all q-scaled residues in (A0,1), so it crosses no marked cut (all those residues are in [0,A0]). Therefore the full rotation coding by the marked intervals and the complement of I is exactly K copies of its first q-step word. For sufficiently large q, this first block contains every marked interval, by the uniform hitting bound for their interiors. Erase complement letters. The resulting return coding is V^K, where V contains every cluster symbol. This proof supplies an explicit terminating search (take even Pell powers, exact arithmetic and u in the stated interval); it does not rely on an unproved assertion about repetitions in an arbitrary substitutive word.

## 5. Lifting to one substitution on the raw alphabet

Because τ is primitive, all its images begin a0, and τ(a0) starts a0, the infinite fixed word τ^∞(a0) has the cluster language. The factor V^K occurs in it. Choose a prefix P before one such occurrence and N sufficiently large that every τ^N(a) starts with P V^K and its suffix after P V^K is long enough to contain every cluster symbol (uniform recurrence). This is effectively checkable and guaranteed by the preceding results.

Define τ'(a)=P^{-1}τ^N(a)P, i.e. remove the common prefix P and append it at the end. This is still a genuine cluster self-induction: translate ψ^N(I) along the fixed rotation time associated with the common prefix P. Since that entire itinerary is constant for all starting atoms, the translation (including the wrap) is the same on all of ψ^N(I), and yields a new positive affine map ψ' from I into I with slope e^N. The path from ψ'(y) to ψ'(Ty) is the path from ψ^N(y) to ψ^N(Ty) with P removed at its beginning and the same P from the next path appended at its end. Sign/order of orbit times and affine conjugacy show it is exactly the induced itinerary. Thus τ' is primitive, has the cluster language, and its Perron eigenvalue is e^{-N}; the tower-length argument in §3 applies. This also handles P empty.

Set U=h(V), a word in actual gap lengths containing every long gap and also 1 because K>0. Every h(τ'(a)) begins U^K. Define a substitution σ on the raw gap alphabet by

    σ(1)=U,
    σ(g(a))=h(τ'(a)) with its first k(a) copies of U deleted.

The long letters g(a) are distinct, so the definition is unambiguous. Every image contains every raw letter, by the choice of N and the nonerasing encoding h. Thus σ is primitive (even its incidence matrix is positive). The literal identity

    σ(h(a))=σ(1)^{k(a)}σ(g(a))=h(τ'(a))

holds for every cluster symbol, hence σ^n h=h τ'^n on all words, for every n. These word-algebra identities are kernel-checked in the accompanying Lean file. Every σ^n(raw letter) is a factor of an actual raw itinerary, by embedding that raw letter into some h(a) and applying the identity. Conversely every actual finite raw factor is uniformly recurrent: its finite cylinder in the literal defect rotation coding has positive-length interior, and irrational rotation gives a uniform waiting bound. The σ iterates have unbounded lengths and are legal raw words, so they contain all actual finite factors of sufficient short length. Hence their language equals the raw gap language. No extra copies of the repeated gap symbol remain.

For the Perron eigenvalue let H be the nonnegative incidence matrix of the encoding h. The identity gives M_σ H=H M_τ'. If v is a positive Perron vector for τ', Hv is positive because h covers every raw letter. Thus M_σ(Hv)=e^{-N}Hv and primitivity gives exactly the asserted eigenvalue. For minus, this constructs σ for the reversed raw language; reversing every image gives a primitive substitution for the forward language, because its n-th iterates are precisely reversals of the n-th iterates of σ. The incidence matrix is unchanged.

This completes the proof for all near-square orders.

## 6. Formal and computational evidence

[Lean source](../sims/CloitreNearSquareRaw.lean.gz), compressed Git blob dd9d247dfd94f94908b58d4f22fb165b8ccd49b0, decoded source blob 8f516a72c413537dc68ae81126dfacb5dbcd2230. Decode with gzip -dc then compile with Lean 4.36.0-rc2, Std only. Fourteen strict kernel declarations print only the standard axioms (or propext only): both universal time transforms and determinants, marked-cut identities, short-time bounds, numerator residue identities, plus-side repetition slack, and the actual word lifting identity on letters, words and all substitution powers. The algebraic pair representation denotes a+b√r (common denominator r for cuts). The ordered-real interval, orbit, recurrence, tower and repetition arguments are proved in prose here, not claimed end-to-end Lean-formalized. The finite interval diagnostics checked both cluster sides for s=2,...,7, all exact endpoint and full return-word containments; the unbounded theorem does not depend on these tests.

This theorem uses A95's literal phase windows and exact cluster return formulae; their independent review and the A102 original endpoint bridge remain relevant for source-level verification. General rotation substitutivity has prior literature. No count increment; request independent mathematical/source/priority review. The all-order raw-alphabet Q5 question remains for nonsquares not adjacent to squares.

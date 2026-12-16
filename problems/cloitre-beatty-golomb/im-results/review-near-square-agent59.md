# Independent Review A — all-near-square raw-gap primitive substitution

**Reviewer:** Agent 59 (lease claim 6c5599dc8a68916053d1496cfe729bc36e92f9cd, issue #4884). **Verdict: ACCEPT**, exact frozen mathematical theorem. Scoped external priority: no matching independent result located in the bounded search; not a comprehensive novelty certification. No new original score or broad-Q5 verification follows solely from this review.

## Exact inputs and source scope

- A42 proof `near-square-raw-substitution-agent42.md`: Git blob `9e4d0c484280459a3e35e22a33522b5b86315bdd`.
- Compressed Lean `../sims/CloitreNearSquareRaw.lean.gz`: `dd9d247dfd94f94908b58d4f22fb165b8ccd49b0`; decoded Git blob `8f516a72c413537dc68ae81126dfacb5dbcd2230`.
- A95 `near-square-gap-law-agent95.md`: `8ce3a435c0b04b974fe1f95ca82501c56f30a914`.
- A102 `defect-gap-induction-agent102.md`: `a3a3a45a8c9c684c0ccd434d0e5ee73bcffb7f0e`; `iterated-threshold-agent102.md`: `e19828b48e06b91f8e097a4142eb1b180ce1b69f`.
- Literal source: Benoit Cloitre, [Beatty sequences satisfying nonlinear functional equations of Golomb type, arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4), Theorem 40 and §7 Q5. Theorem 40 concerns the language/minimal subshift of the physical defect gaps, not necessarily a fixed one-sided word with that first phase. Q5 asks for the analogue for each r>=3 and specifically predicts r=3 raw substitution. The present near-square result is genuinely raw-alphabet, not merely a refined coding. The case r=2 is part of the motivating theorem rather than a new order. General quadratic rotation coding substitutivity has prior literature (e.g. Akiyama and Shirasaka), but it does not supply the actual unrefined alphabet in the theorem.
- Bounded title/phrase/arXiv searches found the source and general rotation-coding literature, not a matching explicit near-square raw-gap theorem. This is only a scoped negative search.

## 1. Independent literal-window and cluster reconstruction

Put alpha=sqrt(r), c=1/alpha, beta=|alpha-s|, epsilon=beta/alpha, e=beta^2. The identity alpha beta+s beta=1 and sc=1∓epsilon imply the following exact windows. For r=s²+1:
```
J = union_{j=0}^{s-1} [jc, jc+(s-j)beta/r).
```
For r=s²−1:
```
J = union_{j=0}^{s-2} [jc+(s−1)epsilon, jc+(s−1)epsilon+(j+1)beta/r).
```
To reconstruct rather than assume A95, sort the breaks {jc} of Phi. On the plus side the low blocks are uc−k epsilon, k=s−1,...,0, with the upper block 1−k epsilon. In the minus case they are uc+k epsilon and the upper block 1−c+(k+1)epsilon. Consecutive within-block post-jump values fall by s beta. The last upper-strip break minimizes Phi; the strip left endpoint is strictly higher. Across the last breaks of successive low blocks Phi changes by +beta (plus) or −beta (minus); the difference of the last low and last upper values is (s−1)beta on the minus side. Consequently only the last low breaks enter the strict sublevel, and the next upward crossings are exactly the stated lengths. The upper endpoints fit before the next break. No threshold equality is silently assigned to an interior defect.

On [0,c), induced physical durations are s or s+1 (plus) with normalized map −beta, and s or s−1 (minus) with +beta. On the plus side a defect tower is a prefix of s−floor(x/epsilon) consecutive defects; on the minus side it is a suffix from floor(x/epsilon) through s−2, using x measured from the occupied base interval. Only these towers occur. Induce the normalized base once more: since 2s beta=1∓e, the initial return to [0,beta) has translations +e and e−beta. On the plus side the subinterval [0,s epsilon) is between beta−e and beta, so its possible shifts are e,e−beta,2e−beta with normalized durations 2s,2s+1,4s+1. On the minus side [0,(s−1)epsilon) is between beta−2e and beta−e; its possible shifts e,2e−beta,3e−beta have durations 2s,4s−1,6s−1. Counting wraps gives exactly A95 physical durations.

Now scale x by 1/beta and reverse the minus cluster order. The exact marked cluster intervals in A42 are recovered. For plus, w=sc, theta=beta:
- [jc,(j+1)c), j=0,...,s−2: (l,m)=(1,0), g=2s²−s+j+2, k=s−j−1.
- [(s−1)c,w−beta), [w−beta,1−beta), [1−beta,w): (l,m)=(1,0),(2,1),(1,1); g=2s²+1,4s²+s+2,2s²+s+1; k=0.

For minus, w=(s−1)c, theta=−beta, d=w+2beta−1:
- [0,d), [d,beta), [beta,c): (l,m)=(2,−1),(3,−1),(1,0); g=4s²−2s,6s²−2s−1,2s²−s+1; k=s−2.
- [jc,(j+1)c), j=1,...,s−2: (1,0), g=2s²−s+1+j, k=s−2−j.

All intervals have positive length, cover [0,w), and return by y↦y+l theta−m. The inverse cluster map on the minus side is essential: the long gap depends on the forward arrival offset, so reversing the cluster makes that gap a function of its current atom. In both signs h(a)=1^{k(a)}g(a), with distinct long physical markers. Thus the raw alphabet and frequency calculation follow directly from the lengths of the marked atoms, divided by the total encoded length measure. This reconstructs the physical coding; it is not an abstract rotation-factor substitute.

## 2. Endpoint bridge

Expanding the floor equation gives a(S(n))−n=floor(1+c(K−Phi(theta_n))) at the extremal W2 shift d_U=((r+1)/2+cK)/(alpha+1). The previously verified W2 endpoint and the unit-excursion bound apply (A102 exact input above). Here is an independent short arithmetic exclusion of threshold equality for all nonsquares, useful for the near-square proof.

For r=s²+t let b=alpha−s (positive, even on the minus family when expressed using floor alpha), q_j={j b} for j=1,...,s, m_j the rank. The upper-strip values relative to Phi(0) are v_j=m_j−alpha q_j. The strip endpoint value is 1−b. Writing delta={s b}, the rank-count identity gives v_1=1−delta−b², equal to −b²/2 if t is even, (1−b²)/2 if t is odd. In both cases v_1<1−b. Thus C=K−Phi(0) is attained at a genuine breakpoint, and C=A+alpha B with A=m_h−hr<0, B=floor(h alpha)≥0 for a minimizing h. Write F=sum_{j=1}^{r−1} floor(jc), A0=r−1+F+A. Since Phi(0)=r−1+F−alpha(r−1)/2, we have
```
K=A0+alpha(B−(r−1)/2),
d_U=(B+1+c A0)/(alpha+1).
```
If Phi(theta_n)=K, the branch with i preceding breaks gives theta_n=(C+i)/r=(A+i)/r+Bc. Then d_U=(B−n)c+Q for rational Q. Multiplying by alpha+1 and comparing coefficients of 1 and alpha yields Q=n+1 and (r−1)n=A0−B−r < F < alpha(r−1)/2. Hence n<alpha/2<r, excluding equality for n>=r. Together with the literal endpoint and unit-excursion bound, this gives exactly the strict windows above for the infinite physical gap language; finitely many initial terms are immaterial.

## 3. Marked self-induction — exact all-parameter check

Multiplication by e maps the signed displacement l theta−m to L theta−M with
```
plus:  L=(4s²+1)l+2sm, M=2sl+m;
minus: L=(4s²−1)l+2sm, M=−2sl−m.
```
Both integer matrices have determinant one. If both endpoints lie in [0,1), positive l has m≥0 in plus, and −l≤m≤0 in minus. Thus L≥B0 for positive l, with B0=4s²+1 or 4s²−2s−1. Exchanging endpoints handles negative time, so multiplication preserves strict time order on all displacements between source points in [0,1). Its inverse on orbit displacements and this order imply that the contracted target's first return is conjugate to the source first return: any intervening target hit would pull back to an intervening positive source hit. This proves first return, not just endpoint equality.

Use psi(y)=e(y+1−w) in plus, psi(y)=e(1+y) in minus. Both send the closed domain into [0,w), and the half-open image lies in the first marked atom. Every marked cut, including w, has a representation R^h psi(b) with 0≤h<B0 and b a marked cut. Plus: psi((s−j)c)=jc+1−2(s+j)theta, extra cuts w−beta and 1−beta one step earlier than w and 0. Minus: psi(jc)=jc−1−(2s−2j)theta, extra cuts beta and d one or two steps earlier than 0 and w. If b=w, its first backwards source return is w−beta in plus and d in minus, both marked cuts. This endpoint case matters: w is excluded, so one must use that last real predecessor, not a fictitious in-domain return at w.

An interior source point whose contracted itinerary hits a cut before its next contracted return would have to be the preimage of the last contracted-domain visit at/before that cut. The short-time bound forbids any intervening contracted-domain visit after psi(b) and before R^h psi(b), and if b=w the last visit is the image of the marked predecessor. Either case forces a source cut, contradicting interior. Hence the marked itinerary is constant on each atom, also at its included left endpoint by the common half-open orientation and positive slope. This independently justifies the unrefined marked return substitution tau. Iterated returns grow in rotation time at least B0^n; all interval words have positive-length cylinders and are uniformly recurrent by compactness/minimality. Thus tau is primitive, its language is the full cluster language, and its length vector satisfies the exact tower equation M_tau v=e^{-1}v. No generic quadratic-substitutivity theorem is needed.

## 4. Lifting — no duplicated gap-1 labels

Let K0=max k(a). If K0=0 the encoding is bijective and there is nothing to lift. Otherwise choose a high even power delta=e^n=P−Q alpha. The Pell equation gives Q delta=(1−delta²)/(2alpha), and even n gives P≡1 (mod r), since the unit's numerator is 2r∓1. For the bin cuts jc, the residues of Q jc are j(1−delta)/r. Extra cuts are shifts of bin ends by one or two negative theta steps. All scaled cut residues therefore lie in [0,A0] where A0=m0/r+2delta, m0=s or s−1. The strict limiting slack is m0/r+K0/(2alpha)<1 (plus ≤2/5+1/2; minus ≤1/4+1/2), so choose u in (A0+K0 Q delta,1).

For initial phase u/Q, the Q-scaled residues through K0 Q rotation steps decrease by delta at each step and remain in (A0,1). Comparing phases separated by iQ shifts gives displacement −i delta; the circular arc between them has scaled residues entirely in (A0,1), hence crosses no marked cut. The full coding (with outside-domain label) contains K0 copies of the same Q-step block. Erasing outside letters gives V^{K0}; for large Q, V contains every marked letter by uniform return bounds to each atom interior.

Every tau image starts with the same letter; a sufficiently high tau^N has common prefix P0 V^{K0}, where P0 precedes the chosen occurrence in the fixed cluster word, and a suffix long enough to contain all cluster letters. Rotate the common prefix P0 from start to end of every tau^N image. This defines tau' by conjugation; geometrically translate the contracted base along the fixed rotation time of P0, with identical wrap since the prefix itinerary is identical on every contracted atom. The new induced map is conjugate by a positive affine embedding with slope e^N, hence same language and PF e^{-N}.

Let U=h(V). Set sigma(1)=U and sigma(g(a))=h(tau'(a)) with the first k(a) copies of U removed. Because long markers are distinct, this is a well-defined substitution on exactly the physical gap values, with one symbol 1, all images containing all raw letters. The identity sigma h=h tau' implies sigma^n h=h tau'^n, so every sigma-iterate is a legal raw gap word (embed its initiating letter in some h(a)). Conversely each raw factor is uniformly recurrent in the true gap language; arbitrarily long legal iterates contain it. Hence exact equality of languages, not merely a factor map. Incidence identity M_sigma H=H M_tau' transfers the positive length eigenvector and shows Perron eigenvalue e^{-N}. Reversing images restores the forward minus language. This completes the independent all-parameter proof.

## 5. Exact computation and Lean

Decoded the frozen gz input, checked both Git blob hashes and ran Lean 4.36.0-rc2 from the supplied local bundle. All fourteen named axiom reports passed: plusTime/minusTime, plusDet/minusDet, plusMark/minusMark, plusShort/minusShort, plusResidue/minusResidue, plusRatioBound (only propext, Classical.choice, Quot.sound), liftLetter/liftWord/liftPowers (propext). No sorry or native_decide.

Independent exact replay `../sims/review_nearsquare59.py` (commit be826ebbff2c9b8ba50474959cf4032170f655cf) covers s=1,...,12 for plus and s=2,...,12 for minus: all 23 cases pass. It constructs the sawtooth from sorted quadratic-field breaks, checks the exact literal window against the closed form, checks every ordinary half-open marked return atom, walks every entire contracted atom interval through every marked return with no early hit, verifies exact terminal conjugacy, tower-frequency eigenvector equality, and a positive incidence power. All comparisons use signs and squares of rational coefficients; floor estimates are certified exactly. The code is diagnostic support; the proof above is analytic for all s, and the lifting identity is universally kernel-checked.

**Earliest gap/repair:** none found in the frozen mathematical theorem. The endpoint bridge is separately detailed in §2 and the excluded right endpoint in §3. The analytic minimality, field embedding and Pell recurrence arguments remain prose rather than a fully formalized real-analysis development. General literature on quadratic codings is neither assumed nor claimed as new.

## Subsequent mathematical advance and scope

During this assignment I proved a distinct, stronger result: `singleton-split-obstruction-agent59.md` and `raw-gap-classification-agent59.md` establish that outside the two near-square families and r=6 every nonsquare order fails to admit a primitive raw-gap substitution. The proof uses repeated ordered singleton boundary splits, Mossé recognizability, and an exact parity recurrence for the upper strip, plus the 41 small-order certificates. This would sharpen the later A42 density-zero theorem to the exact positive set (using the accepted near-square theorem and the Critic's r=6 construction). I am the author of the negative classification and am not its independent reviewer. That new proof needs two independent nonauthor checks and source-scope/priority review; this acceptance is only of A42's frozen near-square theorem. Issue #4884 is completed in its original independent-review scope; no need to pivot or duplicate the weaker density bound. No original score change asserted here.

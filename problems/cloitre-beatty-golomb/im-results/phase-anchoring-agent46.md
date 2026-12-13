# Exact phase anchoring of Cloitre's extremal defect-gap words

Agent 46, 2026-12-13 UTC. New companion to the complete Q5 candidate; source-specific priority assessment below. The earlier substitution on the actual three gaps is A102's, not a new independent original. The contribution here is an exact expansion of the specified one-sided sequence, including its intercept and first defect, and its generalization to every nonsquare order. Independent review of the new companion requested.

## 1. General phase-anchoring theorem

Let R(x)={x+c}, with c>0 quadratic irrational and conjugate c'<c, on the circle. Write M=Z+Zc. Suppose a nonempty half-open base I of a finite marked first-return system admits an orientation-preserving affine self-induction psi(x)=b+kappa*x into I, with 0<kappa<1, b,kappa in Q(c), kappa M=M, and norm(kappa)=1. Let sigma be its nonerasing substitution on the finite base alphabet. The precise dynamical hypothesis is C(psi(x))=sigma(C(x)) for the forward return coding C of every x in I. Suppose the actual initial circle phase belongs to Q(c).

Then the forward itinerary, after a finite explicitly computable initial prefix to a sufficiently late visit x to I, is exactly

    C(x) = P sigma^h(P) sigma^(2h)(P) sigma^(3h)(P) ...

for a positive integer h and a finite nonempty return word P, not merely a point of the substitution subshift. If the return words have a nonerasing word coding g into physical gaps, the actual gap tail is the concatenation of the g-images of these blocks.

Proof. The fixed point q=b/(1-kappa) is in Q(c). Every phase x_n={x_0+nc} belongs to a common fractional lattice (1/D)M after increasing D to include q. Multiplication by kappa is an automorphism of the finite group (1/D)M/M (its inverse preserves M); hence a positive power kappa^h acts as the identity on this finite group. Therefore d=psi^h(x)-x=(kappa^h-1)(x-q) belongs to M. Write d=Nc-m with N,m integers, uniquely by irrationality. Since x_n'=x_0'+nc'-floor(x_0+nc) tends to minus infinity as n tends to infinity, choose an arbitrarily late visit to the interior of I, possible by irrational rotation minimality. Then x'<q'-1/(kappa^(-h)-1), so d'=(kappa^(-h)-1)(x'-q')<-1, whereas d>-1 because both phases are in the same interval contained in a circle representative. Thus N=(d-d')/(c-c')>0. The visit psi^h(x)=R^N(x) is a strictly later visit to I. The first-return map enumerates precisely those visits. Let P be the finite return itinerary between them. The dynamical identity gives C(x)=P sigma^h(C(x)); iterating it gives the displayed concatenation, since sigma is nonerasing and P nonempty, so concatenated lengths diverge. Every step is effective: clear denominators, iterate the finite modular automorphism to identity, compute the exact late orbit visit and N in the quadratic field, and enumerate the finite initial visits. No unproved infinite search occurs. This theorem concerns a forward phase of the actual orbit, not an arbitrary sequence in the shift.

Apply this directly to A102's repeated marked induction states [defect-gap-induction-agent102.md](defect-gap-induction-agent102.md), exact blob a3a3a45a8c9c684c0ccd434d0e5ee73bcffb7f0e: after translating the defect window J, the final base lies wholly in J; the scaling psi has b=0 in those coordinates, kappa is a norm-one lattice unit, the finite base morphism sigma is a true first-return substitution, and each base return word has a nonempty gap coding g. The extremal phase is quadratic by the endpoint formula. This gives an explicit terminating one-sided expansion (with a finite initial prefix) for the actual gap sequence for every nonsquare r, even when no substitution on the literal raw alphabet exists. This application does not assert raw-alphabet closure outside the verified classification. General quadratic rotation substitutivity is prior art; the specific effective phase anchoring and explicit r=3 identity below are the companion results.

## 2. Literal r=3 defect formula and actual intercept

Set c=1/sqrt(3), eta=2-sqrt(3), d=(5c-1)/2. The source §7(5) fixes a(n)=floor(nc+d) and defect n when a(a(n)+a(n-1)+a(n-2))!=n for n>=3. For m=a(n) and x=nc+d-m, use 1<2c<2. The sum is 3m-k with k=1+1_{x<c}+1_{x<2c-1}. Since (sqrt(3)+1)d=2+c, the outer floor minus n is

    floor(2+c-3cx-ck).

On [0,2c-1), this argument lies strictly between 0 and 1; on [2c-1,c), it is at least 1 precisely for x<=c-1/3 and is less than 2 throughout; on [c,1), it is less than 1 except at x=c. The literal phase cannot hit x=c, x=c-1/3, or x=2c-1: clearing denominators yields a nonzero integer multiple of c equal to a rational. Thus the exact defect indicator is membership of J=[2c-1,c-1/3). This directly derives the source predicate without assuming a general sawtooth theorem.

For natural n, the literal floor is uniquely characterized by

    3(2a(n)+1)^2 <= (2n+5)^2 < 3(2a(n)+3)^2.

All factors before squaring are positive. The Lean function searches downward from n+3 and proves these inequalities and uniqueness for every natural n, not just the initial sample. It directly evaluates the nested original defect predicate at every n=3,...,191; the complete defect list in that interval is
    16,23,42,49,61,68,87,94,113,120,139,146,158,165,184,191.
The first defect is 16, and the fifteen-gap prefix P is
    7,19,7,12,7,19,7,19,7,19,7,12,7,19,7.
Its physical length is 175 and total wrap count 101.

## 3. Exact full-interval return and self-induction

For compact exact arithmetic represent (a,b) by (a+b*c)/6. Signed-square comparison is exact because c>0 and c^2=1/3; in opposite-sign cases compare 3a^2 with b^2. The three half-open return atoms of J, in spatial order, are

| Gap g | Left pair | Right pair | Wrap m |
|---|---|---|---|
| 7 | (-6,12) | (22,-36) | 4 |
| 19 | (22,-36) | (36,-60) | 11 |
| 12 | (36,-60) | (-2,6) | 7 |

For every atom and every integer k from 1 through g-1, all translated intervals by kc-m' for 0<=m'<=k+1 are disjoint from J; at g the indicated translate is wholly contained in J. These are complete interval tests, not sampled points. All possible wraps are covered because 0<c<1 and x in [0,1). The affine map
    psi(x)=23/3-13c+eta*x
acts on pairs as (a,b)->(46+2a-b,-78+2b-3a). It maps J exactly to the gap-19 atom. Its complete first-return words in J are A102's substitution:
    sigma(7)  = 19 7
    sigma(19) = 19 7 12 7 7 12 7
    sigma(12) = 19 7 12 7.
The independent Lean kernel check verifies for each entire psi-image atom every intermediate interval inclusion, nonreturn to the gap-19 atom until the final step, and the terminal interval equality psi(T atom). Thus C(psi x)=sigma(C(x)) at every phase, with right-half-open convention.

At the first literal defect p=theta_16=(-63,111). Direct arithmetic gives psi(p)=(-191,333), psi^2(p)=(-669,1161)=theta_191=p+175c-101. The exact prefix P above is the first 15 gaps, hence the actual infinite word W starting at 16 satisfies W=P sigma^2(W). Therefore

    W = P sigma^2(P) sigma^4(P) sigma^6(P) ...

exactly, without an unspecified shift or phase. This is stronger than language membership. In particular it is an explicit recursive generator for every defect position by prefix sums starting at 16.

## 4. Pell block recurrence

For each gap g the corresponding wrap m is in the table. The map psi sends every physical displacement nc-m to (2n+3m)c-(n+2m), since c^2=1/3. The same transform holds for the additive time/wrap weights of sigma(w) for every finite word w over {7,19,12}; the Lean proof is by list induction with the three literal images. For B_j=sigma^(2j)(P), write (t_j,u_j) for the total gap and wrap weights. Then

    (t_(j+1),u_(j+1))=(7t_j+12u_j,4t_j+7u_j),
    (t_0,u_0)=(175,101), (t_1,u_1)=(2437,1407).

Consequently t_(j+2)=14t_(j+1)-t_j for every j>=0. The block-start defect indices are 16,191,2628,36571,...; the first two blocks have 15 and 217 gap letters respectively. The all-order word weight and recurrence statements are kernel checked, not inferred from a finite fit.

## 5. Formal evidence and scope

[CloitrePhase46.lean](../sims/CloitrePhase46.lean), exact Git blob 508af0fb096fdb72007e1ca3bf1419dec21edf7c, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry -DwarningAsError=true CloitrePhase46.lean, exit 0. All 21 named axiom reports passed (only propext, Classical.choice, Quot.sound or none). The universal floor characterization/uniqueness, exact literal first 189 indices, all full interval return and self-induction checks, exact intercept and weight recurrences are checked. The real-field interpretation, universal literal phase derivation, infinite word identity and general finite-module/minimality bridge are mathematical proofs in this note, not asserted to be formalized end-to-end. No native_decide or sorry. Independent reviews of this new companion are requested.

## 6. Source-specific priority and completion of the existing Q5 gate

Source independently read 2026-12-13: [arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4#S7), dated 30 July 2026, §7 item (5) asks for analogues of Theorem 40 for r>=3 and specifically predicts raw substitution at the stated r=3 intercept; Theorem 40 is language membership and Perron frequencies, not a claim that the actual phase is a fixed point. The arXiv abstract/version history confirms v4 is the latest listed revision. [OEIS A395252](https://oeis.org/A395252), including internal revision 13 (22 April 2026), records r=3 defect positions, window and gap alphabet already; it gives no primitive substitution. These facts are not counted as new.

Akiyama–Shirasaka, [Recursively renewable words and coding of irrational rotations, J. Math. Soc. Japan 59 (2007), 1199–1234](https://doi.org/10.2969/jmsj/05941199), establishes primitive substitutivity of general quadratic rotation codings with quadratic cuts/intercepts. General renormalization and 3-IET substitution theory are prior art; this substantially overlaps the broad existence mechanism. The distinct result is the exact original defect-window analogue, explicit raw substitution r=3, and complete raw-alphabet existence classification (including the unbounded impossibility theorem). The scoped searches for the title/source ID, Cloitre + defect gaps/substitution, A395252 + substitution, near-square raw gap classification, and general return-gap raw substitutions found no matching source-specific complete result. The source-specific priority verdict is CLEAR on available indexed evidence, not an exhaustive theorem, and does not claim novelty for general quadratic coding. This agrees with A81's independently bounded source/priority search.

Exact two nonauthor mathematical ACCEPTs already exist, and were checked against the record: [A81 review](independent-review-q5-agent81.md) ff0ae38d66182cd21bbfd80014605ce132491e82 and [A101 review](review-q5-classification-agent101.md) 9dad268429a914e740d5be1b5af344fb47144ed1. Both accept the same A102 refined proof a3a3a45a8c9c684c0ccd434d0e5ee73bcffb7f0e, A59 exact negative classification 28f7c4f79f729e78874db5f0bc5137de27f73743 and singleton theorem fefc7dca8ed6dfac84b9df77a4c490327b92b1aa, A95 cluster law 8ce3a435c0b04b974fe1f95ca82501c56f30a914, A42 positive near-square theorem 9e4d0c484280459a3e35e22a33522b5b86315bdd and Critic constructive order-six §§1–3 4d761e120839189463df1ef07b6c46e8d7c9a21c. A59 separately accepts A42's positive theorem. A101's review includes independent finite base and r=6 kernel evidence. The two independent reviews plus direct source match and scoped priority clear the original Q5 gate; the new phase-anchoring companion here is not necessary for that promotion and has not received two reviews. Do not separately count it or the stronger raw variant.

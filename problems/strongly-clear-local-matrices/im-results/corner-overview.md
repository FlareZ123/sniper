# Corner results: scope and proof map

This packet advances Section 6, Question 1 of Romaniv–Sagan, arXiv:2612.05413v1. The source asks whether strongly clear ring properties pass to arbitrary corners. **The unrestricted question remains open in this packet.** The manuscripts prove inheritance for substantial classes and isolate a precise elementwise obstruction.

Throughout, \(R\) is unital, \(e^2=e\), and \(S=eRe\). “Regular” means von Neumann regular; “strongly regular” means group-invertible. “SR-clear” and “UR-clear” require a unit summand commuting with the indicated regular summand. A “strongly two-good” element is a sum of two commuting units. When a corner is commutative, the two strong-clear notions coincide.

## Exact results

| Manuscript | Corner or element hypothesis | Proven conclusion |
|---|---|---|
| `cancellation-corner-compression.md` | An individual supported \(a\in S\) is a left or right nonzerodivisor in arbitrary \(S\). | Ambient SR-clearness, UR-clearness, or a sum of two commuting units passes to \(a\) in the same sense. |
| `abelian-rickart-corners.md` | \(S\) is an abelian right Rickart ring; “abelian” means every idempotent is central. | If every ambient element is a commuting regular-plus-unit sum, then \(S\) is SR-clear. This includes all commutative Rickart corners and all domain corners, including noncommutative domains. |
| `commutative-finite-minimal-corners.md` | \(S\) is commutative with finitely many minimal primes; more generally the total quotient ring of \(S/\sqrt0\) is von Neumann regular. | The same ambient regular-plus-unit hypothesis implies that \(S\) is SR-clear. In particular every commutative Noetherian corner qualifies. Strong two-goodness also passes. |
| `stable-range-one-corners.md` | \(S\) is commutative of stable range one. | The same ambient hypothesis implies that \(S\) is SR-clear. Strong two-goodness also passes. This includes every commutative semilocal corner. |
| `semilocal-noncommutative-corners.md` | \(S\) is semilocal, with no commutativity assumption. More generally, an individual \(a\) has corner centralizer of stable range one. | Ambient SR-clearness, UR-clearness, and strong two-goodness each pass in the same sense. An ambient commuting ordinary-regular-plus-unit ring already gives UR-clearness of every semilocal corner. |
| `orthogonal-copy-corner-inheritance-agent77.md` | Commutative corner with an orthogonal equivalent copy, or central element of such an arbitrary corner. | SR/UR inheritance for commutative corners; central-element SR and commuting-two-unit inheritance otherwise, by Jordan-block compression. Corrected proof blob `2a9aa66e270cf02270977a45a54ffc6c8defe72a`; independent review pending. |
| `central-lift-and-spectral-corners-agent77.md` | Commutative full corner, or commutative corner with nil shifted trace-annihilator; central elements of full arbitrary corners. | SR/UR for commutative corners; central-element SR and two-unit inheritance otherwise; central-field cardinality and algebraicity corollaries. Author-level. |
| `elementwise-corner-counterexample.md` | A particular central supported element in an explicitly specified fiber-product ring. | It is a sum of two commuting ambient units, but is not even ordinarily clear in its commutative corner. The ambient ring is **not** strongly clear; this does not answer the ring-level question negatively. |

No finiteness assumption on the ambient ring is needed for these corner theorems. In particular, the finite-minimal-prime and semilocal hypotheses belong to the corner, not to the ambient ring.

## Why the hypotheses help

Compression of an arbitrary ambient unit need not be a unit of a corner. Commutation with the supported element \(a\) does, however, annihilate the off-diagonal Peirce blocks. The proofs use three different ways to overcome the resulting obstruction.

1. **Cancellation.** If \(a\) is a one-sided nonzerodivisor, the cross terms vanish. Compression becomes a homomorphism on the centralizer of \(a\), and a Schur argument handles the unit-regular inner inverse. Rickart support idempotents reduce arbitrary elements to this case.
2. **Adding an orthogonal element.** In a reduced commutative corner with the stated total-quotient property, choose \(b\) with \(ab=0\) so that \(a+b\) is a nonzerodivisor. Compression applies to \(a+b\), and an explicit orthogonal-sum identity recovers clearness of \(a\). The nilradical case passes through an ambient quotient and lifts the commutative decomposition.
3. **Changing the decomposition while fixing the element.** Stable range one supplies an elementary modification making the compressed unit invertible. Schur elimination fixes \(a\) and exposes a regular diagonal block. In a noncommutative semilocal corner, the modification is chosen inside \(C_S(a)\); this centralizer is semilocal by the classical Camps–Dicks theorem. Stable range one in \(S\) then upgrades the exposed regular block to a unit-regular one. For an SR decomposition, its regular support contains \(1-e\); splitting at that support reduces the SR conclusion to two-unit compression on a smaller corner.

The counterexample explains why a theorem about a single supported element cannot simply omit all corner hypotheses. Its two unit summands exist in the ambient ring, but their compressed blocks have the arithmetic obstruction described in the manuscript.

## What remains

The packet does not prove or disprove inheritance by arbitrary corners. In particular it leaves open both senses of inheritance for unrestricted nonsemilocal noncommutative corners. Even the commutative results retain explicit sufficient hypotheses; no assertion that every commutative corner qualifies is made.

A counterexample to ring-level inheritance must use an ambient ring in which **every** element has the relevant decomposition. The displayed elementwise counterexample does not meet that requirement. The cancellation theorem also shows that any offending supported element must be both a left and a right zerodivisor in its corner.

## Priority and verification boundary

The companion `source-and-priority-addendum.md` identifies the classical inputs and the exact proposed applications. These are mathematical proofs and explicitly bounded computational checks where stated elsewhere in the packet. They are not Lean formalizations, and writing or internal reconstruction of a proof is not represented as a separate persistent external review. No completed-original count is assigned to the unrestricted corner question.

Source: O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, Section 6, Question 1. https://arxiv.org/html/2612.05413v1

## Binary-residue refinement

The [binary-corner obstruction](binary-pierce-corner-obstruction.md), exact `d490d4e93c7784589bcd9a1505985d2f701c04be`, proves that an idempotent-free corner of a UR-strongly-clear ring with an F2 quotient is necessarily local and strongly clean; the ambient SR case follows as well. In every commutative corner, each binary maximal ideal is alone in its Pierce fiber. If every Pierce stalk has a binary quotient, the entire corner is strongly clean. The proof localizes the regular summand's kernel inside eR, turns a supported nonunit into two commuting ambient units, and uses a binary compression obstruction. The remaining connected commutative case has no F2 quotient; unrestricted Q1 remains open.

Its kernel-splitting argument applies without commutativity when the corner has no nontrivial idempotents. The Pierce-fiber and finite-patching consequences require a commutative corner. This is a seventh separately frozen manuscript. All seven Agent73 manuscripts have one independent mathematical ACCEPT, recorded with exact blob hashes in [review-a-agent77-corners-and-sparse.md](review-a-agent77-corners-and-sparse.md); second reviews pending. Agent77's two corner manuscripts are separate author-level results, and no original count is added.

## Central lifts and shifted spectra

[New proof](central-lift-and-spectral-corners-agent77.md): decompose c+(1−e) for a central ambient lift c of the corner element. All commuting summands are block diagonal, proving commutative full-corner inheritance without an orthogonal equivalent copy. Shifted annihilator/trace-ideal compression and the nilradical quotient handle infinite central fields with sufficiently few minimal primes or algebraic reduced corner. This is not a general noncommutative UR compression theorem. The unrestricted Q1 remains open.

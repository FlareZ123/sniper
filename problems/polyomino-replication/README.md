# Self-replicating polyomino classification (MO 427281)

**Status:** open unrestricted; author-side exact partial classification of all one-notch shapes and finite area≤13. Original verified count unchanged.

## Problem

[Veronica Phan, “Polyomino that can tile itself”](https://mathoverflow.net/questions/427281/polyomino-that-can-tile-itself) (2022) asks which polyominoes P tile every integer dilation nP by n² congruent copies of P. This dossier uses edge-connected unions of closed unit squares and allows reflections. We isolate the factor-two necessary condition, also known as rep-four. If the intended convention excludes reflections, the necessity results still apply, but sufficiency would need a separate rotation-only check. The original source includes images; this dossier does not claim their figure identities were independently recovered.

Classical examples are rectangles, L regions of three congruent rectangles, L-tetrominoes and P-pentominoes (including integer similarity dilates). Earlier rep-tile literature and the MO discussion are linked in the proof. Classification outside these families is not established.

## Results

- [One-notch iff theorem and exact census](im-results/one-notch-rep4-agent2.md): for arbitrary positive real a,b,c,d, the L formed by a (a+c)×(b+d) rectangle minus a c×d corner is rep-four iff a=c,b=d or one coordinate is twice the other three equal coordinates. The proof uses a signed-corner identity and exhaustive rational matching; all 2160 anchor/orientation configurations passed exact standard-library Python search. Includes explicit four-copy witnesses.
- Grid reduction: a Euclidean tiling of polyominoes can be transformed into an integer-grid tiling by alignment and flooring translations while preserving selected integer-offset separation constraints.
- Exact enumeration of all 325737 free polyominoes through area 13 gives 27 rep-four shapes, all in the classical families. [Census code](sims/reptile_census.cpp), [exact hit list](im-results/rep2-hits-agent2.txt), [symbolic verifier](sims/corner_match.py).

No unrestricted classification, independent review, formal kernel certification or verified novelty claim is made. The factor-two theorem is a complete restricted classification, not the all-factor original. The next mathematically meaningful target is extending corner matching to all eight-corner orthogonal regions; a more global structural theorem would be needed for arbitrary complexity.

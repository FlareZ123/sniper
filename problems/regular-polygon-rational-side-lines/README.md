# Rational contacts on regular polygon supporting lines

**Status: Candidate solution (original extended-line question); independent reviews and external priority clearance pending.**

## Original problem and scope

[MO 459110](https://mathoverflow.net/questions/459110), Matthew Bolan's January 18, 2024 follow-up to his answer, asks which regular n-gons admit rational points on all supporting side lines, without requiring the points to lie on the closed side segments. The discussion had the planar closed-side classification, pentagon and hexagon examples on lines, and several individual exclusions. The problem concerns Euclidean R^2 with its usual rational coordinates.

## Current proof

[Author manuscript, revision 1](im-results/supporting-lines-v1.md) (Git blob 3582864aca0f12f62284da06ee2dc2ccb7e7a2d2) proves that exactly n=3,4,5,6,8,12 work. It uses Galois conjugates of the rational contact equations, isolates coefficients in a three-row Laurent determinant for all odd n>=7 and for n=10,24, uses a half-turn obstruction for n=16, then reduces by divisors. Explicit constructions establish every remaining case; distinct Gaussian-integer contacts are also supplied for the pentagon.

Section 6 proves the companion closed-side classification in every ambient dimension: exactly 3,4,6,8,12 overall (3,4,8 in the ordinary rational coordinate plane), with the precise rational-plane metric square-class criteria. The previous planar closed-side theorem is prior work, not an additional original count.

The [Lean residue certificate](sims/ResidueCertificate.lean) checks the finite exponent patterns with no axioms. The full algebraic and geometric argument is a written proof, not a fully formalized theorem.

## Remaining checks

Two independent nonauthor reviews of the exact manuscript and a source/literature decision. The source and comments were inspected and a scoped search found no earlier uniform solution; the search is not definitive. No internally verified count claimed. A possible extension is the full supporting-line classification in arbitrary rational ambient dimension.

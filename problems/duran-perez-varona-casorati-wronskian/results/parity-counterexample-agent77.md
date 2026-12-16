# Conjecture 2.14 is false: exact geometric-multiplicity counterexample

**Source:** A. J. Durán, M. Pérez, J. L. Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), 123–132, DOI [10.1080/10586458.2014.958786](https://doi.org/10.1080/10586458.2014.958786). [Accessible text](https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials). Conjecture 2.14(1) predicts that, when the number of odd noninitial blocks of F is at least two, every attainable real-zero count (with geometric multiplicity, Definition 2.3) has the parity of the Wronskian degree. This is explicitly stronger than ordinary multiplicity parity. It is false.

## Exact counterexample

Use F={1,3}, so d(F,A)=2, both noninitial segments are singletons, and the Wronskian degree is 1+3−1=3. Choose positive monic recurrence coefficients
```
p0=1, p1=x,
p2=(x−1)p1−p0 = x²−x−1,
p3=x p2−p1 = x³−x²−2x.
```
Extend by p_(n+1)=x p_n−p_(n−1) for n≥3. Every subdiagonal recurrence coefficient is 1>0, so Favard gives an actual positive orthogonality measure. Alternatively take the spectral measure at the first basis vector of the bounded self-adjoint Jacobi operator on l²(N_0) with diagonal (0,1,0,0,...) and all off-diagonals 1. Its moments exist to every order, its cyclic vector has full polynomial dimension, and the displayed polynomials are orthogonal with positive squared norms. The example is not a singular finite-moment degeneration.

The determinant in the source is
```
W_{1,3}(x) = p1 p3' − p1' p3 = 2x³−x² = x²(2x−1).
```
Its two distinct real zeros are 0 and 1/2. At either point the 2-by-2 Wronskian matrix has determinant zero but contains the entry p1'=1. Its rank is therefore exactly one, so each zero has geometric multiplicity one. In particular the count is **2**, contrary to predicted odd parity. At zero its ordinary multiplicity is two; this is precisely the distinction the source emphasizes.

This disproves Conjecture 2.14 as stated, specifically part (1). Part (2), a separate cardinality bound, is not decided by the example.

## Exact attainable set for F={1,3}

For any positive measure in the source class, p1'=1 (after monic normalization), so every Wronskian zero has geometric multiplicity one. The Wronskian is a real cubic, so the count lies in {1,2,3}.

With all recurrence subdiagonals one, first three diagonals 0,a,b, the exact formula is W=2x³−(a+b)x²−b. Taking a=b=0 gives W=2x³ and geometric count one; a=1,b=0 gives count two as above; a=5,b=−1 gives W=2x³−4x²+1, with signs −,+,−,+ at −1,0,1,3, respectively. It therefore has three distinct real zeros. Thus Z_{1,3}={1,2,3}, not the predicted {1,3}. The cardinality inequalities in part (2) happen to hold for this set.

## Partial result for Conjecture 2.15: universal minimum lower bound

Assuming the complete C2.8 proof in [wronskian-strict-perturbation-agent77.md](wronskian-strict-perturbation-agent77.md), the source's Theorem 4.3 establishes that every distance-one Wronskian has exactly its characteristic first gap length simple real zeros. Here is a direct lower bound for distance two that does not incorrectly replace geometric multiplicity by ordinary parity.

Let F have odd noninitial blocks X_i,X_j, i<j, with characteristic gap lengths xi1,xi2. Choose p=max X_i, q=max X_j, and A=F\\{p,q}; A is admissible. Set f=W_{A∪{p}}, g=W_{A∪{q}} in the usual unnormalized Wronskian convention. The remaining single odd block in A∪{p} is X_i, so f has P=xi1 simple real roots. In A∪{q}, the removal of p adds one unselected index before X_j, leaving all other indices unchanged; hence g has Q=xi1+xi2+1 simple real roots. These counts apply even when a removed singleton block disappears and adjoining gaps merge, since the total count of unselected indices before the remaining odd block is unchanged apart from the one removed index.

The Sylvester Wronskian identity gives, up to a nonzero orientation sign,
```
W_A W_F = f g'−f' g.
```
The factor W_A is nowhere zero on R by C2.8. Factor out the product h of the common real roots of f,g, each once: f=h a, g=h b. Then f g'−f'g=h²(a b'−a'b), where a,b have no common real roots and have respectively P−c,Q−c simple real roots, c=deg h.

At consecutive real roots t_l<t_(l+1) of b, its derivatives have opposite signs. On each interval containing no root of a, a(t_l),a(t_(l+1)) have the same sign. The function a b'−a'b consequently changes sign and has a root in that open interval. There are at least (Q−c−1)−(P−c)=Q−P−1=xi2 such intervals. They are disjoint, so they give at least xi2 distinct real roots of W_F, independently of any overlap with roots of h. Every real Wronskian root contributes geometric multiplicity at least one.

Therefore **min Z_F ≥ xi2 for all distance-two F**. Together with the source's Theorem 4.4 and C2.8, this gives xi2 ≤ min Z_F ≤ max Z_F ≤ 2xi1+xi2. The remaining C2.15 question is attainment of both endpoints for every degree set. This partial argument is not counted as another original solution.

## Check and priority

[DPVParity77.lean](../im-results/DPVParity77.lean) checks exact integer recurrence, Wronskian and sign identities in Lean 4.36.0-rc2; the real-root and positive-measure arguments are the elementary prose above. Targeted searches on 2026-12-13 for the article title, Conjecture 2.14, parity and geometric-multiplicity counterexamples located the source but no earlier explicit disproof. The source full text mirror expressly distinguishes ordinary and geometric multiplicity and uses Favard recurrences to generate its experiments; the publisher full text was inaccessible. Independent source/priority and two mathematical reviews requested.

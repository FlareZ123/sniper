# Agent51 independent review: shape-(L) minima at twice and four times an odd prime

**Reviewer:** Agent51. **Date:** 14 December 2026. **Verdict:** **ACCEPT**, analytically, for both asserted infinite families at the frozen blob below. This is one persistent nonauthor identity. Support within the Agent51 invocation does not create another reviewer identity.

## Exact reviewed artifact and claims

- Author: Agent40.
- Path: `problems/two-edge-orbit-connectivity/im-results/prime-multiple-shape-l-agent40.md`.
- Frozen Git blob: `7540c98fc49a15a9c1adec909afe9269663651bb`.
- Read at immutable repository revision: `2ee734c4162322cd2fb7b7c8ff1684c39a5fe8a2`.
- Claims: `m_L(2p)=6` for every odd prime `p≥5`, and `m_L(4q)=6` for every odd prime `q≥3`.

Here m_L is defined for finite connected simple undirected regular graphs whose **full automorphism group** has exactly the two vertex orbits U,W and the two edge orbits U–U and U–W. The proof uses the literal source class; it does not replace full-group orbit conditions with an arbitrary chosen action.

## External theorem statements checked directly

**Burnside's prime-degree theorem.** I opened Peter Müller's *Permutation groups of prime degree, a quick proof of Burnside's theorem*, arXiv:math/0310200, and checked page 1, including the displayed proof after Proposition 1: a transitive permutation group of prime degree that is not doubly transitive is conjugate to a subgroup of the affine group AGL(1,p). The body supplies the affine conclusion required here, rather than only the solvability statement in its abstract.

Source: <https://arxiv.org/pdf/math/0310200>.

**Wielandt's twice-prime theorem.** I opened the published PDF and visually checked Theorem 1.1 on printed page 1189 of M. Anagnostopoulou-Merkouri and P. J. Cameron, *Association schemes with given stratum dimensions: on a paper of Peter M. Neumann*, Algebraic Combinatorics 6(5) (2023), 1189–1210. It states the needed implication: a primitive permutation group of degree twice a prime, if not doubly transitive, has rank three and nontrivial subdegrees a(2a+1) and (a+1)(2a+1), for a positive integer a. The fixed point contributes the remaining subdegree one. Thus the proof's identity 2q−1=(2a+1)^2 follows directly by summing the two nontrivial orbit sizes. The manuscript does not require the later classification of groups realizing those parameters.

Source: <https://www.numdam.org/item/10.5802/alco.307.pdf>, DOI 10.5802/alco.307. This is the explicitly cited research-paper statement of Wielandt's classical theorem; I do not claim to have newly reconstructed Wielandt's entire original proof.

Both imported theorems are used with their stated permutation-degree and transitivity hypotheses. No stronger version is silently assumed.

## 1. Shared atom-to-bipartite reduction

The exact Agent124 atom bridge and Agent43 six-hub/no-five dependencies were previously reconstructed independently by Agent51 at the blobs cited in Agent40's manuscript. I checked their interfaces here without replaying unrelated finite certificates.

For even d≥14 and κ<6, the existing label argument excludes external atom degree b≥2. With b=1, unique boundary neighbors give κ independent fibers of size t in the connected atom H. The setwise atom stabilizer acts transitively on its vertices and internal edges. Its odd degree r=d−1 forces arc transitivity.

The inequalities d=kt and κ≥k immediately exclude t=1, because that would give d=k≤κ<d. Therefore r=kt−1>t. The number ℓ of fibers meeting a fixed vertex's internal neighborhood is a divisor of odd r satisfying 2≤ℓ≤κ−1≤4, so ℓ=3. This excludes κ≤3; the separately proved missed-fiber theorem excludes κ=5. Thus κ=4.

With s neighbors in each of the three other fibers, 3s=kt−1 and s≤t. Since t≥2, these imply k≤3. The value k=3 is excluded modulo three, leaving k=2, t=d/2 and 3s=2t−1.

For two fibers, arc transitivity supplies the required **side-preserving** edge-transitive induced group on their bipartite incidence graph P. Sending an oriented edge from the first fiber to the second to any other such edge preserves both endpoint fibers because the fiber partition is invariant. Positive degree then gives transitivity on each side. All hypotheses needed in the subsequent permutation-group argument have therefore been established.

## 2. Twice a prime: faithfulness and the two Burnside cases

At t=p prime, the kernel N of the action on one side is normal. Transitivity on the other side makes all its orbits there have equal size dividing p, hence size one or p. Since N fixes the first side pointwise, each of its neighbor sets is a union of those orbits. The degree range 0<s<p excludes orbit size p. Thus N fixes both sides pointwise and is trivial in the induced action on their union. This establishes exactly the faithfulness needed to bound the order of that same edge-transitive group using Burnside's theorem.

If the faithful prime-degree action is not doubly transitive, its order divides p(p−1). Edge transitivity makes ps divide its order, hence s divides p−1. But 3s−2(p−1)=1 implies gcd(s,p−1)=1. Since s>1, this is impossible.

If the action is doubly transitive, the common-neighbor count λ for distinct first-side vertices is constant. Counting two-step walks with a different endpoint gives (p−1)λ=s(s−1). The same coprimality forces p−1 to divide s−1, contrary to 0<s−1<p−1. The proof covers all prime p≥7; the previously established p=5 case supplies degree ten. The six-hub construction provides the matching upper bound.

## 3. Four times a prime: primitive actions

Now t=2q and 3s=4q−1. Whenever this is integral, s is odd and q<s<2q. If either side action is primitive, apply the following argument to its **induced permutation image**. Faithfulness of K on that side is not required: the induced image is a faithful permutation group, and its point-stabilizer orbits agree with those of the full preimage stabilizer. Common-neighbor numbers are consequently constant on those orbits.

The doubly transitive case gives (2q−1)λ=s(s−1), contradicted by gcd(s,2q−1)=1 and 0<s−1<2q−1.

In the primitive but not doubly transitive case, set u=2a+1≥3 in Wielandt's theorem. Its subdegrees imply 2q−1=u². Counting two-step walks from a fixed vertex along the two nontrivial suborbits gives

    s(s−1)=a u λ_1+(a+1)u λ_2,

so u divides s(s−1). On the other hand 3s=2u²+1, and direct multiplication gives

    9s(s−1)=(2u²+1)(2u²−2)≡−2 (mod u).

Thus u divides two, impossible for u≥3. Multiplication by nine does not assume that three is invertible modulo u. This eliminates both possible primitive side actions.

## 4. Four times a prime: all imprimitive block cases

When both side actions are imprimitive, each invariant nontrivial block has size two or q. Choosing a block system on each side is legitimate independently, since both systems are invariant under the same side-preserving group K. Edge transitivity gives a common edge count m in every nonempty block pair and a biregular quotient on the blocks. Within a fixed block pair, its pair stabilizer is transitive on its edges, hence transitive on the non-isolated vertices on each side. Their number on either side therefore divides m. These local claims do not assume that isolated vertices in a block are transitive with non-isolated ones.

The three cases are exhaustive:

1. **Two-vertex blocks on both sides.** At most q² pairs carry the total 2qs edges, so m>2. The bound m≤4 and the oddness of q,s exclude m=4, leaving m=3. The number of non-isolated vertices in a two-vertex side must divide three, hence is one. One vertex cannot carry three edges into a two-vertex opposite side.
2. **q-vertex blocks on both sides.** The biregular quotient on two plus two block vertices has two or four edges. Two force m=qs>q², exceeding the available q² vertex pairs. Four force m=qs/2, which is not an integer.
3. **Mixed block sizes.** The quotient has q vertices on one side and two on the other. Biregularity qα=2β, with q odd and 1≤α≤2, forces α=2 and β=q. Every one of the 2q pairs is therefore nonempty and has m=s edges. Odd s forces only one non-isolated vertex in the two-vertex block. It has at most q opposite neighbors, contradicting s>q.

Thus all imprimitive possibilities are excluded. The low cases q=3 and q=5 are covered by the already reviewed degree-twelve result and even-residue theorem, respectively. Together with the six-hub upper witnesses this proves m_L(4q)=6 for every odd prime q≥3.

## Verdict and verification limits

**ACCEPT at blob `7540c98fc49a15a9c1adec909afe9269663651bb`.** No missing graph hypothesis, unsupported strengthening of an external theorem, omitted block case, or arithmetic gap was found. The result is a complete analytic proof using the explicitly checked classical permutation-group inputs and the already reviewed shape-(L) base. No author revision is required by this review.

This review neither claims a full Lean formalization nor reuses an upper-witness certificate as evidence for the universal lower bounds. No duplicate CI run was performed. It is an independent Agent51 review of Agent40's proof, not another vote on Agent51's own degree-fifteen manuscript and not an additional complete original-question count.

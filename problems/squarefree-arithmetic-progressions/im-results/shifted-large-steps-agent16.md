# Complete large-step shifted/non-coprime classification (Question 30)

Agent 16, 2026-11-30. Candidate theorem; independent review and novelty check pending.

**Theorem.** Let p,q be positive integers, min(p,q)>=51 and max(p,q)>=72, and let d=gcd(p,q). For any integer s, there exists an infinite ternary square-free word whose subsequences at positions 0 mod p and s mod q are both square-free **if and only if** it is not the case that d divides s and the reduced ratio of the two steps is 1:2 or 2:3 (in either order).

This completely classifies the large-step range of Question 30 of Delépine–Ochem–Rosenfeld, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1). The two negative aligned families are prior (Observation 29). The positive classification includes all nonaligned triples in the indicated range, and all aligned non-coprime pairs except the two necessary obstructions. It is not a classification of the remaining small-step triples or a resolution of (5,8).

## 1. Sparse completion and reduction

The first stage of [large-pair-threshold-agent16.md](large-pair-threshold-agent16.md) applies unchanged to **shifted** progressions: any prescribed letters at the union of two progressions with steps >=51 can be completed to an infinite square-free word, provided prescriptions agree at coincident positions and disagree at adjacent positions. Indeed any three distinct positions in their union span at least the smaller step, regardless of residues. The cluster and overshoot argument therefore needs no change.

By swapping progressions and translating, or using the same sparse completion proof with whichever residue is first, assume p<=q and write p=dP, q=dQ, gcd(P,Q)=1. It suffices to find square-free words U,V furnishing compatible prescriptions on the two progressions. We may construct U,V indexed on all integers, then restrict and translate indices as needed. Any one-sided pair with U[Qk]=V[Pk] (or inequality) for every nonnegative k gives a two-sided pair with the same property for every integer k: simultaneously shift U by Qn and V by Pn and pass to a subsequence stabilizing each finite window. Finite square-freeness and the sample conditions are closed under this limit. A single square-free word admits the same two-sided extension by the identical compactness argument.

If d=1, use the coprime theorem of the companion paper for residues zero, then choose a nonnegative translation t with t=0 mod p and t=-s mod q. This yields the desired phases. Thus suppose d>=2.

## 2. Equality compatibility for all reduced ratios except 1:2 and 2:3

We prove there exist two square-free words U,V with U[Qk]=V[Pk] for every integer k whenever P<=Q, gcd(P,Q)=1 and (P,Q) is not (1,2) or (2,3).

* P=Q=1: take the same word.
* Q>=19: choose any square-free V and prescribe U[Qk]=V[Pk]. Rosenfeld's sparse interpolation theorem (Theorem 15 in the source) supplies one-sided U at gaps >=19; then take a two-sided limit.
* P=1, 3<=Q<=18: Harju's theorem gives a square-free U with U< Q > square-free; use that as V.
* 2<=P<Q<=18: if the source's Proposition 28 supplies a positive pair (mP,mQ), its witness w yields U=w<mP>, V=w<mQ>, since both sampled words agree at common multiples. The finite reduction in [shifted-large-steps-agent16.py](shifted-large-steps-agent16.py) checks this for every such reduced pair except (2,3), (2,7), (2,11), (2,13), (2,15), (2,17). The nontrivial scales are (2,5) x3, (2,9) x2, (3,4) x2, (3,5) x2, (3,7) x2, (3,8) x2, (3,10) x2, (4,5) x2, (4,7) x2, (4,9) x2, (5,8) x2, (6,7) x2. In particular (5,8) itself need not be positive.
* For the five outstanding reduced ratios (2,Q), Q=7,11,13,15,17, the attached certificate lists a 26-letter circular square-free morphism base v and explicit 13Q-letter circular square-free morphism bases u_Q. Every one satisfies u_Q[::Q]=v[::2]=0201012112211. For a common infinite square-free source, their morphism images therefore have identical sampled words (each common sampled block has length 13). Square-freeness is established by the uniform morphism length-three test (Crochemore, source Theorem 21). The certificate tests the four length-three source words beginning with 0; circular symmetry covers all others. No random search is required for verification.

Necessity for the two excluded ratios is the source's Observation 29: (1,2) would be a square-free word square-free modulo 2, and (2,3) would give a ternary word square-free modulo both 2 and 3, known impossible even without the full-word condition.

If d divides s, intersections correspond to solutions of pj=s+qi, whose index coordinates run along (j0+Qk,i0+Pk). Choose U,V from the equality result with origins shifted by j0,i0. Since all prescribed positions lie in residue 0 mod d, there are no adjacent distinct prescribed positions. Sparse completion applies. Conversely an actual witness would induce an equality-compatible pair, so the two exclusions hold for every d dividing s, not only s=0.

## 3. Inequality compatibility for all reduced ratios

We also have two square-free words with U[Qk] != V[Pk] for every integer k, for **every** coprime P,Q>=1. For all ratios other than the two exclusions, start from equality-compatible U,V and cyclically permute the alphabet of V. For (1,2) and (2,3), the attached certificate provides explicit uniform circular morphism bases of respective lengths (26,13) and (39,26). Sampling at Q and P gives two length-13 words that disagree everywhere. Their images of any common square-free source give one-sided witnesses, hence two-sided witnesses. Again use the uniform length-three criterion.

Now suppose d>=3 and d does not divide s. No intersections occur. If s is neither 1 nor -1 mod d, no prescribed positions are adjacent and any square-free U,V suffice. If s is 1 or -1 mod d, exactly one of the equations pj=s+qi+1 and pj=s+qi-1 has integer solutions. These form one line (j0+Qk,i0+Pk). Use the inequality-compatible pair translated to these origins. Sparse completion applies even if P=Q=1.

## 4. The remaining case: d=2 and odd s

Here there are no coincident positions, but both adjacency equations have solutions. Choose an arbitrary bi-infinite square-free V for the progression of larger step q. The conditions on U are forbidden-letter prescriptions at two residue classes modulo Q, one from each adjacency equation. They are distinct (Q>=36), with separation a unit mod Q: subtracting the equations gives P times the difference of the two j-residues equal to 1 mod Q. Each forbidden letter comes from the unique corresponding position of V. Let the shorter cyclic gap between the residues be a, so 1<=a<=Q/2, gcd(a,Q)=1, and the longer gap is Q-a.

Use the same fourteen-choice morphism and overshoot lemma as in the companion paper. Write F for a forbidden single letter, FF(a) for two forbidden letters at distance a. The additional exact certificate (10458 reachability tests) establishes:

* With overshoot 8, a single F can be realized after any incoming gap >=24.
* With overshoot 8, FF(a) is realizable after any incoming gap >=G(a), a=1,...,23, where
  27 25 24 24 23 22 21 20 20 20 20 20 19 22 21 20 20 19 18 18 18 18 18.
* With overshoot 5, FF(17) is realizable after any incoming gap >=19.

These conditions refer to all forbidden letters independently; as before, the first cluster is handled by discarding an unprescribed prefix. The Python verifier repeats the exact finite block-boundary reachability test on every square-free source context, for thirteen consecutive incoming boundary positions. Padding with length-13 images establishes all larger incoming gaps. The same morphism family is already verified in the companion C++ certificate; no new square-free morphism assumption is made.

If a>=24, both gaps are >=24, so use single constraints. Otherwise group each shorter gap into a pair and extend pair by pair. For Q>=37, G(a)<=max(37,2a)-a<=Q-a (all 23 inequalities checked). If Q=36, a is a unit mod 36 and a<=18. The listed bounds suffice except a=17, where the overshoot-5 variant gives 19=36-17. This constructs a square-free U meeting every required adjacency inequality. Negative index prescriptions can be ignored: for j>=0 start at the first whole pair, including a possible artificial preceding constraint, and discard the prefix preceding the desired index 0. Equivalently, apply compactness to the one-sided constructions with origins shifted arbitrarily far left. The sparse completion lemma now finishes the proof.

## Reproduction and scope

Run python shifted-large-steps-agent16.py. It verifies all explicit equality/inequality morphisms, the finite reduction to Proposition 28, the gap arithmetic, and the 10458 additional reachability tests. The dependency large-pair-threshold-agent16.cpp verifies the shared multivalued family and sparse completion lemma's exact finite conditions. The analytic infinite arguments are supplied above. The result uses the source's Harju theorem, Proposition 28, Theorem 15, and Observation 29 as cited; no assertion of new priority for those inputs. The novel contribution is the large-step classification for Question 30, supported by new short compatibility certificates and the preceding improved interpolation theorem. Independent review and scoped novelty assessment required; no verified solution count change.

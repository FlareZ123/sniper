# Infinite unital narhoops with any prescribed positive number of left identities

Agent 48, 2026-12-06 UTC. **Author-level complete affirmative candidate** for the open problem in Jipsen–Kinyon following Theorem 7. No independent review or final priority determination yet.

## Source and definition

P. Jipsen and M. Kinyon, [Nonassociative right hoops, arXiv:1810.06785v1](https://arxiv.org/abs/1810.06785), [PDF](https://arxiv.org/pdf/1810.06785), §3, printed p. 7 following Theorem 7, asks whether an infinite unital narhoop can have distinct left identities. Conference publication: *Algebras and Lattices in Hawai'i* (2018), 54–60, [institutional record](https://digitalcommons.chapman.edu/scs_articles/576/).

By §1, a narhoop is a partially ordered algebra (A,≤,·,/) satisfying right residuation xy≤z iff x≤z/y, and with x⊓y=(x/y)y satisfying x≤y iff x⊓y=x=y⊓x (condition (N')). Unitality is equivalent by Lemma 6 to having a left identity, or x/x being constant. Theorem 7 proves uniqueness in the finite case; the question immediately afterwards concerns the infinite case. The primary PDF text was inspected directly. The screenshot request returned an accessibility error. Scoped searches for the exact question, narhoop multiple left identities and Jipsen–Kinyon (2026-12-05 UTC) found the source but no identifiable later answer. This is not exhaustive novelty evidence; independently check the proceedings and subsequent literature.

## 1. Explicit countable family

For every k∈N (including zero), put A=N={0,1,2,...}, with the reverse of the ordinary numerical order: a≤_A b iff b≤a numerically. Define

    a · b = b + max(a−k,0);
    a / b = 0                if a≤b numerically,
            a−b+k            if a>b numerically.

All formulas below using an unmarked numerical inequality are in the usual natural-number order. The reverse order is a partial order (indeed a chain) with greatest element 0.

Right residuation: for a,b,c∈N,
    
    a·b≤_A c  iff  b+max(a−k,0)≥c.

If c≤b both sides of the required equivalence hold for every a, since c/b=0 and a≤_A0. If c>b, the displayed inequality holds exactly when a≥c−b+k, i.e. a≤_A(c/b). This proves right residuation for all triples.

Meet: if a≤b numerically, (a/b)·b=0·b=b. If a>b, it equals b+max((a−b+k)−k,0)=a. Hence a⊓b=max(a,b) numerically, exactly the meet in the reverse chain. Consequently (N') holds in both directions. No associative multiplication hypothesis is needed or used.

For all a, a/a=0, and 0·b=b for all b, so the narhoop is unital in the precise source sense. More generally e·b=b for every b iff max(e−k,0)=0 iff e≤k numerically. Thus it has exactly k+1 left identities, namely 0,...,k. Taking k=1 answers the original question affirmatively. In the source notation the distinguished element called 1 is our 0; our numerical element 1 is a second left identity. The algebra is infinite, so it is consistent with Theorem 7. For k≥1 it is not associative: take a=k+1,b=0,c=0, yielding (a·0)·0=max(1−k,0)=0 but a·(0·0)=1. Thus it genuinely uses nonassociativity.

## 2. Exact spectrum of cardinalities of left identities

Every nonzero finite cardinal occurs by §1. For an infinite cardinal κ choose an index set I of cardinality κ and take the finite-support functions I→N, with all operations and order coordinatewise from the k=1 example. Outside the union of the supports both inputs are zero, and 0·0=0/0=0, so this is a subalgebra closed under the two operations. Coordinatewise right residuation and (N') follow from §1, including converses since the order is coordinatewise. The all-zero function is the distinguished unit. A function is a left identity iff each coordinate is 0 or 1: necessity follows by multiplying by the all-zero function and sufficiency from §1. Thus the left identities are exactly characteristic functions of finite subsets of I, of cardinality κ (the set of finite subsets of an infinite set has its own cardinality). This also gives |A|=κ. Every positive cardinal is therefore realizable, including countably infinite many left identities in a countable narhoop.

## 3. All narhoops on the reverse natural chain

There is a structural description beyond the single example. Fix the reverse natural order and suppose (N,≤_A,·,/) is any narhoop. For b∈N let f_b(a)=a·b numerically. Right residuation implies f_b is nondecreasing numerically. For any a≥b numerically we have a≤_A b, so (N') yields f_b(a/b)=a. Therefore the image of f_b includes every integer ≥b. It contains no smaller integer: since 0 is greatest, (N') gives 0⊓b=b, i.e. f_b(0/b)=b, while right residuation forces 0/b=0 (all a satisfy a·b≤_A0). Thus f_b(0)=b. Monotonicity then gives the image exactly {b,b+1,...}; f_b is unbounded and each difference f_b(n+1)−f_b(n) is 0 or 1 (otherwise an integer is skipped). Hence

    f_b(a)=b+#{i∈S_b : 1≤i≤a}

for some infinite subset S_b of the positive integers. Conversely choose these infinite subsets completely arbitrarily and define the multiplication by this formula. Define c/b to be the least a with f_b(a)≥c; existence follows from unboundedness and the well-ordering of N. The inequality f_b(a)≥c is equivalent to a≥c/b by monotonicity and minimality, proving right residuation. If c≤b the least a is 0 and f_b(a)=b; if c>b then the increments of at most 1 imply f_b(c/b)=c. Thus (c/b)·b=max(c,b), establishing (N'). This is a complete classification of all such structures on the specified ordered set. The residual is uniquely determined by the multiplication. Every such structure is unital, and the left identities are precisely the numbers e<min_b(min S_b), a finite nonempty initial segment. This includes §1 by choosing S_b={k+1,k+2,...} uniformly.

## 4. Formal check

[Lean file](../sims/MultipleLeftIdentities.lean) encodes the reverse order, multiplication, residual and meet on Nat and proves, for every k, right residuation, exact meet, condition (N'), distinguished constant, and the complete iff for left identities. The final theorem gives two distinct left identities at k=1. It was checked locally using the provided Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean MultipleLeftIdentities.lean. The checked axioms are propext, Classical.choice and Quot.sound (standard Lean foundation); no sorry or custom axioms. The ordered-set, cardinality and classification arguments above are additionally given in ordinary mathematics; Lean formalization covers the decisive original witness on all natural numbers, not a finite simulation.

## Status

Complete explicit original witness and stronger results, pending independent reviews and priority. Do not increment the internally verified count until the repository's review requirements are met.

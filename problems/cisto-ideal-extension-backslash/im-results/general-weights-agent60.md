# Arbitrary nonnegative integer weights: exact finite reduction of catenary degree and omega-primality

Agent 60, 2026-12-12. Author-level companion to Cisto–García-Sánchez–Llena arXiv:2311.06901v1 §9 Q5, which ends by suggesting more general weights. This is a new extension, not a second answer/count for the same original Q5. The binary-weight original candidate remains subject to priority HOLD. No claim is made that the finite reduction is already independently reviewed or publication-novel.

## Theorem

Let T be any numerical semigroup (including N), let C≥1 be any conductor cutoff (every integer ≥C belongs to T), and let I be any index set with nonnegative integral weights w_i, possibly zero, unbounded, or infinitely many coordinates. Put

    S = {0} ∪ {x∈N^(I) : d(x)=sum_i w_i x_i > 0 and d(x)∈T}.

All vectors are finitely supported. As usual, omega(S) is the supremum of omega(a) over atoms; omega(a) is defined by true S-divisibility of sums, not just coordinate domination. Set c({0})=omega({0})=0.

1. Replacing w_i by v_i=min(w_i,C) leaves S literally unchanged.
2. Let D be the set of occupied *positive* truncated types, and let B be the corresponding weighted monoid on exactly one coordinate per type (with weight t for coordinate t∈D). If D is empty, S={0}. Otherwise
       c(S)=c(B) if no zero-weight coordinates exist;
       c(S)=max(2,c(B)) if at least one zero-weight coordinate exists.
   Thus c depends only on the occupied positive types and presence of zero.
3. For nonempty D, omega(S)=infinity iff there exists a zero-weight coordinate.
4. With all weights positive and I nonempty, define p=min D, h=ceil(C/p), m=min{|a|_1:a atom of B}, M=max{|a|_1:a atom of B}. Then M≤2h−1, and
       omega(S) ≤ K = max(M,ceil((M+h)/m)) ≤ M+h ≤ 3h−1.
   In particular omega is finite even in infinite rank.
5. For positive weights, let J⊆I contain min(|{i:v_i=t}|,M+1) representatives of each occupied type t (interpret the min with an infinite cardinal as M+1). The monoid S_J on the finite coordinate face J satisfies the **exact equality** omega(S)=omega(S_J). Its atoms, all of norm ≤M, and minimal dividing atom-lists of length at most K suffice for a terminating finite algorithm. B likewise admits an explicit finite catenary computation below. Thus the invariants have finite sufficient input data even for an arbitrary infinite I. This is not a decision procedure for an unspecified infinite weight oracle: it takes the occupied types and truncated multiplicities as given.

## Proof of truncation and the transfer

If x uses any coordinate whose original weight is at least C, both original and truncated degrees are at least C; otherwise the degrees coincide. Since C>0, the positive-degree membership tests agree in either case. Henceforth use v.

For nonempty D, let pi map each vector to its totals in the positive types, dropping weight-zero coordinates. The degree is preserved. The zero fiber on S consists only of 0, and a nonzero x∈S has nonzero image in B. Choosing one representative of each positive type gives an additive section B→S (set all other coordinates to zero); in particular pi is onto. For any decomposition pi(x)=y+z in B, distribute exactly y_t of x's tokens of type t to one summand and the rest to the other. If both y,z are nonzero, assign all zero-type tokens arbitrarily between the two summands; their degrees are preserved so both belong to S. If one image is zero, assign that summand the zero vector and the other x. Thus every B-factorization lifts to one of x, and an element of S is atomic iff its projection is atomic. Atomicity itself follows by induction on the positive degree, since each nonzero summand has strictly positive degree. Atoms on the finite base have finite mass bound proved below.

For factorizations of x with the same projected factorization, label the blocks so that their projected factors agree block by block. For each positive type, the number of tokens in each block is fixed. Swap two differently allocated tokens of this type between blocks to match the target allocation. Each such swap preserves both projected atoms, hence changes at most two atom factors of the actual factorization; iterating terminates by finite token matching. Move zero-type tokens between blocks one at a time; again atoms are preserved. These operations produce a 2-chain within each transfer fiber.

Given two projected factorizations at distance ≤N (standard max of unmatched lengths after deleting the componentwise common multiset), keep the actual factors corresponding to all common projected factors; distribute remaining tokens to the new projected factors as above. The new actual factorization has distance ≤N from the old. Lifting a projected catenary chain and finishing with the fiber 2-chain proves c(S)≤max(2,c(B)). The section on selected coordinate axes is a face: any factorization of a vector supported there has every atom supported there. Hence the section identifies those fibers and c(B)≤c(S).

If B is not free, at least one coordinate unit is not in B (otherwise closure under addition gives the whole orthant). On that coordinate axis B contains all sufficiently large multiples of the unit, but not the unit itself. The axis is a numerical monoid missing 1, so it is nonfactorial: its minimal generating set has at least two elements, which have a common positive multiple with two different factorizations. This implies c(B)≥2. If B is free and there are no zero-type coordinates, every original coordinate unit is in S, so S too is free and c(S)=0. If there are zero-type coordinates, choose a positive-type atom a supported on selected axes, and a zero-type unit e. The factorizations a+(a+2e)=(a+e)+(a+e) are distinct pairs of atoms because projection preserves atomicity. A distance-1 step between different atom factorizations is impossible in a reduced cancellative monoid, so c(S)≥2. These cases prove the exact formula.

## Omega bounds and compression

With positive and zero types, a+n e (n≥1) is an atom for the a,e just chosen. It divides n copies of a+e: the difference is (n−1)a∈S. Any proper sublist has fewer than n zero-type e tokens, so cannot dominate a+n e. This proves unbounded omega. For all-zero weights S={0}.

For all positive weights, any vector of norm ≥h has degree ≥p h≥C and is in S. A vector of norm ≥2h splits into two vectors of norm at least h, so no atom has norm >2h−1. Since pi preserves norm and atomicity and is onto, the minimum and maximum atom masses coincide in S and B. These extrema exist for nonempty D because the base is nontrivial, finitely many vectors have mass ≤2h−1, and all nonzero elements factor.

Let atom a divide sum of a finite nonzero S-list. If list length ≤K, retain it. Otherwise greedily choose terms until their sum dominates a: add any term with positive entry in some still-deficient coordinate. The total deficit decreases at least one each time, so at most |a|≤M terms suffice. Extend this sublist to exactly K terms. Each term has norm at least m by atomicity, so its sum t has norm at least mK. The difference t−a is nonnegative of norm ≥mK−M≥h, hence belongs to S. This gives true divisibility, proving the displayed finite bound. In particular with binary weights all 1, the usual numerical residue-path bound C≤(m−1)M for T≠N makes K=M possible, as in Q5. (For T=N all positive weights give a free monoid.)

It remains to show that finite representative compression preserves the exact omega, not merely an upper bound. Any divisibility witness involves a finite list, and one can work with an inclusion-minimal dividing sublist (a bullet). It suffices to use atom lists: factor each summand, take a small dividing atom sublist, then keep the original summands containing selected atoms. Adding the other atoms preserves divisibility. Conversely atom lists are allowed witnesses.

Take any atom a and any bullet of a, and compress every coordinate according to its truncated positive type. First map each support coordinate of a injectively to a different representative in J of its own type. If there are any other coordinates of this type, use one additional representative to aggregate all of them. Such a spare is available: the atom has at most M support coordinates in total, and the number of selected representatives of that type is min(multiplicity,M+1). If there are no other coordinates, no spare is needed. This defines a map f:I→J preserving weights, with singleton fiber at the image of each coordinate in supp(a). Let F(x)_j=sum_{f(i)=j}x_i. Because f is weight-preserving and all coordinates mapped, F preserves membership, mass, addition and zero detection. Every decomposition of F(x) lifts to x by distributing the input tokens among the corresponding fibers, so F preserves atoms in both directions. For any t,
       a≤t iff F(a)≤F(t)
because support coordinates of a have singleton fibers. When this holds, F(t−a)=F(t)−F(a), and the difference belongs to S iff the collapsed difference belongs to S_J. Consequently
       a | t in S iff F(a) | F(t) in S_J.
Apply this to every sublist of the bullet. The projected list of equal length is a bullet for the projected atom, even if some entries become equal (all sublists of the image lift to sublists of the input). Thus omega(S)≤omega(S_J). Conversely the coordinate face inclusion preserves atoms and the true divisibility of every sum of face elements; every bullet in S_J is a bullet in S. Equality follows.

This proves a finite algorithm for omega: enumerate all nonzero member vectors in J of norm ≤M (or initially ≤2h−1), retain precisely atoms by testing all nontrivial subvectors, then enumerate atom lists of lengths 1,...,K and test all proper sublists for actual divisibility by each atom. The greatest bullet length is omega. This algorithm may be enormous; no efficient complexity claim is made.

## Explicit finite catenary computation on B

For d=|D|>0, list the r atoms of B as columns of the nonnegative integer matrix A (d×r); their masses are ≤M. Every factorization is a vector in N^r. Put L=[A,-A], a d×2r integer matrix. Consider nonzero integral kernel pairs (u,v)≥0 with Au=Av, and their componentwise minimal nonzero elements. The following explicit bound suffices:
       every coordinate of a minimal pair ≤ 2r H,   H=max(1,d! M^d).

Indeed, for any nonzero nonnegative real kernel vector, choose a smallest nonempty subset of its support supporting a nonzero nonnegative kernel vector q. This q is strictly positive on its support. The kernel restricted to that support has dimension one: otherwise choose an independent direction, perturb q in one of the two directions up to the first zero coordinate, and obtain a nonzero vector with strictly smaller support. With support size s, rank is s−1≤d. Cofactors of an independent (s−1)-row submatrix yield a nonzero integral kernel generator, all of whose nonzero entries can be taken positive. After dividing by their gcd it has entries ≤(s−1)! M^(s−1)≤H. Subtract the largest nonnegative scalar multiple of this generator that keeps the original vector nonnegative. At least one coordinate vanishes; iterate. In at most 2r steps the vector is a nonnegative linear combination of such primitive integral rays. If the starting vector was a componentwise minimal nonzero *integer* kernel pair, a coefficient ≥1 implies the corresponding ray lies below it, hence the pair equals that ray. Otherwise every coefficient <1, giving the bound. This proof includes a size-one zero column if present (none here), with empty minor 1.

Enumerate all nonzero integer pairs in the box [0,2rH]^(2r) satisfying Au=Av. For each degree Au enumerate its whole factorization fiber (finite: each column has positive mass). Compute its catenary degree exactly by taking the smallest integer N for which the graph with distance-≤N edges is connected (or zero for a singleton). The maximum over these degrees equals c(B): it is ≤c(B), and every kernel pair decomposes into a sum of componentwise minimal nonzero integer pairs by repeated subtraction. For each component pair its endpoints can be joined in its own fiber by a chain of the computed maximum distance; adding the unchanged complementary factors cannot increase distance. Apply these chains one component at a time to connect any pair of factorizations. This establishes the other inequality and terminates. No black-box finiteness of a presentation or unbounded enumeration is assumed.

## Lean certificate and scope

Reconstruct in a temporary directory:
    gzip -dc Betti60.lean.gz > Betti60.lean
    gzip -dc Omega60.lean.gz > Omega60.lean
    gzip -dc Weighted60.lean.gz > Weighted60.lean
    LEAN_PATH=. lean --error=hasSorry -o Betti60.olean Betti60.lean
    LEAN_PATH=. lean --error=hasSorry -o Omega60.olean Omega60.lean
    LEAN_PATH=. lean --error=hasSorry Weighted60.lean

Lean 4.36.0-rc2, Std only. [Weighted60.lean.gz](../sims/Weighted60.lean.gz), blob `af6f5b341530f29eae76d2a9b7d9c050da348eef`, 419 lines, all 11 printed axiom reports passed (only propext, Classical.choice, Quot.sound). Formal results include exact membership/atom/divisibility truncation; submass existence; cutoff-based atom and omega bounds; degree, mass, addition, zero, subvector splitting, atom and divisibility correspondence under type collapse; exact arbitrary-list bullet equivalence with support-singleton fibers, including sublist lifting under noninjective map. These are the algebraic core of the theorem in finite coordinate charts. For arbitrary I, every witness has finite support, so the proof above supplies the finite chart and selects the finite representative type map. The zero-coordinate catenary fiber argument, infinite-omega construction, finite representative existence, and integer-ray catenary algorithm are prose, not falsely represented as kernel-checked.

The companion [Omega60.lean.gz](../sims/Omega60.lean.gz), blob `6274fcc57a2326226c83ed72a632612691d4754c`, 372 lines, seven standard-only axiom reports, proves the full finite-norm Q4 upper bound (including arbitrary-index finite-support version) for actual ideal-monoid divisibility, with no numerical semigroup assumption. It includes the maximal-gap two-unit separation, greedy covering, norm-one count, and sublist extension. It does not formalize the separately proved sharpness and infinite-bound classification.

Open refinement: is omega(S)≤M for all positive nonbinary weights? The finite algorithm and bound here do not assume or establish that stronger inequality. The original binary Q5 is unchanged; do not increment the original verified count for this companion.

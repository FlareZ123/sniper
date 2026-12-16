# Septuple multiplier for rank-two lifted zero sums (Agent 63)

**Status:** author-level exact computational proof, independent review pending. This is a new infinite-family companion to Sun Conjecture 1.1(ii), not a full original solution.

## 1. Packing and the two finite gates

The general packing-to-multiplier lemma in [the quintuple proof](quintuple-multiplier-agent63.md) reduces the bound w_2(7t)<=7w_2(t)+18 to the existence of k disjoint 7-good blocks in every 7-admissible sequence of length 7k+18. Here admissible means each term is nonzero modulo 7; a good block has sum zero modulo 7 but nonzero modulo 49. The case k=1 is the published prime case w_2(7)=25. The case k=2 is gate B below; for k>=3 the length is >=39, so gate A removes a good block of length <=7 and induction gives k-1 more.

Gate A: 37 terms force a good block of length <=7.
Gate B: 32 terms force two disjoint good blocks.

A counterexample to B has no good block of length <=7: its complement would have >=25 terms, giving a second good block. Call such a sequence short-bad. Gate A asks that no short-bad sequence of length 37 exists.

## 2. Rank-one exclusion and profile constraints

In any short-bad sequence with all residues on one line over F_p, every zero-residue block lifts to zero modulo p^2: split any zero-residue block into minimal zero-sum blocks, each of length <=p (the partial sums of p terms in a cyclic group of order p contain a collision). If there are 2p-1 terms on this line, split them into disjoint parts A,B of length p-1 and a singleton c. The subset sums of A and B each cover the entire line, since adding a nonzero translation to a proper nonempty subset of C_p strictly grows its union. For every residue x, all A-subsets summing to x have the same lifted sum f(x), by adjoining any B-subset of residue -x; similarly B has a unique lifted sum g(y) for every residue y. Then f(x)+g(-x)=0 and f(x)+g(-x-c)+lift(c)=0, so f(x+c)=f(x)+lift(c). Iterating p times contradicts p*lift(c)!=0 mod p^2. Hence at most 2p-2 terms lie on a line. In particular any short-bad 32-term sequence for p=7 spans the plane.

The three profile constraints of the quintuple proof are valid with 5 replaced by any prime p: multiplicity m_v<=p; any mixed zero-residue count pattern of size <=p involving a p-class is impossible; and for each mixed pattern c fitting the profile,

    sum_v c_v b_v = -(sum_v c_v v)/p  in F_p^2.          (1)

Here b_v is the average carry of the m_v actual lifts v+p*b_i when 0<m_v<p. If a relation partially uses a residue class, swapping two copies proves equality of all lifts in that class. If it fully uses the class, the average is valid without equality. A p-class never enters a mixed short relation and needs no average (choose an arbitrary virtual lift for it). Pure p-patterns are omitted from (1). These are necessary constraints; the argument does not assume sufficiency.

Choose a maximal-multiplicity vector a, then a maximal-multiplicity vector b independent of a. A GL_2(F_p) change maps these to e1,e2 and lifts to an invertible matrix modulo p^2. Thus 1<=B=m_e2<=A=m_e1<=p; multiplicity of each nonzero e1-line type is <=A, other types <=B. After this change the two virtual lifts of e1,e2 form a basis modulo p^2, even if a p-class was assigned an arbitrary virtual lift. A second matrix congruent to the identity mod p maps those two virtual lifts to e1,e2 exactly. It preserves all relations (1). Therefore the two carry variables of e1,e2 may be set to zero with no loss of feasible profiles.

## 3. Complete 32-term profile census

The exact [C++ census](../sims/packp.cpp) handles p=5 and p=7. Run:

    g++ -O3 -std=c++17 -DPRIME=7 sims/packp.cpp -o /tmp/pack7
    /tmp/pack7 32 /tmp/profiles32.txt
    python3 sims/check7.py /tmp/profiles32.txt

For each of 28 pairs (A,B), the recursive state assigns counts to some types and maintains a row-echelon basis of (1) with two right-hand sides. Unassigned types have upper bounds. For each type k the program computes the largest feasible individual count c given the assigned types. It incrementally tests all mixed relations newly allowed by c: the other terms are enumerated as a count submultiset of the assigned types with total length <=p-c. If c=p, it additionally rechecks all smaller partial usages to reject any mixed relation involving this p-class. Thus an inconsistent linear row or a forbidden p-class relation rules out c and all larger counts. A type whose count is zero creates no new relation.

When every occupied carry is uniquely determined and all assigned counts are <p, a dynamic program accelerates this test without changing its mathematical condition. Let S[l,r] record lifted sums modulo p^2 of all submultisets of the assigned virtual lifts with length l<=p-1 and residue r in F_p^2. The state is either absent, a unique lifted sum, or multiple different lifted sums. Distinct sums remain distinct under a common translation, so the three-state truncation is exact for uniqueness. Starting from the empty sum, update descending l for each copy. A mixed relation using c<p copies of the new type requires its c-fold virtual lift to be the negative of every recorded lift with residue -c*v and length 1 through p-c. Multiple different lifts imply inconsistency; a unique lift determines its carry by the inverse of c in F_p. If several c give different required carries, the count is infeasible. A prospective p-class is allowed only if none of its partial usages has a mixed relation. This is exactly (1) plus the p-class prohibition. All occupied variables have pivots when rank equals the occupied-type count, since equations never involve unoccupied types. Back substitution determines their virtual lifts.

The sum of these individual maximal capacities is a valid upper bound on the number of unassigned terms in any extension: every extension separately satisfies the constraints with the already assigned terms. When it cannot reach the target length, prune. Otherwise choose a type deterministically (prefer rank increase, then larger cap), and branch over every count from the minimum needed given the other caps up to the cap. The next state uses the corresponding basis, inherited upper bounds, and assigned counts. A target leaf has every unassigned count zero. The procedure exhausts every admissible normalized profile satisfying the necessary conditions.

The exhaustive census finds exactly 190 leaves of length 32: 188 at (6,6), 2 at (6,5), and zero at all other (A,B). The same optimized algorithm at p=5 reproduces the 28 length-22 leaves and zero length-25 leaves of the earlier independent static-relation census.

The [Python verifier](../sims/check7.py) independently enumerates every short zero-residue count pattern of each leaf. It checks every repeated class has a partial-use relation, so all actual lifts equal the virtual lift in that class. No count is 7. After fixing the two basis carries to zero, independent Gaussian elimination gives a unique solution to (1). Then enumerate good count patterns of length <=2p-1 and find a pair with coordinatewise total at most the profile. All 190 leaves have such a pair, proving B. In particular the length bound used in the witness search is not an assumption about all good blocks; the required witnesses are actually found.

## 4. Excluding length 37 by extension of the 190 leaves

Any hypothetical 37-term short-bad sequence contains a 32-term subsequence, normalized to one of the 190 leaves. Normalize its actual lifts as just proved. For each nonzero residue v, enumerate all seed submultisets of lengths 1 through p-1 and residue -v. Their negated lifted sums must all equal the actual lift of every additional term of residue v. If two differ, no new term of this type is possible. The checker verifies at least one such submultiset exists for every v in every leaf. Thus each additional term has either a unique forced lift or is impossible.

For a type with unique forced lift L_v, test z=1,...,p-m_v. For each z, combine z such terms with every seed submultiset of length 0 through p-z and residue -z*v. If any combined lift is nonzero mod p^2, z copies are impossible, and so are all larger counts. This yields an upper bound on additions per type; the sum is an upper bound on total additions. The verifier obtains histogram of total capacities:

| Capacity | Leaves |
|---:|---:|
| 0 | 18 |
| 1 | 20 |
| 2 | 80 |
| 4 | 35 |
| 5 | 37 |

In the last 37 cases a five-term extension must use exactly every computed capacity, with all new lifts forced. If new and old copies share a residue the verifier checks their lifts agree. It explicitly enumerates short zero-residue patterns of the resulting sequence and finds a good block of length <=7 in every case. Thus no five-term extension remains short-bad. All 37-term sequences have a short good block, proving A.

The proof is finite, uses only exact arithmetic and exhaustive branching with proved necessary prunes, and requires no numerical optimizer.

## 5. Consequences and limits

Both gates establish the septuple multiplier for every integer t>1, with no coprimality assumption. Combined with the previous quintuple and published double/triple multipliers and prime cases, the original formula follows for every n=2^a 3^b 5^c 7^d p (p prime), including 77. A general-prime argument or further exact gates remain needed; e.g. n=11*13 is outside this family. No full-original count is requested. Independent review and wider external priority assessment remain.

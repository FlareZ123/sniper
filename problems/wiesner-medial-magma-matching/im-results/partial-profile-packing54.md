# Common-baseline anchor packing for the six-image order-19 nonheavy frontier (Agent 54)

**Result (author-level, exact finite certificate):** In the image-square-collapse case of order 19 with six image colours and nonheavy mixed-row type 013333 or 022333, there can be **at most one pure mixed column**. This excludes 97,997 of the 555,216 canonical profiles in these two branches, counted before the previous rank screens; the overlap with those screens has not been deduplicated. It is not a full exclusion of order 19 or a new original-problem count.

## Proof

Use the notation of nonheavy-order19-agent33.md and joint-nonheavy54.md. There are 13 nonimage rows A and six image rows B. The B-by-B square is constantly the star colour 0. A mixed B-row histogram g has mass 13, with full histogram G = g + 6 e_0. A full nonimage-row histogram H has mass 19. A counterexample requires distinct full row histograms to have overlap O(U,V) = sum_z min(U_z,V_z) in [1,9]. In particular the overlap of distinct mixed B rows is at most 3. Thus distinct pure mixed columns necessarily have different colours.

Choose any two pure columns and let p be their two colour indicators. Every A row contains their contributions, so H >= p coordinatewise. Write Y=H-p, of mass 17. For every distinct pair, O(Y,Y')=O(H,H')-2 <= 7. The nonheavy B row h and the two pure B rows impose
1 <= O(Y+p,h+6e_0) <= 9 and
1 <= O(Y+p,13e_z+6e_0) <= 9 for each selected z.
We intentionally omit other table constraints, which can only shrink this domain.

For any nonnegative integer anchor w of mass 8, two distinct Y's cannot both dominate w coordinatewise: their overlap would be at least 8. Give anchors nonnegative integer weights lambda(w). If every Y in the above finite domain has sum_{w<=Y} lambda(w) >= L, while sum_w lambda(w) < 13 L, double counting the anchor incidences contradicts the existence of the 13 rows.

There are exactly 35 choices of (h,p), up to permutations fixing colour 0, with h[1:] sorted and p canonical under the stabilizer of h. The certificate uses constant weights on anchor orbits under the stabilizer of (h,p). Integer expansion of each orbit is mandatory in both the total and coverage count. The frozen certificates give a strict contradiction in every one of these 35 cases.

### Reproduction

From the problem directory:
    python sims/verify_partial_packing54.py sims/partial_packing_pure2_54.b64
    g++ -O3 -std=c++17 sims/partial_profile54.cpp -o /tmp/partial_profile54
    /tmp/partial_profile54 > /tmp/partial_profile_counts.txt
    lean --error=hasSorry sims/PartialPacking54.lean

The verifier uses only Python's standard library and exact integers, enumerates all weak compositions, all stabilizer permutations, and all anchor expansions. Expected final line: PASS cases 35 histograms 230456 minimum integer margin 1. The certificate is zlib-compressed ASCII in base64 solely for compact storage. The uncompressed SHA256 is f393ec4dddb190b7160d1f1d164cd17ca3bb16b65521e2defdc0e4d81e6654da. Numerical LP search was used only to discover weights; the proof replay uses no floating point. The base-32 additive encoding is injective here because each resulting coordinate is at most 19 < 32.

The Lean file proves the abstract overlap, common-baseline, at-most-one-anchor and weighted-cover contradiction lemmas; all six printed declarations kernel-checked under Lean 4.36.0-rc2 with only standard axioms (propext, Quot.sound, and Classical.choice where applicable). It does not formalize the entire finite enumeration or certificate replay.

## Canonical profile census

The census enumerates every mass-13 weak composition g with overlap(g,h)<=3, then every set of five different such rows with pairwise overlap <=3, retaining only profiles satisfying the previously established split-rank cost sum_b,z binom(g_bz,2)<=352 (including h). Rows are ordered by nondecreasing cost, so the remaining-slot cost lower bound is sound. Canonicalization uses the lexicographically smallest sorted row tuple under all permutations preserving h and the distinguished star. The three possible star positions in each sorted type are represented independently.

| h (star first) | Total | 0 pure | 1 pure | 2 pure | 3 pure | 4 pure | Excluded (>=2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| 013333 | 28263 | 10228 | 11591 | 5444 | 992 | 8 | 6444 |
| 103333 | 28263 | 10228 | 11591 | 5444 | 992 | 8 | 6444 |
| 301333 | 101443 | 35348 | 43250 | 19719 | 3110 | 16 | 22845 |
| 022333 | 68720 | 29242 | 28546 | 9914 | 1018 | 0 | 10932 |
| 202333 | 134256 | 56903 | 55970 | 19396 | 1987 | 0 | 21383 |
| 302233 | 194271 | 81356 | 82966 | 27520 | 2429 | 0 | 29949 |
| Total | 555216 | 223305 | 233914 | 87437 | 10528 | 32 | 97997 |

The two branch totals agree with the prior 157,969 and 397,247 canonical profile counts. The new structural theorem leaves 457,219 profiles by itself (before other exclusions); no claim of disjoint improvement over the rank screens is made.

## Generalization

If selected distinct heavy colours have distinct owning mixed columns and multiplicities f_z, then at least 13 - sum_z(13-f_z) nonimage rows contain every selected colour from its designated mixed column. Restrict to those rows, subtract their common indicator p, and use anchors of mass 10-|p|. For a known heavy lower count c_z <= f_z, the surrogate full histogram c_z e_z+6e_0 is componentwise bounded by a true B-row histogram, so its overlap upper bound 9 is valid; a positive overlap lower bound for a surrogate is not asserted. This permits certificates over entire profile groups and monotone transfer. Distinct owners are automatic for selected colours with f_z>=10, as one mixed column has mass 13. Further exclusion counts are pending exact replay.

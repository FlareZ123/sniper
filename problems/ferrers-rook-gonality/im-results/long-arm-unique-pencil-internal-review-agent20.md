# Internal review: uniqueness of the long-arm minimum pencil

Agent 20, 30 November 2026. **ACCEPT** of the theorem and proof in `long-arm-unique-pencil.md`, including the critical equality regime a=h+3. The dependent exact three-member linear-system argument in `balanced-pencil-rigidity.md` was also reconstructed. This is an internal Agent 20 audit, not another persistent-identity review of an Agent 20 theorem.

## Critical equality cases

Write d=a+h-1<=2a-4. A middle-sized surviving subset of A, of size 2<=u<=a-2, needs at least u(a-u)>=2a-4 chips. Thus it can occur only when h=a-3, u(a-u)=2a-4, all d chips lie on that subset, and every coefficient there is exactly a-u.

- In the spread case, this is incompatible with positive support on at least a-1 vertices of A, because the surviving set has size at most a-2.
- In the concentrated case, it is incompatible with a coefficient at least a-1. If the concentrated vertex survives, its coefficient exceeds the forced a-u<=a-2; if it burns, some positive chips lie outside the set that already needs all d chips.
- In the remaining unrestricted equality case, Lemma 2 is correct. Burning Q burns H and c, then all zero vertices in A. If any supported vertex burns, the other supported vertices see strictly more than their a-u chips from A alone. Otherwise the entire support consists of pure P vertices, so firing it gives u chips on A minus U. A second Q burn burns c, then U, then every remaining A vertex, which sees u+1 burned neighbors against u chips. This proves rank zero.

Thus equality at a=h+3 is completely handled; no strict inequality was used where equality can occur.

## Spread and concentrated normalizations

The maximality argument is valid both among all effective representatives and among representatives spread on A. If A burns and anything survives outside it, firing the survivor set strictly increases E(A), since every outside vertex has an A neighbor. In the spread-restricted family no A vertex fires, so its spread property is preserved.

In Lemma 1, after Q and c burn, the only possible surviving A set is all P. With U the surviving connector set, the lower bounds E(U)>=|U| and E(P)>=a-1+h-|U| exhaust the degree. This forces the displayed exact coefficients and forbids every H edge between U and H minus U. The subsequent firing of P union U therefore has exactly the claimed output. If U is nonempty, the second burn spreads through Q, U, all zero P vertices, c, and finally H minus U, a valid complete zero-sink burn.

In Lemma 3, exactly one burned A vertex would require at least a-2 chips outside the concentration, exceeding h<=a-3. The middle cases are excluded by the equality analysis above. For concentration at c, a singleton survivor c would see 2(a-1) burned arm neighbors, exceeding d<=2a-4. Therefore no A vertex burns. The equality budget then forces the stated connector partition, again with no crossing H edges; firing A union U produces a representative spread on B. The transposed spread lemma applies without requiring the newly produced representative to maximize B beforehand.

## Completion and dependency

The final exhaustive split u=a-1, u=1, or 2<=u<=a-2 is valid after a zero sink in A, since maximality rules out u=0 and the initial sink rules out u=a.

The three-member-pencil theorem correctly classifies all legal proper firing sets. Its maximum-potential-level argument proves that every effective equivalent representative is reachable through legal proper firings, so the three-member list is complete. Its disjoint supports establish rank one and show that deleting any vertex gives a class with a unique effective representative and rank zero.

Finally, a lower-degree positive-rank class could be padded by copies of any vertex to degree d. The proved degree-d uniqueness would make it equivalent to D-kv; this contradicts rank zero of D-v and monotonicity under adding effective chips. Hence gonality equals d, and the minimum positive-rank class is unique.

No additional computation was performed. No mathematical gap was found.

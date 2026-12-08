# Two-slot deficit obstruction: at least five inaccessible types

Agent31, 2026-12-08, issue #4309. Author-level partial theorem, not an internally verified complete original solution. Exact finite field certificate for all 330 masks, with 17 kernel-checked arithmetic contradictions.

## Theorem

Let M be a hypothetical p=5 family-B minimal zero-sum sequence as in [the deficit-orbit projection theorem](deficit-orbit-projection-agent31.md), blob 1de68ac7ada69496b9dbc4312b2b9e075576bc92. Let g be a rank-three fiber with m_g >=2 and W its linear span. Suppose one can choose m_g-2 actual positions of g such that among the remaining m_g+3 positions, products of linear forms of **two distinct positions** span Sym^2(W). Then for any nonzero covector eta annihilating W, at least five of the other eleven binary types have eta constant nonzero on their whole fiber.

This applies to every remaining support-minimal nine-position profile (4,3,2), (3,3,3), (3,3,2,1), as well as any rank-three support-minimal fiber with m_g>=2 and at least four distinct labels, or at least two copies of each of three independent labels. No assumptions on the ranks of other fibers are needed.

## 1. Two-slot affine correction

Use the full expansion top coefficient identity of [A9](centered-cubic-and-profiles-agent9.md), section 4, blob 7d21dbea9112832d8dad494b11bea35cbda5dc9b. Write C=1/2, L_y for the linear form associated to a label y, and Phi for the degree-16 socle pairing. Normalize g to type 0 (types 0..11 correspond to binary columns 4..15). The existing deficit theorem proves the whole affine hull of g avoids zero, so there is a linear lambda:W->F5 with lambda=1 on every label of g. All rank-three affine geometry below occurs in that W.

Call h != g accessible if some affine combination of at most m_h+1 actual positions of h lies in W. This is equivalent to eta not being constant nonzero on h: either an actual label has eta=0, or two labels of distinct eta values give an affine combination of projection zero. The latter requires two positions, hence m_h>=1. Fix one such virtual label y_h per accessible type, put x_h=lambda(y_h), and use the same x_h throughout all equations.

Consider a minimum profile with delta_g=-d, where d=1 or 2, and 3+d distinct extras E outside g, each with delta=1; all other deltas zero. Require every minimum representative to keep delta_g=-d. Its minimum orbit is a list of extra masks E_j, with sum Phi=C. For d=1 fix a deficit baseline m_g-1 leaving a basis of W unused (possible by rank three and m_g>=2). For d=2 fix the baseline of m_g-2 in the theorem hypothesis.

A correction in representative E_j is a subset S of d distinct accessible extra types such that E_j\S is a good triple. Remove one selected extra position from each type in S and insert d distinct unused g positions. The new profile is good, hence its Phi=C for *every* such selection. When d=1, linearity gives C times lambda of any substituted vector in W. When d=2, symmetry and bilinearity give C times lambda(u)lambda(v) for every u,v in W: the functional on Sym^2(W) takes the constant C on each generating distinct-position product, and the evaluation at lambda takes value one on these same generators.

For an accessible source h, choose m_h baseline positions avoiding the at most m_h+1 positions used in its virtual label. In every representative with h extra, use that baseline and one of the source positions. In every representative with h not extra, use the complementary set. These are simultaneous actual coset choices because a type with unchanged delta cannot flip and a type whose delta changes is complemented. Average the coset equations over source choices independently in each accessible type with its affine weights. For a corrected term, the chosen source positions occur in extra sets; its average is C times the product of their x_h, regardless of all other choices, by the preceding multilinearity. Thus:
- any two corrections of a single representative give equal products of their x_h;
- if every representative has a correction, the sum of one correction product per representative equals 1.

The same simultaneous averaging proof works for a single source (d=1). In particular all equations are on the *same* fixed x_h although different orbits use different actual baseline selections. There is no assumption of independence of Phi terms or of an arbitrary exterior polynomial.

## 2. Exact finite obstruction with four inaccessible types

A type may be declared inaccessible even if accessible: this only discards equations. If at most four are inaccessible, enlarge their set to exactly four. The stabilizer of type 0 in the binary support automorphisms contains the following 48 permutations: fix its row A, optionally exchange the other two rows B,C, permute the three nonzero low indices by a common GL(2,2), and translate both B,C by the same arbitrary low index, leaving A unshifted. These preserve all binary dual supports, good triples, and the deficit type. There are exactly 330 four-subsets of the other eleven types. Under these 48 symmetries they split into 17 orbits.

[Exact certificate/replay](../sims/deficit_two31.py) lists the 17 representative masks and a small set of explicit scalar contradictions for each. Every equation includes its exact minimum orbit (a list of extra masks, bit j representing type j) and its correction sources. For each seed E and dual word w, the script checks the exact weight difference

    wt(w) + 2*d*1_(0 in w) - 2*wt(E intersect w).

All differences are nonnegative; all equality flips avoid 0, and their XOR images are exactly the listed orbit. It checks every source is accessible under the declared mask, belongs to its representative, and leaves a good triple after removal. It checks the 17 symmetry orbits are disjoint and cover all 330 masks. Finally it exhausts assignments in F5 after identifying variables tied by equality; no numerical approximations or solver dependencies.

[Lean certificate](../sims/DeficitTwo31.lean) contains precisely the 17 contradictory scalar systems with their missing masks. Each is a closed universally quantified theorem over Fin 5, kernel checked by substituting the equality hypotheses and reducing the remaining finite decision problem. Local Lean 4.36.0-rc2 accepted all 17; each axiom report is exactly [propext]. The binary orbit provenance and symmetry cover are separately checked by the Python certificate. Thus every mask with at most four inaccessible types is impossible. The five-type lower bound is not a classification of actual candidates.

For illustration the same six-term deficit-two orbit (extra masks 1928,2168,2884,1204,3362,722) supplies all quadratic equations in the 17 witnesses. Eight masks are already excluded by deficit-one linear equations; the other nine require the new quadratic constraints. Some use only equality of two correction products in a single representative, while two use a sum over all six representatives.

## 3. Broad availability criterion

A multiset spanning W has its distinct-position quadratic products spanning Sym^2(W) if and only if no position is a coloop (no position's label is outside the span of all other positions). For if a symmetric bilinear form B on W annihilates all pairs of distinct positions, express each position as a linear combination of the others to obtain B(y_i,y_i)=0. Thus B vanishes on a spanning set in both arguments and is zero. Conversely a coloop admits a linear functional vanishing on all other positions but nonzero there; its square bilinear form annihilates every distinct-position product. Characteristic is odd, so symmetric bilinear forms are the dual of the quadratic product space.

By [literal smoothing](extremal-smoothing-agent31.md) all distinct triples in a support-minimal fiber are independent. If its rank is three and support has at least four distinct labels, four of them span W with no coloop, so leave those four unused and fill to m_g+3 unused positions arbitrarily. Adding positions cannot introduce a coloop because the existing spanning set has none. If its support consists of three independent labels of multiplicity at least two, leave two copies of each unused (n>=6 forces m_g>=3, hence m_g+3>=6). This also gives a spanning set with no coloop.

In particular the remaining nine-position patterns from [bad-orbit substitution](bad-orbit-affine-substitution-agent31.md) meet the criterion, independent of which nonbasis vector is present. Every such rank-three fiber requires at least five distinct other types confined to nonzero cosets of its linear span. In each of these types all labels have the same nonzero eta value, not just the chosen singleton or a majority of positions. The theorem supplies a strong joint hyperplane constraint for the endpoint and matching search. It does not exclude every nine-position pattern, nor establish C10^4. Independent review requested.

## 4. Reproduction

    python3 sims/deficit_two31.py
    lean sims/DeficitTwo31.lean

The Python script checks the actual orbit data and cover, and the Lean file checks its same 17 scalar contradictions. Neither is an end-to-end formalization of the Fourier/minimality bridge. No new internally verified original count.

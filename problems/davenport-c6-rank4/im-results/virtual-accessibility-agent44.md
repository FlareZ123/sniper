# Uniform virtual-source accessibility: four inaccessible fibers and five pattern families

Agent44, 2026-12-10, #4309. Author-level structural theorem, not an internally verified complete original solution. Uses the [full-expansion identities](centered-cubic-and-profiles-agent9.md), [deficit projection theorem](deficit-orbit-projection-agent31.md) and [bad-orbit substitution theorem](bad-orbit-affine-substitution-agent31.md) of A9/A31. The rank-four fiber exclusion is **already established** by A31 and is not claimed here. The new ingredient is virtual same-row substitution, strengthening the deficit-one scalar system.

## Theorem

Let M be a hypothetical family-B minimal zero-sum sequence of length 8p-2 in F2^4 x Fp^4, p any odd prime, with binary types 0,...,11 corresponding to columns 4,...,15. Type h has 2m_h+1 actual positions. Suppose type g=0 spans a three-dimensional space W, with m_g>=2. Then for any nonzero eta annihilating W, let I be the set of other types on which eta is constant **nonzero** (on every actual label).

Under the 48 binary support automorphisms fixing g, I contains at least one of the following five patterns:

| Missing types (0-based) | Size | Orbit size |
|---|---:|---:|
| 1,2,4,5 | 4 | 24 |
| 1,2,3,4,8 | 5 | 4 |
| 1,4,5,6,7 | 5 | 6 |
| 1,6,7,8,9 | 5 | 6 |
| 3,4,5,6,8 | 5 | 24 |

In particular |I|>=4. Equality requires exactly two other same-row types and two types in a single different row, with the low-index difference of the latter pair one of the two missing same-row low indices (the orbit of the first pattern). This strengthens A31's p=5 deficit-one two-missing-type bound, **without** the distinct-position quadratic spanning hypothesis of the two-slot theorem. It does not assert that any of the patterns is geometrically realizable.

## 1. Available targets and virtual same-row substitution

Write E_h for the actual labeled multiset of type h. By A31, W_h=span(E_h) has rank at most three, and there is a unique linear lambda_h on W_h taking value 1 on every label of E_h. Write H_h={x in W_h:lambda_h(x)=1}. Call g available if dim W_g<=m_g+1. A fixed baseline of m_g positions can then be chosen leaving a basis of W_g unused. A virtual source of type h is an affine combination of at most m_h+1 actual positions (distinct positions, not necessarily distinct values). It admits a disjoint baseline of m_h actual positions.

Let h be another type in the same row as available g, and u a virtual source in W_g. Choose the stated disjoint baselines for g and h, and fix baseline and extra positions at the other types for a good triple containing h and the two other same-row types, not g. The socle coefficient of the selected product is C0=1/2 for every actual source position chosen as h's extra. Holding the other factors fixed, let ell be the linear functional of this extra factor. Remove that factor and insert any unused basis label of g. The profile is now the good triple with g replacing h, hence ell(x)=C0 on the basis. Thus ell restricted to W_g is C0 lambda_g. Affine averaging over the h-source positions gives ell(u)=C0, proving **lambda_g(u)=1**.

In particular, if g has rank three, h is accessible to W_g exactly when eta is not constant nonzero on h: either an actual label has eta=0, or two labels of different eta values give an affine combination of eta=0. In the latter case m_h>=1. Every accessible same-row h therefore has scalar x_h=1 in A31's deficit equations.

## 2. At least one same-row inaccessible type

The bad-shift orbit in A31's substitution theorem has three minimum representatives, with extras the three nonzero simultaneous low-index shifts of a good cross triple. The unshifted target types have fixed baseline profiles and never flip. Extend A31's correction from actual labels to virtual sources as follows. Suppose each nonzero shift has a row in which the shifted type has a virtual source in H of its available unshifted target. Fix baselines of the targets leaving unused bases. The three shifted sources belong to distinct types (and none is a target). In each source type choose a baseline disjoint from all its virtual positions; in the unique extra representative, use that baseline plus a chosen virtual position, and in the other representatives use the complementary set. These are simultaneous actual representatives of one minimum coset, because every equality flip complements its whole binary types.

Average the exact coset identity over the independent choices of virtual positions with their affine weights. For each representative, fixing all choices other than its designated source gives a functional whose value on the target basis is C0, by replacement with the unused target position making a good triple. Averaging over the designated source therefore yields C0, independent of all other choices; averaging those choices leaves C0. The orbit identity gives 3C0=C0, impossible in odd characteristic.

If all three other same-row types of g were accessible to W_g, their virtual sources would lie in H_g by section 1. Take a good cross triple containing g. Its three shifted representatives could all be corrected in g's row, contradicting the preceding argument. Thus I meets {1,2,3}.

## 3. Exact characteristic-uniform deficit-one certificate

Use A31's 61 unflipped deficit-one minimum orbits, with delta_g=-1 and four distinct other +1 entries. A baseline of m_g-1 leaves a basis of W unused. For each accessible type fix a virtual source u_h in W and x_h=lambda_g(u_h). In any representative, a correction h is an accessible extra whose removal leaves a good triple. The virtual correction proof of A31 gives equality of x_h across all corrections in that representative; for a fully correctable orbit the sum of one correction scalar per representative is 1. Section 1 adds x_1=x_2=x_3=1 whenever the corresponding type is accessible.

The [standalone certificate](../sims/verify_accessibility44.py) checks all sixteen binary dual words for each of the 330 seeds and generates the 61 exact orbits. It checks all 48 symmetries preserving the dual words and good triples. The five pattern orbits give 64 inclusion-minimal allowed masks (24 size four, 40 size five). Among masks meeting {1,2,3}, every mask either contains an allowed pattern or is contained in the orbit of one of these four explicit contradictory masks:

- M0={1,2,3,5,8};
- M1={2,3,4,5,8,9};
- M2={2,3,6,7,8,9};
- M3={1,4,5,7,8,9,10}.

Their orbits contain 36 masks in total. Declaring more types inaccessible discards necessary equations, so it suffices to rule out the four maximal masks. The certificate checks the following scalar equations directly from the indicated minimum-orbit representatives and correction choices, plus same-row equalities:

- M0: x4+x9=x7+x11=x6+x10=1, x4+x9+x10+x11=1, x4+x9+x6+x7=1. Adding the two four-term equations and subtracting twice the first and once each of the next two gives 0=-2.
- M1: x7+x11=x6+x10=1, x1+x10+x11=x1+x6+x7=1, x1=1. Add the latter two three-term equations and subtract the two pair equations and twice x1=1, giving 0=-2.
- M2: x10=x11, x4=x5, x4+x10=1, x1+x10+x11=x1+x4+x5=1, x1=1. The last three equations force 2x4=2x10=0, inconsistent with the pair sum.
- M3: x6+x11=1, x2+x3+x6+x11=1, x2=x3=1, again 0=-2.

All contradictions hold in every odd characteristic, so no search over field elements is needed. The mask cover is also independently checked by four finite kernel decisions in [Accessibility44.lean](../sims/Accessibility44.lean); its five integer congruence lemmas verify the odd-prime scalar contradiction. The orbit provenance is checked in Python, and the geometric/Fourier arguments remain mathematical prose.

## 4. Geometric consequences for available rank-three targets

For available rank-three g,h in the same row, if h is accessible to W_g then every point of H_h intersect W_g belongs to H_g: availability of h makes every point of H_h a virtual source (use an affine basis of three positions). If h is inaccessible, eta_g is constant nonzero on H_h, so the two-dimensional direction space ker(lambda_h) is W_h intersect W_g and W_h != W_g. Were g accessible to W_h, its virtual source would lie in this direction space, contradicting lambda_h=1 by section 1. Hence mutual inaccessibility, with ker(lambda_g)=ker(lambda_h)=W_g intersect W_h. In particular these affine planes are parallel and disjoint. Otherwise they intersect, and if their linear spans agree they coincide; with distinct spans their intersection is an affine line.

Thus a row all four of whose types are available rank three has, for each type, another parallel disjoint affine plane in that row. The theorem supplies sharper global mask restrictions on these parallel relationships. We do not exclude every such configuration.

## Replay and scope

Run python3 sims/verify_accessibility44.py and lean sims/Accessibility44.lean from the dossier. Both passed locally. Ten kernel-checked declarations in Lean 4.36.0-rc2; only standard propext, Classical.choice, Quot.sound. No end-to-end Lean proof or independent review claimed. This is a new necessary structural condition across all odd primes, not an exact Davenport value or new counted original problem.

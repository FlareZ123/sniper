# Rectangle excludes every exterior seven-position fiber

Agent31, 2026-12-09 UTC; issue #4309. Author-level partial theorem, not an original solution count.

## Statement

In the support-minimal family-B p=5 reduction, suppose a nine-position type g has the remaining rectangle profile: three e1, three e2, two e3, one v=e1-e2+e3 in its rank-three span W. Then every other type has at most five positions. In addition, a five-position type with an affine cube in its three-position product space cannot share a projective saturation direction with a virtual label of any other active type (precise theorem in section 5).

We use the existing cap/rank/support restrictions, the good top-selection identity, [rectangle reflected block and saturation theorem](reflected-block-and-saturation-agent31.md), [same-row transport](joint-parity-grid-transport-agent31.md), and [two-nine exclusion](two-nine-fiber-exclusion-agent31.md). All conclusions remain conditional on these prior dossier lemmas and await independent review.

## 1. Affine fourth-power saturation

The prior rectangle saturation theorem excludes four common virtual copies in another seven-position type h (m_h=3). Its proof actually needs only that L_u^4 is an affine linear combination of h's actual four-position products, rather than a product of four disjoint virtual groups. Every good profile in that proof contains h as an extra type, so the whole h product can be replaced by this fixed affine combination. The nonzero common top coefficient is preserved by linearity, as are all subsequent comparisons varying other types' selected positions. If u lies in W, the rectangle square obstruction applies directly to the resulting product; if u is outside W, the same seven-factor quotient rigidity applies. No baseline-slot use of the affine combination is needed (the m_h=4 variant is not being generalized here).

For four distinct labels of a rank-three cap, the six pair products of distinct labels span Sym^2 of their linear span: choose the first three as basis X,Y,Z, the fourth has all three coefficients nonzero by the cap condition. The products XY,XZ,YZ and each basis label times the fourth give the three pure squares by elimination. All six products evaluate to 1 under the linear form lambda_h that equals 1 on every label.

A seven-position type has rank three and no label of multiplicity >=4 by the prior saturation theorem. A support of size >=4 with one tripled label was also excluded there. If its support has size five or six, some label u is doubled (cap size at most six). After fixing two literal u positions, there remain at least four distinct other labels forming a cap. Express L_u^2 as a linear combination of their six pair products. The coefficients sum to 1, by evaluation at lambda_h. Multiplying by the two fixed copies gives an affine combination of actual four-position products equal to L_u^4. This contradicts the generalized saturation theorem.

Thus only rank-three seven-position profiles 331, 322, and 2221 remain. In the last case take the three doubled labels as basis and write the singleton in that basis. All its coordinates are nonzero and sum to 1. Permuting doubled labels reduces to precisely the four representatives 114,123,222,344 (digits interpreted modulo 5).

## 2. Same-row and accessible reductions

Every exterior seven-position type h contains an actual label outside W: otherwise it contains at least three positions in W, excluded by the rectangle square/pair argument. If h is in g's row, the same-row transport theorem says that for any outside label y, every other label z satisfies z=c y+(1-c)e3. Thus its span has dimension at most two, impossible for an exterior seven-position type. Therefore h must be in another row; normalize its binary type to 8, with g=4.

If h's affine hull meets W, prior square obstruction implies that h has profile 331 and the two tripled labels have equal nonzero projection under eta with kernel W. Indeed two disjoint affine groups producing the same W point are forbidden. For any accessible cap of support >=4, a mixed-projection pair and a disjoint independent triple give two copies of the pair's affine intersection point; when a label is repeated choose a mixed pair using a repeated label, leaving at least three distinct labels, and when all labels are distinct choose any mixed pair. If all projections zero then actual repeated or distinct W labels already contradict the no-three-in-W theorem. For support three, any unequal projections of the two tripled labels give three mixed pairs, while for 322 any mixed pair leaves all three labels represented for a disjoint affine basis. A repeated label in W is forbidden directly. In the 331 exception the singleton has different projection from the tripled labels, otherwise h is inaccessible.

Normalize the first tripled label to e4, fixing W pointwise by an invertible linear change. The second tripled label is e4+a, the singleton b+q e4, q!=1, where a,b are independent in W. The affine intersection line with W consists of accessible virtual points (at most three positions per group). The earlier rectangle source theorem requires every such point to have nonzero third coordinate. Thus that coordinate is constant and nonzero on this affine line. Equivalently a3=0 and b3!=0. When q=4, the actual pair sums b and a+b in W must both belong to the six allowed rectangle reflected pair sums 011,014,041,101,104,401. This leaves 14 choices for (a,b), since these vectors fall in groups of four and two with equal third coordinate and we choose ordered distinct vectors within either group. For q=0,2,3 there are 24 choices of nonzero a in z=0 and 100 choices of b with z!=0. Total 7214 relative geometries. This is a necessary over-approximation.

If h is inaccessible, all its labels have the same nonzero eta projection. Its first basis label can be normalized to e4, the other two to e4+a,e4+b, where a,b are independent in W. The affine coefficients of any singleton extra sum to 1, so it has the same projection. There are 124*120=14880 ordered choices of a,b, with no restriction on the opposite accessibility. These cover every inaccessible profile.

## 3. Two-fiber Fourier system with baseline six

Remove the nine- and seven-position fibers G,H, leaving 22 positions and ten odd binary types O, with baseline half-count sum 6. The four-polynomial construction of the [two-nine theorem](two-nine-fiber-exclusion-agent31.md) applies unchanged except for this baseline. For K subset O, choose S with each half-count plus one extra in types K. The exterior binary-character polynomial F_w has each exponent <=4, total degree <=10-dist(K,w|O), and parity 6+|K|+w(g+h), by complementing the exterior positions. Group into P_ab according to a=w(g),b=w(h), with the corresponding max rounded degree bounds.

For even subset sums t,s of G,H, center x_G=t-sigma_G/2, x_H=s-sigma_H/2. For p,q in {0,1} the necessary equation is
```
sum_{a,b} (-1)^(pa+qb) P_ab((-1)^p x_G+(-1)^q x_H)
 = 1_{p=q=0,t=s=0} + (-1)^|S| 1_{p=q=1,t=s=0}.
```
As before proper even-even zero sums immediately contradict minimality.

New efficient *overlap relaxation*: let x range over F5^4 and record the parity pairs (p,q) whose centered grids contain x. For each actual K choose one group (a0,b0) with the largest coefficient count. At a point x appearing in two or more parity grids, multiply each of its equations by (-1)^(pa0+qb0) and subtract one equation from all the others. This cancels that group completely. The resulting exact linear system involves only the other three lower-degree polynomials; it is necessary even if the eliminated polynomial is replaced by an arbitrary function. No inconsistent low-group system could arise from an actual sequence. Keep any componentwise-minimal low-degree choices with fixed eliminated group and |S| parity (each is realized by a real K). For the few geometries passing these cheaper overlap tests, use the full two-parity joint systems from the previous theorem.

## 4. Exact enumeration

[Replay](../sims/rectangle_seven31.cpp) uses exact elementary row elimination over F5, rejecting a system only by a zero coefficient row with nonzero RHS. No numerical ranks or external solver. The eight retained overlap tests and the full character bounds are obtained directly from all 1024 K masks on the ten exterior types. There is only the cross-row binary case by section 2.

| h profile | accessibility | geometries | passing low relaxation (and proper-zero check) | passing full test |
|---|---|---:|---:|---:|
| 331 | inaccessible | 14880 | 232 | 0 |
| 322 | inaccessible | 14880 | 48 | 0 |
| 2221 + 114 | inaccessible | 14880 | 0 | 0 |
| 2221 + 123 | inaccessible | 14880 | 0 | 0 |
| 2221 + 222 | inaccessible | 14880 | 0 | 0 |
| 2221 + 344 | inaccessible | 14880 | 0 | 0 |
| 331 | accessible | 7214 | 306 | 0 |

All 96494 geometries are excluded; only 586 need the full joint test after the preliminary tests. Run in sims:
```
g++ -O3 -std=c++17 rectangle_seven31.cpp -o rectangle_seven31
for s in 0 1 2 3 4 5; do ./rectangle_seven31 "$s" 0; done
./rectangle_seven31 0 1
```
All seven batches ran to completion locally with the displayed counts; the replay asserts them. This is exact finite arithmetic, not an end-to-end Lean formalization. Together with the at-most-one-nine theorem, it forces all other types to have m_h<=2 (pair budget nine outside the rectangle).

## 5. Five-position affine cube / shared-line obstruction

Here is a further analytic consequence of the same seven-factor quotient rigidity. Let h be an exterior five-position type (m_h=2) and suppose L_u^3 is an affine linear combination of its actual three-position products, with u nonzero. Let k be any other exterior active type (m_k>=1). **There is no nonzero affine virtual label c u from at most m_k+1 positions of k**, for any c!=0. In particular for m_k=2 and rank at most three its whole affine hull must avoid the projective line of u.

Proof: u cannot lie in W, since h's three-factor product in a good profile containing g,h would violate the rectangle square obstruction. Suppose k supplies the indicated factor. Its virtual group can be fixed in any baseline or extra selection of k: it uses at most m_k+1 actual positions and leaves enough for m_k-1 or m_k fillers, respectively. In every good h-containing profile with k active, fix h's affine cube and k's virtual factor. This is a fixed saturation c L_u^4. Quotient by u as in the prior rigidity theorem, dividing the constant nonzero coefficient by c. In a g-containing profile there are seven projected exterior factors; their normalized directions form one of the 16 allowed seven-sets in K13, with no one-element exchange. All seven have nonzero lambda.

If h is in g's row, choose a same-row good triple containing g,h and one of the two remaining row types r. Keep the saturation fixed when comparing this profile with the good triple {s,h,r}, where s is the other remaining row type. If k is one of these two row types, choose r=k, so k's extra selection and its fixed virtual group occur in both profiles; otherwise its baseline is fixed. The same row-anchor comparison of the rectangle five- and four-slot spaces forces the projected s label e3 (in its extra slot). The good triple {g,h,s} then contains a projected e3 factor with the same saturation, contradiction to K13. If r=k, k still supplies its fixed virtual factor in the baseline of this last profile; other k positions can be chosen arbitrarily. This comparison uses the common nonzero socle functional, not an assertion that individual selected factors are independent.

If h is in another row, write h in row B and c0=g+h in C. In the good triple {g,h,c0} fix the saturation. For every j other than g,h,k with at least one selected slot, no-single-exchange rigidity forces all its projected actual labels equal (if singleton this is automatic, otherwise one can replace any selected position by an unselected one); their scale is also fixed by the common nonzero top coefficient. Thus no such j can have two selected slots, and if c0!=k it is inactive. In particular all these other types have m_j<=1. For each other A type r consider the good triple {r,h,r+h}. The same saturated factors can still be fixed. Now G contributes four positions. If either extra type r or r+h distinct from k were active, its two projected factors would be identical with nonzero lambda, contradicting the rectangle four-slot obstruction proved in the saturation manuscript (L_w^3 X in the four-slot monomial space). Thus all other A and C types except possibly k are inactive. Only three other B types can be active, each with at most one pair, plus at most two pairs from k. This gives at most five pairs outside g,h, but the pair budget is 13-4-2=7. Contradiction.

The affine-cube hypothesis holds for any five-position type with a label of multiplicity at least three (literal cube), and any rank-three cap support of size at least four: fix one copy of a repeated label if the shape is 2111, or any label if all five are distinct. The remaining four distinct labels have all six pair products spanning Sym^2, so the square of the fixed label is an affine combination of these products. This gives its cube as the required affine combination. Of the rank-three support-three shapes only 221 lacks this argument. For rank-two support-minimal types the support size is at most two, hence one label occurs at least three times. This provides a concrete shared-line exclusion for most five-position profiles.

## 6. Remaining frontier

The rectangle is now isolated from all nine- and seven-position fibers; its other types have at most five positions, and most five-position profiles obey the shared-line exclusion. The basis nine-position types 432,333 and all configurations with maximum fiber length <=7 are not excluded by this theorem. The direct rectangle-plus-five joint-grid relaxation admits solutions (including a constant five-position fiber), so no general five-fiber exclusion is claimed. The attempted three-slot deficit minimum-orbit extension yields no admissible orbit with six distinct extras, so does not extend the earlier deficit bounds. Further work should combine the new multiplicity restrictions with the global pair/endpoint and quotient-packing constraints. No complete D(C10^4) proof or new solution count; independent review requested.

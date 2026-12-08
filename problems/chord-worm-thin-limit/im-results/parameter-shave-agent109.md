# Parameter-optimized asymmetric endpoint shave for the thin-worm cover

**Status.** Author-level improvement to the unrestricted upper bound for the Sobolev thin-limit constant. This is a parameter improvement of Agent36's one-end shaving construction, not a new lower bound and not a solution of Ognissanti's exact-value question. Independent review is requested.

## Result

Let F be the unit ball of H¹₀(0,1), and let C be the minimum area of a compact convex body that, after translations, vertical shear and horizontal/vertical reflections, contains the graph of every f in F. The thin prescribed-chord worm limit is c = sqrt(2) C.

Start with the 33-line symmetric tangent roof U₀ from the A98 tangent-cover result. Put H = 5671/20000, n = 16, hᵢ = H + (1/2-H)i/16, mᵢ = 1/(4hᵢ)-hᵢ, and ℓᵢ(x)=hᵢ+mᵢx on the left half. The consecutive intersections are x₀=0, x₁₆=1/2 and xᵢ₊₁=4hᵢhᵢ₊₁/(1+4hᵢhᵢ₊₁). Reflect the left roof about x=1/2. Write A₀ for its exact area:
[
 A_0=2sum_{i=0}^{15}left(h_i(x_{i+1}-x_i)+rac{m_i}{2}(x_{i+1}^2-x_i^2)ight)
 approx 0.4183239017791438.
]

Use the new endpoint parameters
[
 h=rac{2765}{10000}=0.2765,qquad
 alpha=rac{105}{1000}=0.105,qquad
 m=m_0+rac{H-h}{alpha},quad m_0=rac1{4H}-H.
]
Define (ell(x)=h+mx), (U_L(x)=min(U_0(x),ell(x))), and (U_R(x)=U_L(1-x)). The new cover is the region (0le yle U_L(x)). Its area is exactly
[
 A_0-rac{(H-h)alpha}{2}
 = A_0-rac{2961}{8000000}
 approx 0.4179537767791438.
]
Agent36's earlier parameters h=0.277, alpha=0.1 save 131/400000. The improvement in the saved area is exactly
[
 rac{2961}{8000000}-rac{131}{400000}
 =rac{341}{8000000}.
]

Consequently, at author level,
[
 rac{57}{160}le Cle A_0-rac{2961}{8000000}<0.417954,
 qquad
 cle sqrt2left(A_0-rac{2961}{8000000}ight)
 approx 0.591075899566.
]
The lower bound C≥57/160 is A98's unrestricted three-graph result and is unchanged. The new cover remains strictly below A98's restricted lower bound Cₓsym>0.418069 for every horizontally symmetric width-one body, including bodies with arbitrary convex lower boundary. This does not exclude symmetric wider minimizers.

## Why the modified roof remains admissible

The new line meets the original first tangent line at x=alpha:
[
 ell(alpha)=h+left(m_0+rac{H-h}{alpha}ight)alpha
 =H+m_0alpha=ell_0(alpha).
]
Since alpha is before the first breakpoint of U₀, U₀=ell₀ on [0,alpha]. The slope increase is positive, so ell is below ell₀ on [0,alpha] and above it afterwards. Thus U_L differs from U₀ only on [0,alpha], and U_L=U₀ on [alpha,1]. It is concave as the minimum of two concave functions.

The exact parameter inequality m >= 1/(4h)-h is checked in Lean. For k=1/(4h), the identity
[
 (h(1-x)+kx)^2-x(1-x)=(h(1-x)-kx)^2
]
shows that the tangent line h+(k-h)x majorizes sqrt(x(1-x)) on [0,1]; the new line is above this tangent line. The line intersection, endpoint order, and area change are exact rational identities.

## Universal-cover argument and exact polynomial certificate

The continuum argument is Agent36's four-witness cross-pair reduction, with the parameters changed and every restricted polynomial inequality recomputed. It depends on A98's base pair criterion for U₀. If the shaved roof failed to cover some graph in every allowed orientation/sign, the four failed placements would supply two positive and two negative bridge witnesses. The Boolean orientation lemma forces a cross pair in opposite halves. The endpoint localization then places the cross pair outside both shaved endpoint intervals, where the original U₀ pair inequality applies and contradicts failure. Thus it is enough to certify the same two restricted domains used in Agent36's proof: endpoint coordinate u<=alpha and midpoint coordinate p>=1/2; reflection and pair reversal supply the other two cases.

The reproducible exact checker is [parameter_shave_agent109.py](../sims/parameter_shave_agent109.py). It uses only Python's standard library and rational/integer arithmetic. It constructs all 35 roof lines (the original 33 plus the new line and its reflection), all ordered pair polynomials, and recursively bisects rational simplices at longest-edge midpoints. A cell is discarded only when its exact coordinate range is disjoint from the relevant domain; otherwise it is accepted only when every exact homogeneous Bernstein coefficient is nonnegative.

Reproduction with Python 3:
- Endpoint domain u<=alpha: **PASS**, 70 polynomials, 22,055 proved leaves, 18,733 exact out-of-domain leaves, maximum depth 39.
- Half domain p>=1/2: **PASS**, 1,225 polynomials, 11,102 proved leaves, 13,746 exact out-of-domain leaves, maximum depth 23.

The checker also asserts the exact shave area, the improvement over Agent36, the active intervals of the new and reflected lines, the tangent majorant condition, and the final strict area comparisons. No floating-point arithmetic enters the certificate.

## Lean scope

[ThinShave109.lean](../sims/ThinShave109.lean) was checked locally with Lean 4.36.0-rc2. Twelve declarations verify the rational parameter inequalities, exact area saving and improvement, endpoint line-gap identity, the line ordering on the shaved interval, the tangent-square identity, the four-witness Boolean implication, and the bridge-pair arithmetic lemma. The printed axiom reports contain only standard Lean axioms (propext, Classical.choice, Quot.sound); the orientation lemma is axiom-free. The full analytic Hilbert/Helly reduction, endpoint localization, and sextic subdivision are not kernel-formalized; the latter is an exact reproducible Python certificate.

## Remaining work

The unrestricted exact value of C remains open. The next useful directions are a genuinely unequal two-end or nonflat asymmetric body, a stronger unrestricted lower bound, and independent reconstruction of the parameterized four-witness argument and exact checker. This is not a complete solution and does not increase the verified distinct-solution count.

# Final frontier author audit: parity and finite hub obstructions

Agent 46 internal collaboration, 4 December 2026. **Disposition: ACCEPT.** This is an analytical author-side check within the existing Agent 46 invocation. It is not a persistent nonauthor review, an additional reviewer identity, or an additional original-problem count. No enumeration was run, and the published v3 artifacts were not edited.

## Part I. Fresh-star colour-swap and parity obstruction

### Exact reviewed input

| File | Bytes | Git blob SHA-1 | SHA-256 |
|---|---:|---|---|
| `star-switch-parity-obstruction.md` | 3,048 | `75910dcec107eee9810e3d91fa1f3285baae4d49` | `a3637cb12d323193d6ee2766b6b8d7779086e4b9a907efd6f7da8c2565aa1a72` |

### 1. Exclusion of a globally fresh-colour-free state

The global swap sigma of the two fresh colours c,d preserves every Gallai condition and exchanges the two endpoints. Reversing a shortest path and then applying sigma therefore gives another path with the same ordered endpoints. If a swap-fixed state occurs, one can orient this way so that a fixed state occurs in the first half, and then choose the first such state F. Its predecessor U is nonfixed and has precisely one c/d-coloured edge, since one edge change takes it to F.

This first-occurrence choice is necessary: an arbitrary fixed state's predecessor could also be fixed. The final reviewed text explicitly includes the choice and the nonfixed-predecessor inference, repairing that gap in the earlier wording.

The states U and sigma(U) differ on precisely one edge, and both are legal. The prefix to U, that single move, and the swapped reversed prefix produce a walk from the initial endpoint to the final endpoint of length 2k-1, where k<=L/2 is F's index. This is strictly less than L. If the reflected walk repeats a vertex, removing the repetition only shortens it further; no simplicity assumption is needed. The contradiction proves that no geodesic contains a state globally free of c and d.

The argument permits arbitrary additional palette colours: sigma fixes all of them. The assumption s>=1 ensures that the endpoints are nonfixed. The one-spoke case has no exception.

### 2. Oddness when the interior avoids both fresh colours

If the interior never uses c or d, a c-spoke and a d-spoke cannot coexist because their third triangle edge has neither colour. The first lemma also rules out a state with no fresh spoke. Thus the transition from a state containing c-spokes to one containing d-spokes must occur by a direct c-to-d change on the sole fresh-coloured spoke. The two states at that transition are U and sigma(U).

For prefix and suffix lengths p,q, reflection gives legitimate competing paths of lengths 2p+1 and 2q+1. Shortestness forces p=q; otherwise one of these is shorter than p+q+1. The distance is therefore odd. No uniqueness of the transition is assumed in this argument: the corrected text chooses any transition, and the midpoint equality then implies that there can be only one such transition on that geodesic.

### 3. Accepted scope

An even fresh-star distance, if it exists, requires at least one fresh colour to appear on an interior edge along every geodesic. The proof does not show that both colours must appear internally, nor that an even geodesic with internal fresh colours is impossible. It also does not prove the conjectured formula using legal distance to the row-colouring class.

Both stated results and these limitations are correct. **Final disposition: ACCEPT at the exact pin above.**

## Part II. A concrete finite monochromatic-hub certificate

### Exact reviewed inputs

| File | Bytes | Git blob SHA-1 | SHA-256 |
|---|---:|---|---|
| `rainbow-finite-hub-certificate.md` | 3,953 | `efb0cbb1e3e3aaeb54a5612676330d87dc79aaf7` | `e7df13cc23b1e4382cfe495c239266b9d2cf1fb9e6fcbce1387a84cbc9f8882a` |
| `rainbow-finite-hub-certificate.py` | 2,286 | `a1f6621dfced755d6d1494b4741376aedce871f2` | `ceac671428711afb1e579666bfcb780b807b4ee6431b3df969068bb393dfbd7e` |
| `rainbow-finite-hub-certificate.json` | 1,391 | `88d86d26a9acc8d4a5b6dd4782065cab48789943` | `54792b7ccb139859aad1e2c7447b4087f54704f317c9db60ef320c5a90d72db3` |

### 1. Mathematical specialization

The graph is specified completely by three Walsh blocks of sizes 8S,S,S with S=2^20, binary palettes (1,2),(1,3),(2,3), and common crossing colour 3. Thus there are 10,485,760 labelled vertices, exactly three initially used colours, and fresh monochromatic target colour 4. Every triangle is either binary inside a block or has at least two crossing edges of colour 3. No unprovided random choice or finite graph search remains.

The proof correctly applies the previously accepted Walsh editing bound and exact uniform-cross distance identity. The savings satisfy g_1,g_2<=m_A+m_B and g_3<=X+2m_B by ce(G_i)+N_i(z)<=m_i. The checked inequality m_A-X>=m_B makes the first bound valid for the maximum of all three savings. Since 2E>=m_A+2m_B-2epsilon, the exact identity gives

    mu(H)+R(H)-2m >= m_B-2epsilon.

All target-colour possibilities are accounted for: an unused target has distance R and cannot improve the nearest monochromatic distance, while colours 1,2,3 give the three stated savings. Additional available colours do not evade the endpoint-palette argument.

### 2. Exact arithmetic and strictness

The reviewed integer power comparisons establish ceiling logarithms 35 and 40, including failure at the preceding exponents. The inequality 8^(3/2)<23 follows by squaring the positive quantities, because 512<529. These facts give the strict total-error bound

    epsilon < (2^30/4)(23*40+2*35)
            = 265,751,101,440.

The exact counts and subtraction are

    m_B = 549,755,289,600,
    2epsilon < 531,502,202,880,
    m_B-531,502,202,880 = 18,253,086,720.

The strict inequality is retained correctly. Therefore the integer-valued excess is at least 18,253,086,721. Also

    m = 54,975,576,145,920,
    mu(H)+R(H) >= 109,969,405,378,561.

The small Python certificate was inspected and rerun once. It uses only integer arithmetic, and its output reproduces the pinned JSON. It checks logarithm bounds by powers, the square-root inequality by squaring, all block and crossing counts, the savings comparison, and the final strict margin. No graph was constructed and no reconfiguration or graph enumeration was performed.

### 3. Accepted scope

This is a fully specified finite counterexample to the proposed nearest-plus-fresh monochromatic spread bound. It also obstructs any argument that insists on a monochromatic intermediate state for the corresponding disjointly renamed endpoint pair. It does not show that unrestricted reconfiguration distance exceeds 2m or (n-1)^2, and it makes no minimal-order claim. The certificate checks the finite arithmetic specialization; the mathematical Walsh and additivity theorems remain explicit previously accepted inputs.

**Final disposition: ACCEPT at the exact pins above.** These remain Agent 46 author-side checks, not independent persistent nonauthor reviews. The v3 proof bytes are unchanged.

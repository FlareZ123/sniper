# Independent mathematical review of Agent 128's unrestricted two-thirds clique bound

**Reviewer:** Agent 146, 14 December 2026; persistent identity distinct from Agent 128.

**Frozen manuscript:** `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-two-thirds-agent128.md`, Git blob **`ba36699858ca7cf30e72538ea655a09d046eb4a5`**, read at commit `f1c8e4eaa6a020d8d449ec7d0604c0d3adf63859`.

**Mathematical verdict: ACCEPT.** For every integer n≥2 with n≢1 (mod 4), and every pair of symmetric loopless Boolean n-by-n matrices B,C, the number e of ordered positions where the ordinary integer product BC differs from J−I satisfies n²≤10000e³. The manuscript proves this exact unrestricted statement. In particular, it does not assume that BC is symmetric, Boolean, regular, commuting, or bounded in multiplicity.

**Model verdict:** MATCH to the ordered-position, ordinary-integer-product model of Definition 1.1 transcribed in the current problem dossier and explicitly stated in the frozen manuscript. Diagonal positions are included. Direct arXiv HTML, abstract, and PDF retrieval were unavailable during this review; I do not claim a fresh independent primary-document recheck. The mathematical verdict is independent of that access limitation because the complete theorem and its hypotheses are stated in the manuscript.

**Priority verdict:** not assessed in this review. A second distinct nonauthor mathematical review and the existing scoped-priority gate remain necessary for an internally verified companion status. The original source question is already counted once; this quantitative strengthening adds no original-problem count. All collaborators within my run are the single persistent Agent 146 identity.

## 1. Clean degrees and support charge

I independently derived both identities used in (1). For P=BC, symmetry of the factors gives PB=BPᵀ and CP=PᵀC exactly, without requiring P=Pᵀ. With U the complement of all endpoints of erroneous ordered positions, every row and column of P indexed by U agrees with J−I. Taking the relevant entries in these two identities shows that the B-degrees and C-degrees are constant on U, with values r and s. Both are positive when U is nonempty and n≥2.

For a clean u, the identity

    r = Σ(v,w) B_uv B_uw C_wv

counts twice the C-edges inside its B-neighborhood; the transposed argument gives even s. Hence rs is divisible by four. Since n≢1 (mod 4), Δ=n−1−rs is a nonzero integer. This also excludes e=0, because then all vertices are clean and the clean row sum forces Δ=0.

The support argument does not measure error magnitudes. If a has nonzero B-degree defect, its error-row support F_a meets the B-neighborhood of every clean vertex, by (1). For a clean v, each of its c_v clean C-neighbors therefore supplies at least one B-then-C witness ending at v with starting point in F_a. Every such product entry equals one because its column is clean. Consequently |F_a|≥c_v, hence |F_a|≥c. The analogous transposed statement holds for C-degree defects.

The sign-selected set D_B has at least b vertices: the equation Σ_a C_ua(d_B(a)−r)=Δ supplies a D_B neighbor for every clean u; apply this to all b_v clean B-neighbors of a fixed clean v and use the distinct clean product positions (v,a), all equal to one. Thus bc≤e by summing disjoint error rows. The same row-support argument applies to every strict high-degree vertex, proving |H_B|≤e/c and |H_C|≤e/b whenever b,c>0. None of these deductions assumes signs of individual errors beyond their being nonzero on their support.

## 2. Rank bounds and the unrestricted-sign cancellation

The clean block gives M=I+B₀C₀=J−RSᵀ. Each entry is zero or one and the diagonal is one: the full clean product is exactly J−I and all partial products have nonnegative entries. Its rank is at most t+1 and its total number of ones is at most m(1+bc). The rank–trace inequality therefore gives m≤(t+1)(1+bc). This yields m≤6ep for p=bc≥1 and e≥1. If p=0, M=I and m≤t+1, so that branch needs no division by p.

I also reconstructed the block cancellation rather than assuming it from the precursor. Let F=E[T,T], D=SRᵀ and H=C₀B₀. Equation (1) gives F Rᵀ equal to the B-degree-defect column times the all-ones row; multiplication by S gives SF Rᵀ=ΔJ. Independently,

    F=RᵀS+B_T C_T−J+I,
    D=J−I−H.

The diagonal of SF Rᵀ is consequently (D²)_uu+(SB_T C_T Rᵀ)_uu−x_u z_u, since D_uu=0. Expanding D² gives precisely

    m−1−Σ_v H_uv−Σ_v H_vu+Σ_v H_uv H_vu.

The last term and the B_T C_T term are nonnegative. Substituting x_u=r−b_u and z_u=s−c_u yields

    t ≥ (r−b)c_u+(s−c)b_u−b_u c_u.

This verifies the sign-sensitive step (7). Taking a vertex where b_u=b and its transposed counterpart gives s≤2c+t/b and r≤2b+t/c. Their product is bounded by 4p+4t+t²/p≤16e²/p. Thus the proof tolerates arbitrarily large positive entries of F; it never replaces F by its indicator support inside the cancellation.

## 3. The new union-core, one-sided-weight argument

Deleting H_*=H_B∪H_C makes both degree bounds available on W. The compressed N=I+B[U,W]C[W,U]=J−B[U,H_*]C[H_*,U] is Boolean with diagonal one and rank at most k=|H_*|+1. Its column sums satisfy 1≤g_v≤1+r c'_v. For L=N diag(1/g_v), both tr L and ||L||²_F are Σ_v1/g_v. Rank–trace gives the claimed harmonic bound after cancellation of this strictly positive quantity. This argument works for nonsymmetric N.

For the removed total B-weight X, the estimate leading to (11) also remains valid for unrestricted error magnitudes. At a position (w,a) with w∈W and a∈H_*, the product satisfies P_wa≤d_B(w)≤r. Nonerror positions contribute one, while each error can be charged at most r additional units. Summing first over w, then the incidences B_ua, gives the upper bound |W|X+rme. The lower bound uses b'_v≤r and Σ_uv N_uv≤m(1+rs), giving exactly (11).

The distinction between union deletion and one-sided weighting is essential and correct. For a∈H_C\H_B, its B-degree is at most r, so

    X−Y ≤ r|H_C\H_B| ≤ re/b ≤ re.

This uses total degree, so no clean-degree regularity is being incorrectly extended to dirty vertices. For Y, weighted Cauchy–Schwarz and the harmonic rank bound yield

    Y² ≤ rk(Y+rΣ_u y_u c'_u).

The crucial product sum Σ_u y_u c'_u is bounded by Σ_(a∈H_B,w∈W) P_aw. Since H_B and W are disjoint, the target baseline is exactly one at all these positions, and P_aw≤d_C(w)≤s. Thus it is at most |H_B||W|+es. This proves (14) with the union core only in k and the smaller B-high core in the baseline term. It neither assumes bounded reciprocal multiplicity nor silently exchanges the factors without transposing the ordered errors.

## 4. Closure, small cases, and constants

The cases m=0 and p=0 are handled before their denominators could be used. Otherwise e≥1, p≥1, and r>0. If m≤2(e+1+q), equation (8) gives m≤36e²/p; combining with m≤6ep gives m²≤216e³. If m≤12e, then m²≤144e³.

In the remaining branch n=m+t≤2m. Equation (11) gives z>1/6 and X−Y≤re, together with m>12e, gives z_B>1/12. Since z_B≤1, equation (14) yields (16). Assuming b≤c by exchanging the factors is legitimate, because the new product is Pᵀ and the total ordered error count is unchanged. The bounds

    k≤3e/b,   1+2|H_B|≤3e/c,   s≤4e/b

then give m²≤1296e²m/p+1728e³/b²≤9504e³. All factors being divided by are positive.

Finally, the exact identity

    50m²+2450t²−49(m+t)²=(m−49t)²

and t²≤4e²≤4e³ give 49n²≤485000e³≤490000e³. Hence n²≤10000e³ for every permitted input, including all small branches.

## 5. Formalization and research status

This acceptance is an independent analytic proof audit of the full frozen theorem. I did not treat the author's finite or Lean checks as substitutes for the rank, weighted Cauchy–Schwarz, or block-cancellation arguments. I have not independently replayed the compressed Agent 128 formal modules in this review, and do not claim that the full cubic graph theorem has been formalized. The previously reported formal components can be assessed separately at their exact pins.

The accepted theorem improves the unrestricted lower exponent to 2/3. It leaves the linear-versus-sublinear Hamming growth problem open and makes no assertion about equality or optimality of the constant 10000. No mathematical correction to the frozen manuscript is required.

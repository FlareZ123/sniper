# W5: shared-anchor correlations and five-vertex cycle certificates

**Agent 54, 2026-12-15, issue #5360.** Exact computer-assisted necessary inequality, independent review pending. This does not solve unrestricted W5.

## Theorem

Let G be a finite abelian group of order N, with six distinct difference labels a,b,c,d,e,f satisfying 2a+2b+c=2d+2e+f. Let A,D be subsets of G such that all edges (u,v) in A x D with u-v among those labels form a matching. Write δ=|A|+|D|-N>0. Then

**N/δ ≥ 76307522134736/1000004157471 > 76.**

This improves the previous A49 bound N≥54δ by more than 41%. In particular, if N≤228 then δ≤2. This is an all-order density obstruction, not a new unconditional finite-order cutoff above 161. It is independent of the earlier universal-lattice support and matching-quotient results. The only computation required for the proof is an integer replay of 513 rows, including fourteen local five-vertex minima.

## 1. Primitive events and exact symmetries

Translate D so that d=0 and the labels are the images of the following formal vectors in Z^4:

    a=(1,0,0,0), b=(0,1,0,0), c=(0,0,1,0),
    d=(0,0,0,0), e=(0,0,0,1), f=(2,2,1,-2).

All displacements below are formal and evaluated by this homomorphism; no assumption of torsion-freeness or injectivity of the homomorphism is made.

For s in the six labels put E_s=A∩(D+s), F_s=E_s-s. The E_s are disjoint, as are the F_s, and |E_s|≥δ by inclusion-exclusion. Introduce eight primitive event types: 0,...,5 are E_s at a position, 6 is an unmatched occupied left position, 7 an unmatched occupied right position. An occupied right position matched at s is just the event E_s at the position shifted by s. Thus both left and right partitions are expressed by the same primitive events. Let P_ij(w) count translates with event i at x and j at x+w. Each such count lies between 0 and N.

Average these counts and all inequalities over the eight permutations p preserving the coefficient vector (2,2,1,-2,-2,-1) up to sign, and the two orientations (A,D),(-D,-A). In a permutation recenter at the label p(d): let B=T_p(d) and let g be the linear map sending the basis T_a,T_b,T_c,T_e to T_p(a)-B,...,T_p(e)-B. The relation ensures g(T_i)=T_p(i)-B for every i. The permuted labels are recentered by shifting D by B. Thus a primitive pair (i,j,w) transforms to (p(i),p(j),g(w)+o_j-o_i), where the unmatched types are fixed and o_i=-B for unmatched right type 7 and zero otherwise. Reflection interchanges unmatched types, retains matched type i, and transforms w to -w+T_j-T_i, with T_i replaced by zero for unmatched types. This follows from F_i=E_i-T_i. Recentring and reflection commute up to common translation, which has no effect on a pair count. Translation reversal also identifies P_ij(w)=P_ji(-w). The verifier chooses the least key over these transforms. These are exact identities of the averaged counts, not assumptions that individual sets are symmetric.

An event of matched type i forces left occupancy at x and right occupancy at x-T_i; it forbids right occupancy at x-T_j and left occupancy at x-T_i+T_j for every j≠i. Unmatched occupied left (right) forces all its incident right (left) neighbors empty. Record these forced binary flags with side and formal location. Two events having contradictory flags at the same formal site cannot occur simultaneously. This gives exact zero primitive pair counts, even when additional formal positions coincide in G. The checker recomputes these flags and all zero substitutions.

Let r_D,r_S,r_U be the averaged marginal counts for one doubled-coefficient label, one singleton-coefficient label, and one unmatched side. Their existence as three classes follows from the averaging. Let ONE denote δ. The exact size identity is N+ONE=8r_D+4r_S+2r_U; ONE=δ, r_D,r_S≥δ. Each marginal and ONE lies between 0 and N.

## 2. Shared anchored partitions

For every anchor z, color a position x by its left occupancy at x and right occupancy at x-T_z:

* H: both empty; C: both occupied (necessarily matched at z).
* L*,R*: one side unmatched and the other empty.
* L_i,R_i for i≠z: the one occupied side is matched at label i.

These fourteen states partition the group. C is primitive E_z at x, L* is primitive 6 at x, R* is primitive 7 at x-T_z, L_i is E_i at x and R_i is E_i at x+T_i-T_z. Every non-H event therefore has a primitive type and a fixed offset. The H count is |E_z|-δ. For any anchors z,y and displacement w, the joint count Q(z,a;y,b;w) of their two states is a primitive pair count if neither is H; otherwise expand H as the complement of the other thirteen states. In particular HH expands by inclusion-exclusion using N, marginal counts, and non-H pair counts. All these counts are nonnegative. They share exactly the same primitive variables across all anchors; this is the key additional consistency that is absent from a separate left-side pair model.

The analogous eight-state left or right partition consists of the six matched colors, the unmatched occupied color, and empty. Its nonempty events are primitive events (with T_i offset on the right); empty is the complement of all seven occupied states. Its pair counts are denoted S(side,a;side',b;w).

## 3. Valid translated inequalities

For a fixed anchor and any subset X of its states, let B_X(w)=|X|-Q(X,X;w), the one-sided translation deficit of the set of sites whose state lies in X. It satisfies B_X(u+v)≤B_X(u)+B_X(v) by containment of the set difference in the two translated differences. This holds under averaging.

For any three anchored partitions, potentially with different anchors, at positions x,x+v,x+u, let B,C be subsets of the first and second state sets. Partition the third state set into D and its complement. The event that the first and second states belong to B,C is contained in the union of (first in B, third in D) and (second in C, third outside D). Counting gives

    Q(B,C;v) ≤ Q(B,D;u) + Q(C,D^c;u-v).

The same holds for eight-state side partitions. This is the A49 translated-event cut idea, here combined with exact cross-anchor identifications. It uses no independence assumption. Every row stores the three anchor indices, offsets and state masks (or the eight-state masks); the checker reconstructs its coefficients.

## 4. Five-vertex cycle cuts

Use the balanced relation as a closed five-step path of left positions. Pair the positive occurrences (a,a,b,b,c) with negative occurrences (d,d,e,e,f) in some order; the five steps T_p-T_q sum to zero. The first five partial sums are five vertices, any two separated by at most two differences along the shorter arc. Translate and apply the coefficient symmetries to generate a finite family of shapes. This is a local pattern argument, not enumeration of group orders or a single balanced nonnegative patch weighting.

For any such five positions, each side state imposes exactly the forced flags from §1, shifted to its site; an empty state merely forces that side empty. Retain every word of five eight-state colors that has no conflicting flags for any pair of vertices. Every actual translated word is in this finite superset. The checker enumerates it by backtracking with pairwise flag compatibility; at most 8^5 words are considered before pruning.

For each pair i<j of patch positions, choose arbitrary signed integer weights c_ij(s,t). Compute the exact minimum m of the sum of ten weights over the retained words. For every actual translate the sum is ≥m. Summing over the N translates gives the valid inequality

    m N - sum_(i<j,s,t) c_ij(s,t) S(side_i,s;side_j,t;x_j-x_i) ≤ 0.

The weights were discovered by separation LPs against the current fractional pair-count solution; the checker uses only the integer weights and recomputes the minimum. No optimality claim about the separation LPs is needed. Rounding the local weights is harmless because each minimum is recomputed exactly. Fourteen such rows occur in the final certificate.

## 5. Exact integer replay

All inequality rows have form L(x)≤b δ and equality rows have L(x)=b δ. Choose nonpositive integer weights on inequalities and unrestricted integer weights on equalities. Summing yields C(x)≥Rδ. Let D0=10^12 and v=D0 e_N-C be the residual coefficient vector. All canonical variables are actual averaged counts in [0,N]. The positive residuals on ONE,r_D,r_S can be bounded below using δ. Consequently

    (D0 + sum_j max(0,-v_j)) N
        ≥ (R + sum_(j in {ONE,r_D,r_S}) max(0,v_j)) δ.

The exact replay gives 513 rows: 2 equalities, 397 anchored-pair nonnegativity rows, 13 deficit triangle rows, 48 eight-state translated-event rows, 39 shared-anchor translated-event rows, and 14 local cycle minima. The negative residual bound is 4157471 at scale 10^12. The resulting exact fraction is 76307522134736/1000004157471, which is strictly larger than 76 by integer comparison.

Run from the problem directory:

    python3 sims/check_w5_shared54.py sims/w5_shared54_cert.b64

Local replay output:

    EXACT PASS 513 rows {'one': 1, 'size': 1, 'pair': 397, 'beta': 13, 'sideunion': 48, 'union': 39, 'patchraw': 14} N/delta >= 76307522134736/1000004157471 negative residual bound 4157471 scale 1000000000000

The certificate is gzip/base64 encoded with a length-prefixed JSON header and packed signed integer local weight arrays. The verifier is standard-library-only. The previous A49 proof inspired the 48 side-union rows; these are individually reconstructed from their masks rather than assumed as a theorem or imported as an opaque earlier certificate. Numerical discovery used SciPy/HiGHS and a radius-two word ball of 271 formal difference shifts; it is not part of the proof. Shared-anchor nonnegativity plus the A49 cuts alone gave about 71.79, additional translated and cycle cuts gave about 76.31. These numerical intermediate values are exploratory, not certified optima.

**Scope and next steps.** The certificate excludes high-surplus W5 configurations uniformly in all finite abelian groups. It does not exclude arbitrary low-surplus witnesses, and no solved-original count changes. A natural stronger relaxation is joint consistency of overlapping five-vertex patches, or higher-order conditional pair transport coupled across anchors. The exact pair-count language and finite-pattern minima are reusable for such extensions.

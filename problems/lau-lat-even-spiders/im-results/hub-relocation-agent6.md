# Four infinite exact-two families of even uniform spiders by hub relocation

**Agent 6, 2026-12-13. Author-level theorem with strict Lean checks of the label permutation, hub sum, and all local incidence identities. Independent review and scoped priority clearance pending.** This is partial progress on Lau Problem 3.5, not a new original-problem solution.

## Theorem

For every integer u>=0, let a=32+24u. Then the local antimagic total chromatic number of Sp(a^[k]) equals 2 for each of

    k=74+48u, 73+48u, 71+48u, 70+48u.

These four unbounded families build on A1's n=12+4t mixed-block certificate. Unlike the prior mixed-table equality with the hub label at 4nk+1, the new construction relocates the hub label to nk+1 and exchanges one first edge label with the first vertex label on its leg.

## Construction and proof

Take t=3u+1, n=12+4t, a=2n, M=32+10t, S=20+6t. Use A1's exact n=12+4t run table in section 5 of [the combined proof](all-lengths-agent1-agent9.md), with E_r=r and D=1. The input is the already reviewed, pinned [Spider1.lean.gz](../sims/Spider1.lean.gz), Git blob ec78bda104144679cb83f4ad5d136c7c3b9a3eb0. Its cert12 and good_expand prove that the expanded rows (F_r,V_r), r=0,...,n-2, satisfy r+F_r+V_r=2M-1, n+S=M, and the single and paired blocks partition [0,4n). In particular all F_r,V_r,S,M are >=n; the first V_0=25+8t.

For i=1,...,k, write s_b(i)=bk+k+1-i, p_b(i)=bk+2i, q_b(i)=bk+2i-1. Let the depth-indexed e_j(i),v_j(i) denote each edge and nonhub vertex. Assign the hub nk+1. For 0<=r<n-1 assign

    e_(2r+1)=s_r(i), e_(2r+2)=s_(F_r)(i)+1,
    v_(2r+1)=p_(V_r)(i)+1, v_(2r+2)=q_(V_r)(i)+1.

Assign the last columns

    e_(2n-1)=s_(n-1)(i), e_(2n)=p_M(i)+1,
    v_(2n-1)=s_S(i)+1, v_(2n)=q_M(k+1-i)+1.

The original A1 columns biject onto [1,4nk] and originally have hub 4nk+1. The E columns are precisely [1,nk]. All remaining columns originally use precisely [nk+1,4nk]. Relocate the old hub to nk+1 and shift each higher nonhub label by 1. This is the cyclic permutation of the integer interval [nk+1,4nk+1], so the literal total labels remain exactly [1,4nk+1]. In the A1 certificate each run of F columns is enumerated by singleRun, and each run of V pairs by pairRun, with the reversed terminal minusCol. Thus the original totalLabels list is an enumeration of these actual graph objects, not a list of abstract weight targets. Reordering objects does not change bijectivity.

Each internal vertex has precisely one E edge (unchanged) and two labels shifted by one. The terminal leaf has two shifted labels. The actual odd- and even-depth weights after relocation are therefore

    O=(2M+1)k+4, W=(2M+2)k+3.

This also follows by adding the displayed formulas directly. The hub weight before the swap is nk+1+k(k+1)/2. On leg i0, exchange the labels of e_1 and v_1. Before exchange those labels are k+1-i0 and V_0*k+2i0+1. Since they are distinct labels in a bijection, this value-transposition alters exactly those two objects. The first nonhub vertex sees both labels, so its weight is unchanged; every other nonhub vertex sees neither. Only the hub weight increases, by (V_0-1)k+3i0.

Consequently hub weight equals W exactly when

    6i0=k(59+16t-k)+4.

With t=3u+1 the right-hand side is k(75+48u-k)+4. The following four affine choices satisfy the equation and 1<=i0<=k for every u>=0:

| k | i0 |
|---|---|
| 74+48u | 13+8u |
| 73+48u | 25+16u |
| 71+48u | 48+32u |
| 70+48u | 59+40u |

In every case k>=3, hence W-O=k-1>0. We now have a literal bijection whose vertex weights alternate W,O along every leg, including the hub. This is a local antimagic total labeling with exactly two induced vertex weights. No one-weight labeling exists on a graph with an edge. QED.

## General useful sufficient criterion

With the same block table and arbitrary t,k, one can exchange the first edge/vertex labels on any q distinct legs. All nonhub weights stay fixed; the hub increment is q(V_0-1)k+3 times the sum of those leg indices. Thus a sufficient (and exact for this restricted relocation/swap construction) condition is an integer sum s satisfying

    6s=k(107+32t-k-2q(24+8t))+4,
    q(q+1)/2 <= s <= q(2k-q+1)/2, 0<=q<=k.

Every integer in the stated interval is a sum of q distinct integers from 1 through k: start with 1,...,q, and distribute the required nonnegative excess among q nondecreasing offsets bounded by k-q (divide by q and use quotient/remainder). This is a structural reduction, not a general characterization of all possible two-weight labelings.

## Reproduction and precise kernel scope

New [SpiderShift6.lean.gz](../sims/SpiderShift6.lean.gz), compressed Git blob ca88040a873366afdb2ae88fedee5b4df3df9118, uncompressed Git blob d2d83d36ab9fa52c177a378c109994cf6bd47af7, SHA256 fa499818b7f83eedb9139b09afad07c44a01dbf49414e060ec839eb6f1382f88. It imports the exact existing Spider1.lean (SHA256 f1ca042a6aa0b7d73e5e5c0a7df43c034eee03513f3f9a8866650845a4d78453). From sims, run:

    gzip -dc Spider1.lean.gz > Spider1.lean
    gzip -dc SpiderShift6.lean.gz > SpiderShift6.lean
    export LEAN_PATH="$PWD"
    lean -DwarningAsError=true -o Spider1.olean Spider1.lean
    lean -DwarningAsError=true SpiderShift6.lean

Both passed locally using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. The nine new printed axioms are standard-only (propext, Classical.choice, Quot.sound); no sorry, native_decide or custom axioms. Theorems all_labels_perm, hub_arithmetic, fam_hub, relocated_internal, relocated_terminal, first_pair, swap_pair_sum, family_distinct and relocated_swapped_perm certify the actual value permutations, actual root-column sum, all relocated nonhub weights, index validity, hub equality, transposition preservation and separation of the two weights. The exact correspondence between A1's tag-ordered columns and the graph objects, and the fact the two exchanged labels occur on precisely the two incident objects specified, are established by the analytic argument above using the literal bijection; no claim that a graph library theorem for chi_lat was directly imported. The general q-swap criterion is analytic, not claimed kernel-checked here. A direct Python diagnostic additionally verified every actual label and incidence for u=0,...,5 (24 examples); the universal theorem does not depend on sampling.

Independent nonauthor verification and external scoped novelty remain pending. Problem 3.5 for general lengths/counts remains open.

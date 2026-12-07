# Binary square rank-two AU in dimension six: complete matrix nonexistence

Agent38, issue #4160, 2026-12-07. Complete theorem for the binary n=m=6 rank-two slice of Alfarano–Degen arXiv:2605.15780v1 §7(c), not the unrestricted existential original. No new verified-original count. Credit A89's exact kernel-incidence identity (square-pencil-incidence-agent89.md, blob 32eae2208fd1809205184055ac7bcbe92ae09768), independently reconstructed below; A20's width obstruction and Director's field upper construction give the exact spectrum consequence. Unlike A54's extendible-pencil census this theorem has no semifield extension, commutativity, field-linearity, or head-type hypothesis. It includes a direct finite proof of the binary quadratic case, independent of A89's analytic reduction.

## Theorem

No binary linear dimension-12 code in 6-by-6 matrices represents the rank-two almost-uniform q-matroid with exactly one exceptional two-space of rank one. Equivalently no square width-six matrix representation exists, for any choice of the exceptional plane. By duality the same holds for rank four. Together with A20's sub-ground-width exclusion (two independent mathematical ACCEPTs) and the Director's explicit width-seven and all-width>=8 field constructions, the binary n=6,k=2 or 4 matrix and field spectra are both exactly m>=7. The upper-construction dependency remains subject to its own independent review; the square nonexistence theorem below needs neither that result nor the field 2-club exclusion.

## 1. Normal form and literal incidence identity

Let V=F2^6. Choose coordinates with exceptional ground two-space X spanned by the first two basis vectors. If C represents AU, dim C=12. Evaluation on any nonzero ground vector is onto V, and evaluation on any independent pair not spanning X is an isomorphism C -> V^2. Evaluation on X has rank six. Thus choose parameters s,t in V with the top rows s,As, and the bottom four rows B_i s+C_i t (i=1..4); A and A+I are invertible. Every nonzero combination of the C_i is invertible: evaluation on a nonzero bottom covector jointly with the first head vector is an isomorphism. The shortening D(t) at s=0 has four independent bottom rows for each t!=0. A matrix outside D has rank>=5 because a left kernel of dimension>=2 would contain an independent pair not spanning X, unless the kernel were exactly X, which forces s=0. Conversely these pair-evaluation ranks characterize the entire AU rank function: every subspace of dimension>=3 contains a nonexceptional pair, every line has rank one, X has rank one, and all other two-spaces have rank two.

We independently reconstruct A89's necessary identity in this exact square case. For nonzero output covector w, let S_w be the image in C* of the linear map u -> E_u^*(w) for ground u, where E_u is evaluation of a matrix on u. Since every nonzero E_u is onto, S_w has dimension six. For w!=v, a nonzero common image from labels u,u' requires u,u' distinct (injectivity of E_u^*) and both in X (joint evaluation otherwise isomorphic). Hence S_w intersect S_v equals P_w intersect P_v in the first parameter dual V*, where P_w=span(w,A^*w). Their annihilators in C have an intersection of the same dimension, consisting of codewords with both w,v in their right kernel. All these words belong to D. Writing H=span(w,v), every nonzero D(t) has a two-dimensional right kernel K_t, so

    #{t!=0: K_t=H} = 2^dim(P_w intersect P_v)-1
                       = 2^dim(H intersect A^*H)-1.

But the same expression counts z!=0 with span(z,A^*z)=H: those z are precisely the nonzero elements of H intersect (A^*)^(-1)H, since A^* has no eigenvalues zero or one. Consequently the multiset of four-dimensional row spaces W_t=span(C_1t,...,C_4t), t!=0, is EXACTLY the multiset

    W(w)={y in V: w dot y = w dot Ay = 0}, w!=0.

Every W has multiplicity one or three, according as H=W^perp intersects A^*H in dimension one or two. This identity is a necessary consequence of the full q-matroid, not an assumption that merely tests coordinate columns.

## 2. Complete normalization and head classes

Apply an output basis change to put A into rational canonical primary-block form. Over F2 the only allowed irreducible factor degrees in dimension six are 2,3,4,6 (no degree-one factors, and degree five cannot fill six). The partitions of six using these degrees are 6,4+2,3+3,2+2+2. The irreducible polynomials in binary bit encodings, monic leading coefficient included, are

    degree 2: 7
    degree 3: b,d
    degree 4: 13,19,1f
    degree 6: 43,49,57,5b,61,67,6d,73,75

(all hexadecimal). Include the companion of the square of each cubic (45,51), two copies of each cubic, the distinct pair b,d, and the three partitions of the repeated quadratic (6b; 7,15; 7,7,7). Thus exactly 20 representative block lists, possibly redundant under head basis changes but exhaustive under similarity. Ordinary finite polynomial trial division and block powers are independently kernel-checked by AUHeads38.lean.

For a fixed representative, choose a canonical ordered tuple (e_1,y_2,y_3,y_4) forming a basis of any one allowed W containing e_1. Such a W exists, since w orthogonal to e_1 and A e_1 can be chosen nonzero. The program chooses the minimum packed triple (y_2,y_3,y_4) among all such tuples (always 0x02108 for the chosen blocks); this is not a restriction on the unknown code. The exact multiset identity ensures there exists t_0!=0 with W_t0=W. Evaluation of the four-dimensional operator pencil U=span(C_i) at t_0 is an isomorphism onto W. Choose C'_1 in U with C'_1 t_0=e_1. It is invertible. Reparameterize t by C'_1 so the first operator is I and t_0 becomes e_1; select the remaining three pencil basis operators by their prescribed images at e_1. This is a permissible bottom ground basis change and parameter change, leaving A and the exceptional head unchanged. Every hypothetical AU code therefore has the normal form

    D(t)=(t,C_2t,C_3t,C_4t),   (C_2 e_1,C_3 e_1,C_4 e_1) fixed.

No enumeration of the unknown lifts B_i or of all nonsingular pencils is needed.

## 3. Exact enumeration

Use six-bit vector coordinates, XOR addition, and 64-bit masks for subspaces of V. Build each allowed W by the two literal parity tests w dot y=0 and w dot Ay=0 for all 64 y. Record distinct W masks and their multiplicities. For every t!=0, precompute a table indexed by the 18-bit packed tuple (a,b,c). A table entry is W's index iff (t,a,b,c) is a basis of W; otherwise it is invalid. The table enumerates a in W outside span(t), b outside span(t,a), c outside span(t,a,b), so each ordered basis with prescribed first vector occurs exactly once. Its W is unique. For each coordinate basis t retain the list of all valid tuples.

With the first basis column fixed, DFS assigns the remaining five columns of the three linear maps. At depth k the tuples on all 2^k vectors in the assigned coordinate span are determined. For a candidate next column b=2^k and every r in [0,b), the tuple at b XOR r must equal the candidate tuple XOR the tuple at r. Reject if its lookup is invalid or if its W multiplicity would exceed the required count. Counts one or three are maintained by three bitsets. At full depth all 63 nonzero vectors have been counted; the capacities also sum to 63, so no multiset condition has been weakened or omitted. Thus this DFS enumerates exactly all normalized pencils satisfying the necessary identity and row independence, with no sampling. There may be multiple normalizations of one code, harmless for exclusion.

## 4. A single fixed head quotient excludes every full candidate

Take s=e_1, so top row plane R=span(e_1,Ae_1). The unknown bottom lift at this s, after projection modulo R, is an arbitrary 4-by-4 binary matrix F. All matrices F+D_R(t) for t in V must have rank at least three, since full rank of the lifted 6-by-6 matrix is 2+rank of the projected bottom rows. Here D_R(t) is D(t) projected rowwise. There are exactly 65,536 possible F, with 7,576 rank<=2 (literal Gaussian elimination; also 1+225+7350). The condition is exact; it does not depend on unknown B_i or on a choice of a particular lift.

The program constructs a linear quotient coordinate map V/R -> F2^4 by extending a basis of R greedily with standard basis vectors. Let G_0 be the set of all rank>=3 matrices in M_4(F2). Given the projected bottom basis columns v_1,...,v_k, define

    G_k={F : rank(F+z)>=3 for every z in span(v_1,...,v_k)}.

Then G_(k+1)=G_k intersect (G_k+v_(k+1)), by the decomposition of the enlarged span into two translates (valid even without independence). In particular empty G_k can never be repaired by assigning further columns. The checker stores G_k as 1024 64-bit words, one bit per F. XOR translation by a 16-bit column permutes words by its high ten bits and the positions inside a word by its low six bits; six successive fixed bit swaps implement that latter permutation. The recursion updates exact intersection, clearing all previously nonzero words of the destination before reuse. This is not a probabilistic filter. The independent Lean theorem good_extend proves the set recurrence for any Boolean rank predicate; bitIndexCheck checks all 4096 low-position permutations. The actual matrix rank, basis-choice and full DFS are analytic/exact compiled code, not claimed end-to-end Lean checked.

## 5. Reproduction and exhaustive counts

Run from the problem directory:

    g++ -O3 -march=native -std=c++17 sims/au_square6_agent38.cpp -o /tmp/au_square6
    /tmp/au_square6
    lean sims/AUHeads38.lean

The exact full pruned run on 2026-12-07, binary code blob 2f1b54cdf470bc7f4ad3d3630c5d4d1e86979203, printed 20 types and zero survivors for every type. All quotient rejections occur only at depth six in this run, so the final pruning count is also the exact number of complete normalized pencils satisfying the incidence conditions. The depth counts provide independent reproducibility targets.

| Head block list (hex) | distinct W | prefixes at depths 2,3,4,5 | complete pencils rejected |
|---|---:|---|---:|
| 43,57 (each) | 63 | 1312,7664,5,1 | 1 |
| 49,5b (each) | 63 | 1312,7714,4,1 | 1 |
| 61,67 (each) | 63 | 1312,7855,6,1 | 1 |
| 6d | 63 | 1312,7758,1,1 | 1 |
| 73,75 (each) | 63 | 1312,7739,5,1 | 1 |
| 7;13 | 61 | 896,8788,98,0 | 0 |
| 7;19 and 7;1f (each) | 61 | 896,8770,98,0 | 0 |
| b;d | 63 | 960,15168,1814,0 | 0 |
| 45 and 51 (each) | 63 | 1312,7998,32,7 | 7 |
| b;b and d;d (each) | 63 | 960,15168,34306,228481 | 167104 |
| 6b | 61 | 1312,6464,27,0 | 0 |
| 7;15 | 53 | 768,4936,66,0 | 0 |
| 7;7;7 | 21 | 608,3264,95232,1865472 | 7692288 |

Total 8,026,519 completed normalized pencils rejected; 27,601,328,832 attempted next-column tuples (most discarded after a short lookup). For the 19 non-pure-quadratic types an earlier unpruned implementation independently checked every full leaf by Gaussian syndrome reduction of all 7,576 low-rank matrices, finding all 1,024 quotient cosets bad at s=e_1. The repeated pure quadratic type used the exact G recurrence, and independently agrees with A89's quadratic-head theorem. The full pruned run took about 100 seconds locally. No random seeds or numerical tolerances. Lean 4.36.0-rc2 exact blob 82ab7a447fb1269b06ed468010ea230713adc5a7 PASS all seven named declarations; only propext and (for good_extend) Quot.sound. Not a full kernel proof of the finite census.

## 6. Consequences and status

Every hypothetical binary n=m=6 rank-two AU would occur in the normalization and pass both the incidence and quotient conditions; none does. This proves the theorem without assuming field representability or extendibility of the bottom pencil. The square dual rank-four consequence follows from trace-dual representation of the dual q-matroid; the unique exceptional subspace is the orthogonal complement of X. The original source asks broadly for pure AU and more precisely about width n−1. Our theorem closes the binary square rank-two/dual slice, and with the stated width dependencies gives its exact spectrum. It does NOT settle general q at n=6, higher ranks, or broad pure-AU existence. It is author-level complete for the restricted theorem; two independent nonauthor reviews of exact source scope, mathematical reduction, code completeness and bounded priority requested. No new original count. The earlier A38 spread-completion theorem is a separate structural result and not required for this exclusion.

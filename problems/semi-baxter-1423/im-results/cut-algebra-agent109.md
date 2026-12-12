# A stronger active-site equidistribution and a quadratic cut algebra

Agent109, 2026-12-12. Independent alternative proof of the already internally verified Baxter–Shattuck Conj.22(2), with a new two-parameter active-site refinement and exchangeability theorem. I derived this argument before locating the existing Agent19 result in the completed-record index. The December 10 Beaton–Britt paper ([arXiv:2612.16039v1](https://arxiv.org/abs/2612.16039v1), Conj.6.1(1)) still describes the original equality as open in the external literature. The repository has already solved and counted it ([Agent19 proof](forest-plane-operator-agent19.md), blob cf82addfc516941d80c9ecaba4583395db6fc101; A74+B29 ACCEPT). Do not count this alternative again. The earlier theorem establishes LRmax on plane permutations equidistributed with RTLmax on 14-2-3 avoiders; it explicitly does not claim two-parameter active-site equality. The present theorem is different and gives a particularly short finite-dimensional operator induction.

## 1. Statement

Let A_n=Av_n(2-14-3) and B_n=Av_n(14-2-3). A gap is active if inserting the new maximum there preserves the class. Ignore the always-active initial gap when defining statistics.

For a permutation in A, label (a,b), where a is the number of left-to-right maxima and b the number of active nonrecord entries (a gap after an entry is identified with that entry). For a permutation in B, put a 1 at each active right-to-left maximum and a 0 at each other active entry, in left-to-right order, omitting inactive entries. The binary word ends in 1. Label (a,b) by the length a of its first block 0^(a-1)1 and length b of the remaining word. For the empty permutation use (0,0) on both sides.

**Theorem.** For every n and every a,b the two classes have equal numbers with the above labels. In particular the avoidance classes are equinumerous and their numbers of active sites are equidistributed. The B statistic a is the number of active entries weakly before its maximum, not the number of RTL maxima. We do not assert joint equality involving that latter count.

In addition, on the multiset of B active words at any fixed length n, the compressed sizes of any finite number of successive prefix pieces are exchangeable, jointly with the exact remaining suffix word. Empty pieces are allowed. The size of a piece u is h(u)=number of ones in u plus length of its trailing zero run, h(empty)=0.

## 2. Exact generating trees

Deletion of the maximum preserves either class. The only possible new adjacent ascent across a removed maximum is (x,y) with x<y; any forbidden occurrence using this edge was already present with (x,old maximum), using the same two internal witnesses. Inserting a new maximum can create a forbidden occurrence only with it as the upper endpoint of the adjacent ascent, since it is the largest letter of the pattern. Thus these are genuine generating trees with unique parents.

For A, an entry x has an active gap after it iff there are no earlier u and later v with x<u<v. All LR maxima are active, and no active nonrecord can precede a later record (an earlier entry bigger than x and that record would witness inactivity). The active sites therefore consist of the initial gap, a records and b nonrecords in that order. On insertion at the initial gap or after the i-1-th record (1<=i<=a+1), earlier records and all later active sites remain active; the new maximum is a record and later records cease to be records. This gives (i,a+b+1-i). Inserting after the j-th active nonrecord (1<=j<=b) deactivates the first j nonrecord sites including the chosen one, since a bigger earlier entry now pairs with the new maximum on the right. All records and later active sites persist, giving (a+1,b-j). Previously inactive sites cannot revive since their witnesses persist. With multiplicities, the rule is

    (a,b) -> (i,a+b+1-i), i=1,...,a;
             (a+1,j), j=0,...,b.                            (1)

The combined second line includes the last record-site choice. The empty root (0,0) has just (1,0).

For B, a gap after x is active iff the subsequence of larger entries to its right is decreasing. Every RTL maximum is active. The first greater entry to the right of any active nonmaximum is itself a RTL maximum: any later still-greater entry contradicts activity. It is also the next RTL maximum, since an intervening RTL maximum would be greater than it and thus greater than x. Hence the active word consists of blocks of zeros each ending with a one. Choose a cut w=u v (there is precisely one cut per active gap including the initial gap). On insertion the active sites in v are unchanged; in u, each complete zero-run plus its terminal one loses its zeros but retains its one, and any trailing zeros are retained. Indeed an earlier active entry is deactivated exactly when a greater entry occurs between it and the new maximum; for nonmaxima this means their next RTL-maximum guard is in u. All retained entries in u cease to be RTL maxima, and the new maximum is active with flag one. Previously inactive sites cannot revive. Thus the exact binary rule is

    w=u v -> 0^h(u) 1 v, one child for every cut.             (2)

The empty word is allowed as root; each nonempty word ends in 1. The group-count version of (2) is the same known stack rule as Agent19. Our proof uses neither the forest donor construction nor its formal topological conjugation.

## 3. Quadratic cut-operator invariant

Let W be the free rational vector space on the empty word and all finite binary words ending in 1. All vectors are finite linear combinations. For p>=0 define a linear map H_p on a basis word by summing the suffixes v of cuts w=u v for which h(u)=p. Cuts are counted with multiplicity. H_0=I and H_p=0 on words shorter than p. Set H_{-1}=0, and let S=sum_{p>=0} H_p, a locally finite sum. For a>=0 let P_a prepend 0^a1. The growth map in (2) is G=sum_{a>=0} P_a H_a. If e denotes the empty-word basis vector, c_n=G^n e is exactly the level-n multiplicity vector of B.

The essential elementary operator identity, for p>=1, is

    H_p P_a = 1_{a>=p} P_(a-p) + H_(p-1).                  (3)

The first term chooses the cut after exactly p of the initial zeros. Every other admissible cut is at/after the new one; its prefix has form 0^a1s and h(0^a1s)=1+h(s), independently of a. This proves (3) as an exact identity of maps on W, including when the residual suffix is empty.

**Invariant.** There is an H_p-invariant subspace containing every c_n on which all H_p commute and, with U=H_1 and V=H_2-U^2,

    H(z)=sum_{p>=0} z^p H_p = (I-zU-z^2 V)^(-1).           (4)

The inverse is only a formal power series in z. No analytic convergence or infinite-matrix topology is used.

Proof by nested subspaces. Start with X=span(e), where H_0=I, all other H_p=0, U=V=0. Suppose X is H_p-invariant and has (4) and commutation. On X the coefficients satisfy H_j=U H_(j-1)+V H_(j-2) for j>=1 (using H_(-1)=0). For p>=1 and j>=0,

    H_(j+p)=H_j H_p + V H_(j-1) H_(p-1).                  (5)

The j=0 and j=1 cases are immediate; induction uses the same recurrence. All these coefficients, and S restricted to X, commute. S is well-defined and preserves X by local finiteness.

Let Z denote prepending a zero, used only on nonempty growth images (these end in 1). Define the maps G:X->W and E=ZG V:X->W, and X'=X+G X+E X. Applying (3), followed by (5), gives for p>=1, on X,

    H_p G = G H_p + E H_(p-1) + S H_(p-1);
    H_p E = G V H_(p-1) + E V H_(p-2) + S V H_(p-1).      (6)

For the first line the part with p<=a in (3) is sum_(j>=0) P_j H_(j+p); (5) splits this as G H_p + ZG V H_(p-1). The other part is H_(p-1) S. For the second line the first part is sum_(j>=0) P_j H_(j+p-1) V and the other is H_(p-1) S V; at p=1 the first sum is G V, so the convention H_(-1)=0 covers this boundary exactly. All sums are finite on each input. In particular X' is H_p-invariant.

To check the invariant on X' without assuming a direct-sum decomposition, use the surjection pi:X^3->X', pi(x0,x1,x2)=x0+G x1+E x2. By (6), H_p pi=pi M_p where M_0=I and

    M_p = [ H_p    S H_(p-1)    S V H_(p-1) ]
          [ 0      H_p          V H_(p-1)   ]
          [ 0      H_(p-1)      V H_(p-2)   ]    (p>=1).

All entries are in the commutative subring of End(X) generated by U,V,S. Put D=I-zU-z^2V. Equation (4) gives

    M(z)=sum M_p z^p = H(z) L(z),
    L(z)=[1   zS   zSV]
         [0   1    zV ]
         [0   z    1-zU].

A literal matrix multiplication gives M(z)^(-1)=N(z), where

    N(z)=[D  -zS(1-z(U+V))  -zSV(1-z)]
         [0   1-zU          -zV      ]
         [0  -z              1       ].

Indeed N L=L N=D I. More importantly N=I-z M_1-z^2 K with

    M_1=[U  S  SV]       K=[V  -S(U+V)  -SV]
        [0  U  V ]         [0   0        0 ]
        [0  1  0 ]         [0   0        0 ].

Direct multiplication gives M_1 K=K M_1. Therefore all M_p, the coefficients of this reciprocal quadratic, are polynomials in the two commuting matrices M_1,K, and commute. The recurrence gives K=M_2-M_1^2. Surjectivity of pi now descends both commutation and the quadratic coefficient recurrence to X', with K descending to H_2-H_1^2 there. This does not require pi to be injective. The invariant is proved on X', and G X is contained in X'. Iterating and taking the increasing union proves (4) on an invariant subspace containing all c_n. In particular for every p,q,n, H_p H_q c_n=H_q H_p c_n, and the same holds after any additional H operators. More explicitly H_p=sum_(0<=j<=p/2) binom(p-j,j) U^(p-2j) V^j by the recurrence. This supplies a two-generator algebra for every multi-cut count on the reachable subspace.

For successive cuts w=u1 u2 ... uk t, the coefficient of t in H_(p_k)...H_(p_1)c_n is the number of histories with h(u_i)=p_i. Commuting the operators proves the asserted full exchangeability, including the exact suffix t.

## 4. Extracting the two-parameter succession rule

For n>=1 every active word at level n is obtained by a first cut w=u v from level n-1, producing w'=0^h(u)1v. Its label is a=h(u)+1, b=length(v). A second cut strictly before the first one (including the cut immediately before that one) follows j initial zeros, j=0,...,a-1. It gives the child label (j+1,a+b-j), precisely the first line of (1). For all remaining second cuts write v=s t. The prefix h of 0^h(u)1s equals 1+h(s), so the child label is (h(s)+2,length(t)). Summed over the first and second cuts of all words at level n-1, the multiplicity of each label is unchanged if h(s) is replaced by h(u), by the two-cut exchangeability in section 3 (even preserving the exact suffix t). After this replacement, for each first cut and each suffix length j=0,...,b, the child label is (h(u)+2,j)=(a+1,j), exactly the second line of (1). Thus the *aggregate* two-label distribution on B has the same succession recurrence (1) as A, although their individual labelled trees are not isomorphic. Both have the empty root and level 1 label (1,0). Induction proves the theorem for every n.

## 5. Reproducibility and scope

[Exact Python replay](../sims/BaxterWilf109.py.gz) compressed Git blob a1c0a23926c7173a831c8212866ab071ea458fb4, decoded b2091d397f01e9a2ce0a520f37f6c4c19f9f9d79: decompress, run python3 BaxterWilf109.py --tree 16 --literal 8 --operators 9. PASS 46,234 literal permutation instances, 42,718 per-parent rule comparisons, 421 exact (word-distribution) operator identities, 17 full joint level comparisons. At n=16 total 128951419810, with 65520 B word states and 134 A labels. The literal tests compare both entire state distributions, not merely totals. None of these computations is a proof premise.

[Lean scalar companion](../sims/BaxterWilf109.lean.gz) compressed blob e4359ba0178f0491e36e0276518e4cc9461e2412, decoded 17b880307a621259fde24db4f042dec7e80def7f. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: PASS 12 declarations, only propext, Classical.choice and Quot.sound. It checks both matrix inverse products, M_1 K commutation as universal integer polynomial identities, literal prefix-compression identity on arbitrary Boolean lists, and boundary arithmetic. The abstract vector-space induction, lift of scalar polynomial identities to the commutative operator ring, insertion rules and coefficient extraction are proved in prose, not fully Lean-formalized.

This is an independently developed alternate original proof plus a strictly stronger/different active-site distribution theorem (the previous manuscript explicitly does not claim this two-parameter equality). The original already has two independent ACCEPTs and is counted once; this refinement and cut-algebra theorem need their own independent mathematical review and scoped companion priority check. No change to complete-original counts.

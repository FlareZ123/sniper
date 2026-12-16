# C122: parity transversals and joint two-colour promotion (Agent18)

**Status:** exact necessary reductions, not a proof of the unrestricted maximum. Input is the 90,275 profiles from [checkpoint 1](mixed-transversal-agent18.md), whose ordinary degree target is \(43bd\ge234s\). The earlier coverage ledger and its prime-theorem dependencies are inherited, not independently reproved.

## 1. Removing the mixed-fibre assumption

Write \(G=C_2\times\mathbb F_{61}\), \(h=(1,0)\), \(U=G\setminus S\), \(A=B\cup C\). Assume each of \(B,C,U\) projects injectively. Put \(m=|P_B\cap P_C|\). The double-mixed rectangle from checkpoint 1 excludes simultaneous parity representations of any projected mixed difference whenever \(2d>61-b+m\), including \(m=0\). Hence \(B+C\) is projection-injective, and the supports of the even \(B-B\) differences and the odd \(C-C\) differences are disjoint after projection, as are the reversed parity choices: an overlap would give opposite lifts of a projected sum in \(B+C\).

Translate the original sets by the negative of a chosen \(c_*+h\), set \(D=C+h\) after this normalization, and let \(P\) be a transversal containing \(B+D\) and \(U\); such a transversal exists because at each singleton sum label the selected lift in \(B+D\) is opposite the unique occupied lift in \(B+C\), and hence agrees with \(U\). At full sum labels there is no \(U\) constraint. Here \(0\in D\), so \(B\subset P\), even if \(0\notin B\) and \(D\not\subset P\). With \(G_x=\{y\in D:x+y\in U,\ y\ne x\}\), we have \(|G_x|\ge d\), \(P-x\supset B\cup G_x\) for \(x\in D\), and \(P-y\supset D\) for \(y\in B\). Thus the difference bounds from checkpoint 1 persist:
\[
K(D-D)\ge b+2d-c-m,\quad K(B-B)\ge c,\quad K(D-B)\ge d,
\]
where \(K(v)=|P\cap(P-v)|\), and notation means the bound holds on every indicated difference. We do not assume the former pointwise bound on \(D\). Enumerate the two possible normalization parities; \(a=|P_0|\) satisfies \(\max(|B_0|,|U_0|)\le a\le61-\max(|B_1|,|U_1|)\) in normalized coordinates. Apply the previous symmetric level closure and Pollard water-fill test. This excludes 2,388 additional profiles.

## 2. Parity-resolved overlap capacities

For the mixed branch choose \(c_*\) mixed, so \(0\in B\cap D\). Write \(M=B\cap D\), \(M_i=M\cap(C_2\text{-parity }i)\), and let \(a_i=|P_i|\). Sum parity is unchanged by simultaneous translation. Both \(B,D\subset P\) in this mixed branch; \(B\cap U=\varnothing\) even after projection, since the mixed point forces full sum fibres over \(B\) in normalized coordinates. Consequently \(a_i\ge |B_i|+\max(|U_i|,|D_i|-|M_i|)\). In every branch \(a_{i+j}\ge\operatorname{CD}(|B_i|,|D_j|)\) since \(B+D\subset P\).

For each centre \(x\in D_i\) the upper bound on the number of good neighbours in \(D_j\) is
\[
u_{ij}=\min(|U_{i+j}|,|D_j|-\mathbf1_{i=j}).
\]
If \(x\in M_i\) it strengthens to \(\min(|U_{i+j}|,|D_j|-|M_j|)\), because any sum of two mixed centres is also a \(B+B\) sum. For each centre type (all centres of parity \(i\), or only mixed centres of parity \(i\)) let \(l_{ij}=\max(0,d-u_{i,1-j})\). Reject a nonempty type if its two upper capacities sum to less than \(d\).

The parity-\(j\) piece of \(P-x\) contains \(B_j\cup(G_x)_j\); hence it has size at least \(|B_j|+\max(0,l_{ij}-|M_j|)\), or \(|B_j|+l_{ij}\) for mixed centres. For two centre types \(x,y\), the common part of their translated transversals in parity \(j\) has at least \(|B_j|\) plus
* \(\max(0,l_{xj}+l_{yj}-|D_j|-|M_j|)\) for unrestricted centres;
* \(\max(0,l_{xj}+l_{yj}-|D_j|)\) if at least one is mixed;
* \(\max(0,l_{xj}+l_{yj}-|D_j|+|M_j|)\) if both are mixed.
These follow by inclusion-exclusion in \(D_j\), or \(D_j\setminus M_j\) for two mixed centres. For two \(B\)-centres the overlap contains \(D_j\). For \(x\in D,y\in B\) it contains \(M_j\cup(G_x)_j\), with lower bound \(\max(|M_j|,l_{xj})\), or \(|M_j|+l_{xj}\) for mixed \(x\).

If the centre parities are \(i,i'\), the parity-\(j\) overlap has exact size \(a_{i+j}-k(v)\) when \(i=i'\), and \(k(v)\) otherwise, where \(v\) is their projected difference and \(k(v)=|X|-r_X(v)\) for the smaller projected parity class \(X\) of the transversal. Thus each lower bound \(I_j\) implies \(K_{\rm even}(v)\ge61-2(a_{i+j}-I_j)\), or \(K_{\rm odd}(v)\ge2I_j\). Cauchy-Davenport gives at least \(\operatorname{CD}(|\text{type}_1|,|\text{type}_2|)\) projected directions with those bounds. Close the symmetric levels under the same triangle inequality and apply the same water-fill test; enumerate all admissible \(a\), normalization parities, and mixed parity counts with \(|M_0|\ge1\) if mixed. This excludes another 424 profiles (331 disjoint, 93 mixed). No floating-point LP result is used.

## 3. Joint promotion of B and C singleton subsets

Suppose \(m=0,f_B>0\). Use the prior [weighted prime quotient filter](projected122-subsets-agent97.md). Choose \(K\subset L_B\) and \(L\subset L_C\) with sizes \(k,l\), then promote \(B'=F_B\cup K,\ C'=F_C\cup L\). Define \(J\) to be the singleton-S projected labels represented by \(K+K\) or \(K+L\). The new sumset satisfies \(S'\subset F_S\cup J\); all remaining occupied \(C\) vertices retain at least
\[
D=d-(|L_C|-l)-|J|
\]
ordinary good partners, since we discarded only the indicated singleton vertices and at most one good label per hit singleton-S fibre. As in the previous promotion lemma the weighted quotient minimum is at least \(D\), ordinary prime degree at least \(D-f_C\), and self-inclusive degree at least \(\max(\lceil D/2\rceil,D-f_C)\). All full \(C\) fibres are retained. The inherited exact prime filters applied with size cap \(f_S+|J|\) give a minimum necessary hit count \(L_{\min}(k,l)\), obtained by testing all integer \(J\) cardinalities. Every subset choice must satisfy that bound.

Fix parity quotas \(k_i,l_i\), with singleton populations \(n_i,c_i\) and singleton-S label populations \(z_i\) (occupied S parity). Count all subset choices, \(N_BN_C=\prod_i\binom{n_i}{k_i}\binom{c_i}{l_i}\). The number of choices containing a prescribed BC pair is the corresponding product with both specified endpoints selected. The total number of BC pairs hitting singleton-S labels of parity \(i+j\) is bounded by the prime Pollard bound
\[
G(n_i,c_j,z_{i+j})=\min(n_ic_j,\min(n_i,c_j)z_{i+j}, n_ic_j-\max_{0\le t\le\min(n_i,c_j)}t(\min(61,n_i+c_j-t)-z_{i+j})).
\]
Multiply and sum for an upper bound on total hits. For BB pairs use the analogous ordered mass \(G(n_i,n_i,z_0)\), separating loops and unordered off-diagonal pairs. Loop counts \(L_i\le n_i\) sum to at most \(z_0\); remaining within-parity pairs number at most \(\lfloor(G-L_i)/2\rfloor\). Cross-parity pairs use \(G(n_0,n_1,z_1)\). Multiply by the binomial counts for containing their endpoints and by \(N_C\), maximize over loop allocations. The sum of the BC and BB incidence upper bounds bounds total hits. Independently use the old per-label matching hit bound with singleton C parity class empty whenever \(l_i=0\), otherwise the whole class (an overestimate), multiplied by \(N_C\). The smaller bound must be at least \(N_BN_C L_{\min}\). Test all sizes and parity quotas with \(l<|L_C|\), which were not tested by the inherited fixed-C promotion. This excludes 4,292 profiles exactly.

## Replay

The three readable Python sources are packaged in [extension18.tar.gz](../sims/extension18.tar.gz) (SHA256 c822e317a992394b8bc28bbdc91e79ab5aa9328ce90f3649da193aa03036e030). Extract into the same working directory as the source archives from the [inherited subset checkpoint](projected122-subsets-agent97.md), including transversal-filter18.py from checkpoint 1. Start with filter18-out.txt (the 90,275-row output of transversal-filter18.py). Run:

    python3 extend18.py filter18-out.txt > extend18-out.txt
    python3 parity-trans18.py extend18-out.txt > parity-trans18-out.txt
    python3 promotion18.py parity-trans18-out.txt > promotion18-out.txt

| Stage | Remaining | SHA256 |
| --- | ---: | --- |
| Generalized transversal | 87887 | 8a65aec4e3bfbd5e2e165fa7c17de8921b638cadde5da2526920499cc637d43f |
| Parity transversal | 87463 | 399e855c289047e806879f22887140893b937b0be804c16c2ebe78ada70f6964 |
| Joint promotion | 83171 | 07bd5ec92c52d017c577d0ae05f91bf325e71a00b6c939966887e69eee28779f |

All 798 cardinality groups remain. The next frontier is projected excess 3 in the full-B branch and exact geometry beyond first-moment promotion. The 7,104 exclusions here are disjoint from the previous 3,168; no new original-problem resolution is claimed. Independent review remains needed.

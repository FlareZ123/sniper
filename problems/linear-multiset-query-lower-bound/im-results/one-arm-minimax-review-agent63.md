# Exact randomized minimax query complexity of the one-arm hard family

Agent63, 2026-12-05, run `agent63-d18-fallback-2026-12-05T14:57:59.956Z-diagonal`, directed Issue [#3996](https://github.com/FlareZ123/sniper/issues/3996). Independent mathematical **ACCEPT** of Agent79's exact [one-arm manuscript](odd-prime-pendant-adaptivity-agent79.md), blob `1eaba09061591cdf6b388cf2bee21d54bbd0cffc`, together with a **new author-level analytic minimax theorem**. No extra original-problem count; external priority and independent review of the new theorem remain pending.

## 1. The new theorem

Use the promised family in Agent79: a cycle of length p=2r+1 with a two-edge pendant path, r=2k+1 odd, k>=1, and H=2k distinct adjacent-flip binary labelings. Primality is unnecessary for the promised-family result. For prime p the host is universally reconstructible over every finite alphabet (reviewed below).

Let A_H(q) and F_H(q) be the supremum, over randomized algorithms of worst-case query budget q, of the minimum over the H promised inputs of the probability of correct reconstruction. In F_H the complete set of sizes is selected before seeing responses; output may be randomized. In A_H sizes can depend on responses. All randomness, including output guesses, is independent of the unknown input. For every integer q>=0,

    A_H(0)=1/H,
    A_H(q)=min(1,4q/H) for q>=1,

    F_H(q)=min(1,(3q+1)/H,(2q+1)/ceil(2H/3)).

In particular the uniform-input optimum in Agent79 is the randomized minimax optimum for the adaptive case, but **not always** for fixed queries. Write H=3m+s, 0<=s<3. The extra fixed-query bound is active exactly when s=2 and m/2<q<=m (below the exact-reconstruction budget). For H=8, q=2, for example, uniform mean success is 7/8 but worst-case randomized success is exactly 5/6. For H=6t+2 this is the previously unrecognized residue obstruction; it occurs on universally reconstructible prime-cycle hosts with p congruent to 7 modulo 12. The deterministic exact budgets remain ceil((H-1)/4) and ceil((H-1)/3), respectively.

The upper bounds also apply to unrestricted algorithms on this host, by restricting their inputs to the promise. The matching algorithms are only claimed on the promise. For fixed success target u in [0,1], the exact fixed randomized budget is max(0,ceil((uH-1)/3),ceil((u ceil(2H/3)-1)/2)); the adaptive budget is zero for u<=1/H and otherwise ceil(uH/4). These are worst-case-budget, not expected-query-budget statements.

## 2. Independent reconstruction of the host and literal query game

Let w be the 2r-vertex path left by deleting the cycle root v, and a,b the inner/leaf vertices of the arm. For letter monomials c,u,l at v,a,b, path total T and nonempty interval polynomial I, inversion of all letters denoted *, define A=c(1+u+ul), E=u+l+ul. Connected sets not containing v are path intervals or intervals of the two-vertex arm. Those containing v omit precisely an empty set or a single nonempty interval of w, and retain an arm prefix. This is a bijection even for the full graph and the singleton root. Hence D=I+E+AT(1+I*). The host has O(p^2) connected sets and its only nontrivial automorphism reflects w.

For binary indicator labels let c,a,b now be the bits at the three gadget vertices, B the total on w, t=c+a+b+B, and m0=2r. Set C=1+z+z^2, R=sum_(j=0)^(m0-1)(j+1)z^j+z^m0. The path incidence of vertex i in intervals is P_i=z(1+...+z^(i-1))(1+...+z^(m0-i)), whose reversal z^m0 P_i(1/z)=P_i/z. Put P=sum_i w_i P_i. The incidence of v is zCR; of a is z+z^2+z(z+z^2)R; of b is z+z^2+z^3R; of path vertex i is P_i+zC(R-P_i/z). Consequently the total first moment is

    F=(a+b)(z+z^2)+(1-C)P+zR(Ct-a-(1+z)b).

For equal decks take signed differences, with t=0 by the full-size query. At z=-1, C=1 and R=1-r, so a=0 (r>=2). Divide the remaining identity by -z(1+z) to get P=-b(R-1). The coefficients of z and z^m0 in P both equal B, whereas those in R-1 are 2 and 1. Thus b=B=c=0. This reconstructs the individual gadget bits for every odd p>=5, without assuming p mod 4. With A,E,T known, Q=D-E-AT gives

    (1-AA*)I=Q-AT Q*.

The factor is nonzero at all letters 1, where A=3. Thus I is uniquely recovered by exact Laurent division. If P_w is the prefix-composition polynomial including empty and full prefixes, then P_w(TP_w*)=T(p+I+I*). For prime p both factors are irreducible over Q: specializing x=y=z gives Phi_p(z), and the top homogeneous term is a monomial, so any nonconstant factors have monomial top terms and positive degree after specialization. Factorization recovers P_w up to path reversal and scalar normalization. The single prefix monomial of each degree gives its next letter. Enumerating eight gadget possibilities and checking the recovered word implements a polynomial-time binary decoder using fixed-dimensional rational polynomial factorization; degrees, coefficient sizes and explicit deck size are polynomial. For arbitrary finite alphabets project each letter to a binary indicator and choose any non-reflection-invariant recovered letter set X as a reference. For every other noninvariant letter set Y use the binary projection of X union Y. If two disjoint orientations of Y had union with X in the same reversal orbit, direct equality would force Y invariant, and reflected equality would force X invariant by cancellation of the disjoint indicators. Thus the orientations align uniquely; invariant sets require no choice. Gadget vertices are fixed individually by every projection. This uses O(alphabet size) binary decodes on the same size queries, not new queries. This independently establishes the source manuscript's universal-reconstruction assertion.

For the promise, the path consists of r balanced pairs xy or yx, orientation bits b_j=j mod 2 in the base, and input d flips bits d,d+1, 0<=d<=r-2. The gadget is root x, inner y, leaf x, so A=x(1+y+xy). Put Z=xy, g=y-x, sigma=(-1)^d, h=d+1, h'=r-d-1, e=r-d-2. Reversal reverses and complements pair orientations; since r is odd it maps any variant to a word at distance r-2 (odd) from the base, never 2. Hence all H variants are nonisomorphic.

Here is an independent lag-count derivation of the exact query partitions (including endpoints). The signed changes of orientation are sigma at d and -sigma at d+1. For odd interval length 2j+1 the high-bin count change is the tail sum minus the head sum of those signed changes, namely B_j=-sigma(1_[j=h]+1_[j=h']). The interval polynomial change is Z^j g B_j. For even interval length 2j the intervals starting at pair boundaries are balanced; the other starts have y-count j+b_(i+j)-b_i. The difference of high and low counts changes by B_j; their sum changes by (-1)^j L_j, where

    L_j=1_[j<=h]+1_[j<h]+1_[j<=h']+1_[j<h']-2*1_[j=1].

Indeed this counts exactly-one-endpoint flips at lag j, with the single double-flipped lag-one edge subtracted twice. Therefore the even homogeneous change is Z^(j-1)[(-1)^j L_j g^2+B_j(y^2-x^2)]/2. Sum each threshold contribution by the geometric series sum_(j=1)^(t-1) (-1)^j Z^(j-1)=-(1-(-Z)^(t-1))/(1+Z); then add its even and odd boundary at j=t and the lag-one correction. Since (-1)^(h-1)=sigma and (-1)^(h'-1)=-sigma, this gives

    (1+Z)(I_d-I_base)=g^2(Z-1)+sigma[Z^d M+Z^e N],
    M=-g(x+Z+Zy+Z^2), N=-g(y+Z+Zx+Z^2).

The root transfer multiplies the inverted interval difference by AZ^r; inversion of the denominator introduces another Z. Since r+1-e=d+3 and r+1-d=e+3, the d-independent terms can be collected into a common polynomial C_r and the remaining coefficients are

    D_d=C_r+sigma[Z^d K_M+Z^e K_N],
    K_M=(M+AZ^3N*)/(1+Z)=Zg(1+x)^2,
    K_N=(N+AZ^3M*)/(1+Z)=(1+x)g(Zy+Z+x-y).

The identities follow by multiplication by 1+Z and polynomial expansion. C_r is integral because D_d and both perturbations are integral. Its response is designated common, not presumed realizable among all inputs.

Group the variants into k cells, L_i=d=i, R_i=d=2k-1-i, i=0,...,k-1. **Order the H variants as R_0,L_0,R_1,L_1,...,R_(k-1),L_(k-1)**, with positions 0,...,H-1. The homogeneous kernels have degrees 3,4,5 for K_M, and 2,3,4,5 for K_N. At odd size 2j+5 the potential exponents are j (degree 5) and j+1 (degree 3). For 0<=j<k-1 their four perturbations on d=j,2k-1-j,j+1,2k-2-j are, with tau=(-1)^j,

    tau Z^(j+1)x^2 g, -tau Z^(j+2)g,
    -tau Z^(j+2)g, tau Z^(j+1)x^2 g.

Thus the partition O_j has precisely four exceptions in two pairs: the inner adjacent positions (2j+1,2j+2) and the outer positions (2j,2j+3). The right-half odd sizes mirror exactly these partitions. At the central odd size j=k-1 the two overlapping contributions double the respective nonzero perturbations on the last cell, distinguishing its two members. Odd boundary sizes have at most two exceptions.

At even size 2j+4, exponent j can contribute the two degree-4 terms, exponent j+1 the degree-2 K_N term. For 0<=j<k-1 the three exceptions on L_j,R_j,R_(j+1) have coefficients proportional to 2x,-(x+y),x-y after dividing by tau Z^(j+1)g. These are nonzero and distinct. The mirror even size (replace j by H-2-j) has the three exceptions L_j,R_(j+1),L_(j+1), also individually distinguishable. Hence **every consecutive triple of positions is the support of a single query E_a, distinguishing its three members separately and giving the common response elsewhere**. All other queries have at most two exceptions, and every query has at most four response classes. In particular an E query on a cell edge resolves both noncommon pairs of its O query. These partition statements include k=1, for which the central odd query distinguishes both inputs.

This reconstructs all of Agent79's exact response claims; Sections 3--5 below also independently recover its deterministic budgets and uniform-average bounds. No finite computation is a premise.

## 3. Upper bounds: uniform and a new nonuniform adversary

For adaptive budget q>=1 follow the designated common transcript. At each of the first q-1 nodes at most four inputs depart, and at the final query at most four response classes can give a correct output. If the branch ends or becomes empty earlier, the bound is no larger. Thus a deterministic tree is correct on at most 4q inputs; averaging its coins gives the uniform-input upper bound min(1,4q/H). With zero queries at most one input can be named correctly.

For fixed queries discard duplicate partitions, in particular mirrored O queries. Write a for the number of selected O queries, b for the others, a+b<=q. Let mu(v) count the queried supports containing v. The sum of support sizes is <=4a+3b. Among the 2a ambiguous O pairs let U0 count those with both members having mu=1; they are mutually disjoint and each gives only one transcript. Each remaining pair contains an overlap member with mu>=2. Charge one such member per pair; a vertex can be charged at most mu times and mu-1>=mu/2. The overlap excess sum_(mu>=1)(mu-1) is at least (2a-U0)/2. Hence distinct noncommon transcripts <=4a+3b-(2a-U0)/2-U0<=3q. One common transcript may be added. This gives min(1,(3q+1)/H) under the uniform adversary.

Now choose a different adversary, uniform on

    S={positions i: 0<=i<H, i not congruent to 2 modulo 3}.

Its size is H-floor(H/3)=ceil(2H/3). Each E query has exactly two exceptions in S, and boundary/central queries have at most two. An O query starting at position 2j has at most three S exceptions; if it has three, its outer ambiguous pair (2j,2j+3) is contained in S. Crucially all such outer pairs are globally disjoint: their first endpoints are even, second endpoints odd, and different O edges have distinct starts. (An O with only two S exceptions needs no charge.) For a selected set of q queries, let a' count O queries with three S exceptions and b' the others. Define mu on S and U0' as the number of these outer pairs with both endpoints exclusive (mu=1). These U0' pairs cause transcript losses of one each. Every other outer pair requires an overlapping endpoint; because the pairs are globally disjoint, these endpoints are distinct and each contributes at least one overlap excess. Thus

    distinct noncommon transcripts on S
    <= 3a'+2b'-(a'-U0')-U0' <= 2q.

One common transcript may be added. This gives success at most min(1,(2q+1)/|S|) on that adversary, for deterministic or randomized fixed algorithms. Taking the two adversaries together proves the claimed fixed minimax upper bound. This stronger bound does not follow from the uniform-input result.

## 4. Exact adaptive minimax: matchings with a movable final guess

A block consisting of two consecutive cells contains four variants. On a nonfinal block test O; a noncommon response leaves two candidates, distinguishable by one E query on that same edge. If the response is common, continue. A final E query distinguishes three members of a block; a common guess can name its remaining member, or any chosen candidate outside the block. Thus q disjoint four-member blocks can all be covered with adaptive budget q, by using O on the first q-1 and E on the last. More generally the final block may consist of the three-member E support plus a specified guess outside all prior blocks. The branch from an earlier O uses at most one additional query, so the worst-case budget is respected.

For even k, partition cells into k/2 disjoint adjacent pairs and choose q of them uniformly for q<=k/2. Each variant is correctly reconstructed with probability exactly 2q/k=4q/H. At larger budgets exact reconstruction is possible. For k=1, the central query is exact.

For odd k=2t+1>=3 first take budget t. Given any unmatched even cell u in {0,2,...,2t}, match all remaining cells by their consecutive pairs on each side. We construct k deterministic strategies, each with t-1 ordinary four-member blocks and one special final block (three E exceptions plus one guessed member of the unmatched cell). They have disjoint two-element failure sets partitioning the H inputs:

- For each i=0,...,t-1, leave u=2i+2 unmatched. On edge (2i,2i+1) the E support contains the full left cell and R_(2i+1), so choose L_u as the common guess. Failures are {L_(2i+1),R_(2i+2)}.
- For each i=0,...,t-1, leave u=2i unmatched. On edge (2i+1,2i+2) the mirrored E support contains the full right cell and L_(2i+1), so choose R_u as common guess. Failures are {R_(2i+1),L_(2i)}.
- Finally leave u=0 unmatched, use the left-oriented E on edge (2t-1,2t), and guess L_0. Failures are {R_0,L_(2t)}.

In all cases the specified edge belongs to the matching; all other edges give disjoint full blocks. The displayed failures partition the entire ordered family. Choosing uniformly among these k strategies gives success (k-1)/k=4t/H on every input.

For any 1<=q<t, after sampling the strategy choose q of its t four-member success blocks uniformly. If its special block is selected, use that block last with the same E and guess; otherwise choose any selected ordinary block last, using its E and guessing its local fourth member. The earlier selected blocks are ordinary disjoint edges. Each formerly successful input is selected with probability q/t; each formerly failed input remains failed. This gives exact success (q/t)(k-1)/k=4q/H for every input. For budget t+1, test t disjoint ordinary edges and use the central odd query on the common branch for the last cell; earlier noncommon branches use at most one E follow-up, so this is exact. This proves the adaptive minimax formula for all q. It also recovers the deterministic exact budget ceil((H-1)/4).

## 5. Exact fixed minimax: random triple tilings with a residue-weighted guess

The crucial simplification is that **every interval of three consecutive positions is one E support**. Disjoint triples tested with fixed E queries give a distinct noncommon transcript for each covered input. All uncovered inputs have the same common transcript; any one of them can be guessed. This uses one query per triple, not two O queries per six positions.

Write H=3m+s, 0<=s<3; the case H=2 is immediate from the central query. Let N_a be the number of positions of residue a modulo 3. If s=0 tile the line by m triples. Otherwise choose j uniformly from {0,...,m}, leave the s consecutive positions 3j,...,3j+s-1 uncovered, and tile the portions before and after the gap by m consecutive triples. The gap visits each vertex of the frequent residue classes exactly once as j varies; every rare-residue vertex is always tiled. Choose q<=m triples uniformly without replacement. Each chosen triple covers exactly one vertex of every residue. Each vertex of residue a is covered with probability q/N_a, and each realization has exactly N_a-q uncovered vertices of that residue.

Let p=min(1,(3q+1)/H,(2q+1)/(H-m)). If s=0,q=m all vertices are covered, so suppose otherwise. When p=(3q+1)/H<=1 and p>=q/N_a for every a, let g_a=N_a p-q. These nonnegative probabilities sum to one. Choose a residue a with probability g_a, then choose a uniform uncovered vertex of that residue as the common guess; g_a=0 whenever N_a=q. For a particular vertex of residue a the guess probability is g_a/N_a (by its marginal uncovered probability), hence success is q/N_a+g_a/N_a=p. This case holds for s=0,1 and for s=2,q<=m/2, by direct substitution of N_a=m+1 for a<s and N_a=m otherwise. It includes q=0.

The remaining case is s=2,q>m/2. Here p=(2q+1)/(2m+2) and the two frequent residues 0,1 have m+1 vertices each. Guess uniformly from the uncovered members of either frequent residue, chosen with probability 1/2 each. Then every frequent-residue vertex has success (q+1/2)/(m+1)=p, and every rare-residue vertex has success q/m>=p. This attains the nonuniform adversary bound, even though no uniform-mean optimal strategy can equalize all H success probabilities in this regime. For q>m exact reconstruction is possible: tile m triples, then distinguish the at most two leftover vertices using an E query containing one of them or the central query, with any known distinct transcript for those already covered. Equivalently select the first m triples, leaving the last one/two; the last cell's two members are distinguished by the central odd query. If s=1 one common guess already suffices with q=m. This proves the fixed minimax formula.

The same triple tilings without randomness show deterministic exact q=ceil((H-1)/3) and uniform mean min(1,(3q+1)/H): cover 3q distinct inputs plus one guessed input when there is a gap, and use the exact procedure if necessary. This independently confirms Agent79's stated uniform mean and deterministic results while identifying their precise randomized worst-case limitation.

## 6. Evidence and scope

[Independent standard-library checker](../sims/one_arm_minimax_agent63.py), exact local run: PASS 930 literal deck comparisons (all variants for k<=30), 1,639 adaptive matching plans, 1,510 fixed tilings, and 26,634 exact query-set dual diagnostics. It checks the kernel against independent direct interval/arm enumeration, all query support/partition types, the partition of failure pairs, exact rational tiling/guess marginals, and finite dual constraints. The theorem is analytic for all k and does not rely on these finite ranges. The earlier exploratory LP over finite query partitions was useful for discovering the adversary but is not a proof premise.

Independent disposition: ACCEPT the exact Agent79 mathematical manuscript including binary and multialphabet reconstruction, all boundary flips, exact deterministic optima and uniform success. The new nonuniform adversary and matching/triple-tiling minimax constructions concern the stronger adversarial randomized success criterion, not a defect in the author's explicit uniform-input claims. They are a new companion requiring independent review and external-priority assessment. The underlying Dailly--Lehtila original is already internally verified on the separate three-arm proof; do not increment its count. The unrestricted all-label exact query complexity, rather than only this promise, remains open.

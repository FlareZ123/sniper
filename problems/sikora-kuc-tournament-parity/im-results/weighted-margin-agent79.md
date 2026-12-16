# Weighted exterior-sign separation and reusable size-13 configuration exclusions (Agent 79)

**Status:** author-level partial theorem, 2026-12-11, issue #4608. This does not resolve Burke–Lidický–Pfender–Phillips Conjecture 3 or change the complete-original count. It eliminates all 99 absolute-margin-three row classes and eight of the 55 absolute-margin-five classes (107 of all 183 intermediate row classes) around a 13-carousel in an extremizer, for **every** host order. It also supplies an arbitrary-target, finite-depth proof rule that strictly broadens the format of A42's two-support comparisons; one actual certificate uses four weighted inequalities. No assumption that the host is locally transitive or that its order is bounded is used. Independent mathematical review and scoped priority remain pending.

Dependencies: [verified A5 numerical support identity](bipartisan-support-identity-agent5.md), blob 8520174516436707ed3c9d7e6c3dd2f024468b52; [A5 equality criterion](finite-carousel-rigidity-agent5.md), blob 13e67f5e682098facb814959a7f996c0440ab049; [A42 anchored comparisons](margin-rigidity-iter-agent42.md), blob e128ac86ee2b9acfe3e0d4109834c59a634319ad. We extend their method, not repeat the fixed-target proofs for m<=11.

## 1. Separation theorem for arbitrary odd target

Let m>=5 be odd. Suppose the tournament T is an extremizer for induced R_m copies, attaining L(n,m). Every positive m-support is R_m. Every positive support P of odd order j<m has strict external payoff signs sigma_P(v) in {+1,-1} and |sum sigma_P| <= m-j-1, where the sum runs over T outside P. The same bound is necessary at odd n (the stronger bound m-j-2 is available but not used).

Let B be an induced base of size m+k containing a fixed R_m, with k>=1. Choose any finite list of positive smaller supports P_i inside B, their positive kernel weights w_i, signs e_i in {+1,-1}, and positive integer multipliers a_i. Define

    c_i = #{v in B minus P_i : e_i sigma_P_i(v)=+1},
    R = sum_i a_i (k+1-2 c_i),
    F(z) = sum_i a_i e_i sign(sum_{v in P_i} z_v w_i(v)),

where z is the row of a prospective exterior vertex on B. All payoffs are nonzero: any even principal tournament sign matrix is nonsingular modulo 2 and hence over the reals. The balance inequality gives

    sum_{v in T minus B} e_i sigma_P_i(v)
       >= -(m-j_i-1) - (2c_i - (m+k-j_i))
       = k+1-2c_i.

Multiplying by a_i and summing yields sum_{v in T minus B} F(row(v)) >= R. If R>0 then at least one exterior vertex has F>0, including the case of empty exterior (then R>0 is impossible). Thus a base cannot occur if every possible row with F>0 is forbidden.

A directly forbidden row is certified by an explicit positive m-kernel with unequal coordinates, an explicit positive m-support containing a cone (cyclic triangle plus common dominating or dominated vertex), or a previously excluded exterior row on an explicitly verified R_m in the enlarged base. Unequal kernel weights contradict regularity since an odd skew tournament sign matrix has a one-dimensional kernel. A carousel contains no cone. A finite recursive tree of such comparisons is sound by induction from its leaves. Process root exclusions in order, never using a current or future root as an already established ban. Each finite tree excludes its root independently of n.

**Reusable configuration rule.** A verified root or recursive child consisting of an actual R_m and k extra vertices may be retained as a forbidden induced configuration independently of whether a larger parent comparison ultimately succeeds. Its rotations, global arc reversal with reversal of the R_m order, and all permutations of the extra vertices are equally forbidden. In a subsequent comparison, a row is directly impossible if the extended base contains one of these previously proved configurations, possibly around a different explicitly identified R_m. This is sound by induction over the completed proofs: every such use depends only on a previously verified contradiction or a completed child earlier in the current proof. It does not permit circular exclusions. Unlike a tree-only search, this reuses partial successes in multiple subsequent roots, even if the original parent failed.

The ordinary pair comparison is recovered with orientations +1,-1 and multipliers 1,1. A weighted comparison can be located with LP/column generation, but neither an infeasible floating-point solver output nor the absence of a witness is accepted as evidence. The checker uses only the explicit integer terms and actual graph witnesses. The logical core is formalized in [WeightedMargin79.lean](WeightedMargin79.lean), blob 80f17669f0040dd969ad4ad00f7c5f471209a879; Lean 4.36.0-rc2 with Std checks five theorem declarations, standard axioms only.

## 2. Exact size-13 certificate

Represent R_m by A_ij=(-1)^(i+j) for i<j, and skew symmetry below the diagonal. Positive margins are taken after global reversal when needed. Cyclic rotations are automorphisms of this odd signed order; reversal of all arcs followed by reversal of the order sends a row to its negated reverse. Thus the positive nonconstant bad margins 3,5,7,9,11 at m=13 have (binom(13,8)+...+binom(13,12))/13=183 cyclic classes; the margin-three band alone has 99. Because 13 is prime, every nonconstant word has orbit size 13.

Files: [certificate](carousel_margin79_13.txt), blob 5127c1c27819a9aae9a0c42f027f88eb64c1a5cc; [independent standalone replay](replay_margin79.cpp), blob 7a5e6465281c264744bcc6b3b6f054a4585644f5. The latter is a different implementation from the optimized certificate search and directly verifies all accepted positive kernels, graph witnesses, support balances, and prior-ban dependencies.

Certificate records:
- B followed by a length-m sign word p and index k (zero-based): a new root on R_m+x. Its first comparison uses the reflected-height support P and the R_(m-2) on deletion of cyclic adjacent positions k,k+1. The checker computes the weights by the height recurrence, then checks positivity and R>0 directly; no unverified general assertion about the recurrence is needed.
- G followed by p and explicit weighted terms: arbitrary root comparison (none needed in this first table).
- W followed by depth d, d exterior words of successive lengths m+1,...,m+d, and a count of weighted terms: the corresponding child base. Each term is orientation, multiplier, support bitmask, then the positive integer weights on set bits in increasing vertex order. Words use '+' for an arc from the new vertex to the indexed old vertex.
At each reached node the replay loops over every one of the 2^|B| possible next rows and tests F>0. Each such row must have a direct witness or a checked child. Unneeded child records do not contribute to any claim. The first 74 roots were found by pair comparisons; the three further roots use the weighted search (one actual four-term certificate and four two-term comparisons).

The checker locates m-kernels by eliminating a largest even block of original carousel vertices. After switching that block by alternating signs, its matrix J has +1 above diagonal. For an even block, Jz=b is solved by differences of adjacent equations and one equation; the remaining odd Schur matrix D=E+C J^(-1) C^t has a kernel vector of signed Pfaffian cofactors. Its last column alone varies with the next row. This is only a witness locator: each accepted support is tested by the actual original integer matrix, so a locator that misses a witness cannot certify a forbidden row. A claimed carousel is checked entry by entry in its cyclic order; if the search for that order fails, a cone is explicitly required before using a noncarousel witness. Earlier bans are matched by exact cyclic and reversal canonicalization.

All arithmetic in the replay for m=13 and maximum comparison-base depth two is signed 64-bit integer arithmetic. The largest selected even block has order <=12, the remaining Schur block order <=3 for the direct witnesses used; the J inverse recurrence has absolute entries <=2*12^2+2*12+1 in the resulting vector for unit-sign inputs. Thus the Schur entries and weights are far below 64-bit limits. Parsed weights and multipliers are limited to 10^9, and the number of terms per node to 100. Do not compile with -DNDEBUG, since the assertions verify the certificates.

Reproduce from this directory:

    g++ -O3 -std=c++17 replay_margin79.cpp -o /tmp/replay79
    /tmp/replay79 13 carousel_margin79_13.txt
    lean WeightedMargin79.lean

Exact final local output (GCC, exit 0):

    PASS m=13 banned=77/183 nodes=156 nextrows=378026 direct=377947 max_depth=2

Every root has positive margin three. The 79 checked child nodes have 78 two-term comparisons and one four-term comparison; every actual witness is checked by the separate replay.

## 3. Complete margin-three band and partial margin-five band (second checkpoint)

The extended [configuration replay](replay_config79.cpp), exact blob fbf3dcd09e68a492e6fffff78c829e7614bd200a, checks the original seed followed by the compact [configuration certificate](carousel_learn79_13.txt), blob 87d586c3dd19ed8ba11fbc2e0c9d49b236df4050. The latter is a dependency-pruned subsequence of a longer verified sequence; its own replay is complete. There are 255 standalone learned configuration roots, 30 additional excluded row classes, and 441 actual comparison nodes including the original seed. It stores all rotations/reversals/permutations of proved bases with two, three or four exterior vertices. Each configuration key records every arc from the exterior vertices to the ordered R_m and all mutual exterior arcs. No isomorphism hash collision can identify unequal packed rows: the largest key here has 4*13+6=58 bits. In addition to single-row bans, the checker accepts only exact matches to these earlier forbidden keys on an explicitly arc-verified carousel. Every accepted noncarousel positive m-support still has verified positive integer kernel weights and either nonuniformity or a directly exhibited cone.

The compact record b is the same as B with the row encoded as its decimal mask (bit i set iff the new vertex beats vertex i). Record x has the number k of extra vertices, their k decimal row masks of successive lengths m,...,m+k-1, and the number of oriented weighted terms followed by triples (orientation, positive integer multiplier, support mask); record g similarly denotes a one-vertex root with explicit weighted terms. Compact terms omit kernel weights: the integer Pfaffian locator reconstructs them and the checker checks every positive weight and every original row equation. Since the odd kernel line is unique, its normalization does not affect a payoff sign. Earlier B/W records are unchanged. Only completed comparisons or already directly forbidden configurations can enter the learned database. Maximum base depth is four; a tested next vertex gives at most five extras and the odd Schur remainder has order at most five. With l<=12, inverse-J entries for unit-sign vectors have absolute value <=676, Schur entries <=8113, order-four Pfaffians <=3*8113^2, and all derived weights and payoff sums fit well within int64. No LP solver, floating-point operation, or search output is trusted.

Run from this directory:

    g++ -O3 -std=c++17 replay_config79.cpp -o /tmp/replay_config79
    cat carousel_margin79_13.txt carousel_learn79_13.txt > /tmp/config79_all.txt
    /tmp/replay_config79 13 /tmp/config79_all.txt

Exact exit-zero summary:

    PASS m=13 banned=107/183 learned_roots=255 nodes=441 nextrows=1028588 direct=1028509 max_depth=4 learned2=13000 learned3=11076 learned4=7488

The forbidden roots include all 99 margin-three cyclic classes and 8 margin-five cyclic classes, with no claims about the higher bands. For the entire proof sequence, the counts in the preceding section are the original 77-root checkpoint, not extra exclusions to add to 107. Thus every extremizer for R_13 excludes absolute margin three globally, not only in a bounded host.

## 4. Remaining frontier

47 of the 55 margin-five classes and the 22 margin-seven classes remain outside this certificate. The six margin-nine classes and one margin-eleven class remain conditional on these lower bands. The prior [A20 sparse-margin theorem](sparse-margin-agent20.md) excludes the final two bands conditionally when the lower bands have been eliminated. No inference of full m=13 rigidity is made here; the general A42 finishing lemma can only be used after all 183 intermediate classes are excluded or otherwise controlled. The remaining practical obligations are the margin-five and margin-seven bands, not the already complete margin-three band. Deeper finite separation trees and structural exclusion of the remaining arrangements are the next concrete tasks. This is a new bounded proof obligation advance, not an independently reviewed resolution of an original problem.

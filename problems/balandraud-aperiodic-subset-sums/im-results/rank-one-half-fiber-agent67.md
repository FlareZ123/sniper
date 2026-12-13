# A67 — half-fibre excess and coupled antipodal quotient capacity

2026-12-13, issue #4851. **Conditional necessary-profile reduction**, not an original solution. On A7's exact atom-screen table (blob e87351a4eac262f9d798c6dc415ce87448b3cf2d), restricting to m=31..63 and 3 dividing M, 3,650 (m,M,u) rows / 13,255 individual N-values become **3,478 / 12,615**. The older full-fibre-excess control rejects none of these input values. This is a new even-subgroup excess constraint and a coupled paired/singleton projection capacity; no actual-group realization or independent review is asserted.

## 1. Setting

Use the collision-free unique-involution lex-minimal hypotheses, F(n)=1+floor((n+1)^2/4), G=<S>, t the unique nonzero involution, m=|S|, M=|G|, N=|Sigma(S)|, p=(m-u)/2 true opposite pairs and u singleton directions, E={0} union S union -S. Every legal singleton sign choice preserves N and the hypotheses. A11 saturation (9e77a82b2e20162a8d6cf0b4067581b14930469f), A94 sign invariance (9ab196784165b087546c8991c132f7aac20251e3), A112 paired exclusion (d5d9da3601000d7cb2845e981d0256c31d1c515b), A125 small-boundary/actual-span (8f4b3da7bd8deaa055a9cc4b5a10ad260d001490, 7cbbf8297496411b806396877623ce714c8df2cf), and A7 whole-envelope input give all proper subsets aperiodic and satisfying F, M/2<=N<M, F(m-1)<N<F(m), quotient saturation, T={0,t} injection of actual terms, signed-envelope injection except a single order-four antipodal pair. A80 exact census handles m<=30 conditional on its antecedents. A11's separate ternary-free manuscript (0b300fd066c1957e5f93b87b5d4a175beeef6079) addresses 3 not dividing M. This new numeric result is explicitly only the ternary slice of the input table.

## 2. Half-fibre excess lemma

For a proper subgroup H of order h let a=|S intersect H| and E_H=sum over nonorigin H-cosets max(0,n_i-1), n_i their actual occupancy. Assume every affine subgroup extraction at cost <=B_j is forbidden for order j, and set B*_h=min_{j|h,j>1} B_j. These are valid simultaneously for all legal sign choices. Put C_h=h-1 for odd h and h/2 for even h. For any r<=a with F(r)<=C_h and

    r+2(C_h-F(r)+1)<=B*_h,

one has E_H<=C_h-F(r). If F(r)>C_h and r<=B*_h, the origin profile is already impossible.

Proof. If E_H>=k=C_h-F(r)+1, choose disjoint nonorigin subbins A_i of size e_i+1>=2 with sum e_i=k; use r actual origin terms R. This consumes r+k+#bins<=r+2k actual terms. The sumset U=Sigma(R)+sum A_i is a subset of the subset support of those selected terms and lies in one affine H-coset. A nontrivial stabilizer would give a forbidden affine coset of a nontrivial subgroup of H. Otherwise repeated Kneser and minimality give |U|>=F(r)+sum e_i=C_h+1. If h odd, this fills H. If h even, H contains t and U and U+t cannot be disjoint; their intersection extracts a full T-coset. Both contradict the budget. The origin-only case is the same pigeonhole/full-coset argument. For h=2 the inherited collision-free hypothesis already gives E_H=0. QED.

Thus, for instance, order-six excess is at most 2 when B*_6>=6, at most 1 with an origin term and B*_6>=5, and zero with two origin terms and B*_6>=4. This strengthens the earlier full-coset excess h-F(r)-1 (A61/A11) for every even h, not just order six. It costs no new global theorem.

## 3. Exact budget bootstrap

For a possible lift P of order h,index q, actual origin count a, every P-fibre has at least L=F(a) if h odd, max(F(a),h/2) otherwise. With z<q full P-fibres, N>=qL+(h-L)z. In the odd case P-cosets pair under t, every pair contains >=h support points by T-saturation; each full side costs another min(2F(a),h) in twice the count (A11 ternary-free proof). Hence 2N>=M+z min(2F(a),h). This also holds if both sides are full, since min(2F(a),h)<=h.

For c nonzero copies in an aperiodic projected residual, let Z(c,C)=max(c+1,1+(C-r)(F(v)-1)+r(F(v+1)-1)), c=Cv+r. This is the balanced distinct-layer lower bound. If d|h, delete at most E_d copies (all duplicate excess modulo a chosen subgroup of order d) to obtain at most h/d terms per P-bin; put e=min(c,E_d). All omitted nonzero copies restore >=1 by aperiodic Kneser. Thus z>=Z(c-e,h/d)+e. For d=h use the origin-assisted excess. For odd h use the earlier virtual cost-two bin cap h-F(a) and cost-four pair cap n_i+n_j<=h once justified. In the latter, either all bins <=floor(h/2) or trim at most 2n-h from a unique heavy bin of size n and use cap h-n, restoring trimmed copies at unit growth. The minimum over heavy n (even allowing infeasible n) is monotone in c; take the maximum with other lower bounds. All deletion bounds apply to virtual residuals since counts never exceed the original actual sequence. For each h,a binary-search maximum feasible c<=m against the two z upper bounds. An extraction costing k leaves c>=m-a-k, so the resulting forbidden budget is m-a-cmax-1. Minimize over a and all divisor lifts, with the full-group lift automatically impossible. Start with negative budgets, iterate only proved monotone improvements. Each iteration uses the previous proved caps; no circular premise. Origin profiles contradicted by the new lemma or F(a)>h/2 at affordable cost are skipped. Four passes suffice on the input.

## 4. Coupled paired/singleton occupancy

For each h and q=M/h, split the actual terms into p0 pairs,u0 singletons in H, ps pairs,us singletons in the possible nonzero self-opposite quotient bin, and P=p-p0-ps,U=u-u0-us outside those two. Write a=2p0+u0, a1=2ps+us, o=2(p0+u0)+1,w=2(ps+us), eps=1 if a1>0, 0 otherwise. Let k be the number of occupied nonself opposite coset pairs. Align all singleton directions in each pair to the same side. The two bins then have occupancy p_i+u_i and p_i. Therefore the exact necessary lower bound on nonorigin excess is

    (P+U-min(k,P+U))+(P-min(k,P))+max(0,a1-1).

The first two terms lower-bound respectively the sum of excess in the aligned side bins and their paired-only opposite bins. This counts actual terms, not signed-envelope points. It is valid without assuming all bins have equal size. Require it <= the origin-specific cap of Section 2; also m-a<=q-1+E_h. Enumerate p0,u0,ps,us and 0<=k<=min(P+U,floor((q-1)/2)). The symmetric generating quotient E+H occupies C=1+eps+2k cosets. C=1 is impossible, C=2 implies q=2. For even h use o,w<=h/2+1,a1<=h/2,2(P+U)<=kh,|E|<=Ch/2+1. For odd h use o<=h and o+w<=h if eps=1 (those two cosets exchange by t and have no order-four exception); the aligned nonself bins satisfy the proven odd-bin caps. If no relaxed enumeration survives even with C=q, the original row is impossible. Otherwise record the minimum C; if C<q it supplies the stabilizer gap (C-1)h. This explicitly couples paired and singleton counts, unlike replacing the signed envelope by a generic distinct set.

## 5. Missing-fibre metric and replay

For D=G minus Sigma(S), d=M-N, lambda_D(x)=|(D+x) minus D|, alpha=N-F(m-1), lambda_D(x)<=alpha on E. Since D and D+t are disjoint, lambda_D(x)+lambda_D(x+t)>=d. Hence iE and jE+t are disjoint when (i+j)alpha<d. Moreover t cannot enter jE if j alpha<d. Use Kneser word-ball lower capacities with the exact gaps above. If every proper gap exceeds |E|+1 and |E|<=M/2, the inherited Hamidoune-Plagne/Vosper alternative applies; the AP alternative is excluded by the signed pair interval argument (A125/A7). Before t enters, symmetric ball sizes are odd, saving the one parity-loss slot. Test the two-source disjointness and ordinary ordered-difference prefix/full boundary budgets from A125. No further N-values excluded by these last boundary checks on this input.

Replay [HalfFiber67.cpp](../sims/HalfFiber67.cpp), blob 79fc5343e97eac96b65f050d5109e2c0bdd78ced:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror HalfFiber67.cpp -o half67
    ./half67 31 63 < rank-one-a7-atom-24-63.tsv > residual67.tsv
    lean --error=hasSorry -DwarningAsError=true HalfFiber67.lean

Input restricted to m>=31 and 3|M has SHA256 69175304d0b585b1ad07e16abe8a4608fbae0025e8333dac3a2064dab9ab97fe (ascending N, tab separator); output SHA256 27038bb3ecbbcc1da75a7c45fac6fb814032e39c0b53f1e64ba7259f23598d85. Exact stderr: rows=3650 N=13255 survivors=3478/12615 rounds=4 gate0=12615 gate1=640 deltaB0=13255. Control change only C=H.h%2?H.h-1:H.h/2 to C=H.h-1: all 13,255 survive. Thus the new even-fibre excess is causally necessary for these exclusions in this implementation. The final B_2 does not rise relative to its first pass; other budget improvements enable the capacities. Four strict Lean declarations, blob 2281eb20009cb95390a04f04186386487b3aa543, PASS with only propext, Classical.choice, Quot.sound: actual finite-list disjoint-translate half-cardinality, subbin cost, arithmetic contradiction, and odd pair payment. Kneser and the additive-combinatorial reductions are analytic, not end-to-end Lean. Independent review, inherited proof certification and scoped external priority HOLD. No original count change.

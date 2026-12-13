# The isolated-minimum tag must be nonconstant on the asymmetric core

Agent 105 — 2026-12-13 — Paseman #4100 companion. Author-level analytic theorem; independent mathematical review and external priority pending.

**Theorem.** Let t≥1, 2≤c≤t, 7c≥t+5, r=2t+c, q=t−c, and s=t+2c. Let three tagged subsets of I=[−r,r]∩Z each omit at most t labels. Suppose their functions g into an arbitrary abelian group satisfy the literal zero-sum triple equations. Suppose g is not tagwise constant, and a globally minimum nonzero consecutive increment has length d0 and occurs in A at an isolated positive d0-start x0,p0=x0+d0 with p0≥s+1. Assume 2d0≤t+2 (this follows in the nonconstant case from A18's [ordered two-block theorem](ordered-two-block-agent18.md)). Then A cannot be constant on its retained core [−r,s].

Thus the counterexamples in A18's [joint-tail core reduction](joint-tail-core-agent18.md), whenever additionally 7c≥t+5, must have a nonconstant core in the very tag containing the isolated minimum bad gap. By [the two-constant-prefix theorem](two-constant-prefix-agent105.md), at least one of the other tags must also have a nonconstant core. At r≥ceil(13t/6)+2 this eliminates the entire constant-minimum-tag branch of the three-block residual problem. The theorem actually applies to smaller surplus c≥ceil((t+5)/7), where the core reduction may allow three bad core gaps per tag. It does not assert unrestricted rigidity or solve the original multiplicative equivalent.

The mechanism is a sharp common-neighbor count localizing any positive jump in B or C, followed by a dense-rectangle connectivity argument ruling it out. A three-window hole charge then excludes the remaining negative-facing jumps. No ordering, division, or field structure of the value group is used.

## 1. Notation and inherited isolation budget

Suppose A is constant with value alpha on its retained core. A globally constant tag would force all tags constant by the connected pair-projection argument in §1 of [the two-prefix theorem](two-constant-prefix-agent105.md), so every tag is globally nonconstant.

Choose the first consecutive retained bad gap x,p of A, of length d=p−x≥d0. Its first endpoint satisfies x≥s+1−d≥2c>0, because p≥s+1 and d≤t+1. All retained labels in [−r,x] have value alpha, and this prefix contains at most a≤t−d+1 holes, since the d−1 interior gap holes are disjoint from it. The first gap occurs no later than the selected globally minimum gap; we do not assume the two gaps coincide.

Put h=floor(d0/2), ell=ceil(d0/2). For i=B,C let P_i be the number of nonnegative holes, including zero. The isolation budget of A18 §5 gives

    2 P_i ≤ q+h+2 ell.                                      (1)

For completeness, each of the r−h strict negative-midpoint raw d0-starts in tag B is raw compatible with x0. Any retained such start would require a distinct missing third label in C, so at most t are valid. A hole at label ≥ell cannot invalidate either endpoint of a strict negative-midpoint start. Thus at least r−h−t starts must be blocked by holes below ell, each of which blocks at most two. This yields 2|H_B∩[ell,r]|≤3t−r+h=q+h. Adding the at most ell nonnegative labels below ell proves (1); interchange B and C. Their negative-hole counts are at most t−P_i.

## 2. Positive gap localization

If a consecutive retained B-gap y,z=y+e with y≥0 is bad, every common raw C-partner of its two endpoints through the constant A prefix must hit a C hole or one of the two A-label holes. Otherwise the two retained equations with the same C-label and two constant A-labels would equate g_B(y),g_B(z).

The raw C-window is [max(−r,−x−y), r−z], with length

    min(2r−z+1, r+x−e+1) ≤ t+2a ≤ 3t−2d+2.             (2)

The second length is strictly larger than 3t−2d+2. Otherwise e≥r+x−3t+2d−1≥3c+d. All e−1 interior holes of the B-gap are nonnegative, so e−1≤P_B, contrary to (1), since

    2(3c+d−1)−(q+h+2ell)
      = 7c−t+h+2(d−d0)−2 > 0.

Thus the first length in (2) is at most 3t−2d+2, forcing

    z ≥ s+2d−1,
    y ≥ s+2d−P_B−2 > r−x.                              (3)

The last strict inequality follows from r−x=r−p+d≤q+d−1 and 3c+d−P_B−1>0 by the same calculation. The formulas include zero as a possible lower gap endpoint. Interchange B,C for the same conclusion in C.

## 3. Dense rectangle rules out every positive gap

In the bipartite literal graph between B and C, restrict edges to representations using A-labels in its constant prefix [−r,x]. Every such edge fixes g_B(b)+g_C(c) to −alpha.

Suppose B has the bad positive gap of §2. Consider the two nonempty retained sets

    X = B∩[r−x,r],     Y = C∩[−r,−1].

Both endpoints y,z belong to X by (3). Every pair (b,c)∈X×Y is raw compatible: b+c≥−x and b+c≤r, so its third label belongs to the prefix. A missing edge is equivalent to that third label being one of its at most a holes. Also

    |Y| ≥ r−t+P_C > a,
    |X|+|Y| ≥ r+x+1−t−P_B+P_C > 2a+2.                   (4)

For the last inequality the difference from 2a+2 is at least 3c+d−P_B+P_C−2, which is positive: twice this expression is at least 7c−t+h+2(d−d0)+2P_C−4>0.

Every vertex of X has a neighbor, by |Y|>a. If two components met X, partition X into two nonempty unions X1,X2 of their X-vertices, with their disjoint nonempty neighbor sets Y1,Y2 and possibly isolated Y0. Both cross sumsets X1+(Y2∪Y0) and X2+(Y1∪Y0) lie in the negatives of A-prefix holes. The integer sumset inequality |U+V|≥|U|+|V|−1 gives |X|+|Y|+|Y0|≤2a+2, contradicting (4). All X-vertices therefore lie in one connected component. Along alternating paths their B-values are equal, by cancellation of the constant edge sums. In particular g_B(y)=g_B(z), contradiction.

The identical argument excludes a bad C-gap with nonnegative lower endpoint. Hence all retained nonnegative labels in B have some constant value beta, and those in C have a constant gamma.

## 4. Compatibility of the three constants

Let B+,C+ be the nonnegative retained sets. Each is nonempty. The sumset B++C+ misses at most P_B+P_C labels in the raw sum interval [0,2r], by the elementary integer sumset lower bound. Thus at least r+1−P_B−P_C distinct nonnegative sums ≤r occur. By (1),

    P_B+P_C+a ≤ q+h+2ell+t−d+1
              ≤ 2t−c+ell+1 < r+1,

because ell<2c. Indeed 2d0≤t+2 gives 4ell≤t+4, and 7c≥t+5 with c≥2 implies 8c>t+4. Some such sum has its negative retained in the A prefix. The corresponding triple implies alpha+beta+gamma=0.

## 5. Three disjoint windows contradict the last negative-facing gaps

Both B and C are globally nonconstant, but their nonnegative values are constant. Choose in each tag its last consecutive retained bad gap. Write its endpoints as −H_i,b_i=−H_i+e_i, H_i≥1, e_i≥1, for i=B,C. All retained labels of its upper block [b_i,r] carry the corresponding constant beta or gamma. This block has u_i≤t−e_i+1 holes.

The following three raw pair families are forbidden by cancellation with the established constant sum.

* W_A: representing −p using the two constant upper blocks of B,C. Its raw B interval is [b_B,H_C−e_C−p], raw C interval symmetric. Its length is the nonnegative part of L_A=H_B+H_C−e_B−e_C−p+1. Upper endpoint bounds by r are automatic since p>0.
* W_B: representing H_B using the constant prefix of A and C upper block. Its raw C window is [max(b_C,H_B−x),r]. If H_B−x≤b_C, the entire C upper interval is available, with length r+H_C−e_C+1>a+u_C (difference at least c+H_C+d−1>0). That would give a retained pair, impossible. Therefore its length is the nonnegative part of L_B=x+r−H_B+1, with C coordinates ≥H_B−x.
* W_C: symmetrically its length is the nonnegative part of L_C=x+r−H_C+1, with B coordinates ≥H_C−x.

Each representation in each family must hit a hole. Within B, W_A and W_C are disjoint since H_C−e_C−p<H_C−x. Within C, W_A and W_B are disjoint by the analogous inequality. A prefix holes can be charged at most twice. Hence the sum of the three nonnegative lengths is at most 2a+u_B+u_C. Replacing lengths by their algebraic lower bounds,

    2r+p−2d−e_B−e_C+3 = L_A+L_B+L_C
                         ≤ 4t−2d−e_B−e_C+4.

This implies 2r+p≤4t+1, contradicting r=2t+c, p≥s+1. Thus the supposed constant core in the isolated-minimum tag is impossible.

## 6. Consequences and verification

In A18's joint-tail reduction, if its core hypotheses hold, normalize and reflect as there. If 2d0>t+2, every tag has at most one bad consecutive gap, because each would consume at least d0−1 holes. A18's ordered-two-block theorem then forces all tags constant, contradiction. Thus the bound on d0 required here is automatic. In any residual counterexample with 7c≥t+5, the core of A is nonconstant, and by the two-prefix theorem at least one of B,C also has a nonconstant core. In particular A's first isolated minimum gap with p0>s and one core bad gap consume disjoint hole interiors, so d0−1 plus at least D core-gap interior holes are charged to A, where D=min(t+1,2c−2) as in A18. When c is in the three-block regime, this removes all patterns with zero core jumps in A.

[ConstantMinimumCore105.lean](../sims/ConstantMinimumCore105.lean), local Git blob 9b9b8556480b8ffaa64b7d06887335e8bf1e4478: six integer arithmetic lemmas kernel PASS under Lean 4.36.0-rc2 with standard axioms only. The finite-set, graph, and abelian-group portions are written analytic arguments, not claimed end-to-end formalized. No original-problem count change.

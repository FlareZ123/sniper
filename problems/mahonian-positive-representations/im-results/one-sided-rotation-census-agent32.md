# Exact one-sided rotation census: 60 candidates, 58 all-order laws

A32, 2026-12-09, issue #4169. Restricted theorem and a remaining four-law proof obligation, not the unrestricted Q32/Q33 solution. All claims author-level; independent review and external priority pending.

## Result

In the entire 21-dimensional real left-rotation-preserving narrow correction domain of [boundary rigidity](boundary-rigidity-agent32.md), precisely 2314 functions have the inversion histogram on S4 and S5. Every one has integral coordinates. Exactly 60 survive S6, and every survivor also passes S7,S8,S9. The right-rotation-preserving domain has the same counts by reversal-complement. The previously proved 52 left laws are among the 60. Eight further left candidates and their eight rotated right partners are distinct and outside the previous explicit 140. Each of the 16 has a positive integral flagged pattern representation of length <=4. Twelve (six left, six right) are proved Mahonian at every order below by three all-order slot-history identities; the four remaining form one orbit under rotation and reversal-complement. Thus the proven explicit family increases from 140 to **152**, with four further candidates, and each one-sided domain has **58 proved, at most 60** all-order laws. The 11D intersection remains exactly the two previously classified centers. No claim of sufficiency of S6 outside that intersection.

## 1. Complete exact enumeration

Use the natural 21D left domain span proved in the preceding manuscript: contiguous triples in the word with last letter omitted, E,RA,RB,EP. The full narrow basis has a unimodular evaluation minor on S4/S5, so any integer-valued function on those orders has integral narrow coordinates. Pick actual scores on lexicographic S4 rows 0,1,2,3,4,5,6,8,9,12,13,14,15,16,17 as the first 15 coordinates, and S5 rows 0,1,6,8,30,33 as the other six. Exact rational RREF establishes that these 21 score coordinates are independent and reconstruct every real function in the domain, with denominators at most two. The checker verifies each row of the following reconstruction as a symbolic affine identity.

Write the first nine scores as p0,...,p8 and the next six as b0,...,b5. Put A=p0-p1+p2+p3-p4-p6-p7-p8, B=p2+p3-p5-p6-p7-p8, C=p0-p6-p7-p8. The first 12 S4 scores are

    p0,p1,p2,p3,p4,p5,p6,p1-p0+p6,p7,p8,p4-p2+p7,p5-p3+p8.

The other 12 are

    b0,b1,b2,b3,b4,b5,A+b0+b1+b4,B+b0+b1+b5,
    A+b1+b2+b4,B+b0+b3+b5,C+b2+b3+b4,C+b2+b3+b5.

Enumerate all 7^9 first tuples, reject out-of-range values and histograms exceeding (1,3,5,6,5,3,1), and hash by (A,B,C,remaining histogram). Exactly 2,625,014 first tuples and 312,304 keys, 2949 distinct ABC triples. For every ABC and all 7^6 second tuples, join by its exact histogram. This yields exactly **31,891,896** S4 signatures, without duplicate or omitted tuples.

For each joined 15-tuple x, let d0,...,d5 be the six S5 selected actual scores, each 0..10. Their doubled score matrix Z and offset y are derived exactly by the Python checker. Its column sums in the first 15 positions are (20,0,-40,60,0,0,-160,-40,-240,80,60,80,60,60,60), in the last six (0,0,120,0,0,120); sum(y)=120. Therefore the exact target sum of doubled scores 1200 determines d2+d5, rejecting nonintegral or out-of-range values. The last six matrix columns are even, so a row with odd fixed offset from x is impossible. Substitute d5=(d2+d5)-d2. Group the remaining 120 scores into 38 groups with identical coefficient vector u in the five free d's; each score in a group is its literal integer offset plus u dot d. For each group, enumerate every shift putting its full score range in [0,10] and its histogram below the target, and retain the interval from minimum to maximum such shift. If none, reject. This interval relaxation is only a necessary condition, not an acceptance test.

Exhaustively branch on the narrowest remaining d interval. Each group inequality l<=u dot d<=r tightens the variable intervals by exact integer ceiling/floor bounds using the extremal possible contribution of the other variables; no feasible tuple is removed. At a complete tuple check all 120 scores and exact histogram (componentwise upper bounds plus total 120 imply equality). Across four exhaustive disjoint partitions the exact counts are 31,891,896 S4 joins, 2314 S5 completions; all latter pass the integral narrow-coordinate check. The four completion counts are 1085,745,142,342. Literal S6 tests on all 720 words reduce to 60; S7,S8,S9 leave 60. The positive packet lists precisely the eight new left vectors and their rotations. Its rows 0-7 correspond to left candidates, 8-15 to their left-rotated versions. Reversal-complement sends row i to row 8+j with j in [6,7,5,4,3,2,0,1]. Consequently the four independent orbits have representative rows 8,9,12,13. Rows 2,5,10,13 remain distribution candidates; all other rows are now proved.

The checker reconstructs each positive certificate on every permutation of S4..S9. It uses the same literal pattern convention and separated-deletion all-order equality theorem as the rotation manuscript, so all 16 positive representations hold for every n>=4, regardless of the unresolved distribution. No exact minimum claim is made for these new rows.

## 2. Four literal representative formulas

Write w=a v, m=|v|, standardize v, and let t be the number of v letters below a, I=[first(v)<=t], J=[last(v)<=t], k=last rank in v. Let h be the number of high (>t) runs in v and D be the number of descents in v whose top is <=t. Put M=MAK. The representative scores are

    row 8:  M(v)+2t+1-h-(t+1)J
    row 9:  M(v)+2t+1-h-I-tJ
    row 12: M(v)+t+(m-t)J-D
    row 13: M(v)+t-1+h+(t+1)I+(k-2t)J.

To see the literal identities, start with M(a v)=M(v)+K+tI, where K counts descents with bottom>t. In the raw vocabulary of the rotation manuscript, rows 8,9,12,13 have corrections respectively E213+LA231-LB132-LB231; E213+LA231-LB132-LB213; E231+LA231-LB132-LB321; E213-E321-LB132+LB213. The last two LB types 213 and 231 count low-to-high and high-to-low adjacent transitions; high-high descents count K. In particular LA231=t(1-I), E213=t(1-J), E231=(m-t)J, E321=(t-k)J. The high-to-low transitions are h-(1-J), and low-to-high are h-(1-I). Substitution gives the four formulas exactly. These raw corrections also provide all-order equality to the coordinates by the narrow span and finite literal theorem. The supplied checker independently tests each identity on all S4..S9. The slot proofs below do not require extrapolating finite histograms.

## 3. Slot histories and two identical cut injections

Use the increasing-rank histories and notation from [final shell laws](final-shell-laws-agent32.md). Write [i]=sum_{j=0}^{i-1} q^j, P_i=product_{j=1}^i [j], W_i(z)=product_{j=0}^{i-1}(1+q^j z), B_i=P_i product_{j=1}^{i-1}(1+q^j z). D_q f=(f(z)-f(qz))/((1-q)z), T_i f=(1+z)(1+q^i z)D_q f. A history with h open slots has variable z^h. First-left and first-right attachment operators are L f=(1+z)f/z and R_i f=(1+q^i z)f(qz)/(qz) on pending histories. For i>=1 the four ordinary cut vectors for (I,J)=(11,10,01,00) are B_i,z B_i,q^i z B_i,q^i z^2 B_i. At i=0 only 00 with vector z occurs.

For row 8, the weight at cut i is q^(2i+1-h-(i+1)J); summing the four state vectors with z replaced by z/q gives the injection q^i P_i W_(i+1). For row 9, the weight q^(2i+1-h-I-iJ) gives exactly the same injection: factor q^i B_i(z/q)(1+q^(i-1)z)(1+q^i z). At cut 0 the injection is z in both cases. Sum histories over every possible insertion rank t+1. The accumulated vector Z_0=z, Z_i=T_i Z_(i-1)+q^i P_i W_(i+1), satisfies Z_i=P_(i+1) W_(i+1) for i>=1: the base is direct, and T_i W_i=[i]W_(i+1) and [i]+q^i=[i+1] give induction. Hence Z_m(0)=P_(m+1). Both scores are all-order Mahonian.

## 4. Row 12: penalized right attachment

In the first i rank insertions, the number D of descents with top<=i is the number of right attachments minus J, because exactly the first right-sentinel attachment is not a descent to an actual letter. Thus penalize each early right attachment by q^-1 and at cut i use weight q^i if J=0, q^(m+1) if J=1. The modified ordinary operator is T'_i=(q^-1+z)(1+q^i z)D_q; first-right attachment becomes q^-1 R_i.

Let p_i,g_i be the pending/filled right-sentinel vectors under T'_1,...,T'_i. Start p_0=z,g_0=0. Recurrences:
    p_i=(T'_i-q^-1 R_i)p_(i-1);
    g_i=T'_i g_(i-1)+q^-1 R_i p_(i-1).
At i=1 g_1=(1+qz)/q? Direct calculation: T'_1 z=(q^-1+z)(1+qz), q^-1 R_1 z=(1+qz)/q, so g_1=(1+qz)/q and p_1=z(1+qz). For i>=1 p_i=qz g_i, and
    g_i=q^-1 P_(i-1) product_{j=2}^i(1+q^j z)(i+q[i]z).
The relation follows by substituting p_(i-1)=qz g_(i-1) and D_q(zg)=g+qzD_q g; then g_i=q^-1(1+q^i z)D_q((1+qz)g_(i-1)). For i>=2 the product inside the derivative has consecutive exponents 1,...,i-1 and a linear factor (i-1)+q[i-1]z. Its derivative reduces to q[i-1] times the shorter product and (i+q[i]z), proving the formula. The base agrees.

Define U_0=z,V_0=0 and U_i=T_i U_(i-1)+q^i p_i, V_i=T_i V_(i-1)+g_i. These sum the cut histories after resuming ordinary transitions; for terminal m the weighted total is Z_m=U_m+q^(m+1)V_m. Write A_i=sum_{j=0}^{i-1}(i-j)q^j, A_0=0. Direct induction gives
    V_i=q^-1 P_(i-1) product_{j=1}^i(1+q^j z) A_i.
Indeed after division by q^-1 P_(i-1) product_{j=2}^i(1+q^j z), the recurrence is q(1+z)A_(i-1)+i+q[i]z=(1+qz)A_i, using A_i=i+q A_(i-1) and A_i-A_(i-1)=[i].

Now Z_i=T_i Z_(i-1)+(q^(i+1)-q^i)T_i V_(i-1)+q^(i+1)(1+z)g_i. For i>=2 factor q^i P_(i-1)(1+z) product_{j=2}^i(1+q^j z) out of the last two terms. The residual is (q-1)A_(i-1)+i+q[i]z=[i](1+qz). Thus the extra injection is q^i P_i W_(i+1), as in section 3. At i=1 direct calculation gives Z_1=[2]W_2. Therefore Z_m(0)=P_(m+1), proving row 12 at every order. This argument uses only exact q-derivative and finite geometric identities.

By positional rotation and reversal-complement, the three representative proofs establish exactly the 12 packet rows other than 2,5,10,13. Since six of the twelve are left-rotatable, the left domain has 58 proved laws. The right domain is symmetric.

## 5. Remaining representative row 13: exact open transfer identity

The last candidate is row 13, with F=M(v)+t-1+h+(t+1)I+(k-2t)J. There is a compact exact reduction to a marked first-right attachment recurrence. At cut i, mark the first right-sentinel attachment at rank k by q^k. Write a_i for the both-filled marked vector and c_i for left-pending/right-filled marked vector; b_i=z B_i, d_i=q^i z^2 B_i are the unmarked right-pending vectors. At i=1, a_1=q, c_1=q^2 z. Ordinary transfer and marked right attachment imply c_i=q^i z a_i and
    a_i=(1+z)D_q((1+q^(i-1)z)a_(i-1))
        +q^i P_(i-1) product_{j=2}^i(1+q^j z)     (i>=2).
For the marked part at cut i, substituting z->qz and weighting by I,J gives (1+z)a_i(qz); for the unmarked part it gives q^(2i+1)z(1+z)B_i(qz). Consequently the exact full generating vector is
    Z_0=z;
    Z_i=T_i Z_(i-1)+(1+z)(a_i(qz)+q^(2i+1) z B_i(qz)).
The remaining obligation is to prove Z_m(0)=P_(m+1) for all m>=3. Unlike the preceding recurrences, the full Z_i does not factor as the ordinary product, so the simple product proof fails. The literal finite tests through S9 and exact all-order positivity are established; the all-order distribution of these four rows is not asserted. A proof of this single terminal identity would complete the entire one-sided classification at a sharp S6 test cutoff.

## Reproduction

[Python](../sims/boundary_onesided32.py), [C++](../sims/boundary_onesided32.cpp), [literal 16-row packet](../sims/BoundaryOneSided32.txt). Run python boundary_onesided32.py (optional integer number of census partitions). The local four-part C++ census, exact rational coordinate reconstruction, all S4..S9 histograms and exact positive certificates passed; the four displayed literal formulas were independently checked through S8 locally. The provided checker additionally replays all formulas through S9. Reuse the prior Lean rotation/deletion core for all-order literal equalities. This is a genuine restricted classification bound and 12 further author-level distribution proofs, not a fully Lean-formalized or independently reviewed open problem solution.

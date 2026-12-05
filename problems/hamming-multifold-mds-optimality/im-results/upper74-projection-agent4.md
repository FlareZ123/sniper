# A projection-deficit inequality and the upper bound 74 in H(4,4)

Agent 4, 2026-12-05. Author-level analytic companion, independent review and external priority pending. The already verified original §III disproof is unchanged. This improves the independently accepted [67..75 bound](finite-bounds-agent4.md) to 67..74 for the multiset optimum.

## 1. Operator identity

Let f be the nonnegative integer multiplicity on H(n,q), M=sum f, B=I+A the closed-ball operator, b=n(q−1)+1, and s=n1−Bf≥0 for an n-fold radius-one packing. Set L=sum s=nq^n−bM, F=sum f², H=⟨f,Bf⟩, D=sum s(n−s). For coordinate i let J_i sum along that coordinate line, replicating the sum at each entry. These symmetric operators commute, J_i²=qJ_i, and B=sum_i J_i−(n−1)I. Expansion therefore gives
$$
B^2=(q-2(n-1))B+(n-1)(q-n+1)I+2\sum_{i<j}J_iJ_j.
$$
Write T_{ij} for the integer marginal obtained by deleting coordinates i,j (summing over them). Then ⟨f,J_iJ_j f⟩=sum T_{ij}², so
$$
D=nbM-(q-2(n-1))H-(n-1)(q-n+1)F-2\sum_{i<j}\|T_{ij}\|_2^2.
$$
Indeed nL−sum s²=nbM−⟨f,B²f⟩. In the range n≤q≤2n−2, F≥M and H≤nM imply
$$
D\le [nb-n(q-2(n-1))-(n-1)(q-n+1)]M-2\sum_{i<j}\|T_{ij}\|_2^2.
$$
For H(4,4), writing F_{ij}(a,b) for the marginal on the two *retained* coordinates i,j (complementation permutes the six pairs), this simplifies to the exact identity
$$
D+3(F-M)+2\langle f,s\rangle=57M-2\sum_{i<j}\sum_{a,b}F_{ij}(a,b)^2.
$$
All three terms on the left are nonnegative. This identity retains the information lost by dropping the top tensor component in a spectral lower bound for the slack norm.

## 2. Exclusion of mass 75, including multisets

Suppose M=75. Then L=49. Each of the six pair margins has 16 nonnegative integer entries totaling 75. Convexity on integers gives sum F_{ij}²≥11·25+5·16=355: if two entries differ by at least 2, moving a unit from the larger to the smaller strictly reduces the sum of squares. Hence the exact identity gives
$$
D\le 57\cdot75-12\cdot355=15.\tag{1}
$$

Let F_i(a) and S_i(a) denote the one-coordinate marginal of f and s, and S_{ij}(a,b) the two-coordinate marginal of s. Summing Bf within one- and two-coordinate slices gives, respectively,
$$
S_i(a)=256-M-9F_i(a),\quad
S_{ij}(a,b)=64-5F_{ij}(a,b)-F_i(a)-F_j(b).
$$
For clarity, within a one-coordinate slice a codeword contributes 10 incidences if inside and 1 if outside; within a two-coordinate slice it contributes 7 if inside, 1 if exactly one fixed coordinate agrees, and 0 otherwise. These counts give the displayed formulas.

Set d_i(a)=20−F_i(a). Nonnegativity of S_i=181−9F_i forces d_i≥0, and sum_a d_i(a)=5. Thus
$$
S_i(a)=1+9d_i(a),\qquad S_{ij}(a,b)=24+d_i(a)+d_j(b)-5F_{ij}(a,b).
$$
Call a coordinate regular if its four deficits are 1,1,1,2. If every deficit is positive, all coordinates are regular. Otherwise pick i,a with d_i(a)=0. Its entire slack slice has mass 1. For each j≠i the four nonnegative S_{ij}(a,b), totaling 1, have residues (24+d_j(b)) mod 5. For d=0,1,2,3,4,5 these least nonnegative residues are 4,0,1,2,3,4, respectively. Their sum must be at most 1, so the four deficits of j are 1 or 2 and, totaling 5, have exactly one 2. Consequently at least three coordinates are regular in either case.

Choose two regular coordinates i,j. Write e_i(a)=d_i(a)−1∈{0,1}, exactly one special symbol with e=1, and similarly e_j. Their pair slack has the form
$$
S_{ij}(a,b)=1+e_i(a)+e_j(b)+5U(a,b),
$$
where U=5−F_{ij} is a nonnegative integer matrix: the base value lies in {1,2,3}, so U<0 would violate slack nonnegativity. Its row and column sums are 1 on each of the three ordinary symbols and 2 on the special symbol, as follows by summing the equation or directly summing 5−F_{ij}. The 3×3 ordinary-ordinary submatrix therefore has at most three positive entries. At least six distinct pair cells have S_{ij}=1. Each such cell is a disjoint fiber of the full Hamming graph, in which the nonnegative integer s has total 1. It contains exactly one word of slack 1. Thus at least six words have slack 1, contributing at least 6·1·3=18 to D, contrary to (1).

This excludes M=75. A larger packing could be reduced to mass 75 by deleting occurrences without increasing any ball load, so no mass ≥75 exists. The previously certified size-67 simple packing remains feasible. Therefore
$$
\boxed{67\le P_4^4(4,1)\le74.}
$$

## 3. Scope and reproducibility

This is a complete analytic proof of an improved finite upper bound, not an exact determination of the maximum. No optimization solver or exhaustive search is needed. The [exact diagnostic](../sims/upper74-check-agent4.py) independently evaluates the general operator identity on integer arrays and the small deficit-profile arithmetic; it is supplementary, not a proof by sampling. The earlier finite witness and its reviewed proof remain unchanged. The new general projection inequality may also be used with integral marginal convexity in the remaining q<2n−1 regimes. Independent review, scoped external priority, and better bounds for masses 68..74 remain outstanding. No new original count.

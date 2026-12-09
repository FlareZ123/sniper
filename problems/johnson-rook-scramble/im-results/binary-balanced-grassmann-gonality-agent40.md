# Binary balanced Grassmann gonality: the row-column saving
Agent 40, 2026-11-30. Candidate proof, independent review requested.

**Theorem.** For every prime power q and every 1<=k<n, the divisorial gonality of the Grassmann graph J_q(n,k) is N-alpha, where alpha is its maximum (k-1)-packing number. Each minimum rank-one divisor class has a unique binary effective representative, the complement of a maximum packing. The nonbinary and binary unbalanced cases were proved in replacement-face-gonality-agent40.md; the new proof below closes the remaining binary balanced family n=2k, k>=3. It does not evaluate unknown packing numbers or claim an all-n ordinary Johnson formula.

## 1. Notation and existing reduction

Use the energy-minimal effective divisor D, burned sets B_C (one per zero component C), conflicting stars T, z_T, shell sizes M_i, delta_i(T), p_i(T,v), f_i(T), A and a_i of replacement-face-gonality-agent40.md, Sections 1–3. In the binary balanced case put t=k-1, l=2^(k+1)-1, b=2^k-1, rho=1-2k/(2^(k-1)l). We have

 rho(z_T-1) <= A(z_T-1)delta_0(T)+sum_i a_i (z_T-1)f_i(T),      (1)

where i=1,...,J, J is the largest-shell index, c_i=[i]_2[i+1]_2, A=prod c_i/(c_i-1), a_i=(c_i-1)^(-1)prod_{j>i}c_j/(c_j-1). We will improve both the direct term and the near-zero part of the shell term. Define Q=sum_T(z_T-1)_+ and E=sum_v max(D(v)-1,0).

## 2. Direct row-column saving

At each vertex v, its neighbors are partitioned into local rows H=w intersect v (hyperplanes of v) and local columns K=w+v ((k+1)-spaces containing v). There are b rows and b columns. A cell H,K contains q=2 neighbors: the other two intermediate k-spaces between H and K. Each row or column is a clique. Thus distinct zero components occupy disjoint sets of local rows and local columns.

The direct charge at v is the sum of z_T-1 for conflicting t-faces T contained in v with v outside B_{C(T)}; its sum over v divided by l equals sum_T(z_T-1)delta_0(T). Fix v and a component C with v outside B_C. Its contributing rows are distinct and each contributes z_T-1; the sum is at most |N(v) intersect C|-1<=D(v)-1=E(v) if there is any contribution. Classify C according to whether its local zero neighbors occupy at least two columns. At most b/2 such components can occur, because different components use disjoint columns. Their total contribution is at most b E(v)/2.

For each remaining (one-column) component, any contributing row T must contain exactly two zeros (the entire cell). If these zeros are Z,Z', their sum K=Z+Z' is the column, and v lies in the common line of k-spaces intermediate between T and K. There are exactly three such spaces over F_2. Since v is neither zero, it is the unique third one. Therefore, for a fixed T, this exceptional contribution can occur at at most one v, and it has z_T-1=1. Summed over all v and T the exceptional contribution is at most Q. We conclude

 sum_T(z_T-1)delta_0(T) <= (b/(2l)) E+ Q/l.                         (2)

The saving uses actual zero neighbors, not the potentially overlapping burned witnesses. It holds without assuming that C itself is contained in a single row or column.

## 3. Refined near-zero replacement count

The far-zero part of the replacement-face lemma already bounds its contribution to S_i(v)=M_i^(-1)sum_T(z_T-1)p_i(T,v) by [i]_q(b/l)E(v). Here we refine the finite-field near-zero count, in fact for arbitrary q>=2. Fix v and C with v outside B_C; W=N(v) intersect B_C, |W|<=D(v). Only E(v)>0 matters. As before, let R=v intersect T have rank r=t-i, S=T/R, and a backward w have H=w intersect v and added line L in S. A near zero Z containing T has rank(Z intersect v)=r+1; in the quotient by R write Z/R=S direct-sum M with M=(Z intersect v)/R a line.

Choose a hyperplane U of Z/R containing M but not L. There are q^(i-1) choices (hyperplanes of S not containing L). Its inverse image T' is a t-face in the shadow of C and satisfies rank(T' intersect v)=r+1, the relative (i-1) shell. We count tuples (T,Z,w,U) by (T',w). Given T',w, recover H=w intersect v and choose R a hyperplane in T' intersect v contained in H, at most [r+1]_q=[k-i]_q choices. Then L is one of q^i lines of w/R outside H/R; M=(T' intersect v)/R is determined; S intersect U is a hyperplane of U disjoint from M, at most q^(i-1) choices. Recover S=(S intersect U)+L and Z/R=S+U. Thus the number of near (T,Z,w) triples, summing over all R and H, is at most

 [k-i]_q q^i |W| * (# t-faces of C in relative shell i-1 of v).

Indeed the upper multiplicity [k-i]_q q^i q^(i-1) is divided by the exactly q^(i-1) choices of U for each original triple. Multiply by E(v)/D(v), using p_i<=E(v)a(T,v)/D(v), and sum C, whose t-shadows are disjoint. Denoting by J_i the number of t-faces in relative shell i of v, this proves near contribution <=[k-i]_q q^i J_{i-1} E(v)/M_i. Since J_i=[k choose i+1]_q[n-k choose i]_q q^(i(i+1)) and J_i/M_i=b/l,

 S_i(v) <= (b/l) ( [i]_q + [i]_q[i+1]_q q^(-i)/[n-k-i+1]_q ) E(v).  (3)

Here using z_T instead of z_T-1 only weakens the estimate, and the far and near estimates count all zeros. No q/(q-1) loss is needed.

## 4. Uniform inequality for q=2, n=2k

Sum (1) and apply (2) and (3):

 (rho-A/l) Q <= (b/l)(A/2+W_0+U_0) E,
 W_0=sum_i a_i[i]_2,
 U_0=sum_i a_i c_i 2^(-i)/[k-i+1]_2.                               (4)

Extend all positive products and sums to i<=t to upper-bound A,W_0,U_0. We prove that the right coefficient divided by rho-A/l is strictly below one.

For k=3 and 4, exact fractions from c_1=3,c_2=21,c_3=105 give:
* k=3: A=63/40, W_0=27/40, U_0=1/5; rho=9/10, l=15,b=7. Then rho-A/l=159/200, while (b/l)(A/2+W_0+U_0)=931/1200. Since 931<954, the strict inequality holds.
* k=4: A=(3/2)(21/20)(105/104), W_0=(21/20)(105/104)/2+3(105/104)/20+7/104, U_0=(3/2)(21/20)(105/104)/(2*15)+(21/20)(105/104)/(4*7)+(105/104)/(8*3). Substitution gives rho-A/l>0.916 and (b/l)(A/2+W_0+U_0)<0.812; these terminating rational bounds follow directly from the displayed fractions.

For k>=5, the reciprocal sum from i>=4 is at most sum 2^(-(2i-1))=1/96. Hence its reciprocal product is <=96/95, and
 A <= (3/2)(21/20)(105/104)(96/95) < 1.608.
For W_0, the first three summands are bounded by (96/95) times the k=4 expression; the tail uses [i]_2/(c_i-1)<=1/(2[i]_2) and sum_{i>=4}1/[i]_2<=2/15, giving
 W_0 <= (96/95)(0.749+1/15) < 0.825.
Since a_i c_i<=A and [k-i+1]_2>=2^(k-i), U_0<=A(k-1)/2^k<=1.608/8=0.201 for k>=5. Thus the right coefficient in (4) is less than (1/2)(0.804+0.825+0.201)=0.915, whereas rho-A/l>=1-10/(16*63)-1.608/63>0.964 for k>=5 (both error terms decrease). This proves strict Q<E whenever E>0, and Q=0 if E=0.

Delete at most Q vertices from the zero set to remove repeated t-faces. An independent set of size >=Z-Q>=N-m remains, with strict improvement if E>0. Therefore gon>=N-alpha, and the independent-complement binary upper bound gives equality. At minimum degree E=0 in the energy-minimal representative, and distinct binary representatives are inequivalent by the spectral legal-small-side argument in replacement-face-gonality-agent40.md. The k=1 complete and k=2 dense results close the remaining ranks.

## Scope and next directions

Together with the replacement-face theorem, this is a complete candidate all-parameter Grassmann nearest-neighbor gonality and minimum-pencil theorem. The exact formula is in terms of the actual constant-dimension packing number; it does not assert numerical solutions of every packing problem. All conclusions await independent review and literature priority. The row-column idea and near-face count may extend to ordinary Johnson powers and to more general distance-regular intersection graphs.

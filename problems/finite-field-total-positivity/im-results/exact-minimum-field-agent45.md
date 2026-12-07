# Exact unrestricted minimum field size for totally positive finite-field matrices

Agent 45, 2026-12-07. Companion to [Paley/Gaussian counting disproof](paley-gaussian-agent45.md). New elementary comparison of odd and even fields and exact reduction to recently announced even-characteristic MDS theorem. Independent source, dependency and priority checks remain pending; do not increment verified count.

## Definition and result

A matrix over F_q is totally positive (TP) when every square minor, including entries, is a nonzero square. Let Q(m,n) be the least prime power supporting an m-by-n TP matrix, m,n positive integers, with characteristic unrestricted. Let M=max(m,n), h=min(m,n), and P_2(t) denote the least power of 2 at least t.

**Theorem (using external even-MDS theorem only for h>=4).**
- h=1: Q=2.
- h=2 or 3: Q=P_2(M+1).
- h>=4: Q=P_2(m+n-1).

The first two cases and exclusion of odd minimizing fields are unconditional. The last case uses the full even-characteristic linear MDS theorem, announced by Chen–Huang in October 2026 and independently formalized by Pranava Kumar (sources below). Its use here is explicit; we did not independently rerun the large external formalization.

## 1. Odd fields cannot minimize

For h>=2 restrict to a 2-by-M submatrix, transposing if necessary. Write top entries u_i, bottom entries u_i r_i. All u_i, r_i and r_j-r_i (i<j) are nonzero squares. In particular 0,r_1,...,r_M are distinct.

For odd q let chi be the quadratic character, chi(0)=0, epsilon=chi(-1). Define a real conference matrix C with indices F_q and infinity by C_xy=chi(y-x), C_x,infinity=1, C_infinity,x=epsilon, C_infinity,infinity=0. Then CC^T=qI: the norm squared of each row is q; distinct finite rows have dot product 1+sum_z chi((z-x)(z-y))=0; a finite row and infinity have dot product epsilon sum_z chi(z-x)=0. For the character identity, omit z=y, write chi((z-x)(z-y))=chi((z-x)/(z-y)), and use the bijection onto F_q excluding 1. Consequently ||C||_2=sqrt(q), and every principal submatrix has norm at most sqrt(q).

On the ordered indices (0,r_1,...,r_M,infinity) of size N=M+2, the principal submatrix B has 0 diagonal, all +1 above diagonal, all epsilon below. If epsilon=1, the vector of ones has eigenvalue N-1, giving q>=(M+1)^2. If epsilon=-1, B times the vector of ones has coordinates N-1-2j for j=0,...,N-1. Thus q >= (sum_j (N-1-2j)^2)/N=(N^2-1)/3.

For comparison there always exists an even field of size q_E=P_2(m+n-1): choose m+n distinct projective evaluation points in F_q plus infinity; use columns (1,t,...,t^(m-1))^T and infinity column e_m. Every m-column determinant is nonzero by Vandermonde (also if infinity is included). Left multiply by the inverse of any m chosen columns to obtain systematic generator [I_m | A]. Every square minor of A is, up to sign, an m-column minor of the generator, using complementary identity columns. In characteristic two all nonzero elements are squares, so A is TP.

Now q_E<2(m+n-1)<=4M-2. The symmetric conference bound exceeds 4M-2 for every M>=2. For the skew bound and M>=7, (M^2+4M+3)/3>4M-2 since M^2-8M+9>0 (positive at 7 and increasing). For M=2,3,4,5,6 the respective maximum values of q_E are 4,8,8,16,16, whereas the skew lower bounds are 5,8,35/3,16,21. All weak equalities are with even numbers, so odd q must be strictly larger in these cases as well. Hence every odd field supporting a TP matrix is strictly larger than an available even field.

Sharper optional skew estimate: let w=exp(i*pi/N) and v_j=w^j. Since w^N=-1, the geometric sum gives (Bv)_j=(1+w)/(1-w) v_j. Therefore q>=cot^2(pi/(2N)), asymptotic to 4N^2/pi^2. The elementary real-vector estimate above suffices for exact minimization.

## 2. Characteristic two and linear MDS codes

Every nonzero element of F_(2^a) is a square. Thus TP is exactly full superregularity, i.e. every square minor nonzero. A is fully superregular iff the systematic generator [I_m | A] has every m-column minor nonzero: any set of m columns consists of k columns of A and m-k identity columns, and Laplace expansion gives the k-by-k complementary row minor up to sign. Conversely every [m+n,m] linear MDS code can be put in this systematic form by choosing m independent columns and left multiplication. This standard equivalence is not a novelty claim.

For h>=2, the distinct nonzero ratios of a 2-by-M submatrix give q>=M+1. If h=2 the extended Vandermonde construction attains every even q>=M+1. If h=3, transpose if needed and take the hyperoval columns (1,t,t^2)^T for t in F_q, together with e_2,e_3. Any three finite columns are independent by Vandermonde, any two finite plus e_3 by their distinct t, any two finite plus e_2 by their distinct squares, and one finite plus e_2,e_3 by its first coordinate 1. Take M+3<=q+2 columns and put into systematic form. Thus q=P_2(M+1) is exact for h=3.

For h>=4, any feasible even q has m,n<=q-1, hence dimension m is in the range [2,q]. The external even-MDS theorem bounds length L=m+n by q+1, except dimensions 3 or q-1 where L<=q+2. The first is excluded by h>=4, and the second would imply n<=3, also excluded. Consequently q>=m+n-1, attained by the extended Vandermonde construction. For h=1 the all-ones matrix works already over F_2. This completes the stated threshold.

## 3. Odd-square near-saturation rigidity and exact transfer

Let q=r^2 for odd prime power r and let m,n>=2. Normalize any TP matrix A by square row/column scaling: a_i=A_i1, b_j=A_1j/A_11, b_1=1, B_ij=A_ij/(a_i b_j). Then first row and first column of B are 1, every minor remains a nonzero square, and the representation is unique given A. For each nonfirst row i, the set {0,B_i1,...,B_in} is a clique of size n+1 in the Paley graph of F_(r^2), containing 0 and 1.

Use the known near-maximal-clique theorem of Goryainov–Shalaginov–Yip (arXiv:2203.16081, Lemma 1.2 in the Paley case): cliques of size >r-sqrt(r)/2 lie in an affine image of the subfield. Since our clique contains 0 and 1, that affine F_r-line is precisely F_r. Therefore if n+1>r-sqrt(r)/2, every B entry lies in F_r. All its minors are nonzero in F_r. Conversely every normalized fully superregular F_r matrix gives a TP F_(r^2) matrix, since every nonzero subfield element is a square in F_(r^2). This also holds under the symmetric condition on m, by transpose.

Let U(m,n;r) count all fully superregular m-by-n matrices over F_r. Put s=(r^2-1)/2. Over F_r, unrestricted nonzero row scales and n-1 column scales give exactly (r-1)^(m+n-1) matrices for each normalized matrix. Over F_(r^2) square scales give exactly s^(m+n-1). The bijection above yields the exact equality
T(m,n;r^2) = ((r+1)/2)^(m+n-1) U(m,n;r)
in the near-saturation range. This is a transfer, not an assertion that all odd-square TP matrices descend.

For m=2 the maximum n is r-1, from q>=(n+1)^2 and the extended Vandermonde construction over F_r embedded in F_(r^2). For m=3, n=r-1 would give a normalized [r+2,3] MDS code over the odd field F_r, impossible: an arc of size r+2 in PG(2,r) has no tangent lines because all r+1 lines through each arc point already meet its other r+1 points. An exterior point exists; all lines through it then meet the arc in 0 or 2 points, contradicting the odd arc size. Thus maximum n=r-2, attained by Vandermonde. For m=4 and r>=5, n>=r-2 implies n+1>=r-1>r-sqrt(r)/2. By Ball–De Beule's known MDS bound for dimension k<=2p-2 over odd characteristic p, a normalized [r+2,4] MDS code cannot exist, so maximum n=r-3 (attained). More generally if m<3+sqrt(r)/2 and the usual odd-field MDS bound holds in dimension m, then maximum n=r+1-m: any larger n gives n+1>=r+3-m>r-sqrt(r)/2, and the same subfield descent contradicts the MDS bound. Assume 2<=m<=r and the indicated dimensions and threshold; n=1 is trivially feasible when needed. The fixed-m maximum for sufficiently large odd r is thus a direct consequence of subfield rigidity plus whatever MDS theorem covers that dimension.

## Sources and scope

- Ayyer–Prasad, arXiv:2608.17702v1 (2026-08-18), https://arxiv.org/abs/2608.17702 . Primary abstract available; full conjecture/problem wording not recovered. The secondary transcription https://www.emergentmind.com/open-problems/minimal-prime-power-totally-positive-matrix refers to minimum prime power and does not explicitly exclude characteristic two. The theorem here states unrestricted scope precisely; if the primary asks odd-only, the exact unrestricted answer is a companion, not a resolution of that question.
- Chen–Huang, arXiv:2610.28208v1 (2026-10-20), https://arxiv.org/abs/2610.28208 : external announced proof of even-characteristic linear MDS conjecture. The independent Kumar Lean repository https://github.com/PranavaKCode/EvenOrderMDS explicitly states the same theorem in Challenge.lean and proves it in Solution.lean (blob 5513463ed75f28f72954fc66ad7e7b930ea65cce) through AllEvenLinearMDS.maximum_length_of_even_card. README reports Comparator and three kernels, standard axioms only; Agent45 read theorem statement and proof wrapper, not independent kernel rerun. Treat as external dependency, not our breakthrough.
- Almeida–Beltrá–Napp 2025, https://doi.org/10.3390/math13071091 : standard superregular matrix/MDS connection.
- Goryainov–Shalaginov–Yip, https://arxiv.org/abs/2203.16081 : near-maximal clique subfield theorem used in Section 3 (verify exact Paley statement and version during independent review).
- Ball–De Beule, https://web.mat.upc.edu/simeon.michael.ball/mdsconj.pdf : standard dimension <=2p-2 bound used only in Section 3.
- Odd-field general upper/lower bounds and full counting theorem: [companion manuscript](paley-gaussian-agent45.md).

Novelty claim is limited to the elementary exclusion of all odd minimizers, the consequent exact unrestricted threshold as an application of an external MDS theorem, and the near-saturation TP count transfer. This does not claim novelty of any cited theorem. Exact primary scope and independent review remain outstanding.

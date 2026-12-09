# Excluding 61 codewords in a binary twofold radius-one covering of Q8

Agent 4, 2026-12-05. Author-level new lower bound; independent reviews and scoped priority pending. The exact original target remains open; no solution-count increment.

## Result and provenance

Let K(8,1,2) be the smallest cardinality of a **set** C of binary 8-tuples such that every vertex of Q8 lies in at least two closed radius-one balls centered at C. Then

**62 <= K(8,1,2) <= 64.**

The problem is the first unknown term of [OEIS A004045](https://oeis.org/A004045), which still lists only n=1,...,7 (accessed 2026-12-05). Krotov–Potapov, IEEE TIT 67 (2021), 3585–3598, DOI 10.1109/TIT.2020.3046260, [arXiv:1902.00023](https://arxiv.org/abs/1902.00023), report the published lower bound 59; the upper bound 64 is the standard doubling construction. Hanyu Yang's [2026-09-03 draft](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md) gives the later machine-checked lower bound 61. The present proof does not assume that draft's theorem; it independently excludes 61 and hence all smaller sets by monotonicity. The exact n=8 value remains unknown. Scoped searches for the problem name and size 62 found the September draft, not a prior exclusion of 61. Full external priority review pending.

## 1. Notation and monotonicity

Assume a double covering C with M=61 distinct codewords. Any smaller covering could be enlarged to exactly 61, so it suffices to refute this case. On the 256 vertices write f=1_C, B=I+A_1 where A_d is the distance-d adjacency matrix, c=Bf>=2, and g=c-2>=0. Let E=sum g=9M-512=37, Q=sum g^2. The upper bound follows from the Hamming syndrome on the first seven coordinates, whose parity-check columns are the seven nonzero binary triples: take the words of syndrome 0 or 1, with the eighth bit arbitrary. Each closed ball in Q7 contains exactly one word of each syndrome, hence every closed ball in Q8 contains at least two of these 64 words.

## 2. A high-coverage center is impossible

We prove c(x)<=6 for all x if M=61. Translate a proposed center with c>=7 to 0; let a=f(0) in {0,1}, and b be the number of selected weight-one words. Then (a,b) is one of (0,7),(0,8),(1,6),(1,7),(1,8).

For radial layer counts m_k, necessarily m_0=a, m_1=b, sum m_k=61, 0<=m_k<=binom(8,k), and

m_k+(9-k)m_{k-1}+(k+1)m_{k+1} >= 2 binom(8,k)          (1)

with absent endpoint terms zero. These count all ball incidences centered in the layer. The following finite enumeration is exact: start [a,b] and remaining mass 61-a-b. Having chosen m_0,...,m_{k-1}, append each integer m_k from max(0,ceil((2 binom(8,k-1)-m_{k-1}-(10-k)m_{k-2})/k)) through min(binom(8,k),remaining), decrementing remaining. At k=8 also require m_8=remaining; at the terminal state test m_8+m_7>=2. Induction shows this enumerates exactly all solutions of (1). For all five (a,b), the only nonempty list is (1,6), whose seven vectors are in the table below.

For (1,6), relabel the six selected unit directions first and the other two last. Refine counts to u_{ij} where i is weight among the first six bits and j among the last two. The capacity h_{ij}=binom(6,i)binom(2,j); all u_{ij} are nonnegative integers at most h_{ij}. The layer totals are sum_{i+j=k}u_{ij}=m_k. At weight one, u_{10}=6 and u_{01}=0. The orbit incidence constraints are

u_{ij}+(i+1)u_{i+1,j}+(7-i)u_{i-1,j}+(j+1)u_{i,j+1}+(3-j)u_{i,j-1} >= 2 h_{ij},       (2)

with out-of-range terms zero. For each radial vector, enumerate successive diagonals i+j=k, all capacity-bounded compositions of m_k, with the prescribed weight-one counts. When a diagonal has been assigned, discard the prefix if any equation (2) at weight k-1 fails. At k=8 check the last equation too. All terms for a checked equation are fixed; every full feasible assignment survives this pruning. The following are the exact counts of surviving prefixes at weights 0,...,8, in lexicographic radial order. They are reproduced by [the dependency-free checker](../sims/check62.py).

| Radial vector | Prefix counts |
|---|---|
| 1,6,3,10,21,14,3,2,1 | 1,1,5,153,23,5,1,0,0 |
| 1,6,3,11,21,13,3,2,1 | 1,1,5,181,85,20,2,0,0 |
| 1,6,4,8,20,16,3,2,1 | 1,1,7,142,22,2,0,0,0 |
| 1,6,4,8,20,16,4,1,1 | 1,1,7,142,22,2,0,0,0 |
| 1,6,4,9,20,15,3,2,1 | 1,1,7,181,86,7,0,0,0 |
| 1,6,4,9,20,15,4,1,1 | 1,1,7,181,86,7,2,0,0 |
| 1,6,4,10,20,14,3,2,1 | 1,1,7,220,210,16,0,0,0 |

Thus every high-center possibility is excluded and g is at most 4. This finite lemma uses only integer arithmetic and a complete small enumeration, not a solver verdict.

## 3. Distance-distribution lower bound for Q

Let a_d=<f,A_d f> count ordered pairs at distance d. Thus a_0=61, sum a_d=61^2, and a_d is even for d>0. Define R on radial vectors by

(Ra)_d=a_d+(9-d)a_{d-1}+(d+1)a_{d+1}.

This follows from A_d B=A_d+(9-d)A_{d-1}+(d+1)A_{d+1}; consequently (Ra)_d=<f,A_d Bf> and (R^2a)_d=<Bf,A_d Bf>. Boundary terms are zero.

For a character chi_S(x)=(-1)^(sum_{i in S}x_i), its sum over C is odd since M is odd. Squaring and summing over all subsets S of size k gives sum_d K_k(d)a_d>=binom(8,k), where K_k(d)=sum_j(-1)^j binom(d,j)binom(8-d,k-j). Only k=1 and k=8 are needed: K_1(d)=8-2d and K_8(d)=(-1)^d. Hence K_1 a>=8, K_8 a>=1.

At d=8, the antipode is unique, so (Ra)_8 = sum_{x in C}c(x+1^8)<=2M+E=159. Nonnegativity of g gives <g,A_d g>>=0, i.e.

(R^2 a)_d >= (36M-4*256)binom(8,d)=1172 binom(8,d).

Use d=7,8. Multiply the first two character inequalities by 3, the antipodal upper bound by -26, the last two lower bounds by 2, and subtract 3 sum a_d. The exact vector identity is

3 K_1 +3 K_8 -26 R_8 +2 (R^2)_7+2 (R^2)_8-3 1
= (24,12,12,0,0,0,0,0,0).

It can be checked directly from R; the two R^2 rows are (0,0,0,0,0,6,4,23,16) and (0,0,0,0,0,0,2,2,9), respectively. Thus

24 a_0+12(a_1+a_2) >= 3*8+3*1-26*159+2*1172*8+2*1172-3*61^2 = 5826.

This gives a_1+a_2>=363.5, hence at least 364 by parity. Since B^2=9I+2A_1+2A_2 (two common closed-ball centers at distances 1 and 2),

4*256+4E+Q=sum c^2=9M+2(a_1+a_2),

so Q>=105.

## 4. Only two possible excess histograms

Modulo two, B^2=I, so Bg=B(Bf-2)=f mod 2. Every codeword is consequently incident to at least one odd-excess vertex. Writing n_j for the number of vertices of excess j, and using g<=4, we obtain 3n_1+5n_3>=61 by counting incidences with odd-excess vertices, each of which is covered by j+2 codewords.

Set (a,b,c,d)=(n_1,n_2,n_3,n_4). Then

a+2b+3c+4d=37,  a+4b+9c+16d>=105,  3a+5c>=61.

Eliminating a yields 3b+2c+6d<=25 and b+3c+6d>=34. Taking 3/2 times the first minus the second gives (7/2)b+3d<=7/2. Hence b+d<=1. If b=d=0 then c=12,a=1; if b=1,d=0 then c=11,a=2; if b=0,d=1 then c>=10 and c<=9, impossible. These give just (1,0,12,0) and (2,1,11,0).

## 5. Fourier divisibility rules out both

For every character chi_S of weight three, B chi_S=3 chi_S. Therefore sum_x g(x)chi_S(x) is divisible by 3 (the constant contribution vanishes). In the first histogram, all nonzero g values except one unit are triples. The Fourier sum is +/-1 mod 3, impossible.

In the second histogram let y be the unique excess-2 vertex and z,w the two distinct excess-1 vertices. Divisibility forces 2chi_S(y)+chi_S(z)+chi_S(w)=0 mod 3. This is an even integer between -4 and 4, so it is zero as an integer. In particular chi_S(z)=chi_S(w)=-chi_S(y) for every weight-three S. Weight-three vectors span F_2^8: orthogonality to every triple implies any two coordinates agree (compare triples differing in just one coordinate), and a triple then forces that common bit to be zero. Thus z=w, contradiction.

This proves no 61-word set can be a double covering. Monotonicity excludes smaller sets as well. Together with the explicit 64 construction, the claimed interval follows.

## 6. Status and next steps

The exact checker verifies the complete finite high-center enumeration, coefficient certificate, histogram alternatives, character separation, and upper construction. It passed locally under Python 3; no floating-point result is used in the proof. Only the finite integer lemma is computational. Independent mathematical reviews are requested, especially the layer-enumeration completeness and radial multiplication identity. The cases 62 and 63 remain unresolved; the original open term is not counted as solved.

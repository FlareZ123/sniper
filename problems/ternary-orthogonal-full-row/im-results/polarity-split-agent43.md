# Prime-local split obstruction and polarity parity at orders 7p

Agent 43, 2026-12-15. **New necessary conditions, not a classification of admissible orders.** The original Christian–Shader necessity question was resolved previously by the public order-30 counterexample; this work concerns A51's separate 7p companion. It uses the equality reduction in [seven-prime-screen-agent51.md](../seven-prime-screen-agent51.md) and strengthens the earlier [incidence note](extremal-prime-incidence-agent43.md). No additional original count.

## 1. A prime-local split lemma

Let an integer square matrix have nonzero pairwise orthogonal rows. Let p be an odd prime, and suppose every row whose squared norm is divisible by p has norm exactly p c_i with p not dividing c_i. Stack these r rows in R, let D=diag(c_1,...,c_r), and let P be their real orthogonal projector. The complementary projector formula gives
[
 P=I-\sum_{p\nmid w_j} w_j^{-1}r_j^\top r_j,
]
so P is p-integral (its entries lie in the localization Z_(p)). Consequently
[
 RR^\top=pD,\qquad R^\top D^{-1}R=pP\equiv0\pmod p.
]

Write bars for reduction in F_p and s=rank(\bar R). The column space of \bar R is totally isotropic for the nondegenerate form D^{-1}, by the second identity. Thus s<=floor(r/2).

The left kernel U=ker(\bar R^\top) is totally isotropic for D: for any a,b in U choose integer lifts, then both a^T R and b^T R are divisible by p entrywise. Their dot product is divisible by p², but equals p a^T D b by the first identity. Hence a^T D b=0 modulo p. As dim U=r-s, also r-s<=floor(r/2). Combining yields
[
 r=2s,\qquad \operatorname{rank}_{\mathbb F_p}(\bar R)=r/2.
]

Moreover a nondegenerate symmetric form of dimension 2s having a totally isotropic s-space has determinant (-1)^s times a nonzero square: extend any basis of the isotropic space to a basis of the whole space. The Gram matrix has blocks [[0,B],[B^T,C]], where B is nonsingular (otherwise a nonzero first-block vector is radical), and its determinant is (-1)^s det(B)^2, by swapping the two sets of s columns. A change of basis changes determinant by a square. Thus, writing chi_p for the quadratic character,
[
 \boxed{\chi_p((-1)^{r/2}\prod_{i=1}^{r} c_i)=1.}\tag{1}
]
This is stronger than the even-rank determinant condition alone, and requires neither a p-adic classification nor an assumed rank of R modulo p. It applies to arbitrary integral row-orthogonal matrices, provided the selected row norms have valuation exactly one.

## 2. Specialization to odd order 7p

Normalize a full ternary row to all ones. It is the only full row because every other row is balanced and has even weight. For p>7 the only p-divisible weights are 7p (once) and 2p,4p,6p. Let a,b,c count the three latter types and r=1+a+b+c. The factors in (1) are 7,2,4,6 with the given multiplicities. Euler's criterion gives the following exact restrictions on the seven residual primes in A51's screen (all also require r even).

| p | chi(−1) | chi(2) | chi(4) | chi(6) | chi(7) | extra condition modulo 2 |
|---:|---:|---:|---:|---:|---:|---|
| 11 | − | − | + | − | − | r/2+a+c+1=0 |
| 13 | + | − | + | − | − | a+c+1=0 |
| 17 | + | + | + | − | − | c+1=0 |
| 19 | − | − | + | + | + | r/2+a=0 |
| 23 | − | + | + | + | − | r/2+1=0 |
| 37 | + | − | + | − | + | a+c=0 |
| 47 | − | + | + | + | + | r/2=0 |

In particular p=23 requires r=2 mod 4, and p=47 requires r=0 mod 4. At p=37, a+c is even and therefore b is odd.

## 3. Absolute-point parity in the equality cases

Retain A51's notation M=84P. For p=47, M=J+7T and T=D-A, with diagonal labels D_i in {5,6}, A the simple adjacency. A51 proves T²=12T+5J and T1=−35·1. Define S=6I−T=A+diag(6−D_i). This is a symmetric 0–1 incidence matrix with
[
 S^2=36I+5J,\qquad S1=41·1.
]
At p=37 instead use A51's complement T'=12I−T−J, with diagonal 11−D_i and T'^2=12T'+7J, T'1=−37·1. Then S=6I−T' has S²=36I+7J and S1=43·1. These are polarity matrices of symmetric (329,41,5) and (259,43,7) designs respectively; the usual interpretation of diagonal entries as absolute points is standard (see [designs with a polarity](https://www.maths.gla.ac.uk/~es/polar/polarities.php)). No existence of either design is assumed.

Let d be the vector of diagonal entries of S and L=1^T d. For any symmetric 0–1 matrix,
[
 (S^3)_{ii}=\sum_{j,k}S_{ij}S_{jk}S_{ki}\equiv\sum_j S_{ij}^2S_{jj}=(Sd)_i\pmod2,
]
since terms j≠k cancel in swapped pairs. Here S³=36S+lambda*k J, with lambda,k odd. Thus every row meets the diagonal support in an odd number of positions:
[
 Sd\equiv1\pmod2,\qquad kL=1^T Sd\ge v.\tag{2}
]
This uses loops as incidences, not as ordinary graph degrees. Also the complement of the diagonal support meets each row in an even number.

For p=47 write H for the number of labels D_i=6. Then L=329−H. By (2), L>=ceil(329/41)=9; in particular the five-loop case H=324 left open in the earlier note is impossible. By A51's trace formula 12r=1692+H and (1), 4 divides r, so H=36 mod 48. Since 0<=H<=329 and H<=320, the complete surviving list under these new necessary conditions is
[
 \boxed{H\in\{36,84,132,180,228,276\}}.
]
The corresponding rank list is {144,148,152,156,160,164}; the corresponding loop counts are {293,245,197,149,101,53}. This reduces the previous fourteen trace-allowed H values to six. None of the six is asserted realizable.

For p=37, L=H, so (2) gives H>=ceil(259/43)=7, weaker than A51's H=19 mod 24; the all-high SRG possibility is not excluded. But every row meets the high set in odd incidence, and the p-local split condition imposes b odd.

## 4. Scope and reproducibility

The entire proof is elementary. [Exact arithmetic and parity regression](../sims/polarity_split_agent43.py) computes every Legendre sign and the surviving trace list, checks the diagonal-cube parity on every symmetric binary matrix of sizes 1 through 5, and checks determinant parity on small split/nonsplit diagonal forms. Those finite checks corroborate the calculations; the all-dimensional statements follow from the preceding proof, not sampling. Independent mathematical review and any broader priority claim remain pending. The next obligation is to exploit ternary bases or design feasibility for the six remaining order-329 cases and all remaining order-259 cases.

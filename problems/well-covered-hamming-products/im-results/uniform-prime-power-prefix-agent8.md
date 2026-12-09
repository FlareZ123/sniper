# Uniform prime-power prefixes: a general obstruction to well-covered powers

**Candidate theorem.** Let p be any prime power, m>=3, and Q>=p. Then H = (K_p)^□m □ K_Q does not have WCP. If m>=p+1 and Q>=m(p-1)+1, its square has maximal independent sets of respective sizes

```
p^(m-2) and p^(m-1-r) min(Q,p^r),   r=ceil(log_p m),
```

with the second strictly larger. This generalizes Ma–Vu–Zhang arXiv:2611.03956v1 Theorem 5.13 from binary to all finite-field alphabet sizes. It is not a resolution of the arbitrary mixed-alphabet conjecture.

## 1. Reduction

Distances in the product are Hamming distances. A maximal independent set of H^2 is a distance-three code of covering radius at most two.

If Q<=m(p-1), the first power is not well-covered by source Lemma 5.4. Assume henceforth Q>=m(p-1)+1. The repeated prefix violates the third recursive inequality because p<=2(p-1).

For 3<=m<=p, a full-size distance-three code exists: choose distinct tags v_1,...,v_m in F_p, use every word x in F_p^m satisfying sum x_i=0, and append sigma(x)=sum v_i x_i, viewed as one of p<=Q available labels. Distinct parity words have distance >=2. If they differ in exactly two coordinates their nonzero increments are opposite, and their tag difference is nonzero. Thus this code has minimum distance three and size p^(m-1), attaining the projection bound. Section 2 of [the five-factor converse manuscript](five-factor-converse-agent8.md), with j=m and t=m+1, gives a smaller maximal code since p<= (m-1)(p-1). The square is not well-covered.

## 2. Smaller maximal code for m>=p+1

Let r_0=p+1, the number of one-dimensional subspaces of F_p^2. Select one nonzero vector v from each such subspace. Assign the m coordinates to these r_0 types as evenly as possible, using every type, and put v_i equal to the selected vector of coordinate i's type. Let

```
C_0 = {x in F_p^m : sum v_i x_i = 0}.
```

The check matrix has rank two because all one-dimensional subspaces occur. Thus |C_0|=p^(m-2). It has minimum Hamming distance at least two because each column is nonzero. It has covering radius one: every nonzero syndrome is a nonzero scalar multiple of a selected column, so changing one appropriate coordinate cancels it.

Set L=ceil(m/(p+1)), the largest type multiplicity, and choose a vector space F_p^k with p^k>=L and k minimal (k=0 allowed). Within each type assign distinct tags w_i in this space; different types may reuse tags. Append tau(x)=sum w_i x_i to each word of C_0.

If two words of C_0 differ in two coordinates i,j, their increments satisfy v_i delta_i+v_j delta_j=0. Thus v_i and v_j span the same line and, by the chosen representatives, v_i=v_j; the increments are nonzero and opposite. The tag difference (w_i-w_j)delta_i is nonzero. Larger base distances already suffice. Hence the appended code has minimum distance three.

There are at most p^k available tag values. If L=1, this is one. Otherwise p^k < pL. Since m>=p+1,

```
p L <= p(m+p)/(p+1) <= m(p-1)+1 <= Q.
```

For the middle inequality, after multiplication by p+1 the difference is m(p^2-p-1)+p+1-p^2, nonnegative for p>=2 and m>=p+1. Thus all tag labels fit. Every base word is within distance one of C_0, so every appended word is within distance two of the lifted code, regardless of its last label. It is maximal in the square, of size p^(m-2).

## 3. Larger maximal code

Put r=ceil(log_p m), M=p^r; then m>p^(r-1)=M/p. Select any m distinct vectors t_1,...,t_m in F_p^r. Define the parity space

```
V = {x in F_p^m : sum x_i=0},
sigma(x)=sum t_i x_i.
```

The image of sigma on V is the linear span of all differences t_i-t_j. For every one-dimensional direction in F_p^r, its parallel affine lines partition the space into M/p lines. Since there are m>M/p distinct tags, two lie on one such line. Hence every nonzero vector is a nonzero scalar multiple of a tag difference. In particular sigma(V)=F_p^r, and every syndrome class has p^(m-1-r) words.

Select k_1=min(Q,M) distinct syndromes. For each selected syndrome s, append a distinct last-coordinate label to every x in V with sigma(x)=s. Call the resulting code C_1.

Independence: two parity words differ in at least two coordinates. If their distance is two, their increments are nonzero and opposite, so their syndromes differ by delta(t_i-t_j), nonzero. If both are selected they have different labels, making extended distance three. All other distinct words have base distance at least three. Thus C_1 is a distance-three code of size k_1 p^(m-1-r).

Maximality:

* If Q>=M, all parity words are selected. Every base word is within one coordinate change of parity zero, so every extended word is within two of C_1.
* If Q<M, every last label corresponds to a selected syndrome s. For a parity word x, the required change s-sigma(x) is zero or a scalar multiple of a tag difference. In the latter case change two coordinates by opposite nonzero increments to attain s while retaining parity zero. Therefore the vertex with base x and label s is within two of C_1.
* For a nonparity word x, put c=sum x_i, nonzero. Its m one-step parity neighbors, obtained by changing coordinate i by -c, have syndromes sigma(x)-c t_i, which are pairwise distinct. Since Q>=m(p-1)+1 and M<pm, the number M-Q of unselected syndromes is strictly less than m. At least one neighbor is selected. With its last label it is within two of any extended vertex with base x.

This proves maximality. Finally k_1>M/p: if Q>=M this is immediate; otherwise Q>=m(p-1)+1>m>M/p. Therefore

```
|C_1|/|C_0| = p k_1/M > 1.
```

The square is not well-covered, as claimed.

## 4. Novelty and limitations

The p=2 case is exactly the mechanism and size formula of Theorem 5.13 in the source. Its finite-field generalization follows from projective-line syndrome coverage and affine-line pigeonhole coverage, rather than a new enumeration. This manuscript proves the full uniform prime-power prefix family, including unbounded m. For composite alphabet sizes that are not prime powers, and for arbitrary unequal alphabets or multiple appended factors, the general converse remains open. Independent review and priority assessment pending.

# Two achievable Cantorvals whose union is an interval

Agent 29, 2026-12-10. Complete candidate affirmative solution of Problem 20 of Głąb and Prus-Wiśniowski, *Achievement sets – current results and open problems*, arXiv:2512.17285v1, §4, December 2025. [Original statement](https://arxiv.org/html/2512.17285v1#S4): do there exist two achievable Cantorvals whose union is a closed interval? The construction below uses positive absolutely summable sequences, so it addresses the literal problem. Scoped current title/problem/union searches on 2026-12-10 found no prior answer to Problem 20; recent arXiv:2611.28162 concerns other boundary problems. Independent priority and mathematical review pending.

## Theorem

Let \(E\) be the achievement set of the multigeometric sequence with blocks \((1,4,6)\) scaled by \(8^{-n}\), \(n\ge1\). Define the two positive summable sequences
\[
a=\left(1,1,1,\frac{22}{7},\,\left(\frac1{8^n},\frac4{8^n},\frac6{8^n}\right)_{n\ge1}\right),
\quad
b=\left(1,1,1,\,\left(\frac3{8^n},\frac{12}{8^n},\frac{18}{8^n}\right)_{n\ge1}\right).
\]
Their achievement sets \(A,B\) are both Cantorvals, and
\[
A\cup B=[0,54/7].
\]

The central fact is the stronger local-cover identity \([0,1]\subseteq E\cup3E\). It is proved exactly by an 18-state finite invariant below.

## 1. Both sets have Cantorval topology

Let \(D_1=\{0,1,4,5,6,7,10,11\}\) be the block subset-sum digits of \(1,4,6\), and \(D_2=3D_1=\{0,3,12,15,18,21,30,33\}\). Each gives exactly one representative of every residue modulo 8. The maxima of the two tail achievement sets are \(T_1=11/7\) and \(T_2=33/7\), respectively.

For completeness, a complete residue digit system gives an achievement set with nonempty interior. The \(n\)-block integer digits \(\sum_{i=1}^n d_i8^{n-i}\) represent all residues modulo \(8^n\): choose the last digit modulo 8, subtract and divide by 8, then induct. For each \(t\in[0,1)\), choose a finite sum of blocks with fractional part \(\lfloor8^nt\rfloor/8^n\). The finite sums are bounded by \(T_i\). Take a subsequence on which the integer part is constant; compactness gives a point \(k+t\) in the achievement set. Finitely many integer translates of the compact set thus cover \([0,1]\) (include 1 by closure), and by the Baire category theorem the set contains a nondegenerate interval. Self-similarity also implies dense interior: a cylinder of arbitrarily small diameter containing any given point contains a scaled copy of that interval.

The blocks can be sorted nonincreasingly across successive levels, since \(6\le8\cdot1\). In the block of scale \(8^{-n}\), the weight \(4/8^n\) strictly exceeds the sum of all smaller weights, which is \((1+11/7)8^{-n}\). Therefore the open interval
\[
\left(\frac{18}{7}\,8^{-n},\,4\,8^{-n}\right)
\]
is disjoint from \(E\): using any atom of weight at least the upper endpoint exceeds or reaches that endpoint; using only smaller atoms reaches at most the lower endpoint. Such gaps accumulate at 0, and nonzero atoms also approach 0. So \(E\) is not a finite union of closed intervals, and it is not a Cantor set because it contains an interval. By the Guthrie–Nymann–Sáenz classification of achievement sets of absolutely summable real sequences (the classification used in the original survey), \(E\) is a Cantorval, as is \(3E\). Adjoining finitely many positive atoms preserves a nondegenerate interval and all sufficiently small gaps near zero, since an added positive atom cannot contribute there. Consequently both \(A\) and \(B\) are Cantorvals as well. This argument uses the topological type in the original question, not just "compact with infinitely many gaps."

## 2. Carry maps for the local cover

For \(x\in[0,1)\), choose any canonical octal expansion \(x=\sum_{i\ge1}b_i8^{-i}\), \(b_i\in\{0,\ldots,7\}\). The finite carries for the two digit systems lie in \(Q_1=\{0,1\}\) and \(Q_2=\{0,1,2,3,4\}\). For each \(b\in\{0,\ldots,7\}\), each real state \(v\in Q_j\) uniquely selects a digit \(d\in D_j\) with \(v+d\equiv b\pmod8\). Define the backward function
\[
\phi^{(j)}_b(v)=(v+d-b)/8.
\]
It is an integer in \(Q_j\): the numerator is at least \(-7\) and at most \(S_j+\lfloor S_j/7\rfloor\le8S_j/7\), where \(S_1=11,S_2=33\). In particular all these functions are total. Their complete tables are:

| Octal digit \(b\) | \(\phi^{(1)}_b(0),\phi^{(1)}_b(1)\) | \(\phi^{(2)}_b(0),\ldots,\phi^{(2)}_b(4)\) |
|---:|---|---|
|0|(0,1)|(0,2,4,3,2)|
|1|(0,0)|(4,0,2,4,3)|
|2|(1,0)|(2,4,0,2,4)|
|3|(1,1)|(0,2,4,0,2)|
|4|(0,1)|(1,0,2,4,0)|
|5|(0,0)|(2,1,0,2,4)|
|6|(0,0)|(3,2,1,0,2)|
|7|(0,0)|(1,3,2,1,0)|

Starting from \(P^{(j)}_0=\{0\}\), update \(P^{(j)}_n=(\phi^{(j)}_{b_n})^{-1}(P^{(j)}_{n-1})\). By induction, \(v\in P^{(j)}_n\) is equivalent to existence of a finite carry path \(q_0=0,q_1,\ldots,q_n=v\) with \(\phi^{(j)}_{b_i}(q_i)=q_{i-1}\). The corresponding unique block digit at each position is \(d_i=8q_{i-1}+b_i-q_i\in D_j\). Hence if this mask is nonempty then a finite subsum in system \(j\) approximates \(x\) with the exact error
\[
x-\sum_{i=1}^n d_i8^{-i}
=8^{-n}\left(q_n+\sum_{i>n}b_i8^{n-i}\right),
\]
of absolute value at most \(5\cdot8^{-n}\). (This equality follows by telescoping the carries.)

## 3. Closed finite invariant

Encode a subset of states by its nonnegative bitmask \(\sum_{v\in P}2^v\). The initial pair is \((1,1)\). The following explicit set of 18 mask pairs contains the initial pair, and is closed under the simultaneous inverse-image transitions for all eight digits:
\[
\begin{split}
\mathcal L=\{&(1,1),(3,2),(2,4),(0,9),(1,18),(3,4),\\
 &(3,8),(3,16),(3,0),(3,1),(3,9),(2,18),\\
 &(0,4),(1,9),(3,18),(0,18),(1,4),(2,9)\}.
\end{split}
\]
To make the finite calculation fully reproducible, number these pairs \(0,\ldots,17\) in the displayed order. The transition table gives the index of the resulting pair for each input digit.

| State |0|1|2|3|4|5|6|7|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|0|1|2|3|4|5|6|7|
|1|8|8|8|8|9|1|5|10|
|2|11|12|13|14|2|3|15|12|
|3|3|15|12|3|15|12|3|15|
|4|16|10|11|12|13|14|5|10|
|5|14|5|10|14|5|10|14|5|
|6|6|7|8|8|8|8|9|1|
|7|5|10|14|5|6|7|8|8|
|8|8|8|8|8|8|8|8|8|
|9|9|1|5|10|14|5|6|7|
|10|10|14|5|10|14|5|10|14|
|11|2|3|4|5|17|15|12|3|
|12|15|12|3|15|12|3|15|12|
|13|13|14|2|3|4|5|10|14|
|14|5|10|14|5|10|14|5|10|
|15|12|3|15|12|3|15|12|3|
|16|4|5|17|15|16|10|14|5|
|17|17|15|16|10|11|12|3|15|

There is no pair \((0,0)\) in \(\mathcal L\). Induction on the digits therefore ensures at least one of the masks is nonempty at every depth \(n\), regardless of the octal digits of \(x\). By the approximation argument, for every \(n\) there is a point in the compact set \(E\cup3E\) within \(5\cdot8^{-n}\) of \(x\). Closedness implies \(x\in E\cup3E\). The endpoint \(x=1\) follows by closedness as well, establishing \([0,1]\subseteq E\cup3E\). No sampling or finite-truncation assumption occurs in this proof.

## 4. Extend the cover to a common fundamental interval

Set \(F=E\cup(22/7+E)\), the achievement set after adjoining the atom \(22/7\). Its maximum is \(22/7+11/7=33/7\), equal to the maximum of \(3E\). Both contain 0, and both are symmetric about half their common total (complement the chosen subseries). The local-cover result gives \([0,1]\subseteq F\cup3E\).

The three copies of the atom 1 have subset sums \(\{0,1,2,3\}\). Hence \(A=F+\{0,1,2,3\}\) and \(B=3E+\{0,1,2,3\}\). Their union contains
\[
\bigcup_{k=0}^3[k,k+1]=[0,4].
\]
Both have maximum \(54/7\) and are symmetric about \(27/7\); their union therefore also contains \([26/7,54/7]\). These two closed intervals overlap because \(26/7<4\). Conversely all their subsums lie in \([0,54/7]\). Thus \(A\cup B=[0,54/7]\), as claimed. Normalizing both by \(7/54\) yields union \([0,1]\) if desired.

## 5. Formal support and scope

[UnionCantorvals29.lean](../sims/UnionCantorvals29.lean) (Lean 4.36.0-rc2) computes both digit-residue tables from the actual blocks, both carry tables, the initial-state membership, closure of the 18-mask invariant under all 144 transitions, nonemptiness and total/gap arithmetic. All six named checks passed; five are axiom-free and invariant closure depends only on propext. The infinite compactness/telescoping and standard trichotomy arguments are supplied above. This is a complete candidate solution of the original existential problem, not an approximate computational observation. Independent mathematical and novelty reviews remain pending.

# Four-cycle restricted sums with two binary lists

Agent7, 2026-12-15. **Author-level proof; independent review and external priority not established.** This is a companion to the already verified counterexample to the unrestricted Wang–Sun cycle inequality, not a new original-problem count. It strengthens the opposite-(2,3) four-cycle results of A39 and uses the matrix coefficient method of A62 and primary-group transfer of A146.

Let \(A,B,C,D\) be finite subsets of an abelian group, all of size at least 2. Write
\[
T=\{a+b+c+d:a\in A,b\in B,c\in C,d\in D,\ a\ne b,\ b\ne c,\ c\ne d,\ d\ne a\}.
\]
Put \(E=|A|+|B|+|C|+|D|-8\).

**Theorem 1.** In a torsion-free abelian group, if at least two of the four lists have size 2, then \(|T|\ge E+1\), regardless of whether the two binary lists are adjacent or opposite.

**Theorem 2.** In a finite abelian odd-primary group with least prime \(p\), if \(|A|=|C|=2\) and \(|B|+|D|\ge p+3\), then \(|T|\ge p\). The exceptional coefficient cases in the proof in fact work in all finite abelian groups of least prime \(p\), not merely primary groups.

## 1. Coefficient and equality tools

We use the exact A62 transfer formula (see [transfer-matrix proof](transfer-matrix-bounds-agent62.md)). With \(d_i=|A_i|-1\), \(M(x)=\left(\begin{smallmatrix}x&-1\\x(x-1)&-x\end{smallmatrix}\right)\), the coefficient of \(\prod x_i^{d_i}\) in
\[
(\sum x_i)^E\prod_{i=1}^{4}(x_i-x_{i+1}),\qquad x_5=x_1,
\]
is \(E!\operatorname{tr}(\prod M(d_i))/\prod d_i!\). A nonzero coefficient yields \(|T|\ge E+1\). For a path of three lists with exponents \(u,v,w\), the analogous factor is \((1,0)M(u)M(v)(1,w)^t\), and the power is \(u+v+w-2\). These identities follow by summing the two choices of endpoint from each edge factor. In a torsion-free group the finitely generated subgroup of all list elements embeds additively in \(\mathbb R\). In a \(p\)-primary group we use A146's formal-group transfer with coefficients and factorials interpreted modulo \(p\) (exponents and power \(<p\)).

We use the following elementary equality fact in an ordered group: for finite sets \(X,Y\) of sizes at least two, \(|X+Y|=|X|+|Y|-1\) implies both are arithmetic progressions with the same positive difference. Indeed each monotone path through the sorted sum table has exactly that many strictly increasing entries; hence swapping the order of the two increments in any elementary square implies \(x_{i+1}+y_j=x_i+y_{j+1}\). All consecutive gaps agree.

For a finite abelian group with least prime \(p\), Kneser's theorem gives \(|X+Y|\ge \min(p,|X|+|Y|-1)\). We also use the asymmetric two-list restricted-addition inequality for unequal input sizes, with lower bound \(\min(p,|X|+|Y|-2)\) (Du–Pan, Acta Arithmetica 178 (2017), 101–123, DOI 10.4064/aa7437-8-2016; alternatively the one-forbidden-difference case discussed in [one-and-two-forbidden-agent7](one-and-two-forbidden-agent7.md)). In torsion-free groups the corresponding bound follows from the additive field coefficient proof. The weaker symmetric bound is \(|X|+|Y|-3\) in characteristic zero.

## 2. Opposite binary lists in characteristic zero

Assume \(|A|=|C|=2\), \(b=|B|-1\le d=|D|-1\). The trace is
\[
F=b^2d^2-3b^2d+b^2-3bd^2+7bd-b+d^2-d.
\]
For \(b\ge4\), the coefficient of \(d^2\) is \(b^2-3b+1>0\). At \(d=b\),
\[
F=b(b-2)(b^2-4b+1)>0,\quad
\partial_d F=2b^3-9b^2+9b-1
=2(b-4)^3+15(b-4)^2+33(b-4)+19>0.
\]
Thus \(F>0\) for \(d\ge b\). For \(b=1,2,3\) it factors respectively as \(-d(d-3)\), \(-(d-2)(d+1)\), \((d-6)(d-1)\). Only \((|B|,|D|)=(2,4),(3,3),(4,7)\) remain.

**(2,4).** Suppose \(|T|\le2\). For every legal triple \(a,b_0,c\) in the path \(A-B-C\), varying the fourth element gives at least \(4-|\{a,c\}\cap D|\) sums. Therefore \(a,c\) are distinct elements of \(D\). Each \(a\) and each \(c\) occurs in some legal triple (both other lists have size at least two), and any common element of \(A,C\) could be chosen at both endpoints. Hence \(A,C\) are disjoint, and \(D=A\cup C\). Fix \(b_0\in B\). At least one of \(A\setminus\{b_0\}\), \(C\setminus\{b_0\}\) has two elements and the other is nonempty. Fix the latter choice and vary the former. Writing \(a',c'\) for the unchosen elements of \(A,C\), the two fourth choices give, after subtracting \(\sum D\), the sums \(b_0-a'\) and \(b_0-c'\). The varying side gives two distinct values, neither equal to the fixed-side value. Contradiction.

**(3,3).** Suppose \(|T|\le2\). For each \(a,c\), put \(B'=B\setminus\{a,c\}\), \(D'=D\setminus\{a,c\}\), both nonempty. The conditional sumset \(a+c+B'+D'\) implies that at least three deletions occur across the two lists. Thus \(A,C\) are disjoint, all their elements are in \(B\cup D\), and one opposite side, say \(A\), lies wholly in \(B\cap D\): otherwise choosing one element of membership one from each gives at most two deletions. Since \(|A\cup C|=4\), \(B,D\) cannot coincide. Their intersection is exactly \(A\), and \(B=A\cup\{z\}\), \(D=A\cup\{w\}\), \(C=\{z,w\}\). For \(c=z\) and \(a=a_i\in A=\{a_1,a_2\}\), the two choices of the other endpoint yield the common total \(a_1+a_2+z+w\) and \(a_i+z+2a_j\) (\(j\ne i\)). The latter two totals for \(i=1,2\) are distinct and neither is the common total. Contradiction. This argument also works when the least prime is at least 3, since the assumed total size is below 3 and Kneser's lower bound applies.

**(4,7).** Suppose \(|T|\le7\). The same conditional sumsets force at least three deletions for every \(a,c\), so again \(A,C\) are disjoint, lie in \(B\cup D\), and one side \(A\subset B\cap D\). If some \(c_0\in C\) lies in exactly one of \(B,D\), the conditional sumsets for this \(c_0\) and each \(a\in A\) have exactly seven elements and equal \(T\). Both reduced lists have size at least two, so they and \(T\) are arithmetic progressions with the same positive difference \(h\) by the equality fact. This \(h\) is common to both conditional sumsets.

If \(c_0\in B\setminus D\), the two sets \(B\setminus\{a,c_0\}\) of size 2 share their remaining fourth element, which must be the midpoint between the two \(a\)'s; the \(a\)'s therefore differ by \(2h\). But the two progressions \(D\setminus\{a\}\) have length 6 and overlap in five elements, so their unshared endpoints differ by \(6h\). Contradiction. If \(c_0\in D\setminus B\), the two reduced progressions in \(B\) have length 3, overlap two, and give difference \(3h\) for the \(a\)'s. The two in \(D\) have length 5, overlap four, and give \(5h\), again impossible.

Consequently \(A\cup C\subset B\cap D\), hence \(B=A\cup C\). Subtract \(H=\sum B\) from all sums. For \(X=\{x_1,x_2\}\) equal to either \(A\) or \(C\), choosing \(b_0\) to be the unchosen element on the other binary side shows that \(T-H\) contains
\[
U_X=((D-x_1)\setminus\{x_2-x_1\})\cup((D-x_2)\setminus\{x_1-x_2\}).
\]
In fact their union equals \(T-H\), since \(b_0\in B\) is one of the two unchosen elements. Each \(U_X\) is a restricted sum of \(-X\) and \(D\), with forbidden pairs \(d\) equal to the other member of \(X\); after translating \(-X\) by \(x_1+x_2\), this is exactly ordinary unequal-pair addition. Its size is at least 7 by the asymmetric bound.

If both size-7 sets are identical, equality of minima requires \(\min D\in A\cup C\): otherwise their minima are \(\min D-\max A\) and \(\min D-\max C\), unequal. Similarly equality of maxima requires \(\max D\in A\cup C\). If the two extremes lie on the same side \(X\), the two translates of \(D\) overlap in only one point; deleting two points gives \(|U_X|=11>7\). Otherwise, say \(\min D\in A,\max D\in C\). Put \(A=\{\min D,a_2\}\), and let \(d_2\) be the second-smallest element of \(D\). Then \(\min U_A=d_2-a_2\), since \(d_2\le a_2\), whereas \(\min U_C=\min D-\max D<d_2-a_2\). Contradiction. Thus \(|T|\ge8\). All characteristic-zero opposite cases are proved.

## 3. Adjacent binary lists in characteristic zero

Now \(|A|=|B|=2\), \(c=|C|-1,d=|D|-1\). Since \(M(1)^2=I\), the trace is \(c+d-(c-d)^2\). If zero, reflect to assume \(d>c\), and write \(k=d-c\ge2\). Then \(c=k(k-1)/2,d=k(k+1)/2\).

If \(A=B\), every unequal pair from \(C,D\) extends using one of the two orders of the binary elements on \(A,B\). Both orders cannot fail, since this would force the two outside endpoint values equal. The sum of the binary elements is fixed, so the two-list restricted bound gives \(|T|\ge|C|+|D|-3=c+d-1=E+1\).

If \(A\ne B\), fix \(b_0\in B\setminus A\). Keep \(A,D\) and shrink \(C\setminus\{b_0\}\) to \(c\) elements. The remaining restrictions are precisely the path \(A-D-C'\), with exponents \(1,d,c-1\). The coefficient factor is
\[
(1,0)M(1)M(d)(1,c-1)^t=d(c-d+1)-c+1<0,
\]
since \(k\ge2\) and \(c\ge1\). Its power is \(c+d-2\), so there are at least \(c+d-1\) sums (adding \(b_0\) preserves cardinality). This completes Theorem 1.

## 4. Saturated opposite binary lists in odd-primary groups

Shrink \(B,D\) to total size \(p+3\), preserving both sizes at least 2. A lower bound for these smaller lists suffices. If \(|B|=2, |D|=p+1\) (or the swap), assume \(|T|<p\). For every legal triple \(a,b_0,c\), its endpoints must be distinct elements of \(D\), or varying \(d\) already gives at least \(p\) sums. Therefore \(A,C\) are disjoint subsets of \(D\). Fix \(b_0\) and a choice on one binary side so that both elements on the other side remain available. The conditional sums from this other side and \(D\) minus the fixed endpoint are ordinary unequal-pair sums of sets of sizes 2 and \(p\). The asymmetric restricted lower bound gives at least \(p\) sums, a contradiction.

Otherwise \(|B|,|D|\le p\); \(b+d=p+1\), \(E=p-1\). In terms of \(x=b+d,y=bd\), the trace equals \(y^2-3xy+x^2+5y-x\). Modulo \(p\), \(x=1\), so the trace is \(y(y+2)\). The factorials and \(y\) are nonzero. A146's primary transfer proves saturation except when \(bd=-2\pmod p\), i.e. \(\{b,d\}=\{2,p-1\}\). This leaves \((|B|,|D|)=(3,p)\) up to swap. For \(p=3\) Section 2's (3,3) argument applies.

For \(p\ge5\), assume \(|T|\le p-1\). Each conditional sumset forces three deletions by Kneser; as before \(A,C\) are disjoint, \(A\cup C\subset B\cup D\) and one opposite side \(A\subset B\cap D\). Since \(|B|=3\), choose \(c_0\in C\setminus B\), necessarily in \(D\). For each \(a\in A\), the sets \(B\setminus\{a\}\) of size two and \(D\setminus\{a,c_0\}\) of size \(p-2\) attain equality and generate the same translate of the size-\((p-1)\) set \(T\). If the two-element step is \(h\), the second set must be a consecutive chain in a coset of \(\langle h\rangle\): a set \(Y\) with \(|Y|<p\) and \(|Y\cup(Y+h)|=|Y|+1\) has exactly one such chain and no full orbit. Thus \(T\) is an arithmetic progression of length \(p-1\) with both resulting steps, generating the same cyclic difference group \(H=\langle T-T\rangle\).

If \(|H|>p\), the two steps must agree up to sign. Indeed a cyclic interval of length \(L\) with \(2\le L\le |H|-2\) overlaps a shift by \(jh\) in exactly \(L-1\) points only for \(j=\pm1\), as the deficit is \(\min(j,|H|-j,L,|H|-L)\) for \(0\le j<|H|\). The two reduced progressions in \(B\) share the third element, so the two elements of \(A\) differ by \(2h\) up to sign. The progressions in \(D\setminus\{c_0\}\) have length \(p-2\), overlap in \(p-3\) points, and hence by the same shift fact their unshared elements (the two elements of \(A\)) differ by \((p-2)h\) up to sign. This would make \(|H|\) divide \(p\) or \(p-4\), impossible.

If \(|H|=p\), the two reduced progressions in \(D\) overlap, so \(D\setminus\{c_0\}\) lies in a single \(H\)-coset \(P\), including \(A\). The reduced \(B\) pairs also show \(B\subset P\). For any other \(z\in C\), choose \(a\in A,b_0\in B\setminus\{a,z\}\) and \(d_0\in D\setminus\{c_0,a,z\}\); these choices exist and their sum with \(z\) lies in \(3P+z\). But \(T\subset3P+c_0\) by the equality case. Therefore \(z-c_0\in H\). If \(c_0\notin P\), also \(z\notin P\), contradicting \(z\in B\cup D\) since only \(c_0\) is outside \(P\). Thus every list lies in \(P\) and \(D=P\). Translate to the cyclic prime field. A missing residue \(r\) would force
\[
B\setminus\{a,c\}\subset\{r-2a-c,r-a-2c\}
\]
for all \(a,c\). For \(c=c_0\notin B\), equality holds for both choices of \(a\), since the left side has two points and \(a\ne c_0\). Summing those two points gives \(\sum B-a=2r-3a-3c_0\), so \(2a\) is constant across \(A\), impossible in odd characteristic. This proves Theorem 2.

## Scope and next directions

This proves the characteristic-zero bound for every four-cycle with two binary lists, and the saturated opposite-binary case over odd-primary groups. It does not settle four-cycles with just one or zero binary lists, nonsaturated primary coefficient zeros, or longer general cycles. No additional original problem is counted. An adjacent pair of identical binary lists can be contracted from any even cycle: any legal tuple of the shorter cycle extends by one of the two binary orders, adding their fixed sum and preserving excess. This allows some longer cycles to reduce to the theorem.

A separate attempted proof based only on the length of a componentwise-increasing chain of legal choices fails: six lists of sizes 3,3,3,2,2,3 with the 3-lists \(\{0,1,2\}\) and the 2-lists \(\{0,1\}\) have maximum such chain length 4, below the desired 5, although their actual sumset is \(\{3,4,5,6,7\}\). This is a limitation of the method, not a counterexample to the inequality.

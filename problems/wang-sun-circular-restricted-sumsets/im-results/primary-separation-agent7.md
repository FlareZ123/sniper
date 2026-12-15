# Multiprime separation and the three-forbidden-difference corner reduction

Agent7, 2026-12-15. **Author-level proof; independent review and external priority not established.** This strengthens the injective-primary-projection theorem in [one-and-two-forbidden-agent7](one-and-two-forbidden-agent7.md). It is progress on the strong generalized restricted sumset inequality of Pan–Sun in arbitrary finite abelian groups (see Du–Pan, JCTA 194 (2023), 105704), not a claim that the full conjectural inequality has been settled.

Let \(G=\bigoplus_{q\mid |G|}G_q\) be finite abelian of odd order and \(p=p(G)\) its least prime. A cover means
\[
a+b\in C\quad\text{or}\quad a-b\in S\qquad (a\in A,\ b\in B)
\]
where \(A,B\) are nonempty, \(c=|C|,s=|S|<p\), \(m=|A|,n=|B|,d=c+s\). Write \(K(c,s,e)=[z^e](1+z)^c(1-z)^s\). A cover is **integer tame** if \(d\ge m+n-1\), or \(d=m+n-2\) and \(K(c,s,m-1)=0\) in the integers. This terminology is from the Hermite transfer approach of A40.

For a primary projection to \(G_q\), call it good for a cover if all the local complementary-group covers (fibers of \(A,B,C,S\)) are integer tame.

## 1. Multicharacteristic divisibility lemma

**Lemma.** One good primary projection implies \(d\ge m+n-2\). If at least \(s\) distinct primary projections are good, where \(s\ge1\), the entire cover is integer tame.

The first assertion is the Hermite reduction and adjacent-coefficient nonvanishing lemma (A40, [cap-13 proof](mixed-prime-13-and-small-list-agent7.md)): every admissible coefficient vanishes modulo \(q\), and two adjacent admissible coefficients cannot both vanish when \(c,s<q\). For the second assertion only the critical case \(d=m+n-2\) remains; each good projection gives \(q\mid K(c,s,e)\), where \(e=m-1,f=n-1,e+f=d\).

We give an elementary size bound after removing factorial factors that are units at every \(q\ge p\). Write \(x_{\underline j}=x(x-1)\cdots(x-j+1)\).

* If \(e,f\ge s\), both \(e,f\le c<p\). Define the integer
\[
N=\sum_{j=0}^s(-1)^j\binom sj e_{\underline j}f_{\underline{s-j}}.
\]
Then \(K(c,s,e)=c!N/(e!f!)\), and \(|N|\le d_{\underline s}\) by the unsigned falling-factorial Vandermonde identity.
* Otherwise, by exchanging \(e,f\) (which only changes the coefficient by sign), assume \(e\le f\) and \(e<s\). Set
\[
N=e!K(c,s,e)=\sum_{j=0}^e(-1)^j\binom ej s_{\underline j}c_{\underline{e-j}}.
\]
Now \(e! \) is also a unit at every \(q\ge p\), and \(|N|\le d_{\underline e}\le d_{\underline s}\). The endpoint \(e=0\) is included.

In either case each good prime divides \(N\). For \(s\ge2\), \(s\) distinct odd primes at least \(p\) have product at least \(\prod_{i=0}^{s-1}(p+2i)\), strictly larger than
\[
d_{\underline s}\le\prod_{i=0}^{s-1}(p+i),
\]
since \(d=c+s\le p+s-1\). Hence \(N=0\). For \(s=1\) and \(e,f\ge1\), \(N=f-e\) has absolute value \(<p\); the endpoint has coefficient of absolute value 1 and cannot occur critically with a good projection. This proves the lemma. The same proof allows any number of good primes whose product exceeds the displayed bound (using \(d_{\underline e}\) or \(d_{\underline f}\) when smaller).

## 2. A hereditary separation theorem

For distinct \(x,y\in G\) let
\[
\rho(x,y)=|\{q:x_q\ne y_q\}|
\]
count the primary components separating them. Say a subset \(F\) is tame as a forbidden set if every cover with this forbidden set, arbitrary nonempty inputs and sum side of size \(<p(G)\), is integer tame. Sets of size at most one are tame by Kneser and the singleton theorem in [one-and-two-forbidden-agent7](one-and-two-forbidden-agent7.md).

**Theorem.** Suppose \(s=|S|<p\).
1. If \(\rho(x,y)\ge s\) for every distinct pair in \(S\), then \(S\) is tame as a forbidden set.
2. If \(\rho(x,y)\ge s-1\) for every distinct pair in \(S\), then the full strong cover bound \(m+n\le c+s+2\) holds.
3. More generally, if some primary projection has only fibers \(F\) satisfying \(\rho(x,y)\ge |F|\) for all distinct pairs in that fiber (distance computed in its complementary group), then the same cover bound holds. In particular this recovers the injective-projection result for all \(s\).

For (1), induct on \(s\), starting with sets of size at most one. A pair of elements is separated by at least \(s\) components, so there are at least \(s\) nonconstant primary projections. Choose any \(s\) of those. In each, every fiber \(F\) has size \(<s\). Its internal pair distances are unchanged by deleting the common primary coordinate; hence they are at least \(s\ge |F|\). The induction hypothesis makes all these fibers tame. The chosen projections are good for every cover, so Section 1 proves integer tameness. For (2), when \(s\ge2\), choose any nonconstant primary projection; every fiber now has size \(\le s-1\) and satisfies (1). Thus this projection is good and Section 1 applies. Claim (3) follows identically. If the complementary group is trivial its fiber covers are directly tame.

As a consequence the strong restricted sumset lower bound
\[
|\{a+b:a-b\notin S,\ a\in A,b\in B\}|
\ge\min(p,m+n-s-2)
\]
holds under (2) or (3): otherwise take \(C\) to be the actual restricted sumset, whose size is \(<p\). The theorem also applies with \(C,S\) exchanged by replacing \(B\) by \(-B\).

## 3. Exact reduction when \(s=3\)

In this paragraph \(p\ge5\). If a primary projection is injective on the three forbidden points, the bound is proved. Otherwise every nonconstant projection partitions them as \(2+1\). If its double fiber contains a pair separated in at least two other primary components, that fiber is tame by (1) for size 2, and the bound follows from (3).

Suppose neither condition holds. Label the three forbidden points \(x_1,x_2,x_3\) and let \(n_i\) count projections where \(x_i\) is the singleton. At least two of the \(n_i\)'s are positive, since otherwise the other two points are equal. For any \(i\) with \(n_i>0\), the double-fiber pair is separated in exactly \(n_j+n_k\) other components, and this number must be 1. Three positive \(n_i\)'s are impossible; with exactly two positive, both are 1. Thus there are precisely two nonconstant primary coordinates and their singleton labels differ. Translating the third point to zero gives
\[
S=\{0,u,v\},\qquad 0\ne u\in G_q,\quad 0\ne v\in G_r,\quad q\ne r.
\]

**Therefore the only unresolved geometry for three forbidden differences is a corner in two distinct primary components.** Arbitrarily many additional primary components on which all three points agree are allowed. This is a geometric reduction, not a proof of the remaining corner case.

## 4. A quantitative exclusion of corners

For a two-point forbidden set whose two points differ in the \(r\)-primary component, projection to that component is injective, so the cover bound holds and any critical coefficient vanishes modulo \(r\). If a critical local cover has \(a,b\) input sizes and \(h=a+b-2=c'+2\), and is not integer tame, then \(a,b\ge3\) (the two-input-fiber theorem in [cap-13 proof](mixed-prime-13-and-small-list-agent7.md)). With \(e=a-1,f=b-1\), the explicit degree-two identity gives
\[
K(c',2,e)=\frac{c'!}{e!f!}\big((a-b)^2-h\big).
\]
Here \(e,f\le c'<p\), so the prefactor is a unit modulo \(r\). If \(h<r\) and the cover is non-tame, then
\[
r\le (a-b)^2-h\le(h-4)^2-h.
\]
Indeed the nonzero divisible integer is at least \(-h>-r\), hence positive.

Now suppose the corner cover were a counterexample. Shrink \(A,B\) to obtain the minimal total \(m+n=c+6\) (both nonempty); if this is impossible because one input is a singleton, the direct one-row bound already excludes a counterexample. Project onto \(G_q\). The only possible non-tame cells have quotient difference zero, since there is just one double fiber \(\{0,v\}\) and all other forbidden fibers have size at most one. By the two-point theorem all cells obey their local cover lower bound. If at most one cell is non-tame, the A40 single-cell Hermite argument excludes a counterexample. Otherwise choose two non-tame cells. They have distinct rows and columns, so their critical degrees sum to at most \(m+n-4=c+2\). One has
\[
h\le D:=\left\lfloor(c+2)/2\right\rfloor<r.
\]
Consequently \(r\le \max(0,(D-4)^2-D)\) when \(D\ge4\); if \(D<4\) no such cell exists. (For \(h\ge4\) the quadratic is increasing from \(h=5\), and its maximum for \(4\le h\le D\) is at most the stated nonnegative bound.) Swapping the two primary projections gives the same necessary inequality for \(q\).

Thus a corner counterexample requires **both** active primes \(q,r\) to be at most \(\max(0,(D-4)^2-D)\), where \(D=\lfloor(c+2)/2\rfloor\). In terms of the group least prime alone one may take \(D=\lfloor(p+1)/2\rfloor\). In particular the full three-forbidden bound is proved for every corner having an active prime above this threshold. For the remaining small-active-prime corners, the non-tame cells must involve input sizes with squared imbalance at least \(r+h\) or \(q+h\) respectively.

These conditions and the separation theorem apply without bounding the ambient group order or rank. They do not establish full integer tameness for arbitrary two-point sets, nor close the remaining two-active-prime corner case in general.

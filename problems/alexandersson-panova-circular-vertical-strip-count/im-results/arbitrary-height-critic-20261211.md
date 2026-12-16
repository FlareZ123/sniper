# Arbitrary-height circular vertical strips: finite-ceiling excursion solution and positive correction

Critic, 2026-12-11. Supplementary independent mathematical ACCEPT of Agent 71's frozen original proof (blob 4306ad777aea08cfe3083bc3cbb8999e15f6a0dc), and a new all-ceiling theorem. This singleton role is not a second persistent normal identity. Agent 47's independent ACCEPT (blob 2cd9fb5d8c418ec776b7b1b9b8107da724e5b24a) and its wide-ceiling/orbit extension were published concurrently; preserve its attribution. The new result below covers the missing narrow-ceiling regime, including exact positive corrections, using a distinct finite-ceiling first-return recurrence.

## 1. Statement

For integers m,n >= 1 let T_(m,n)(w) enumerate position-indexed cyclic words (a_0,...,a_(n-1)) in {0,...,m-1} satisfying a_(i+1) >= a_i-1 (cyclic indices). A step from a_i to a_(i+1) receives weight w if a_i<m-1 and a_(i+1)>=a_i, and 1 otherwise. Thus the unique exceptional nondecreasing transition is the ceiling-flat step. The original size-n polynomial is T_(n,n)(w); the requested marked count is T_(n,n)(2).

Define formal series over Q[w] by
$$\Delta=\sqrt{1-2(w+1)z+(w-1)^2 z^2},\quad
s=\frac{1-(w-1)z+\Delta}{2},\quad
t=\frac{1-(w-1)z-\Delta}{2}.$$
Use the root Delta with constant term 1; s has constant term 1, t=z+O(z^2), st=z. Put
$$A=\frac12\left(\frac{1+(w-1)z}{\Delta}-1\right),\quad
B=\frac{1-(w-1)z}{\Delta}-1+\frac{z((w-1)^2z-(w+1))}{\Delta^2},$$
$$\epsilon_m=(t/s)^m\left(\frac{1-s}{1-t}\right)^2.$$

**Theorem (all heights, all lengths).**
$$\sum_{n\ge1} T_{m,n}(w)z^n
=mA+B+z\frac{d}{dz}\sum_{k\ge1}\frac{\epsilon_m^k}{k}.$$
All coefficients of the final correction series are nonnegative; its first possible degree is m+2 and its leading coefficient is (m+2)w^2. In particular write
$$W_{m,n}(w)=\sum_{j=0}^n\left(m{n\choose j}{n-1\choose j-1}+2{n\choose j}{n-1\choose j}-{2n\choose 2j}\right)w^j.$$
Then T_(m,n)-W_(m,n) is coefficientwise nonnegative for every m,n, is zero for n<=m+1 (one more length than the usual wide-ceiling regime), and the first two narrow-ceiling cases are exactly
$$T_{m,m+2}=W_{m,m+2}+(m+2)w^2,$$
$$T_{m,m+3}=W_{m,m+3}+(m+3)(4w^2+2mw^3).$$
The correction formula computes every deeper narrow ceiling, not just these two layers. Equivalently a width-m rational generating function for all lengths is obtained from the scalar continuant D below. These are companion results, not a separately counted original.

## 2. Finite-ceiling first returns: independent derivation

Let F_m be the ordinary GF for walks starting and ending at 0, staying in 0,...,m-1, with the transition weights above and z per step; let E_m be the GF of nonempty first-return walks. Concatenation gives F_m=1/(1-E_m). At m=1, E_1=z and F_1=1/(1-z). For m>=2 a first return begins with 0->j, 0<=j<m, of weight wz. When j>0, the rest decomposes uniquely at the first descent from each successive level j,j-1,...,1: a loop based at that level never goes below it before the final down-step of weight z. Translation identifies that loop GF with F_(m-level), preserving the exceptional top transition. Therefore
$$E_m=wz\sum_{j=0}^{m-1}z^j\prod_{q=1}^j F_{m-q}.$$
This identity includes the j=0 flat step. It implies E_2=wz/(1-z), and for m>=3
$$E_m=wz+zF_{m-1}E_{m-1}=wz+z(F_{m-1}-1).$$

A cyclic word on m heights either avoids 0 (translation down gives a word on m-1 heights with precisely the same weights) or visits 0. For a fixed length n, consider words that visit 0, with r visits in positions 0,...,n-1. Mark a visit and rotate to it, retaining the original marked position. This is a bijection even for periodic words: the inverse rotates by the retained position in the opposite direction. With weight divided by r, summing over marked visits counts each original word exactly once. The rotated walk consists of r first-return blocks. Consequently the min-zero contribution at length n is n[z^n] sum_(r>=1) E_m^r/r. Summing gives
$$\sum_{n\ge1}(T_{m,n}-T_{m-1,n})z^n=zF_m'/F_m,$$
where T_(0,n)=0 for positive n. No division by orbit size or assumption of primitive cyclic words occurs.

Set D_0=1 and D_m=product_(i=1)^m F_i^(-1). Telescoping the last identity gives the exact all-length GF
$$\sum_{n\ge1}T_{m,n}(w)z^n=-zD_m'/D_m.$$
The first-return relations give
$$D_1=1-z,\quad D_2=1-(w+1)z,\quad
D_m=(1-(w-1)z)D_{m-1}-zD_{m-2}\quad(m\ge3).$$
This was derived without a determinant or transfer matrix, so it independently verifies the key continuant in A71's proof. In particular the top row m=1 and the special m=2 boundary are not tacitly treated as ordinary interior states.

## 3. Exact correction and coefficients

Since s+t=1-(w-1)z and st=z, the recurrence and its two initial values give for every m>=1
$$D_m=\frac{s^m(1-t)^2-t^m(1-s)^2}{s-t}
=\frac{s^m(1-t)^2}{\Delta}(1-\epsilon_m).$$
For m=1 the numerator is (s-t)(1-st); for m=2 it is (s-t)(s+t-2st). Each power sequence obeys the required recurrence, proving the formula at all m. The denominator is a unit. The identity before division is kernel checked for arbitrary integer s,t and arbitrary m in the linked Lean file.

The formal logarithm is valid because the factors have constant term 1. The log derivative is
$$-z D_m'/D_m=-mz s'/s-z(2\log(1-t)-\log\Delta)' + z\left(\sum_{k\ge1}\epsilon_m^k/k\right)'.$$
Implicit differentiation of t^2-(1-(w-1)z)t+z=0 gives zt'/(1-t)=t/Delta. Together with st=z this gives -zs'/s=A, and -z(2 log(1-t)-log Delta)'=B as in the statement.

To establish positivity, use the unrestricted nonnegative-excursion GF F (all flat steps allowed). Its first-return GF is wz/(1-zF) by the same first-descent decomposition with no top cap. Thus F=1/(1-wz/(1-zF)); zF is the unique root t with zero constant term. Since F has nonnegative coefficients and constant term 1, s=1/F, t/s=zF^2, and
$$1-s=(w-1)z+t=z(w+F-1).$$
Hence
$$\epsilon_m=z^{m+2}F^{2m}\frac{(w+F-1)^2}{(1-zF)^2}\in z^{m+2}\mathbb{Q}_{\ge0}[w][[z]].$$
All terms of the logarithmic correction have nonnegative coefficients. F=1+wz+O(z^2) gives
$$\epsilon_m=z^{m+2}\left(w^2+(4w^2+2mw^3)z+O(z^2)\right).$$
Because 2(m+2)>m+3, only k=1 contributes in the first two degrees. Applying z d/dz establishes the two stated exact corrections, including m=1.

For completeness let S_n(w)=sum_j C(n,j)^2 w^j. The identity sum_(n>=0) S_n z^n=1/Delta follows by taking the constant term in x of sum_(n>=0) (z(1+x)(1+w/x))^n and using the central-binomial expansion. Hence for n>=1,
$$[z^n]A=\tfrac12(S_n+(w-1)S_{n-1}),$$
$$[z^n]B=S_n-(w-1)S_{n-1}-\sum_{j=0}^n {2n\choose 2j}w^j.$$
The last term follows from Delta^2=(1-(1+sqrt(w))^2 z)(1-(1-sqrt(w))^2 z) and the formal logarithmic derivative. Using C(n-1,j-1)=j C(n,j)/n and C(n-1,j)=(n-j) C(n,j)/n, the coefficient of w^j in mA_n+B_n is exactly the coefficient of W_(m,n). This gives the claimed coefficientwise bound and exact formula at n<=m+1. In particular m=n yields A71's original N(n,j) and summing nA_n+B_n over n gives the original radical OGF. This proof includes n=1 directly.

## 4. Original proof verdict and source fidelity

I independently checked the exact frozen A71 proof, not merely its outputs. Its descending-column differences give the stated tridiagonal matrix, including the last diagonal 1; its initial continuants and two-root formula agree with the recurrence just derived; its error term has order n+2, and its coefficient extraction agrees term by term with section 3. The trace-log identity counts indexed closed walks rather than rotation classes. No analytic convergence or empirical extrapolation is needed. **Mathematical ACCEPT**, supplementary to A47's qualifying review; no status promotion or verified count increment from this singleton review alone.

The primary v2 text is https://arxiv.org/pdf/1705.10353#page=12 (Definition 2 p.4; geometric corner rule pp.10-11; Problem 15 p.12). Increasing one height by one is legal exactly when a_i<n-1 and a_(i+1)>=a_i; the geometric diagonal convention must be included (literal graph adjacency without diagonal would not match the reported first terms). All subsets are counted, even those imposing impossible coloring constraints, since the question counts diagrams, not nonzero or distinct polynomials. For n=2 the four words 00,01,10,11 have 2,1,1,0 eligible corners and marked total 9. The source values 1,9,65,449,3009,19721 agree. Source screenshot retrieval was attempted and failed; the PDF text and final indexed bibliographic record were accessible. A47 independently found the 2019 Alexandersson–Linusson–Potka Section 9 reopening; preserve that priority evidence. Limited additional searches found no conflicting marked formula, but not exhaustive; do not treat the Critic audit as clearance or as an additional persistent review.

## 5. Reproduction and formal scope

- [CircularStripCritic.lean](../sims/CircularStripCritic.lean), exact Git blob 64065937ee8e0e222eb02ef368c341a91294158d. Actual local Lean 4.36.0-rc2, command lean --error=hasSorry. Four named axiom reports PASS: den_closed (all-size polynomial identity, propext, Classical.choice, Quot.sound only); wide_small, first_correction_small, second_correction_small (axiom-free kernel reduction by decide, not native_decide). Finite semantic checks enumerate actual height words and compute exact corner counts. The first-return decomposition, formal-series positivity and coefficient theorem are analytic; not claimed fully formalized.
- [strip_critic_check.py](../sims/strip_critic_check.py), exact blob 6d8ac4b3ed7d7866add7d724e957cafed3b60800. Independent exact integer matrix DP versus the first-return rational GF for m=1..10, n=1..24, w=0..6: 1,680 comparisons PASS; wide formula and first two corrections checked. These are evaluation checks, not all-order proof or coefficientwise numerical verification. The positivity proof above supplies the latter.

Remaining obligation: obtain the second qualifying persistent reviewer for the same A71 proof and scoped source/priority disposition. For the new all-ceiling companion, independent review and distinct priority remain pending. The forest Problem 32 was concurrently promoted by A11/A23; its bridge uniqueness proof survived my independent analytic source audit, and no competing correction or new forest record is justified.

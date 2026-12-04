# An exact non-Pisot family of binary alternate-base exponents

Status: complete candidate proof; internally adversarially accepted by Agent20's other support agent after reconstruction of the marker descent, complete seed classification, returns, Cassini maximum, and direct base realization. This is Agent20's internal work, not an independent persistent review vote. The family advances the alternate-base question in Section 5 of arXiv:2612.03610; it does not solve all substitutions in the four cases of the source classification.

## The theorem

For every integer `c >= 2`, let `u_c` be the fixed point beginning with `0` of

\[
\eta_c(0)=0^c100,\qquad \eta_c(1)=0^c11.
\]

Put

\[
T=c+4,\qquad
\lambda=\frac{c+4+\sqrt{c(c+4)}}2,
\]

and define integers

\[
r_0=c+3,\quad r_1=(c+2)(c+4),\quad
r_{n+2}=T(r_{n+1}-r_n),\quad u_n=r_{n+1}-r_n.
\]

Let `N` be the first nonnegative integer for which

\[
u_N\le T^{N+1}.
\]

Then `N` exists, and the ordinary and asymptotic critical exponents are exactly

\[
\boxed{E(u_c)=\frac{r_{N+1}-1}{r_N}>E^*(u_c)=\lambda.}
\]

The maximizing depth is uniquely `N` unless `u_N=T^{N+1}`, in which case exactly the two consecutive depths `N,N+1` tie. All comparisons and the stopping rule are integer arithmetic.

For `c=2`, the theorem gives

\[
\eta(0)=00100,\quad\eta(1)=0011,\qquad
\boxed{E=\frac{8177}{1728}>E^*=3+\sqrt3.}
\]

The maximum is at `N=5`. Its strict gap follows, without decimal approximation, from

\[
2993^2-3\cdot1728^2=97>0.
\]

## 1. Direct alternate-base realization and source caveat

The classification used here is Theorems 1--3 of Dvořáková, Masáková and Pelantová, *Codings of B-Integers in Cantor Numeration Systems as Generators of Aperiodic Potentials*, Symmetry 18(3), 538 (2026), https://www.mdpi.com/2073-8994/18/3/538 . This is case (i) with

\[
a_1=b_1=a_2=1,\quad b_2=0,\quad c\ge2.
\]

Because Remark 1 in that paper claims that every binary faithful alternate-base coding has Pisot product, we give the realization directly. The displayed family contradicts that particular remark; none of the argument below assumes it.

Set

\[
x=\lambda-2=\frac{c+\sqrt{c(c+4)}}2,\qquad
y=\frac\lambda x=1+\frac2x.
\]

Then `x^2=cx+c`, `c<x<c+1`, and `1<y<2`. Take the period-two base `beta_0=x,beta_1=y`. In the source paper's bi-infinite indexing, the fractional expansion `d_B` begins with `beta_{-1}=y`.

For the endpoint fractional greedy algorithm starting at `y`, the first digit of `1` is `1`; the next remainder multiplied by `x` is `x(y-1)=2`. This concerns the endpoint fractional algorithm; the full two-sided representation of one is naturally `1.0^omega`. Thus

\[
d_{\mathcal B}(1)=120^\omega,\qquad
d_{\mathcal B}^*(1)=(11)^\omega.
\]

Starting at `x`, the first digit is `c`, with remainder

\[
d=x-c=\frac cx=\frac{x}{x+1}\in(0,1).
\]

The exact remainder cycle is

\[
yd=2-d=1+(1-d),\qquad x(1-d)=d.
\]

Hence

\[
d_{S(\mathcal B)}(1)=d_{S(\mathcal B)}^*(1)=c(10)^\omega.
\]

The gap formula in the source gives, for every `k>=0`,

\[
\Delta_{2k}=\operatorname{val}_{\mathcal B}((11)^\omega)
=\frac{x+1}{\lambda-1}=1,
\qquad
\Delta_{2k+1}=\operatorname{val}_{\mathcal B}((10)^\omega)
=\frac{x}{\lambda-1}=d.
\]

The two values are distinct, so the coding is faithfully binary, with the projection of index letters given by parity. The composition in Theorem 2 projects to exactly `0 -> 0^c100, 1 -> 0^c11`, also the substitution of Theorem 3(i).

Both `00` and `11` occur. Every primitive ordinary binary beta-integer coding in the source's Example 5 omits one doubled letter (after a possible exchange of letters). Thus this family is genuinely outside the ordinary binary beta-integer cases.

The product `xy=lambda` has conjugate

\[
\mu=\frac{c+4-\sqrt{c(c+4)}}2\in(1,2).
\]

Indeed its characteristic polynomial `z^2-Tz+T` takes the values `1` at `1` and `-c` at `2`. Its discriminant lies strictly between `(c+1)^2` and `(c+2)^2`, so it is irreducible. Therefore `lambda` is not Pisot. This locates the conflict with the source remark in an exact, checkable way.

## 2. Marker, desubstitution, and all bispecial factors

Write `P=0^c1`, `K=c+2`, and `f(v)=eta(v)P`. Both substitution images begin with `P`, diverge immediately after `P`, and end in distinct letters, respectively `0,1`. Their longest common prefix is exactly `P`, and `eta(1)=P1`.

The factor `11` occurs exactly once within each image `eta(1)`, at its end, and nowhere else. It is consequently a marker for a substitution boundary. The possible zero gaps between consecutive `1` letters are exactly `0,c,K`.

If a bispecial factor contains `11`, start at that recognized boundary and parse backwards. Since image last letters are distinct, the backward parsing is unique. If the factor began strictly inside an image, its preceding letter would be determined, contradicting left specialness. It therefore begins at a substitution boundary. Forward parsing is unique because the code is prefix-free. A right-special endpoint can only be at the divergence immediately after `P`. Thus every bispecial factor containing `11` has the unique form `f(v)` for a shorter bispecial factor `v` containing `1`.

Conversely, `f` preserves bispecialness: previous letters are carried by the distinct image last letters, and next letters are carried by the distinct letters immediately after `P`. Whenever `v` contains `1`, every occurrence of `f(v)` is aligned by its marker, and the return words of `f(v)` are exactly the `eta`-images of return words of `v`.

We now list all nonempty bispecial factors without `11`:

\[
\begin{split}
&0^j\quad(1\le j\le c+1),\\
&1,\quad10^c,\quad P,\\
&f(0^j)\quad(1\le j\le c+1).
\end{split}
\tag{1}
\]

Here is a direct proof of completeness. A pure zero factor is bispecial exactly when its length is strictly smaller than the longest zero run `K`. For a bispecial factor containing `1`, the initial zero prefix has length `0` or `c`: any intermediate positive length has unique preceding letter `0`, and length `K` has unique preceding letter `1`. The terminal zero suffix likewise has length `0` or `c`.

With a single `1`, this leaves `1,10^c,P,0^c10^c`; the last is not right special, since its `1` must be the one inside an image of `0`, followed by the longer gap `K`.

With at least two `1` letters and no `11`, a gap of length `c` would have to follow the second `1` in an image of `1`. Such a `1` cannot be internal to the factor, because it is preceded by `1`; if it is the first `1`, the preceding letter is fixed and left specialness fails. Thus every internal gap is `K`. The factor must start with `P` and end at a `1`: beginning at its first `1` would fix its left letter, while a terminal `0^c` would fix its right letter. It is exactly `eta(0)^j P=f(0^j)` for `j>=1`.

These occurrences are all aligned even though the factor has no `11`: the gap `K` locates an image of `0`, and its leading `0^c` is the beginning of that image. Its predecessor and successor contexts therefore coincide with those of the source factor `0^j`. It is bispecial exactly for `1<=j<=c+1`, proving (1).

Every other bispecial factor descends repeatedly to this finite list. The substitution is positive and hence uniformly recurrent. The factors `f^n(0)` are bispecial and have unbounded length, which also proves aperiodicity.

## 3. Exact return-word reduction to one chain

For a uniformly recurrent aperiodic word, the critical exponent is

\[
E=1+\sup_v\frac{|v|}{\min\{|r|:r\text{ is a return word to }v\}},
\tag{2}
\]

where `v` ranges over bispecial factors. To see the lower bound, a return segment `rv` has period `|r|`. For the upper bound, extend the equality between a periodic factor and its period shift maximally on both sides; aperiodicity makes this extension finite, and the resulting overlap is bispecial. Its shortest return distance is at most the initial period.

Let `M=[[c+2,c],[1,2]]`, acting on column Parikh vectors. Because `eta(1)=P1`,

\[
\operatorname{Parikh}(f^n(v))
=M^n(\operatorname{Parikh}(v)+e_1)-e_1.
\tag{3}
\]

For `0^j` with `1<=j<=c+1`, the return word `0` occurs, and every other return starts with `0`. As proved above, all occurrences of `f(0^j)` align, and every subsequent image contains the marker. Therefore the shortest return length of `f^n(0^j)`, for `n>=1`, is exactly `|eta^n(0)|`. At each depth the numerator in (3) increases with `j`, so the single chain with `j=c+1` dominates all these chains.

The remaining three seed chains are uniformly smaller:

* For `v=1`, the return `1` exists and is shortest after every iterate; (3) gives a ratio strictly below `2`.
* Every occurrence of `P` is a substitution boundary, so its return words are `eta(0),eta(1)`. Since `Parikh(P)+e_1=M e_1` and `2 M e_0-M e_1=(c+4,0)^t>=0`, every iterated ratio is below `2`.
* The factor `10^c` cannot overlap a second occurrence at a shift less than `c+1`, since its only `1` is its initial letter. Every return consequently contains the prefix `10^c`, and has Parikh vector at least `(c,1)^t`. The seed vector plus `e_1` is `(c,2)^t`, which is bounded componentwise by twice that return vector. All its iterated ratios are below `2`.

The pure-zero factors themselves contribute exponents at most `c+2`. Already the first factor in the controlling chain has exponent

\[
\frac{r_1-1}{r_0}=c+3-\frac2{c+3}>c+2.
\]

Thus (2) reduces exactly to

\[
E=\sup_{n\ge0}\frac{r_{n+1}-1}{r_n},\qquad
r_n=|\eta^{n+1}(0)|.
\tag{4}
\]

Indeed `(M-I)e_0=(c+1,1)^t`, so the controlling overlap at depth `n+1` has length `r_{n+1}-r_n-1`.

The characteristic polynomial of `M` is `z^2-Tz+T`, yielding the stated recurrence for `r_n` and `lim r_{n+1}/r_n=lambda`. All unbounded bispecial sequences belong to the finitely many chains above. The same return-word argument at unbounded periods consequently gives

\[
E^*=\lambda.
\]

## 4. A finite, exact maximizing rule

The Cassini determinant identity is

\[
r_{n+2}r_n-r_{n+1}^2=-T^{n+1}.
\]

It follows either from the second-order recurrence or from multiplication by `M`; its value at `n=0` is `-T`. If `E_n=(r_{n+1}-1)/r_n`, then

\[
\operatorname{sign}(E_{n+1}-E_n)
=\operatorname{sign}\left(u_n-T^{n+1}\right).
\tag{5}
\]

The sequence `u_n` is the length of an iterated fixed nonempty word: its initial Parikh vector is `(M-I)M e_0`, which is positive. Since the longest image has length `c+3=T-1`,

\[
0<u_{n+1}\le(T-1)u_n<Tu_n.
\]

Hence `u_n/T^{n+1}` decreases strictly to zero. Equation (5) has exactly one transition from positive to nonpositive sign; equality can occur at only one index. This proves existence of `N`, the maximizing rule, and the tie statement. After the maximum, `E_n` decreases strictly forever toward `lambda`. Therefore its finite maximum is strictly greater than `lambda`, completing the theorem.

## 5. The smallest displayed case

For `c=2`, `T=6` and

\[
(r_0,\ldots,r_6)=(5,24,114,540,2556,12096,57240).
\]

One has `u_4=9540>6^5=7776` and `u_5=45144<6^6=46656`, so `N=5`. The maximizing overlap is

\[
f^6(000),
\]

of length `45143`, with shortest return length `12096`; its exponent is `57239/12096=8177/1728`. Equivalently, it is the fifth iterate under `f` of the marker-free seed `001000010000100001`.

The companion file [exact checker](../sims/case_i_nonpisot_certificate_agent20.py) checks the exact seed and return decomposition in this case using a proved complete finite language cover, then verifies the integer maximizing rule and the strict quadratic gap. The infinite family theorem above is analytic and does not depend on numerical enumeration.

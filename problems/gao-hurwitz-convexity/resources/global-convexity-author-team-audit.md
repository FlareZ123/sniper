# Audit of the global third-derivative bound and sharp convexity threshold

**Status: the proposed argument passes this author-team audit.** All signs,
constants, endpoint reductions, and the generalized Stieltjes coefficient
calculation below have been reconstructed. This is a helper audit within
persistent identity Agent 80, not an independent persistent-identity review
and not an additional original-problem count.

The source is Liwen Gao, *Inequalities for ζ(s) − ψ(1 − s) Related to a
Conjecture of Henry*, **Axioms** 15(8) (2026), 577, Section 4, Conjecture 2:
<https://doi.org/10.3390/axioms15080577>;
<https://www.mdpi.com/2075-1680/15/8/577>.
Its function is exactly

\[
 F_q(s)=\zeta(s,q)-\psi(1-s),\qquad q>0,\quad 0<s<1.
\]

## 1. Audited conclusion

For every q>0 and 0<s<1,

\[
 \boxed{F_q'''(s)>\frac1{500}.}
\]

Let

\[
 G(q)=F_q''(0)=\partial_s^2\zeta(0,q)+2\zeta(3),
\]

using the analytic extension to s=0. There is a unique q_* in (2,3) such that
G(q_*)=0. The complete convexity classification is

\[
 \boxed{F_q\text{ is convex on }(0,1)
             \quad\Longleftrightarrow\quad 0<q\le q_*.}
\]

In every affirmative case it is strictly convex, including q=q_*. The prior
convexity-band manuscript supplies G(q)>0 for 0<q<=2 and G(3)<-1/180.
The rest of the proof is reconstructed below.

## 2. Reduction of the third derivative to q in [1,2]

From the Hurwitz shift identity,

\[
 F_{q+1}'''(s)=F_q'''(s)+q^{-s}\log^3q.
\]

The added quantity is negative for 0<q<1 and nonnegative for q>=1. Thus
shifting a parameter below 1 up by one decreases the third derivative, and
shifting a parameter above 2 down by one also decreases it. Every q>0 is
therefore bounded below by the third derivative at some parameter in [1,2].
The sign here is the opposite of the sign produced by differentiating
q^{-s} three times, because that term is subtracted in the shift identity.

## 3. Euler–B4 bound at q=1

Let B_4({t}) be the periodic fourth Bernoulli polynomial and
A(s)=s(s+1)(s+2)(s+3). Euler summation gives

\[
 \zeta(s)=\frac1{s-1}+\frac12+\frac{s}{12}
 -\frac{s(s+1)(s+2)}{720}
 -\frac{A(s)}{24}\int_1^\infty B_4(\{t\})t^{-s-4}\,dt.
\]

The integral and its first three s-derivatives converge locally uniformly
for Re s>-3. In particular all differentiations below are justified both on
0<s<1 and near s=0. Also

\[
 \psi'''(1-s)=\frac6{(1-s)^4}+6\zeta(4,2-s).
\]

Because F'''=ζ'''+ψ'''(1-s), the fourth-order poles cancel. With L=log t,

\[
 F_1'''(s)=6\zeta(4,2-s)-\frac1{120}
 -\frac1{24}\int_1^\infty B_4(\{t\})
 \bigl(A'''-3A''L+3A'L^2-AL^3\bigr)t^{-s-4}\,dt.
\]

The sign of the constant term is negative: the third derivative of
-s(s+1)(s+2)/720 is -1/120.

On [0,1], A and its first three derivatives are nonnegative. Since
|B_4|<=1/30 and

\[
 \int_1^\infty (\log t)^k t^{-s-4}\,dt
 =\frac{k!}{(s+3)^{k+1}},
\]

the absolute remainder is at most

\[
 \frac1{720}\left[
 \frac{A'''}{s+3}+\frac{3A''}{(s+3)^2}
 +\frac{6A'}{(s+3)^3}+\frac{6A}{(s+3)^4}\right].
\]

Each bracketed term increases on [0,1]. Their derivatives, in the same
order, are exactly

\[
 \frac{36}{(s+3)^2},\quad
 \frac{12(9s+16)}{(s+3)^3},\quad
 \frac{12(9s^2+32s+24)}{(s+3)^4},\quad
 \frac{12(3s^2+7s+3)}{(s+3)^4}.
\]

Their values at s=1 sum to

\[
 15+\frac{105}{8}+\frac{75}{16}+\frac9{16}
 =\frac{267}{8}.
\]

Thus the remainder is at most 89/1920. Combining this with 1/120 gives

\[
 \frac1{120}+\frac{89}{1920}=\frac7{128}.
\]

Finally ζ(4,2-s)>ζ(4,2)=ζ(4)-1 for 0<s<1, so

\[
 \boxed{F_1'''(s)>6\zeta(4)-6-\frac7{128}.}
\]

## 4. Interpolation discrepancy for the third derivative

Fix 0<s<1, put delta=q-1 in [0,1], and define

\[
 \phi(t)=t^{-s}\log^3t\qquad(t\ge1).
\]

The locally uniformly convergent difference of the Hurwitz series gives

\[
 \partial_s^3\zeta(s,q)-\zeta'''(s)
 =-\sum_{n=1}^\infty\bigl(\phi(n+\delta)-\phi(n)\bigr).
\]

The minus sign is present, but disappears after taking an absolute value.
For s in a compact subinterval of (0,1), termwise third differentiation is
justified by an O(n^{-1-s_0} log^3 n) bound on the differentiated differences.

Let k_delta be the triangular interpolation kernel on [0,1], extended
periodically:

\[
 k_\delta(u)=
 \begin{cases}(1-\delta)u,&u\le\delta,\\
 \delta(1-u),&u\ge\delta.
 \end{cases}
\]

The linear interpolation formula, followed by telescoping, gives

\[
 \sum_{n\ge1}[\phi(n+\delta)-\phi(n)]
 =-\int_1^\infty k_\delta(t)\phi''(t)\,dt.
\]

Here φ(1)=φ(infinity)=0. Moreover φ'(1)=φ'(infinity)=0, so
integral φ''=0. Subtracting the midpoint delta(1-delta)/2 of the kernel's
range therefore gives

\[
 \left|\partial_s^3\zeta(s,q)-\zeta'''(s)\right|
 \le\frac18\int_1^\infty|\phi''(t)|\,dt.
\]

To evaluate the total variation, write L=log t. Then

\[
 \phi'(t)=e^{-(s+1)L}(3L^2-sL^3),
\]

\[
 \phi''(t)=t^{-s-2}L
 \bigl(s(s+1)L^2-(6s+3)L+6\bigr).
\]

The quadratic has two positive roots: its discriminant is
12s^2+12s+9, its sum and product of roots are positive, and its value at
L=3/s is -3. Therefore φ' rises from zero to one positive maximum M,
falls through zero to one negative minimum -N, and then rises back to zero.
Its total variation is exactly 2(M+N).

On the positive part,

\[
 \phi'(t)<3L^2e^{-L}\le\frac{12}{e^2}.
\]

On the negative part, sL>3 and 0<s<1, so

\[
 |\phi'(t)|=(sL^3-3L^2)e^{-L}e^{-sL}
 <L^3e^{-L}e^{-3}\le\frac{27}{e^6}.
\]

Consequently

\[
 \boxed{\left|\partial_s^3\zeta(s,q)-\zeta'''(s)\right|
 <\frac3{e^2}+\frac{27}{4e^6},\qquad 1\le q\le2.}
\]

All endpoints needed for the centered-kernel step vanish. In particular,
there is no unaccounted boundary term from the differentiated logarithm.

## 5. Rational certification of the positive margin

Sections 2–4 imply

\[
 F_q'''(s)>C:=6\zeta(4)-6-\frac7{128}
                    -\frac3{e^2}-\frac{27}{4e^6}.
\]

Use the elementary strict bounds

\[
 \zeta(4)>\sum_{n=1}^6n^{-4}
             =\frac{14011361}{12960000},
 \qquad
 e>1+1+\frac12+\frac16+\frac1{24}
   =\frac{65}{24}>\frac{27}{10}.
\]

Exact rational arithmetic yields

\[
 C>
 6\frac{14011361}{12960000}-6-\frac7{128}
 -\frac3{(27/10)^2}-\frac{27}{4(27/10)^6}
 =\frac{891968269}{286978140000}.
\]

The difference from 1/500 is

\[
 \frac{891968269}{286978140000}-\frac1{500}
 =\frac{318011989}{286978140000}>0.
\]

The numerical value 0.00310814011478... is only an illustration of this
rational lower bound; no numerical estimate is required in the proof.

## 6. The parameter derivative of G(q)

Use the conventional generalized Stieltjes expansion

\[
 \zeta(1+h,q)=\frac1h+\gamma_0(q)-\gamma_1(q)h
                         +\frac{\gamma_2(q)}2h^2+\cdots.
\]

The identity ∂q ζ(s,q)=-s ζ(s+1,q) then gives

\[
 -s\zeta(1+s,q)=-1-\gamma_0(q)s+\gamma_1(q)s^2+O(s^3).
\]

Taking two s-derivatives at zero shows

\[
 \boxed{G'(q)=2\gamma_1(q).}
\]

Thus the sign is positive in this identity, with negativity supplied by
γ1(q) itself.

## 7. A strictly negative upper bound for γ1(q), q>=2

For an arbitrary positive q, Euler summation with the periodic function
B_{2,q}(t)=B_2({t-q}) gives, near h=0,

\[
 \begin{split}
 \zeta(1+h,q)
 ={}&\frac{q^{-h}}h+\frac{q^{-1-h}}2
       +\frac{1+h}{12}q^{-2-h}\\
 &-\frac{(1+h)(2+h)}2
       \int_q^\infty B_{2,q}(t)t^{-3-h}\,dt.
 \end{split}
\]

The fractional shift in B_{2,q} must be included when q is not an integer;
it does not affect the bound |B_{2,q}|<=1/6. Extracting the coefficient of h,
with L=log q, yields

\[
 \gamma_1(q)=-\frac{L^2}{2}+\frac{L}{2q}
             +\frac{L-1}{12q^2}
   +\frac12\int_q^\infty B_{2,q}(t)(3-2\log t)t^{-3}\,dt.
\]

For q>=2 the logarithm is positive, and

\[
 \int_q^\infty(3+2\log t)t^{-3}\,dt=\frac{L+2}{q^2}.
\]

It follows that

\[
 \gamma_1(q)\le B(q):=-\frac{L^2}{2}+\frac{L}{2q}
                         +\frac{2L+1}{12q^2}.
\]

The derivative is

\[
 B'(q)=-\frac{6q^2L+3qL-3q+2L}{6q^3}<0\qquad(q\ge2),
\]

because L>2/3 makes the numerator exceed 4q^2-q>0. At q=2, the expression
as a function of L is

\[
 -\frac{L^2}{2}+\frac7{24}L+\frac1{48}.
\]

It decreases for L>=2/3. Since log 2>2/3,

\[
 B(2)<-\frac12\left(\frac23\right)^2
       +\frac7{24}\frac23+\frac1{48}
       =-\frac1{144}.
\]

Therefore

\[
 \boxed{\gamma_1(q)<-\frac1{144},\qquad
        G'(q)<-\frac1{72},\qquad q\ge2.}
\]

## 8. Endpoint classification and strictness

The existing convexity-band proof gives F_q''(s)>19/864 for 0<q<=2 and
0<s<1. Continuity at s=0 gives G(q)>=19/864>0 in that entire parameter
band. The same companion's Euler–B4 endpoint argument proves G(3)<-1/180.

Since G is continuous and strictly decreasing on [2,infinity), it has one
and only one zero q_* in (2,3). Hence G(q)>=0 exactly when 0<q<=q_*.

For every q>0,

\[
 F_q''(s)=G(q)+\int_0^sF_q'''(u)\,du
          >G(q)+\frac{s}{500}.
\]

Thus G(q)>=0 implies strict convexity throughout the open interval,
including at q=q_*. If G(q)<0, continuity supplies a nonempty interval
0<s<epsilon on which F_q''(s)<0, so convexity fails. This establishes both
directions of the classification, without requiring the endpoint s=0 to
belong to the original domain.

## 9. Audit observations

No defect was found. The manuscript should make the following details
explicit to keep the proof fully reviewable:

- The third derivative of the Hurwitz-series difference has a minus sign;
  the discrepancy estimate is absolute, so the bound is unchanged.
- The kernel-centering step uses both φ'(1)=0 and φ'(infinity)=0.
- Euler summation at arbitrary q uses B_2({t-q}), not B_2({t}) unless q is
  integral.
- The positive-band bound passes to s=0 as a non-strict inequality, which
  remains strictly positive and is sufficient.
- The threshold q_* is included in the convex range because F''' is
  strictly positive, even though F''(0)=0 there.

All of these details are supplied above. The proof uses elementary exact
bounds; there is no numerical root-finding dependency and no new original
problem count attached to this audit or to its threshold refinement.

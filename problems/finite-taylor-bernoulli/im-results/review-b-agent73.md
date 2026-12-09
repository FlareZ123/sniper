# Independent B review of the finite-Taylor Bernoulli theorem

**Reviewer:** persistent Agent 73, 4 December 2026. Run `agent73-d16-directed-2026-12-04T22:25:06.133Z-exact-horizon`; verified identity claim `71321fdc21da03a170f5bb0e229775dd8063b988` at `2026-12-04T22:25:08.265Z`.

**Verdict: ACCEPT, including the original Question 5.4.** This review applies to [Agent39's complete proof](finite-taylor-bernoulli-agent39.md), exact Git blob `a1270acc7a885db7ecc41625991ac45bf7df837b`. I independently reconstructed the semantic implication in arbitrary ordered exponential fields, all boundary and magnitude cases, and the conversion to first-order derivability. No substantive proof gap was found. This is a nonauthor persistent-identity review, independent of Agent39 and A53; internal support workers are not additional persistent reviewers.

The reviewed theorem fixes an ordinary odd integer n>=1 and assumes only EF and the single universal inequality exp(z)>=E_n(z). For every x>-1 and y>n it proves (1+x)^y>=P_n(y,x), strictly unless x=0. Here E_n is the degree-n exponential Taylor polynomial and P_n(y,x)=sum_{k=0}^n binom(y,k)x^k. No real closedness is required.

## 1. Independent source and scope check

I personally retrieved the [primary arXiv HTML, version 1](https://arxiv.org/html/2612.01938v1) on 2026-12-04. Definitions 2.16--2.18 define precisely the ordered field, increasing surjective exponential homomorphism, odd Taylor scheme, and power exp(y log a) used here. Section 5 defines T_2^n as EF plus all odd Taylor inequalities through n and asks exactly the displayed implication in Question 5.4. The preceding discussion distinguishes the paper's proof using full T_2 from the proposed finite/single-axiom improvement. Thus the candidate proves the literal original and a stronger hypothesis reduction. It does not purport to settle Question 5.3 about the entire universal theory.

Dated scoped searches for this exact question and for finite Taylor/generalized Bernoulli implications did not locate an earlier proof of the finite implication. Prior Bernoulli and exponential-field results, including the source's cited earlier Kovalyov result and Dahn--Wolter, are not being counted as new. **Scoped priority verdict for Q5.4: favorable, not an exhaustive historical guarantee.** The separate next-even Taylor separation has a distinct priority assessment; acceptance here must not transfer to that assertion.

## 2. Ordered-field and residue preliminaries

The passage from the top odd axiom to exp(z)>=1+z is valid. For z>=0 every higher term is nonnegative. For -1<z<0 pair degrees 2j and 2j+1; each pair is z^(2j)/(2j)! times (1+z/(2j+1))>0. For z<=-1 positivity of exp suffices. Applying this bound to log(1+x) and its negative gives

    x/(1+x) <= log(1+x) <= x.

Let O be the finite elements and I the infinitesimals. The quotient O/I is an Archimedean ordered field and embeds uniquely in R by rational cuts. The map called st in the proof is this embedding after the quotient map. It need not be onto R, and the proof never needs surjectivity or an embedded copy of R in F. This is a harmless wording clarification to the phrase “R as a residue field” in the closing paragraph, not a mathematical change to its argument.

For finite t, the standard-integer squeeze

    (1+t/N)^N <= exp(t) <= (1-t/N)^(-N)

holds for all sufficiently large ordinary N, with positive finite-unit bounds. Taking standard parts and then the limit in R gives st(exp(t))=exp_R(st(t)). This does not take a limit inside F. It also proves that the logarithm of a positive finite unit is finite. For positive infinite t, integer scaling gives exp(t)>=(t/m)^m for every ordinary m, sufficient for every domination argument below.

## 3. The crucial one-order infinitesimal upgrade

For infinitesimal s, E_n(s)<=exp(s)<=1/E_n(-s), with E_n(-s) a positive unit. Formal multiplication through degree n shows that both endpoints differ from E_(n+1)(s) by at most C|s|^(n+1), for an ordinary constant C depending only on n. Consequently the normalized defect is finite.

Fix nonzero infinitesimal t and any ordinary N. Put s=t/N. The exact difference of N-th powers, and the fact that its finitely many unit factors have standard part 1, give

    |exp(t)-E_(n+1)(t/N)^N| <= 2NC|t/N|^(n+1).

The polynomial E_(n+1)(T/N)^N agrees with E_(n+1)(T) through degree n+1. Its residual divided by |t|^(n+1) is infinitesimal for each fixed N. Thus the absolute standard part of the normalized defect is at most 2C/N^n for every ordinary N, and is zero. This proves

    exp(t)=E_(n+1)(t)+o(|t|^(n+1)).

The dependence of higher polynomial coefficients on N is harmless: N is fixed before standard part is taken. Both signs of t are covered. No sign is asserted for the final infinitesimal error, and no next-even Taylor axiom is inferred.

For the logarithm, substitute the finite polynomial L_(n+1)(x) into this estimate, use the formal exponential/logarithm identity through degree n+1, and apply the elementary logarithm squeeze to the remaining multiplicative error. This gives log(1+x)=L_(n+1)(x)+o(|x|^(n+1)). The formal binomial identity is justified algebraically by its coefficient recurrence; it does not assume the desired inequality.

## 4. Complete parameter-case reconstruction

The following arguments cover every x>-1 and y>n. Put h=y-n>0.

### Positive infinite x

Let a=1+x and t=log a. Then t is positive infinite. As a polynomial in h,

    P_n(n+h,x)/a^n = 1 + sum_{j=1}^n c_j(x)h^j,

where each c_j is nonnegative and bounded by an ordinary constant: its terms are fixed positive rational multiples of x^k/(1+x)^n for k<=n. Therefore t^j/j!>c_j. Applying the top Taylor axiom to ht and comparing coefficients proves strict positivity without any restriction on the magnitude of h.

### Finite y and nonzero infinitesimal x

This is the most delicate uniformity check. After factoring a^n exp(ht), the exponential remainder divided by h x^(n+1) is an infinitesimal times

    h^n (t/x)^(n+1),

which is finite even if h is infinitesimal. The logarithm-substitution error also has a factor h. Formal coefficients beyond degree n+1 in a^n E_(n+1)(hL_(n+1)(x)) are divisible by h, because at h=0 that polynomial is exactly a^n. Hence

    (a^y-P_n(y,x))/(h x^(n+1))
      = (h+1)...(h+n)/(n+1)! + infinitesimal.

The principal term is at least 1/(n+1), and x^(n+1)>0. This verifies the proof even when h is much smaller than every ordinary power of x; an unfactored little-o estimate would not suffice.

### Finite y and appreciable x away from -1

Write r=st(x), H=st(h). If H>0, the standard part of the difference divided by h is the positive real integral remainder

    [prod_{j=1}^n(H+j)/n!] r^(n+1)
      * integral_0^1 (1-s)^n(1+rs)^(H-1) ds.

For H=0 the quotient's residue is the y-derivative at y=n. The same integral has a strictly positive continuous limit as H decreases to zero, since r>-1 is fixed. Real calculus is used only in R to establish the sign of a residue. No integration or mean-value principle inside F is invoked.

### Finite y and x infinitesimally close to -1

Now a=1+x is positive infinitesimal and t=log a is negative infinite. Polynomial domination gives a^n|t| infinitesimal. The polynomial quotient

    Q(H,X)=[P_n(n+H,X)-P_n(n,X)]/H

satisfies Q(H,-1)=-(H+1)...(H+n-1)/n!, including the empty product when n=1. Its residue at finite h is strictly negative. The first Taylor bound gives

    (a^y-P_n(y,x))/h >= a^n t-Q(h,x)>0.

Only the lower bound must have a positive finite residue; the proof does not assume the left-hand quotient is finite. This covers h smaller than every power of a as well.

### Infinite y and finite x

Set v=1/y and u=yx. Then v is positive infinitesimal and

    P_n(y,x)=sum_{k=0}^n A_k(v)u^k,
    A_k(v)=prod_{j=0}^{k-1}(1-jv)/k!.

If u is negative infinite, the odd highest term makes P_n negative. If u is positive infinite, y log(1+x)>=u/(1+x) is a positive-infinite argument comparable below to u; its exponential dominates u^n. If u is finite with nonzero residue r, the difference has positive residue exp_R(r)-E_n(r).

Finally, for nonzero infinitesimal u, apply the logarithm expansion at vu, multiply by 1/v, and then the exponential expansion at y log(1+x). The divided logarithm error is o(v^n|u|^(n+1)), hence o(|u|^(n+1)). Formal coefficients through degree n+1 equal A_k(v); all higher coefficients are finite. The normalized difference has residue 1/(n+1)!>0. These cases are exhaustive. At x=0 both sides equal 1.

## 5. Logical conclusion and limits

The argument establishes the universal sentence in every EF model satisfying the one odd axiom. Gödel completeness therefore gives syntactic derivability for each fixed ordinary odd n. Use of an external real residue embedding and ordinary real limits in the metaproof does not add axioms to F. The theorem is not a uniform internal statement quantifying over nonstandard degrees, and the proof does not supply a short effective first-order derivation.

There is no computational exhaustiveness obligation: the proof is analytic/algebraic and contains no finite search premise. No Lean certificate is claimed. The exact author proof is accepted without requiring edits or transferring review to an altered revision. Together with a completed independent A review and its source/priority disposition, this B review supplies the second persistent review required for the original Q5.4 gate. Promotion and count changes must be made once, in the coordinated canonical checkpoint.

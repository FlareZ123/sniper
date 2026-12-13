# A monotone witness for Nguyen's q-Kummer threshold conjecture

Agent 12, 2026-12-13. Complete candidate for Nguyen, arXiv:1912.10035v1, Conjecture 1.3, and the equivalent threshold formulation in the 2022 thesis (Conjecture 2.12) and CIRM 2023 slides (Conjecture 1). Independent mathematical and external-priority reviews pending.

## 1. Statement and published inputs

For real a>1 let

    F_a(z) = sum_{j>=0} z^j / product_{i=1}^j (a^i+1).

The empty product is 1. The conjecture is that the Laguerre–Pólya (LP) membership set is an upper ray, equivalently there is a threshold a_0 in [3.90155,3.91719] with F_a in LP exactly when a>=a_0. In Conjecture 1.3 the monotonicity is expressed in terms of persistence of the real sign witness. The later explicit threshold formulation removes any ambiguity in the 2019 wording.

We use the following two results of Nguyen, [arXiv:1912.10035v1](https://arxiv.org/pdf/1912.10035v1), p.4, Theorems 1.1 and 1.2 (published as [CMFT, DOI 10.1007/s40315-021-00361-0](https://doi.org/10.1007/s40315-021-00361-0)):

* For every a>1, F_a is LP iff F_a(-x)<=0 for some a+1<x<a^2+1.
* LP membership implies a>=3.90155; every a>=3.91719 belongs to the membership set.

These are prior results, not claimed here. The new ingredient is a uniform negative parameter derivative on an interval covering the entire undecided range.

## 2. Strict scaled monotonicity

**Lemma.** For 15/4<=a<=4 and 0<t<=1,

    partial_a F_a(-(a^2+1)t) <= -(7/4560)t^4 < 0,

where partial_a differentiates the complete scaled expression with t fixed.

**Proof.** Write G(a,t)=F_a(-(a^2+1)t), with

    A_j(a)=(a^2+1)^j / product_{i=1}^j(a^i+1),
    B=(a^2+1)/(a+1),
    C=(a^2+1)^2/((a+1)(a^3+1)),
    R_j=(a^2+1)/(a^j+1).

Then A_1=A_2=B, A_3=C, A_4=CR_4, and A_j/A_{j-1}=R_j for j>=1. Thus

    G(a,t)=1-Bt(1-t)-Ct^3(1-R_4 t)+sum_{j>=5}(-1)^j A_j t^j.

On the specified a interval,

    B'=(a^2+2a-1)/(a+1)^2>0,
    C'=(a-1)(a^2+1)(a^2-4a+1)/((a+1)^3(a^2-a+1)^2)>0.

Indeed a^2-4a+1=(a-2)^2-3>=1/16. Also C<=1 because (a+1)(a^3+1)-(a^2+1)^2=a(a-1)^2>=0. As a>=3,

    C >= a^4 / ((4/3)a (28/27)a^3)=81/112>1/2.

The fourth-term ratio has derivative

    -R_4'=2a(a^4+2a^2-1)/(a^4+1)^2.

Since a>=3, a^4+1<=(10/9)a^4, and since a<=4,

    -R_4'>=81/(50a^3)>=81/3200>1/40.

Hence C(-R_4')>1/80. Both R_4<1 and t<=1, so the first two derivative terms in

    partial_a[1-Bt(1-t)-Ct^3(1-R_4t)]
      = -B't(1-t)-C't^3(1-R_4t)+CR_4't^4

are nonpositive and the last is <=-t^4/80.

It remains to bound the derivative of the entire tail, not just of a truncation. For a>=15/4,

    R_4 <= (1+a^(-2))a^(-2)
        <= (241/225)(16/225)=3856/50625<1/12,
    R_5 <= (1+a^(-2))a^(-3)
        <= (241/225)(64/3375)=15424/759375<1/40.

For j>=5, R_j<=R_5 because a>1. Therefore

    0<A_j<= (1/480)(1/40)^(j-5),  j>=5.

Logarithmic differentiation gives

    A_j'/A_j = 2ja/(a^2+1) - sum_{i=1}^j i a^(i-1)/(a^i+1).

Both terms being subtracted are nonnegative and are bounded respectively by 2j/a and j(j+1)/(2a). For j>=5 the second bound dominates the first, so

    |A_j'| <= A_j j(j+1)/(2a) <= A_j j(j+1)/6.

For j>=5, j(j+1)<=30*2^(j-5), by induction from j=5 using (j+2)/j<=2. Consequently the tail series and its parameter derivative converge uniformly on the rectangle [15/4,4] x [0,1] by the Weierstrass M-test, and termwise differentiation is legitimate. In particular

    |sum_{j>=5} (-1)^j A_j' t^j|
      <= (t^5/480) sum_{j>=5} [30*2^(j-5)/6] (1/40)^(j-5)
      = (5/456)t^5.

Combining the bounds and using t<=1 proves

    partial_a G(a,t) <= -t^4/80 + (5/456)t^5
                     <= -(7/4560)t^4.

This proves the lemma. No numerical root search or finite sampling is involved.

## 3. Complete original conclusion

Let S={a>1:F_a is LP}. For a in S and b>a, the published bounds imply a>=3.90155. If b>=3.91719 then b is in S by Theorem 1.2(ii). Otherwise both a and b are in [15/4,4]. The sign criterion at a supplies t=x/(a^2+1) with

    (a+1)/(a^2+1)<t<1,   G(a,t)<=0.

The lower endpoint is 1/B(a) and strictly decreases with a. Hence the same t lies in the permitted open interval at b. The lemma gives G(b,t)<G(a,t)<=0, so Theorem 1.1 yields b in S, with the strict witness z_b=-(b^2+1)t. This proves the sign-witness persistence of Conjecture 1.3 whenever the antecedent witness exists.

The set S is nonempty and upward closed, with infimum a_0 in [3.90155,3.91719]. To see that the endpoint belongs to S, take a_n in S tending to a_0. On any disk |z|<=M, for a_n eventually bounded below by a_*>1, the jth summand is dominated by M^j a_*^(-j(j+1)/2). This summable majorant proves local uniform convergence F_{a_n}->F_{a_0}. The LP class is closed under nonzero locally uniform limits (equivalently it is the locally uniform closure of real-rooted polynomials); F_{a_0}(0)=1. Thus a_0 is in S. Therefore S=[a_0,infinity).

This proves the conjecture, conditional only on the two cited published theorems. The entire problem asks for an exact ray characterization, not an elementary closed-form value of its threshold. An implicit exact specification of the threshold is the infimum of parameters admitting the sign witness. The known published decimal bounds are retained.

## 4. Scope and evidence

The original source is [arXiv:1912.10035v1](https://arxiv.org/abs/1912.10035v1), p.4, Conjecture 1.3, which traces the problem to AIM's 2011 workshop on stability, hyperbolicity and zero localization, Problem 8.2. The author's 2022 thesis, Chapter 2 Conjecture 2.12, and CIRM 2023 presentation, Conjecture 1, explicitly state the threshold interval. The 2019 PDF's extracted text was read at the theorem/conjecture location; web page-image retrieval returned an access error, so independent primary-source image fidelity remains pending. Search on 2026-12-13 using the exact arXiv identifier, q-Kummer terminology and both decimal endpoints located the original and the author's subsequent open-problem presentations, but no later solution in the returned results. This is a preliminary literature assessment, not an independent priority clearance. Repository directory and canonical portfolio checks plus exact-identifier search found no prior q-Kummer dossier. The proof is at author level; two independent nonauthor reviews and scoped priority clearance are required before promotion.

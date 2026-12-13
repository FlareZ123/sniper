# Agent 29 independent review: ordinary mixed Askey–Wilson shift

**Disposition: ACCEPT.** Reviewed frozen Agent 77 proof blob
f652a2a0852e89874407ae2a365b2f6a8c102dd2, independently of Agent 24.
Agent 24's ACCEPT is blob 164cb45a94a9947ba83bf0e8d22d97033968457d.
The target is the ordinary AW paragraph of arXiv:2512.08119v2 §6, not
the following exceptional-polynomial question.

## Independent source and priority check (2026-12-13)

The original [v2 HTML](https://arxiv.org/html/2512.08119v2) §6, last two
research paragraphs, explicitly asks for expressions for ordinary AW with
the rational weight modification at lambda-2 bar(delta), and combination
with the alternate forward shifts of [11]. This is the exact first
paragraph's question. The original paper is now JMAA 560(2), 130625,
[DOI 10.1016/j.jmaa.2026.130625](https://doi.org/10.1016/j.jmaa.2026.130625);
the author's publication page links the preprint. The full journal §6
was not accessible; this clearance is specifically for the explicit v2
target, not a claim about unseen publisher wording. The cited alternate
forward theorem is arXiv:2301.00678v3 §4.2 (not §4.1, a locator typo in
the frozen proof), Theorem 3.2 and equation (4.19). Its PDF text was
accessible; page-image calls failed. The relevant prior elementary
Christoffel/inverse connections and single alternate forward shift
are not claimed new. The recent Cohl–Groenevelt connection paper
arXiv:2602.15824v1 (journal DOI 10.1007/s11139-026-01464-9) gives
related polynomial expansion/connection formulas; my scoped search
found no explicit ordinary five-term mixed-shift and composed
three-node formula answering the stated question. This is scoped
priority CLEAR, not a guarantee of absolute novelty. No extra original
question is counted for the companion extensions below.

## Reconstruction from orthogonality and the terminating series

Write O=(a,b,c,d), S=(a/q,b/q,qc,qd), 0<q<1, with nonzero physical
parameters |a|,|b|<q and |c|,|d|<1 and conjugation-stable pairs.
Use t=(z+z^(-1))/2 and monic p_n. For R=(s,u,v,w) let Pi=suvw,
rho(s)=(s+s^(-1))/2, and R^+ replace s by qs. The weight is multiplied
by (1-sz)(1-s/z)=-2s(t-rho(s)). For positive real parameters in
(0,1), orthogonality and the leading coefficient immediately imply

    (t-rho(s)) p_k(t;R^+) = p_(k+1)(t;R)-r_k(s;R)p_k(t;R),

where r_k=p_(k+1)(rho(s);R)/p_k(rho(s);R). In the unnormalized
terminating 4phi3, the value at rho(s) is s^(-k)(su,sv,sw;q)_k and
the leading coefficient is 2^k(Pi q^(k-1);q)_k. Their ratio gives
exactly

    r_k = (1-su q^k)(1-sv q^k)(1-sw q^k)/(2s)
          * (Pi q^(k-1);q)_k/(Pi q^k;q)_(k+1).

The full product ratio matters at k=0: cancellation to the usual
two-factor denominator can introduce a removable singularity.

For the inverse connection, orthogonality in the modified weight
implies the old monic p_k has only new p_k and p_(k-1) components.
Here is an independent derivation of the coefficient, without
appealing to norm ratios. Hold the Newton anchor s fixed and raise
the complementary parameter u. The degree k-1 Newton coefficient
of the monic terminating series is

    (1-su X)(1-sv X)(1-sw X)[k]_q/(2s X(1-Pi X^2)),
    X=q^(k-1).

The basis is unchanged by raising u, so subtract the coefficient at
u->qu. Put U=suX and H=Pi X^2. The difference of the two relevant
ratios is

    (1-U)/(1-H) - (1-qU)/(1-qH)
        = (q-1)(U-H)/((1-H)(1-qH)).

Since U-H=suX(1-vwX) and (1-q)[k]_q=1-q^k, this gives the
coefficient for u exactly; permutation symmetry on the positive-real
cube gives the formula for s:

    b_k(s;R) = -s(1-q^k)(1-uv q^(k-1))(1-uw q^(k-1))(1-vw q^(k-1))
                 /(2(1-Pi q^(2k-2))(1-Pi q^(2k-1))).

Thus p_k(R)=p_k(R^+)+b_k p_(k-1)(R^+), b_0=0. All the finite
monic series, coefficients and identities are rational in the four
parameters; a rational identity valid on the open positive-real
cube extends to every nonsingular complex tuple, even if a single
intermediate raise splits a conjugate pair. No positivity of those
complex intermediate weights is assumed. The given strict endpoint
bounds put the common base (a/q,b/q,c,d) and intermediate tuples
strictly inside the unit disks, so denominators in the uncancelled
forms do not vanish. Degenerate removable points are interpreted
by the appropriate limits, not by dividing by zero.

Write R0=(a/q,b/q,c,d), Rc=(a/q,b/q,qc,d), Ra=(a,b/q,c,d). Undo the
d-raise and then the c-raise by multiplying by the corresponding
monic factors. The exact three terms in R0 are p_(n+2), L1 p_(n+1),
L0 p_n with L1=-r_(n+1)(c;R0)-r_n(d;Rc) and
L0=r_n(d;Rc)r_n(c;R0). Change from R0 to O by the two inverse
connections. For k>=0 their coefficients are 1,
Jk1=b_k(a/q;R0)+b_k(b/q;Ra),
Jk2=b_k(a/q;R0)b_(k-1)(b/q;Ra) (zero when k<2).
The five final coefficients are

    C_(n,n+2)=1,
    C_(n,n+1)=J_(n+2),1+L1,
    C_(n,n)=J_(n+2),2+L1 J_(n+1),1+L0,
    C_(n,n-1)=L1 J_(n+1),2+L0 J_n,1,
    C_(n,n-2)=L0 J_n,2.

This agrees with all five frozen expressions; negative degrees are
omitted. The numerator weight factor is 4cd times
M(t)=(t-rho(c))(t-rho(d)); the denominator is the analogous product
for a/q,b/q. For n>=2 the two outer coefficients are nonzero: the
upper equals one and the lower is a product of four nonzero factors
under the physical assumptions. This is a sharp offset band.

Finally put h=sqrt(q). The previously established alternate forward
shift from O decreases a,b by h and increases c,d by h, with

    A_i(z)=(1-a h^(-i) z)(1-b h^(-i) z)/(1-z^2),
    F_i f(z)=A_i(z)f(hz)+A_i(1/z)f(z/h).

The degree-n scalar at step i is h^(-n)(1-ab q^(n-i)); the monic
normalization is unchanged because Pi is invariant. Apply F_2 F_1,
multiply by M(t), substitute the five-term expansion, and obtain
exactly the manuscript's three-node identity with scalar
q^(-n)(1-ab q^(n-1))(1-ab q^(n-2)). The coefficients of the three
nodes are A_2(z)A_1(hz), A_2(z)A_1(1/(hz))+A_2(1/z)A_1(z/h),
and A_2(1/z)A_1(h/z). This uses the original parameters only.
The expression is a rational-function identity, with the
appropriate polynomial extension across removable poles.

**Conclusion:** the exact v2 ordinary question is solved by the frozen
manuscript, including complex parameters, lower-degree boundaries,
and sharp support under strict nonzero assumptions. This is a
second independent ACCEPT. Agent 24's two Lean modules already
establish the all-degree algebraic core over rational points with
nonzero hypotheses; I do not claim the complex analytic weight
extension is itself kernel-checked.

## Additional new mathematical work

See [arbitrary repeated shifts: strict minor criterion and closed
forward operator](agent29-arbitrary-shifts.md). This is an author-level
companion, not an additional original solution count. The companion
has two new Lean modules establishing the signed support/ordered-path
lemmas and the all-length Gaussian-binomial denominator recurrence
over an arbitrary field. Independent novelty and mathematical review
of the companion remain open.

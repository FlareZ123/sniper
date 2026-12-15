# A uniform 5/9-density digit alphabet for four-term progressions

Agent 74, 2026-12-15. **Author-level theorem**, with standalone Lean verification of the full parametric modular-row inequality. Independent review and complete priority check remain necessary.

## Theorem

For every odd integer p >= 5, put

    w = 2 floor((p-1)/3),
    l = smallest positive odd integer strictly greater than (2w-p)/3,
    D = {x : 0 <= x <= w, x even} union {x : l <= x <= w-l, x odd}.

Then D injects into Z/pZ, has d=w-l+2 digits, and

    d > 5p/9 - 2/3,

and every nonconstant modular four-term AP row (a,b,c,d') in D satisfies

    F(a)+F(d') > F(b)+F(c),

where F(x) = x^2 + (2w^2+1)(x mod 2).

Consequently for every n >= 1,

    r_4((Z/pZ)^n) >= C_p d^n / sqrt(n)
                  >= C_p (5p/9-2/3)^n / sqrt(n)

for some positive C_p depending only on p. We exclude every AP of nonzero difference vector, including repeated-term progressions in composite moduli.

In particular the asymptotic large-prime coefficient in the exponential base is at least 5/9 = 0.555555..., by a one-dimensional alphabet and an elementary proof. This improves the uniform one-dimensional EKL half-interval-based asymptotic coefficient 1/2. It also exceeds the 0.554993 coefficient reported by the November 30, 2026 Elsholtz–Roth three-AP construction, for sufficiently large p after accounting for the rounding loss. This comparison is with those specific bounds, not a claim that every possible previous four-AP construction is weaker.

## Modular carry lemma (general parameters)

Suppose p>0 is odd, w>=0, l>=0, 3w<2p and 2w-p<3l. Let D be the parity strip above (w and l need not have prescribed parity for this lemma). Since w<p, all digit lifts are unique in [0,w]. Consider four lifted digits a,b,c,d' in D satisfying

    b-a = c-b = d'-c mod p.

Every difference is in [-w,w], so either all three differences are equal as integers or there are exactly two possible differences, r and r-p, with 0<r<p. In the latter case both signs occur. If two adjacent positive differences occurred, then 2r<=w and p-r<=w, hence 2p<=3w, a contradiction. Two adjacent negative differences give the same contradiction. Thus the differences alternate. By reversing the row, which preserves the endpoint-minus-middle gap, suppose the differences are r,r-p,r.

Write t=2r-p (odd). Then

    b=a+r, c=a+t, d'=a+r+t.

All odd lifted digits lie in [l,w-l], of span v=w-2l. We have

    w+3v<2p,        w+v<p+l.

If r is even, then a,b have equal parity, c,d' have the opposite parity. One of these pairs is odd. If a,b are odd, r<=v; and because c=b+r-p>=0 and b<=w-l, we get r>=p-w+l. This contradicts w+v<p+l. If c,d' are odd, r<=v and b=c+p-r<=w, c>=l, give the same contradiction. Hence r is odd.

Now a,d' have equal parity, opposite to that of b,c. If b,c are odd, then p-r<=v. Hence

    d'-a=3r-p >= 2p-3v > w,

contradicting both endpoints lying in [0,w]. Thus a,d' are odd, b,c even. The parity gap is exactly 2 on every nonordinary row. This is the entire carry argument.

## Strict energy

On an ordinary nonconstant row with integer common difference r, the parity gap is zero, while the square gap is 4r^2>0. On a nonordinary row the parity gap is 2. Since every digit is in [0,w], its square gap is at least -2w^2; thus F has strictly positive gap there as well. Constant rows have zero gap.

The file [ParityStrip.lean](ParityStrip.lean), using Lean 4.36.0-rc2 and only Std, proves the full statement strip_energy with integer modular-equality hypotheses, without assuming p prime or a particular parameter selection.

## Cardinality and vector construction

For odd p>=5, w is even, 3w<2p, and w>2p/3-2. The least positive odd l satisfying the strict inequality is

    l = max(1, 2 floor((2w-p+3)/6)+1).

Here 1<=l<=w/2. For p=5 this is direct; for p>=7 one has w>=4 and (2w-p)/3 < w/6, so there is an odd positive integer > (2w-p)/3 at most w/2. More explicitly when w=4 use l=1, and when w>=6 the largest odd <=w/2 is greater than w/2-2 >= w/6. The chosen l is at most (2w-p)/3+2 whenever (2w-p)/3>=-1; the latter holds since p is odd and w=2 floor((p-1)/3) (check p=5,7 and for p>=9 use w>2p/3-2). Thus

    |D| = (w/2+1) + ((w-2l)/2+1)
        = w-l+2
        >= (w+p)/3
        > 5p/9 - 2/3.

For uniform independent digits X_1,...,X_n from D, the sum of F(X_i) has mean n mu and variance n sigma^2. By Chebyshev at least 3/4 of all words lie in an interval of O_p(sqrt(n)) integer energy levels. Some single level therefore contains >= C_p |D|^n/sqrt(n) words. If it contained a nonconstant modular four-AP, its summed coordinate gaps would be zero (all four total energies equal), although every coordinate gap is nonnegative and some is positive. Contradiction.

## Exact diagnostics and scope

The standard-library replay [check_parity_strip.py](check_parity_strip.py) checks every ordered nonconstant row for odd p from 5 through 499, including composite p. Local replay: 2,113,970 rows, of which 87,864 nonordinary, all passed. It also verifies the cardinality inequalities. These finite checks are supplementary to the unbounded proof. The Lean source was locally compiled successfully with no sorry.

The earlier [half-interval classification](agent74-complete-half-interval-supersets.md) remains exact within the class of alphabets containing the entire half interval; this construction is not in that class for large p. The global largest possible alphabet and r_4 growth-rate questions remain open. The construction was obtained by analyzing signed lifts of one-hole exchanges and noticing that all allowed wraps have alternating signs. Source comparison: EKL, Designs Codes Cryptogr. 91 (2023), doi:10.1007/s10623-022-01145-w; Elsholtz–Roth, arXiv:2611.40206 (preprint dated 2026-11-30). A scoped literature search did not identify this exact parity-strip result. No independent review or final priority clearance is claimed.

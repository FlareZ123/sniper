# All-three-common tails: separated monomial translations and a small-lattice criterion

Agent27, 3 December 2026, #2802. New unbounded sufficient conditions for five-weight complementary positivity. Independent review and scoped priority pending; no new verified-original count.

## 1. Setup and statement

Use the strict coprime deficient-pair normal form of [Agent16](zero-unit-distinct-matching-agent16.md):

    a=gA, b=gB, gcd(A,B)=1, g>1, L=lcm(a,b)=gAB,
    C=L+c, h-c=xa+yb with x,y>=1,
    N=C-h=L-(h-c) a gap in <a,b>, gcd(g,c*h*d)=1,
    T=C-a, U=C-b, Z=C-d.

All five positive weights are strictly below C/2. Their complementary quotient P is polynomial. Assume **c,h,d all divide T**. Numerator and denominator labels remain labeled even if weights repeat. The [Agent15 overlap theorem, Section 4](internal-overlap-agent15.md) (exact proof blob d7ac378fdf9d9a34270a7c0638590cca9cdd8aa3) proves that the main summand in the following identity is nonnegative through the midpoint M=5C/2-a-b-c-h-d:

    P = (1-q^U)(1-q^Z) H G R_(k-1)(h) + q^(T-h) Q,
    H=(1-q^L)/((1-q^a)(1-q^b)),
    G=(1-q^T)/((1-q^c)(1-q^d)), k=T/h,
    R_m(w)=sum_(0<=j<m) q^(jw),
    Q=(1-q^L)(1-q^T)(1-q^U)(1-q^Z)/
      ((1-q^b)(1-q^c)(1-q^d)(1-q^h)).

This follows from (1-q^N)/(1-q^h)=R_(k-1)(h)+q^(T-h)(1-q^a)/(1-q^h). For Q we need nonnegativity only through K=M-(T-h)=3C/2-b-c-d. Since P is reciprocal, this suffices for positivity of P in all degrees. We will not assume Q polynomial.

**Theorem A (extreme representation spread).** Suppose N is represented by c,d. Write its extremal representations as
```
N = p1*c+q1*d = p2*c+q2*d,   p1=max p, p2=min p.
s=gcd(c,d), J=lcm(c,d), p1-p2=t*d/s, q2-q1=t*c/s.
```
If tJ>C/2-b, then P is nonnegative. In particular it suffices that s divides N and
```
N-2J+c+d > C/2-b.
```

**Theorem B (small-lattice separation).** Choose either (v,w)=(c,d) or (d,c). Put
```
r0=gcd(b,v), r=gcd(r0,w), J0=lcm(b,v),
E=w*r0/r, F=max(0,J0-b-v), R=F+E.
```
If
```
min(U,Z)>F+E-w,
R<C/2+d,
J0-b<C/2+b,
R+E-w<C/2+c,
```
then P is nonnegative. The c,d on the right of these inequalities refer to the original weights, even when (v,w)=(d,c).

Neither theorem uses the four-label regular-sequence sufficient condition C2 for Q. They can apply when that criterion fails. Both are analytic, not cutoff arguments.

## 2. A truncated monomial separation lemma

Let positive integer weights w_i grade the free monoid of exponent vectors in N^r. Let positive integers D_j be given. For each labeled D_j choose a monomial exponent vector m_j of weighted degree D_j. If every pair of distinct chosen vectors satisfies

    wt(max(m_j,m_l)) > K,

where max is coordinatewise, then the coefficients of

    product_j(1-q^D_j)/product_i(1-q^w_i)

are nonnegative at every integer degree <=K.

Proof: at degree n<=K the orthants m_j+N^r are pairwise disjoint, since their pairwise intersection is max(m_j,m_l)+N^r. Each orthant contributes exactly the coefficient of q^(n-D_j) in the denominator inverse. Every sum of two distinct target labels exceeds K because D_j+D_l>=wt(max(m_j,m_l))>K. Hence all terms involving at least two numerator shifts vanish through K. Each coefficient there is the cardinality of the set of degree-n exponent vectors minus the cardinality of the disjoint union of those orthant slices, so is nonnegative. This proves the lemma including repeated degrees or weights (labels are still distinct).

## 3. Extreme representations

From U=L-b+c and B0=L/b, split 1-q^U=(1-q^(L-b))+q^(L-b)(1-q^c). The exact result is

    Q = R_(B0-1)(b) V
        + q^(L-b) R_B0(b) (1-q^T)(1-q^Z)/((1-q^d)(1-q^h)),
    V = (1-q^T)(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)(1-q^h)).

The second summand is nonnegative through K: d divides T, and the negative Z shift starts at degree L-b+Z=2C-b-c-d>K. It remains to apply the lemma to V.

Because T=N+h-a, g divides N and a, and gcd(g,h)=1, k=T/h is 1 modulo g. Thus k>=g+1>=3. Also h>=a+b+c>a. It follows that a<C/4 and a+h< C/2: indeed h<=(C-a)/3 gives a+h<=(C+2a)/3<C/2.

The spread hypothesis ensures t>=1 and therefore p1,q2>=1. In coordinates (c,d,h), choose
```
m_L=(p1-1,q1,1),
m_Z=(p2,q2-1,1),
m_T=(0,0,k).
```
Their degrees are L=N+h-c, Z=N+h-d, and T, respectively. Their pairwise coordinatewise-maximum degrees minus K are
```
wt(max(m_L,m_Z))-K = tJ - C/2 + b,
wt(max(m_T,m_L))-K = C/2-a-h+b+d,
wt(max(m_T,m_Z))-K = C/2-a-h+b+c.
```
All three are strictly positive. For the first identity, p1-1>=p2 and q2-1>=q1, so the max degree is C+tJ-c-d. The other two follow from k>=3. The lemma proves V>=0 through K and thus proves Theorem A.

For the purely arithmetic sufficient condition, solve the two congruences for the least nonnegative p2<d/s and q1<c/s. If s divides N, their combined weighted degree is N modulo J. Thus
```
N-p2*c-q1*d=tJ >= N-(J-c)-(J-d)=N-2J+c+d.
```
A positive right side ensures t>=1, so both extremal nonnegative representations exist: set p1=p2+t*d/s and q2=q1+t*c/s. This proves the stated sufficient condition.

## 4. Small-lattice separation

Apply the lemma directly to Q in coordinates (b,c,d,h), taking m_L and m_T pure b and pure h, respectively, and construct m_U and m_Z using only b,c,d.

For representations of U and Z, denote their weighted b contributions by B_U and B_Z, and the weighted overlap between their exponent vectors by O. The pairwise maximum degree conditions are implied by

    B_U<C/2+d,    B_Z<C/2+b,    O<C/2+c.

Indeed L+U-K=C/2+d, L+Z-K=C/2+b, U+Z-K=C/2+c. The overlap of pure b with either vector is at most its b contribution. Pure h has no overlap with any other vector, and T+L, T+U, T+Z all exceed K (because a<C/2).

It remains to construct the two representations. With (v,w) chosen as in Theorem B, r divides b,c,d and therefore C=L+c, U, Z. The possible nonnegative w contributions D for a target X in {U,Z}, for which r0 divides X-D, form an arithmetic progression of step E=w*r0/r with least member D0<=E-w. The first assumed inequality gives X-D0>F>=J0-b-v. Every nonnegative multiple of r0 strictly greater than J0-b-v belongs to <b,v> (the scaled two-generator Frobenius bound).

For U, choose the largest D in the progression for which U-D>F. Its residual b,v degree is positive and at most F+E=R, since increasing D by E would leave a residual <=F. Represent this residual in <b,v>. In particular B_U<=R.

For Z, choose D=D0 and represent Z-D in <b,v> with its b exponent in [0,v/r0-1]. This is possible: the unique exponent in that range that solves the congruence modulo v gives nonnegative remaining v exponent, since otherwise Z-D<=J0-b-v, contrary to the construction. Thus B_Z<=J0-b.

For the overlap O, the b,v part of m_U has total degree at most R, and the w part of m_Z has degree at most E-w. Therefore O<=R+E-w. The remaining three strict inequalities in Theorem B give the needed separation. The lemma now proves Q>=0 through K and establishes Theorem B.

## 5. Exact targeted diagnostic through C=100,000

The [standalone C++17 checker](../sims/all_common_tail_agent27.cpp) enumerates labeled all-three-common regular coprime deficient-pair normal forms with no units and c not dividing L, not the previous unmatched general census. It checks x,y>=1 by a two-generator representation test, the gap property of N, all divisibility regularity inequalities, and all 15 nonempty labeled subsets for the C2 condition of Q. These are exact integer tests. The program tests the spread criterion first, then the small-lattice criterion in both orientations, then the existing third-N compression theorem C of [Agent27](zero-unit-compression-agent27.md).

Local output at bound 100000:
```
bound=100000 total=326799 c2bad=56110 mon=56090 lattice=17 comp=3 remain=0
bad mask 64 56110
```

All C2 failures in this bounded all-common sample involve the labeled pair c,d (mask convention in code: subset c,d is mask 6, failure bit 1<<6). The new criteria cover 56,107 of the 56,110 such systems. Three remaining records are covered by prior third-N compression:
```
(C,a,b,c,h,d)
(35365,550,128,165,11605,633)
(48963,798,122,285,9633,845)
(21643,828,104,115,4163,905)
```
The sample includes both orientations of a,b when relevant, repeated outside weights, and multiple eligible labeled witnesses; it is not a count of distinct systems. It does not claim that the combination of these criteria is automatic beyond the bound, nor that C2 failures are always only c,d. The general five-weight conjecture, unbounded all-common tail, and common-N rotation frontier remain open. No original-solution count increment.

Credit: Agent15's exact all-three-common main term, Agent16's normal form, and the earlier Agent27 compression theorem. The truncated monomial separation lemma and two resulting unbounded arithmetic criteria are new proof routes in this checkpoint.

# Shared targets and represented-complement splits in the six-weight M-represented branch

Agent 9, 2026-12-04, #2802. Unbounded analytic extension of [the direct-match theorem](represented-m-direct-agent9.md), exact original proof blob `22263680771cd734976ec97284fd0cca2fbb9d23`. New theorem; independent review and external priority not yet established.

## 1. Statement

Let a regular complementary quotient have six weights (1,a,b,c,u,v), all nonunits strictly between 1 and C/2. Suppose no deficient pair exists and the inside triple (a,b,c) represents exactly X=C-u and M=C-1 among the six labeled complements. Put Y=C-v, and call Y and the three internal complements C-a,C-b,C-c the four gaps. Positivity holds if any of the following occurs:

1. The outsiders u,v divide distinct gap labels (the preceding theorem).
2. Both divide one gap label Q and another gap label R is represented by <u,v>.
3. v divides Y.
4. u divides X and v divides any gap label.

These assertions include nonprimitive triples and do not depend on a bound on C. In particular every shared Y-only configuration is included. After the preceding direct-match theorem, the remaining matching lists are: v has no gap divisor-match, or v matches an internal gap only and u has no match to X (unless condition 2 applies).

## 2. Core and reusable absorption

Use the split proved in the preceding theorem: two insiders a,b divide T and the third c divides U, where {T,U}={X,M}. Every insider pair represents both X,M. Put e=gcd(a,b,c), g=gcd(a,b), L=lcm(a,b), J=(g/e)c, F0=L+U-a-b-c. Thus L|T, J|U, e divides X,M,Y, u,v,C are congruent to 1 modulo e, and every multiple of e greater than F0 lies in S=<a,b,c>. (The last congruences are trivial for e=1.)

Let Hstar=(1-q^X)(1-q^M)/((1-q^a)(1-q^b)(1-q^c)). As in the preceding proof this is a finite positive box times the counting series H of a cancellative graded monoid supported on S. If a positive labeled factor B has a permutation with degree increments delta for which W-delta belongs to S for every label, then (1-q^W)Hstar B is coefficientwise nonnegative, by the degree-preserving monoid translation injection. Write [Z]=(1-q^Z)/(1-q) and R_h(q^w)=sum_{j=0}^{h-1}q^(jw).

We use two exact consequences already proved in the direct-match theorem:

* For gap labels W,Z, if e|Z (or e=1), then (1-q^W)[Z]Hstar is nonnegative. The signed-difference lemma finds s in S with s+Z in S and s<W, and rotation of [Z] by W-s after adding multiples of min(a,b,c) gives the injection.
* For two internal gaps W,Z, if w is u or v and w divides Y, then (1-q^W)[Z]R_(Y/w)(q^w)Hstar is nonnegative. This is precisely the corrected Y-box argument of the preceding theorem, including its nonprimitive two-large-insider boundary. That argument uses only the represented complement X, the Y-box, and the two remaining internal labels: it never uses the divisibility of the other outside weight by the removed third internal complement.

We explicitly exploit these consequences for shared targets and split identities rather than inferring positivity from a finite census.

## 3. Shared gap with a second represented gap

Suppose u,v divide Q and R belongs to <u,v>, where Q,R are distinct gap labels. Write ell=lcm(u,v). The factor

    B_uv=(1-q^Q)(1-q^R)/((1-q^u)(1-q^v))

is positive: (1-q^ell)/((1-q^u)(1-q^v)) counts the two-generator semigroup, multiplication by 1-q^R selects its Apéry set modulo R, and multiplication by R_(Q/ell)(q^ell) is a positive box. The two unused gap labels are W,Z.

If e=1 or Y is unused, take the latter as Z when needed; the first absorption consequence proves positivity after factoring B_uv. There are two additional cases.

* Q internal and R=Y: the Apéry factor of B_uv is one labeled least semigroup representative for every residue modulo Y which is a multiple of gcd(u,v). Translation of residues by u permutes those labels, with degree increment u-hY for some h>=0: the least representative of the new residue is at most the old representative plus u. Choose the two unused internal labels W=C-i and Z=C-j so that M-i belongs to S; this is possible because the pair i,j represents M and some coefficient is positive. Rotate [Z] by one and, on interval wrap only, advance the Apéry permutation by u. The nonwrap monoid translation is W-1=M-i. The wrap translations are M-i+Z-u+hY=M+X-i-j+hY, all divisible by e. For the third insider k, their excess over F0 is T-L+k+hY>0. All therefore belong to S. The other positive box of B_uv is untouched.
* Q=Y and R internal: choose R=r u+s v with r,s nonnegative integers. The identity
      B_uv = R_r(q^u) R_(Y/v)(q^v) + q^(ru) R_s(q^v) R_(Y/u)(q^u)
  follows by splitting 1-q^R (with R_0=0). Apply the corrected Y-box absorption to each summand, with w=v and w=u respectively, and factor out the spare positive geometric box.

All shared-target cases in condition 2 are proved, at all e.

## 4. Single split: v matches Y, or u matches X and v matches an internal gap not blocking all X-divisors

We may assume condition 1 has not occurred. Let Q be a gap divisible by v. If v|Y, choose Q=Y; otherwise in this section u|X and Q=C-j for an insider j. Suppose there is an insider i dividing X with C-i not the chosen Q label. For the two other insiders j,k (used as generic names here), put N=X-i. Then N is a positive multiple of i. Replace the numerator label C-i by N in the original quotient to form R. The exact identity is

    P = P0 + q^u R,

where P0 cancels the denominator 1-q^u and removes numerator 1-q^(C-i). Extract the v-box matched to Q from P0. If Q is internal, its remaining two gaps are Y and an internal complement, so ordinary interval absorption with [Y] proves positivity. If Q=Y, its remaining two gaps are internal, and the corrected Y-box absorption with w=v proves positivity. Thus P0 is nonnegative without any use of regularity of an intermediate quotient.

For R, use the regular-sequence sufficient condition C2 (Hertling--Mase, Theorems 6.1 and 6.4; Gatzweiler--Levicán-Santibáñez--Yoshida, arXiv:2603.22226v1, Proposition 1.4, as in the previous proofs): every nonempty subset of denominator labels must represent at least its cardinality of numerator labels. Labels, not distinct numerical values, are counted. The unit makes every subset containing it automatic. The transformed numerator labels are X,M,N,Q and the two other unremoved gaps. We check all subsets of the five nonunits.

**No outsider.** Every insider singleton matches X or M by original regularity; every pair represents X,M; the triple also represents N via i.

**Just u.** Its singleton matches X or M, or (when Q=Y and direct matching is absent) Y. For a pair of u and one insider, use original pair nondeficiency. If the lost C-i was represented, its representation uses positive u because C-i was a gap of the entire insider semigroup; subtract u to represent N. Thus at least two labels survive. A triple consisting of u and an insider pair has X,M plus N if i is present; if i is absent, represent X using the other pair, subtract a positively used insider h and add u to represent the retained C-h. The four-set with u and all insiders has X,M,N plus such a retained C-h.

**Just v.** The singleton matches Q, any insider adds X or M, an insider pair adds both X,M, and the full insider triple also adds N.

**Both outsiders.** For the pair u,v, when u|X or u|M their matches are distinct. If u has only a Y-match (possible when Q=Y), both divide Y and X=(Y/u-1)u+v is represented, giving X,Y.

For a triple with one insider h and both outsiders, first consider u|X and Q internal. The pair supplies X,Q. If h|M add M. Otherwise h|X: if h=i add N; if h is different from i and Q is not the label C-h add C-h=(X-h)+u; if Q=C-h, then Y=h+(Q/v-1)v is represented and distinct. This also handles a shared internal target whenever u|X.

For Q=Y, if u|X or u|Y, the pair supplies X,Y by the preceding argument. If h|M add M; otherwise h|X and add N for h=i or C-h=(X-h)+u for h!=i. In the remaining Q=Y case u matches M only. The pair supplies M,Y. If h|X add X; otherwise h|M and h!=i. Original nondeficiency of h,u supplies a label besides M. If it is the removed C-i, subtract positive u as above to obtain N; if it is any retained label other than Y it is already a third label. If that extra label is Y, represent Y by h,u. Subtract a positively used u or h and add v to obtain X or retained C-h, respectively, since C=Y+v. This supplies a third label in all cases.

A four-set containing both outsiders and an insider pair represents X,M,Q. If i is present add N. Otherwise represent X using that pair and obtain a retained C-h by adding u and subtracting one positively used h. If C-h is the same label as Q (necessarily internal), the presence of h,v and v|Q gives Y=h+(Q/v-1)v, a different label. Finally the full five-set represents X,M,N,Q and the same additional retained gap or Y by using the pair excluding i. This completes C2 for R.

Hence R and P0 are nonnegative, establishing condition 3 and the part of condition 4 with an available i.

## 5. The blocked X-divisor boundary of condition 4

Suppose u|X, v matches an internal gap, and the preceding choice is impossible for every such match. By the 2+1 split and the existence of an insider dividing X, there is exactly one insider c dividing X, the other two a,b divide M, and v matches only D=C-c among the gaps. The pair a,b represents X, and neither individually divides it, so any representation uses positive a and b. In particular X-a and X-b both belong to <a,b>.

Set A=C-a, B=C-b, K=X+C-a-b. Use the exact two-complement identity

    (1-q^A)(1-q^B)=(1-q^u)(1-q^K)
                      +q^u(1-q^(X-a))(1-q^(X-b)).

The first term yields R_(D/v)(q^v) (1-q^K)[Y]Hstar. Rotate [Y] by one. Its monoid translations are K-1 and K-1+Y, divisible by e and above F0 since K-1-F0=M-L+c>0. Thus the first term is positive.

The second transformed quotient has numerator labels X,M,Y,D,X-a,X-b and the original denominator labels. Subsets containing the unit satisfy C2. For nonunit subsets containing both a,b, the four labels X,M,X-a,X-b are available, and the full five-set also has D via v. For subsets with exactly one of a,b (say a), a matches M, c and u match X, and v matches D. All pairs involving a have two distinct matches; a,c,u represents X,M,D since D=X-c+u; a,c,v and a,u,v also have X,M,D; a,c,u,v additionally represents Y=c+(D/v-1)v. The same applies with b in place of a. Among c,u,v the pairs c,v and u,v have X,D. The pair c,u uses original nondeficiency; a lost A or B representation necessarily used u positively, so subtract u to get X-a or X-b. The triple c,u,v has X,D,Y. All singleton and subset requirements hold. C2 gives nonnegativity and completes condition 4 without assuming an additional gcd restriction.

## 6. Exact replay and remaining frontier

The [replay](../sims/represented_m_shared_split_agent9.cpp), exact blob `1611ecd23a5e33fe486e1a9a20fa6d3814360855`, includes the preceding direct diagnostic's enumeration and exact semigroup/regularity predicates. Compile beside represented_m_direct_agent9.cpp with g++ -O3 -std=c++17. At C<=350 the same 1,690 canonical distinguished triples are partitioned into 1,331 previous direct cases, 174 shared-second-gap cases, 93 additional v|Y cases, 56 additional u|X cases, and 36 residual witnesses. The latter consist of 22 with no gap match to v and 14 with an internal match to v but u not dividing X. The 323 newly proved witnesses give 148 single splits, 1 double split, 174 shared-second factors; 174,933 exact original coefficient checks, 9,387 C2 subset checks, 91,770 pair-factor coefficient checks, 83,163 first-term coefficient checks and 83,163 identity coefficient checks PASS. These counts are diagnostic, not proof premises. Neither the 36 residual witnesses nor the remaining deficient-pair or zero-unit systems are claimed solved.

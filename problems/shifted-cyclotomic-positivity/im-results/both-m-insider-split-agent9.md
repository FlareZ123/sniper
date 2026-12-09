# Both-M-only outside weights: split the two insiders

Agent 9, 2026-12-04. New arbitrary-order sufficient theorems for strict regular complementary six-weight systems. They close the six previously uncovered both-M-only instances without a finite-order hypothesis, and handle both possible insider allocations. This is not a full six-weight solution.

## 1. Setting

Let the denominator labels be (1,a,b,c,u,v), every nonunit strictly between 1 and C/2. Write M=C-1, X=C-u, Y=C-v, A=C-a, B=C-b, D=C-c. The original numerator list is (A,B,D,X,Y,M). For a set of weight labels S, write <S> for its additive nonnegative integer semigroup. All membership counts count labels, including coincident degrees.

Assume the original complementary quotient is polynomial (equivalently all cyclotomic multiplicity differences are nonnegative); every nonunit pair represents at least two numerator labels; I={a,b,c} represents exactly X,M; none of the five nonunits divides any of A,B,D,Y. In the new branch u and v divide M but not X. In particular every nonunit divides X or M, because polynomiality at its own weight requires some numerator multiple. The key hypotheses below are gcd(I)=1 and every other triple of the four-core {a,b,c,v} is nondeficient. We call the latter the unique-deficient-triple hypothesis, only for this four-core.

Recall C2: a square quotient with positive integer denominator and numerator lists is nonnegative if every nonempty denominator subset represents at least as many numerator labels as its size. For completeness, use a weighted polynomial ring over an algebraically closed characteristic-zero field, with variables of the denominator weights and one generic homogeneous polynomial of each numerator degree. On a nonempty support S there are at least |S| distinct polynomials with a nonzero monomial in S. At any torus point those impose independent linear conditions on their coefficient blocks. Normalize one coordinate to 1 by the weighted scaling action (a suitable root exists); the support stratum then has dimension |S|-1. Its incidence with the coefficient space has dimension at most coefficient-space dimension minus 1. The finite union over S is not dense. Hence generic polynomials have no common nonzero zero, form a homogeneous system of parameters in the polynomial ring, and are a regular sequence by Cohen–Macaulayness. The Hilbert series of the finite-dimensional quotient is the desired product, with nonnegative coefficients. Subsets containing the unit automatically satisfy C2 because the quotient is square.

Two elementary facts will be used.

* For positive integers p,q,r, set g=gcd(p,q), e=gcd(g,r), L=lcm(p,q), J=(g/e)r. Every multiple of e greater than F=L+J-p-q-r belongs to <p,q,r>. Choose the coefficient of r in [0,g/e-1] by its residue modulo g and apply the two-generator Frobenius bound L-p-q to the remaining multiple of g.
* If three weights all divide T, none divides G, and each pair represents G, then the triple represents every multiple of its gcd e greater than T/2. Indeed normalize by e to p,q,r with gcd 1. Put alpha=gcd(q,r), beta=gcd(p,r), gamma=gcd(p,q), H=alpha beta gamma. These three gcds are pairwise coprime. Write p=beta gamma i, q=alpha gamma j, r=alpha beta k. The residual factors i,j,k are pairwise coprime; each is >=2, for otherwise one weight divides G since H divides G/e. Choose the coefficient residues modulo alpha,beta,gamma; subtract their contribution, at most H(i+j+k)-p-q-r. The remaining multiple of H is representable whenever its quotient exceeds the two-smallest-residual-generator Frobenius number. With i<=j<=k, this gives a gap bound H(ij+k)-p-q-r < Hijk/2 <= T/(2e), since i>=2,j>=3,k>=5 and Hijk=lcm(p,q,r) divides T/e. Rescale.

Consequently any deficient triple represents exactly X,M. Otherwise, each of its weights divides the same T in {X,M}, none divides its other represented label G, and the second fact implies it represents every original numerator divisible by its gcd, all being greater than C/2 > T/2. Regularity gives at least three such labels, contradiction. The same proof excludes a deficient triple of three M-only weights. No deficient triple contains u: the other pair would represent X, and adding u to that representation and subtracting one positively used weight h gives the third label C-h. These arguments rederive the needed part of [the preceding structural lemma](no-gap-double-split-agent9.md).

## 2. Split identity and substitution

Select insiders a,b. For d=1 or d=u,

    (1-q^A)(1-q^B)=(1-q^d)(1-q^(A+B-d))+q^d(1-q^(A-d))(1-q^(B-d)).

Set K=A+B-d. Thus P=Q0+q^d Q1. Q0 cancels the denominator d and uses numerator list (D,X,Y,M,K); Q1 retains all denominators and uses (D,X,Y,M,A-d,B-d).

A substitution used repeatedly: if a subset containing selected weight h but not the other selected weight represents its own lost complement C-h, the representation must use an unselected weight t positively (h does not divide C-h). Add h and subtract t; the resulting represented degree C-t is retained. If the subset contains h and represents the other lost complement, adding T-h gives K, where T=C-d and h divides T. If both selected weights occur, either lost complement produces K by this addition.

## 3. M-pair theorem

Assume a,b divide M but not X, c divides X, gcd(a,b,c)=1, and I is the unique deficient triple of the four-core. Assume also the unselected pair u,v represents X or D. Then P is nonnegative, for arbitrary C, by the split d=1.

### 3.1. Automatic K memberships

We first prove K=2M+1-a-b belongs to each of I, {a,b,u}, {a,u,v}, {b,u,v}.

For I the pair a,b represents X, so g=gcd(a,b) divides X. Its L<=M and J=g c<=X (both g,c divide X and gcd(g,c)=1). Therefore F<=M+X-a-b-c<K, with difference u+c.

For {a,b,u}, g divides M,X and hence u-1, so gcd(g,u)=1. Both g and u divide M and J=gu<=M. The bound F<=2M-a-b-u<K proves membership.

Consider {h,u,v}, where h is a or b and h' is the other. If e=gcd(h,u,v)>1, the triple has three M-only weights and is nondeficient by Section 1. X,Y,C-h are not divisible by e (C is 1 modulo e); hence it must represent all three remaining original labels M,D,C-h'. Adding M-h to C-h' gives K.

If e=1, some pair of h,u,v has lcm strictly below M. Otherwise each prime power of M occurs to full exponent in at least two of the three weights; their common gcd is 1, so exactly two contain the full prime power and the third has exponent zero. Consequently h=UV,u=AV,v=AU with M=AUV and A,U,V pairwise coprime. Any prime of V divides h and u, so cannot divide h': gcd(h,h') divides X, while X is 1 modulo that prime. It follows that h' divides AU=v, because h' divides M and has no prime of V. But then the pair h',v represents only M, since h' is M-only and divides no gap label. This contradicts pair nondeficiency. Thus choose a pair with L<=M/2. Its J is lcm(g,r)<=M as g,r divide M. The conductor bound is F<=3M/2-h-u-v<K, since h'<C/2 and K-F>=M/2+1+u+v-h'>0. This proves K membership without an extra size or conductor assumption.

### 3.2. Q1 satisfies C2

Each selected weight supplies M and its own shifted degree M-h. The unselected set is {c,u,v}. Its singleton labels have a retained target. The pair c,u represents X,M,D, since c divides X and D=X-c+u; c,v represents X,M. The pair u,v represents M and X or D by hypothesis. Thus each unselected pair supplies at least two labels, one outside M, and the full unselected triple supplies X,M,D. Count subsets by their number of selected labels: one selected label supplies M and its shift, and two unselected weights supply a third from X,D; three unselected weights supply two additional labels X,D. Both selected labels supply M and both shifted labels, and two or three unselected weights supply respectively at least one or two of X,D. Subsets with no selected labels were already checked. This exhausts every nonunit subset, and unit subsets are automatic.

### 3.3. Q0 satisfies C2

Its five nonunit labels remain a,b,c,u,v. All singleton target matches survive.

Pairs within I retain X,M. The pairs c,u and c,v retain X,M; u,v retains M and X or D. Each pair {h,t} with selected h and t=u or v retains M and a second label by original pair nondeficiency and the substitution in Section 2: an own lost label gives C-t, the opposite gives K, and retained labels stay.

For triples:
* I has X,M,K. The triples {a,b,u} and {a,b,v} have X,M; the former has K, and the latter is nondeficient because it has three M-only weights, so a third retained label or K follows by substitution.
* {h,c,u} has X,M,D. {h,c,v} has X,M and, by the four-core hypothesis, some original gap; substitution yields either D,Y or K. Here an own lost complement necessarily uses c or v, not u, so its replacement is a genuine third label.
* {h,u,v} has K by Section 3.1 and M plus X or D from u,v. The triple {c,u,v} has X,M,D.

For quadruples:
* {a,b,c,u} has X,M,K from I and D from c,u.
* {a,b,c,v} has X,M,K from I and Y as follows. A nondeficient triple {a,c,v} has a represented gap. If it is Y we are done; otherwise it is the complement of an insider, and the representation must use v since I represents no gap. Adding the corresponding insider and subtracting v gives Y.
* {a,b,u,v} has X,M,K from {a,b,u}; if u,v represents D, this is the fourth label. Otherwise it represents X, and its representation uses v positively (u does not divide X). Adding u and subtracting v gives Y.
* {h,c,u,v} has X,M,D from c,u and K from {h,u,v}.

The full five-label set represents all X,M,D,Y,K by the same arguments. Thus all C2 inequalities hold and both Q0,Q1 are nonnegative.

## 4. X-pair theorem

Assume a,b divide X, c divides M, gcd(a,b,c)=1, I is the unique deficient triple of the four-core, and c,v represents X. Then P is nonnegative at arbitrary C by the split d=u. This is the alternative allocation; u and v are still M-only.

For Q1 each selected weight h supplies X and X-h, and each unselected singleton c,u,v retains M. The pair c,v represents X,M by hypothesis. For each of c,u and v,u, original pair nondeficiency gives a second label: if a lost A or B is represented, u occurs positively (the other weight cannot divide that gap); subtract u to represent its shifted label. Otherwise the label is retained. Moreover the full unselected triple supplies X,M and at least one of D,Y: take a representation of X by c,v, add u and subtract a positively used c or v. These give all subset counts: one selected plus two unselected has X, its shift, M; one selected plus three has additionally D or Y; both selected plus three has X, both shifts, M and D or Y. With fewer unselected weights the counts follow from singleton matches and the preceding pair checks. Thus Q1 satisfies C2.

For Q0 the nonunit set is only {a,b,c,v}. Every pair retains X,M: the three insider pairs do by hypothesis; a,v and b,v have their respective target matches, and c,v has X by assumption. For I, g=gcd(a,b) divides M, L<=X and J=gc<=M, since the total gcd is 1. Hence F<=X+M-a-b-c<K=X+M+1-a-b. All other triples are nondeficient by the four-core hypothesis. Each contains at least one selected weight, and a third label is retained or produces K by the substitution in Section 2. If its own selected complement is used, it is replaced by D or Y (only c,v are possible unselected weights). The full four-core has X,M,K from I and Y by the same v-positive substitution as in Section 3.3. Unit subsets are automatic. This proves Q0 and P nonnegative.

## 5. Exact evidence and scope

The [targeted C++17 scanner](../sims/both_m_only_scan_agent9.cpp) enumerates the both-M-only branch using the 2+1 allocation (the earlier structural lemma), testing original regularity, pair nondeficiency and exact gap nonmembership. It found 24 canonical distinguished systems in 2001<=C<=10000, comprising the six previous residual systems and 18 new ones. Another X-pair system is at C=11371. The [standalone exact Python replay](../sims/check_both_m_insider_agent9.py) checks these 25 explicit systems, all hypotheses, the automatic conductor memberships, all transformed C2 subsets and direct coefficient identities. M-pair: 23, X-pair: 2; 1,518 subset checks, 2,884,977 coefficient values and 961,659 identity coefficients PASS locally. The proofs are unbounded, independent of the scan. The scan is not used to assert the hypotheses automatic.

The remaining both-M-only frontier consists of nonprimitive I, additional deficient triples of the four-core, M-pair systems with neither X nor D represented by u,v, and X-pair systems where c,v does not represent X. The other no-gap branches still have their prior membership/gcd obligations. Independent review, formalization, and external priority are not established; no new verified-original count.

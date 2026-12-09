# Six-weight one-unit minimal triples with an unrepresented unit numerator

Agent 9, 2026-12-04, Issue #2802. **New unbounded analytic companion candidate.** In a strict regular six-weight system with exactly one unit, no deficient pair, and a minimal deficient triple representing the two nonunit outside complements (not the unit numerator C-1), the entire quotient is nonnegative. This handles both primitive and nonprimitive triple gcds and every outside divisibility list. It advances the zero/one-unit frontier left by [the two-unit theorem](two-unit-four-nonunit-agent9.md). Independent review and scoped external priority pending; no new original-problem count.

The proof reconstructs and extends [Agent27's five-weight no-deficient-pair theorem](five-weight-no-deficient-pair-agent27.md), exact author blob 12121addc0e7c0b67899c4d593bcbe760e962198. In the five-factor specialization (Sections 1--5 with no extra unit) it gives an independent mathematical ACCEPT of that theorem, including its noncomplementary transformed C2 quotients. The present extension requires new residue correction and extra M-only matching branches. This is not a full A/B review of every deficient-pair branch of the complete five-weight candidate.

## 1. Minimal triple and split

Write the six labeled weights as (1,a,b,c,u,v), all nonunits >1 and all strict below C/2. Set

    X=C-u, Y=C-v, M=C-1,
    A=C-a, B=C-b, D=C-c.

Regularity means the complementary quotient is polynomial, equivalently at every positive integer divisor the numerator multiplicity is at least the denominator multiplicity. Use the sufficient regular-sequence criterion C2: every nonempty subset of denominator labels represents at least that many numerator labels in its nonnegative integer semigroup. This is Hertling--Mase, Theorems 6.1 and 6.4, and Gatzweiler--Levicán-Santibáñez--Yoshida, arXiv:2603.22226v1, Proposition 1.4; the latter also applies to the noncomplementary degree lists below. A minimal deficient set has exactly one fewer represented label than its size and represents no internal complement, by the substitution/minimality argument in [Agent16's review](four-weight-review-and-two-unit-agent16.md), independently reconstructed in [Agent9's two-unit theorem](two-unit-four-nonunit-agent9.md), Section 1.

The hypotheses say the triple (a,b,c) represents exactly the two labeled degrees X,Y, each of its pairs represents both, and A,B,D,M are gaps of its semigroup S. C is a gap too, since subtracting a positively used generator in any representation would represent its internal complement. Each insider divides X or Y by singleton regularity.

Put e=gcd(a,b,c). If e>1 and e divides C, then it divides u,v because X,Y are represented. Every nonunit is a multiple of e and the unit numerator M is not. Regularity at each modulus e*t proves polynomiality of the scaled five-core. Every pair of core labels represents at least two core numerator labels, since it cannot represent M. The independently reconstructed five-weight no-pair theorem below applies to the scaled core. Dilate back and multiply the positive [M] factor. This disposes of that branch.

Otherwise e=1 or e does not divide C. In the latter case the cyclotomic inequality at e forces all three outside numerators to be divisible by e (the three internal ones are not). Thus in either case

    e divides X,Y,M;  u,v congruent 1 modulo e.

We can and do choose a split with two insiders a,b dividing X and the third c dividing Y (relabel outsiders if needed). Here is a proof of this assertion also valid for the nonprimitive branch. Normalize the insider weights by e to p,q,r of gcd 1. Put alpha=gcd(q,r), beta=gcd(p,r), gamma=gcd(p,q), G=alpha*beta*gamma, and p=beta*gamma*i, q=alpha*gamma*j, r=alpha*beta*k. The pairwise gcds are pairwise coprime; i,j,k are pairwise coprime. Both X/e,Y/e are multiples of G by pair membership. A failure of the 2+1 allocation means all three normalized weights divide one target and none divide the other (if any weight has both singleton matches an allocation exists). Hence i,j,k>=2, since a normalized 1 divides both G-multiple targets.

For a gap n of <p,q,r>, choose the unique coefficient residues x0 in [0,alpha-1], y0 in [0,beta-1], z0 in [0,gamma-1] solving x0*p=n modulo alpha, etc. With R=x0*p+y0*q+z0*r, membership is equivalent to (n-R)/G in <i,j,k>. The two-generator Frobenius bound and R<=G(i+j+k)-p-q-r give

    n <= G min(ij+k,ik+j,jk+i)-p-q-r.

If all i,j,k>=2, sort them: the least two are >=2,3 and the largest >=5 (pairwise coprime). The minimum is at most ij+k < ijk/2 for sorted i<=j<=k, since 1/k+1/(ij)<=1/5+1/6<1/2. The common divisible target is at least lcm(p,q,r)=Gijk. But M/e is a gap and exceeds both X/e,Y/e. This contradicts the bound, proving the split. The same proof works in the five-core case after scaling e=1, with gap C in place of M.

## 2. Positive monoid and residue-corrected absorption

Let g=gcd(a,b), L=lcm(a,b), X=lL, Y=m*c. Since Y is represented by (a,b), g divides Y; gcd(g,c)=e, so m is a multiple of g/e. Define R_j(q^w)=sum_{i=0}^{j-1} q^(iw),

    H=(1-q^L)(1-q^Y)/((1-q^a)(1-q^b)(1-q^c)),
    Hstar=R_l(q^L) H,
    F0=L+Y-a-b-c, F=X+Y-a-b-c.

H is the counting series of the cancellative graded monoid in Z x Z/m generated by (a,0),(b,0),(c,1), degree the first coordinate. Its unique normal form has a-coefficient in [0,b/g-1], nonnegative b-coefficient, and c-coefficient in [0,m-1]. Reduce c modulo m using Y in <a,b>, then use the usual two-generator canonical representation. Uniqueness follows first from the torsion coordinate and then from the canonical representation. The support of H is S=<a,b,c>. For degrees divisible by e there are at most k0=m/(g/e) normal forms, and exactly k0 above F0: the c-coordinate must lie in one residue modulo g/e, and subtraction of at most Y-c leaves a multiple of g greater than L-a-b. All other degrees have coefficient zero. Hstar has eventual saturation l*k0 on multiples of e above F. In the normalized variable q^e, H has eventual constant coefficients and reciprocal exponent F0/e with sign minus.

We will use a general absorption principle: if a finite nonnegative polynomial is represented as labeled monomials, and a permutation of the labels has degree increment delta with W-delta in S for every label, then multiplying Hstar and the polynomial by (1-q^W) is nonnegative. For each label fix a monoid element of degree W-delta and translate the monoid coordinate by it; preserve the R_l-coordinate. This is an injection from the negative translate into the positive series by cancellation and the inverse permutation.

In the six-factor situation the ordinary unit interval [M]=(1-q^M)/(1-q) has M divisible by e. All internal complements A,B,D and the outside weights u,v are 1 modulo e. The following three permutations apply.

* For a geometric box R_(T/w)(q^w) matched to internal T, and an additional [M], advance the box coordinate by one cyclically; only on its wrap also advance the [M] coordinate by one cyclically. The total degree increment is w except on the wrap, where it is w-T+epsilon, epsilon=1 or 1-M. All increments are 1 modulo e. Thus an internal shift W (or any W=1 modulo e) is absorbed whenever W-w is in S and W-w+T-1>F0. The wrap translations are multiples of e above F0; the normal translation is in S. The operation is a permutation (the inverse knows from the new box index whether the interval rotated).
* For a box R_(M/w)(q^w), no interval correction is necessary. Cycling the box gives increments w or w-M, both 1 modulo e. It absorbs W when W-w is in S and W-w+M>F0.
* Cycling just [M] gives increments 1 or 1-M, and absorbs W=1 modulo e if W-1>F0.

For e=1 in the base five-factor situation (no extra [M]), the first permutation is simply the ordinary box cycle with wrap increment w-T; its weaker wrap bound W-w+T>F0 suffices. Also any W>F0 absorbs H directly by saturation. These base operations recover the unscaled Agent27 absorption proof.

For later use, if a positive integer U is in <u,v>, J=lcm(u,v), then (1-q^U)(1-q^J)/((1-q^u)(1-q^v)) is the finite indicator of the Apéry set, one least representative for each residue modulo U that is a multiple of gcd(u,v). Translation of residue classes by w=u or v permutes these representatives, with degree increment w-rU for r>=0. This follows because adding w gives another semigroup element, and its residue's least representative is no larger. Multiplying by R_(T/J) when u,v divide T provides the positive shared-target quotient. In particular with U=M the increments are 1 modulo e.

## 3. Scaled two-shift smoothing

A useful elementary strengthening of [Agent16's graded-monoid lemma](one-unit-triple-monoid-agent16.md), exact blob 6d6a6b02de7873fe1cf4c20d184d60ece422b66f, is that D0+E0>=F' suffices, not only strict >F'. Let H' count a cancellative graded monoid with finite fibers, only identity in degree zero, positive generator degrees of gcd 1 and minimum positive degree d>=2, eventually constant coefficients, reciprocal sign minus and exponent F'. If D0,E0 are at least the largest generator degree and D0+E0>=F', then

    (1-z^D0)(1-z^E0) H'(z)/(1-z)

is nonnegative. Eventual constancy gives polynomiality and reciprocity gives degree D0+E0+F'-1. Through the midpoint t<D0+E0, its coefficient is f(t)-f(t-D0)-f(t-E0), where f counts elements through degree t, zero for negative t. If both shifted arguments are nonnegative, put x=min(t-D0,t-E0), y=max(...). Then x+y<=t and t-y>=d. If only the identity lies below x, the elements through y and their highest-degree element plus an element of degree d give the necessary count. Otherwise take a0 of maximal degree <=x. The sets of elements through x and a0 plus the elements through y intersect just at a0 and lie through t. Equality in the bound f(t)>=f(x)+f(y)-1 would imply every indecomposable generator lies through x: all generator degrees are <=t and anything in the translated set other than a0 is decomposable. Choose an element of degree d. Adding it repeatedly to any element through x must eventually exit that finite set; at the last inside step, exhaustion of the two sets forces the last element's degree to equal deg(a0), since any nonidentity translated term has degree at least deg(a0)+d. Starting at the identity therefore forces every degree through x to be divisible by d, contrary to gcd 1 of indecomposable generator degrees (they generate by degree induction). So there is an extra element and f(t)>=f(x)+f(y). Monotonicity handles a negative shifted argument, and reciprocity completes the proof.

Apply this to H in normalized variable z=q^e. Its generator degrees are a/e,b/e,c/e; their gcd is 1, and their minimum is >=2 because M/e is a positive gap (otherwise 1 would generate all degrees). For any internal W,

    (1-q^W)[M] Hstar >= 0.

Indeed [M]=[e][M/e]_(q^e); for each residue the sequence is shifted by floor(W/e) or ceil(W/e), both at least the largest normalized generator degree by strictness. The other shift is M/e. Their sum is at least floor((M+W)/e)>=F0/e because M+W>F0: if W=C-i for inside i, the difference is (M-L)+(C-Y)+sum of the other insiders >0. Use the preceding >= version of the smoothing lemma and multiply R_l. No modulus or size cutoff enters.

## 4. Direct matches, shared targets, and M-only/internal matches

In six factors the quotient is

    P = [M] Hstar (1-q^A)(1-q^B)(1-q^D)/((1-q^u)(1-q^v)).

If u,v divide distinct internal labels, extract their positive geometric factors and apply the scaled window (Section 3) to the unused internal W and [M]. If both divide one internal T and another internal U is in <u,v>, extract the shared-target Apéry quotient of Section 2; the same window applies to the unused W.

If both divide T and M is represented by <u,v>, extract the shared-target quotient using U=M. Of the two remaining internal labels choose W=C-i so that C-u-i belongs to S: this is possible because X=C-u is represented by the two remaining insider weights, and one coefficient is positive. Permute the Apéry labels by u modulo M to absorb W. The normal shift W-u=X-i is represented; any wrap adds at least M, and X-i+M-F0=(X-L)+(M-Y)+sum of the other insiders>0. All shifts are multiples of e. The unused internal complement divided by the unit denominator is an ordinary positive interval.

If one outsider w has only the unit numerator M as singleton match while the other divides an internal T, extract both geometric boxes. Choose W from the remaining internal pair with C-w-i represented by that pair, as above. The M-box cycle absorbs W: the normal translation is represented, and its wrap adds M. The wrap bound is positive because M exceeds both X,Y and L<=X. The unused internal divided by the unit is an interval.

For the base five-factor proof without the extra [M], distinct internal matches and shared internal T plus represented second internal U are also positive. For the remaining W=C-i choose the outsider w whose complement is divisible by i (the split assigns every i to such an outsider); W-w is a positive multiple of i. Cycle the w-box or the Apéry representatives modulo U. The first wrap shift is W-w+T_w or W-w+U; writing the internal used there as C-j (j different from i), its excess over F0 is (X-L)+(C-Y)+the third insider if w=u, or C-L+the third insider if w=v. Both positive. This proves the base direct-match cases.

## 5. All remaining core-match lists, with or without the spare unit

Here every outsider has a singleton match among X,Y,A,B,D (an additional match to M in the six-factor situation is harmless). Direct/internal shared cases are already done. If both outsiders have no match to X,Y, their core match must be one common internal T, with no second internal represented. In six factors M represented by the outsider pair was also handled in Section 4. The no-deficient-pair condition now gives one represented degree among X,Y. With s=gcd(u,v) and J=lcm(u,v)<=T, this forces s|C; both X,Y are multiples of s and exceed J-u-v, so both are represented. Thus the following three match lists exhaust everything: (i) v matches X or Y and u matches X,Y,D, or v matches D and u matches X/Y, or both match D with X,Y represented by their pair; (ii) u matches A or B and v matches X/Y; (iii) v matches A or B and u matches X/Y, or both match one of A,B with X,Y represented by their pair.

We give the transformed C2 checks explicitly. Use an optional extra numerator label M and denominator label 1 throughout: these appear exactly in the six-factor situation; any subset containing that unit is trivially satisfied. The base five-factor checks are identical on the other labels. Whenever original pair nondeficiency supplies M, it is unchanged in the transformed lists.

### (i) Split the pair complements

Let K=X+C-a-b. The identity

    (1-q^A)(1-q^B)=(1-q^u)(1-q^K)
                     +q^u(1-q^(X-a))(1-q^(X-b))

gives P as the sum of

    [M](1-q^K) Hstar (1-q^D)/(1-q^v) + q^u R,

where R has denominator labels a,b,c,u,v plus optional 1, numerator labels X,Y,D,X-a,X-b plus optional M. Omit the prefactor [M] in the base case.

R satisfies C2. A subset with both a,b represents X,Y,X-a,X-b; the full five nonunits also represent D=Y-c+v using c,v. With exactly one of a,b, say a, it represents X,X-a. Adding two of c,u,v gives a third (Y if c included; otherwise the pair u,v represents two of X,Y,D, as shown next), and adding all three gives X,X-a,Y,D. For subsets of c,u,v: singleton matches hold, c,v represents Y,D, and c,u represents Y plus X or D if u matches one of those. If u only matches Y, its original nondeficiency supplies another represented label; if A or B, subtract a positive u from its representation (c alone cannot represent an internal degree) to get X-a or X-b. All other labels, including optional M, are unchanged. The pair u,v has distinct matches or both match X (then Y=(X/v-1)v+u), both match Y (then X=(Y/u-1)u+v), or both match D with X,Y represented. The full triple c,u,v represents Y,D and also X: direct if either outsider matches X, by the previous identity if both match Y, by X=(D/u-1)u+c if u divides D, or by X=(Y/u-1)u+v if v divides D and u divides Y. This proves all subsets.

If v divides D, absorb K by its box with the corrected unit rotation: K-v=X+Y-a-b is in <a,b> by the Frobenius bound; K-v+D-1-F0=X+C-1-L>0. In the base case the ordinary cycle has even more room. Thus the first summand is positive.

Otherwise v divides X or Y. Expanding D=Y-c+v gives

    P = [M](1-q^K)Hstar + q^v Q + q^u R,

where Q has denominators a,b,c,v plus optional 1, numerators K,X,Y,n=Y-c plus optional M. The first term is positive: with [M], rotate just its coordinate, since K-1-F0=(X-L)+(M-Y)+c>0. Without [M] use saturation K>F0. It is also polynomial: [M]Hstar is eventually constant across all residues (M multiple of e); in the base case Hstar itself is eventually constant. R is polynomial by C2, hence Q is polynomial by the displayed identity and original regularity.

C2 for Q: inside pairs represent X,Y, c alone Y,n; pairs with c and v also have Y,n. The only possible deficient pairs are a,v or b,v when v divides X. Triples containing c and at least one of a,b have X,Y,n; triple a,b,v has X,Y,K using K-v in <a,b>; the full four labels represent all four. Suppose pair a,v represents only X. Let r=gcd(a,v), J=lcm(a,v)<=X. If r divides u, then Y=X+u-v>J-a-v is represented; if r divides K then K>X>=J is represented. Both impossible. With the optional M, if r divides M, M>X>=J likewise is represented, impossible. Regularity of Q at r (r>1) now forces r|n, since only X is otherwise divisible. The gap bound n<=J-a-v implies J-X+c-a-u>=0. Since c-u<X/2 by strictness and J|X, this forces J=X. Frobenius symmetry gives c-a-u=J-a-v-n in <a,v>. If a representation used only a, c-u would be a multiple of a, and the internal D=X+u-c a positive multiple of a, impossible. Thus it uses positive v; c-a-u-v is represented. Frobenius symmetry again gives D=n+v a gap of <a,v>. In the original system the pair now represents only X: Y,A not divisible by r, B congruent to K modulo r, D a gap, and optional M was assumed unrepresented. This contradicts original no-deficient-pair. Exchange a,b for the other pair. So Q satisfies C2 and the case is proved.

### (ii) u divides A or B, v divides X/Y

Swap a,b to assume u|A. Expanding D=Y-c+v gives

    P = [M](1-q^B) Hstar R_(A/u)(q^u) + q^v R',

where R' has denominators a,b,c,u,v plus optional 1, numerators X,Y,A,B,n=Y-c plus optional M. The first term is positive by cycling u (with correction if [M] present): B-u=X-b in S, B-u+A-1-F0=(X-L)+(C-Y)+c-1>0.

C2 for R': singleton matches a,b to X, c to Y,n, u to A, v to X/Y. Inside pairs represent X,Y; pairs a,u and b,u have X,A; c,u Y,A; u,v A and X or Y; c,v Y,n. Pairs a,v and b,v have X,Y if v|Y, otherwise original nondeficiency supplies a second label; if it is D, subtract a positive v to obtain n, and all other labels are unchanged. Triples containing c and one of a,b and an outsider have X,Y,n; c,u,v has Y,n,A. Triple a,b,u has X,Y,A,B (use X-b+u). Triple a,b,v has X,Y and at least one of A,B because C=Y+v and Y is a positive combination of a,b (subtract one positively used generator). Triples a,u,v and b,u,v have X,Y,A: if v|X use Y=(X/v-1)v+u. Four-subsets containing a,b,c have X,Y,n and A or B from these triples; a,b,u,v has X,Y,A,B; the other two have X,Y,n,A. The full nonunit set represents all five. This proves C2.

### (iii) v divides A or B, u divides X/Y, or both share A/B and X,Y are represented

Assume v|A after exchanging a,b. Expand B=X-b+u:

    P = [M](1-q^D) Hstar R_(A/v)(q^v) + q^u R'',

where R'' has denominators a,b,c,u,v plus optional 1, numerators X,Y,A,D,X-b plus optional M. Cycle v: D-v=Y-c in S, D-v+A-1-F0=C-L+b-1>0.

C2 for R'': singleton matches hold; inside pairs have X,Y; a,u has X,A via A=X-a+u; b,u X,X-b; a,v X,A; b,v X,X-b,A; c,v Y,D,A. Pair c,u has Y and X or A if u matches one of those; otherwise use original nondeficiency, subtract a positive u if its extra label was B to get X-b. Pair u,v has distinct matches or both X,Y by assumption. Inside triple has X,Y,X-b. Triples a,b,u and a,b,v also have A. Triple a,c,u has X,Y,A; a,c,v also D; b,c,u has X,Y,X-b; b,c,v also D. Triple a,u,v has X,A,Y via Y=(A/v-1)v+a; b,u,v X,X-b,A; c,u,v Y,A,D. Four-subsets containing a,b,c have at least four; a,b,u,v has X,Y,X-b,A; a,c,u,v X,Y,A,D; b,c,u,v X,Y,X-b,A,D. The full nonunit set has all five. C2 completes the proof.

These three cases and Section 4 exhaust core singleton match lists. In particular, without the extra unit they independently reconstruct Agent27's five-weight no-deficient-pair theorem: a minimal deficient triple is the only remaining obstruction in five labels, its gcd divides C and the two outsiders by regularity, scale it to gcd 1, split by Section 1 using gap C, and use the base five-factor operations. Every proof obligation in that no-pair theorem is covered, not merely its bounded diagnostics. This justifies the scaled-five-core reduction in Section 1 without reliance on the unresolved independent review of the deficient-pair part of the five-weight companion.

## 6. New M-only matching cases

Here at least one of u,v divides M and no core numerator. If the other has an internal match it was handled in Section 4. Therefore any outsider which is not M-only matches X or Y. Both M-only is also possible. Retain the unit numerator M in the transformed quotient: naively dividing it out before checking C2 can leave a nonregular residual.

### v is M-only

Use the identity of (i), matching v to M in the first term:

    P = R_(M/v)(q^v) (1-q^K) Hstar [D] + q^u R,

with R as in (i), now definitely including 1 and M. The M-box cycle absorbs K because K-v=X+Y-a-b is represented and K-v+M>F0.

C2 for R in the new match lists: a,b each represent two labels X,X-a or X,X-b. Both together represent X,Y,X-a,X-b; the full five also represent M via v. Exactly one of a,b with two of c,u,v gets a third via c (Y) or v (M), and with all three gets X,X-a,Y,M (or X,X-b,Y,M). For subsets of c,u,v, c,v has Y,M. Pair c,u has Y plus X if u|X, M if u is M-only, and otherwise its original additional label, subtracting positive u if A or B was used, as in (i). Pair u,v has M and X or Y if u matches a core outside target. If both are M-only, original nondeficiency supplies another label; a representation of removed A/B must use positive u since v alone has no internal match, so subtract u. Other extra labels are unchanged. Triple c,u,v has Y,M and also X if u|X or if u|Y (use X=(Y/u-1)u+v). If both M-only, its outsider pair represents another label besides M; any transformed such label other than Y supplies the third. If only Y, gcd(u,v) divides M,Y and v, hence C and M, so equals 1. As lcm(u,v)<=M, X>C-u-1=M-u>=lcm(u,v)-u-v is represented by the two-generator gap bound. This proves all C2 subsets, including both M-only.

### u is M-only, v matches X or Y

Expand D=Y-c+v instead, matching u to M in the first term:

    P = R_(M/u)(q^u) (1-q^A)Hstar [B] + q^v R',

with R' as in (ii) including 1,M. Cycle the M-box of u: A-u=X-a belongs to S, A-u+M-F0=(X-L)+(M-Y)+b+c>0.

For R', singleton matches a,b to X, c to Y,n, u to M, v to X/Y. Inside pairs have X,Y, c,v Y,n; pairs with u have M and a core label. Pairs a,v and b,v have X,Y if v|Y, otherwise their original extra label, replacing D by n by subtracting positive v when necessary. Triples containing c and an inside a or b have X,Y,n; c,u,v has Y,n,M; a,b,u X,Y,M; a,b,v X,Y and at least one of A,B by subtracting an inside generator from a representation of Y and adding v. Triples a,u,v and b,u,v have X,Y,M (if v|X use Y=(X/v-1)v+u). Four-subsets containing a,b,c have X,Y,n and M or an internal label from these triples; a,b,u,v has X,Y,M,A via A=X-a+u; a,c,u,v and b,c,u,v have X,Y,n,M. The full nonunit set has X,Y,n,M,A. This proves C2 and completes every M-only branch.

All cases of the stated six-factor unit-gap triple theorem are now exhausted. A negative one-unit six-factor system without deficient pairs must have every minimal deficient triple representing the unit numerator M (the other represented degree is a nonunit complement, leaving a nonunit gap). That complementary branch and systems with deficient pairs are not claimed solved.

## 7. Exact diagnostic

[Replay source](../sims/unit-gap-triple-agent9.cpp), exact blob 1909b6962be3e56a64280e6fef83954ea1153b19. Compile g++ -O3 -std=c++17 and run with argument 350 (default). Enumerates split orientations, checks both pair memberships and gaps C,M, cyclotomic regularity and no deficient pair, deduplicates distinguished triple witnesses, verifies exact transformed C2 subsets and monoid translations, and checks coefficients through the reciprocal midpoint with signed 128-bit arithmetic (at the enforced C<=1000, even 2^6 binomial(3005,5) is far below 2^127).

C<=350: 1,465 split orientations; 1,220 canonical distinguished triples (272 gcd 1; 948 gcd>1). Branch counts: scaled regular five-core 628; distinct internal matches 336; shared internal + represented internal 78; shared internal + represented M 2; M-only + internal 60; core split pair v internal c 15; core split pair v outside 67; core split c/u internal a/b 15; core split b/v internal a/b 13; both M-only 2; v M-only/u outside 3; u M-only/v outside 1. **714,618 direct coefficient checks, 4,601 exact transformed C2 subset checks, and 399 exact translation checks PASS.** These witness counts are not a full six-weight census and not proof premises. The proof is unbounded, and all transformed lists have been checked analytically. No extra original-solution count.

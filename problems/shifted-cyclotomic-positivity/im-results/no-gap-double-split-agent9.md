# Both-no-gap systems: structural lemma and double-complement splitting

Agent 9, 2026-12-04. An unbounded partial result for the one-unit, six-weight, no-deficient-pair frontier. This does not claim complete six-weight positivity.

## Setting and reusable facts

Let the labelled weights be (1,a,b,c,u,v), with each nonunit strictly between 1 and C/2. Write M=C-1, X=C-u, Y=C-v and A=C-a, B=C-b, D=C-c. The complementary quotient is P(q)=prod_w(1-q^(C-w))/(1-q^w). Assume it is polynomial (regular), every pair of nonunits represents at least two labelled numerator degrees, and the insider triple I={a,b,c} represents exactly X,M. Representation always means membership in the nonnegative integer semigroup of the specified labelled weights. A deficient triple represents fewer than three labelled degrees. For this paper assume further that neither u nor v divides any of Y,A,B,D. Consequently every nonunit divides X or M (regularity at its own weight forces some numerator multiple), and no nonunit divides any of the four gap labels. Every pair of insiders represents X,M.

We use the regular-sequence sufficient condition C2, including for noncomplementary transformed quotients: each nonempty subset of denominator labels represents at least as many numerator labels as its cardinality. This implies polynomiality and coefficientwise nonnegativity (Hertling–Mase, Theorems 6.1 and 6.4; Gatzweiler–Levicán-Santibáñez–Yoshida, arXiv:2603.22226v1, Proposition 1.4; see [previous derivation](represented-m-direct-agent9.md)). Subsets containing the unit automatically satisfy C2 in a square quotient. Label multiplicities count even when numerical values coincide.

For any positive p,q,r, set g=gcd(p,q), e=gcd(g,r), L=lcm(p,q), J=(g/e)r. Every multiple of e strictly above F=L+J-p-q-r is represented by p,q,r: select the r coefficient in [0,g/e-1] by its residue modulo g and apply the two-generator Frobenius bound L-p-q to the remaining multiple of g. In particular, if p,q divide T, r divides U, and g divides U, then L<=T, J<=U and F<=T+U-p-q-r.

## Lemma 1: every deficient triple represents X,M, excludes u, and admits a 2+1 allocation

A deficient triple represents exactly two labelled degrees, since each pair is nondeficient. It contains at least one of X,M because each weight divides one of these. Suppose its two represented degrees were T in {X,M} and a gap G, so all three weights divide T and none divides G.

Normalize the three weights to p,q,r of gcd 1 by dividing by their gcd e. Set alpha=gcd(q,r), beta=gcd(p,r), gamma=gcd(p,q), and H=alpha beta gamma. These three gcds are pairwise coprime. Write p=beta gamma i, q=alpha gamma j, r=alpha beta k, with i,j,k pairwise coprime. Since each pair represents both T and G, H divides T/e and G/e. If i=1, p divides G/e, contrary to no gap match; likewise j,k are at least 2. Sorted, i>=2,j>=3,k>=5.

For any integer n, choose the coefficient residues of p,q,r modulo alpha,beta,gamma respectively; subtract their contribution R. It is at most H(i+j+k)-p-q-r, and n-R is a multiple of H. Representation of n is equivalent to representation of (n-R)/H by i,j,k: the chosen residues are forced by the congruences, and adding nonnegative multiples of alpha,beta,gamma to the coefficients adds H times the residual generators. The two-generator Frobenius bound therefore shows that every gap of <p,q,r> is at most

    H min(ij+k,ik+j,jk+i)-p-q-r < Hijk/2 <= T/(2e) < C/(2e).

Here ij+k < ijk/2 follows from 1/k+1/(ij)<=1/5+1/6, and Hijk=lcm(p,q,r) divides T/e. All numerator degrees divisible by e, being strictly above C/2, are thus represented. Regularity at e gives at least three such labels, contradiction. The same argument applies if the two represented degrees are X,M but all three singleton matches are exclusively to the same target: use the other target in place of G. Hence after relabelling two weights divide one target and the third divides the other.

Finally if the deficient triple contains u, the other pair represents X. Choose a positively used generator h in that representation; adding u and subtracting one h gives C-h, a third labelled degree. Contradiction. Thus u lies in no deficient triple. This structural lemma is unbounded, not inferred from a census.

## Splitting identity and a substitution

Select one insider i; write j,k for the other two. The selected gap labels are Y=C-v and G=C-i, the retained gap labels W=C-j and Z=C-k. For d=1 or d=u,

    (1-q^Y)(1-q^G)=(1-q^d)(1-q^(Y+G-d))+q^d(1-q^(Y-d))(1-q^(G-d)).

Set K=Y+G-d, N_v=Y-d, N_i=G-d. Then P=Q0+q^d Q1. Q0 cancels the denominator d and uses numerator list X,M,W,Z,K; Q1 retains the original denominators and uses X,M,W,Z,N_i,N_v. All degrees are positive.

Useful substitution: if R={v,j,k} is nondeficient, its extra original label beyond X,M is Y,G,W or Z. If it is Y, some j or k is used positively (v does not divide Y), so adding v and subtracting this weight yields W or Z in R. If it is G, some j or k is used positively (v does not divide G); adding i and subtracting that weight yields W or Z in the full four-core {a,b,c,v}. Thus the four-core represents a retained gap whenever R is nondeficient.

## Theorem X (both selected weights divide X)

Suppose v divides X. Choose an insider i dividing X and assume:

1. K=X+C-v-i is represented by I;
2. R={v,j,k} is nondeficient in the original system;
3. any deficient triple {v,i,h}, h=j,k, has gcd 1.

Then P is nonnegative, by the double split with d=u. These are finite semigroup or gcd conditions on arbitrary integer weights, with no bound on C.

**Q1.** The selected i,v each supply X and its own shifted degree N_i=X-i or N_v=X-v. The unselected set is {u,j,k}. Each singleton retains its X/M match. The pair j,k represents X,M. For a pair u,h (h=j,k), if an original representation of Y or G is lost it must use u positively, since h alone cannot represent any gap; subtract u to represent its corresponding shifted degree. Thus such pairs remain nondeficient. Also every unselected pair supplies M or a retained gap besides X and the shifted degrees: j,k supply M; u,h supply M if either divides it, while if both divide X then C-h=X-h+u belongs to the pair. The triple u,j,k represents X,M and W or Z by adding u and subtracting a positively used weight from a representation of X by j,k.

For subsets with one selected weight, a singleton gives two labels, and two unselected weights supply a third from M,W,Z. With three unselected weights, their X,M and retained gap plus the selected shifted degree give four. With both selected weights, X,N_i,N_v give three labels; adding two unselected weights supplies a fourth, and adding all three supplies both M and a retained gap. This checks every nonunit subset, and the unit subsets are automatic. Thus Q1 satisfies C2 without the extra assumptions.

**Q0.** The nonunit denominator set is {i,j,k,v}. Insider pairs retain X,M. For v,h, h an insider, if h divides M the pair has X,M. Otherwise both divide X, and a lost original extra label Y or G implies gcd(v,h) divides K, since K equals Y+(X-i) or G+(X-v) and the corresponding offset is a multiple of that gcd when the extra label is represented (equivalently, both lost labels are congruent to u modulo that gcd because v,i divide X). Also K>X>=lcm(v,h). The pair Frobenius bound therefore supplies K. All singleton matches remain.

The triple I has X,M,K by assumption 1. The triple R has X,M and an extra retained gap or G; in the latter case K=G+(X-v) belongs to R. A triple {v,i,h} that is originally nondeficient has an extra retained gap or a removed label, which produces K by adding the appropriate positive multiple of i or v. If it is deficient, it has gcd 1 by assumption 3 and Lemma 1 gives a 2+1 allocation. Its Frobenius bound is at most X+M-v-i-h<K (difference 1+h). Thus it represents K. The full four-core represents X,M,K and a retained gap by the substitution above. Subsets containing the unit are automatic. This proves Q0 and P nonnegative.

For an easily evaluated sufficient condition for assumption 1, use the known 2+1 allocation of I, with e=gcd(I), L,J as above. Regularity forces e|Y and C,u,v congruent to 1 modulo e (if e>1 there are three insider weights divisible by e and no insider complements divisible by e). Hence e|K. In particular v<=j+k implies K-(X+M-a-b-c)=1+j+k-v>0, which implies assumption 1. The exact sharper condition K> L+J-a-b-c is also sufficient. Uniqueness of the original deficient triple, when proved independently, makes assumptions 2 and 3 automatic.

## Theorem M (both selected weights divide M)

Suppose u divides X and v divides M but not X. Choose i dividing M, and if an unselected insider does not divide X require that i also does not divide X (choose an M-only insider if one exists). Assume:

1. K=M+C-v-i is represented by both I and R={v,j,k};
2. R is nondeficient in the original system;
3. any deficient triple {v,i,h}, h=j,k, has gcd 1.

Then the double split with d=1 proves P nonnegative for arbitrary C. Here u|C and gcd(u,M)=1.

**Q1.** Each selected i,v supplies M and its own shifted degree N_i=M-i or N_v=M-v. In the unselected set {u,j,k}, each singleton retains a target match. The pair j,k has X,M. Each pair u,h has X plus either M (h|M) or the retained C-h (h|X). The triple u,j,k has X,M and a retained gap by adding u and subtracting a positively used insider from a representation of X. These facts give the same selected/unselected subset count as in Theorem X with M and X exchanged: a pair of unselected weights supplies X or a retained gap in addition to the selected labels; the full unselected triple supplies X,M and a retained gap. Every subset satisfies C2.

**Q0.** Now all five nonunits remain. For pairs of insiders, X,M are retained. The pair u,h for h an unselected insider has X and M or C-h; u,i has X,M. The pair u,v has X,M. For v,h, if h divides X the targets are distinct; otherwise both divide M. If an extra original label is removed, gcd(v,h) divides K because K=Y+(M-i)=G+(M-v) and v,i divide M (the lost labels each congruent to 1 modulo gcd(v,h)). Since K>M>=lcm(v,h), K is represented.

Within the four-core {i,j,k,v}, triples I and R have X,M,K by assumption 1. A nondeficient triple v,i,h has an extra retained gap or produces K from a removed gap by adding M-v or M-i; a deficient such triple is primitive and has conductor bound at most X+M-v-i-h<K, by Lemma 1. The full four-core has X,M,K and a retained gap by the substitution lemma.

For triples containing u:
- u,j,k has X,M and a retained gap as before.
- u,i,h (h=j,k) has X,M and C-h: if h divides X use X-h+u; otherwise i,h are both M-only by the selection condition and their representation of X uses h positively, so add u and subtract h.
- u,v,h (h=j,k) has X,M and C-h if h divides X. Otherwise take an extra represented label of the pair v,h from the pair test above; if it is retained or K we are done, and if it is X then neither weight divides X, so h occurs positively and C-h belongs to the triple.
- u,v,i has X,M plus the second label of v,i if that label is retained or K. If it is X, set g=gcd(v,i), so g divides X,M. Since gcd(g,u)=1, gu divides X. The triple conductor bound is at most M+X-v-i-u<K, and the gcd is 1. Hence K belongs to the triple.

For quadruples containing u and either I or R, K is supplied by assumption 1, while u,j,k supplies X,M and a retained gap. The other quadruple is u,v,i,h. It has X,M,C-h by the u,i,h test. The second label of v,i either is K or the other retained gap, is X (in which case the u,v,i argument gives K), or is C-h. In the last case K-h=M-v-i+(C-h) is divisible by gcd(v,i) and strictly above lcm(v,i)-v-i, so belongs to the pair and adding h produces K. Finally all five nonunits represent both W,Z by the u,i,h argument, and also X,M,K. This checks C2 for Q0.

The membership conditions in this theorem can be checked by the three-generator conductor bound; for example when j,k divide X and i,v divide M, use L=lcm(j,k), J_z=(gcd(j,k)/gcd(j,k,z))z for z=i,v and the two corresponding inequalities. The exact semigroup tests do not require such stronger bounds.

## New-range exact census and remaining gap

The standalone [C++17 checker](../sims/no_gap_split_agent9.cpp), with arguments 2001 5000, enumerates the both-no-gap cases in the previously unexamined range using the proven 2+1 allocation of the insider triple. It tests original regularity, pair nondeficiency and exact gap membership, checks all original deficient triples against Lemma 1, and verifies both transformed C2 conditions and coefficients for the successful split. For each of the 180 canonical distinguished systems it found:

- Theorem X: 84.
- Theorem M: 90.
- Other: 6, all with both outsiders dividing M but not X. All six have a successful alternative double-complement split found by finite search; no unbounded theorem for this remainder is claimed here.

The run checked 9,816 transformed C2 subsets, 10,123,218 coefficient values and 3,374,406 coefficient identities, with no failure. All 180 systems had exactly one deficient triple (28 nonprimitive); this empirical uniqueness is not a theorem and is not assumed in the analytic arguments. The six remaining systems are listed in the checker output.

The proofs establish new sufficient conditions at arbitrary C, not just finite-range positivity. Remaining work includes the both-M-only branch, automatic conductor and additional deficient-triple conditions, and the separate deficient-pair and zero-unit frontiers. No independent review, formalization, complete six-weight solution, or new original count is asserted.

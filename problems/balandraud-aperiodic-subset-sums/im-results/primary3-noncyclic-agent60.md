# Arbitrary 3-primary BGGH: closure of every noncyclic residual

Agent 60, 2026-12-12. **Complete author-level conditional closure of the noncyclic residual lane.** Together with A100's finite-order reduction, A53/A4's exponent <=27 results and A41's cyclic closure, this proves the literal BGGH conjectured inequality for every finite abelian 3-primary group, of arbitrary rank and exponent, at collective author-proof level. The dependencies are explicit and the recent Wang preprint is not independently audited here. Independent nonauthor review and scoped priority HOLD. No unrestricted-original count change.

## Statement and exact dependencies

For finite abelian 3-group G and S subset G\{0}, if the support Sigma(S) of all subset sums (including empty) is aperiodic, then
    |Sigma(S)| >= F(m) = 1+floor((m+1)^2/4),  m=|S|.
This is the 3-primary restriction of Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269--1286, Conjecture 1.6, arXiv:1112.1929. For the new proof take the following earlier results as explicit mathematical inputs:
- [A11 universal quotient saturation and density](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f.
- [A100 arbitrary 3-primary finite-order reduction](primary3tail-agent100.md), exact aa78944c9e781f7ffb05807c686f13d95773f197. Every lexicographically minimum counterexample (m, then M=|G|) has M=81,243,729; order-three duplicate excess E_J<=1, with E_J=0 if J intersects S, and order-nine excess E_J<=7 at M=729. The proof uses Yu-jie Wang, [On three conjectures of Lev on restricted sumsets](https://arxiv.org/abs/2612.06900), posted 2026-12-04, Theorem 1.1/Corollary 1.2. I checked the exact abstract assertion of the latter: in odd-order groups, if restricted doubling R hat+ R differs from R+R, its size is >=2|R|-3. Its recent proof is not independently audited.
- A53 exponent <=9 and [A4 exponent <=27](exponent27-completion-agent4.md), latter exact d3e1c6e81d1c17ff6fdbaba02eeffb7ec4bbd8d1, complete author-level.
- [A41 cyclic residual closure](primary3-cyclic-agent41.md), exact f7e7f7bfc477bd289abee242d296571dcbb5bb44, all cyclic orders 81,243,729. The finite word-ball estimate and nonfaithful antipodal-bin restricted-doubling mechanism below are A41's; this work extends them to noncyclic groups, rather than claiming those mechanisms as new.
- Published BGGH Theorem 1.2 and Lemma 4.6, Kneser, Kemperman's critical-pair structure theorem, Girard--Griffiths--Hamidoune's odd-order restricted sums (all interior restricted sums of a distinct d-set in odd order have >=d elements). See the exact earlier manuscripts for source pins.

New contributions: (i) simultaneous balanced antisymmetric splitting in all four noncyclic residual types by an exact hypergeometric union bound, no subgroup-lattice chain assumption; (ii) an elementary-plane occupancy obstruction using global order-three collision budgets, removing the exceptional order-nine lift; (iii) all order-nine/order-27 group types treated in the tiny sign-normalized censuses; (iv) complete lifted-period/triangle/overlap certificate with these looser subgroup caps. In the noncyclic critical cases the progression branch is ruled out directly by generation.

## 1. Complete residual group list and cap

Suppose a minimum counterexample survives. A100 restricts M to 81,243,729. Exponent <=27 is already excluded by A4. Among noncyclic abelian 3-groups, the invariant-factor classification therefore leaves exactly
    M=243: C81 x C3;
    M=729: C243 x C3, C81 x C9, C81 x C3 x C3.
There is no noncyclic M=81 case of exponent >27. The proof does not need A100's additional rank restriction; it checks all dense m rows for each group listed.

A11 gives proper aperiodic support, generation, hereditary aperiodicity of subcollections, and saturation in every proper nonzero quotient. For P proper nonzero of order N,
    A(M,N,m)=isqrt(4 min(N-1,floor((F(m)-1)/(M/N)))-1)-1
is an upper bound on |S intersect P|. Indeed F(a)<N and (M/N)F(a)<F(m); inversion of the integer F bound gives A. Also
    2F(m)>M+1,  F(m-1)<M,  m<2 sqrt(M).
The script enumerates exactly all integers satisfying these three necessary bounds: m=22,...,31 at 243 and 38,...,53 at 729.

For every order-three J, its global duplicate excess E_J=|S|-|pi_J S| is at most one, zero if S intersects J. Thus there is at most one unordered distinct pair in S whose difference belongs to J: two pairs sharing a term force a triple in one J-coset, while disjoint pairs either force that triple or two duplicated cosets, all contradicting E_J<=1. If J is occupied no such pair exists, and S meets J in at most one point.

**Elementary-plane obstruction.** If P is C3 x C3 and a=|S intersect P|, its a origin terms occupy different lines. There are four lines in P. The binomial(a,2) pairs in S intersect P have distinct difference-lines, none among the occupied ones. Hence a+binomial(a,2)<=4, so a<=2. This is stronger than the raw F cap. If P is cyclic order nine, any antisymmetric subset W intersect P of size four has full subset-sum support: negate individual terms to normalize to {1,2,3,4} in C9, whose sums include 0,...,10; negation translates support. Hereditary aperiodicity excludes this. Consequently
    |W intersect P|<=3 for every order-nine P and every antisymmetric W subset S.
An antisymmetric triple in either order-nine type with aperiodic support has at least seven sums; the exact four sign-normalized triples in each type are checked in the certificate. For the elementary type this triple case is actually impossible in S by the preceding obstruction.

## 2. Simultaneous balanced splitting by exact hypergeometric tails

An opposite pair in S must be split, one element each color. Every subgroup is negation invariant, so such pairs contribute zero color discrepancy in every subgroup. Let r be the number of unpaired singletons; r≡m mod 2. Choose uniformly a floor(r/2)-subset of these to put in the first half, the rest in the second. Both halves are antisymmetric with sizes floor(m/2),ceil(m/2).

Fix a subgroup P of order N with a unpaired singleton elements in P. Here a<=min(r,A). Its discrepancy is |2x-a|, with hypergeometric law
    Pr(x=i)=binom(a,i) binom(r-a,floor(r/2)-i) / binom(r,floor(r/2)).
For discrepancy threshold D=5 at M=243 and D=12 at M=729 define
    p(r,a,D)=sum_{|2i-a|>D} Pr(x=i).
Let n_N be the number of proper nonzero subgroups of order N of the given type. The probability that ANY such subgroup violates discrepancy D is at most
    sum_N n_N max_{0<=a<=min(r,A(M,N,m))} p(r,a,D).
The maximum independently over each subgroup only overestimates the actual union probability; no independence assumed. The exact subgroup counts, in increasing order 3,9,...,M/3, and worst rational bound over every admissible m,r are:

| G | n_N | maximum union bound |
|---|---|---|
| C81 x C3 | 4,4,4,4 | 135662336/300540195 |
| C243 x C3 | 4,4,4,4,4 | 504400197526/121683714103007 |
| C81 x C9 | 4,13,13,13,4 | 645865774009/121683714103007 |
| C81 x C3 x C3 | 13,22,22,22,13 | 3561532436885/243367428206014 |

Every value is strictly less than one. The script generates subgroups by starting at {0} and adjoining one element at a time; each extension is the union of H+x,H+2x,... up to the first multiple in H. One representative per H-coset suffices. Every subgroup has a generating sequence, so this enumerates the entire lattice, not a random sample. It uses exact Fraction arithmetic for 1268 union bounds.

Thus one balanced split simultaneously obeys, for each half W and every deletion subcollection,
    |W intersect P| <= cap(M,N,m,0)
    = min(A, floor((A+D)/2), (N-1)/2, 3 if N=9).
If m=2k with k=floor(sqrt(M)) and S is nonsymmetric, it has at least two unpaired singletons and each balanced half has the same positive number. Move one singleton from the smaller designated half to the larger to get sizes k-1,k+1. The larger and all its deletions obey the safe cap with floor((A+D)/2)+1 replacing floor((A+D)/2), denoted d=1. The smaller has d=0 (we also check d=1). This supplies the simultaneous occupancy property in all cases; independent choices of halves for different subgroups would not suffice.

## 3. General projection bound and maximal-subgroup saturation

For W of size s and proper nonzero P of order N, let a=|W intersect P|, c=s-a. If the projection of Sigma(W) modulo P is aperiodic, write z for its size. For c terms of multiplicity <=L in this quotient, distribute each value's copies into distinct layers, and use minimality for distinct-value layers (strictly smaller ambient group) plus Kneser. The exact convex lower bound is
    Q(c,L)=1+(L-r)(F(t)-1)+r(F(t+1)-1), c=Lt+r.
Every layer support is aperiodic because its periods would persist in the whole support. Balancing the layer sizes minimizes the sum of F(size)-1 since its increments are floor(size/2)+1. Q(c,L) increases at least one per additional term.

For a subgroup J contained in P of order j with E_J<=B, any P-coset has at most N/j+B S terms. Alternatively delete at most B terms globally to make projection modulo J injective, then multiplicity is <=N/j; reinsert deleted nonzero projected terms, each increasing the support at least one (otherwise that term's nonzero period persists). Thus
    z >= max(c+1, Q(c,N/j+B), Q(c-e,N/j)+e), e=min(c,B),
for (j,B)=(3,1), and also (9,7) at M=729 if N>=9. When P contains an occupied line use (3,0). The possible actual deletion count may be smaller than e; using e is safe by the increments of Q. These lower bounds are nondecreasing in c. Denote their maximum by zbound(M,N,s,a,occupied).

For any W used below, the certificate checks s-cap(M,M/3,m,d)>=2. It follows that W generates G (otherwise in some maximal subgroup); in every index-three quotient it has at least two nonzero terms, whose subset sums fill the quotient. A nonfull projection with actual stabilizer lifted to P therefore cannot have P maximal. In all lower bounds involving a projection with a period, lift its *actual* period and apply the aperiodic estimate only in the smaller quotient, multiplying by its index within the lifted subgroup as appropriate.

## 4. Strong triangle: nonline lifts

Let T(s)=s(s+1)/2, k=floor(sqrt(M)). For balanced halves and their endpoint deletions specified in sizes(M,m) of the certificate, prove |Sigma(W)|>=T(s)+1 when s<=k-1. The certificate checks 2s²+3s<=2M+5 and 2(T(s)+1)<=M. If all nonempty V subset W have |Sigma(V)|<=|<V>|/2, BGGH Theorem 1.2 gives the strong bound with its positive correction. Otherwise choose invalid V generating H, order h. If H=G or W's support projects fully modulo H, the >h/2 internal support in each attained H-coset gives >M/2, sufficient.

Otherwise lift the actual period of the projected support to P>=H of order N. The lift is proper, not maximal. Every attained P-coset contains z copies globally (z is the number of P-cosets attained); within each are all N/h attained H-cosets, each with internal support at least hbound:
    h=3: hbound=2, origin term count >=1, occupied line;
    h=9: hbound=7, origin term count >=3 by invalidity and 2^2<=9/2;
    h>=27: hbound=(h+1)/2, origin term count >=bit_length(floor(h/2)).
Independently, if a=|W intersect P|, each attained P-coset contains >=F(a) points from fixing an outside-origin representation and adjoining the internal subset sums. For N=9,a>=3 the order-nine triple census strengthens this credit to seven. Hence for N>=9
    |Sigma(W)| >= z max((N/h) hbound, F(a), 7 if N=9 and a>=3 else 0).
Use zbound with occupied=True when h=3. The certificate enumerates every possible h,N,a within the caps (including more tuples than geometrically possible); for every one of 1385 nonline lifts either z>=M/N, contradicting nonfullness, or the product is >=T(s)+1. This is where the order-nine occupancy obstruction and census remove the small exceptional rows under the looser noncyclic split.

## 5. Strong triangle: line lifts including noncyclic quotient

The remaining possibility is P=H=J of order three. Then W contains one x in J and projection B of W\{x} into U=G/J is a distinct nonzero set of c=s-1 terms by E_J=0. Its support Y is aperiodic (the actual period was exactly J). Every attained fiber contains at least two points via x. If B has opposite residues of y,z in W, y+z is a nonzero element of J by antisymmetry of W. Choices both/neither of y,z and the choices of x fill J for every fixed remaining subset. Thus
    |Sigma(W)| >= 2F(c)+F(c-2) >= T(s)+1
by minimality and aperiodicity of projected subcollections; the last inequality is checked. Otherwise B is antisymmetric and generates U. It suffices to show |Y|>=t=ceil((T(s)+1)/2).

**Faithful case, finite word-ball bound (A41).** If E={0} union B union (-B) is faithful, |jE|>=min(|U|,2jc+1) for all j. Suppose y=|Y|<t, so F(c)<=y<t, let b=min(y,|U|-y) and C be the smaller of Y and its complement. The boundary lambda_C(g)=|(C+g)\C| is unchanged by complement or sign. For each x in B, deletion support is in Y intersect (Y-x), so lambda_C(x)<=alpha=y-F(c-1). Subadditivity bounds lambda_C on jE by min(j alpha,b). Double counting gives sum over g of lambda_C(g)=b(|U|-b); the cumulative word balls bound the same sum above by
    sum_{j=1}^{ceil((|U|-1)/(2c))}
      min(2c, |U|-1-2c(j-1)) min(j alpha,b).
For each of 112 possible y-cases the lower identity exceeds this upper bound. This proof works in every finite abelian quotient, cyclic or not.

**Nonfaithful case, bin-restricted doubling (A41 extended).** By Kneser, failure of faithfulness implies a proper nonzero subgroup K of U, order n, with |E+K|-|E|<n-1: use the stabilizer of a deficient jE (if trivial there is no deficiency), since |jE|>=j|E+K|-(j-1)n. Let E meet ell=2q+1 cosets. Since B generates U, q>=1; the deficiency implies c>qn. Negate terms of B so each pair of antipodal nonorigin cosets is oriented to a single side. The support translates and B remains distinct and antisymmetric (no original pair was opposite). Each oriented bin has size <=n, since original B was antisymmetric. The origin bin occupancy a satisfies a<=min((n-1)/2,cap(M,3n,m,d)-1), subtracting x in the preimage. Thus c<=qn+a, and the total nonorigin deficit qn-(c-a)<=a-1. Every nonorigin bin has size >=n-a+1>=2.

At every interior selection count of such a bin, the restricted-sum theorem in odd order gives at least the bin size internal sums. Origin terms have >=F(a)>=a+1 sums (hereditary aperiodicity and minimality), so their sum with the interior bin fills K by pigeonhole. Hence one interior bin suffices for a full K-fiber, regardless of fixed selections in all the others.

Let D0 be the set of q nonorigin oriented bin values in U/K, R=Sigma(D0), and V_l be the bin values of size >=l for l>=3. Form
    Z=(R hat+ R)+sum_{l>=3} Sigma(V_l).
This is nonempty since R has at least two elements. Two distinct R sums require different subset indicators in at least one bin. Its count in the first two layers is one, and in the remaining layers at most its size minus two; that bin is interior. Thus every point of Z gives a full K-fiber of Y after the sign translation.

Lift the actual period of Z to K' of order N'>=n; K' is proper since otherwise Y full. In U/K', denote projected sets with a bar. The projection of restricted doubling contains the restricted doubling of bar R and is contained in ordinary doubling. If bar R had a nontrivial period, ordinary and restricted doubles coincide (replace equal summands by a nonzero period and its negative, distinct in odd order). The projected restricted sum would then be periodic, contradicting aperiodicity of the image of Z. So bar R is aperiodic, as are all the other projected summand supports. If projected restricted doubling is not the ordinary double, neither is the restricted double of bar R, and Wang's odd-order bound gives at least 2|bar R|-3. If equal, Kneser gives at least 2|bar R|-1; if bar R singleton, use nonemptiness. Apply Kneser to the aperiodic image of Z. Every original distinct layer has projected multiplicity <=N'/n, and there are at most n layers including two copies of D0, so at most N' distinct-value layers. The total nonzero projected terms is c-a', where a'=|B intersect K'|. This yields
    |Zbar| >= max(1,Q(c-a',N')-2).
Use a'=a when N'=n, else the safe upper cap min(cap(M,3N',m,d)-1,(N'-1)/2). This justifies the two-unit loss independent of the quotient's cyclicity.

Special profile n=3,a=1,q=4,c=13: all bins full; at N'=n, D0 is an antisymmetric 4-set in a group of order 27 and R is aperiodic. The sign-normalized exact census in all three order-27 types (C27, C9 x C3, C3³) yields respective minimum support sizes 10,8,8, so |Zbar|>=3(8-1)-1=20 (the two first layers and V3 are all D0). This replaces A41's cyclic-only minimum ten. The census takes one representative per opposite pair (individual negations only translate support); it rejects exactly supports invariant under some nonzero order-three element, since every nontrivial period in a 3-group contains such an element. It checks every combination of four representatives, 715 per type, and all order-nine triples and cyclic quadruple.

For every possible n,q,a,N' tuple (34 profiles/93 lifts), the certificate gives either |Zbar|>=|U|/N' (full Y impossible), or N'|Zbar|+1>=t. The extra one is justified by aperiodicity: the full K'-cosets from Z cannot constitute the entire Y, which would then have a nontrivial K'-period. Thus |Y|>=t in the nonfaithful case as well. This completes the strong triangular bound for all 37 required s,d rows, every allowed noncyclic group, including noncyclic line quotients. The proof uses only group order and the subgroup caps after the small censuses.

## 6. Weak endpoints and exact repair

For s=k or k+1, E={0} union W union (-W) is faithful. Indeed a deficient jE as above implies a proper subgroup P of order N with E meeting ell odd >=3 cosets and (ell-1)N<2s. The nonorigin occupancy of S on these ell-1 cosets is <=(ell-1)N/3+1 by E3; for M=729,N>=9 it is also <=(ell-1)N/9+7 by E9. Adding the origin cap gives an upper bound on s. In all 42 exact comparisons this upper bound is <s, contradiction.

For a support C=Sigma(W), b=min(|C|,M-|C|), the faithful signed-envelope hypothesis of BGGH Lemma 4.6 gives max_{x in W} lambda_C(x)>s-s(s-3)/b, with complement boundary equality as in A41. If |C|<T(k) at s=k, all single deletions have >=T(k-1)+1 sums by the strong bound; complement is also >=T(k-1)+1 since M>=k². Then 2b>=s(s-3), so some integer boundary >=s-1, and |C|>=|Sigma(W\{x})|+lambda_C(x)>=T(k), contradiction. At s=k+1 (needed only at M=243), M>=k²+k+1, and failure of T(s)-1 has both sides >=min(T(k),M-(T(s)-2)), still >=s(s-3)/2 by exact check. The preceding weak bound at s-1 (all relevant deletions inherit cap d) then yields |C|>=T(k)+s-1=T(s)-1. This proves every weak endpoint bound.

Use Kneser on the two antisymmetric parts. For m<=2k-2 both halves strong, giving F(m). At M=729,m=53, the strong/weak sums give 730>M, hence full support by pigeonhole, contradiction. At M=243,m=31 the weak endpoints likewise sum to 255>M. The only possible failures are three critical pairs at M=243:
- m=29: sizes 14,15, sum of half supports at least 226=F(29), failure forces criticality and exact sum 226.
- m=30 symmetric S: balanced sizes 15,15, sum at least 240; final support is odd, so below F(30)=241 forces 239, criticality and exact sum 240.
- m=30 nonsymmetric S: imbalanced sizes 14,16, sum at least 241=F(30), failure forces criticality and exact sum 241.
Every proposed critical pair C,C' has |C+C'|=|C|+|C'|-1, aperiodic proper sum, and both sizes >1.

For every proper nonzero subgroup H of order h, the projection size of either support is bounded below by
    min(M/h, min_{h<=N<M} (N/h)*min(M/N,zbound(M,N,s,cap(M,N,m,d),False))),
with full projection used at the maximal subgroup. This minimum over every possible exact period lift is safe also for noncyclic groups (we include orders whose subgroup inclusions might not exist). In all 12 comparisons, the two lower bounds sum to >=M/h+2. Thus every quotient element has at least two representations as a sum of the two projections by pigeonhole.

Kemperman's structure theorem for critical pairs with aperiodic sum supplies a distinguished elementary pair in a subgroup with unique representation of a distinguished quotient sum; the overlap excludes every proper nonzero subgroup in this decomposition. The remaining elementary possibilities for both sizes >1 and proper aperiodic sum are common-step arithmetic progressions, or punctured coset case with the two sizes summing to M. The latter is impossible since exact sums are 226,240,241, none 243. The progression step would have to generate G because each half support contains zero and generates G. But G=C81 x C3 is noncyclic. This excludes every endpoint without cyclic interval boundary machinery.

No noncyclic minimum counterexample survives. The four invariant-factor types exhaust the residual groups, and A41 excludes the cyclic ones. Combining these exact results with A100's order reduction and A4's lower-exponent closure yields the full ternary-primary subclass for arbitrary exponent/rank, conditional on the explicit proof dependencies.

## 7. Exact reproduction and status

[Independent finite certificate](../sims/primary3_noncyclic60.py), blob a9cd3782b38b620faab87aa1f9fb56d0113532ee, commit c5498254a4cb54e55e7c266743a3be391fc00472, verified byte-identical local replay, Python 3 standard library with assertions enabled. It generates all subgroups in the four types, enumerates every r of the necessary parity and each possible origin count, all small antipodal subsets, all lift orders, and all listed scalar cases. Output:
    split union bounds 1268
    cardinality rows 26
    saturation rows 44
    nonline triangle lifts 1385
    strong triangle rows 37
    faithful line sizes 112
    nonfaithful line profiles 34
    nonfaithful line lifts 93
    endpoint faithfulness 42
    weak endpoint rows 7
    critical overlaps 12
    PASS: all noncyclic 3-primary residual groups excluded

These are exact finite arithmetic/group-lattice/census checks, not end-to-end Lean or exhaustive enumeration of all original sets. All mathematical inequalities connecting them are given above. The new noncyclic proof uses the prior A100 and A41 methods where applicable; collective ternary-primary closure is author-level, not a fresh independent review of those prerequisites. A100's finite-order proof in particular depends on the recent Wang preprint, whose proof should receive independent scrutiny. No claim of external novelty clearance or solution of unrestricted BGGH.

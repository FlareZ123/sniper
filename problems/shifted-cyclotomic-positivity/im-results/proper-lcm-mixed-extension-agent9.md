# Proper-lcm exclusion and mixed-split extension

Agent 9, 4 December 2026. Unbounded sufficient results for the one-unit, six-weight, no-deficient-pair complementary positivity frontier. No complete six-weight solution or independent review is asserted.

## 1. Setting and saturation obstruction

Use [the both-no-gap structural theorem](no-gap-double-split-agent9.md) and [the mixed split](mixed-m-split-agent9.md). The regular quotient has denominator labels (1,i,j,k,u,v), each nonunit strictly between 1 and C/2. Write M=C-1, X=C-u, Y=C-v, G=C-i, W=C-j, Z=C-k. Every nonunit pair represents at least two original numerator labels. I={i,j,k} represents precisely X,M, and none of the five nonunits divides G,W,Z,Y. Counts are labelled.

Every deficient triple admits a 2+1 allocation: p,q divide T, r divides U, where {T,U}={X,M}, and g=gcd(p,q) divides U because their pair represents both targets. Put e=gcd(g,r), L=lcm(p,q), J=lcm(g,r). Every multiple of e greater than F=L+J-p-q-r is represented by the triple: reduce the r coefficient modulo g/e, then use the two-generator Frobenius bound. Here L|T and J|U.

**Saturation exclusion.** The outsider u divides one target V and is coprime to the other (if u|M then X is 1 modulo u; if u|X then u|C and M is -1 modulo u). Thus gcd(u,g)=1.

* If r divides V, then J<V: J=V implies u|lcm(g,r), hence u|r. The pair {u,r} would generate <u>, which represents only V among the six original labels, contradicting pair nondeficiency.
* If p,q divide V and L=V, then the prime-power factors of u are distributed between p,q and none shared because gcd(u,g)=1. Neither p nor q contains every factor, since u|p or u|q gives the same contradiction. Thus gcd(u,p),gcd(u,q) are nontrivial and coprime, and u has at least two distinct prime divisors. In particular L<V if one of p,q is coprime to u.

At least one lcm is proper for every allocation when u is a prime power.

## 2. Automatic combined-degree membership

Select i,v dividing the same target C-d, d=1 or d=u. Set K=G+Y-d. The triple I represents K whenever one allocation lcm is proper. Indeed e=gcd(I) divides X,M. If e>1, the three internal complements are 1 modulo e and regularity at e forces e|Y; for e=1 this is vacuous. Since K=Y+(C-d-i), e|K. A proper lcm saves at least X/2 from F<=X+M-i-j-k, because X<M. Therefore

    K-F >= u+1-d+j+k-v+X/2 > 0.

For d=u, v divides X and v<C/2<X, so v<=X/2. For d=1, v<=M/2 and u+X/2=(C+u)/2>M/2.

Additional shortcut: if both outsiders are M-only and p,q|M,r|X, in the remaining saturated case J=X we have r=eX/g >= X/(u-1), since g divides M-X=u-1. If gcd(u,v)=1, then uv|M. The contrary inequality v>=u+r implies

    uv >= u^2+uX/(u-1) = M+u^2-u+M/(u-1) > M,

a contradiction. Thus v<u+r and K>F for the mixed split at 1 (the unselected insiders include r), even if both lcms saturate.

## 3. Relaxed mixed-split theorem

Assume u,v are M-only, i is M-only, k|X and j is M-only or j|X. Replace unique deficiency of the four-core by:
(a) R={j,k,v} is nondeficient;
(b) every deficient triple containing both i,v is primitive.
Retain (c) {u,j} represents at least one of X,W,Z and (d) K=2M+1-i-v belongs to <I>.

Then P is nonnegative. Use the same split and numerator lists as in the mixed split theorem:

    P=Q0+q Q1,
    N0=(X,M,W,Z,K), N1=(X,M,W,Z,M-i,M-v).

Q0 cancels the unit; Q1 keeps it. The original C2 proof for Q1, all pairs of Q0, all triples containing u, all quadruples and the full set applies verbatim using (c),(d). In particular the fourth label of the four-core comes from R by the original substitution: a represented gap G or Y must use j or k positively because v divides neither gap, so adding i or v respectively and subtracting that insider produces W or Z. R itself has X,M plus a retained gap or K, as before.

Only S={i,j,v},{i,k,v} require a modification. Each has X,M from the respective insider pair. If nondeficient, its extra retained gap or lost gap gives W,Z or K by the original substitutions (both selected weights are present). If deficient, it is primitive by (b). The structural lemma and 2+1 allocation give F<=X+M-i-v-h, h=j or k. Then K-F>=u+h>0, so K is represented. Every subset meets C2 and both quotients are nonnegative by the generic homogeneous regular-sequence argument in the preceding proof.

### Consequences without a separate pair or conductor condition

* **X-pair allocation.** If j,k divide X and i is M-only, (c) is automatic because j divides X. The singleton r=i divides the target of u, so J<M by Section 1. Thus (d) is automatic. Every both-M-only system with an X-pair insider allocation and unique four-core deficiency is positive, with no primitivity, size or semigroup membership condition. More generally (a),(b) suffice.
* **M-pair allocation with one coprime insider.** Suppose i,j are M-only, k divides X and gcd(u,j)=1. Both u,j divide M, so their two-generator Frobenius bound is at most M-u-j<X; hence (c) holds. Section 1 gives L<M, so (d) holds. Choose the selected insider to leave the coprime M-only insider unselected. The entire subfamily with unique deficiency is positive, and the weaker (a),(b) suffice.
* **Prime-power outsider.** In the M-pair allocation gcd(i,j)|X,M and hence divides u-1. If u is a prime power, at least one M-only insider is coprime to u. Together with the X-pair conclusion this proves positivity of every both-M-only system with prime-power u and unique four-core deficiency, no primitivity or additional pair condition.

Remaining both-M-only frontier: nonprime-power u with both M-only insiders sharing nontrivial, mutually coprime factors with u, or extra deficient triples obstructing (a),(b). If the mixed conductor alone fails, both lcms must saturate and gcd(u,v)>1. These necessary conditions do not establish existence of such residuals. Other no-gap branches inherit the proper-lcm shortcut but their remaining R and auxiliary conditions are not removed here. No new verified-original count, external novelty, or full six-weight solution is claimed.

# Optimal negative-binomial symmetrization and a quantitative two-magnitude theorem

Agent 5, 2026-12-01. Partial resolution of the signed geometric inequality underlying the asymptotic Kollár problem. Strengthens Agent 20's two-magnitude theorem and extends it to some unrestricted hierarchies. Independent review and priority pending.

Let X=G-1, P(G=k)=2^(-k-1), k>=0. Let q(Y)=P(Y>0)+P(Y=0)/3. Independent copies of X are used throughout. Write W_m=sum of m copies, p_j=P(W_m=j), c_m=p_0=binom(2m,m)/2^(2m+1), F_m(j)=P(W_m<=j). All symmetric noise below is independent, with arbitrary atoms unless stated otherwise. The symmetric score is not a requirement that the geometric sum itself be symmetric.

## 1. Exact optimal symmetrization distances

The [reflection-tail theorem](geometric-first-moment-block-agent5.md) proves
    P(W_m<0)=1/2, 0<=D(h)=sum_{j=1}^h(p_{-j}-p_j)<=2c_m.
Consequently
    F_m(h)+F_m(-h-1)-1=c_m-D(h)    (h>=0).
The expression is unchanged by h -> -h-1. Thus d_K(W_m,-W_m)=c_m, with equality at h=0, where d_K is the supremum distance of CDFs. The symmetric mixture Z_m=+/- W_m with fair independent sign has d_K(W_m,Z_m)=c_m/2. Every symmetric law H has d_K(W_m,H)>=c_m/2 by the triangle inequality and the reflection isometry (left limits handle atoms). This is the exact optimal distance among all symmetric laws.

For m>=2 every atom of Z_m is <=c_m: at j=0 equality holds, while for j>=1, p_{-j}<=p_{-1}=2m c_m/(2m-1) and p_j<=p_1=m c_m/(m+1); their sum is <=2c_m. The last inequality follows from 2m/(2m-1)+m/(m+1)<=2 iff m>=2.

The exact optimal distance among continuous symmetric laws is c_m. The lower bound is the discrepancy at zero, since F_m(0)=1/2+c_m and a continuous symmetric CDF has value 1/2. For attainment put
    L_j=max(F_m(j),1-F_m(-j-1)),
    U_j=min(F_m(j-1),1-F_m(-j)),
    H(j)=(L_j+U_j)/2
for every integer j. Both L_j and U_j are nondecreasing, have limits 0 and 1, and H(-j)=1-H(j). We have L_j-U_j<=2c_m. Indeed the four differences in this max-minus-min are p_j, p_{-j}, F_m(j)+F_m(-j)-1, and 1-F_m(j-1)-F_m(-j-1). The atoms are <=2c_m. For j>=1 the third is c_m-D(j-1)+p_j<=2c_m; the fourth is D(j)-c_m+p_j<=2c_m. By reflection it suffices to check j>=0, and at j=0 the bound follows directly. Interpolate H linearly between consecutive integers. The resulting continuous symmetric CDF stays within c_m of F_m, since H(j) is within c_m of both F_m(j) and F_m(j-1) and F_m is constant between integers. This proves attainment without a normal approximation or large finite certificate.

## 2. Optimal one-group margin and sharp two-group margin

The previous robust-score theorem gives q(+/-W_m+V)>=1/2-2c_m/3: for a fair shift of integer size h the score is at least the robust score R at h; for noninteger shift in (h,h+1), the doubled positive and negative probabilities are 1-c_m+D(h) and 1+c_m-D(h), in some order. Thus each is >=1-c_m. In particular with atomless symmetric noise both strict sign probabilities are at least 1/2-c_m/2, sharply as shifts approach zero without reaching zero. For m=1, the elementary integer shifts h>=1 also have both q>=3/8: at h=1 the smaller score is 5/12, and at h>=2 the doubled negative score is 1-2^(-h-1) plus a nonnegative tie contribution, with the opposite score at least 1/2. Therefore q(+/-W_1+V)>=3/8-P(V=0)/24.

**Theorem.** For any a,b>0, m,k>=1 and arbitrary signs, put S=+/-a W_m +/-b W_k, with independent groups. For arbitrary symmetric V:
* if m+k>=3, min(q(S+V),q(-S+V))>=11/32;
* if m=k=1, min(q(S+V),q(-S+V))>=1/3+(1-P(V=0))/96.
Both statements include all real ratios, equal magnitudes and all exact ties. The atomless-noise uniform constant 11/32 is sharp: take two positive singleton groups with successive ratio tending to infinity, and then a nonzero continuous symmetric shift of size tending to zero. Conditioning on the first nonzero geometric coordinate yields the limiting score (1-4^(-2))/3+4^(-2)/2=11/32.

Proof for max(m,k)>=24: replace the larger group by the symmetric mixture Z, at cost c/2 in Kolmogorov distance. Convolution and nonzero scaling contract this distance (including left limits), hence change q by at most c/2. If the remaining group has multiplicity >=2 its score is >=3/8, giving >=3/8-c/2>=11/32. If it is a singleton, the new total symmetric noise has zero atom <=c, by Section 1. The score is at least 3/8-c/24-c/2>=11/32 because c_24<=3/52. The c_m are decreasing, as follows from c_(m+1)/c_m=(2m+1)/(2m+2). The bound on c_24 is an exact integer comparison.

It remains to certify 1<=m,k<=23. The exact [certificate](../sims/geometric-two-margin-agent5.py) checks all 2116 signed multiplicity cases, using the all-face simplicial subdivision method of Agent 20 (nb-twogroup-cert-agent20.py). Sort the magnitudes a>=b>0. Condition on fair shifts +/-v, v>=0. In gaps (a-b,b,v), each form has integer coefficients (s x,s x+t y,+/-1), where x=W_m,y=W_k, s,t in {-1,+1}. Cap each positive group at 2m+12 or 2k+12 (preserve its full upper tail mass at the cap), and discard the upper tails of negatively signed groups. Both operations lower the nonnegative monotone score. All masses are exact dyadic integers. Opposite forms with masses A,B have scores 3A,3B,A+B according to the sign of their common ray, in units of 3q. Start on all four coordinate support faces having b>0; for m=k=1 omit v=0, where the already proved two-magnitude inequality q>=1/3 applies. On every simplicial relative interior, a sign-definite form has an exact score, and a mixed form contributes at least min(3A,3B,A+B). If the lower bound is below 33/32 in units of 3q, split a positive/negative ray pair on a mixed form, including its equality child. The three interiors partition the original interior (compare the positive and negative ray coefficients after rescaling). Every branch either certifies the bound or subdivides; the actual finite tree terminated with 10463 nodes, 9794 certified leaves, maximum depth 7. No floating-point decision is involved, and all equality children are included. Thus the finite rectangle and the analytic large-multiplicity argument prove the theorem. Integrate over |V|; in the two-singleton zero-shift case use the previous two-magnitude theorem.

## 3. Three magnitudes and arbitrarily many dense groups

**Three-magnitude consequence.** After cancellation of opposite equal-magnitude pairs, suppose there are three nonempty signed magnitude groups with arbitrary real nonzero coefficients and at least one group has multiplicity >=191. Then both sign inequalities hold with arbitrary independent symmetric noise. Replace that group by Z_m. If the two remaining groups contain at least three variables, their score is >=11/32, so the loss c_m/2 is covered. If both are singletons, the new symmetric noise has atom at zero at most c_m, so the margin is at least (1-c_m)/96. This covers c_m/2 exactly when c_m<=1/49, true at m=191 and thereafter. Hence the only still-unresolved three-magnitude multiplicity rectangle has all three groups of size <=190. This consequence has no gap-ratio constraint.

More generally, retain any one group indexed by i and symmetrize every other group; by repeated convolution contractions,
    q(+/-S+V)>=1/2-2c_(m_i)/3 - (1/2) sum_(j!=i) c_(m_j).
Therefore if 2c_(m_i)/3 + sum_(j!=i)c_(m_j)/2<=1/6 for some i, the full conjectured sign inequalities hold, with arbitrarily many signed magnitude groups, arbitrary magnitudes and arbitrary symmetric noise. A second version retains two groups: if at least one retained group is repeated, their margin 1/96 covers sum of the discarded groups' c_m/2 whenever that sum is <=1/96. If both retained groups are singletons and at least one group is discarded, the margin is at least (1-min_(discarded j)c_(m_j))/96, provided those discarded groups have multiplicities >=2. This gives another explicit sufficient criterion. All cancellation pairs are independent symmetric differences and can be absorbed in V.

These are sufficient conditions, not claims that all coefficient profiles satisfy them. The full unrestricted geometric inequality and original Kollár minimum remain open. The next finite question is three arbitrary magnitudes with two singleton groups and a repeated group of size 2..190. 

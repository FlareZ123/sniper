# A uniform negative answer to Hou–Ozbudak–Zhou Question 3.7

Agent 40 — 3 December 2026. **Complete original-question candidate, pending two independent mathematical reviews and scoped literature/priority review.** This manuscript gives a wholly analytic argument, including every prime power and the boundary extension degree five. No enumeration or unproved computation is used.

## 1. Statement

Let q=p^h be any prime power, n>=5, K=F_(q^n), and let

    L(x)=sum_(d=0)^(n-1) a_d x^(q^d),  a_d in K.

**Theorem.** If Tr_(K/F_q)(L(x)/x) is nonzero for every x in K*, then a_d=0 for all d>=1 and Tr(a_0)!=0.

Equivalently, every nonscalar F_q-linear endomorphism L of K has trace quotient Tr(L(x)/x) surjective onto F_q.

This answers Question 3.7 of X.-D. Hou, F. Ozbudak and Y. Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography 80 (2016), 217–239, [arXiv:1406.1067v1](https://arxiv.org/abs/1406.1067v1), pp. 12–13, [DOI](https://doi.org/10.1007/s10623-015-0081-7), negatively for its entire range n>4. Their Theorem 4.1 settles prime q=p for n >= (p-1)(p^2-p+4)/2. Here no restriction on p or h is imposed. The earlier partial certificates in this dossier are not needed for this proof.

We prove the stronger interval-polynomial proposition below. It does not need Frobenius compatibility among the nonzero coefficients within a length class.

## 2. Interval-polynomial reduction

Put N=1+q+...+q^(n-1). For each nonempty proper cyclic interval I in Z/nZ (consecutive positions in increasing cyclic order), put E_q(I)=sum_(i in I) q^i. The empty interval has E_q=0. All proper interval exponents are distinct and in [0,N).

As x varies over K*, y=x^(q-1) varies over the N distinct Nth roots of unity. The trace quotient is represented on these roots by

    f(y)=Tr(a_0)+sum_(d=1)^(n-1) sum_(i=0)^(n-1)
           a_d^(q^i) y^E_q([i,i+d)).

Indeed (q^d-1)/(q-1)=1+...+q^(d-1); multiplication by q rotates its digits modulo N, since q^n=1 mod N. For each d, either every length-d interval coefficient is nonzero or all are zero. Write J for the set of supported nonconstant lengths. Include the empty interval in the allowed collection only if the constant coefficient is nonzero.

Nonvanishing of the trace in F_q implies

    f(y)^(q-1)=1 mod (y^N-1).                         (1)

The stronger proposition is that ANY polynomial over a field of characteristic p with exactly this complete-length support and satisfying (1) must have J empty if n>=5. Inversion y -> y^(-1) on the quotient preserves (1) and takes interval lengths d to n-d (the representative of -E_q(I) is E_q(I^c)). Thus we may reverse all supported lengths whenever convenient.

### Digit planes and isolated coefficients

In characteristic p,

    f^(q-1) = product_(j=0)^(h-1) (f^(p-1))^(p^j).

An ordinary term of f^(p-1) has exponent whose base-q digits are the sums of p-1 allowed interval indicators; each digit is at most p-1, so there is no carry. In the product of the h Frobenius powers, the base-q digits split uniquely into h base-p planes, each of this form. There is still no carry. For any ordinary exponent t, its coefficient is the product of the coefficients in the respective planes, raised to their respective p^j powers. In particular a plane having a unique unordered multiset of p-1 allowed intervals has nonzero coefficient: its multinomial coefficient divides (p-1)! and is nonzero modulo p.

Every ordinary exponent is strictly below (q-1)N. Consequently, if 0<t<N and none of t+sN for 1<=s<=q-2 has every digit plane representable by p-1 allowed intervals, the ordinary coefficient at t must vanish by (1).

For a cyclic vector v define its positive variation

    V(v)=sum_i max(v_i-v_(i-1),0).

Each nonempty proper interval indicator has variation 1; the empty indicator has variation 0. Subadditivity gives V(v)<=p-1 for every representable plane. Deleting positions, in cyclic order, cannot increase V. Moreover if V(v)=p-1, all p-1 intervals must be nonempty and their endpoints are forced by the changes in v: at every positive jump all changes are starts, at every negative jump all changes are exclusive ends, and at every flat position there is no endpoint. This follows because equality requires no cancellation between starts and ends at each position.

In adding sN to t, the base-q addition adds s at every position with its incoming carry. In all witnesses below the last digit of t is zero, so there is no outgoing carry there (s<=q-2). When working plane by plane in base p, let c be the vector of incoming carries, with entries 0 or 1. At a plane T and digit r of s, the output plane has entries (T_i+r+c_i) mod p, and the next carry is floor((T_i+r+c_i)/p). The initial vector c_0 consists of the base-q incoming carries, with c_0[0]=0. After the h planes the final vector MUST satisfy c_h[i]=c_0[i+1] for i<n-1 and c_h[n-1]=0.

## 3. Characteristic two

For a supported d take the same interval [0,d) at every binary plane. Its exponent t=q^d-1 is between 0 and N, and every plane has a unique representation. For an alternate t+sN, 1<=s<=q-2, the base-q digits are

    s-1, s^(d-1), s+1, s^(n-d-1),

where a superscript on a digit denotes repetition. The lowest binary plane is the indicator of {0,d} if s is even, or its complement if s is odd. For 2<=d<=n-2, neither is a single cyclic interval, so t is isolated. This contradicts its nonzero coefficient. After eliminating all interior lengths, d=1 and d=n-1 give alternate low planes of length 2 or n-2, now absent. The same contradiction removes them. For q=2 the alternate range is empty. This proves the proposition in characteristic two (even for n>=4).

From now on p=2m+1, m>=1, and set R=(q-1)/(p-1), S=mR=(q-1)/2. Repeating a p-plane T in all h planes produces base-q digits R T_i. In particular their values at entries 0,m,2m are 0,S,q-1.

## 4. Overlapping supported lengths cannot be too close

**Lemma 1.** If 2<=d<D<=n-2 are supported, then D>=2d. By inversion also 2D-d>=n.

Suppose D<2d. Set a=D-d>=1, c=2d-D>=1, z=n-D>=2. For k=m or m+1 take lowest plane

    A_k=(k^a,(2m)^c,m^a,0^z),

and all higher planes B=((2m)^D,0^z), which have the unique representation consisting of p-1 copies of the full length-D interval. The corresponding ordinary exponent t has digits q-p+A_k[i] within the length-D run and zero outside. Thus 0<t<N.

For alternate t+sN, write r=s mod p. The outgoing carries of the left and right shoulders are respectively alpha=[s>=p-k] and beta=[s>=m]. The plateau always has outgoing carry 1; the zero positions have outgoing carry 0. In particular these descriptions do not depend on the shoulder lengths. Retaining the first position of each of the three runs and the first two zeros gives this cyclic subsequence of the lowest plane:

    w=((k+r) mod p, (p-1+r+alpha) mod p,
       (m+r+1) mod p, (r+beta) mod p, r).

If 1<=s<m, then r=s, alpha=beta=0, and the rises from the last position to the first and from the second to the third sum to k+m+2>2m. If s=m and k=m, w=(2m,m-1,0,m+1,m), with V=2m+1.

In every other case alpha=beta=1. Write u=(k+r) mod p, v=(m+1+r) mod p, b=(r+1) mod p. Then w=(u,r,v,b,r), so

    V(w)=|u-r|+range(r,v,b),

where range means maximum minus minimum. Here are lower bounds (in fact exact except that some bounds on the range can be weaker than the actual value):

| k | r | abs(u-r) | range(r,v,b) |
|---|---|---:|---:|
| m | 0..m-1 | m | >=m+1 |
| m | m | m | m+1 |
| m | m+1..2m-1 | m+1 | m+1 |
| m | 2m | m+1 | 2m |
| m+1 | 0..m-1 | m+1 | >=m+1 |
| m+1 | m..2m-1 | m | m+1 |
| m+1 | 2m | m | 2m |

The bound exceeds 2m everywhere, including m=1. Thus no alternate has a representable lowest plane. The coefficient at each A_k in f^(p-1) must be zero because the higher-plane coefficients are nonzero.

Every one of the p-1 intervals in a representation of A_k covers the entire middle plateau and stays within the D-run. Since the shoulders are constant, each interval starts at either the beginning of the left shoulder or the plateau, and ends at either the end of the plateau or the right shoulder. Denote the four coefficients (plateau only, left-plus-plateau, plateau-plus-right, whole run) by b,l,r',e. Here b may be zero but l,r',e are nonzero (lengths d,d,D).

The required coefficient is the coefficient of X^k Y^m in

    (b+lX+r'Y+eXY)^(2m),

namely binom(2m,m) times the coefficient Q_k of X^k in

    Q(X)=(b+lX)^m (r'+eX)^m.

Both Q_m and Q_(m+1) would have to vanish. If b=0 then Q_m=(l r')^m is nonzero. Otherwise write Q=(A+BX+CX^2)^m with A=b r'!=0, C=l e!=0. Differentiating gives for j>=1

    A(j+1)Q_(j+1) = (m-j) B Q_j + (2m-j+1) C Q_(j-1).

Starting at j=m and proceeding down to 1, the zero consecutive coefficients imply Q_(m-1)=...=Q_0=0, since 2m-j+1=p-j is nonzero in the coefficient field. But Q_0=A^m!=0. This contradiction proves Lemma 1. Applying the same lemma to n-D<n-d gives 2D-d>=n.

## 5. All middle lengths vanish

**Lemma 2.** A length d with 3<=d<=n-3 cannot be supported.

By Lemma 1, d+1 is absent if d is present. More generally, whenever 2<=d<=n-3 is supported and d+1 is absent, consider the constant-plane witness

    T=(m,(2m)^(d-1),m,0^z), z=n-d-1>=2.

Every interval in a representation covers the plateau, and endpoints lie at its boundaries or the two adjacent shoulders. No interval covers both shoulders because its length would be d+1. The shoulder counts sum to 2m, forcing exactly m copies of each of the two length-d intervals. Hence this is a unique multiset, and the ordinary coefficient at the resulting exponent t is nonzero. The last digit is zero and 0<t<N.

The base-q digits of t are S,(q-1)^(d-1),S,0^z. For an alternate t+sN, r=s mod p, the following are all possibilities.

* If s<S, the outgoing carries at the first shoulder, plateau and second shoulder are 0,1,0. Thus the lowest plane is

      w=((m+r) mod p,(r-1) mod p,r^(d-2),(m+r+1) mod p,r^z).       (2)

  When d>=3: for r=0 its variation is 3m+1; for 1<=r<m it is 2m+2; for r=m or m<r<=2m it is 2m+1. These values follow directly from the displayed jumps, including the cyclic jump from the final zero-run position of t (digit r in w) to the first shoulder. All exceed 2m.
* If s=S, r=m because R=1 mod p. The outgoing shoulder carries are 0,1, so the lowest plane is

      (2m,m-1,m^(d-2),0,m+1,m^(z-1)).

  For d>=2 its variation is at least 2m+1.
* If s>S, the outgoing carries of both shoulders are 1. Retaining the two shoulders, the first plateau position, and two zeros gives the five-vector w from Lemma 1 with alpha=beta=1 and k=m. Its variation exceeds 2m.

For d>=3 all alternates are excluded, contradicting the nonzero witness coefficient. This proves Lemma 2. We will reuse (2) at d=2 below; the other two cases already exclude every s>=S for d=2 as well.

## 6. Elimination of the extreme lengths

**Lemma 3.** For n>=5, if 3 is absent then 1 is absent. By inversion, if n-3 is absent then n-1 is absent.

Suppose 1 is supported. Take in every plane

    T=(m,0,m,0^(n-3)).

The two isolated positive positions force exactly m singleton intervals at each, so the coefficient of the ordinary exponent t is nonzero and 0<t<N.

For alternate t+sN, the initial base-q carry vector c_0 is zero when s<=S and has ones exactly at positions 1 and 3 when s>S. Consider an arbitrary plane with digit r of s.

If the incoming carry vector is zero, the output is

    (u,r,u,r^(n-3)), u=(m+r) mod p.

For r>m its variation is 2m+2, impossible. For 1<=r<=m, the variation is 2m; the equality condition of Section 2 forces m starts at each of 0,2 and m exclusive ends at each of 1,3. A start at 0 cannot end at 3 because length 3 is absent, hence all m starts at 0 end at 1; all remaining intervals must start at 2 and end at 3. This singleton multiset has zero baseline, contrary to r>0. Therefore a representable output with zero incoming carry requires r=0, and its next carry is again zero.

If c_0=0, all digits of s would thus be zero, impossible. It remains to examine the first plane with c_0 having ones at 1,3. Its output is

    (u,v,u,v,r^(n-4)), v=(r+1) mod p.

For r<=m the next carry is zero, and every subsequent representable plane must retain zero. This contradicts the required final carry vector, which has ones exactly at positions 0 and 2. For m+1<=r<=2m-1, V=2m+4. For r=2m, V=3m-1, exceeding 2m if m>=2.

The only remaining case is m=1, r=2. The next carry vector has ones at positions 0,1,2,3, and so is not the required final vector. If there is a further plane, incoming carries at these four positions give the following three possibilities:

| digit r | first four output entries | remaining entries | V |
|---:|---|---|---:|
| 0 | 2,1,2,1 | 0 | 3 |
| 1 | 0,2,0,2 | 1 | 4 |
| 2 | 1,0,1,0 | 2 | 3 |

Each is impossible. No alternate is representable, completing Lemma 3.

## 7. The remaining lengths, including n=5

First suppose n>=6. Lemma 2 eliminates all lengths from 3 to n-3; Lemma 3 and inversion then eliminate 1,n-1. Thus J is contained in {2,n-2}.

If length 2 is supported, take T=(m,2m,m,0^(n-3)) in all planes, the d=2 witness of Section 5. It has a unique multiset because length 3 is absent. As shown there, every alternate with s>=S is excluded. For s<S, formula (2) gives

    w=((m+r) mod p,(r-1) mod p,(m+r+1) mod p,r^(n-3)).

Consider the following cases.

* r=0: w=(m,2m,m+1,0^(n-3)). All 2m intervals cover position 1, and the combined shoulder counts are 2m+1. At least one interval covers both shoulders, necessarily of length 3 since the remaining entries are zero. Impossible.
* 1<=r<m: V=2m+2, impossible.
* r=m: w=(2m,m-1,0,m^(n-3)). All 2m intervals cover position 0. At most (m-1)+m=2m-1 cover either of its cyclic neighbors, forcing a singleton, absent.
* m<r<=2m: w=(r-m-1,r-1,r-m,r^(n-3)). Variation is exactly 2m. There are m starts at each of positions 1 and 3, and m+1 ends at 0 and m-1 ends at 2. Every interval starting at 1 must end at 0 or 2, and hence has length n-1 or 1. Both are absent.

This rules out length 2; inversion rules out n-2.

Finally suppose n=5. By Lemma 1 the two interior lengths 2 and 3 cannot coexist. If neither is present, Lemma 3 and inversion remove both extremes. Otherwise invert if necessary to assume 2 is present and 3 absent. Lemma 3 removes 1, so J is contained in {2,4}. Use the same d=2 witness. All the preceding exclusions still work except the last r>m case, since length 4 may now be supported. We now rule out even that case uniformly for every h.

In this exceptional case m starts at position 1 must end at position 0 (length 4), since ending at 2 would have length 1. The remaining starts at 3 must supply one end at 0 (length 2) and m-1 ends at 2 (length 4). If these intervals are not allowed, no representation exists. Otherwise the resulting vector is uniquely forced to be

    (m-1,2m-1,m,2m,2m).

Comparison with w forces r=2m. Because s<S, the base-q carry vector c_0 is (0,0,1,0,0); the required final vector is (0,1,0,0,0). At the first digit plane r=2m, the next carry is C=(1,1,1,0,0), which is already different from the required final carry.

At any subsequent plane with incoming vector C and digit r, addition to T gives the following possibilities:

* r<m: output (m+r+1,r,m+r+1,r,r), variation 2m+2, impossible.
* r>=m: output (r-m,r,r-m,r,r), with next carry still C.

Thus every representable further plane preserves C, never reaching the required final vector. The argument also covers h=1 since the initial transition already has the wrong final carry. No alternate exists, contradicting the unique nonzero witness coefficient.

This finishes the interval-polynomial proposition for all odd prime powers and n>=5. Together with Section 3, it proves the theorem.

## 8. Consequences and limits

The trace map is surjective (it is a nonzero F_q-linear map, as its defining polynomial has degree q^(n-1)<q^n). If a nonscalar L omitted a value b in F_q, choose alpha in K with Tr(alpha)=b and apply the theorem to L(x)-alpha x, which is still nonscalar and whose trace quotient is everywhere nonzero. Thus the trace quotient is surjective.

In particular, the rank-one bilinear switching construction in the source cannot yield a nontrivial switched multiplication of the stated trace-linearized form in extension degree >=5. This is not a classification of arbitrary nonlinear rank-one perturbations, nor of all semifields. It is the exact original Question 3.7.

The proof is analytic and uses only coefficient comparison, digit carries, cyclic interval endpoints and the displayed differential identity. Prior C++/Python/Lean finite certificates are independent supporting diagnostics for special ranges, not premises. Source checked against arXiv v1; scoped searches found the source's prime-q large-degree result and no later complete resolution, but full priority assessment and independent A/B reviews remain required. Do not increment the verified original-problem count on the strength of this author submission alone.

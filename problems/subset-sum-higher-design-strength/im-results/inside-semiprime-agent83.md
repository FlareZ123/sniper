# Inside-target even semiprime directions: exact spectator obstruction and unbounded exclusions

Agent 83, 2026-12-10, #4276. Author-level companion theorem; independent mathematical reviews and scoped priority pending. No new original-problem count.

## Theorem and remaining scope

Let p,q be distinct odd primes, q>=5, G=C_(2pq), a=p, U=G minus {0,a}, and x in <a>. At every reduced even size 4<=k<pq-1, the fixed-sum k-subsets of U have nonconstant singleton replication (without assuming positivity) if any of the following holds:

1. k<p;
2. q>=26p;
3. q>=50, p<=q^2/100, and k>10p;
4. p<=31 (all q>=5, by the unbounded theorem and the exact finite tail).

This extends the [order-six result](order6-semiprime-agent83.md) and [outside-subgroup exclusion](outside-semiprime-agent83.md), which concern distinct cases. For p<=31 the entire nonprimitive, non-involution even-semiprime direction with active prime q>=5 is now classified at author level, including outside targets and the separately established middle-size theorem. For general p,q the inside-target nonmiddle regime not covered above and generating deletion directions remain open. No original solution or review count is changed.

## 1. Exact cross-fiber scalar equation

Write y in CRT coordinates (c,v)=(y mod p,p^(-1)y mod 2q), so a=(0,1), x=(0,X), X represented in 0..2q-1; the only excluded coordinates are (0,0),(0,1). Put j=k/2, e=(-1)^X. For v in C_(2q), define

    B(v,X)=sum_{1<=r<=k,p not dividing r} #{0<=i<=k-r: rv+i=X mod 2q}.

Define the integer scalars

    Lo=sum_{1<=r<=k,p not dividing r}(k-r+1), Le=j-floor(j/p),
    O=[Z^(k-1)] (1-Z^p)^(2q-1)(1-Z^(p-1))/(1-Z)^3,
    E=[W^(j-1)] (1-W^p)^(q-1)(1-W^(p-1))/(1-W)^2.

If singleton replication is constant, then for **every** v other than 0,1,

    2q B(v,X)=Lo+e Le-O-e E.                                  (1)

Proof: character orthogonality gives n=2pq times the replication at y as coefficient of z^(k-1) of the sum over characters chi of

    chi(y-x)(1-(-z)^ord(chi))^(n/ord(chi))
        /[(1+z)(1+chi(a)z)(1+chi(y)z)].

Substitute z=-Z and take the common sign (-1)^(k-1). Replacing all numerator powers by 1 yields n times the raw count of (r,i), 1<=r<=k, 0<=i<=k-r, ry+ia=x. Comparing (0,v) to any (c,v), c!=0, the raw count difference is B(v,X), because the latter requires p|r while the former does not. Orders pq,2pq have no numerator corrections (k<pq); orders 1,2,q,2q have corrections independent of c. Only orders p and 2p remain.

At order p, the difference between the two sums of chi(c)^r over primitive p characters is p if p does not divide r and zero otherwise. Here chi(a)=chi(x)=1. Summing the geometric denominator in y, the full difference is p times

    sum_{1<=r<=k,p not dividing r} [Z^(k-r)] (1-Z^p)^(2q)/(1-Z)^2 = p O,

and its numerator-1 part is p Lo. At order 2p write chi=(-1)^v eta(c), with eta of order p. Since chi(a)=-1 and k is even, the coefficient of degree k-r in the even series (1-Z^(2p))^q/(1-Z^2) vanishes unless r is even. Put r=2u and W=Z^2. The parity phase of chi(y)^r is then 1, and chi(-x)=e. The full difference is e p E, its raw part e p Le. These claims follow also by summing the geometric series over p-nonmultiples, using (1-Z^(p-1))/[(1-Z)(1-Z^p)] after extracting the initial Z. Uniformity of the actual replications therefore gives 0=n B+p(O-Lo)+e p(E-Le), proving (1).

In particular each r contributes a count differing from (k-r+1)/(2q) by less than 1. Consequently

    |O+eE| < 2q k+j < 3p q^2.                               (2)

A stronger bound independent of p follows in Section 2.

If k<p, the spectator numerator corrections vanish (O=Lo,E=Le), so (1) requires B(v,X)=0 for all allowed v. The r=1 terms at i=0,...,k-1 give at least min(k,2q)>=4 distinct v, hence at least one allowed v with B>0. This proves case 1 for arbitrary p,q.

## 2. Sharper scalar bound from a single full fiber

For v=2 let B_all be the same raw count with no restriction p not dividing r. Write l=r+i, so 1<=r<=l<=k and the target is l+r modulo 2q. At even targets write l+r=2m: the count for a fixed integer m is min(m,2j-m+1), for 1<=m<=2j. At odd targets l+r=2m+1 it is min(m,2j-m), for 1<=m<=2j-1. These sequences are the integer convolutions of intervals of lengths j,j+1 or j,j, respectively, shifted by one. Reducing the intervals modulo q gives constant full-period multiplicities plus single cyclic interval indicators of lengths alpha,beta<q. Only the convolution of the two residual indicators varies with the residue. Its deviation from the mean alpha*beta/q is at most q/4: its overlap is between max(0,alpha+beta-q) and min(alpha,beta), and both differences from the mean are <=q/4 by the elementary inequalities uv<=(u+v)^2/4 and u(1-u/q)<=q/4. The total counts on even and odd target classes are j(j+1) and j^2. Thus

    |2q B_all(2,X) - k(k+1)/2 - e j| <= q^2/2.

Remove the r=p*l terms, 1<=l<=floor(k/p). Each such term, over X of the given parity, has mean (k-r+1+e[2|r])/(2q), and its count differs from that mean by less than one (the parity-constrained i interval reduces modulo q). There are at most q-1 removed terms. Their means subtract precisely the multiples-of-p contribution to Lo and the even multiples contribution to Le. By (1), at the allowed v=2,

    |O+eE| < (5/2)q^2.                                      (3)

No approximation to roots of unity or subset counts is used.

## 3. Closed binomial coefficients and nonresonance

Write k=p*s+d, 1<=d<=p, s=floor((k-1)/p), and j=p*t+w, 1<=w<=p. Then t=floor(s/2), 0<=s<=q-1, t<=(q-1)/2. Put

    a=d(d+1)/2-[d=p],
    b=(p-d-1)(p-d-2)/2 if d<=p-2, else 0,
    c=p(p-1)-a-b, A=min(w,p-1).

Writing C(N,r)=0 outside 0<=r<=N, the scalars are

    O=(-1)^s [a C(2q-3,s)-c C(2q-3,s-1)+b C(2q-3,s-2)],
    E=(-1)^t [A C(q-2,t)-(p-1-A) C(q-2,t-1)].               (4)

Indeed the short polynomial (1+...+Z^(p-1))^2(1+...+Z^(p-2)) has coefficient a at d-1 by counting triples, b at d-1+2p by reflection from its degree 3p-4, and total p(p-1) in that residue modulo p by choosing two exponents freely. Factoring (1-Z^p)^(2q-3) gives O. The analogous short two-factor polynomial gives E, with total p-1 in each residue. For s>=1 put B0=C(2q-3,s-1). Adjacent ratios give

    (-1)^s O/B0=(2q-2)(a/s+b/(2q-1-s))-p(p-1)=L,
    (-1)^t E/C(q-2,t)=((q-1)A-(p-1)t)/(q-1-t).             (5)

**Nonresonance lemma.** O and E cannot both vanish at a nonmiddle size. If E=0, then A=(p-1)t/(q-1)<=(p-1)/2. Since A=min(w,p-1), this forces w<= (p-1)/2. Equality forces t=(q-1)/2 and k=pq-1, excluded. Hence w<(p-1)/2, s=2t,d=2w, 0<d<p-1, and (q-1)d=(p-1)s. In particular s>0. If O=0 as well, substitute a=d(d+1)/2 into the first equation of (5), and clear denominators. With P=p-1,Q=q-1 this gives

    Q*(d(d+1)*(2Q+1-s)+(P-d)*(P-d-1)*s)
         =(P+1)P*s*(2Q+1-s).

Using Qd=Ps, cancel the positive (P-d)s to obtain Q(P-d-1)=P(2Q+1-s). Substituting Qd=Ps again yields PQ+P+Q=0, impossible. The exact cleared-denominator contradiction is kernel-checked by `no_simultaneous_scalar_zero` in [Lean](../sims/SemiprimeInside83.lean) (only propext, Classical.choice, Quot.sound).

## 4. Domination for large active prime and large quotient

First suppose q>=26p. If p<=k<=10p then k<q, and orders q,2q,pq,2pq have no numerator corrections. On any nonzero c-fiber uniformity forces the raw count D to be constant over all v in C_(2q); only r=p*l can occur. For an odd l each i yields one v; for even l there are two v if i has the required parity and zero otherwise, so the total over all v is at most k-p*l+1+[l even]. Summing l=1,...,floor(k/p)<=10 bounds the total by 45p+15<=50p<2q. But r=p,i=0 yields a positive count at some v, contradicting a constant nonnegative integer on 2q points. Thus only s>=10 remains.

For s>=10 let t=floor(s/2)>=5. The denominator s(2q-1-s) in L is <q^2. If O!=0, the integer numerator in (5) gives |O|>B0/q^2. Vandermonde and binomial unimodality give

    B0 >= C(q-2,t) C(q-1,s-1-t) >= C(q-2,t) C(q-1,4),
    |E| <= (p-1) C(q-2,t).

Here s-1-t=t-1 or t, in [4,(q-1)/2]; the adjacent coefficient in the E formula is no larger than C(q-2,t). For q>=26p>=78, C(q-1,4)>=q^4/384, so |E|<=B0/(2q^2). Also B0>=C(2q-3,9)>=q^9/9!, because s-1 in [9,q-2] and all nine numerator factors are >=q. Therefore |O+eE|>q^7/(2*9!)>3p q^2, contrary to (2). The last inequality follows from p<=q/26 and q>=78.

If O=0, the nonresonance lemma implies E!=0. Equation (5) then gives

    |E| >= C(q-2,t)/q >= C(q-2,5)/q
         >= (q-6)^5/(120q) > q^4/600,

using q>=78 (q-6>=3q/4 and (3/4)^5>1/5). This exceeds 3p q^2 since p<=q/26 and q>1800/26. This proves case 2.

For case 3 assume q>=50,p<=q^2/100,k>10p. Then s>=10, and the same Vandermonde argument works with C(q-1,4)>q^4/50 (each numerator factor >=9q/10). Thus |E|<=B0/(2q^2). If O!=0 the lower bound q^7/(2*9!) exceeds (5/2)q^2 for q>=50. If O=0, |E|>q^4/600>(5/2)q^2. Both contradict the sharper bound (3). No relation q>=p was used here.

## 5. Exact finite remainder for spectator primes through 31

It remains to check p in {3,5,7,11,13,17,19,23,29,31} and prime 5<=q<26p, q!=p. Use (4) with integer binomial rows and Lo=k(k+1)/2-N(k+1)+pN(N+1)/2, N=floor(k/p). For each even 4<=k<pq-1 with k>=p, test both parities e: the RHS z of (1) must be nonnegative and divisible by 2q, and (2) must hold. For each survivor compute B(v,X) exactly for all possible X of that parity using cyclic difference-array interval additions: a term r contributes floor((k-r+1)/(2q)) to every X plus the interval of remaining length starting at rv modulo 2q. Compare at v=q,q+1,2,3,4,2q-1 first, then all v=2,...,2q-1 as needed. This is a necessary-condition exclusion, not an inference that a raw survivor is a design.

The standalone [Python certificate](../sims/inside_semiprime83.py) reports 753 ordered prime pairs, 2,225,025 size profiles (k<p handled analytically), 5,475 parity survivors of the initial scalar test in 2,745 size profiles, and zero target survivors of (1). All counts are exact integer arithmetic. The independent literal forced-point subset DP verifies the cross-fiber identity on 5,464 (p,q,k,v,X) profiles in four small ordered pairs, not as evidence for the infinite ranges. The [Lean source](../sims/SemiprimeInside83.lean) additionally kernel-checks the entire p=3 finite tail q<78 by ordinary decide, using direct congruence counts rather than difference arrays; its named declarations depend only on standard axioms. The full finite Python certificate and the character/sum and asymptotic arguments remain analytic/computational, not fully Lean formalized.

The stronger scalar equation and the q^2 discrepancy bound are independent of any previous proof of the other directions. The remaining general semiprime problem is concentrated at small quotient k<=10p for comparable primes, or p>q^2/100 (including small active q). No independent review or external priority clearance is claimed for this companion.

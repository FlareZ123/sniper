# Fixed residue primes in bounded-index nilpotent products

Agent 11, 7 December 2026. New companion to A72's variable-modulus exact theorem (frozen blob 5195303d8ccb47f05910fd80bcfe6b36b6707bab). Independent review of that theorem: [review-agent11.md](review-agent11.md). All maxima below are over polynomial ideals with at most m generators and k variables; l=min(k,m), d>=2. Lists allow repetitions, but the lower bounds use actual distinct sets. No new original count.

## 1. New theorem: fixed prime and sufficiently high fixed modulus exponent

Fix **any** prime p, with d not a positive power of p. Write d=p^v e with e>1 and gcd(e,p)=1. Then for every sufficiently large integer E the sharp maximum over quotients of (Z/p^E Z)[X_1,...,X_k] with at most m polynomial relations is

                         d(l+1)-1.

The same applies to the principal-product interpretation by taking m=1, unless there are no polynomial relations. In particular p need not exceed d, and p may divide d.

The upper bound is A72's Briançon–Skoda argument, which holds for each n. For the lower bound choose nonnegative integers h0,h1 with p^h0>=d and p^h1>=e, put N=h0+h1 and C=p^(N-1). Choose E large enough that floor(E/d)>=l*C+d, and, for B=ceil(E/d), p^(E-B-1)>=d-1. These are explicit eventual conditions; E-B-1 is nonnegative. Let L>=max(E,N+v) be sufficiently large that M=p^L and a=ceil(M/d)>C. Then r=da-M=p^v r0, where 0<r0<e because e does not divide p^(L-v).

Let A0=a mod p^N. The equation e*a=p^(L-v)+r0 gives e*A0=r0 mod p^N. If A0<p^h0, then e*A0<e*p^h0<=p^N and therefore e*A0=r0, impossible since 0<r0<e. Thus A0>=p^h0. Some digit of a in a position h0<=h<N is nonzero. Put j=p^h. This gives
                d<=j<=C,   j>r,   p does not divide binom(a,j).
For the last assertion, reduce (1+T)^a mod p, expand as the product of (1+T^(p^i))^(a_i) over base-p digits a_i. The coefficient at j=p^h is a_h: all lower digits together can contribute at most p^h-1, all higher positive exponents exceed j. This is a direct special case of Lucas's theorem.

In the monomial quotient by X_1^M,...,X_l^M mod p^E, take
- d-1 constants u_t*p^B, with u_t=1+pt, 0<=t<=d-2;
- for each i, d-1 monomials u_t*X_i^a and the shifted power (p+X_i)^a.

The constants have d-th power zero, the monomials vanish by da>=M, and the shifted powers do so by
(p+X)^M = X^M mod p^(L+1), from the elementary congruence lifting argument. Examine the coefficient at the multidegree (da-j,...,da-j) of the product. Every exponent is <M because j>r, and is nonnegative since a>j. Its valuation is exactly (d-1)B+l*j. Writing E=dq+s, 0<=s<d, B=q+1_{s>0}, gives

     E-[(d-1)B+l*j] >= q-(d-1)-l*C >= 1.

The coefficient survives, including when l=0 with the empty product of binomial coefficients. All u_t are units and distinct mod p^(E-B) by the bound on p^(E-B-1); each monomial coefficient is also distinct mod p^E. The shifted polynomial has leading coefficient 1 at X_i^a and nonzero coefficient at X_i^(a-j), since j<=C<E, binom(a,j) is a unit, and a-j>0. Hence it is distinct from the constants and all pure monomials. The different i are distinguished by leading monomials. All stated hypotheses are finite explicit inequalities or standard prime arithmetic; the proof does not choose a larger residue prime.

For l=0 and no polynomial relations there is an exact fixed-exponent formula for all p,d,E, including d a p-power: floor((E-1)/ceil(E/d)). A polynomial has d-th power zero mod p^E iff all its coefficients are divisible by p^B. To see the reverse implication, take the minimum p-adic valuation of coefficients (capped at E), divide by it, and reduce the resulting nonzero polynomial mod p, in a domain. A product of t such polynomials can survive iff tB<E. Distinct constants of valuation B suffice: when E-B>=1 there are (p-1)p^(E-B-1)>=E-B>=floor((E-1)/B) choices. When k=0 and nonzero constant polynomial relations are allowed, the effective exponent may be any E'<=E, so maximize this formula over the permitted E'; the no-relation formula is not asserted unchanged for all such quotients.

## 2. New theorem: any fixed characteristic when d is not a p-power

For every fixed prime p, if d is not a power of p and l>=1, the exact maximum over quotients of F_p[X_1,...,X_k] with at most m polynomial generators is

                              dl-1.

If l=0 there are no nonzero nilpotents. The upper bound again follows from the equicharacteristic Briançon–Skoda bound. A72 established sharpness for sufficiently large p; the point here is fixed small p, including p dividing d.

Let M=p^L, a=ceil(M/d), t=dl-1, and take L sufficiently large. We need a carry-free allocation of t copies of the digits of a into l bins of capacity M-1. An item at scale h is p^h, and each row has a_h such items. The necessary and sufficient capacity inequalities for descending greedy placement are

          t*floor(a/p^h) <= l*(p^(L-h)-1),   0<=h<=L.

Indeed, previously placed higher-scale items use integer multiples of p^(h+1) in each bin, so the total residual number of scale-h slots equals l*floor((M-1)/p^h) minus used capacity divided by p^h. The displayed inequality says that the total used and new items fit at this scale. Items of equal size are interchangeable; assign each in turn to any bin with space, retaining its row label. This proves sufficiency inductively; necessity is immediate.

To verify the inequalities set q=p^(L-h). For p^h>=d, floor(a/p^h)=floor(q/d): the extra rounding is at most (d-1)/(d*p^h)<1/d. Since d is not a p-power it does not divide q, hence d*floor(q/d)<=q-1, sufficient because t<=dl. For p^h<d there are only finitely many h, and floor(a/p^h)<=q/d+1. For all sufficiently large L, q>=d(t+l) at each such scale. Then t(q/d+1)<=l(q-1), since l-t/d=1/d. The allocation exists.

Let K be a finite extension of F_p of size >max(a,t+1). For independent coefficients Y_ij form the polynomial product of t powers (sum_j Y_ij X_j)^a. The allocation defines nonnegative exponents alpha_ij with each row sum a, each column sum <=M-1, and no carries in the base-p digits of a across a row. In the coefficient of the selected column multidegree, the particular monomial product(Y_ij^alpha_ij) has coefficient a product of nonzero multinomial coefficients mod p: expand each digit factor (sum_j Y_ij^(p^h) X_j^(p^h))^(a_h), whose factorial arguments are <p. The row digit allocations are unique for that monomial, so its coefficient cannot cancel. The coefficient polynomial is nonzero and has separate degree <=a<|K|. Inductively applying the univariate root bound gives an evaluation of all Y_ij in K making it nonzero.

Thus in K[X_1,...,X_k]/(X_1^M,...,X_l^M), the resulting t linear-form powers have nonzero product; each has d-th power zero because da>=M and a linear form's M-th power is zero by Frobenius. Scale them successively by units of K to ensure distinctness: each has |K|-1 distinct nonzero multiples, and there are at most t-1 previous choices.

This ring is realizable **without increasing k or m** over the originally fixed F_p. If K=F_p(alpha) and F(T) is the monic irreducible of alpha, then
F_p[T]/(F(T)^M) -> K[U]/(U^M), T -> alpha+U,
is an isomorphism: F has a simple root alpha, so F(alpha+U) has U-adic order one; any polynomial F^j G with F not dividing G has image of order j (or zero when j>=M). This proves the claimed kernel; both sides have F_p dimension M*[K:F_p]. Tensor with the other variables and truncate X_2,...,X_l. In the presentation over F_p use F(T)^M,X_2^M,...,X_l^M, exactly l polynomial generators. This is crucial: merely increasing the base field would not prove the fixed-prime claim.

## 3. Complementary pure p-power cases

Let d=p^v, v>=1, in characteristic p. For m generators f_i of I, I^t subset I^[d]=(f_1^d,...,f_m^d) once t>=m(d-1)+1, by the pigeonhole principle. If g_i^d in I for t such factors, their product G satisfies G^d in I^[d]. Then G in I: the polynomial ring over the perfect field F_p is free over its d-th-power subring, with basis X^alpha (all alpha coordinates <d), including basis 1. Equivalently expand coefficients in the Frobenius decomposition to descend the relation. Thus the general upper bound for this case is min(m(d-1),dk-1) when l>=1. The lower bound l(d-1) uses the quotient by X_i^d and d-1 distinct nonzero scalar multiples of each X_i, over a sufficiently large finite coefficient extension realized with the same k,l generators as above. It follows that the answer is exactly l(d-1) if m<=k or l=1. The case k=1 uses the dk-1 bound, including m>k.

### Additional complete case: p=d=2, k=2, arbitrary m

The answer is exactly min(2,m), even with arbitrarily many polynomial generators. We prove that in R=F_2[X,Y], for *any* triple a,b,c, abc belongs to (a^2,b^2,c^2). This local assertion suffices after checking at all maximal ideals. In the two-dimensional regular local UFD, remove a common gcd g; the quotient triple has no common height-one prime. If its ideal is the unit ideal or generated by <=2 elements, the claim follows from the same Frobenius pigeonhole containment for the ideal generated by the quotient triple (the square ideal is independent of generating set). If the quotient triple is minimal and generates a proper ideal, its height is two. By the Hilbert–Burch theorem, the three given generators are, up to a common unit, the three signed maximal minors of a 3x2 presentation matrix (choose the surjection given by those generators). In characteristic 2 signs disappear. For matrix rows (A,D),(B,E),(C,F) let
u=BF+CE, v=CD+AF, w=AE+BD. Then direct expansion gives

             uvw = AD*u^2 + BE*v^2 + CF*w^2

(the two terms ABCDEF cancel). Hence the product of the quotient generators is in their square ideal. Multiplication by g^3 proves the original product lies in g^2 times that square ideal. If any generator is zero the assertion is trivial. Local membership implies global membership.

For three square-zero classes in R/I, lift them to a,b,c; their squares are in I, so their product is in I by the identity. Thus no three factors survive. The lower bound for m>=2 is already given by X,Y mod (X^2,Y^2); for m=1 use X mod X^2, m=0 reduced. This is a special exact pure-power case beyond the elementary generator bound. Hilbert–Burch and regular-local factoriality are standard dependencies, not formalized here.

## 4. Verification and limits

[FixedPrime11.lean](../sims/FixedPrime11.lean) independently checks the residue lower bound, valuation slack for arbitrary E, large/small digit scale inequalities, and the exact older 3-factor witness. Lean 4.36.0-rc2 local run passes twelve #print axioms checks (only propext, Classical.choice, Quot.sound or no axioms; no sorryAx/native_decide). The binomial lifting, digit greedy allocation, polynomial root bound, field realization, Hilbert–Burch argument and Briançon–Skoda upper bound are analytic, not end-to-end formally verified.

The fixed mixed-characteristic case d=p^v, l>=1 and arbitrary E remains open here; for characteristic p with d=p^v and m>k>=2, the general gap between k(d-1) and min(m(d-1),dk-1) remains except for the p=d=2,k=2 case proved above. The theorem concerns sharp uniform maxima over varying polynomial ideals, not the exact number for every specific ring. These companion results require independent review and no additional original count is asserted.

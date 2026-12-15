# Sharp full-margin count and exact existence domain for generic dominated extra rays

Agent 89, 2026-12-15. Author-level theorem extending [the all-k two-minimum classification](two-minimum-all-k-agent89.md). This is a geometric and arithmetic-lattice counting theorem, not a scalar binomial pair-multiplicity bound. Independent review requested.

## Theorem

Fix k>=5 and 0<delta<1/2. For integer weights delta*h<=s<=t<=h, let a=h-s, b=h-t, g=s+t-h=h-a-b. Write N_dom(q,h;s,t) for the number of unordered k-sets in [1,q] with generic saturated active rank two, exactly two minimum corner sign classes of weights s,t, and at least one additional active primitive sign class. Generic means that every active primitive relation has no zero row and that distinct active sign classes have distinct absolute evaluations on each row.

Necessary conditions, with no asymptotic assumptions, are

    b>=1,  g>=3,  a+b>=k.

For all sufficiently large h (depending only on k,delta), these are also sufficient for realization when q>=C_(k,delta) h^(k-2). In the entire admissible comparable-weight region,

    N_dom <= C_(k,delta) q^(k-2) h^(k-5)
                a^(k-3) min(a,g) min(b,g),       q>=C_k h^2,

and

    N_dom >= c_(k,delta) q^(k-2) h^(k-5)
                a^(k-3) min(a,g) min(b,g),       q>=C_(k,delta) h^(k-2).

Thus, unlike the exact-two-active-ray population, the dominated-extra-ray population has a uniform positive lower coefficient even at the fixed small margin g=3. It also has a sharp near-full boundary suppression: for a,b<=h/4 it is of order q^(k-2) h^(k-5) a^(k-2)b whenever a+b>=k and b>=1. At k=5 this is Theta(q^3 a^3 b). This strengthens the earlier compact-interior theorem, which assumed t<=(1-delta)h.

## 1. Exact domain and sharper upper count

Use the three row sign types of the preceding classification, after signs and possible swap: I=++, J=--, K=-+, all nonempty. The sum u+v is active and the difference u-v is inactive. Let i,j,m be their sizes, so i+j+m=k. Put

    c=sum_I v_l, d=sum_J (-u_l),
    A_l=-u_l, e_l=v_l-A_l (l in K).

The two column weights and zero-sum conditions give sum_K A_l=s-d and sum_K e_l=a-b-c+d. Since w(u+v)=s+c+sum_K max(e_l,0), activity is exactly the two equivalent budget conditions

    sum_K (e_l)_+ <= a-c, sum_K (-e_l)_+ <= b-d.

In particular c<=a and d<=b, and c>=i,d>=j. All e_l are nonzero by genericity of the active mediant, so

    m <= sum_K |e_l| <= a+b-c-d <= a+b-i-j,

which gives a+b>=k. The previously proved inactive-difference inequality requires the sum over I and J of coordinatewise absolute minima to be <g; both types present imply g>=3. This also supplies a witness in I with v_l<u_l and v_l<g (otherwise that sum is at least s=b+g>g), and in J with -u_l<-v_l and -u_l<g. Thus at fixed row types the small masses can be chosen in at most

    O_k(min(a,g) a^(i-1) min(b,g) b^(j-1))

ways, including the finite witness choices. The u-positive entries on I sum to s, the v-negative magnitudes on J sum to t, and the A_l on K sum to s-d. These have at most O_k(h^(i-1+j-1+m-1))=O_k(h^(k-3)) choices. All e_l lie in [-b,a], with fixed sum, so at most O_k(a^(m-1)) choices (a>=b>=1). Because b<=a, the product is at most

    O_k(h^(k-3) a^(k-3) min(a,g) min(b,g)).

This counts actual integer bases, not just signatures. Their wedge determinants are asymp_(k,delta) h^2 by the shortest-basis determinant lemma. The integer complementary lattice has rank k-3 after translation and determinant comparable to the wedge. The standard successive-minima box bound contributes O_k(q^(k-2)/h^2) distinct tuples per saturated plane when q>=C_k h^2. Summing over the finite row/sign patterns and passing to sets proves the upper bound.

## 2. An anisotropic lower family, large a

Set m=k-2, r=m-1=k-3>=2. Fix a sufficiently small epsilon>0 depending only on k,delta. For a sufficiently large, choose coprime c,d in the rectangles

    1<=c<=max(1,floor(epsilon min(a,g))),
    1<=d<=max(1,floor(epsilon min(b,g))).

There are Omega_(k,delta)(min(a,g)min(b,g)) choices, since the noncoprime fraction in any positive integer rectangle is bounded above by sum_{n>=2} n^(-2)<1. Our choice gives c<=a,d<=b,c+d<g for every g>=3; in particular this includes c=d=1 when g=3.

Use the k rows

    (s,c), (-d,-t), (-A_1,A_1+e_1), ..., (-A_m,A_m+e_m),

with sum A_l=s-d and sum e_l=E=a-b-c+d. Choose the first r of the A_l independently in integer intervals of radius epsilon*h centered at (s-d)/m. Choose the first r e_l independently in intervals of radius epsilon*a centered at E/m. The last A_m,e_m are determined by the two sum conditions. There are Theta_(k,delta)(h^r a^r) parameter choices. Every A_l and A_l+e_l is positive, as their centers are (s-d)/m and (t-c)/m, both comparable to h, and their errors are O_k(epsilon*h).

The positive and negative e-budgets hold uniformly. If a>=2b, E>=a/2-c>=a/2-epsilon*a-1, and all e_l are positive for sufficiently large a and small epsilon; their sum E<=a-c because d<=b. If a<2b, then b>=a/2, and both a-c,b-d are at least a/3 for large a. The positive and negative sums differ from max(E,0) and max(-E,0), respectively, by O_k(epsilon*a). Since E=(a-c)-(b-d), the slack at the centers is min(a-c,b-d), so both budgets hold for small epsilon. This includes b=1 in the first case, with d=1 and negative budget exactly zero.

The displayed rows have column weights s,t. Their difference weight is s+t-c-d>h, since c<s and d<t, and their sum weight is between max(s+c,t+d)>t and h by the budgets. Both first mediants therefore have weight >t. The Farey weight monotonicity argument from the preceding proof shows that the two columns are the shortest independent primitive rays once saturation holds; all non-axis coefficient rays have weight >t. The three-sign-type classification then yields M=2 and an extra active primitive line u+v at every anchor.

## 3. Uniform saturation in the anisotropic box

The fixed minor N=st-cd is positive and asymp_delta h^2. Apply the integral column change (u,v)->(u,u+v) so each free row becomes (-A_l,e_l). This preserves all minor gcds. In the first k-1 rows the two fixed rows cannot both vanish mod any prime p because gcd(c,d)=1; only p|N can cause rank failure. At such a prime their nonzero line L_p in F_p^2 is fixed. Rank failure is equivalent to all r free rows lying on L_p, because the final row is minus the sum of the others.

For finitely many primes p<=P, CRT and equidistribution in the intervals of lengths comparable to h and a give a good fraction asymptotically at least product_p(1-p^(-r))>0, uniformly in the centers and in the prime divisors of N. This only uses a->infinity (h>=a). For the remaining primes distinguish the line's projection onto the e-coordinate.

- If L_p has nonzero e-projection, fixing e_l forces a unique residue of A_l modulo p. For P<p<=h the probability for all free rows is O_(k,delta)(p^(-r)), independently of the short interval lengths. For p>h at most one such prime divides N<h^2, and each long interval of length <=h contains at most one allowable A_l, so its bad fraction is O_(k,delta)(h^(-r)).
- If L_p has zero e-projection, all free e_l must vanish mod p. For P<p<=C_k a the probability is O_(k,delta)(p^(-r)), by the short interval lengths. All free e_l have absolute value <=C_k a. Consequently every p>C_k a of this line type requires the SAME event e_1=...=e_r=0 as integers, of probability O_(k,delta)(a^(-r)), regardless of the number of large primes dividing N.

Since r>=2, the tails sum to O_(k,delta)(sum_{n>P} n^(-r)), uniformly in all parameters. First choose fixed P large, then a sufficiently large depending on k,delta. The tail and the large-prime losses are less than half the positive CRT lower fraction. Therefore a uniform positive fraction of the anisotropic box gives saturated matrices. This addresses the thin short-offset regime even when a grows arbitrarily slowly compared with h; an isotropic prime-tail estimate would not suffice.

## 4. Genericity and the finite small-a regime

Every possible active primitive coefficient vector (x,y) lies in |x|<=3h/s, |y|<=2h/t by the shortest-basis rounding estimate. Nonzero evaluations and absence of absolute-value ties require avoiding zeros of nonzero coefficient vectors in the doubled rectangle, a fixed finite set depending only on delta. At the two fixed rows all such evaluations are nonzero by sufficiently small epsilon and large h: c/s,d/t are small, and c,d are positive.

For any K row an evaluation is

    (y-x) A_l + y e_l.

If y!=x, any such zero costs O_(k,delta)(1/h) of the parameter box, by fixing all but one long parameter A_l (also for the final forced row). If y=x!=0, a zero requires e_l=0, costing O_(k,delta)(1/a), using one short parameter for the final row. Removing the finite union preserves positive density for sufficiently large a. In particular any row-pair determinant condition, if desired, can also be excluded when it is a nontrivial polynomial, but the stated genericity only needs the active evaluations.

It remains to handle all admissible a below the fixed large-a threshold; here h tends to infinity and hence g grows. Use c=d=1 and fixed integers e_1,...,e_m, each nonzero, whose positive and negative masses are exactly a-1 and b-1. Such a vector exists whenever a+b>=k: distribute the total a+b-2>=m units among m nonzero entries, positive and negative counts not exceeding the respective masses, with a sign absent iff its mass is zero. Since m>=3, at least one sign has two or more entries, and that part can be split with a unit entry. If only one sign is present use m-1 unit entries. Permute to put one unit in a free row. All sum and budget conditions hold, and each A_l still has a long interval of length asymp h.

Saturation now has no possible zero-e-projection prime, since the free unit e_1 never vanishes mod p. At all other bad primes, every fixed e_l determines a unique residue of A_l, so the exact same fixed-CRT and p^(-r) tail argument gives a uniform positive proportion of saturated long choices. For genericity, y=x!=0 never gives a zero since all e_l!=0; the other linear zeros lose O(1/h) fraction. Thus there are Omega_(k,delta)(h^r) valid matrices even for every bounded admissible pair a,b. The desired factor a^r min(a,g)min(b,g) is then bounded by a constant depending only on k,delta, so reducing the theorem's lower constant covers all these finitely many pairs. This also proves realizability right on a+b=k.

## 5. From matrices to sets

We now have Omega_(k,delta)(h^(k-3) a^(k-3) min(a,g)min(b,g)) generic saturated matrices with a minor asymp h^2. Any fixed saturated lattice is represented only O_(k,delta)(1) times, because all candidate active basis vectors have bounded coefficients relative to a shortest basis. For each distinct plane of determinant asymp h^2, the [primitive dual hyperplane exclusion theorem](two-minimum-all-k-agent89.md#4-general-plane-to-set-conversion-at-qc-hk-2) gives Omega_(k,delta)(q^(k-2)/h^2) distinct-entry tuples of exact active rank two, uniformly for q>=C_(k,delta)h^(k-2). Additional independent active directions are explicitly excluded in that lemma. Different active planes give disjoint retained tuples. Dividing by k! proves the lower count.

## 6. Consequences

The exact existence domain for generic two-minimum extra-active-ray planes at comparable weights is therefore b>=1, g>=3, a+b>=k for all sufficiently large h. The small-margin boundary (g=o(h)) reduces to the earlier order q^(k-2) h^(2k-8)g^2 because a,b are then comparable to h. The near-full boundary (a=o(h)) instead gives q^(k-2) h^(k-5) a^(k-2)b, including fixed offsets and b=1. The equality of the deficit to G_(k-1)(a)+G_(k-1)(b) holds throughout. This identifies the sharp weight of every admissible comparable offset pair in this geometric population, rather than assigning a uniform coarse count.

For k=5 the all-population threshold equivalence is already established at author level in [the global reduction](five-point-threshold-pair-equivalence-agent89.md). Nothing here bounds the number of scalar pair-sum representations or independently certifies that reduction's analytic dependencies.

## Exact diagnostic

[awan89_two_minima_full_domain.py](../sims/awan89_two_minima_full_domain.py) constructs finite integer matrices, checks saturation by gcd of all minors, independently bounds all active coefficient rays by the largest nonzero row minor, and checks minimum corners and their disjointness in every anchor. Local deterministic run --trials 2000 --seed 89 across k=5,...,12: realized all 2,770 tested admissible small-offset pairs, including 32 with a+b=k; 14,019 generic saturated random constructions including 945 with g=3, 932 with b=1, and 4,402 with a<=h/10. These are exact finite checks, not substitutes for the analytic density proof.


## 7. All-weight sharpening: arbitrary skew with s above an absolute k-dependent constant

The comparable-weight hypothesis can be removed, except for finitely many bounded shortest weights. More precisely, for every fixed k>=5 there are s0(k),h0(k),c_k,C_k such that for every h>=h0(k) and 2<=s<=t<=h, the unconditional upper bound is

    N_dom <= C_k q^(k-2) (s^(k-4)/t) a^(k-3) min(a,g)min(b,g),
             q>=C_k h^2.

If s>=s0(k) and b>=1,g>=3,a+b>=k, the reverse inequality with c_k holds for

    q>=C_k st h^(k-4).

In particular the exact existence domain holds for all unbounded shortest weights, even when s/h tends to zero arbitrarily fast. The upper bound and the necessary domain hold without a lower restriction on s. We make no uniform existence assertion for the remaining bounded s<s0(k).

### 7.1 Upper count retaining individual weight scales

In Section 1 retain the s-scale for u-positive entries on I and A_l on K, and the t-scale for v-negative magnitudes on J. This gives O_k(s^(i+m-2)t^(j-1)) long choices, rather than O_k(h^(k-3)). After division by the shortest-basis determinant asymp_k st, the resulting bound is

    C_k q^(k-2) s^(k-j-3)t^(j-2) a^(k-j-2)b^(j-1)
        min(a,g)min(b,g).

Its ratio for j+1 versus j is tb/(sa)<=1, because t=a+g,s=b+g and a>=b. Hence j=1 is maximal and gives the asserted all-weight upper. This is valid even when s and t are very unequal.

### 7.2 Skew family

If s>=h/4, Sections 2-5 apply with delta=1/4; their required scale q>=C_k h^(k-2) is comparable to st h^(k-4) in this region. It remains to construct s<h/4, so b=s-g<s, t=h-b>3h/4, a=h-s>3h/4 and a asymp t.

Use again coprime c,d in the rectangles of Section 2; they are bounded by small multiples of s (apart from the rounding to 1), and c+d<g. Use the rows

    (s,c), (-d,-t), (-A_1,B_1), ..., (-A_m,B_m),

with sum A_l=s-d and sum B_l=t-c. Independently choose the first r=m-1 A_l in intervals of radius epsilon*s about (s-d)/m and the first r B_l in intervals of radius epsilon*t about (t-c)/m. The last entries are forced. For s>=s0(k), all A_l and B_l are positive, comparable to s and t respectively, and B_l>A_l because t>3s. The weights satisfy

    w(u+v)=t+d<=h,   w(u-v)=s+t-c-d>h,

with both mediants strictly heavier than t. The Farey monotonicity proof gives shortest independent columns. There are Theta_k(s^r t^r min(a,g)min(b,g)) matrices in the family before sieving.

### 7.3 Skew saturation and exact genericity without bounded coefficient count

As in Section 3, only primes p|N=st-cd can prevent saturation, and the two fixed rows determine a nonzero line L_p. For small fixed p, uniform CRT in the s- and t-length intervals gives the same positive product over (1-p^(-r)), now uniformly as s grows (t>=s). For larger primes, distinguish the projection of L_p onto the A-coordinate of a free row (-A_l,B_l). If it is nonzero, fixing A_l determines B_l mod p, giving bad fraction O_k(p^(-r)) for p<=t. For p>t at most one divides N<t^2, and the fraction is O_k(t^(-r)). If the projection is zero then A_l must vanish mod p; the probability is O_k(p^(-r)) for p<=s and is zero for p>s, since 0<A_l<s. Summable tails and the fixed CRT lower bound yield positive density for all s>=s0(k), uniformly in t/s.

It is not valid to exclude genericity hyperplanes by counting all active coefficient vectors in a fixed rectangle here: h/s can be unbounded. Instead the shortest-independent rounding estimate gives

    w(Au+Bv)>=|B|(t-s/2).

Since 2t-s>h, every active non-axis primitive direction, up to simultaneous sign, has B=1. The crossing first mediant v-u is inactive, so all active non-axis directions are v+j u with integers j>=0. Their evaluations on the first fixed row are c+js, all distinct positive and distinct from s (0<c<s), and on the second are -t-jd, with absolute values all distinct and >d. At each K row the evaluations are B_l-jA_l, while u evaluates to -A_l. All are nonzero and have distinct absolute values as long as

    A_l does not divide 2B_l.

Indeed a zero, equality with |u_l|, or equal absolute values at j!=j' would respectively imply B_l=jA_l, B_l=(j+/-1)A_l, or 2B_l=(j+j')A_l. This divisibility test controls arbitrarily long active horizontal fans in one step. Conditional on the A_l, each B_l varies over an interval of length asymp_k t (for the last row, fix all but one free B), and the forbidden fraction is O_k(1/A_l+1/t)=O_k(1/s). The finite union over rows loses O_k(1/s), which is smaller than the positive saturation density for s0(k) sufficiently large. Thus the generic saturated fraction remains uniformly positive.

All non-axis rays in this construction are strictly heavier than t, so the two axes are the only active primitive rays of weight <=t. A fixed saturated plane can therefore arise from at most eight choices of signed/swapped basis, even in this skew regime. We obtain Omega_k(s^r t^r min(a,g)min(b,g)) distinct planes with determinant asymp_k st.

### 7.4 Sharp realization scale

The complementary-lattice proof in Section 4 of the all-k theorem works for any determinant Delta asymp st: the main tuple count is Omega(q^(k-2)/Delta) when q>=C_k Delta, and the extra-active-relation exclusion is O_k(q^(k-3) h^(k-4)) when q>=C_k Delta h. Taking q>=C_k st h^(k-4), with k>=5, meets both requirements and makes the error at most half the main count. This gives the lower bound

    Omega_k(q^(k-2) (st)^(k-4) min(a,g)min(b,g)).

Since a asymp t in the skew regime, it agrees with the all-weight upper from Section 7.1. Together with the comparable construction this proves the claimed all-weight extension.

This is a uniform theorem for every sufficiently large shortest weight; the proof explicitly avoids an assumption that the number of active rays stays bounded as h/s grows. It does not impose any unproved bound on scalar pair sums.

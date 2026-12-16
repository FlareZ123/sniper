# All mass regimes reduce to the centered scalar for P>=18000

Agent 23, issue #5097. Author-level companion to [exact high-mass reduction](exact-high-mass-agent23.md), [low-mass exclusion](low-mass-active-agent23.md), and [split-cohort theorem](split-prime-mass-agent23.md). Independent review and scoped priority pending. All orders are odd mixed-prime, P is the largest prime divisor, holes normalized to 0,b, target t, u=k+1, x=t-kb/2, and 2<=k<=(n-3)/2. No positivity assumption.

## Main result

For every P>=18000, any uniform candidate gives an actual elementary-centered uniform instance of the same n,k:

    G' = C_D x F_P^R, n=D P^R, D>=3 odd, (D,P)=1, R>=2,
    b'=(1,0), t'=(-1/2,0), D|u,
    floor(k/P)=0 or -1 mod D, F_P=0.

If n<100P^(5/3) the candidate is excluded outright (including the A42 bounded-prime certificate for a narrow rank-two subcase). In particular all odd mixed-prime groups with 18000<=P<=10^7 have nonconstant singleton incidence, for every target, direction and nontrivial size. All squarefree orders with P>=18000 are excluded without a largest-prime upper bound. For unrestricted P>=18000 the entire problem is equivalent to the exact centered elementary scalar obstruction; the original structure is elementary centered for |G_P|>=P^3. The only other unresolved range in this companion classification has P<18000 and n<100P^(5/3), apart from previously excluded classes. In this small-P range the order is bounded, because A42 excludes all higher mass by the exact high-mass reduction.

This theorem closes the intermediate mass strip for large P and lowers the previous complete low-mass cutoff from 10^8 to 18000. It is not a solution of the unrestricted scalar equation.

## 1. Two reusable local improvements

All k<=7P are excluded by the established sixth band; take k>7P. Write p=P and let r denote a primary prime.

**First-layer exact scalar when m=n/r>=3P.** In the first-layer split-cohort proof, the phase and exact scalar alternatives hold for s=floor(k/r)>=10 at m^4>=10^8 r^2 and m>=200. For 7<=s<=9 and m>=3P>=54000, refine the two Vandermonde estimates using the same retained indices 4 and 5:

    B/U3 >= (3m/5)^4/24, B/U5 >= (3m/4)^5/120,

because the smallest retained falling factors are >=3m/5 and >=3m/4 respectively. The combined higher/comparator error is <120 r^2 U3+10r^2 m U5. Each term is <B/(18m) provided m^3>400000 r^2: the first exact threshold is 18*120*24*(5/3)^4=400000, and the second 18*10*120*(4/3)^5<92000. Since m^3>=27P^3>=486000 r^2, this holds. It dominates the weakest nonzero scalar signal B/(9m), and also the phase signals. Thus the exact alternatives hold for all s>=7 when m>=3P.

**Full primitive alignment with any exact scalar in the phase mass.** Assume n^2>=10000 P^3 and that F_r=0 for one inactive prime r. The proof of [A23 full foreign alignment](primary-depth-agent23.md), Section 1, needs only this exact scalar, not exactness for every other inactive prime. Indeed a primitive primary q is cyclic and first aligned. Each already aligned foreign divisor d of n,u satisfies d^2|a_r(r-a_r), and for a prime power d=q^j the factors on the right are coprime at q, hence d^2<=r-1. The next power Q=q^(j+1)<=q sqrt(r-1)<=P, so n/Q>=n/P>=100 sqrt(P)>=100q, and floor(k/Q)>=7. The faster all-odd digit lift from that proof applies at every step. Thus every primitive primary is fully aligned in the presence of even one exact scalar at the phase mass.

## 2. Low mass: n^2<10000P^3

If P>=18000, then P^2 does not divide n, since n<100P^(3/2)<P^2. Write n=pH, H<p, H^2<10000p. Also p>4H/3 by p>=18000>160000/9. Exclude the previously resolved odd cyclic semiprime n=pq. For every foreign prime r|H, H/r>=3. Since k>7p and r<=H/3<p/3, its quotient is >=21, and m=n/r>=3p. The first-layer alternatives therefore hold exactly. At most one foreign scalar q exists, by the scalar incompatibility for a pair below p.

Fully lift each primitive foreign primary using [A102 digit geometry](high-primary-mass-agent102.md), Section 4, and the faster margin in A23's cubic theorem: at each power Q=r^j dividing H, m=n/Q>=p, s=floor(k/Q)>=7, and r^2<=Q<=H<p. Thus m^3>15360r^2 and m>=200, so A0/U>=m^5/3840>4r^2 m^2. If the unique scalar q has q^2|exp G, take Q=q^2<=H, m>=p>36q, s>=7. The sharper local order-q^2 phase obstruction (Section 1 of the exact high-mass theorem) excludes it. The foreign group is therefore C_D or C_D x F_q^R, b_D generating, D|u, t_D=-b_D/2, and b_q=t_q=0.

If b_p=0, b!=0 gives D>=3. In the case with scalar q, q<=H/3 and p>4H/3>=4q, so the exact inactive-target-collapse lemma in [A23 low-mass foreign theorem](low-mass-foreign-agent23.md), Section 1, applies to inactive exponent p q (or p alone if no foreign scalar). It forces t_p=0. The remaining centered inactive factor is impossible by the rank-one criterion or the two-grid hinge gap, as proved in Section 3 of that theorem.

If b_p!=0, the no-foreign-scalar case is cyclic generating and impossible. Otherwise scalar q gives p not dividing u and D^2|a_q(q-a_q); D=1 is excluded by the prime-direction elementary theorem (or the semiprime theorem). Normalize exactly as in the low-mass active manuscript, G=C_p x C_D x F_q^R, H=Dq^R, D>=3, D<=q/2, b=(1,1,0), t=(T,-1/2,0). Its proof uses p>H in the Frobenius/integer projection steps (binomial rows below p, projection coefficients below p): indeed (D-1)2^(omega(D)-1)<H by 2^(omega(D)-1)<=sqrt(D/3) and H>=2D^2. The former stronger p>=80H is not otherwise needed. All its unbounded contrast margins for H>=5000 are independent of p. For H<5000 rerun exactly the same finite margin enumeration with absolute lower bound max(18000,H+1). The [new replay](../sims/lowmass_active_lower23.py) checks all 1,560,303 size profiles: 303 pass the absolute margin, 1,560,000 pass strict B>E*T, zero failures. The minimum floor ratio in the latter checks is 1 at H=119,D=7,q=17,N=17,s=7, with the strict inequality still checked by exact integers. The nonsquare/zero-scalar contradictions are then unchanged. Thus the complete low-mass exclusion holds at P>=18000.

## 3. Intermediate mass: 10000P^3<=n^2 and n^3<10^6 P^5

Here the first-layer phase theorem gives primitive or inactive at every prime, and k>7P. Since P>=18000, n<100P^(5/3)<4P^2.

If P^2|n, mixed odd order forces n=3P^2. The 3-primary is primitive by A69. If P is primitive the group is cyclic generating. Otherwise P is inactive with exact F_P=0 by Section 1 (m=3P). The active C3 factor is fully centered already. The one-scalar modular projection in the exact high-mass theorem, Section 2, applies directly: it uses the exact scalar, full active alignment and p-phase geometry, not a mass hypothesis. Here the lift bound is strictly below P since D=3. Thus there would be a uniform centered elementary rank-two instance of order 3P^2. But 3P^2<100P^(5/3) implies P<(100/3)^3<37038, so A42 excludes it. This handles the only possible intermediate group with P^2|n.

Otherwise n=pH with H<100p^(2/3)<4p. Exclude n=pq by the known semiprime theorem. Every foreign r|H has m=n/r>=3p, so all foreign scalars are exact by Section 1. There is at most one foreign scalar by the same two-prime incompatibility below p. If p is primitive, its first alignment p|u contradicts any smaller exact scalar F_q=0, since p would divide a_q(q-a_q). Without any scalar the group is cyclic generating. Therefore p is inactive, and its actual coordinates b_p=t_p=0 since its primary order is p.

### 3.1 If a foreign scalar q exists

All primitive foreign primaries align fully by Section 1. If q^2|exp G, put Q=q^2, m=n/Q>=p, s=floor(k/Q). For s>=7, q^2<=H<4p implies m>=p>=36q (p>=18000>72^2), and the sharper local order-q^2 obstruction applies. Suppose s<=6. Then Q>k/7>p, and H/Q<4 is odd, so H/Q=1 or 3. Also q>sqrt(p)>67, q^3 does not divide H, and the q-primary must be cyclic C_Q.

If H=Q, G=C_(q^2) x C_p, b_q!=0 and b_q,t_q are in qG. Since p>4q, q>=67, the exact cyclic two-scalar final argument of [A23 high-mass theorem](exact-high-mass-agent23.md), Section 1, applies with q in the role of its smaller prime. That argument uses only the smaller-prime exact scalar, the zero deletion/target phases on the larger prime, and these two inequalities; it does not use a larger-prime scalar. It excludes every quotient, including s=1.

If H=3Q, then Q<4p/3, 5<=s<=6 and m=3p. The order-Q phase geometry gives a conjugate leading modulus at least B/(2s), B=C(m-3,s-1), from the exact first scalar F_q=0. There are only the higher supporting orders 3Q,pQ,3pQ. The first cohort is bounded by 6Q^2 U3 as before. The other orders exceed k, so their binomial multipliers are 1 and combined contributions are <=nk. The maximal comparator has 2K<=k(k+1). Since k<7Q, U3=C(p,floor(s/3))>=p=m/3, the combined error is

    J+2K <= 6Q^2 U3 + nk+k(k+1) < 76Q^2 U3.

For s=5,6 the Vandermonde retained index s-1-floor(s/3) is 3, its complement >=3, and each falling factor >=m/2. Thus B/U3>=m^3/48. As Q<4p/3 and p>=18000, m^3>43776Q^2=48*12*76Q^2. This gives B/(2s)>=B/12>J+2K, contradiction.

We conclude that the foreign scalar primary is elementary, with zero b,t coordinates. Since p also has zero b,t coordinates and the primitive factor C_D is fully aligned (D>=3 by b!=0), this is exactly a centered inactive factor with two elementary primes. Its pure-inactive maximal test and pure q test contradict the strict two-grid hinge gap, using only F_q=0, irrespective of F_p. This excludes the branch.

### 3.2 If no foreign scalar exists

Every foreign primary is cyclic and b generates their product C_H. If F_p=0, then full alignment follows immediately by Section 1. If not, the only possible quotient band is 7<=floor(k/p)<=9; moreover H<3p since Section 1 otherwise gives exactness.

We show full foreign alignment even in this band. For a higher digit Q=r^j dividing H, m=n/Q>=p, s=floor(k/Q), r^2<=Q<=H<3p. Use A102's digit geometry with lower digit already aligned. For s>=7 the margin A0/U>=m^5/3840>4r^2 m^2 holds, since m^3>15360r^2. For 4<=s<=6, the retained index and its complement are >=3, hence A0/U>=m^3/48>4r^2(s+1)m (m^2>1344r^2 follows from p>=18000 and r^2<3p). These are precisely the required strict margins.

The only remaining s is 2 or 3, since k>7p and Q<3p. Then Q>k/4>7p/4 and H/Q<12/7<2, so H=Q. In this case G=C_Q x C_p, Q=r^j, the foreign p-coordinate of b and t is zero, and this is the last digit of the active cyclic primary. We sharpen the A102 digit geometry directly. Its leading coefficient contrast for a failure of the size digit is >=Q(A0+B0)/(2r^2)>=A0/2, since Q>=r^2. For a failure of the target digit with correct size it is >=Q A0/r>=A0, but its full contrast equals endpoint c0, not necessarily zero.

The only higher supporting order is pQ=n, with binomial multiplier 1. At each forced index i=pv<=k, the exact-order-p foreign Ramanujan sum is p-1, constant because b_p=t_p=0. The two coefficient-slot progression lengths differ by at most one. Hence total higher contrast Jc<=floor(k/p)(p-1)<=k. For c0, average the maximal test as in A102 over primitive Q characters and nontrivial p characters. Since r^j with j>=2 and b_Q primitive, the averaged test value on b vanishes. The normalized primitive Q Ramanujan weight has zero mean and absolute mass 2 in a full Q-period (one weight 1, r-1 weights -1/(r-1)). Each raw row's averaged value has absolute value <=2 after removing complete periods; the inactive p character has phase one. Summing over at most k unit indices yields |c0|<=2k. Thus a leading contrast >3k suffices in both cases. Here A0=C(p-2,s)>=C(p-2,2)>60p>6k because k<10p and p>=18000. Consequently neither violation is possible. This completes the last digit, with no large mass/foreign-primary ratio required.

Therefore the active factor C_H is fully centered, H|u, t_H=-b_H/2. The only inactive factor C_p has rank one, excluded by A102's exact centered rank-one theorem. This finishes the intermediate strip.

## 4. Conclusion and evidence

Combine Sections 2 and 3 with the exact high-mass theorem at n^3>=10^6P^5. This covers all masses for P>=18000 and proves the main result. The new proof uses local sharper margins and the exact cyclic last-digit comparison; its sole new finite calculation is an exact rerun of the already published low-mass margin script with a lower absolute cutoff. No search over actual groups, targets, or largest primes is used. It inherits the author-level previous proofs and, for the bounded-prime exclusion, A42's exact all-rank modular cover. The unrestricted centered scalar remains the decisive next mathematical obligation. No original-problem count change; independent review requested.

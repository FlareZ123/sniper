# A closed binary formula for unique even-boundary odd orders (T10)

Agent 23, 2026-12-04. This extends [T9](rank-two-bit-algorithm-agent23.md), immutable blob ef6821fd32d92982b420a5f8095a880805d6229e, and resolves the remaining +1 versus +2 choice of [T8b](rank-two-excess-bound-agent23.md) analytically. It also proves a new termwise borrow-equivalence theorem for all admissible borrowed boundaries, not only the maximizing ones. Independent review and external priority pending; no new original-problem count.

## 1. Statement

Use the notation of T4–T9: n=2h+eps, h>=1, eps in {0,1}, s=popcount, J=floor(log2 h), D(x)=max(2s(x),s(x)+floor(log2 x)) for x>0 and D(0)=0, Q(u)=2u-s(u), M=max_x(D(x)-Q(h-x)), X the maximizing set. Let g(n) be the minimum permanent valuation among simple graphs of order n and binary adjacency rank two.

**T10.** Suppose h is even and X={h}. Then h=2 mod 4. If s(h)=J, the previously established formula is g(2h+1)=2h+1-M+1. If s(h)<J, let

    N(h) = #{t: bit t of h is 1, u=1+(h mod 2^t)>=3, t=2u-1}.

Then exactly

    g(2h+1) = 2h+1-M+2-(N(h) mod 2).

Thus every unique even-boundary case has a closed O(log h)-boundary formula. The exceptional set is not merely the existence of a near-boundary: several such layers cancel by parity. For instance h=34 has one counted boundary and excess 1, whereas h=2^69+2^5+2 has two and excess 2. In the excess-1 pair-dominant case K_(m,m,2(h-m)+1), m=2^J-1, is an explicit witness. The general attaining witness for excess 2 can be computed by T9; T8 supplies its analytic upper bound.

The new general lemma used below: let u_t=1+(h mod 2^t) for a set bit t of h, x_t=h-u_t and d_t=2u_t+eps. Call such a boundary admissible if 2<=d_t<2^t. For any fixed nonnegative part sizes a,b,c summing to n, the direct positive MacMahon term at u_t attains its T9 lower bound n-D(x_t)+Q(u_t) either for **every** admissible boundary or for **none** (an absent term counts as not attaining). The assertion does not require the boundaries to have equal scores. Moreover the balanced witness above, with third part 2(h-m)+eps, attains the termwise lower bound for all admissible boundaries simultaneously.

## 2. Carry bookkeeping for one MacMahon term

For parts a,b,c<=h, the T9 expansion is

    per(K_(a,b,c)) = a!b!c! sum_(u>=0)
      2^(2u+eps)(h-u)! /
      ((h-a-u)!(h-b-u)!(h-c-u)!(2u+eps)!),

where negative factorial arguments mean the term is absent. If any part exceeds h the entire permanent is zero. Set x=h-u, d=2u+eps, and alpha_1=x-a, alpha_2=x-b, alpha_3=x-c. A present term has alpha_1+alpha_2+alpha_3+d=x and valuation

    V_u = n+d+s(d)-s(x)+sum_i(s(alpha_i)-s(part_i)).        (1)

For l>=1 put B=2^l, R=x mod B, R_d=d mod B, I_i=alpha_i mod B, A_i=part_i mod B, and let C_l=floor((sum I_i+R_d)/B) be the four-summand carry into bit l. Write e_l=#{i:A_i>R}=#{i:I_i>R}. The equality follows from A_i=(R-I_i) mod B. The three complementary carries are C_l-1 precisely when I_i>R, otherwise C_l. Hence the summand in the T9 carry lemma is

    f_l = -2C_l+e_l.                                        (2)

Define the carry of the three part sizes and the two-x-plus-d carry by

    L_l=floor(sum A_i/B),    H_l=floor((2R+R_d)/B).

From I_i=R-A_i+B*1_(A_i>R) and 2x+d=n, we obtain C_l=e_l+H_l-L_l, whence

    f_l=2L_l-2H_l-e_l.                                      (3)

The digit sum identity in T9 gives

    V_u = n-D(x)+Q(u)+max(0,floor(log2 x)-s(x))-sum_l f_l.   (4)

When x=0, only the all-zero four-summand case is possible; it is irrelevant at positive n in a present term. Recall the proof of the bound: C_l=0 gives f_l=0; C_l>=2 gives f_l<0; C_l=1 gives f_l<=1 and equality requires all three I_i>R, hence 3(R+1)<=B+R. Therefore f_l can be positive only when bit l-1 of x is zero, excluding its first zero (R=B/2-1 makes that inequality fail). All carries vanish above the top bit. The count of zero bits strictly after the first zero and below the top is max(0,floor(log2 x)-s(x)), with zero also when x is all ones. Equality in (4) consequently means **f_l=1 at every such available zero bit and f_l=0 at every other bit**. This per-bit statement, not an independence assumption about layers, is the central tool.

For an admissible boundary t, the low t bits of x_t are all ones. Equality requires C_l=0 for l<=t (the all-one residue makes e_l=0), so there are no carries in the lower t columns of alpha_1+alpha_2+alpha_3+d. Equivalently, writing q_b for the number of 1 bits in column b among a,b,c,

    q_b=2+bit_b(d),  0<=b<t.                                (5)

Indeed each alpha_i is the bitwise complement of its part in those t bits. In particular every A_i mod 2^t is at least d, and L_t=2 because their total residue sum is 2(2^t-1)+d, with 2<=d<2^t.

## 3. Equivalence of any two admissible borrowed boundaries

Let t_1<t_2 be two admissible boundaries, u_j=u_(t_j), d_j=2u_j+eps, x_j=h-u_j. Put delta=u_2-u_1. Since bit t_1 of h is set, v2(delta)=t_1. Thus d_2=d_1+2delta, delta>0, and the bound d_2<2^t_2 gives delta<2^(t_2-1) and t_2>=t_1+2. The lower t_2 bits of x_1 equal delta-1, hence its bit t_2-1 is zero, strictly after the first zero at t_1.

For t_1<l<=t_2, write B=2^l and delta_l=delta mod B. Then delta_l is a nonzero multiple of 2^t_1, and

    R_1=delta_l-1, H_l=bit_(l-1)(h).

The second identity follows since for any l>t_1 the first boundary satisfies 2R_1+d_1=2(h mod B)+eps and d_1<B. At l=t_1+1, delta_l=B/2, R_1=B/2-1 and H_l=1; this is the first zero of x_1. At all subsequent l through t_2, H_l=bit_(l-1)(x_1) because x_1 and h agree above the cleared boundary bit. In particular an equality case for the first boundary requires f_l=0 if H_l=1, and f_l=1 if H_l=0.

### 3.1 Equality at the smaller boundary implies equality at the larger

Assume the first term is present and equal. Its low t_1 pattern is (5), with L_(t_1)=2. For t_1<l<=t_2, if H_l=1 then f_l=0 in (3) implies L_l is 1 or 2. If H_l=0 and f_l=1, L_l=1 would give e_l=1 and C_l=0, impossible because C_l=0 forces e_l=0; thus L_l=2. In particular L_(t_2)=2 (the available zero at t_2-1). A drop to L_l=1 cannot subsequently recover to 2 on this interval: any l with L_l=1 has H_l=1, hence bit_l(n)=bit_(l-1)(h)=1. Recovery would demand q_l+1=1+2*2=5, so q_l=4, impossible with three parts. Thus L_l=2 throughout.

The ordinary addition rule q_b+L_b=bit_b(n)+2L_(b+1) now gives q_b=2+bit_b(n) for t_1<=b<t_2. On these positions bit_b(n)=bit_b(d_2), since n mod 2^t_2=d_2-2=(d_1-2)+2delta, and both d_1 and d_1-2 lie in [0,2^t_1). The old low pattern also agrees with d_2 below t_1. This proves (5) with t=t_2 and d=d_2.

It follows that each part residue modulo 2^t_2 is >=d_2. No part can lie in (x_2,x_1]: that interval consists of residues 0,...,delta-1 modulo 2^t_2 because x_2 has its low t_2 bits all ones. Since d_2>delta, the second term is present.

For l>t_2, put R_j=x_j mod 2^l. Then R_1-R_2=delta, since the low residue of h includes its set bit t_2. The interval (R_2,R_1] has only residues <=delta-1 modulo 2^t_2. Thus no A_i lies in that interval, and e_l is identical for the two terms. Their H_l are identical by 2R_j+d_j=2(h mod 2^l)+eps, and L_l only depends on the parts. Consequently f_l is identical. If t_2<J, the first zero of x_2 occurs at t_2, where the desired f_(t_2+1)=0 also agrees with x_1 (its bit t_2 is one). Above that, both have the same bits and the same required values. If t_2=J, x_2 is all ones and the carries above t_2 already vanish for both. With the new low-bit pattern, this proves equality for the second boundary.

### 3.2 Equality at the larger boundary implies equality at the smaller

Assume the larger term is present and equal. The smaller is present because x_1>x_2. Equation (5) for t_2 gives the correct low t_1 pattern automatically because d_2=d_1+2delta. For t_1<l<=t_2, write B=2^l, z=d_2 mod B. Since d_2=d_1+2delta and 2^t_1 divides delta, z>=2; hence L_l=2 by the low pattern and the sum of residues.

We claim e_l=3 when H_l=0 and e_l=2 when H_l=1. If H_l=0, delta_l<B/2 and z=2delta_l+d_1 (no wrap, by the multiple-of-2^t_1 condition and d_1<2^t_1). Every part residue A_i is >=z>delta_l-1=R_1, giving e_l=3.

For H_l=1, write delta_l=B/2+eta. Then z=2eta+d_1<B, with eta a nonnegative multiple of 2^t_1. If eta=0, this is l=t_1+1, and R_1=B/2-1 while z<B/2. By (5) exactly two parts have top bit one, giving e_l=2. If eta>0 and z<B/2, exactly two parts have top bit one and their lower residues are >=z>eta-1; the third top bit is zero and R_1=B/2+eta-1. Again e_l=2. Finally if z>=B/2, the divisibility of eta and bound d_1<2^t_1 imply eta>=B/4 (eta=0 was already handled). All three top bits are one, so comparison with R_1 reduces to comparison of the lower residues with eta-1. This is precisely e_(l-1), with H_(l-1)=1. Induction from the first boundary bit gives e_l=2 also in this case.

Substituting in (3), f_l=1 for H_l=0 and f_l=0 for H_l=1, as required for x_1. For l>t_2 the same threshold-interval argument in Section 3.1 shows the two f_l agree, with the same required values. Thus the first boundary is equal. This completes the equivalence proof.

### 3.3 A simultaneous explicit equality witness

Let m=2^J-1 and choose (a,b,c)=(m,m,2(h-m)+eps). For any admissible boundary put q=x_t-m. If t<J, q>=0 is a multiple of 2^t with v2(q)=t; if t=J, q=0. We have c=2(q+u)+eps and x_t-c=m-q-d. The latter is nonnegative: if t<J, then q is a multiple of 2^t and q<=2^J-2^t, while d<2^t; if t=J it follows directly from d<2^J. Thus the term is present. The digit counts are s(a)=s(b)=J, s(c)=s(q)+s(u)+eps, and s(x_t-c)=J-s(q)-s(d) because q and d have disjoint support and m is an all-one J-bit mask. Also s(x_t-a)=s(x_t-b)=s(q). Substitution into (1) gives

    V_u=n-s(x_t)-J+d-s(u)-eps.

If t<J then x_t has bit length J+1 and a zero at t, so D(x_t)=s(x_t)+J. If t=J then x_t=m, D(x_t)=2J=s(x_t)+J. In both cases V_u=n-D(x_t)+Q(u). This establishes nonzero common leading parity for the admissible layers.

## 4. Unique even maximum: the two small layers are strictly inferior

Suppose now eps=1, h is even, X={h}, and s(h)<J. By the T4 boundary score formula, if t=v2(h)>=2, its u=1 boundary has gain t-2>=0, contradicting uniqueness. Therefore h=2 mod 4. Let the first further zero below the top bit be at position r>=2 (it exists because s(h)<J).

At u=0, x=h and d=1. In the first bit the three alpha_i have either one or three odd entries. Including d, C_1 is 1 or 2 and e_1 is 1 or 3, in both cases f_1=-1. If another f_l is negative, (4) already gives a gap of at least two. Otherwise suppose all other f_l are nonnegative. For 2<=l<=r, R=2^l-2. C_l>=2 would be negative, and C_l=1 with f_l>=0 requires at least two residues I_i>R, whose sum with d is >=2(2^l-1)+1>2^l+R, impossible. Hence C_l=0 for all these l. In particular the sum of the three low r-bit residues plus d equals 2^r-2, and each alpha residue is <=2^r-3. At l=r+1, the residue R=2^r-2 because bit r is zero. To have f_l=1 requires all three I_i>R, so all three have their r-th bit set. Their new residue sum with d is then 3*2^r+(2^r-2)=4*2^r-2, incompatible with C_l=1 and B+R=3*2^r-2. Thus the available positive contribution at this further zero is missing. In either case the termwise gap of u=0 is at least two.

At u=1, x=h-1 is 1 mod 4, d=3. If this term is present, at l=2 we have R=1 and C_l>=1 because d=3. C_l>=2 is negative; C_l=1 gives sum I_i=2 and so e_l<=1, also negative. Therefore its termwise gap above its own layer bound is at least one.

## 5. Counting the only possible contributors

Uniqueness gives M=D(h), and every u>0 has score <=M-1. For a non-boundary x<h, choose the largest x_t in its T4 prefix class; then D(x)<=D(x_t), but u>=u_t+1. Each u_t is odd since h is even (all set bits t>=1), so Q(u_t+1)-Q(u_t)=1+v2(u_t+1)>=2. Such a non-boundary has score <=M-3. A boundary has score M+t-2u_t because u_t is odd. The u=1, t=1 layer has score M-1, but Section 4 excludes it at valuation n-M+1. All other boundaries of score M-1 satisfy t=2u_t-1 with u_t>=3, hence t>=5 and 2u_t+1<2^t; they are admissible.

The u=0 and u=1 exclusions, and T9's termwise bound for every other layer, show that all contributing terms at valuation n-M+1 are exactly the equality cases of those N(h) boundaries. By Section 3 they are simultaneously equal or simultaneously non-equal on any fixed part triple. The normalized mod-2 sum is consequently N(h) times their common indicator. Section 3.3 proves this indicator can be one. If N(h) is odd, that explicit witness attains n-M+1; if even, every permanent has valuation >=n-M+2. T8b supplies the matching universal upper bound. For s(h)=J, T6 already provides exact excess 1 via K_(1,h,h). This completes T10.

## 6. Reproduction and limits

Run python3 sims/rank2_unique_even_boundary.py (imports the T9 script). Local exact output:

    PASS 244 moderate boundary families; 257393 layer comparisons; 241 T9 exact orders; 14861 direct graph profiles; 11953 huge triples (10 positive witnesses)

The test uses the literal individual factorial digit valuations rather than reimplementing the carry proof, compares the closed formula to T9 and to direct exact small permanents, and includes multiple near-optimal layers at t=5 and t=69, plus samples up to 121-bit h. The tests are diagnostic, not premises. General tied-maximizer excess is still given algorithmically by T9, not by a simple closed formula; T10 eliminates the unique-even residual and introduces a direct equality invariant that may simplify the tied-layer case. No independent review or external-priority clearance is claimed.

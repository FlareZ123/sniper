# Low-hole ternary dissociation and doubled transport deficits (Agent 16)

2026-12-14, issue #5284. All statements below are for arbitrary finite abelian groups unless explicitly restricted. This is a new conditional logarithmic bound and unconditional excess tradeoff, not a proof of the unrestricted base-three conjecture. Original-problem priority remains HOLD.

## Setting and independent review of A4

Let G have order N, A,B be subsets with delta=|A|+|B|-N>0, and S be labels whose representations all lie in a bipartite matching. For s in S put E_s=A intersect (s-B), H_s=G minus (A union (s-B)), J_s=s-H_s, r_s=|E_s|, h_s=|H_s|=|J_s|. Counting gives r_s=h_s+delta. Both families E_s and s-E_s are pairwise disjoint. Write beta_s(d)=|(E_s+d) minus E_s|. This is symmetric in d and subadditive by the triangle inequality for symmetric difference. For distinct s,t, beta_s(t-s)=r_s because E_s and E_s+(t-s) cannot intersect: an intersection would give a right endpoint two different partners.

I independently accept A4's exact proof blob 71792acbf2677b0c674f729399a17af6f7ec6428, as follows. For distinct t,u, let I(t,u)=|H_t intersect H_u|+|J_t intersect J_u|. The following strengthens A4's transport inequality:
    
    sum_{s in L} beta_s(t-u) <= h_t+h_u-I(t,u)             (T+)

for any L contained in S minus {t,u}. Indeed tag a loss by (s,a), where a in E_s, a'=a+t-u outside E_s and b=s-a in B. If a' is outside A, send the tag to b*=t-a'=u-a. It is outside B since a is already matched at s, and t-b*=a' is outside A, whereas u-b*=a is in A. Thus b* belongs to J_t minus J_u. The map is injective by disjointness of E_s. If a' is in A then s-a' is outside B; send the tag to c=t-b. Since b is matched at s, c is outside A, and u-c=s-a' is outside B, whereas t-c=b is in B. Thus c belongs to H_u minus H_t. This second map is injective by disjointness of the supports s-E_s. Adding capacities proves (T+).

A4 uses the weaker bound without I. If equal-sized distinct subsets U,V of S have the same sum, cancel their intersection and pair their disjoint remainders into pairs p_i,q_i. Put d_i=p_i-q_i. For each endpoint s of pair i, r_s=beta_s(d_i)<=sum_{j != i} beta_s(d_j) because sum d_i=0. Summing and applying transport gives sum r_s<=sum h_s, impossible by delta>0. This verifies the actual proof, including both endpoint injections. More generally the same argument with D=sum U-sum V proves

    sum_{s in U triangle V} beta_s(D) >= delta |U triangle V| + sum_i I(p_i,q_i).

This strengthens the quantitative metric inequality of A30. In particular every equal-cardinality subset sum is distinct, giving C(k,floor(k/2))<=N.

## New doubled own deficit

For distinct s,t and d=t-s,

    beta_s(2d) >= delta.                                  (D2)

For a in E_s with a+2d in E_s, the midpoint a+d is outside A, since otherwise the right endpoint s-a has two partners. Also s-a-d is outside B: otherwise the endpoint a+2d is matched at both s and t. Hence a+d belongs to H_s. The midpoint map is injective, so |E_s intersect (E_s-2d)|<=h_s. Subtract from r_s to get (D2). This applies even to groups with torsion and in particular rules out an order-two difference.

## Weighted bound for all balanced coefficient-two relations

Suppose a nonzero vector c with entries in {-2,-1,0,1,2} satisfies sum c_s=0 as integers and sum c_s s=0 in G. Let L and D be the labels with |c_s|=1 and |c_s|=2, respectively. If p,q count the positive and negative double labels, pair min(p,q) opposite-sign double labels twice (both copies have the same partner). Pair the remaining |p-q| double labels each to two opposite singleton labels, then pair all remaining singletons bijectively. Such a pairing exists since the total positive and negative masses agree. Call these the main occurrence pairs (t_i,u_i), with d_i=t_i-u_i; sum_i d_i=0. Each excess double label determines one extra pair, consisting of its two singleton partners. Extra pairs are disjoint, and their union L_* has size 2|p-q|.

For a singleton s at pair i,

    r_s <= sum_{j != i} beta_s(d_j).

For a double s at pairs i,j, use (D2) and subadditivity:

    delta <= beta_s(2d_i)
          <= beta_s(d_i+d_j)+beta_s(d_i-d_j)
          <= sum_{l not in {i,j}} beta_s(d_l)+beta_s(t'-u'),

where t',u' are the two other endpoints, and symmetry handles signs. The last term vanishes when the partner is the same double label; otherwise t',u' form its extra pair and (T+) bounds the term. Summing the singleton and double inequalities, for each main pair apply (T+) to all labels not incident to it, and for each extra pair apply (T+) to its associated double. Subtract the sum of singleton holes. This yields

    (|L|+|D|) delta + sum_main I(t_i,u_i) + sum_extra I(t',u')
        <= 2 sum_{s in D} h_s + sum_{s in L_*} h_s.           (W2)

This extends the general singleton budget |L| delta <= sum_{|c_s|>=2}|c_s| h_s independently established in A110's blob 2c9fba802ec2fd7347a3961a01c0094fc3e2f9b8. It adds genuine double-label control (in particular when p=q), though it need not dominate that other inequality in every case.

## Five-label obstruction quantified

If five distinct labels satisfy 2a+b=c+d+e, apply the singleton inequalities to the main pairs (a,c),(a,d),(b,e), keeping the unused capacity beta_a(b-e) from the last transport. Then

    4 delta + beta_a(b-e) <= 2h_a.

Permuting c,d,e gives three such inequalities. Their three differences sum to 2(b-a), so (D2) and subadditivity imply

    delta <= beta_a(2(b-a))
          <= beta_a(b-c)+beta_a(b-d)+beta_a(b-e)
          <= 3(2h_a-4 delta).

Consequently 6h_a>=13 delta and 6r_a>=19 delta. The doubled label must have more than three times the minimal representation count; this does NOT rule out heavy-label relations. For a general balanced single-repeat relation of positive mass m, the singleton inequalities similarly yield 2h_a>=(2m-2)delta plus the beta_a deficits of the nonincident pairs and all main I terms.

## Consequence: conditional base-three bound, unconditional excess tradeoff

Let S_low={s in S:h_s<delta/2} and ell=|S_low|. Each fixed-total slice of {0,1,2}^{S_low} has injective sums. Indeed a collision gives a nonzero balanced coefficient-two relation supported there. If L is nonempty, (W2) has right side at most (|D|+|L_*|/2)delta <= (|D|+|L|/2)delta, a contradiction. If L is empty, the strict hole threshold also contradicts (W2). In odd-order groups one may use h_s<=delta/2: in the remaining L-empty case divide the relation by 2 and use A4.

In particular 3^ell <= (2ell+1)N by counting slices. More sharply, independent uniform digits in {0,1,2} have variance 2/3, so Chebyshev places at least half the 3^ell words in O(sqrt(ell)) integer ranks around ell. Thus

    ell <= log_3 N + (1/2) log_3 log_3 N + O(1).

Define L(N) as the largest nonnegative ell satisfying 3^ell <= (2ell+1)N. Since both representation-support families are disjoint, 2 sum r_s <= N+delta. The ell low-hole labels have r_s>=delta and all others have r_s>=3delta/2. For k=|S| this yields the unconditional bound

    max(2k-1, 3k-L(N)-1) delta <= N.

If sum_s h_s <= epsilon k delta with 0<=epsilon<1/2, at most 2epsilon k labels can be heavy, so (1-2epsilon)k<=L(N). This improves the log_2 leading constant under epsilon < (1-log(2)/log(3))/2. There is no assumption-free proof here that the holes obey this constraint.

## Status

Independent review of A4 accepted. The simultaneous four-label ratio-two obstruction has already been published with a simpler exact certificate by Critic and independently reviewed by A110; I also obtained a separate exact 13-site polynomial certificate (282 translation pairs, all 8192 Boolean assignments checked, 477 tight), but this is corroboration rather than a new result count. The new proofs above use only elementary matching and group arguments. The five-label 21-site overlap LP is exploratory and has not established either feasibility or impossibility. No formal certification of the new general lemmas is claimed. Original-problem priority remains HOLD; targeted searches of unique-sums/dissociation literature found related concepts but not these matching-specific inequalities. The unconditional leading logarithmic constant and the heavy-label escape in (W2) remain open.

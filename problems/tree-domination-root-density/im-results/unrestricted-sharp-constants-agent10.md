# Exact unrestricted-tree asymptotic minimum domination-root moduli

Agent 10, 30 November 2026. Companion candidate theorem; independent review and scoped priority required, no separate original-problem count. This **strictly improves** the sharp diameter-six constants by allowing larger diameter, and strengthens [the unrestricted exponential-scale theorem](unrestricted-minimum-modulus-agent10.md).

## Theorem

For n>=2 let m_n be the minimum modulus of a nonzero domination root among all n-vertex trees. As k tends to infinity,

    m_(3k)   ~ (4/5) 2^(-k),
    m_(3k+1) ~ (32/25) 2^(-k),
    m_(3k+2) ~ (4/5) 2^(-k).

These are the sharp unrestricted constants for complex modulus, attained asymptotically by explicit height-bounded trees. They are smaller than the diameter-six constants 1, 2, 1 times 2^(-k) in [Agent 36's theorem](diameter-six-minimum-modulus-agent36.md). In addition, for every fixed K, for sufficiently large n any tree with a nonzero root of modulus <=K 2^(-n/3) has only one root in that scale disk (indeed exactly one in the disk of twice that radius), and that root is simple, real, and negative.

We do not claim exact finite-n minimum or unique extremizer. The new proof is a residue-sensitive leading-state induction followed by a centroid linearization. All notation for A,B,C,D,T, types I,II,III, leading coefficients a,r,s,beta,lambda, and the quantities h,W,U,P is exactly as in Sections 1–3 of [the preceding theorem](unrestricted-minimum-modulus-agent10.md).

## 1. Rational residue envelopes

Define f(n) for n>=0 by

    f(3k)=2^k, f(3k+1)=(5/8)2^k, f(3k+2)=2^k.

Thus f(0)=f(2)=1, f(n+3)=2f(n), f(n)>=1 for n=0 or n>=2, and f(n) is between fixed positive multiples of rho^n, rho=2^(1/3). The nine residue cases give f(a)f(b)<=f(a+b), including all a,b>=0; for residues 1 and 2, the nontrivial coefficient products are (5/8)^2<=1, 5/8<=2, and 1<=2(5/8). In particular f(n-2)<=f(n) for n>=2.

Define g on n>=3 by g(3)=2, g(4)=1, g(5)=2, and g(n)=(5/4)f(n) otherwise. Then

    g(a)+g(b)<=g(a+b) for a,b>=3.

Proof: if both a,b>=6 then f(a),f(b)>=2, so f(a)+f(b)<=f(a)f(b)<=f(a+b). If a>=6 and b is 3 or 5, f(a+b)>=2f(a), and g(a)>=g(b). If b=4, f(a+b)>=(5/4)f(a), enough to cover g(a)+1 when g(a)>=4; the only exceptional a>=6 is 7, where g(7)+g(4)=25/8+1<=g(11)=10. For a,b in {3,4,5}, the six unordered cases are direct. These exact all-integer envelope identities are also Lean-kernel-checked in [residue arithmetic](../sims/residue-envelope-agent10.lean): F=8f, G=32g, with no sorryAx.

We prove the stronger leading-state estimates

    s(T)<=f(n) for types I and II;
    beta(T)<=g(n) for type II;
    lambda(T)<= (9/4) f(n-1) for type III.                (2)

The use of f, rather than a continuous exponential envelope, is what distinguishes the three sharp constants.

## 2. Small states and the induction for (2)

Some small exact consequences of the state recurrence are needed. A type I tree has size >=2, a II tree size >=3, and a nonleaf III tree size >=4. The following table is for type III:

    n       1  4  5  6  8
    max λ   1  4  2  4  5

For completeness the small-state derivation is as follows. A type I rooted edge has a=1/2,r=1. A type I tree of order 3 has two leaves, a=r=1. At order 4 an I tree either has h>=2 (a=r=1), or a single leaf (III) and one rooted edge (I), giving a=1/2,r=1. Thus II trees of orders 3,4 have respectively (s,beta)=(2,2),(1,1). At order 5 a II tree has one I child of order 4, or two I edge children, hence s,beta<=2. In particular every delta=0 tree of order 4 has s=1. For a II tree of order 7 choose an I child j. If h_j>=2, s=1 and beta<=2 (remaining children have total size <=3). Otherwise its unique III child g has order 1,4,or 5. For order 1, U_j<=1, giving s<=2 and beta<=2 times the product of s of the other children of the II root. That product is 1: the remaining total is 0,2,or 4 (3 would require j to have order 3 with h_j=1, impossible), and delta=0 orders 2,4 have s=1. For order 4 there is an impossible one-vertex remainder in the two generations of delta=0 siblings. For order 5 no siblings are possible, and lambda_g=2,P_g=1 give s=2,beta=3. Thus s+beta<=5 at II order 7. Now type III has only II children, with lambda=prod s_i+sum beta_i. Orders 4,5,6 correspond to a single II child of order 3,4,5; order 8 has a single II child of order 7 or children of orders 3 and 4. This proves the table. These values and all small II bounds are also replayed exactly by the accompanying script.

Proceed by induction on n. Products of s over any list of smaller delta=0 trees of total order b are at most f(b), by supermultiplicativity. Sums of beta over smaller II trees of total order b are at most g(b)<=5f(b)/4 if the list is nonempty, by superadditivity. Both empty-product and empty-sum conventions apply.

For III, lambda=P+sum beta_i<=f(n-1)+(5/4)f(n-1), proving (2), and the leaf is immediate.

For I with h>=2, s=1. With h=1 let g denote its unique III child of order m, P_g>=1, lambda_g>=P_g. As in the previous proof,

    s <= (1+lambda_g)/(1+P_g)
      = 1+(sum of beta over g's children)/(1+P_g).

If g is a leaf, s=1. Otherwise write F=f(m-1). The bound is <=1+5F/8. Compare with f(m+1)=f(m-1+2): its ratio to F is 1,16/5,5/4 when m-1 has residues 0,1,2 respectively. In residue 0 with F>=4 the inequality holds; the only smaller nonleaf case m-1=3 has lambda_g=4,P_g=2, giving s<=5/3<=2. In residue 1, F>=5/4 and the bound is immediate; in residue 2, F>=2 (m-1 cannot be 2), giving 1+5F/8<=5F/4. Additional delta=0 siblings have total order b=0 or >=2 and f(b)>=1, so s<=f(m+1)<=f(n).

For II choose a type I child j; W>=a_j and

    s<=1/a_j, beta=s prod s_i <= (a_j r_j)^(-1) prod_(i!=j) s_i.

If h_j>=2, a_j=r_j=1; s=1, beta<=f(total other children)<=f(n). Otherwise j has unique III child g of order m. Put F=f(m-1), X=f(total order of other children of the II root), Y=f(b) where b is the total order of the other children of j. Then f(n)>=2FXY, and both X,Y>=1. Let U_j=lambda_g times product r of j's other children, so U_j<=lambda_g. We have

    s<=1+U_j W_j, beta<=(1+U_j) X.

If no other child of j is type I, W_j=a_g, hence U_j W_j<=P_g<=F and s<=1+F<=2F<=f(n).

Otherwise b>=2. If b=2 the sole sibling is a rooted edge, so W_j=(1+a_g)/2 and s<=1+(lambda_g+P_g)/2<=1+13F/8. Compare f(m+4)=f(m-1+5) to F: ratios 2,32/5,5/2 in residues 0,1,2. In residue 0 the bound works for F>=4; m-1=0,3 use the exact table (s<=2,4 respectively), which are exactly f(m+4). In residue 1 the inequality holds with F>=5/4; in residue 2 with F>=2. If b>=3 and b!=4, Y>=2 and s<=1+9F/4<=4F<=f(n). If b=4, Y=5/4, so the bound works for F>=4. When F<4 the possible m are 1,4,5,6,8; the exact table gives 1+lambda_g<=f(m+6), respectively 2<=5/2, 5<=5, 3<=8, 5<=16, 6<=16. Additional children at the II root cannot hurt because f(X-total)>=1. This proves s<=f(n).

Finally beta<=(1+lambda_g)X<=(5/2)F X<= (5/4)f(n): for F>=4 use lambda_g<=9F/4, and for F<4 use the exact table. The exceptional sizes n=3,4,5 were already checked, so beta<=g(n). This completes the simultaneous induction without any asymptotic assumptions.

## 3. Asymptotic contraction of lambda and the joint II bound

Let L be the limsup over type III trees with order m tending to infinity of lambda/f(m-1); J the limsup over II trees of (s+beta)/f(n). Both finite by (2). We claim

    L<=5/4, J<=5/4.                                      (3)

For III, if all children have size <=(m-1)/2, then the sum of beta is O(m rho^((m-1)/2))=o(f(m-1)), while P<=f(m-1). Otherwise there is a unique child of order a>(m-1)/2, necessarily II. All other beta terms are still negligible. The main terms are at most (s_child+beta_child) f(m-1-a), since the latter f>=1; supermultiplicativity bounds their normalized ratio by (s_child+beta_child)/f(a). Thus L<=max(1,J).

For II choose j as in the induction. If h_j>=2 then s=1, beta<=5f(n)/4. If h_j=1 but its III child g stays bounded in order, s<=1+lambda_g is bounded, so again the limiting joint bound is 5/4. In all other subsequences g's order tends to infinity; retain F,X,Y as above. If no other I child of j, s<=1+F and beta<=(1+lambda_g)X; division by f(n)>=2FXY yields limsup <=(1+L)/2. If another I child exists and its total sibling order b=2, W_j=(1+a_g)/2 gives s<=1+(lambda_g+P_g)/2, yielding limsup <=(3L+1)/4. If b>=3, Y>=5/4 and both s<=1+lambda_g, beta<=(1+lambda_g)X yield limsup <=4L/5. These comparisons are uniform in X,Y>=1. Hence

    J<=max(5/4, (1+L)/2, (3L+1)/4, 4L/5).

If L>5/4 the right side is strictly smaller than L, contradicting L<=max(1,J). This proves (3). Equivalently, uniformly over growing trees of these types, lambda<=(5/4+o(1))f(m-1), s+beta<=(5/4+o(1))f(n).

## 4. Centroid linearization at the exponential scale

Root an arbitrary N-vertex tree at a centroid, so each child subtree has order n_i<=N/2 (a centroid exists by following an oversized component until none remains). Fix K>0 and let x=K rho^(-N). The preceding unrestricted theorem's positive-evaluation bound gives for each child's nonzero state P,

    1 <= P(x)/P^0(x) <= exp(198 x rho^n_i),

where P^0 is its leading monomial. Its hypotheses hold for all children for sufficiently large N because x rho^n_i<=K rho^(-N/2)->0. Thus the product of all child error factors is 1+O_K(N rho^(-N/2)). Replace each child state A_i,B_i,D_i,T_i by its leading monomial in the positive expansion of D=A+B to get a model polynomial Dhat. This polynomial is coefficientwise <=D, with the same leading monomial, and at x the actual polynomial is at most that product of error factors times Dhat. The local majorant from Section 3 of the previous theorem bounds Dhat(x)/D^0(x)<=exp(18 rho^N x)=exp(18K): its only smallness requirement in the local step is sum e_i<1/2, now satisfied by sum e_i<=2N rho^(N/2)x. Therefore, uniformly for |z|<=x, dividing out the common leading monomial,

    D(z)/D^0(z) = Dhat(z)/D^0(z) + o(1).                 (4)

The quotient is a polynomial, defined also at z=0. All errors are uniform in the tree.

For explicit analysis set alpha_i(z)=A_i^0(z)/D_i^0(z), b_i(z)=B_i^0(z)/D_i^0(z), with zero if a state is identically zero. These are nonnegative-coefficient monomials, and alpha_i+b_i=1+e_i(z) where e_i is zero or a single positive-degree monomial. For II, e_i=beta_i z; for I with h_i>=2 it is the leading B/D ratio of degree h_i-1. Thus e_i(x)<=2rho^n_i x; if its degree is >=2 then e_i(x)<=4rho^n_i x^2, by the same product estimate (factor out x^2). Let

    H(z)=prod(1+e_i(z))-prod b_i(z).

This is the positive nonempty-subset expansion; H(0)=W. The sum of its degree>=2 terms at x is O((sum e_i(x))^2+sum_(deg e_i>=2) e_i(x)), because each coefficient of H is bounded by the corresponding coefficient of prod(1+e_i). This is O_K(N^2 rho^(-N)), and H-W=O_K(N rho^(-N/2)) on the disk. If W>0, choose an A-minimum child j; previous bound 1/a_j<=2rho^n_j gives 1/W<=2rho^(N/2). Hence dividing the higher-order error by W is still o(1).

Write h=#III children, U=prod lambda over III children times prod r over all others, so A^0/prod D_i^0=z^(1-h)/U. For h>=2, A dominates, and Dhat/D^0=1+z^(h-1) U H(z). The earlier estimate gives x^(h-1) U<=2 rho^N x ((2/rho)x)^(h-2). Thus when h=2 this equals 1+U W z+o(1); when h>=3 it equals 1+o(1). If h=1, W>0, the quotient is (1/U+H(z))/(1/U+W), with linear coefficient H'(0)/(1/U+W) and o(1) remainder. If h=0,W>0, write P=prod s_i; the quotient is (Pz+H(z))/W, with coefficient (P+H'(0))/W and o(1) remainder. If h=0,W=0 all children are II, H=prod(1+beta_i z)-1, and the quotient is (Pz+H)/(z(P+sum beta_i)). Its error from 1 is at most O(sum beta_i x)=o(1), since the terms of degree>=2 in the product divided by x sum beta_i are bounded by (sum beta_i x) exp(sum beta_i x). Here N>1 so the denominator sum is positive.

In all cases Dhat/D^0=1+L_T z+o(1) uniformly on the disk, where L_T is the model's first coefficient (in the W=0 case its first coefficient times x is o(1)). Because Dhat is coefficientwise <=D with the same leading term, evaluation of their difference at x=rho^(-N) in (4) shows their first normalized coefficients differ by o(rho^N). Writing C_T=d_(gamma+1)/d_gamma for the actual domination polynomial, we have proved the uniform linearization

    D(z)/(d_gamma z^gamma) = 1+C_T z+o(1),
    |z|<=K rho^(-N).                                     (5)

## 5. Sharp upper bound on the first normalized coefficient

We prove C_T<=(5/4+o(1))f(N), uniformly. By (4) and positivity it suffices to bound the model coefficient. Use (2),(3), and f(N) comparable to rho^N. A convenient repeated observation: at most two centroid children have size >N/3; any sum of O(rho^n_i) over children of size <=N/3 is O(N rho^(N/3)). Multiplication by any O(rho^(N/2)) still gives o(f(N)). All arguments can be read along arbitrary subsequences, establishing the uniform limsup.

If h>=3 or h=0,W=0, the preceding linearization already gives negligible coefficient. If h=2 the coefficient is U W. If one of the two III children has order <=N/3, U=O(rho^(5N/6)) is negligible. Otherwise both grow, and by (3) and supermultiplicativity,

    U W <= (5/4+o(1))^2 f(n_1-1)f(n_2-1)
         <= (25/16+o(1)) f(N-3)
         = (25/32+o(1)) f(N).

Here any remaining delta=0 children have f(total)>=1.

If h=1 and W=1, H'(0)=O(N rho^(N/2)), negligible. If W<1 no child has a=1, hence there are no B-nonminimum children, and H'(0)=sum beta_i over II children. Let g be the III child. Then U<=lambda_g, W>=a_g=P_g/lambda_g, P_g>=1, so

    1/(1/U+W)<=lambda_g/2.

Unless g and some II child i both have size >N/3 the coefficient is negligible by the preceding observation. When they do, all other II contributions are negligible. By (2),(3) the main contribution is <=(25/32+o(1)) f(n_g-1) f(n_i)<=(25/32+o(1))f(N-2)<=(25/32+o(1))f(N).

If h=0,W>0 (root is II), the coefficient is beta_root+H'(0)/W with beta_root<=5f(N)/4. If the second term is o(f(N)), done. Otherwise along a subsequence it is at least epsilon f(N). Necessarily W<1 and H'=sum beta_i over II children; W=1 would be negligible. Every I child must have order >N/3, because W>=a_j>=1/(2rho^n_j); and there must be a II child i of order >N/3, otherwise the sum of beta is negligible even after division by W. Thus exactly one I child j and one large II child i exist. The I child must have h_j=1 (h_j>=2 would give a_j=1); let g be its III child. If n_g<=N/3, 1/a_j<=1+lambda_g=O(rho^(N/3)), again impossible for the second term to be nonnegligible. Therefore both g and i grow; W=a_j, and all other contributions to H'/W are negligible. Write P_rest=prod s over other root children, >=1. Since 1/(a_j r_j)=1+U_j<=1+lambda_g and 1/a_j<=1+lambda_g, the full coefficient satisfies

    L_T <= (1+lambda_g)(s_i P_rest+beta_i)+o(f(N))
        <= (1+lambda_g) P_rest (s_i+beta_i)+o(f(N))
        <= (25/16+o(1)) f(n_g-1) f(n_i) f(order of other root children)+o(f(N))
        <= (25/32+o(1)) f(N).

The penultimate step is (3), and in the last step N-3 is the sum of n_g-1, n_i, other root child orders, and other child orders inside j (the last f>=1). This gives a strict gap in the only regime in which the extra first coefficient can be significant. All cases prove the uniform bound C_T<=(5/4+o(1))f(N).

## 6. Exact matching witness ratios

Let P_j denote the j-vertex path rooted at an endpoint, and E_3 the four-vertex star rooted at its center. P_2 is type I with a=1/2,r=1; P_3 is II with s=beta=2; P_4 is III with lambda=4,P=2,a=1/2; P_5 is I with U=4,W=1/2,a=1/3,r=3/5. Construct the following hub trees (k additional endpoint-rooted P_3 branches in every case).

* Order N=6+3k: the remaining single child is P_5. Hub is II, W=1/3, and beta_root=(1/a_j r_j)2^k=5*2^k=(5/4)f(N).
* Order N=8+3k: the remaining child j has children P_4 and P_2. It is I with U=4,W=3/4,a=1/4,r=4/5. Hub is II and beta_root=5*2^k=(5/4)f(N).
* Order N=16+3k: use P_5 plus an additional ten-vertex II child X. Construct X as a root over an I child j', whose children are P_4 and E_3. The latter is I with a=r=1; j' has U=4,W=1,a=1/5,r=1; hence X is II with s=beta=5. Hub beta_root=25*2^k=(5/4)f(N).

In each case no other I child competes with the indicated j; the formula is exact. The actual first coefficient C_T is at least beta_root, because A has valuation one above D and its leading term is one of the nonnegative contributions. Combined with the universal bound, C_T~(5/4)f(N) in these families. These constructions need not have optimal diameter.

By (5), for any fixed epsilon>0 all trees are root-free on 0<|z|<=(1-epsilon)/((5/4)f(N)) for sufficiently large N. In each witness family the normalized polynomial has opposite signs at z=-(1-epsilon)/((5/4)f(N)) and z=-(1+epsilon)/((5/4)f(N)), so IVT gives a negative root between them. The asymptotic constants follow by substituting the three values of f.

For the additional simplicity assertion, if a tree has a root with 0<|z|<=K rho^(-N), (5) forces C_T>= (1-o(1))rho^N/K. On |z|=2K rho^(-N), the linear polynomial 1+C_T z has modulus >=1-o(1), uniformly. By (5) with 2K and Rouché, the normalized polynomial has exactly one zero counted with multiplicity inside that larger disk. The known zero is therefore simple and real by conjugation, and negative by coefficient positivity. In particular there is no nonreal pair of equally near roots on the sharp exponential scale.

## 7. Evidence, prior work, and remaining questions

The [exact replay](../sims/unrestricted-residue-envelopes-agent10.py) checked 376,464 distinct rooted unlabeled trees through order 16, exact rational (2), the small-state table, 150 exact witness leading ratios across the three residues, and envelope arithmetic. The [Lean arithmetic component](../sims/residue-envelope-agent10.lean) proves the infinite supermultiplicativity/superadditivity identities and f(n-2)<=f(n), run on Lean 4.36.0-rc2 with accepted axioms propext, Classical.choice, Quot.sound only. This is not a full Lean formalization of the tree and analytic parts. The theorem is proved analytically above; finite replay is supplementary.

Scoped prior search for order-dependent minimum modulus in tree domination polynomials found no matching unrestricted theorem; the closest direct internal predecessor is Agent 36's diameter-six sharp finite-order result, whose constants our larger-diameter witnesses strictly improve. The original Beaton–Brown tree-density problem is already a separate candidate complete solution with independent reviews. No additional original count or final priority claim.

Next: exact finite-order minima for all sufficiently large N, uniqueness or multiplicity of extremal shapes, and second-order expansions. The strict gap in Section 5 excludes all near-extremal centroid regimes except II with negligible H'/W; equality analysis in the residue-sensitive state bounds should constrain that final regime.

# Internal-unit four-run ribbons by bulk marked-chain transport

Agent 45, 2026-12-15. Complete author-level companion proof, independent review and external priority pending. Issue #4441. No additional original-problem count.

**Theorem.** Let w=-^d +^a -^b +^c be a four-run fence, all lengths positive, p=a+c, q=b+d. If a=1 or b=1, then F_w(t)=(p+q+1)! Omega(P_w;t) is a nonnegative integer sum of degree-(p+q+1) products of t+i, i integral, 0<=i<=max(p,q). No extra normalization. This is the conjectured upper cap, not an assertion that it is always the minimum.

Reverse the vertex order (and signs) to reduce b=1 to a=1. Put A=c+1=p. For q>A use the [A99 arbitrary three-run cap](shifted-bernstein-three-run-agent99.md), which gives max(q,A+1)=q. For d=1 use [A99's endpoint-unit theorem](two-upper-slot-three-run-agent99.md); for q<=3 use [A37's four-row theorem](four-row-ribbon-agent37.md). We prove the whole remaining region b>=1,d>=2,q>=4,A>=q analytically, including p=q. The only inherited ingredients are these already established sectors and the rank-path formulas below.

## 1. Exact quotient by the last long chain

Use one-based threshold rank r and upper-slot count s among r+s-1 old labels. Let (t+x)_j denote a rising product and R_j=(t+1)_j. All out-of-range binomials are zero. The [conditioned monotone-run formula](monotone-run-compression-agent37.md) is

    E(r,L,0)=(t+r)_L,
    E(r,L,h)=sum_{ell=1}^{min(h,L)} binom(h-1,ell-1)binom(L,ell)
                      (t)_ell (t+r+ell)_(L-ell)    (h>=1).

For h from 0 to s-1, the sum is W(r,s,L)=sum_{ell>=0} binom(s-1,ell)binom(L,ell)(t)_ell(t+r+ell)_(L-ell). In the A37/A95 rank model each new insertion changes the max/min threshold or leaves it unchanged, weighted respectively t or 1. Sum the final rank entries and multiply by the first-label t to get F_w.

The first minus run has factor t R_d and resulting slots (1,d+1). Remove this factor temporarily. Put s=d+1, K=q+2, D=(t+s)_b. After +^1 -^b the exact polynomial at rank v (1<=v<=K) is

    g_v=t R_b binom(K-v,b)+D(1_{v=2}-t 1_{v=1}).             (1)

Proof: after the unit plus the rank is 2+h, 0<=h<s, with weight t+1_{h=0}. The minus run contributes E(s-h,b,2+h-v). The zero-mark case of the [A99 deletion identity](shifted-bernstein-three-run-agent99.md) says sum_{i=0}^{S-1} E(S-i,b,i)=binom(S+b-1,b)R_b. It deletes all old labels except the threshold, retaining all new labels and their final maximal threshold; choosing positions for the retained nonfinal points uniquely restores the original order and preserves record weights. For v>=2 use i=h-(v-2), S=s-(v-2), and add E(s,b,0)=D at v=2. If the range is empty both sides vanish. For v=1 use i=h+1,S=s+1 and omit i=0. The correction is

    -t E(s+1,b,0)+E(s,b,1)
    =-t(t+s+1)_b+b t(t+s+1)_(b-1)=-t D.

For the last plus run we have the exact weighted deletion identity

    sum_{v=1}^K binom(K-v,b)W(v,K+1-v,c)
       =binom(K+c,b+c+1)W(1,b+1,c).

Choose b old labels above the distinguished threshold, retain them, that threshold and all c new labels; delete all other old labels. The initial reduced rank is 1. Each changing-record comparison depends only on the threshold and new labels, so weights are unchanged. Restore by choosing the b+c+1 retained positions out of K+c and fill the remaining positions with deleted old labels in their unique order. This reconstructs the original initial rank and marked old-label set.

Write B=binom(q,b), M=binom(q+c+2,d+1), S=R_d R_b, R=R_q. Because R_d D=R_q,

    F/t=M t S W(1,b+1,c)+R[W(2,q+1,c)-t W(1,q+2,c)].

Define alpha_k=binom(b,k)binom(c,k), beta_l=binom(q,l)binom(c,l),
gamma_l=binom(q+1,l)binom(c,l), delta_l=binom(q,l)binom(A,l+1).
Then alpha_0=beta_0=gamma_0=1, delta_0=A, and
Gamma=sum gamma_l=sum delta_l=binom(q+c+1,c), by Vandermonde. The monotone-run formula gives

    W(1,b+1,c)/R_c=1+sum_{k>=1} alpha_k t/(t+k),
    W(1,q+2,c)/R_c=1+sum_{l>=1} gamma_l t/(t+l),
    W(2,q+1,c)/R_c=sum_{l>=0} beta_l t(t+A)/((t+l)(t+l+1)).

Use (t+A)/((t+l)(t+l+1))=(A-l)/(t+l)-(A-l-1)/(t+l+1) and t^2/(t+l)=t-l t/(t+l). For l>=1 the coefficient of t/(t+l) in [W(2,q+1,c)-t W(1,q+2,c)]/R_c is
(A-l)(beta_l-beta_(l-1))+l gamma_l=A beta_l, by Pascal and (A-l)binom(c,l-1)=l binom(c,l). The remaining part is A-Gamma t. Since A beta_l=(l+1)delta_l, the expression equals (1-t)[A+sum_{l>=1} delta_l t/(t+l)]. This includes all possible endpoint-pole cancellations.

Let S_k=S/(t+k) for 1<=k<=b and T_l=R/(t+l) for 1<=l<=m=min(q,c). All divisions cancel literal factors. Since c>=q-1>=b, we have the degree-(q+1) exact quotient

    Q=F/(t R_c)
      =M t S+M sum_k alpha_k t^2 S_k
          +(1-t)[A R+sum_l delta_l t T_l].                    (2)

The sole signed multiplier is 1-t; every other product factor already has allowed shift. Equation (2), with alpha_k zero outside its support, is also valid beyond A>=q. It is an O(b+q)-term reduction rather than an enumeration of rank paths.

## 2. Bulk integer transport lemma

For source and target monic products P_s,P_t of equal degree with positive integral shifts <=A, cancel all common factors with multiplicity. Suppose the remaining roots (shift parameters) can be paired x_i<=y_i, with at most one ratio y_i/x_i below 2. Order the pairs with the exceptional ratio last. For a desired positive integer multiplicity h of the target set n_0=h, n_i=ceil(n_(i-1)y_i/x_i). The difference n_r P_s-h P_t is a sum, times the common product, of

    [n_i(t+x_i)-n_(i-1)(t+y_i)]
       prod_{j<i}(t+x_j) prod_{j>i}(t+y_j).

The bracket has integral leading coefficient H=n_i-n_(i-1)>=0 and constant J=n_i x_i-n_(i-1)y_i with 0<=J<=AH. It is an integer sum of H factors t+z: floor(J/A) shifts A, one remainder if nonzero, and shifts 0 for the rest. Hence the difference is a positive integer word sum, without altering degree or normalization. With P_i the prefix product of ratios, P=P_r,

    n_r/P <= h+sum_{i=1}^r 1/P_i <= h+1.

The last sum is <=1 by a geometric series with r-1 ratios >=2 and a final ratio >=1. An empty pairing costs exactly h. **Rounding costs at most one extra unit of the product ratio for an entire multiplicity, not one per word.**

For S versus R, cancel one copy of each shift 1..L, L=max(b,d), leaving x_i=i, y_i=L+i, i=1..s'=min(b,d). In this order n_i=h binom(L+i,i) exactly. Thus h B S-h R has the required integer certificate.

For S_k versus T_l, the product ratio is T_l(0)/S_k(0)=B k/l, and we claim the lemma always applies. Full S has two copies of shifts 1..s' and one of s'+1..L; full R one of 1..q. Cancel common shifts and pair the remaining shifts in increasing order.

- k<=s',l<=s': source 1..s' with k deleted and l inserted (including k=l), target L+1..q. The ith source <=i+1, last <=s'; target=L+i. Only i=s'-1 can have ratio below 2; all ratios >=1.
- k<=s',s'<l<=L: source 1..s' minus k plus l, target L+1..q. Now L>=s'+1, so only the last ratio can be below 2, and it is >=1.
- k<=s',l>L: source 1..s' minus k, target L+1..q minus l. The ith source <=i+1, target >=L+i, hence only the last ratio can be below 2.
- k>s' implies b=L>=s'+1. For l=k the remaining shifts are 1..s' and L+1..q. For l<=s' the source is 1..s' plus a second l, target k plus L+1..q. The first target >=s'+1; at i>=2 target >=s'+i, so every ratio >=2. For s'<l<=L,l!=k, the source is 1..s' plus l, target k plus L+1..q; all ratios >=2 except possibly the last, which is >=1. For l>L the source is 1..s', target k plus L+1..q minus l; all ratios >=2.

These descriptions include s'=1 and empty lists. Thus any h copies of T_l can be paid by N(k,l,h) integer copies of S_k with an explicit positive difference and

    N(k,l,h) <= B k (h+1)/l.                                  (3)

## 3. Exact stock allocation

M/B >= (q+A+1)2^d/(d+1) >= q+A+1>A+1, by the factorial ratio: its d ratios (q+A-i)/(q-i), i=0..d-1, are >=2. Pay (A+1) copies of R from (A+1)B copies of S. With the factor t and A(1-t)R in (2), the paid part becomes (t+A)R; the leftover difference is positive.

For l>=1 put D_l=delta_l+ceil(delta_l/A). Pay D_l copies of T_l from the M alpha_k copies of S_k. After multiplying the positive transport differences by t^2, the corresponding signed term becomes

    t T_l [delta_l+(D_l-delta_l)t],

a positive integral sum using the same linear-word construction. We need pay all l jointly.

Set U=sum_k alpha_k/k, V=sum_l delta_l/l, H_m=sum_{l=1}^m 1/l. A sufficient condition for the bulk transport is

    (M/B)U >= sum_l D_l/l + H_m + 2b.                         (4)

Process donor k and target l in order. With remaining donor stock z_k and remaining target debt D, take h=min(D,floor(z_k l/(Bk))-1), if positive. By (3) the cost is <=z_k. If h<D (including no positive h), finish that donor and move on; its total used plus discarded capacity in units 1/(Bk) is strictly less than (h+2)/l, where h is taken as zero when no payment is possible. Unused words are retained positively, not subtracted. If h=D, the normalized cost is <=(D+1)/l and the donor can be used again for the next target. Hence each completed target costs its paid multiplicity divided by l plus at most 1/l for completion; each exhausted donor adds strictly less than 2. Failure would exhaust all initial donor capacity strictly below the right side of (4), a contradiction. This is an integer allocation, not a fractional feasibility argument.

## 4. Uniform analytic budget

Set H=binom(b+c,c). Vandermonde and its first moment give sum alpha_k=H, sum k alpha_k=H b c/(b+c), with alpha_0=1. Cauchy-Schwarz yields U >= (H-1)^2(b+c)/(H b c). Since 1/l<=2/(l+1),

    V <= 2 sum_{l>=1} delta_l/(l+1)
      < 2/(q+1) binom(q+c+2,q+1)
      = 2(q+c+2)Gamma/(A(q+1)).

This uses binom(q,l)/(l+1)=binom(q+1,l+1)/(q+1) and Vandermonde. The exact factorial ratio is M H/(B Gamma)=(q+c+2)(q+1)/((d+1)(b+c+1)). Therefore

    M U/(B V)
      > [A(q+1)^2(b+c)/(2 b c (b+c+1)(d+1))](1-1/H)^2
      > [(q+1)^2/(2b(d+1))](1-1/H)^2 > 3/2.                 (5)

The middle inequality uses A=c+1. For b>=2, H>=q(q+1)/2>=10, and (q+1)^2>=4b(d+1), giving >=2(9/10)^2=81/50. For b=1, d+1=q and H=A>=q, giving >=(q^2-1)^2/(2q^3)>q/2-1/q>=7/4.

As D_l<=(1+1/A)delta_l+1, (4) follows from
(1/2-1/A)V>=2H_m+2b. For q>=5, b<=q-2, H_m<=(q+1)/2, and V>=delta_1=q A(A-1)/2. The left side is at least q^2(q-1)/8>=3q-3>=2H_m+2b. For q=4, c>=3 gives V>=delta_1+delta_2/2>=24+12=36, so the left side >=9 and 2H_m+2b<=5+4=9. This proves the budget, with strict slack from (5). There is no untested finite residual.

Sections 2-4 turn (2) into integer positive words at degree q+1, cap A. Multiply by t R_c to obtain the exact normalized order polynomial. This completes the internal-unit sector.

## 5. Reproduction and next frontier

[InternalUnit45.py](../sims/InternalUnit45.py) constructs actual compressed nonnegative integer words, verifies the pairing and bulk allocation, and independently expands the entire small-grid certificate coefficient by coefficient against the one-step rank recurrence. It also checks direct weak-map counts. Large seeded profiles exercise the integer construction and scalar margins (not an extrapolation). Local initial run: 345 certificates, 37,890 compressed word types. The proof is analytic for all parameters.

Retire endpoint-unit and internal-unit four-run author lanes into review. The genuine residual is d,a,b,c>=2, outside both A99 imbalanced sectors. The reusable ingredient is bulk transport after root cancellation, with at most one sub-two ratio. For a>1 the analogue of (1) has several exceptional ranks and multiple omitted roots; its joint integer-stock budget is a separate problem. No claim is made for all four-run fences, arbitrary-many-run ribbons, or general skew diagrams. This is a companion to the already verified original FMP Conjecture 6.9 disproof.

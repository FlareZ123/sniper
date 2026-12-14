# Local integer suffix reserves for ribbon and Hessenberg skew shift words

Agent 99, 2026-12-14. Author-level complete companion-family theorem; independent review and external priority assessment pending. Original FMP Conjecture 6.9 was already disproved; no new original-problem count. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441).

## Results

Let a connected skew diagram have r >= 2 nonempty rows of positive lengths p_i, positive adjacent overlaps x_i <= min(p_i,p_(i+1)), N=sum p_i, and width w=N-sum x_i. Write M_d(A) for the nonnegative INTEGER sum monoid of degree-d products of t+s, s integral in [0,A]; A=w-1. Empty sums and degree-zero integer multiplicities are permitted.

**Theorem 1 (constant-separation arbitrary unequal packets).** Partition the rows, in order, into packets of one or two rows. All row lengths are at least 100. The first row of each later packet has length at least 9000(1+the sum of lengths of ALL preceding packets); the second row, when present, is arbitrary subject to length >=100. Suppose 1 <= x_i <= min(p_i,p_(i+1))/2. Then N! Omega(t) is in M_N(w-1), with the original normalization. There is NO bound on the number of rows or packets. Equal-length paired rows are not required. In the ribbon case x_i=1, replace 9000 by **200**, with the same minimum length 100.

This strictly extends A86's [balanced-packet theorem](packet-cluster-agent86.md), which assumes equal paired lengths, minimum length 100r, and inter-packet growth 10000r+1. Both the minimum length and growth factor here are independent of r. The proof uses a different, direct integral suffix-reserve induction, rather than a global load or a sum over all coarsening histories. It uses A86's exact Hessenberg determinant and batched affine transport, and A37's ribbon cut expansion.

**Theorem 2 (local, rather than total, ribbon load).** For any ribbon, with no row-size or separation restriction, use the adjacent-group weight e of Section 3 (x=1). If e<=1/12 for EVERY split of a contiguous row interval into two consecutive groups, then N! Omega is in M_N(w-1). This is an O(r^3)-split sufficient test using short rising products; it does not depend on the sum of merger weights. The exact suffix-reserve test in Section 3 applies more broadly, even to non-ribbon Hessenberg shapes. Failure of any test in this paper does NOT imply nonmembership.

For example, arbitrarily many balanced pairs satisfy Theorem 1, but their finest cut partition alone has arbitrarily large total merge load (each internal balanced ribbon pair contributes >1/4). Thus the earlier global load conditions genuinely fail on these families. The general repaired bound, including arbitrary dense non-Hessenberg diagrams and long strings of consecutive exceptional boundaries, remains open.

## 1. Exact cut polynomial and local normalization

Assume the Hessenberg condition x_(i-1)+x_i<=p_i+1 for interior rows. Half-overlap implies this. We recall the exact determinant identity from [A86](hessenberg-local-load-agent86.md) and give the normalization needed below.

Write H_b(X)=prod_(s=1)^(b-1)(X+s), with H_1=1. Use the classical Kreweras determinant with entry binom(t+lambda_i-mu_j-1,lambda_i-mu_j-i+j) (negative lower index means zero). The Hessenberg condition makes entries below the first subdiagonal zero: at distance two the endpoint difference is at most one, and monotonicity handles greater distances. Each nonzero permutation is a union of contiguous cycles; if its first row uses column j, rows 2,...,j must successively fill columns 1,...,j-1, then induct on the remaining rows. For a block of k rows and width a the first entry has numerator t H_a(t) prod_(j=1)^(k-1)(t-j) and denominator (a+k-1)!. Each internal subdiagonal at overlap x has numerator H_x(t), denominator (x-1)!. Its cycle sign gives prod(j-t). Consequently, for q=r-1 and a cut set C among the q row boundaries,

    Q(X,Y)=sum_C M_C U_C(X) Y^|C| prod_G prod_(j=1)^(k_G-1)(j-Y),
    N! Omega(t)=t Q(t,t),
    U_C=prod_G H_(w_G) prod_(b not in C) H_(x_b),
    M_C=N!/[prod_G(w_G+k_G-1)! prod_(b not in C)(x_b-1)!].

All denominator arguments sum to N, so M_C is integral; U_C has degree N-r and shifts at most w-1.

Transform Y=Z/(1-Z), multiply by (1-Z)^q, and label selected Z factors by the actual set D of their boundaries. For fixed D the groups are indexed 1,...,s. A coarsening C subset D contributes sign (-1)^(|D|-|C|). For a nonempty interval I=[i,j] of D groups let n_I be its cell count, k_I its row count, a_I its width, and

    U_I=H_(a_I) prod_(all original internal row boundaries b in I) H_(x_b),
    K_I=n_I!/[(a_I+k_I-1)! prod_(internal b)(x_b-1)!],
    d_I=(k_I-1)! prod_(h=i)^(j-1) (K_h'+1)/K_h',
    K_h'=sum_(v=i)^h k_v.

K_I is a multinomial integer; d_I is a positive integer because each K_h' is a distinct factor of (k_I-1)!, replaced by K_h'+1. The local word degree is n_I-k_I. For any interval I put

    P_I=n_I! sum_(contiguous partitions pi of I)
          (-1)^(|I|-|pi|) prod_(J in pi) [d_J K_J U_J / n_J!],
    P_empty=1.

Here |I| counts D groups, not rows. This is the exact signed local polynomial, not a normalized rational representation. Its coefficients are integral by multinomial factors. The full D-labelled basis coefficient is P_[1,s]; therefore

    Q(X,Y)=sum_D P_[1,s](X) Y^|D|(Y+1)^(q-|D|).

It suffices to prove each P_[1,s] in M_(N-r)(w-1), since Y shifts 0 and 1 are allowed and one more factor t gives degree N.

## 2. Batched positive integer merge transport

For widths a>=b and overlap x>=1 (x<=b), the fine pair H_a H_b and the coarse pair H_(a+b-x) H_x have the common H_a H_x. Remaining low shifts L_j=x+j and high shifts H_j=a+j, 0<=j<b-x. For an integer debt beta>=0 put n_0=beta, n_(j+1)=ceil(n_j H_j/L_j), gamma=n_(b-x). Telescoping products shows gamma U_left U_right-beta U_merged is in the positive integer monoid: the jth affine difference is

    (n_(j+1)-n_j)t + (n_(j+1)L_j-n_j H_j).

Its count d>=0 and constant c satisfy 0<=c<=d L_j<=d A. If d>0, dividing c by d gives d-r' copies of t+floor(c/d) and r' copies with shift one greater, where r'=c mod d. If d=0 the difference is zero. Multiply by unchanged common factors and the low/high factors before/after j. This proves an explicit integer certificate, not just endpoint positivity. Internal overlap factors of the two groups are unchanged.

If mu denotes the product of a word's positive shifts, then

    gamma <= (beta+E) mu_merged/(mu_left mu_right),
    E=0 if x=1;
    E<=min(b-x, x/(a-x-1)) if x>=2 and a>x+1;
    E<=b-x otherwise.

Indeed dividing each ceiling by pi_j=(a)_j/(x)_j bounds the additive error by sum_(j>=1, j<=b-x) 1/pi_j. For a>x+1 the difference of (x)_j/(a-1)_j and its successor equals (a-x-1)/(a-1) times 1/pi_j, giving the stated bound. For x=1 all pi_j are integer binomial coefficients, so no rounding occurs. These are precisely the prior A86 batched transports, retained without weakening the integer normalization.

## 3. New local suffix-reserve criterion

Fix D and its s groups. Use P_i=P_[i,s], P_(s+1)=1, and positive integer prefix coefficients

    C_(i,h)=binom(n_[i,s],n_[i,h]) d_[i,h] K_[i,h],
    B_i=C_(i,i).

Separating the first interval of the partition gives the exact recurrence

    P_i=sum_(h=i)^s (-1)^(h-i) C_(i,h) U_[i,h] P_(h+1).

Choose integer reserves lambda_i in [0,B_i], with lambda_s=B_s. We prove by descending induction

    P_i=lambda_i U_i P_(i+1)+S_i,   S_i in M_(n_[i,s]-k_[i,s])(A).

For i<s, subtract the displayed reserve from the first positive term. Pair consecutive terms with h-i even and h<s: the positive coefficient alpha is C_(i,h), except alpha=B_i-lambda_i when h=i; the following negative coefficient is beta=C_(i,h+1). Apply Section 2's transport to beta copies of U_[i,h+1], splitting it into U_[i,h] and U_(h+1), giving integer cost gamma. **The only required inequalities are**

    alpha lambda_(h+1) >= gamma                              (R)

for all such pairs. Any unpaired last term is positive. In fact substitute P_(h+1)=lambda_(h+1) U_(h+1) P_(h+2)+S_(h+1). With W=U_[i,h], Y=U_(h+1), Z=U_[i,h+1], T=P_(h+2), the pair is exactly

    alpha W S_(h+1)
      +(alpha lambda_(h+1)-gamma) W Y T
      +(gamma W Y-beta Z) T.

Every term has a positive integer word certificate by induction and transport. All degrees match. This proves the suffix-reserve invariant and hence the desired basis membership. No fractional allocation or unproved divisibility is used.

For fixed D, an exact greedy certificate test is available. Start with lambda_s=B_s; proceeding backward, take the largest lambda_i permitted by the first pair,

    lambda_i=B_i-ceil(gamma_(i,i)/lambda_(i+1)),

then check the later pairs in (R). If lambda_(i+1)=0 with a positive debt, or lambda_i<0, fail. Larger previously computed reserves can only help (R), so this is optimal within this particular consecutive-pair reserve scheme, not necessary for monoid membership. One may use the actual integer transport or its rounded-up certified upper bound. Only O(s^2) pairs per D are involved, not all coarsening paths.

For analytic certificates let a,k be the width/row-count of [i,h], b,l that of the next D group, x their overlap, and c=a+b-x. Define the prior local weight and the exact directed append ratio

    e= (k+l-1)!/[(k-1)!(l-1)!] * (a)_k (b)_l/(c)_(k+l),
    R0=(k+1)/k * e.

The multiplier (k+1)/k here is exact, NOT an arbitrary upper bound 2: it comes from the one newly omitted labelled D boundary at position k in the joined group. Indeed d_join/(d_left d_right)=(k+1)/k times the factorial ratio. Since K_I mu_I=n_I!/(a_I)_(k_I), cancellation of local factorials gives

    beta mu_join/(mu_left mu_right) / [C_(i,h) B_(h+1)] = R0.

Thus the normalized debt gamma/[C_(i,h) B_(h+1)] is at most R0(1+E/beta). For a ribbon it is exactly R0. If x>=2, the positive factorial part x-1 in K_join has positive complement, so beta>=K_join>=n_join. This last fact controls actual integer rounding.

Theorem 2 follows immediately: take lambda_i=floor(B_i/2) for i<s and lambda_s=B_s. B_i>=2 when i<s, hence 1/3<=lambda_i/B_i<=1/2 there. The normalized first-pair budget is at least (1/2)(1/3)=1/6, later-pair budget at least 1/3, and R0<=2e<=1/6. All singleton and zero-defect cases are included.

## 4. Constant-growth packet theorem, arbitrary half-overlap

Use the hypotheses of Theorem 1 and L=9000. Every interval of k rows has width a>=50k, since each internal overlap is at most half the length of its left row. Fix D. A boundary is called exceptional if it lies inside a two-row packet AND the next D group is the singleton second row of that packet. Exceptional boundaries form a matching (the right group of one cannot be the left group of another). These labels are fixed by D, even when several groups on the left have been merged for an append. All other boundaries are good.

**Exceptional append.** At such a boundary l=1 and x<=min(a,b)/2. We prove R0<=8/9 for every k>=1, without equality of packet lengths or a bound on k. For k=1, R0=2ab/[c(c+1)]. WLOG a>=b, then c>=a+b/2 and

    8(a+b/2)^2-18ab = 2(a-b)(4a-b) >=0,

so R0<=8/9. For k>=2, let z=(a+k)/(a+b/2+k). Using c>=a+b/2,

    R0=(k+1) b/(c+k) prod_(j=0)^(k-1)(a+j)/(c+j)
       <=2(k+1)(1-z) z^k
       <=2(k/(k+1))^k <=8/9.

The middle inequality is elementary maximization on [0,1] at z=k/(k+1); the last follows from (1+1/k)^k >= 2+(k-1)/(2k)>=9/4 by the binomial theorem.

**Good append.** The next D group contains the first rows of d>=1 packets strictly later than the packet containing the last row of the left interval. It has l<=2d+1 rows, since it can start with one leftover second row and each later packet has at most two rows. By the packet growth condition its width b>=L^d a: its first later packet begins at length >=L times all earlier row lengths, and each next packet starts at length >=L times the previous such row. Width is at least every individual row length. This holds for arbitrary merged left intervals.

Because c>=b, split the denominator (c)_(k+l)=(c)_k(c+k)_l to bound (b)_l/(c+k)_l<=1, and (a)_k/(c)_k <= ((a+k)/b)^k <= ((51/50)a/b)^k. Also

    (k+l-1)!/[(k-1)!(l-1)!] = l binom(k+l-1,k) <= l^(k+1),

since unordered selections with repetition are no more numerous than ordered k-tuples from l symbols. Hence

    e <= l ((51/50)l a/b)^k
      <= (51/50) l^2 a/b <= (51/50)(2d+1)^2/L^d <= (51/50)9/L.

The second inequality uses (51/50)(2d+1)/L^d<1. The last holds because the successive square ratios are at most (5/3)^2<L. Therefore R0<=459/(25L)=459/225000. This argument removes the row-count factor in the older separation bound; it does NOT replace the product denominator by an exponential depending on r.

**Integer reserve margins.** Every merged pair has >=200 cells; every B_i for i<s is >=200 (binomial with both parts positive, times integers). At x>=2 the transport bound E<=4/3 follows from max(a,b)>=100 and x<=max(a,b)/2. Thus beta>=200 and gamma/(C B_next) <= (151/150)R0; at x=1 there is no rounding. Set theta_i=1/20 if the boundary after i is exceptional, 19/20 if the boundary before i is exceptional, and 1/2 otherwise. The matching condition makes this unambiguous. Take lambda_i=floor(theta_i B_i) for i<s, lambda_s=B_s. A nonsingleton reserve fraction is between theta_i-1/200 and theta_i. At an exceptional first pair the normalized available budget is at least

    (19/20)(19/20-1/200)=3591/4000 > (151/150)(8/9)=604/675.

At a good first pair the budget is at least

    (1/20)(1/20-1/200)=9/4000 > (151/150)(459/225000).

For later pairs only the next reserve is required, so the same comparisons are stronger (the factor 1-theta_i is removed). In an exceptional later pair the next group's theta is still 19/20; in any good pair its theta>=1/20. A terminal singleton has fraction 1. This verifies all integer inequalities (R) for every D, proves Theorem 1 for arbitrary half-overlaps and includes arbitrary unequal doubletons.

## 5. Stronger constant L=200 for ribbons

For x=1, no rounding. For an exceptional append with l=1 and b>=100 put z=(a+k-1)/(a+b+k-2). Then

    R0=(k+1)b/(a+b+k-1) prod_(j=0)^(k-1)(a+j)/(a+b-1+j)
       <= (b/(b-1))(k+1)(1-z)z^k
       <= b/[2(b-1)] <=50/99.

The last maximum uses (1+1/k)^k>=2 for k>=1. For a good append the same d>=1, l<=2d+1, b>=L^d a apply. Put u=a-1,v=b-1. The Vandermonde summand choosing k-1 of the k+l new symbols gives

    (c)_(k+l)/[(a)_k(b)_l]
      = binom(u+v+k+l,u+k)/binom(u+v,u)
      >= binom(k+l,k-1) v/(u+1).

Therefore e<=l(l+1)/(k+l) * a/(b-1) <= l/(L^d-1) <=3/(L-1).
Here L^d-1 >=(L-1)L^(d-1), and 2d+1<=3*2^(d-1) for d>=1. Hence R0<=6/199 when L=200. Use theta_i=1/5 before an exceptional boundary, 4/5 after one, 1/2 otherwise. All B_i>=200 for i<s. Exceptional first-pair budget >=(4/5)(4/5-1/200)=636/1000>50/99; good first-pair budget >=(1/5)(1/5-1/200)=39/1000>6/199. Later pairs are easier exactly as above. This proves the ribbon constant.

## 6. Reproduction, relation to earlier work, and residual

[PacketReserves99.py](../sims/PacketReserves99.py) uses exact integer and Fraction arithmetic. It constructs actual positive word dictionaries for successful small basis cases, checks each affine certificate coefficientwise, verifies the exact normalized append-ratio identity, compares each successful suffix polynomial to the signed recurrence, and independently evaluates the literal Kreweras determinant. The seeded local run passed 442 small basis cases (221 positive certificates; 23 entire diagrams), 372 successful pair inequalities, 272 literal determinant evaluations, and 464 packet cut partitions with 8,783 normalized pair inequalities (balanced and arbitrary unequal packets, general overlaps and ribbons). Small failures are only failures of the sufficient certificate. Large packet checks test the proved rational margins without expanding the astronomically large factorials or words.

[PacketReserves99.lean](../sims/PacketReserves99.lean) checks 14 scalar declarations, including exact pair accounting, affine allocation, floor-reserve bounds, exceptional width inequality and all rational margins. Lean 4.36.0-rc2, --trust=0, warningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound) where used. The determinant bridge, product estimates and mathematical induction are given above, not claimed fully formalized.

A37's cut-lattice identities and A86's transport and earlier balanced-packet theorem are explicitly credited. The new results are the direct integer suffix-reserve induction, exact directed append cost, local rather than total ribbon load, constant separation independent of row count, arbitrary unequal paired lengths, and the sharpened ribbon constant. The prior global-load and packet methods remain useful complementary criteria. This is a genuine new all-order companion subclass, not a solution of the unrestricted repaired conjecture or another count of the original disproof. Seek independent review and external priority assessment. Remaining mathematical frontier: consecutive exceptional boundaries (packets of size >=3), smaller or absent inter-packet growth, and non-Hessenberg diagrams; none is declared closed here.

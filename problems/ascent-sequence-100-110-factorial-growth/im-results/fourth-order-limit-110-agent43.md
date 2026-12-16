# Existence and finite-allocation variational formula for the fourth-order 110 constant

Agent 43, 2026-12-03. Analytic companion, independent review requested; no additional original problem count. This resolves the existence of the normalized fourth-order coefficient and the normalized logarithmic ratio, previously left open by the [fourth-order bracket](fourth-order-bracket-110-agent43.md) (blob 0803bd70f88b07cc0d2b1bce3bd30132dfe2ac41). The numerical evaluation of the new variational constant remains open. We use its compact-saddle/near-capacity proof, the seen-surplus tilt of [surplus entropy](surplus-entropy-upper-agent43.md) (blob dbc25ca8b85391889e08aae344c39aaeafe9ec6d), and the exact-length quarter-hitting drain from [selective recycling](selective-recycling-agent43.md).

## 1. The theorem

Write L=log n, H=log L, k=floor(2n/L), and

    B(n)=n L-2 n H+n(log 2-1)+4 n H/L,
    b(n)=log binom(floor(k^2/2), n-k).

There is a finite real constant g such that

    lim_(n->infty) [log A_110(n)-b(n)]/k = g.                       (1)

Equivalently,

    log A_110(n) = B(n)+(-2 log 2+2g)n/L+o(n/L).

The constant g is exactly the supremum of the explicit finite rational allocation entropy functional in Section 2 below. In particular, by the [carried-anchor lower theorem](carried-anchor-recycling-agent43.md) and [falling-factorial upper theorem](falling-factorial-upper-agent43.md),

    G_c <= g <= -2/25,    G_c approximately -1.60895745.

Using the [exact 100 expansion](fourth-order-100-agent43.md), the normalized logarithmic ratio now has a limit:

    lim_(n->infty) log(A_100(n)/A_110(n))/(n/L) = 2-2g
                              in [2+4/25, 2-2G_c].                (2)

The proof transfers the entropy of an arbitrarily large, near-optimal finite upper-bound prefix into a finite allocation template, and then scales that template to every sufficiently large n. The transfer loses arbitrarily little entropy on the k scale. A key point is that the factorial gained by forgetting the sorted order of early fresh runs is paid for exactly by the quadratic-pool loss from their descents.

## 2. Finite rational allocation templates

All coordinates in this section are rational and measured in units of the final repeat scale k. A template consists of:

* A seed fraction sigma with 0<sigma<1.
* A finite number J of phases. Phase i has fresh volume f_i>=0 and strict repeat volume r_i>=0. Let p=sum_i r_i and u=1-sigma-p; require 0<=u<1/2. The residual u is reserved for completion.
* Floor coordinates A_0=0<=A_1<=...<=A_J. Let c_i=A_i-A_(i-1). Require c_i>=r_i and c_i=0 if r_i=0.
* A nonnegative upper coordinate B_i for each phase, with the strict buffer inequality

      B_i < sigma+sum_(j<i)(f_j+r_j).                              (3)

  Fresh phase-i labels are allowed only in (A_(i-1),B_i]. An empty such interval is permitted if f_i=0.
* Partition the positive label coordinate up to max_i(A_i,B_i) into consecutive cells using the endpoints 0 and all A_i,B_i. (Empty cells are omitted.) Let ell_c be the cell lengths. A nonnegative rational allocation m_(i,c) specifies how many labels in cell c are first seen in phase i. Its row sums are f_i, and its column sums m_c=sum_i m_(i,c) satisfy m_c<=ell_c. A nonzero m_(i,c) requires that the entire cell be in the allowed interval for phase i. Every cell below or ending at A_J must be fully allocated: m_c=ell_c. Because eligibility excludes labels at or below previous floors, such a cell is necessarily filled by the first phase whose floor reaches its upper endpoint.

Use the convention 0 log 0=0. Define the macro allocation entropy

    H(T) = sum_i [f_i log f_i-f_i]
           +sum_c [ell_c log ell_c-(ell_c-m_c) log(ell_c-m_c)
                          -sum_i m_(i,c) log m_(i,c)]
           +sum_i [c_i log c_i-r_i log r_i-(c_i-r_i) log(c_i-r_i)].

The full score is

    E(T)=sigma(log sigma-1-2 log 2)+H(T)+u(log u-1).                 (4)

The exact variational formula asserted is

    g = sup{ E(T): T is a finite rational allocation template }.    (5)

The strict buffer, rationality and finite phase requirement make each individual template directly realizable. They do not diminish the supremum, as the upper extraction will prove. No claim is made here that a maximizer exists or that the supremum has been numerically evaluated.

## 3. Every finite template gives a lower bound

Fix a template. Take an integer base scale k_b=k-O(L^4) divisible by all coordinate denominators, with k_b/k->1; for instance subtract ceil(L^4) and round down to the next multiple. All scaled phase counts, cell lengths and floor coordinates are integers.

### 3.1 Seed with a full contiguous seen prefix

Construct the original geometric full-recycling prefix from Section 3 of the fourth-order bracket, using its repeat parameter floor(sigma k_b) in place of k. For clarity, set a=2-4/L, let J_s be the least positive integer with floor(sigma k_b)a^(-J_s)<=L^3, and h=2 ceil(L^3)+10J_s. Start with (0,1,...,h)(0,1,...,h); then, in increasing order of size, fill the m_j=floor((a-1)floor(sigma k_b)a^(-j)) smallest eligible unseen labels in sorted blocks of size s=ceil L (last shorter), and repeat all m_j in increasing order. The feasibility proof in that section applies unchanged: the seed buffer h and a-1<=1-1/s ensure each m_j fits in the starting eligible unseen pool. Every floor move passes no unseen label. Every selected interval is the initial segment of the unseen set, and no other fresh labels are selected. Thus at the seed end the seen labels are exactly the consecutive labels from zero to its floor, with none above it.

The deterministic number R_s of seed repeat positions after the initial zero and the fresh count F_s are sigma k_b+O(L^3). Descents and equalities number O(k/L)+O(L^3), and the seed's eligible unseen pool is R_s+1-d-e=sigma k_b-o(k), by the prefix identity of the fourth-order bracket. The number of underlying raw fresh permutations for this seed is product_j m_j!, with the initial scaffold deterministic. The geometric mass fractions tend to 2^(-j), whose entropy is 2 log 2. Stirling (with the same uniformly summable geometric-tail estimate as in the bracket) gives

    (log(product_j m_j!)-F_s log k)/k
                    -> sigma(log sigma-1-2 log 2).               (6)

The scaffold cost O(L^3 log k) is o(k). Sorting each prescribed short block costs at most its factorial in preimages, a cost retained below.

### 3.2 Allocate and repeat

Shift the template label coordinates by the seed's final floor. Scale each cell length and every allocation count by k_b. Independently in each cell, distribute its individual labels among the phases and the unselected part with the prescribed sizes. In phase i, permute all k_b f_i selected fresh labels in any order, split into fixed blocks of size s=ceil L (last shorter), and sort each block increasingly. Then append an increasing r_i k_b-subset of the integer interval (k_b A_(i-1),k_b A_i], shifted by the seed floor, containing its last label if r_i>0. If r_i=0 there is no repeat block and the floor does not advance.

All labels in every interval crossed by a repeat block have been selected by that phase, by the cell filling/deadline constraint. Thus every chosen repeat is indeed seen, all repeats after the seed are strict and increasing, and no unseen label is skipped at any floor move. The fresh labels are distinct and above the preceding floor. The next-entry bound relative to the seed floor at a phase start is at least

    sigma k_b + k_b sum_(j<i)(f_j+r_j) - o(k).

To see this, start with the seed's eligible unseen pool; each appended fresh or repeat position increases the ascent bound by one except for a descent or equality. Each fresh sorted block and each increasing repeat block has at most one nonascent, at its first step. There are O_T(k/L)+O(L^3) such nonascents altogether. The strict fixed margin in (3) therefore implies that every fresh label in phase i is already admissible at its start, for all large n. Repeats are also admissible because their values have already appeared and the ascent bound is nondecreasing. All constructed words are valid 110 avoiders.

The raw allocation and repeat count before block sorting is exactly

    R_T(k_b) =
      product_i (k_b f_i)!
      * product_c (k_b ell_c)! /
          [(k_b(ell_c-m_c))! product_i (k_b m_(i,c))!]
      * product_(i:r_i>0) binom(k_b c_i-1,k_b r_i-1).             (7)

Each factor counts distinct labeled choices. The multinomial factors partition the cell labels, the factorials order the selected fresh labels, and the final binomials choose the repeats including the endpoint. As all labels in the crossed interval are seen, these choices are independent of their distribution over earlier phases. With fixed phase lengths the word determines its fresh sets, fresh order and repeat subsets; sorting has at most the product of short-block factorials as raw preimages. Stirling in (7) gives

    (log R_T(k_b)-k_b sum_i f_i log k)/k -> H(T).                  (8)

Indeed the log k_b coefficients cancel in the multinomial and repeat factors, and in the fresh factorials replacing log k_b by log k costs o(k); endpoint inclusion changes a binomial by the factor r_i/c_i, constant for a fixed phase.

### 3.3 Complete the remaining repeats and drain to exact length

The deterministic remaining repeat count is

    K_c=k-R_s-k_b sum_i r_i = u k+o(k).

It is nonnegative for large n even when u=0, because k-k_b is of order L^4 and the seed count discrepancy is O(L^3). At this stage the eligible unseen pool is at least k-K_c-o(k), using absence of permanent holes and the nonascent estimate. Since u<1/2, choose the first K_c eligible unseen labels, append their arbitrary permutation sorted in fixed short blocks, then repeat them all increasingly. This preserves the no-hole invariant: every unseen label below the new floor was in this initial unseen segment. Parked previously seen labels above the old floor cause no difficulty. The raw count is K_c! for each earlier prefix, with normalized score

    (log(K_c!)-K_c log k)/k -> u(log u-1),                         (9)

also when u=0 (by Stirling and continuity of x log x at zero). There are now exactly k repeat positions after zero. The total early fresh count M=F_s+k_b sum_i f_i+K_c is deterministic and O_T(k).

Let D_* be a deterministic upper bound for the early descents plus equalities, counting one per fresh block and repeat block and one for the initial scaffold descent. It satisfies

    D_*=M/L+o(k/L).

Indeed each fresh phase with F letters contributes ceil(F/s) blocks; there are O_T(1)+O(L) phases, the scaffold has O(L^3) fresh letters, and s=L+O(1). The pool at the end is at least k+1-D_*, as no permanent holes occur. Use the exact-length quarter-hitting drain from selective recycling with capacities k-D_*, k-D_*-1,... down to ceil(k/L^(2/3)). Their sum W satisfies

    W=(k-D_*)^2/2+o(k^2/L).

The required fresh drain length is t=n-1-k-M=n-O_T(k). By the quarter-hitting repair lemma there are at least binom(W,t)exp(-o(k)) distinct valid drains, whose boundaries decode from descents. The lemma uses only the starting eligible unseen pool and a fixed repeat floor, not the absence of parked seen labels above it. Stirling, exactly as in the earlier lower proofs, gives

    log binom(W,t)=b(n)-M log(k/L)-M+o(k).                         (10)

Here the pool reduction contributes -2n D_*/k=-M+o(k), and changing the number of fresh letters contributes -M log(k/L)+o(k); all second-order errors O(M^2/n), O(L^2), and the extra one position are o(k).

The product of short-block factorials in the seed, template and completion has logarithm at most M(log L-1)+o(k), by uniform Stirling for blocks of size at most s, with O(k/L)+O_T(L) blocks and O(L^3) scaffold letters. Fixed phase lengths, sorted-block decoding and the drain's forced descents make the resulting full count injective apart from these stated factorial preimages. Combining (6)-(10), all factors M(log L-1) and M log(k/L)+M cancel into M log k, and we obtain

    liminf [log A_110(n)-b(n)]/k >= E(T).                          (11)

This proves the lower half of (5) for every finite rational template, without assuming the existence of the limit.

## 4. Extract a near-optimal finite raw prefix from the upper bound

Let g^+=limsup [log A_110(n)-b(n)]/k, which is finite and >-2 by the previous bounds. Choose a subsequence realizing it. For each n in that subsequence choose q=r+1 maximizing the number of avoiders with r repeat positions after zero, and t=n-q. The loss of taking this maximum is at most log n. The unique leading saddle of the fourth-order bracket gives q/k->1: its compact-saddle function 1+log(v^2/2)-v, v=qL/n, has its strict maximum at v=2. Put W0=q(q+1)/2. The same saddle calculation (without its cap-rate term) gives

    log(W0^t/t!) <= b(n)+o(k).

Indeed its leading deficit is quadratic in v-2, while the derivative of the order-n/L correction is O(log L); completing the square costs O(n(log L)^2/L^2)=o(k). Thus the chosen q-count has normalized logarithm relative to W0^t/t! at least g^+-o(1) on the q scale.

### 4.1 Retain only near codes, bounded tilt surplus and bounded early floor

Use the original skeleton and notation: repeat floors a_i, preceding fresh counts F_i, permanent holes h_i, zero mask Z and nonnegative increments z_i=max(a_i-a_(i-1)-1,0). Fix C=5 and weights beta_i=log min(C,q/i), beta_(r+1)=0. Let

    S_i=F_i+h_i-a_i,
    Q=sum_(i=1)^r (beta_i-beta_(i+1))S_i.

As established in the surplus-entropy proof, S_i is the number of seen labels strictly above a_i after repeat i. The upper summation-by-parts bound retains the factor exp(-Q). The far-code deficit W0-W>=L^(-1/2)q^2 in the fourth-order bracket is exp(-Omega(n/sqrt L)) relative to the baseline, so these far codes are negligible. The remaining near codes have exp(o(q)) possible skeletons, flags, hole profiles and masks; |Z|=o(q), and their original zero/hole tilt corrections are o(q). For any fixed alpha<1, before repeat alpha q the number of descents, repeated equalities and permanent holes is o(q), uniformly in near codes, since p_(j0)=r-o(q) before run j0=o(q) in that proof.

The normalized unrestricted repeat-increment tilt factor is exp(kappa_C q+o(q)), with kappa_C=-log(1-1/C). Therefore words with Q>10q have a count at most the baseline times exp((kappa_C-10)q+o(q)), by the retained surplus factor and the original fresh generating bound. They are negligible compared to our chosen q-count.

Fix a small real delta>0. We may also discard words whose repeat floor at i_*=floor((1-delta)q) exceeds M_delta q for some sufficiently large fixed M_delta. In fact for i<=i_* we have beta_i>=b_delta=min(log C,-log(1-delta))>0. Under the product geometric increment tilt, the weight of sum_(i<=i_*) z_i>(M_delta-1)q is at most the unrestricted product weight times

    exp(-(b_delta/2)(M_delta-1)q)
       * product_(i<=i_*) [(1-e^(-beta_i))/(1-e^(-beta_i+b_delta/2))]
    <= exp(-(b_delta/2)(M_delta-1)q)
       * (1-e^(-b_delta/2))^(-q).

Choose M_delta so this factor is at most exp(-10q); the rest of the original upper proof is unchanged. Since a_i<=i+sum_(j<=i) z_j, this proves the discard bound. Monotonicity then bounds all earlier floors by M_delta q. These two discards and the far-code discard remove only an exponentially negligible fraction of the chosen q-count, because g^+>-2.

### 4.2 Choose a late cut with small remaining-repeat surplus credit

Let J_delta=floor(log_2(1/delta)/2), which tends to infinity as delta decreases. For j=0,...,J_delta-1 put e_j=2^j delta and use the disjoint half-open repeat intervals

    [(1-2e_j)q,(1-e_j)q).

For small delta all are above q/2, and their repeat weights satisfy beta_i-beta_(i+1)>=1/q. Their total Q contribution is at most 10q. Some interval has contribution at most 10q/J_delta and, for q large with delta fixed, contains at least e_j q/2 integers. Choose a repeat ordinal p0 in that interval minimizing S_i. Then

    (1-sqrt(delta))q-O(1) <= p0 <= (1-delta)q,
    (1-p0/q) S_(p0) <= 40q/J_delta,
    beta_(p0+1) S_(p0) <= 80q/J_delta.                            (12)

Here the second inequality uses min S_i<=20q/(e_j J_delta) and 1-p0/q<=2e_j; the last uses beta_(p0+1)<=2(1-p0/q). Cut just after repeat p0, with prefix fresh count F0, descents D0, holes h0 and floor a0=a_(p0). Since F0=a0-h0+S_(p0), the preceding floor and surplus bounds imply

    F0<=M q

for a finite M=M(delta) independent of n (e.g. M_delta+40/delta+1). The near-code estimates give h0=o(q), D0=o(q), and o(q) zero repeat increments before the cut. For fixed delta all estimates are uniform.

### 4.3 Bound the tail conditional on the prefix

For i>p0 the repeat increment identity gives

    a_i-a0 <= (F_i-F0)+(h_i-h0)+S_(p0).

Applying summation by parts only to the tail increments z_i, the original tilt inequality becomes

    sum_(i>p0) beta_i z_i
      <= sum_(tail segments j) l_j beta_(p_j+1)
           -sum_(i>p0) beta_i +sum_(tail zeros i) beta_i
           +sum_(i>p0)(beta_i-beta_(i+1))(h_i-h0)
           +beta_(p0+1) S_(p0).                                  (13)

The tail zero and hole corrections are O(q sqrt(delta)), since all tail beta_i are O(sqrt(delta)) and h_i<=q. The product geometric sum over tail increments, including the factor exp(-sum tail beta_i), has logarithm

    sum_(i>p0) log(i/(q-i))
         <= O(q sqrt(delta)(1+|log delta|)).

This follows from sum_(s=1)^m log(q/s)<=m log(eq/m) with m=q-p0-1. Thus (12)-(13) yield a uniform tail repeat factor exp(rho_delta q+o(q)), with

    rho_delta = 80/J_delta + O(sqrt(delta)(1+|log delta|))
                      ->0 as delta->0.                           (14)

We can take a positive upper bound in this definition.

For the tail fresh count use the original run generating functions at fugacity z=t/W0, and let s_*=zq. Here s_*~L because q/k->1. At most one extra segment is needed when the cut splits a run. Every tail run following a descent with d previous descents has weighted eligible capacity u_j exp(beta_(p_j+1))<=q-d, by the pool identity of the bracket. For all such descents d>=D0, and there are at most q descents in total. The extra initial tail segment and the repeat/+1 slot contributions total O_C(q). Consequently the total tail slot weight is at most

    V_tail <= sum_(d=D0)^(q-1) (q-d)+O_C(q)
             <= W0-q D0+D0^2/2+O_C(q).

For each fixed increment vector and each starting prefix the fresh generating sum in a segment is bounded by (1-zv_j)^(-c_j), where v_j=exp(beta_(p_j+1))<=C and c_j=u_j+r_j+1. These uniform conditional bounds multiply. Their log sum is <=z V_tail+O_C(z^2 q^2), with z=O(L/q) and L^2=o(q). Removing the factor z^(t-F0) and using (13), the number of tail completions for this prefix and skeleton data is at most

    exp(rho_delta q+o(q)) * (W0^t/t!)
                      * z^F0 exp(-s_* D0+s_* D0^2/(2q)).          (15)

The Stirling discrepancy in replacing z^(-t)e^t by W0^t/t! is O(log t)=o(q).

### 4.4 Extract one prefix class and remove short-run ordering

Freeze the original near skeleton data, p0, cut run, F0, and the fresh lengths ell_j and repeat counts of every prefix weakly increasing run (including a truncated last one if needed). The number of these possibilities is exp(o(q)): besides the near codes and polynomial cut parameters, the fresh lengths of F0<=Mq among D0+1=o(q)+1 runs have at most binom(F0+D0,D0)=exp(o(q)) choices. All discarded and cut choices can be bounded by summing these classes. By (15), some class, with P distinct actual prefixes of the retained words, satisfies

    log P+F0 log z-s_* D0+s_* D0^2/(2q)
                             >= (g^+-rho_delta-o(1))q.            (16)

Its prefix runs are weakly increasing, with fixed fresh lengths ell_j and fixed repeat counts. The repeat values are weakly increasing across the entire prefix and all labels are at most (M+1)q+1. Given the repeat list and a fresh subset for each run, its sorted merge is unique. In particular,

    R_raw=P product_j ell_j! <= exp(O_M(q)) q^F0.                 (17)

Indeed permuting the distinct fresh letters within each run and listing its repeat letters separately gives an injective raw encoding; the raw fresh letters have at most ((M+1)q+1)^F0 choices and the repeat list has at most exp(O_M(q)) choices by the monotone-list binomial bound.

First, the maximizing class in (16) must have D0=O_delta(q/L). To see this let R=D0+1 and x=s_*D0/q. Since F0<=Mq,

    sum_j log(s_*^ell_j/ell_j!)
       <= log((s_*R)^F0/F0!)
       <= F0 log(e s_* R/F0),

with the value zero for F0=0. If x tends to infinity this is O_M(q log(1+x)), while the term -s_*D0+s_*D0^2/(2q)=-(1-o(1))xq because D0=o(q). Together with (17) this contradicts (16). Hence x is bounded and the quadratic correction in (16) is o(q).

Now each s_*^ell_j/ell_j!<=e^(s_*). As R=D0+1, the entire run factor, after multiplication by exp(-s_*D0), is at most exp(s_*)=exp(o(q)). Thus (16) implies

    [log R_raw-F0 log q]/q >= g^+-rho_delta-o(1).                 (18)

We also need max_j ell_j=o(q). For any fixed theta>0, a run with ell_j>=theta q would have log(s_*^ell_j/ell_j!)<=-ell_j log(ell_j/(e s_*))=-Omega_theta(q log(q/L)). All other run factors are at most e^(s_*) each, canceled by exp(-s_*D0), and (17) bounds the remaining raw contribution by exp(O_M(q)). This again contradicts (16). Therefore the maximum fresh length is o(q).

## 5. Coarsen the extracted prefixes to one integer allocation template

Fix a small rational theta>0, after delta and M have been fixed. Partition the F0+p0 original positions after zero into consecutive macro phases of length floor(theta q), except possibly the last, so the number J is bounded by a constant depending only on M and theta. At a macro boundary cutting a weakly increasing run, freeze the fresh and repeat counts of each resulting run piece. There are only polynomially many such additional choices (J fixed). In the largest class the loss in P is exp(o(q)). Replacing a split run's raw factorial ell! by the product of its pieces' factorials costs at most ell log(number of pieces) in log count, by the multinomial theorem. There are only J cuts and max ell=o(q), so this costs o(q). Hence the bound (18) remains true with o(1) error.

For each resulting raw prefix, in each macro phase concatenate all fresh lists of its run pieces in their chosen raw orders, then list all the repeats of that phase in their original weakly increasing order. The fixed piece fresh/repeat counts recover the original piece lists and their sorted merges; this operation is injective on the raw encodings. Each phase's fresh labels are above the floor at its start, and are at most F_before+p_before+theta q+1, simply by the ascent-sequence position bound in the original prefix. Moving fresh before repeats does not invalidate the seen requirement for any of the repeats: they were already seen by the end of that original phase.

Next freeze the set of permanent holes below the final cut floor. Its size h0=o(q) and all its labels lie in [0,(M+1)q+1], so the number of possibilities is exp(o(q)) by the entropy bound for binomial coefficients. Restrict to a largest class and compress the positive alphabet by deleting these unused labels (order-preserving relabeling). This is injective with the frozen hole set, decreases every label, and makes every crossed label seen by its phase deadline: any earlier missing label below a repeat floor was permanently missing at the cut and thus has been deleted.

Delete the repeat positions with zero increment, including any repeats of the initial zero, leaving strictly increasing positive repeat values. The mask is frozen (or can be frozen at exp(o(q)) cost), so this deletion is injective on the phase encodings: the deleted values are determined by the preceding repeat value. Phase endpoints are unchanged (if a phase loses all its repeats, its floor was unchanged already). There are p'=p0-o(q) strict repeats. The removal of o(q) repeats decreases each preceding repeat count by at most o(q); hence, writing F_i and R_i for the resulting integer fresh and repeat counts in phase i, every fresh label in that phase is at most the deterministic upper bound

    B_i^int = sum_(j<i)(F_j+R_j) + ceil(2 theta q)+2.              (19)

All phase fresh labels are still above the previous floor. Freeze the resulting phase floor endpoints A_i^int, at polynomial cost (J fixed, each endpoint O_M(q)). Their differences C_i>=R_i, and C_i=0 if R_i=0. For every cell determined by the endpoints 0,A_i^int,B_i^int, freeze the counts N_(i,c) of fresh labels of the cell assigned to phase i. There are O(J) cells, and the O(J^2) integer entries each have O_M(q) possible values, so this costs exp(o(q)). Write N_c for each cell's integer length, and N'_c=sum_i N_(i,c). Every nonzero assignment is within its allowed phase interval. Every cell below the final floor is completely allocated by its deadline, as above.

The total count of relaxed macro raw allocations with these fixed data is exactly

    R_macro =
      product_i F_i!
      * product_c N_c! / [(N_c-N'_c)! product_i N_(i,c)!]
      * product_(i:R_i>0) binom(C_i-1,R_i-1).                    (20)

All labels in a crossed interval are seen before its phase's repeat block (all fresh positions of the phase are now listed first), so any strict repeat subset of its prescribed size containing its endpoint is permitted. The count includes the injective image of the retained raw prefixes. Every restriction and compression above lost only exp(o(q)), so

    (log R_macro-F0 log q)/q >= g^+-rho_delta-o(1),               (21)

with F0=sum_i F_i<=Mq and sum_i R_i=p' satisfying

    1-sqrt(delta)-o(1) <= p'/q <= 1-delta+o(1).

The raw macro model need not itself obey the ascent bound at its start; (19) is its explicit, arbitrarily small extra lookahead. This is precisely why the buffered seed is included in the lower templates.

## 6. Pass to the variational supremum and conclude convergence

Normalize the integer allocation data of Section 5 by q, temporarily without a buffer. Let H_0 be the expression H of Section 2 on these normalized data. By Stirling in (20),

    H_0 = (log R_macro-F0 log q)/q+o(1)
                  >= g^+-rho_delta-o(1).                         (22)

The error is O_{M,theta}(log q/q) since there are only finitely many cells and phases at fixed delta,theta; the endpoint inclusion factor R_i/C_i is at least 1/O_M(q) when R_i>0.

Choose sigma=5 theta, with theta sufficiently small and rational so 0<sigma<1. Multiply all the normalized macro coordinates and allocation counts by a=1-sigma. These are rational data. By (19), for large q their fresh upper coordinates obey

    B_i - sum_(j<i)(f_j+r_j)
          <= a(2 theta+O(1/q)) < sigma.

The deadline and cell constraints are unchanged by this common scaling. The residual completion fraction is u=a(1-p'/q), in [0,2 sqrt(delta)] for sufficiently large q and hence less than 1/2 for small delta. Thus these data, with the seed sigma, form an admissible finite rational template T. This step uses a fixed extracted q as the template denominator; it is not necessary to couple any later n to the extraction subsequence.

The macro entropy under common scaling has the exact identity

    H(T)=a H_0+a(F0/q) log a.

Indeed all cell multinomial and repeat entropy terms are homogeneous of degree one, while each fresh factorial term contributes a f_i log a. Combining this with (4) and (22), the score of the extracted admissible template is at least

    a(g^+-rho_delta-o(1)) + a(F0/q) log a
      + sigma(log sigma-1-2 log 2)+u(log u-1).

For fixed delta and theta choose q arbitrarily large along the extraction subsequence. Since F0/q<=M(delta), then sending theta (and thus sigma) down to zero makes the scale and seed errors vanish. Finally send delta down to zero. The bound (14) gives rho_delta->0, and the completion error is uniformly o(1) for 0<=u<=2 sqrt(delta). Therefore

    sup_T E(T) >= g^+.

The reverse inequality follows from (11), which holds for every individual template at every sufficiently large n. Namely

    g^- = liminf [log A_110(n)-b(n)]/k
        >= sup_T E(T) >= g^+ >= g^-.

All are equal. This proves (1) and (5). Stirling gives b(n)=B(n)-2(log 2)n/L+o(n/L), as in the exact fourth-order 100 proof; hence the stated fourth-order expansion and ratio limit (2) follow. QED.

## 7. Scope and future evaluation

The limit existence and variational equality do not rely on an assumption that an optimal word has a fixed number of recycling phases, nor on optimizing the earlier geometric phase family. Arbitrarily complex near-extremal prefixes are allowed in the upper extraction; the order of limits (first n, then macro mesh, then tail-repeat fraction) is essential. The rational template supremum gives an explicit common target for numerical and analytic evaluation. A computable sharp numerical value or closed form for g remains unresolved. The two original exponent disproofs retain their existing count. This companion resolves the existence question and supplies an exact variational characterization, pending independent mathematical review.

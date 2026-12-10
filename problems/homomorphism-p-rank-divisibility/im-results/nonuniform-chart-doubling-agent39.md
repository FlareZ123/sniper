# A rigidity obstruction to exponential chart valuations for nonuniform profiles

Agent 39, 2026-12-10. New companion theorem, author-level (independent review and literature priority pending). This is not a solution of a new original question. It isolates a genuine obstruction to the geometric local-length mechanism in the exact homomorphism chart of [A99](nonabelian-prime-chart-agent99.md) (blob 203e1f8cd11fb976d05a7cc04a63b3ff075064c9); compare [A53's balanced compensators](balanced-cyclotomic-chart-agent53.md) (blob e06969cbf3fb1680f2a970c00233bac3bcddb829).

## 1. Analytic rigidity theorem

Fix a prime p, positive rational A and positive rational weights m_j (1 <= j <= s), and pairwise distinct integers c_j. For a sequence of integer exponents e_i, put

    lambda_j = p^c_j,
    U_j(d) = product_(0 <= i < d) (1 + p^(e_i+c_j)),
    F_d = A + sum_j m_j U_j(d).

Suppose e_i is eventually positive and e_(i+1)/e_i -> rho > 1. Suppose either rho >= 2, or

    1 < rho < 2 and rho^s (2-rho)/(rho-1) < 1.                 (1)

Then F_d converges p-adically. Its limit is nonzero unless s=1, rho=2, and the lengths are eventually exactly shifted doubling with the following prefix balance: for some d0 and q=p^(e_d0+c_1)>1,

    e_(d0+i)+c_1 = (e_d0+c_1) 2^i  for every i >= 0,
    m_1 U_1(d0) = A(q-1).

Conversely these two conditions give F_(d0+t)=A q^(2^t), hence zero p-adic limit. In every nonzero-limit case the normalized valuation v_p(F_d) is eventually constant. A simpler sufficient condition in the interval (1,2) is rho>2-1/(2^s+1).

The theorem concerns a fixed nested schedule, not all independently chosen lists of lengths.

**Proof.** Discard a finite initial segment and absorb its positive rational products into the weights. Clear all denominators by a common positive integer. This changes neither zero-limit status nor eventual constancy. We may thus take A,m_j positive integers and e_i positive, strictly increasing with all e_i+c_j nonnegative. Put h=max(0,-min_j c_j). Since

    F_(d+1)-F_d = p^e_d sum_j m_j lambda_j U_j(d),

each increment has valuation at least e_d-h. Thus the series of increments converges, and if the limit is zero, v_p(F_d)>=e_d-h.

Assume that zero limit. Write S_d=sum_(i<d)e_i. The ratio hypothesis gives S_d/e_d -> 1/(rho-1): bound the ratios e_(i+1)/e_i above and below by rho +/- epsilon beyond a fixed index and sum the resulting geometric bounds backwards from e_d; the finite initial sum divided by e_d tends to zero. Then

    R_d = F_d / p^S_d in p^(-L_d) Z,
    L_d = max(0, S_d-e_d+h).

Indeed F_d is an integer with the stated lower bound on valuation. Over the reals define

    C_j(d) = product_(i<d)(1 + lambda_j^(-1) p^(-e_i)),
    C_j = lim_d C_j(d) > 0.

The products converge because the sum of the positive corrections converges. The tail has asymptotic

    C_j - C_j(d) = (C_j/lambda_j) p^(-e_d) (1+o(1)).

To see this, e_(d+1)-e_d tends to infinity and all subsequent gaps are bounded below by a positive constant times e_d. Thus the sum of the corrections after i=d is o(p^(-e_d)), as are the product's quadratic and higher terms. Therefore

    R_d = sum_j alpha_j lambda_j^d + E_d,
    alpha_j = m_j C_j,
    E_d = A p^(-S_d) - sum_j m_j lambda_j^d (C_j-C_j(d)).

In particular E_d decays faster than any real geometric sequence in d; more precisely its absolute value is O(p^(-S_d) + max(1,max_j lambda_j)^d p^(-e_d)).

Take an integer polynomial b(X)=sum_(i=0)^s b_i X^i obtained by clearing denominators in product_j(X-lambda_j). Its constant term b_0 is nonzero. The recurrence defect

    Q_d = sum_(i=0)^s b_i R_(d+i) = sum_(i=0)^s b_i E_(d+i)

is in p^(-M_d) Z, where M_d=max_(0<=i<=s) L_(d+i). If rho>=2, then M_d/e_d -> 0. If 1<rho<2, then

    M_d/e_d -> rho^s (2-rho)/(rho-1).

In the first case min(S_d,e_d)/e_d has positive limit, and in the second case S_d>e_d eventually. Under the asserted condition, multiplying the real bound for Q_d by p^M_d therefore gives a quantity tending to zero. The result is an integer, so Q_d=0 for all sufficiently large d.

Now E_d satisfies the homogeneous recurrence with b_0 nonzero. Put T_d=max_(0<=i<s)|E_(d+i)|. Solving for E_d in the recurrence gives T_d<=C T_(d+1) for a fixed C>=1. Iteration and the faster-than-geometric decay yield T_d=0 for every sufficiently large d. Thus the real leading expression for R_d is exact, or equivalently

    A p^(-S_d) = sum_j m_j lambda_j^d (C_j-C_j(d)).          (2)

Let c_* be the largest offset, and write * for its unique index. By positivity and the tail asymptotic, its term dominates the others in (2), even if lambda_*<1. Hence

    A = m_* C_* p^(S_d-e_d+(d-1)c_*) (1+o(1)).

The exponent is an integer. A sequence of integer powers of p converging to a positive finite real number must be eventually constant. Taking consecutive exponents gives e_(d+1)=2e_d+c_* for all sufficiently large d; in particular rho=2.

Choose d0 so this recurrence holds and u=e_d0+c_*>0. Set q=p^u, w_j=m_j U_j(d0), theta_j=p^(c_j-c_*). The tail has exponents u 2^i at the largest profile and multiplicative coefficient theta_j at the others. Since discarding a prefix and shifting the common exponent by c_* merely multiplies each normalized real expression by the same nonzero geometric factor, (2) in the tail variables is exactly

    A = q^(2^t-1) sum_j w_j theta_j^t
         (D_j-D_j(t)),
    D_j(t)=product_(i<t)(1+theta_j^(-1) q^(-2^i)),
    D_j=lim_t D_j(t).

Here theta_*=1. Taking t to infinity using the tail asymptotic gives A=w_* D_*/q, since all other theta_j<1. The elementary telescoping product

    product_(i<t)(1+q^(2^i)) = (q^(2^t)-1)/(q-1)

gives D_*=q/(q-1) and q^(2^t-1)(D_*-D_*(t))=1/(q-1) exactly. Thus the * term already equals A for every t. Every other term is strictly positive, contradicting (2) if s>1. If s=1, the prefix balance w_*=A(q-1) follows, and the same telescoping identity proves the converse. Finally p-adic convergence to a nonzero number makes the valuations eventually equal to that of the limit. The sufficient simplified condition follows from rho^s<2^s and (2-rho)/(rho-1)<1/2^s. QED.

## 2. Application to the exact exponent-p chart

Use A99's group construction and its exact lift count (not a new proof of that group construction). If P is a finite nontrivial exponent-p group, a=dim_Fp Hom(P,C_p), B=(p-1)a, k_f=dim_Fp (ker f)_ab for each nonzero f, and n_i>=p are its local lengths, then the constructed H_d has

    r_p(H_d)=(p-1)d+1,
    |Hom(P,H_d)|=p^(Bd) F_d,
    F_d=1+sum_(f != 0) product_(i<d)(1+p^(n_i+k_f-B)).

Group the nonzero f by k_f. This is precisely Section 1 with A=1, e_i=n_i, distinct c_j=k_j-B, and m_j their positive multiplicities. If there are at least two distinct k_f, every fixed schedule satisfying Section 1 has

    v_p |Hom(P,H_d)| = Bd+O(1) = a(r_p(H_d)-1)+O(1).

In particular, no asymptotically doubling schedule works. This is stronger than failure of the specific telescoping identity. It leaves slower or irregular schedules, and different target constructions, open.

There is moreover a **uniform bound over all geometric schedules** with integral base and stride, including parameters chosen anew as d varies:

    n_i = u+t(b^i-1),     u>=p, t>=1, b>=2 integers.

For fixed P with a nonuniform profile, v_p(F_d) is bounded above independently of u,t,b,d. The bound is effective in the elementary sense of a terminating algorithm using exact rational arithmetic.

Proof: let c_min=min_j c_j and H=sum_(i>=0) max(0,-(p+i+c_min)), a finite integer. In every such schedule n_i>=p+i. Every U_j(d) has valuation at least -H; hence every increment has valuation >=n_d+c_min-H. Put v0=v_p(F_0). If u+c_min-H>v0, no increment changes v0. Only finitely many u remain. For each of these, F_1 depends only on u and is a positive rational; let v1=v_p(F_1). If u+t(b-1)+c_min-H>v1, the suffix is stable at v1. Otherwise t(b-1) is bounded, leaving finitely many (b,t). For each remaining triple (u,t,b), Section 1 shows that its infinite geometric schedule has a nonzero p-adic limit. Compute exact successive F_d until n_d+c_min-H>v_p(F_d). This test is conclusive for all later increments, and eventually succeeds because the valuations are eventually constant and n_d tends to infinity. Taking the maximum over the finite prefixes and stable endpoints gives the promised bound. No uniformity over arbitrary independent length lists is claimed.

## 3. Exact nonuniform example: Heisenberg times C_p

Let p be odd and P=H_p x C_p, where H_p is the exponent-p Heisenberg group of order p^3. Then a=3. If f is nonzero on the external central C_p, its kernel projects isomorphically to H_p, so k_f=2; there are p^2(p-1) such f. If f vanishes there but is nonzero on H_p, its kernel is the product of a maximal abelian subgroup of H_p and C_p, elementary abelian of rank 3; there are p^2-1 such f. Set e_i=n_i+3-B where B=3(p-1). For e_i>=1, write

    U_- = product_i(1+p^(e_i-1)),  U_+ = product_i(1+p^e_i),
    F = 1+p^2(p-1) U_-+(p^2-1) U_+.

Appending an exponent e replaces F by F+p^e G where

    G = p(p-1) U_-+(p^2-1) U_+ = -1 mod p.

(The congruence uses U_+=1 mod p.) Initially F=p^3.

**Strict schedule theorem.** For every finite strictly increasing sequence of positive shifted exponents e_i, the normalized valuation is exactly

    3          empty list, or first exponent >=4;
    1          first exponent 1;
    2          first exponent 2;
    4          first exponent 3.

For first exponent 1 or 2, the increment has that exact valuation, and all later increments have greater valuation. For first exponent >=4 the initial valuation 3 is unchanged. For first exponent 3, direct substitution gives F_1=p^4(2p-1), so its unit is -1 mod p. If the second exponent is 4, the next unit is -2 mod p, nonzero at odd p. If the second exponent is >=5, nothing changes mod p^5. All remaining exponents are >=5. This proves the claimed exact classification. The classification extends to **all distinct legal local lengths**, including nonpositive shifts, as follows. Sort the lengths, which does not change the product. If 0 occurs but no negative exponent, the low term has valuation 1 and the high product is 2 mod p. Hence F=1-2=-1 mod p, giving valuation 0. If there are negative exponents, let T=sum_(e_i<0)(-e_i)>0 and m=# {i:e_i<=0}. The two weighted products have valuations 2-T-m and -T, respectively. If these differ the smaller, which is negative, determines the valuation of F. If m=2, both are -T. In the two rescaled leading units, each factor with negative exponent contributes 1, each positive exponent contributes 1, and an exponent-zero factor contributes 2; thus their sum modulo p is -(2^o+2^z), where o,z are indicators that 1,0 respectively occur among the e_i. Because lengths are distinct, this is one of -2,-3,-4. At p>=5 it is nonzero. The only other odd prime is p=3, where legal n_i>=3 implies e_i=n_i-3>=0, so no negative exponent is possible. Consequently whenever a negative legal exponent occurs,

    v_p(F) = -T + min(0,2-m) < 0.

Together with the positive classification, this proves that the maximal normalized valuation over **all distinct legal lengths** is exactly 4 (attained by the singleton e=3). In particular all integral geometric schedules for this particular source have normalized valuation at most 4, with no numerical search needed.

**Repeated-length digit construction.** In contrast, repeated exponents can increase the normalized valuation arbitrarily. Suppose v_p(F)=V>=3. Choose l in {1,...,p-1} congruent to F/p^V mod p. Append l copies of exponent V. Each increment has residue -p^V modulo p^(V+1), independently of the earlier list. Thus the resulting F is divisible by p^(V+1). Starting with the empty list, to reach valuation >=K>=3 one needs at most (p-1)(K-3) factors. Every chosen exponent is positive, the resulting list is nondecreasing, and n_i=e_i+B-3>=p for odd p. This is a linear-cost guarantee, not an upper bound or an exponential guarantee for repeated schedules.

## 4. A broader local compensation obstruction

For the same source P=H_p x C_p, consider any local split target A semidirect C_p with A a finite abelian p-group, acting automorphism sigma of order dividing p, and prescribe the nonzero quotient character f. Put T=A[p], and N=1+sigma+...+sigma^(p-1). As P has exponent p, choose s with f(s)=1 and s of order p. The image of s is (u,1) with u in ker N. The images of ker f are exactly equivariant linear maps (ker f)_ab -> T; any such map and any such u give a homomorphism by the split presentation. Thus the number of lifts is |ker N| times the number of those intertwiners.

If f is nonzero on the external central C_p, choose s there, so the source module is J_1^2. If f vanishes there, its kernel has basis given by a noncentral generator from H_p, the Heisenberg commutator and the external central generator. Conjugation by s sends the first to itself times a nontrivial commutator and fixes the other two, so the source module is J_2 + J_1. Here J_i denotes a unipotent Jordan block of length i over F_p. If T has b Jordan blocks, of which b_2 have length >=2, then Hom(J_l,J_m) has dimension min(l,m) (the cyclic generator must be killed by the l-th power of the nilpotent operator). The respective fiber cardinalities are therefore

    |ker N| p^(2b),   |ker N| p^(2b+b_2).

Consequently positive independent local compensators of this general abelian-kernel type can never offset the character-profile discrepancy: their high/low ratio is always p^b_2. It is one precisely when sigma is trivial on T.

Moreover if sigma is trivial on T and p is odd, ker N=T. To prove this let delta=sigma-I. For every r>=1, delta(A[p^r]) is contained in A[p^(r-1)], since p^(r-1)a is in T. Expand

    N=p I+sum_(j=1)^(p-2) binom(p,j+1) delta^j+delta^(p-1).

For a of order p^r with r>=2, every term except p a is killed by p^(r-2): the middle coefficients are divisible by p and delta lowers the order exponent at each application; the last term lowers it by p-1>=2. But p a has order p^(r-1), so N(a) cannot vanish. On T, N=pI=0. Thus a balanced block of this type has no unbounded active length weight at fixed torsion rank. This does not exclude other constraints on simultaneous lifts, nonabelian kernels, or entirely different targets.

## 5. Formalization and evidence status

The companion file [NonuniformChart39.lean](../sims/NonuniformChart39.lean), blob 337aff6555922069f1c263a703b965b612286ae1, was checked locally using the project-provided Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with warningAsError true. All twelve printed theorem-axiom reports passed; only propext, Classical.choice, Quot.sound occur. In particular Chart39.strict_schedule proves the exact integer divisibility and nondivisibility for every strictly increasing list of positive shifted lengths, using x=e-1 as its natural exponent, and Chart39.repeat_digit proves the repeated-exponent digit lift under its explicit congruence hypothesis. The nonpositive shifted-length extension, group-theoretic bridge, p-adic convergence, real asymptotics, recurrence rigidity, and general compensation theorem above are handwritten, not Lean-formalized. The new proofs and scope require independent review; no original-problem count changes. The next frontier is a genuinely different weight mechanism or a sharp bound for arbitrary repeated and slower schedules.

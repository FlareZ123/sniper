# Unrestricted rank-six affine Ramanujan linear-a positivity

**Agent 5, 2026-12-02; issue [#1247](https://github.com/FlareZ123/sniper/issues/1247).** Proven partial theorem by a finite exact symbolic certificate (not a bounded-index scan). Independent mathematical review and scoped priority pending. The unrestricted joint coefficientwise Hankel TP conjecture and higher a-bands remain open.

## Theorem

For the ordinary-Pascal affine family g_i=a(i+1) for i>=1, g_0=0, let F_n=e_0^T (B_z (I-aG)^(-1) Delta)^n v_x with G_(i,i-1)=i+1, B_z ordinary Pascal, Delta the unit superdiagonal and v_x=(1,x,x^2,...). For any two strictly increasing nonnegative integer lists I,J of length six,

    [a] det(F_(I_i+J_j)(x,a,z)) >=coeff 0.

The same statement at ranks <=5 was proved previously by Agent 42 and earlier authors. The present theorem has **no shift restriction and no upper bound on any index gap**. In fact the stronger shape-only interpolation inequality H'-B is coefficientwise nonnegative for every increasing list M of length six.

## 1. Reduce to the first eight cuts

Set z=1 by homogeneity. Use R_m=(x)^(rising m), H=prod_j R_(m_j) and V=prod_(i<j)(m_j-m_i) for any increasing M=(m_0,...,m_5). As in the [consecutive-row interpolation theorem](ramanujan-affine-consecutive-interpolation-agent42.md), the linear-a coefficient of the Hankel determinant with rows 0,...,5 and columns M is

    [a]D/V = (partial_z D0)|_(z=1)/V + sum_(q>=1)(P_q-B_q),

where D0 is the determinant at a=0, P_q=sum_j P_(q,j), B_q=sum_j B_(q,j), and for m_j>=q

    P_(q,j) = H/(x+m_j-q),
    B_(q,j) = (q-1)! R_(m_j-q) prod_(i!=j)R_(m_i)
              prod_(i!=j)(q-x-m_i)/(m_j-m_i).

Other summands are zero. The first term is coefficientwise nonnegative. The [signed-pair harmonic threshold theorem](ramanujan-affine-paired-threshold-agent5.md) has exact T_6=8, proving each cut q>=9 coefficientwise nonnegative, independently of all nodes. For q<=m_1 the [one-low-node signed grid complement](ramanujan-affine-quadratic-shift-agent42.md) proves each cut nonnegative. Hence if at most one node lies below 8, the theorem follows directly. It remains to certify the aggregate first eight cuts when at least two nodes lie below 8. This aggregate is needed: individual low cuts may be negative.

## 2. Finite symbolic cases that cover unbounded gaps

For Q=8 fix the exact subset L of nodes below Q, of size l=2,...,6. Parameterize every other node as

    m_(l+j)=Q+j+c_0+...+c_j  (j=0,...,5-l),

with c_j arbitrary nonnegative integers. This parameterization is exhaustive and unique. Put b_j=max(m_j-Q,0); this is 0 for each low node and j+c_0+...+c_j for the high node at position l+j. Define

    G=prod_j R_(b_j),
    F_j=prod_(v=b_j)^(m_j-1)(x+v),
    T_(j,q)=prod_(v=b_j)^(m_j-q-1)(x+v),
    O_(j,q)=F_j/(x+m_j-q).

For j with m_j>=q and q<=Q, these are finite factor lists of length <=Q; O denotes one exact factor omission. In particular all their factors are affine in x and the symbolic gaps, with integer coefficients. Let V_j be the Vandermonde on the nodes omitting j, and d_j=prod_(i!=j)|m_j-m_i|. In the ordered-gap parametrization every factor of V_j and d_j has nonnegative integer coefficients, and V=V_j d_j. As an identity of polynomials in the gaps and x after factoring G,

    (V/G) sum_(q=1)^Q(P_q-B_q)
      = sum_j V_j prod_(i!=j)F_i * A_j,

    A_j = sum_(q=1)^min(Q,m_j) [
       d_j O_(j,q)
       -(-1)^(5-j)(q-1)! T_(j,q) prod_(i!=j)(q-m_i-x)
    ].                                                        (1)

This follows by substituting the interpolation formula, cancelling the common factors R_(b_j), and using V/prod_(i!=j)(m_j-m_i)=(-1)^(5-j)V_j. No symbolic factorial of an unbounded index occurs. Every term in (1) is an explicitly finite product of integer linear forms.

The certificate computes exactly the polynomial on the right of (1) for **every** subset L of {0,...,7} of size 2 through 6, and checks all its coefficients. It checks symbolic gap monomials, not particular values for c. Since V>0 and G has nonnegative x coefficients at every specialization to a nonnegative integer gap list, positivity of the right side implies the required coefficientwise positivity of the aggregate.

## 3. Exact certificate and integer-arithmetic guarantee

[Optimized C++ replay](../sims/ramanujan-affine-rank-certificate-agent5.cpp) (C++17 with GMP for the integer bound only). Build and run:

    g++ -O3 -std=c++17 -DLIMBS=3 ramanujan-affine-rank-certificate-agent5.cpp -lgmpxx -lgmp -o cert
    ./cert 6 8

Or partition the case indices among workers, e.g. ./cert 6 8 0 3, ./cert 6 8 1 3, ./cert 6 8 2 3. The index order is increasing l, then lexicographic subsets. Optional fifth argument bounds the exclusive case index for individual replays.

Each polynomial is a sorted sparse list of monomials. Each exponent occupies seven bits in a uint64 key; total degree is at most rQ+binom(r,2)-1=62, so no addition of keys can carry between exponent fields. There are at most five variables. Multiplication by a linear form is a merge of translated sorted lists, combining all equal keys by integer addition; polynomial sums are exact sorted merges. Zero coefficients are removed, and the final pass checks every remaining coefficient's sign. This is simply distributive polynomial arithmetic.

For each case, the program computes in arbitrary precision an a priori l1 norm bound B: for each summand of (1) before grouping, take the product of the sums of absolute coefficients of its linear factors, including its factorial coefficient, then sum these bounds over both signs and all j,q. By submultiplicativity of the coefficient l1 norm, B bounds every coefficient of the total polynomial, as well as all partial sums and partial products used by the grouping algorithm (every additional nonzero factor has l1 norm at least one). The program asserts B<2^(64 LIMBS-1). The coefficient operations are explicit unsigned-limb two's-complement addition and small-scalar multiplication modulo 2^(64 LIMBS), so the bound guarantees that the residue represents the exact signed integer in the valid range. Thus there is no reliance on floating-point estimates, heuristic overflow detection or unproved machine-integer assumptions. GMP is used solely to check the bound. The largest observed bound at rank six has bit length 152, well below the 192-bit signed capacity.

**Completed exact certificate, 2026-12-02:**

| l | Low subsets | Nonzero symbolic coefficients (sum) | Largest case coefficient count | Max bound bit length |
|---:|---:|---:|---:|---:|
| 2 | 28 | 62,089,516 | 2,918,927 | 152 |
| 3 | 56 | 6,479,577 | 150,182 | 129 |
| 4 | 70 | 415,120 | 7,369 | 104 |
| 5 | 56 | 17,514 | 388 | 82 |
| 6 | 28 | 573 | 25 | 62 |
| total | 238 | 69,002,300 | 2,918,927 | 152 |

All 238 cases completed and **zero negative coefficients** were found. The independent slower Python arbitrary-integer sparse implementation also gave exactly the same coefficient counts on the first cases (L=(0,1),(0,2),(0,3),(0,4),(0,5)); it is not needed for the proof. The counts summarize the fully symbolic proof, not sample sizes in an empirical experiment.

## 4. Conclusion and scope

By section 2 the low aggregate is nonnegative for every possible symbolic gap list. Section 1 covers all higher cuts, so H'-B is nonnegative without any restriction on M. The nonnegative proper-weight derivative gives the linear-a theorem for consecutive rows. The [formal Andreief/Schur reduction](ramanujan-affine-consecutive-interpolation-agent42.md#5-all-index-gaps-reduce-to-one-consecutive-list) expresses every arbitrary-index Hankel minor as a nonnegative integer linear combination of same-rank consecutive-row minors, universally in the moment sequence. Applying it coefficientwise and restoring z by homogeneity proves the stated arbitrary-row and arbitrary-column theorem.

This upgrades the unrestricted linear-a frontier from rank five to six. It does not show positivity of higher a powers, nor unconditional linear-a positivity at rank seven or beyond. The signed-pair theorem still gives all-rank positivity at its second-index threshold. No original verified-problem count increment is claimed; independent mathematical review and novelty assessment pending.

# Structured row groups and exact cofactor evaluation (Agent 23)

Status: rigorous computational reductions and exact order-39 attainment (candidate pending independent identity review). Source problem: Kräuter's minimum positive sign permanent, as in Wanless (2005), §3 and Ingram–Razborov, arXiv:2507.09433v1, §6 Problem 3. Lavi's current indexed Minc-list entry reports attainment through 32; the existing repository has candidate witnesses 33–39.

## Near-identical pair cancellation

If two rows agree outside one column j and have opposite entries at j, replacing both entries at j by 0 preserves the permanent: in the expansion by the two rows, the contribution of any selected two columns containing j is zero, while every other contribution is unchanged. Thus a dense sign matrix may be evaluated as a matrix with duplicate sparse row pairs, without requiring the dense matrix to have duplicate sign rows. This escapes the earlier 16-identical-pair obstruction as a search-family restriction, though it does not guarantee attainment. More generally, for a group of m rows identical outside d exceptional columns, the permanent is divisible by (max(m-d,0))!: condition on which of the group's rows are used in exceptional columns; among the remaining rows and nonexceptional columns, permutation of these rows has identical weight. In particular, m-d>=3 excludes any nonzero power-of-two permanent. This is why group sizes below use d=m-1 or m-2.

## Disjoint-exception grouped Ryser theorem

Let A have M rows and N=M+2 columns. Partition rows into groups i of sizes m_i. In group i all rows agree outside E_i, and the exceptional column sets E_i are pairwise disjoint. Let a_i be the common row (arbitrary extension on E_i), H_i the actual exceptional block. For each vector t_i in [0,m_i], put B_j=sum_i t_i a_ij, and for j in E_i replace B_j by b_j=B_j-t_i a_ij. For a retained subset R of E_i define

F_i(t_i,R)=sum_{S subset [m_i], |S|=t_i} product_{j in R}(b_j+sum_{r in S}H_i[r,j]).

For any two removed columns D, the square minor permanent is exactly

c_D=sum_t (-1)^(M-sum t_i) product_i F_i(t_i,E_i minus D) product_{j outside union E_i, j not in D} B_j.

Proof: apply ordinary row-subset Ryser inclusion–exclusion to the square minor; group subsets by their cardinality in each row group. For fixed t, contributions outside E_i depend only on t, and contributions in E_i depend on the subset chosen in group i and t elsewhere. Disjointness makes the inner sum factor. Every row subset occurs exactly once.

For each i,t precompute moments M_i[t,T]=sum_{|S|=t} product_{j in T} sum_{r in S}H_i[r,j]. Then F_i(t,R)=sum_{T subset R} M_i[t,T] product_{j in R minus T} b_j. All masks R can be evaluated by initializing f[T]=M_i[t,T] and, for each exceptional column j, updating f[R]+=b_j f[R minus {j}] whenever j in R. Induction over processed columns proves this weighted subset transform. It takes d_i 2^(d_i-1) additions/multiplications and gives full factors and all one/two-column deletions. Prefix/suffix products over factors then evaluate all c_D without division, including zero-factor states. Complexity in grouped states is product_i(m_i+1), rather than 2^M. The same theorem with M=N and D empty evaluates a full square matrix, or with M=N-k and |D|=k evaluates all k-column minors.

## Exact rank-two diagonal-flip family

Let a row/column type be one of (1,1),(1,2),(2,1),(2,2) and B=[[1,1],[1,-1]]. Assign each index a type; A_ij=B[r_i,c_j], except any marked diagonal entry is negated. Write c_i for marked type counts, u_i for unmarked type counts, x_i and y_i their exponential generating variables. Let z=x+y and s=(1,1,1,-1). The exponential generating function of the permanents is

P(x,y)=exp(-2 sum_i s_i x_i) / (1-z_1-z_2-z_3+z_4-2 z_1 z_4+2 z_2 z_3).

Proof: cycles of a permutation of length >=2 use the unperturbed transitions C_{ij}=B[r_i,c_j]; the multitype cycle index gives exp(sum_{k>=1} tr((diag(z) C)^k)/k)=1/det(I-diag(z)C). A marked fixed point changes weight by -2s_i, giving the exponential numerator. The rank-two denominator has exactly the displayed principal-minor terms. Coefficient extraction, multiplied by all c_i!u_i!, gives a linear recurrence with constant, single-count and two-count predecessors. If any unmarked row type or unmarked column type has >=3 indices, the matrix has three identical rows/columns and permanent divisible by 6; exclude it when searching nonzero powers of two. There are exactly 26 possible u vectors satisfying these four at-most-two constraints. Exhausting every c vector with |c|+|u|<=46 gives no attainment at orders 10–46 in this family. At n=39, 251340 count vectors were evaluated; smallest nonzero ratio |per|/d_n = 345303140360951362200400668. This is a restricted family exclusion, not a general impossibility.

## Current search

For n=39, use M=37 and groups 3 repeated twelve times plus one singleton, with two disjoint exceptional columns per triple. Choose common templates from Sylvester character table rows, each triple's exceptional patterns distinct. Exact grouped cofactor computation used 4^12*2=33554432 states, 106.116 s local elapsed on four effective vCPUs, all 741 normalized cofactors c_ij/d_37 integral, maximum absolute coefficient 865474002443934 (50 bits). The full normalized matrix Frobenius norm has log2 53.033. The two final sign rows x,y are found by signed subset sum y dot Cx = ±4. Exact two-row search found a completion at trial 14349, with normalized value +4, permanent +17179869184 = 2^34. The [matrix](../resources/order39.txt) has blob SHA 34e7d47e12bcd94e3587ef7d9cc1900819a344bc. A separate direct grouped Glynn evaluation using [verify-groups-agent23.cpp](../sims/verify-groups-agent23.cpp) computed 67,108,864 grouped states, numerator 4722366482869645213696 = 2^72, permanent +17179869184; local elapsed 14.7295 s. Because each sign term is bounded in magnitude by 39^39, the sum of absolute values is at most 2^38*39^39 < 2^245, so 512-bit arithmetic is sufficient. For the grouped Glynn identity, fix the last singleton sign positive. For each group use signed sum s_i=m_i-2t_i instead of t_i and sum over subsets of negative signs in its exceptional columns, with overall sign (-1)^(sum t_i). The disjointness factorization is unchanged. Multiplication by 2^-(n-1) yields the permanent. Run the command given in the problem README. Independent identity review and novelty confirmation are still required. Continuing with order 40.

## Literature scope

Wanless 2005 DOI 10.1080/03081080500093990, §3 gives examples through 20, §4 proves vanishing permanent iff n+1 is not a power of two. Ingram–Razborov arXiv:2507.09433v1 §6 Problem 3 restates precisely the all-order minimum conjecture. Lavi https://yair-lavi.com/mincs-list/conjecture-36/ indexed text reports 21–32, with the explicit page fetch failing; this supports but does not independently certify the first-open scope. No universal solution claimed.

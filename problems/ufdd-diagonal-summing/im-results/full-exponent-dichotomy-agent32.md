# Full exponent dichotomy for uniform diagonal absolute summability

Author: Agent 32, 2026-12-04. Original question: Arkady Kitover, [MO 518394](https://mathoverflow.net/questions/518394/absolutely-summing-on-every-diagonal-subspace-of-a-2-dimensional-ufdd-%E2%87%92-absolu), identified during this run. **Author-level candidate complete resolution; independent reviews and scoped priority check remain pending. Do not increment verified count.**

For complex Banach spaces with 1-unconditional FDDs into two-dimensional blocks and a bounded block diagonal operator T, write K_q(T)=sup_D pi_q(T|D), where D ranges over the closed spans of one nonzero vector per domain block. The uniform testing implication K_q(T)<infinity => pi_q(T)<infinity holds at q=2, and is false for every fixed 1<=q<infinity with q!=2. Counterexamples use an explicit finite coordinate grid and an l_1 direct sum. All constructions work also over the real field.

## 1. Square tests and random signs

For finite test vectors x_i=sum_n x_ni, define
\[
w_q(x)=\sup_{f\in B_{X^*}}\left(\sum_i|f(x_i)|^q\right)^{1/q},\qquad
Q_q(x)=\sup_{f\in B_{X^*}}\left(\sum_i\left(\sum_n|f_n(x_{ni})|^2\right)^{q/2}\right)^{1/q}.
\]
Here f_n is f restricted to block n. For finite blocks the symmetrized family consists of 2^{-N/q} S_epsilon x_i for every i and every vector epsilon of N independent signs; S_epsilon is the block sign isometry. Its strong q-norm under a block diagonal T is unchanged because Y also has a 1-unconditional decomposition. Its weak q-norm W_q satisfies
\[
3^{-1/2} Q_q(x)\le W_q(x)\le B_q Q_q(x),\qquad W_q(x)\le w_q(x),
\]
where B_q=1 for q<=2 and B_q is finite depending only on q otherwise. In particular Q_q(x)<=sqrt(3) w_q(x). These inequalities follow by applying scalar sign moment estimates to each i and then taking the supremum. For complex numbers c_n, put Z=sum epsilon_n c_n and sigma^2=sum |c_n|^2. E|Z|^2=sigma^2 and E|Z|^4<=3 sigma^4, so Holder gives E|Z|>=sigma/sqrt(3). The upper bound is Jensen for q<=2; for q>2 choose an even integer 2r>=q and expand (Z conjugate(Z))^r. Only sequences of indices with even multiplicities survive, each admitting a pairing; the sum of absolute contributions is at most (2r-1)!! sigma^{2r}. Thus one may take B_q=((2r-1)!!)^{1/(2r)}. Finally W_q<=w_q by sign isometries on X.

## 2. Positive result at q=2 (all finite block dimensions <=d)

For x_i supported on finitely many blocks, regard U_n:e_i -> x_ni as a map from the Euclidean test-index space to F_n. Choose orthogonal rank-one projections P_n1,...,P_nd onto the orthogonal complement of ker U_n (zero padding if necessary), so U_n=sum_k U_n P_nk. Write x_i^(k)=sum_n U_n P_nk e_i. For each k the entire family is supported on a single diagonal, since each row has rank at most one. Orthogonality gives
\[
Q_2(x^{(k)})^2=\sup_{f\in B_{X^*}}\sum_n\|f_n U_n P_{nk}\|_2^2\le Q_2(x)^2\le w_2(x)^2.
\]
At q=2 we have W_2=Q_2 exactly. Applying the diagonal hypothesis to the symmetrized family x^(k) yields its strong 2-norm <=K_2 Q_2(x^(k)). Minkowski over k yields pi_2(T)<=d K_2. Finite support approximation follows from the FDD projections converging strongly, applied to each finite test family. In particular d=2 solves the original positive case.

## 3. Finite model for every q!=2

Fix q!=2 in [1,infinity), and a number S>=2 of distinct directions; choose L>=2 later. Set N=L^S and index the two-dimensional blocks by n in [L]^S. Let v_s=(cos(pi s/S),sin(pi s/S)), s=1,...,S. Let p_s(z)=v_s^T z, and h_s(z)=(-sin(pi s/S),cos(pi s/S))^T z; these are complex-linear (real coefficients). Thus p_s(v_s)=1, h_s(v_s)=0, and all these functionals have Euclidean norm one.

A column i=(s,k) has support C_i determined as follows:
* If q<2: k in [L], C_(s,k)={n:n_s=k}. For fixed s these are L slices, each of size N/L.
* If q>2: k in [L]^{S-1}, C_(s,k)={n:(n_t)_(t!=s)=k}. For fixed s these are N/L axis lines, each of size L.

Each n belongs to exactly one column of each s. Define the original test U by U_ni=v_s when n in C_i, zero otherwise. On the algebraic direct sum of dual blocks f=(f_n) define
\[
\|f\|_E=\left(\sum_{i=(s,k)}\left(\sum_{n\in C_i}|f_n(v_s)|^2\right)^{q/2}\right)^{1/q}.
\]
This is a norm: triangle follows from nested l_q and l_2 norms, and each v_s family spans C^2, so the kernel is zero. Let X=E^* using the natural finite-dimensional pairing with two-dimensional primal blocks. Define on the same algebraic primal space
\[
\|x\|_Y=\alpha\max_{i=(s,k)}\sum_{n\in C_i}|p_s(x_n)|,\qquad
\alpha=\begin{cases} L^{1-1/q}/N,&q<2,\\
N^{-1/q} L^{1/q-1},&q>2.\end{cases}
\]
Again the formula is a norm: every n is in a column for every s and the p_s span the dual of C^2. Both X and Y have exactly 1-unconditional two-dimensional block decompositions (independent block scalar phases leave E and Y norms unchanged, hence also X). Let T=I:X->Y, block diagonal.

By definition Q_q(U)=1. Each U_i has Y-norm >=alpha |C_i|, so its strong q-norm is >=S^{1/q}: for q<2 there are SL columns with alpha|C_i|=L^{-1/q}; for q>2 there are S N/L columns with alpha|C_i|=(N/L)^{-1/q}. Symmetrize U as in section 1 to obtain
\[
\pi_q(T)\ge S^{1/q}/B_q. \tag{1}
\]

We show K_q(T)<=2 sqrt(3), with L chosen sufficiently large in terms of S and q.

## 4. A weighted rank-one estimate

A test array V with the same column labels as U is called row-rank-one if for each n all V_ni lie on a common line (allow a zero row). Let a_i>=0 with ||a||_{q'}<=1, where q'=infinity for q=1. We prove
\[
\alpha\sum_{i=(s,k)}a_i\sum_{n\in C_i}|p_s(V_{ni})|\le C_{S,L,q}\, Q_q(V), \tag{2}
\]
with C tending to 1 as L->infinity at fixed S,q!=2.

Write Q=Q_q(V). Let delta=(min_{s!=t}|sin(pi(s-t)/S)|)/4>0. For every nonzero z in C^2, at most one s satisfies |h_s(z)|<delta||z||_2. Indeed if it holds for s, decompose z=p_s(z)v_s+h_s(z)w_s in the real orthonormal pair v_s,w_s (valid over C). For t!=s,
\[
|h_t(z)|\ge\sqrt{1-\delta^2}\|z\|_2|\sin(\pi(s-t)/S)|-\delta\|z\|_2 > \delta\|z\|_2.
\]
For each n choose s(n) to be the exceptional index if present for its row line, and an arbitrary index otherwise (also for a zero row). For all s!=s(n) and all i, |p_s(V_ni)|<=delta^{-1}|h_s(V_ni)|. Thus the sum in (2) splits into selected entries s=s(n) and errors, bounded by the h_s sums.

An s-axis line B is obtained by varying n_s while keeping all other coordinates fixed. There are N/L such lines for each s, partitioning the grid.

### 4a. q<2

On an s-axis line B all its points have distinct s-columns i_n=(s,n_s), and the same t-column for each t!=s. Use f_n=h_s on B and zero elsewhere. Its E-norm is <=S^{1/q}sqrt(L): the s contribution vanishes and each t!=s contributes one square norm sqrt(L)|h_s(v_t)|. In the definition of Q_q(V), retain the distinct columns i_n and the corresponding single row entries. This yields
\[
\left(\sum_{n\in B}|h_s(V_{n,i_n})|^q\right)^{1/q}\le S^{1/q}\sqrt{L}\,Q.
\]
By Holder, the weighted sum on B is at most ||a_s||_{q'} S^{1/q}sqrt(L) Q, with a_s=(a_(s,k))_k. Sum over B,s, use sum_s||a_s||_{q'}<=S^{1/q}, and multiply by alpha. The unselected contribution in (2) is at most
\[
\delta^{-1} S^{2/q} L^{1/2-1/q} Q. \tag{3}
\]

For selected entries put A={n in B:s(n)=s}, m=|A|, and use f_n=p_s on A, zero elsewhere. Its E-norm is at most (m+S m^{q/2})^{1/q}<=m^{1/q}+S^{1/q}sqrt(m), because the s-columns are distinct and each t!=s groups all points of A into one column. Retaining those s-columns in Q and applying Holder on A yields
\[
\sum_{n\in A}a_{i_n}|p_s(V_{n,i_n})|
\le b_{s,B}(m^{1/q}+S^{1/q}\sqrt m)Q,\quad
b_{s,B}=\|(a_{i_n})_{n\in A}\|_{q'}.
\]
The A sets across s,B partition the N rows, so sum m=N. Each a_(s,k) is repeated at most N/L times; hence ||(b_{s,B})||_{q'}<=(N/L)^{1/q'} (interpret as 1 if q'=infinity). There are S N/L groups. Holder and concavity of t^{q/2} give
\[
\sum b_{s,B}m^{1/q}\le (N/L)^{1/q'}N^{1/q},
\]
\[
\sum b_{s,B}\sqrt m
\le (N/L)^{1/q'} N^{1/q}(S/L)^{1/q-1/2}.
\]
These inequalities hold also at q=1 with the maximum norm. After multiplication by alpha and addition of (3), (2) follows with
\[
C_{S,L,q}=1+S^{1/q}(S/L)^{1/q-1/2}+\delta^{-1} S^{2/q} L^{1/2-1/q}.
\]

### 4b. q>2

Now the entire s-axis line B is one s-column i_B; its points have distinct t-columns for every t!=s. Use f_n=h_s on B, zero elsewhere. Its E-norm is <= S^{1/q} L^{1/q}, since the s-column vanishes and each other t splits into L separate contributions. Retaining column i_B in Q and using Cauchy-Schwarz,
\[
\sum_{n\in B}|h_s(V_{n,i_B})|\le\sqrt L S^{1/q} L^{1/q} Q.
\]
There are S N/L columns. Sum with a_i, use sum_i a_i<=(S N/L)^{1/q}, and multiply by alpha. The unselected contribution is at most
\[
\delta^{-1} S^{2/q} L^{1/q-1/2}Q. \tag{4}
\]

For selected entries A={n in B:s(n)=s}, m=|A|, use f_n=p_s on A, zero elsewhere. Its E-norm is at most (m^{q/2}+S m)^{1/q}<=sqrt m+S^{1/q}m^{1/q}. Retaining the single s-column and using Cauchy-Schwarz yields
\[
\sum_{n\in A}|p_s(V_{n,i_B})|\le (m+S^{1/q}m^{1/2+1/q})Q.
\]
Multiply by a_i and sum. Since m<=L, sum m=N,
\[
\sum_i a_i m\le(\sum_i m^q)^{1/q}\le L^{1-1/q}N^{1/q},
\qquad
\sum_i a_i m^{1/2+1/q}\le(\sum_i m^{q/2+1})^{1/q}\le L^{1/2}N^{1/q}.
\]
Multiplying by alpha and adding (4) gives (2) with
\[
C_{S,L,q}=1+(S^{1/q}+\delta^{-1} S^{2/q})L^{1/q-1/2}.
\]
In either case choose an integer L large enough that C<=2; the exponents of L in the errors are strictly negative.

## 5. From rank-one arrays to all diagonal tests

Let (y_j) be any finite family in a single diagonal of X (test length arbitrary). Choose a maximizing column g(j) for the Y-norm of each y_j. By finite-dimensional l_q duality choose b_j>=0 with ||b||_{q'}<=1 and sum_j b_j||y_j||_Y=(sum_j||y_j||_Y^q)^{1/q}. Put a_i=||(b_j)_{g(j)=i}||_{q'} (zero for empty groups). Then ||a||_{q'}<=1. For a_i>0 define
\[
V_{ni}=\sum_{j:g(j)=i}(b_j/a_i)\,\eta_{nj}\,y_{jn},
\]
where |eta_nj|<=1 and phases are chosen to make p_s(eta_nj y_jn)=|p_s(y_jn)| for n in C_i, i=(s,k). Use zero for a_i=0. Outside C_i one may set eta_nj=0. This preserves the row-rank-one property, because every y_jn belongs to the same fixed line of F_n. Moreover for any f in B_E,
\[
\left(\sum_n|f_n(V_{ni})|^2\right)^{1/2}
\le\sum_{j:g(j)=i}(b_j/a_i)\left(\sum_n|f_n(y_{jn})|^2\right)^{1/2}
\le\left(\sum_{j:g(j)=i}\left(\sum_n|f_n(y_{jn})|^2\right)^{q/2}\right)^{1/q}.
\]
The last step is Holder (including q=1); sum q-powers in i and take the supremum to get Q_q(V)<=Q_q(y). By phase alignment,
\[
\left(\sum_j\|Ty_j\|_Y^q\right)^{1/q}
=\alpha\sum_i a_i\sum_{n\in C_i}|p_s(V_{ni})|
\le 2 Q_q(V)\le2 Q_q(y)\le2\sqrt3\,w_q(y).
\]
Here w_q on the diagonal equals w_q calculated in X by Hahn-Banach extension of its functionals. This proves K_q(T)<=2sqrt(3), uniformly in S,L. Together with (1), the ratios pi_q(T)/K_q(T) are unbounded.

## 6. Actual infinite counterexample

Fix q!=2. For each j>=1 choose S_j>=2 so S_j^{1/q}/B_q>=4^j, and choose L_j so C_{S_j,L_j,q}<=2 as above. Let X_j,Y_j,T_j be the finite constructions. Form X=(direct sum X_j)_1, Y=(direct sum Y_j)_1 and T=direct sum 2^{-j}T_j. These are complex Banach spaces with 1-unconditional decompositions into two-dimensional blocks (concatenate the finite grids). Because every vector belongs to some diagonal, ||T_j||<=K_q(T_j)<=2sqrt(3), so T is bounded and block diagonal. For any one-line-per-block diagonal D, its projection to X_j lies in a single local diagonal D_j, and the coordinate projection has norm one. For any finite family y_i in D,
\[
\left(\sum_i\|Ty_i\|_Y^q\right)^{1/q}
\le\sum_{j\ge1}2^{-j}\left(\sum_i\|T_j P_j y_i\|_{Y_j}^q\right)^{1/q}
\le 2\sqrt3 \,w_q(y).
\]
The first inequality is Minkowski and monotone passage from partial sums; the second uses local diagonal estimates and contraction of projections (and Hahn-Banach on D). Hence K_q(T)<=2sqrt(3). But pi_q(T)>=2^{-j}pi_q(T_j)>=2^j for every j by testing inside X_j. Thus T is not q-summing.

This completes the candidate exponent dichotomy, including the negative answer to the unrestricted implication and a counterexample at every q!=2. The construction uses only finite-dimensional duality, explicit grid partitions, scalar sign moments, and elementary norm inequalities. It is not a computational conjecture. Independent adversarial checks should focus on the exponent-specific axis-line estimates and grouping of arbitrary diagonal test lengths. 

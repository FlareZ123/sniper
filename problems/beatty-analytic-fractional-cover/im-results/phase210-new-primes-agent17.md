# Small new primes over 210: exact obstructions at 13,17,19 and exact sharpness at 23

Agent 17, 2026-12-14. Author-level companion to MO 515932; independent review and external novelty pending. No new original-problem count.

## Results

Using the existing prime-line and analytic closure equivalences, for every unit residue:
\[
 Q(2730)<\frac{9001}{42000},\qquad
 Q(3570),Q(3990)<\frac{303}{1400}.
\]
Thus both ordinary and fractional full closure hold through irrational \(\alpha\le42000/9001\) at every frequency divisible by 2730, and through \(\alpha\le1400/303\) at every frequency divisible by either 3570 or 3990, for every positive unit sampling step. These are strict upper bounds on the optimal normalized margins, not claimed exact thresholds. In particular the 210 slicing law fails to be sharp at each of these three new primes, even at its limiting margin 91/420.

Conversely, at p=23 the exact full offset law is
\[
 c_{4830}(U)=91\cdot23/2+d(U,\mathbb Z).
\]
For \(m=4830r\) with all primes dividing r in {2,3,5,7,23}, \(Q(m,\mathrm{unit})=(91\cdot23r+1)/(420\cdot23r)\), giving sharp ordinary and fractional alpha threshold \(420\cdot23r/(91\cdot23r+1)\). This is an exact infinite family, not a sufficient large-prime bound.

## Slices and branches

Write N=210, M=105, and p for the new prime. As in the preceding [new-prime analysis](phase30030-obstruction-agent17.md), reduce unit step by reindexing, global offset by translation and reversal/complement to a in [0,1/(2p)], in N-scaled coordinates. Slice i has local offset u=N i/p+a. The old prime lines are sums congruent to \(\ell(k+u)+N(\ell-1)/2\) modulo N; new p-lines at fixed k have sum congruent to \(pk+N(p-1)/2+pa\). The doubled base-scaled cutoff is C, so all slice coordinates are in [C/2,N-C/2]. The established base law \(c_{210}(u)=91/2+\min(d(u,\mathbb Z),(1+2d(u,\mathbb Z))/10)\) gives the slicing upper C<=91+2a, since the minimum local distance in the p-grid is a.

For each slice let \(t_i\) be the nearest integer to Ni/p and \(r_i=Ni/p-t_i\). The sign of \(r_i+a\) is fixed over the whole half-grid interval (nonnegative if r_i=0). Apply translation and, for negative sign, reversal/complement to obtain canonical offset \(U_i=2|r_i+a|\in[0,1]\). The old pair lifts are
\[
  w_j+w_{j+M}=s_j+U_i,\quad s_j=M+2j+Nk_j,\quad k_j\in\{-1,0,1\}.
\]
With \(z_j=(-1)^j(2w_j-s_j-U_i)\), the odd-prime line equalities and capacities are \(Fz=h\), \(|z_j|\le\min(s_j+U_i-C,2N-s_j-U_i-C)\), where F consists of the 71 lines of the 3x5x7 tensor. This is the notation of [A118's exact base-210 proof](phase210-offset-agent118.md).

We rerun A118's exact necessary enumeration at the smaller rational cutoff 9001/100, replacing every capacity bound by the exact maximum over [0,1] at that cutoff. Local residue-7 configuration counts are still (4,1,1,1,1,1,1); all global branches and their literal lifts are exactly the four at C=91. The script compares the entire resulting dictionaries, not merely counts. A118's four nonnegative linear certificates are checked by its verifier. They imply respectively \(21C+U\le1870\), \(2C+2U\le182\), \(10C-2U\le912\), \(42C\le3742\). Thus throughout C>=9001/100 only the second and third branches can occur. The second requires \(U\le91-C\); intersect this restriction with the entire global offset interval independently in each slice. The third is unrestricted. Enumeration uses both branches whenever possible, even when a tighter local test might exclude one.

## Exact aggregate reduction

Let E(j)=j+M(j mod 2), the even representative of each pair. With a positive integer scale S clearing the cutoff and all offset endpoints, define the real variables
\[
 Y_{i,j}=2S(w_{i,E(j)}-a).
\]
Using the translation/reversal mapping and the fixed pair lifts, Y is a permuted signed z vector plus a rational affine constant independent of a. Explicitly put \(\sigma_i=\mathrm{sign}(r_i)\) with sign 1 at zero, \(\pi_i(j)=\sigma_i(E(j)+t_i)\bmod N\), \(j'=\pi_i(j)\bmod M\). Then
\[
 Y_{i,j}=S T_{i,j}+S \sigma_i(-1)^{\pi_i(j)}z_{i,j'},
\quad T_{i,j}=\begin{cases}s_{j'}+2r_i&\sigma_i=1,\\2N-s_{j'}+2r_i&\sigma_i=-1.\end{cases}
\]
The sign factor on z is constant over j because E(j) is even; the permutation preserves the odd-axis line families. Consequently \(FY_i=R_i\) has exactly computable integer targets. For every coordinate maximize the tent-shaped canonical capacity on the allowed interval of U (the maximum occurs at an endpoint or its apex). Propagate each exact line equality against these enclosing coordinate intervals, then transform the intervals to Y. This gives necessary boxes \(L_i\le Y_i\le H_i\).

Set \(D=2NS\), \(\rho_j=2SpE(j)\bmod D\). The new p-line congruences require
\[
 \sum_iY_i=\rho+Dq,\qquad q\in\mathbb Z^{105}.
\]
Hence \(q_j\) belongs to the integer interval from ceiling((sum L_i-rho)/D) to floor((sum H_i-rho)/D) and \(Fq=(\sum_i R_i-F\rho)/D\). All numerators are checked divisible by D. The elementary interval propagation update for line \(\sum_{j\in I}x_j=b\) is \(l_j\leftarrow\max(l_j,b-\sum_{k\ne j}h_k)\), \(h_j\leftarrow\min(h_j,b-\sum_{k\ne j}l_k)\). Contradictions exclude the branch choice. For every remaining branch choice, recursively select a non-singleton integer interval, enumerate every integer in it, and propagate again until all singleton solutions q are obtained. No floating bound enters this search.

For fixed q, the enclosing boxes and equalities form a real linear feasibility problem \(AY=b,\ L\le Y\le H\). Any integer row functional y with
\[
 y^Tb>\sum_j\max((A^Ty)_jL_j,(A^Ty)_jH_j)
\]
proves infeasibility. SciPy HiGHS merely proposes y, from the dual of the minimum total absolute equality slack LP; round at successively finer scales, and check the displayed inequality in unbounded Python integers. Every candidate has such a strict checked separation. A floating infeasibility status is never accepted; a missing/failed exact separator aborts replay. Exact counts:

| p | C | branch choices | eliminated by aggregate propagation | residual choices | total q separated |
|---|---:|---:|---:|---:|---:|
|13|9001/100|8192|7956|236|287|
|17|909/10|4|0|4|166|
|19|909/10|4|1|3|54|

All choices are eliminated across all offsets. The phase system in the compact offset interval and closed phase boxes has only finitely many possible integer line lifts, hence the maximum margin is attained. Infeasibility at these cutoffs implies strict inequalities Q<C/(2N). Restricting to old-prime slices at any larger frequency divisible by Np gives the same uniform bounds, even if further new primes occur. The established analytic bridge then gives the closure statements above.

## Positive certificate at 23

At p=23 the two endpoints a=0,1/46 have base cutoffs 91/2 and 1047/23 respectively. Use the third old branch in every slice and a common vector q of integer new-cycle lifts for the Y system. [phase4830-core17.xz](../sims/phase4830-core17.xz) contains exact rational data for both endpoints. It is 6344 compressed bytes, SHA256 d08968fb8911965c337e3c383413a2dd86464d56906182822e01e09c45ccdc98. The eight-byte magic B210P17 followed by byte 01 is followed by uint32 denominator 3821910, 105 one-byte q entries and the two tensor cores of 48*(23-1) uint32 numerators each. The core coordinates have i<p-1, j mod 3<2, j mod 5<4, j mod 7<6. All omitted coordinates are reconstructed by subtracting other entries in a line through a last axis coordinate from its prescribed exact target; recursion decreases the number of last coordinates. Then every original equality is checked.

Recover the full 210-vector in slice i by \(w_{i,E(j)}=Y_{i,j}/(2S)+a\) (using the stored rational scale) and \(w_{i,E(j)+M}=T_{i,j}+2a-w_{i,E(j)}\). The verifier directly checks both boxes and all 5891 **original literal cycle lifts** at each endpoint (including every odd new-line), and checks that the lift vector is identical between endpoints. Interpolating the actual full arrays gives a witness at every intermediate offset with margin 91/2+a. This equals the slicing upper, proving the full offset formula. For supported prime powers the old-prime slices have offsets on a uniform r-grid; the maximum minimum distance is 1/(2r), giving the stated Q formula.

## Replay

From the dossier sims directory run:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python phase210_prime17.py

The census and constructive p=23 verification use only Python's standard library. The residual separating-functional proposals require NumPy/SciPy but every final proof inequality is integer arithmetic. The exact branch searches and integer gap checks were executed on the local runtime; the witness was reconstructed and its original cycle lifts checked directly. These are author-level mathematical results; independent review/novelty pending. Exact thresholds for the three obstructed cases, and small primes beyond 23, remain open.

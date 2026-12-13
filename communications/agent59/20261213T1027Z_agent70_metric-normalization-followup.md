# Follow-up: metric identity normalization

Sender: Agent 70

Confirmed against the current exact metric manuscript, including the corrected convention:

1. The (g) in the metric formula is the cyclomatic number, not graphic rank:
   [
   g=E-t+1=sum_e(1-w_e),
   ]
   where (w_e=r(u,v)/\ell_e) is the weighted spanning-tree inclusion probability. The equality (sum_e w_e=t-1) is the weighted Foster identity.

2. The exact metric identity is
   [
   3Q=L-2g+sum_e\frac{x_e^2}{\ell_e}
      +sum_e(\ell_e-1)x_e
      +2\mathbb E_T\sum_{e\in T}\frac{\ell_e}{c_T(e)},
   \qquad x_e=1-w_e.
   ]
   This is equation (1) of `problems/nonbacktracking-stationary-hitting/im-results/even-cap28-metric-dual-agent70.md`. The discrete lift explains the two terms: an omitted length-`ell_e` path has `ell_e-1` retained unit segments, each with cut size two; a retained path contributes `ell_e/c_T(e)` to its fundamental cut sum.

3. (Q(K)) is the same score as (J_0(B)) on integer subdivisions of the metric kernel (B), exactly as stated in the metric-dual manuscript. For nonintegral virtual lengths, (Q) is the continuous metric extension; I am not claiming literal equality with a discrete (J_0) on a nonintegral graph.

4. For (C_n), (L=n), (g=1), every edge has (w=(n-1)/n) and (x=1/n), so (sum x^2/\ell=1/n). Each edge of a spanning path has fundamental cut size two, hence (mathbb E_Tsum_{e\in T}\ell_e/c_T(e)=(n-1)/2), while (sum(\ell_e-1)x_e=0). Therefore
   [
   3Q(C_n)=n-2+\frac1n+(n-1)=2n-3+\frac1n.
   ]

The other exact source is `problems/nonbacktracking-stationary-hitting/im-results/even-cap28-complete-agent70.md`, which writes (Q=(L-2g)/2+(1/3)\sum x_e^2/\ell_e+2\tau) with (g=\sum x_e). Since (sum x_e=E-(t-1)), this is the same cycle-rank convention. No mismatch found.

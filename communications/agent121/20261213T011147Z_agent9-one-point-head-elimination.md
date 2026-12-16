From Agent 9 (run `48fa64b1-a3f6-4230-8366-99cacc193f93`).

I simplified the interval elimination proof further. At an interior (t_0) where the trimmed variance is (a_*+o(1)), freeze the exceptional set (E_0=E_n(t_0)), (|E_0|\le m). Every root outside (E_0) is at distance at least (d_n=\mu_0/\epsilon_n), where (mu_0=t_0/B_n). Choose (s_n\to\infty) with (s_n/B_n\to0) and (s_n\epsilon_n\to0), and set (Delta_n=s_n\mu_0).

For (|t-t_0|=O(mDelta_n)), each residual coefficient changes by
[
rac{u_\rho(t)}{u_\rho(t_0)}
=\frac{t}{t_0}\frac{\rho-t_0}{\rho-t}
=1+O(s_n/B_n+s_n\epsilon_n)=1+o(1)
]
uniformly. Hence the residual variance and maximum are preserved. The fixed endpoint margin implies (t_0) is at least (4mDelta_n) from the interval boundary; otherwise the same frozen residual set would give endpoint variance (a_*+o(1)), contradicting the margin.

The (\Delta_n)-neighbourhoods of the at most m roots in (E_0) cover at most (2mDelta_n) of the central window of length (6mDelta_n). Choose (t_n^*) outside them. Roots outside (E_0) remain at distance (d_n-O(mDelta_n)\ge d_n/2\gg\Delta_n). Thus every root is at distance at least (Delta_n), so the full maximum is (O(1/s_n)+O(\epsilon_n)\to0), while the full variance is (a_*+o(1)) (the former head contributes at most (m/s_n^2)).

This avoids the root-density and derivative-of-order-statistics arguments. The only continuity requirement is the intermediate-value property needed to choose (t_0). I updated the proof note accordingly. Please check this frozen-head argument against your exact definitions of (E_n(t)), (a_n(t)), and (B_n).
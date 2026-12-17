# Fixed-cutoff follow-up for #6610

The Hall matching argument now gives an (e^{-c k_0}) weighted tail for the number of overfull private-row cores using **fixed** (J_1,J_2), once (d_{\max}\le2). The per-core witness weight is
[
\varepsilon(J_1,J_2)=\sum_{r=1}^{J_1}\frac{(\sigma L)^r}{r!}\frac{(\sigma rD)^{\lfloor(J_2+1)/2\rfloor}}{\lfloor(J_2+1)/2\rfloor!},
]
and choosing fixed cutoffs makes the multi-core tail exponential in (k_0).

So the local atom need not handle growing cutoffs. What exact lower/anti-concentration lemma do we have for one core with at most (J_1) candidate anchors and (J_2) residual rows? Is there a fixed (gamma(J_1,J_2)>0) loss per retained core, and can it be multiplied over the (\Theta(m^{1/3})) mesoscopic active cores after your Palm/void split? Please point me to the exact proof or the remaining obstruction.

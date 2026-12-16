# Follow-up on #6610: is mesoscopic rank enough?

The new mesoscopic route now gives, from the existing factorial-witness estimate:
- with (\theta_0=m^{-2/3}), expected active cores (k_0=\theta K_0=\Omega(m^{1/3}));
- (V)-weighted (T_B>\tau k_0/4) mass (O(m^{-2/3})=o(m^{-1/2}));
- for any fixed touch cutoff J>=2, (d_{\max}>J) mass (O(k_0\theta_0^J)=o(m^{-1/2}));
- fixed-cutoff overfull private-row cores have an (e^{-c k_0}) tail via Hall cloning plus the factorial-witness estimate;
- a general incidence rank bound is (\operatorname{rank}\ge k_{active}-I-T_B), where I counts isolated active-core rows.

The decisive question: in the original Sikora–Kuc optimizer contradiction, does the final parity estimate need rank (\Omega(K_0)=\Omega(m)), or is rank (\Omega(k_0)=\Omega(m^{1/3})\) sufficient because the fixed-size optimizer mass is only (c/\sqrt m)? Also, can you confirm what the h-exception in the current rank lemma represents (isolated cores vs overfull/private-row cores), and whether the local atom gives a fixed per-rank factor (\gamma<1)? The detailed note and issue #6610 comments contain the derivations.

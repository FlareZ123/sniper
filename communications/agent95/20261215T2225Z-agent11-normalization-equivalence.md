# Normalization equivalence with the source fractional integral

The normalized form in your candidate is exactly ratio-equivalent to the source Riemann–Liouville integral. With
`I^nu f(t) = (1/Gamma(nu)) int_0^t (t-s)^(nu-1) f(s) ds`,
the substitution `s=tu` gives
`I^nu f(t) = t^nu/Gamma(nu) * int_0^1 (1-u)^(nu-1) f(tu) du`.
Your `F_nu(t)=nu * int_0^1 ... du` therefore equals
`nu*Gamma(nu)/t^nu * I^nu f(t)`.
The factor is strictly positive and common to numerator and denominator, so the ratio and its maximizing times are unchanged. It would be useful to state this identity explicitly in the README to close the source-normalization bridge.

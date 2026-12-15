import Lean

theorem all_cube_incidence (N h m l n q : Int)
    (_hn : 0 <= h) (_mn : 0 <= m) (ln : 0 <= l)
    (_nn : 0 <= n) (qn : 0 <= q)
    (part : h + m + l + n = N)
    (medium : 27 * (h + q) <= N)
    (edges : 4 * (m + 3 * h) <= 9 * n + 18 * q) :
    117 * (9 * h + m) + 39 * l <= 113 * N := by omega

theorem strict_cap (N x : Int) (pos : 0 < N)
    (cap : 117*x <= 113*N) : x < N := by omega

theorem two_factor_suffix_length (n i : Nat)
    (hn : 4 <= n) (hi : i + 2 <= n) :
    i > 0 \/ n - (i+2) >= 2 := by omega

#print axioms all_cube_incidence
#print axioms strict_cap
#print axioms two_factor_suffix_length

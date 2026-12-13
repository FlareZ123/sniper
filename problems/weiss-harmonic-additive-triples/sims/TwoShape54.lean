import Std
namespace TwoShape54
-- Each coordinate is the (nonnegative integer) multiplicity of the indexed edge.
-- Index order is the lexicographic list printed by the Python certificate.
theorem contradiction (x : Fin 60 → Nat)
  (h4 : x 0 = 1)
  (h5 : x 0 + x 1 ≤ 1)
  (h6 : x 1 + x 2 + x 3 = 1)
  (h8 : x 3 + x 4 + x 5 ≤ 1)
  (h9 : x 5 + x 6 + x 7 = 1)
  (h10 : x 6 + x 8 + x 9 ≤ 1)
  (h11 : x 8 + x 10 = 1)
  (h12 : x 7 + x 9 + x 10 + x 11 + x 12 ≤ 1)
  (h13 : x 11 + x 13 = 1)
  (h14 : x 13 + x 14 ≤ 1)
  (h15 : x 14 + x 15 + x 16 + x 17 = 1)
  (h16 : x 12 + x 15 + x 18 ≤ 1)
  (h17 : x 18 + x 19 = 1)
  (h18 : x 16 + x 19 + x 20 + x 21 ≤ 1)
  (h19 : x 20 + x 22 = 1)
  (h20 : x 0 + x 17 + x 22 + x 23 + x 24 ≤ 1)
  (h21 : x 23 + x 25 + x 26 = 1)
  (h22 : x 25 + x 27 ≤ 1)
  (h23 : x 27 + x 28 = 1)
  (h24 : x 3 + x 21 + x 24 + x 28 + x 29 + x 30 ≤ 1)
  (h25 : x 29 + x 31 + x 32 = 1)
  (h26 : x 31 + x 33 ≤ 1)
  (h27 : x 33 + x 34 + x 35 = 1)
  (h28 : x 26 + x 34 + x 36 ≤ 1)
  (h29 : x 36 + x 37 = 1)
  (h30 : x 1 + x 32 + x 37 + x 38 + x 39 + x 40 ≤ 1)
  (h31 : x 38 + x 41 = 1)
  (h32 : x 30 + x 41 + x 42 ≤ 1)
  (h33 : x 42 + x 43 + x 44 = 1)
  (h34 : x 43 + x 45 ≤ 1)
  (h35 : x 45 + x 46 + x 47 = 1)
  (h36 : x 7 + x 35 + x 39 + x 46 + x 48 + x 49 ≤ 1)
  (h37 : x 48 + x 50 = 1)
  (h38 : x 50 + x 51 ≤ 1)
  (h39 : x 51 + x 52 + x 53 = 1)
  (h40 : x 40 + x 52 + x 54 + x 55 ≤ 1)
  (h41 : x 54 + x 56 = 1)
  (h42 : x 2 + x 47 + x 56 + x 57 + x 58 ≤ 1)
  (h43 : x 57 + x 59 = 1)
  (h44 : x 44 + x 59 ≤ 1)
  (h156 : x 11 + x 53 ≤ 1)
  : False := by
  have f0 : x 0 = 1 := by
    have a := h4
    omega
  have z22 : x 22 = 0 := by
    have a := h20
    have b := f0
    omega
  have f20 : x 20 = 1 := by
    have a := h19
    have b22 := z22
    omega
  have z19 : x 19 = 0 := by
    have a := h18
    have b := f20
    omega
  have f18 : x 18 = 1 := by
    have a := h17
    have b19 := z19
    omega
  have z15 : x 15 = 0 := by
    have a := h16
    have b := f18
    omega
  have z16 : x 16 = 0 := by
    have a := h18
    have b := f20
    omega
  have z17 : x 17 = 0 := by
    have a := h20
    have b := f0
    omega
  have f14 : x 14 = 1 := by
    have a := h15
    have b15 := z15
    have b16 := z16
    have b17 := z17
    omega
  have z13 : x 13 = 0 := by
    have a := h14
    have b := f14
    omega
  have f11 : x 11 = 1 := by
    have a := h13
    have b13 := z13
    omega
  have z10 : x 10 = 0 := by
    have a := h12
    have b := f11
    omega
  have f8 : x 8 = 1 := by
    have a := h11
    have b10 := z10
    omega
  have z6 : x 6 = 0 := by
    have a := h10
    have b := f8
    omega
  have z7 : x 7 = 0 := by
    have a := h12
    have b := f11
    omega
  have f5 : x 5 = 1 := by
    have a := h9
    have b6 := z6
    have b7 := z7
    omega
  have z1 : x 1 = 0 := by
    have a := h5
    have b := f0
    omega
  have z3 : x 3 = 0 := by
    have a := h8
    have b := f5
    omega
  have f2 : x 2 = 1 := by
    have a := h6
    have b1 := z1
    have b3 := z3
    omega
  have z56 : x 56 = 0 := by
    have a := h42
    have b := f2
    omega
  have f54 : x 54 = 1 := by
    have a := h41
    have b56 := z56
    omega
  have z52 : x 52 = 0 := by
    have a := h40
    have b := f54
    omega
  have z53 : x 53 = 0 := by
    have a := h156
    have b := f11
    omega
  have f51 : x 51 = 1 := by
    have a := h39
    have b52 := z52
    have b53 := z53
    omega
  have z50 : x 50 = 0 := by
    have a := h38
    have b := f51
    omega
  have f48 : x 48 = 1 := by
    have a := h37
    have b50 := z50
    omega
  have z46 : x 46 = 0 := by
    have a := h36
    have b := f48
    omega
  have z47 : x 47 = 0 := by
    have a := h42
    have b := f2
    omega
  have f45 : x 45 = 1 := by
    have a := h35
    have b46 := z46
    have b47 := z47
    omega
  have z57 : x 57 = 0 := by
    have a := h42
    have b := f2
    omega
  have f59 : x 59 = 1 := by
    have a := h43
    have b57 := z57
    omega
  have z43 : x 43 = 0 := by
    have a := h34
    have b := f45
    omega
  have z44 : x 44 = 0 := by
    have a := h44
    have b := f59
    omega
  have f42 : x 42 = 1 := by
    have a := h33
    have b43 := z43
    have b44 := z44
    omega
  have z41 : x 41 = 0 := by
    have a := h32
    have b := f42
    omega
  have f38 : x 38 = 1 := by
    have a := h31
    have b41 := z41
    omega
  have z37 : x 37 = 0 := by
    have a := h30
    have b := f38
    omega
  have f36 : x 36 = 1 := by
    have a := h29
    have b37 := z37
    omega
  have z23 : x 23 = 0 := by
    have a := h20
    have b := f0
    omega
  have z26 : x 26 = 0 := by
    have a := h28
    have b := f36
    omega
  have f25 : x 25 = 1 := by
    have a := h21
    have b23 := z23
    have b26 := z26
    omega
  have z27 : x 27 = 0 := by
    have a := h22
    have b := f25
    omega
  have f28 : x 28 = 1 := by
    have a := h23
    have b27 := z27
    omega
  have z29 : x 29 = 0 := by
    have a := h24
    have b := f28
    omega
  have z32 : x 32 = 0 := by
    have a := h30
    have b := f38
    omega
  have f31 : x 31 = 1 := by
    have a := h25
    have b29 := z29
    have b32 := z32
    omega
  have z33 : x 33 = 0 := by
    have a := h26
    have b := f31
    omega
  have z34 : x 34 = 0 := by
    have a := h28
    have b := f36
    omega
  have z35 : x 35 = 0 := by
    have a := h36
    have b := f48
    omega
  have a := h27
  have b33 := z33
  have b34 := z34
  have b35 := z35
  omega
#print axioms contradiction
end TwoShape54

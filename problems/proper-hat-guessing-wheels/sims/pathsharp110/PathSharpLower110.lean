import PathLength19

namespace PathSharpLower110
open PathLength19
set_option maxHeartbeats 0
theorem path8_s4_losing (F H : End 16)
    ( L1 L2 L3 R1 R2 R3 : Rule 16)
    (hF : ∀ a, (F a).length ≤ 4) (hH : ∀ a, (H a).length ≤ 4)
    (hL1 : ∀ a b, (L1 a b).length ≤ 4)
    (hL2 : ∀ a b, (L2 a b).length ≤ 4)
    (hL3 : ∀ a b, (L3 a b).length ≤ 4)
    (hR1 : ∀ a b, (R1 a b).length ≤ 4)
    (hR2 : ∀ a b, (R2 a b).length ≤ 4)
    (hR3 : ∀ a b, (R3 a b).length ≤ 4) :
    ∃ ( x0 x1 x2 x3 x4 x5 x6 x7 : Fin 16),
      x0 ≠ x1 ∧
      x1 ≠ x2 ∧
      x2 ≠ x3 ∧
      x3 ≠ x4 ∧
      x4 ≠ x5 ∧
      x5 ≠ x6 ∧
      x6 ≠ x7 ∧
      x0 ∉ F x1 ∧
      x1 ∉ L1 x0 x2 ∧
      x2 ∉ L2 x1 x3 ∧
      x3 ∉ L3 x2 x4 ∧
      x7 ∉ H x6 ∧
      x6 ∉ R1 x7 x5 ∧
      x5 ∉ R2 x6 x4 ∧
      x4 ∉ R3 x5 x3 := by
  have hls : ∀ G ∈ ([L3, L2, L1] : List (Rule 16)), ∀ a b, (G a b).length ≤ 4 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl
    · exact hL3
    · exact hL2
    · exact hL1
  have hrs : ∀ G ∈ ([R3, R2, R1] : List (Rule 16)), ∀ a b, (G a b).length ≤ 4 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl
    · exact hR3
    · exact hR2
    · exact hR1
  obtain ⟨x3, x4, hl, hr⟩ := join_dense 16 4 (by decide) F H [L3, L2, L1] [R3, R2, R1] hF hH hls hrs (by simp only [List.length_cons, List.length_nil]; decide)
  rcases hl with ⟨neL3, x2, hl, missL3⟩
  rcases hl with ⟨neL2, x1, hl, missL2⟩
  rcases hl with ⟨neL1, x0, hl, missL1⟩
  rcases hl with ⟨neL0, missL0⟩
  rcases hr with ⟨neR3, x5, hr, missR3⟩
  rcases hr with ⟨neR2, x6, hr, missR2⟩
  rcases hr with ⟨neR1, x7, hr, missR1⟩
  rcases hr with ⟨neR0, missR0⟩
  exact ⟨x0, x1, x2, x3, x4, x5, x6, x7, neL0, neL1, neL2, neL3, neR2.symm, neR1.symm, neR0.symm, missL0, missL1, missL2, missL3, missR0, missR1, missR2, missR3⟩
#print axioms path8_s4_losing

theorem path8_s5_losing (F H : End 20)
    ( L1 L2 L3 R1 R2 R3 : Rule 20)
    (hF : ∀ a, (F a).length ≤ 5) (hH : ∀ a, (H a).length ≤ 5)
    (hL1 : ∀ a b, (L1 a b).length ≤ 5)
    (hL2 : ∀ a b, (L2 a b).length ≤ 5)
    (hL3 : ∀ a b, (L3 a b).length ≤ 5)
    (hR1 : ∀ a b, (R1 a b).length ≤ 5)
    (hR2 : ∀ a b, (R2 a b).length ≤ 5)
    (hR3 : ∀ a b, (R3 a b).length ≤ 5) :
    ∃ ( x0 x1 x2 x3 x4 x5 x6 x7 : Fin 20),
      x0 ≠ x1 ∧
      x1 ≠ x2 ∧
      x2 ≠ x3 ∧
      x3 ≠ x4 ∧
      x4 ≠ x5 ∧
      x5 ≠ x6 ∧
      x6 ≠ x7 ∧
      x0 ∉ F x1 ∧
      x1 ∉ L1 x0 x2 ∧
      x2 ∉ L2 x1 x3 ∧
      x3 ∉ L3 x2 x4 ∧
      x7 ∉ H x6 ∧
      x6 ∉ R1 x7 x5 ∧
      x5 ∉ R2 x6 x4 ∧
      x4 ∉ R3 x5 x3 := by
  have hls : ∀ G ∈ ([L3, L2, L1] : List (Rule 20)), ∀ a b, (G a b).length ≤ 5 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl
    · exact hL3
    · exact hL2
    · exact hL1
  have hrs : ∀ G ∈ ([R3, R2, R1] : List (Rule 20)), ∀ a b, (G a b).length ≤ 5 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl
    · exact hR3
    · exact hR2
    · exact hR1
  obtain ⟨x3, x4, hl, hr⟩ := join_dense 20 5 (by decide) F H [L3, L2, L1] [R3, R2, R1] hF hH hls hrs (by simp only [List.length_cons, List.length_nil]; decide)
  rcases hl with ⟨neL3, x2, hl, missL3⟩
  rcases hl with ⟨neL2, x1, hl, missL2⟩
  rcases hl with ⟨neL1, x0, hl, missL1⟩
  rcases hl with ⟨neL0, missL0⟩
  rcases hr with ⟨neR3, x5, hr, missR3⟩
  rcases hr with ⟨neR2, x6, hr, missR2⟩
  rcases hr with ⟨neR1, x7, hr, missR1⟩
  rcases hr with ⟨neR0, missR0⟩
  exact ⟨x0, x1, x2, x3, x4, x5, x6, x7, neL0, neL1, neL2, neL3, neR2.symm, neR1.symm, neR0.symm, missL0, missL1, missL2, missL3, missR0, missR1, missR2, missR3⟩
#print axioms path8_s5_losing

theorem path10_s6_losing (F H : End 24)
    ( L1 L2 L3 L4 R1 R2 R3 R4 : Rule 24)
    (hF : ∀ a, (F a).length ≤ 6) (hH : ∀ a, (H a).length ≤ 6)
    (hL1 : ∀ a b, (L1 a b).length ≤ 6)
    (hL2 : ∀ a b, (L2 a b).length ≤ 6)
    (hL3 : ∀ a b, (L3 a b).length ≤ 6)
    (hL4 : ∀ a b, (L4 a b).length ≤ 6)
    (hR1 : ∀ a b, (R1 a b).length ≤ 6)
    (hR2 : ∀ a b, (R2 a b).length ≤ 6)
    (hR3 : ∀ a b, (R3 a b).length ≤ 6)
    (hR4 : ∀ a b, (R4 a b).length ≤ 6) :
    ∃ ( x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : Fin 24),
      x0 ≠ x1 ∧
      x1 ≠ x2 ∧
      x2 ≠ x3 ∧
      x3 ≠ x4 ∧
      x4 ≠ x5 ∧
      x5 ≠ x6 ∧
      x6 ≠ x7 ∧
      x7 ≠ x8 ∧
      x8 ≠ x9 ∧
      x0 ∉ F x1 ∧
      x1 ∉ L1 x0 x2 ∧
      x2 ∉ L2 x1 x3 ∧
      x3 ∉ L3 x2 x4 ∧
      x4 ∉ L4 x3 x5 ∧
      x9 ∉ H x8 ∧
      x8 ∉ R1 x9 x7 ∧
      x7 ∉ R2 x8 x6 ∧
      x6 ∉ R3 x7 x5 ∧
      x5 ∉ R4 x6 x4 := by
  have hls : ∀ G ∈ ([L4, L3, L2, L1] : List (Rule 24)), ∀ a b, (G a b).length ≤ 6 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl | rfl
    · exact hL4
    · exact hL3
    · exact hL2
    · exact hL1
  have hrs : ∀ G ∈ ([R4, R3, R2, R1] : List (Rule 24)), ∀ a b, (G a b).length ≤ 6 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl | rfl
    · exact hR4
    · exact hR3
    · exact hR2
    · exact hR1
  obtain ⟨x4, x5, hl, hr⟩ := join_dense 24 6 (by decide) F H [L4, L3, L2, L1] [R4, R3, R2, R1] hF hH hls hrs (by simp only [List.length_cons, List.length_nil]; decide)
  rcases hl with ⟨neL4, x3, hl, missL4⟩
  rcases hl with ⟨neL3, x2, hl, missL3⟩
  rcases hl with ⟨neL2, x1, hl, missL2⟩
  rcases hl with ⟨neL1, x0, hl, missL1⟩
  rcases hl with ⟨neL0, missL0⟩
  rcases hr with ⟨neR4, x6, hr, missR4⟩
  rcases hr with ⟨neR3, x7, hr, missR3⟩
  rcases hr with ⟨neR2, x8, hr, missR2⟩
  rcases hr with ⟨neR1, x9, hr, missR1⟩
  rcases hr with ⟨neR0, missR0⟩
  exact ⟨x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, neL0, neL1, neL2, neL3, neL4, neR3.symm, neR2.symm, neR1.symm, neR0.symm, missL0, missL1, missL2, missL3, missL4, missR0, missR1, missR2, missR3, missR4⟩
#print axioms path10_s6_losing

theorem path12_s7_losing (F H : End 28)
    ( L1 L2 L3 L4 L5 R1 R2 R3 R4 R5 : Rule 28)
    (hF : ∀ a, (F a).length ≤ 7) (hH : ∀ a, (H a).length ≤ 7)
    (hL1 : ∀ a b, (L1 a b).length ≤ 7)
    (hL2 : ∀ a b, (L2 a b).length ≤ 7)
    (hL3 : ∀ a b, (L3 a b).length ≤ 7)
    (hL4 : ∀ a b, (L4 a b).length ≤ 7)
    (hL5 : ∀ a b, (L5 a b).length ≤ 7)
    (hR1 : ∀ a b, (R1 a b).length ≤ 7)
    (hR2 : ∀ a b, (R2 a b).length ≤ 7)
    (hR3 : ∀ a b, (R3 a b).length ≤ 7)
    (hR4 : ∀ a b, (R4 a b).length ≤ 7)
    (hR5 : ∀ a b, (R5 a b).length ≤ 7) :
    ∃ ( x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Fin 28),
      x0 ≠ x1 ∧
      x1 ≠ x2 ∧
      x2 ≠ x3 ∧
      x3 ≠ x4 ∧
      x4 ≠ x5 ∧
      x5 ≠ x6 ∧
      x6 ≠ x7 ∧
      x7 ≠ x8 ∧
      x8 ≠ x9 ∧
      x9 ≠ x10 ∧
      x10 ≠ x11 ∧
      x0 ∉ F x1 ∧
      x1 ∉ L1 x0 x2 ∧
      x2 ∉ L2 x1 x3 ∧
      x3 ∉ L3 x2 x4 ∧
      x4 ∉ L4 x3 x5 ∧
      x5 ∉ L5 x4 x6 ∧
      x11 ∉ H x10 ∧
      x10 ∉ R1 x11 x9 ∧
      x9 ∉ R2 x10 x8 ∧
      x8 ∉ R3 x9 x7 ∧
      x7 ∉ R4 x8 x6 ∧
      x6 ∉ R5 x7 x5 := by
  have hls : ∀ G ∈ ([L5, L4, L3, L2, L1] : List (Rule 28)), ∀ a b, (G a b).length ≤ 7 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl | rfl | rfl
    · exact hL5
    · exact hL4
    · exact hL3
    · exact hL2
    · exact hL1
  have hrs : ∀ G ∈ ([R5, R4, R3, R2, R1] : List (Rule 28)), ∀ a b, (G a b).length ≤ 7 := by
    intro G hG
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG
    rcases hG with rfl | rfl | rfl | rfl | rfl
    · exact hR5
    · exact hR4
    · exact hR3
    · exact hR2
    · exact hR1
  obtain ⟨x5, x6, hl, hr⟩ := join_dense 28 7 (by decide) F H [L5, L4, L3, L2, L1] [R5, R4, R3, R2, R1] hF hH hls hrs (by simp only [List.length_cons, List.length_nil]; decide)
  rcases hl with ⟨neL5, x4, hl, missL5⟩
  rcases hl with ⟨neL4, x3, hl, missL4⟩
  rcases hl with ⟨neL3, x2, hl, missL3⟩
  rcases hl with ⟨neL2, x1, hl, missL2⟩
  rcases hl with ⟨neL1, x0, hl, missL1⟩
  rcases hl with ⟨neL0, missL0⟩
  rcases hr with ⟨neR5, x7, hr, missR5⟩
  rcases hr with ⟨neR4, x8, hr, missR4⟩
  rcases hr with ⟨neR3, x9, hr, missR3⟩
  rcases hr with ⟨neR2, x10, hr, missR2⟩
  rcases hr with ⟨neR1, x11, hr, missR1⟩
  rcases hr with ⟨neR0, missR0⟩
  exact ⟨x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, neL0, neL1, neL2, neL3, neL4, neL5, neR4.symm, neR3.symm, neR2.symm, neR1.symm, neR0.symm, missL0, missL1, missL2, missL3, missL4, missL5, missR0, missR1, missR2, missR3, missR4, missR5⟩
#print axioms path12_s7_losing

end PathSharpLower110

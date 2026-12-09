import LeafGreedy92

namespace LeafGreedy92

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem stepL (a b c d e f z s : Nat)
    (h0 : c + d + z ≥ 1*(s+1))
    (h1 : b + d + e + f ≥ 1*(s+1))
    (h2 : b + c + e ≥ 1*(s+1))
    (h3 : b + c + d + f ≥ 1*(s+1))
    (h4 : b + c + d + e + f + z ≥ 2*(s+1))
    (h5 : 2*b + c + d + e + f ≥ 2*(s+1))
    (h6 : a + d + f ≥ 1*(s+1))
    (h7 : a + c + d + e ≥ 1*(s+1))
    (h8 : a + b + c + f ≥ 1*(s+1))
    (h9 : a + b + c + d + f + z ≥ 2*(s+1))
    (h10 : a + b + c + d + 2*f ≥ 2*(s+1))
    (h11 : a + 2*b + 2*c + 2*d + e + 2*f + z ≥ 4*(s+1))
    : (a ≥ 1 ∧ b ≥ 1 ∧ c ≥ 1 ∧ b + c + e ≥ 1*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ 2*b + c + d + e + f ≥ 2*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + c + f ≥ 1*(s+1)+2 ∧ a + b + c + d + f + z ≥ 2*(s+1)+1 ∧ a + b + c + d + 2*f ≥ 2*(s+1)+1 ∧ a + 2*b + 2*c + 2*d + e + 2*f + z ≥ 4*(s+1)+1)
      ∨ (b ≥ 1 ∧ d ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ 2*b + c + d + e + f ≥ 2*(s+1)+1)
      ∨ (c ≥ 1 ∧ d ≥ 1 ∧ c + d + z ≥ 1*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ c ≥ 1 ∧ e ≥ 1 ∧ b + c + e ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+2 ∧ a + b + c + f ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ d ≥ 1 ∧ e ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1 ∧ a + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+2)
      ∨ (c ≥ 1 ∧ f ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ a + b + c + f ≥ 1*(s+1)+1 ∧ a + b + c + d + 2*f ≥ 2*(s+1)+1)
      ∨ (d ≥ 1 ∧ e ≥ 1 ∧ f ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+2 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e + f + z ≥ 2*(s+1)+1 ∧ 2*b + c + d + e + f ≥ 2*(s+1)+1 ∧ a + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + c + d + 2*f ≥ 2*(s+1)+1 ∧ a + 2*b + 2*c + 2*d + e + 2*f + z ≥ 4*(s+1)+1)
      ∨ (a ≥ 1 ∧ b ≥ 1 ∧ z ≥ 1 ∧ a + b + c + f ≥ 1*(s+1)+1 ∧ a + b + c + d + f + z ≥ 2*(s+1)+1)
      ∨ (e ≥ 1 ∧ f ≥ 1 ∧ z ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1 ∧ b + c + d + e + f + z ≥ 2*(s+1)+1) := by
  by_cases H4 : b + c + d + f ≥ 1*(s+1)+1
  · by_cases H2 : c ≥ 1
    · by_cases H11 : d ≥ 1
      · by_cases H6 : a + c + d + e ≥ 1*(s+1)+1
        · by_cases H13 : c + d + z ≥ 1*(s+1)+1
          · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
          · by_cases H12 : b + d + e + f ≥ 1*(s+1)+1
            · by_cases H1 : b ≥ 1
              · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
                · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
                  · by_cases H18 : f ≥ 1
                    · by_cases H9 : a + b + c + d + 2*f ≥ 2*(s+1)+1
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                      · omega
                    · omega
                  · omega
              · by_cases H18 : f ≥ 1
                · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
                  · by_cases H9 : a + b + c + d + 2*f ≥ 2*(s+1)+1
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                    · omega
                  · omega
                · omega
            · omega
        · by_cases H12 : b + d + e + f ≥ 1*(s+1)+1
          · by_cases H1 : b ≥ 1
            · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
              · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
              · omega
            · omega
          · omega
      · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
        · by_cases H18 : f ≥ 1
          · by_cases H9 : a + b + c + d + 2*f ≥ 2*(s+1)+1
            · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
            · omega
          · by_cases H0 : a ≥ 1
            · by_cases H1 : b ≥ 1
              · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
                · by_cases H21 : z ≥ 1
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                  · by_cases H3 : b + c + e ≥ 1*(s+1)+1
                    · by_cases H14 : e ≥ 1
                      · by_cases H15 : a + c + d + e ≥ 1*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                        · omega
                      · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
                        · by_cases H6 : a + c + d + e ≥ 1*(s+1)+1
                          · by_cases H7 : a + b + c + f ≥ 1*(s+1)+2
                            · by_cases H9 : a + b + c + d + 2*f ≥ 2*(s+1)+1
                              · by_cases H10 : a + 2*b + 2*c + 2*d + e + 2*f + z ≥ 4*(s+1)+1
                                · exact (Or.inl (by repeat' constructor <;> omega))
                                · omega
                              · omega
                            · omega
                          · omega
                        · omega
                    · omega
                · omega
              · by_cases H3 : b + c + e ≥ 1*(s+1)+1
                · by_cases H14 : e ≥ 1
                  · by_cases H15 : a + c + d + e ≥ 1*(s+1)+2
                    · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                    · omega
                  · omega
                · omega
            · omega
        · omega
    · by_cases H12 : b + d + e + f ≥ 1*(s+1)+1
      · by_cases H11 : d ≥ 1
        · by_cases H1 : b ≥ 1
          · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
            · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
            · omega
          · by_cases H14 : e ≥ 1
            · by_cases H17 : a + d + f ≥ 1*(s+1)+1
              · by_cases H0 : a ≥ 1
                · by_cases H15 : a + c + d + e ≥ 1*(s+1)+2
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                  · omega
                · by_cases H18 : f ≥ 1
                  · by_cases H20 : b + c + d + e + f + z ≥ 2*(s+1)+1
                    · by_cases H21 : z ≥ 1
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))))
                      · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
                        · by_cases H6 : a + c + d + e ≥ 1*(s+1)+1
                          · by_cases H9 : a + b + c + d + 2*f ≥ 2*(s+1)+1
                            · by_cases H10 : a + 2*b + 2*c + 2*d + e + 2*f + z ≥ 4*(s+1)+1
                              · by_cases H19 : b + d + e + f ≥ 1*(s+1)+2
                                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))
                                · omega
                              · omega
                            · omega
                          · omega
                        · omega
                    · omega
                  · omega
              · omega
            · omega
        · by_cases H21 : z ≥ 1
          · by_cases H14 : e ≥ 1
            · by_cases H18 : f ≥ 1
              · by_cases H20 : b + c + d + e + f + z ≥ 2*(s+1)+1
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))))
                · omega
              · by_cases H0 : a ≥ 1
                · by_cases H1 : b ≥ 1
                  · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
                    · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                      · omega
                    · omega
                  · omega
                · omega
            · by_cases H0 : a ≥ 1
              · by_cases H1 : b ≥ 1
                · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
                  · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                    · omega
                  · omega
                · omega
              · omega
          · omega
      · omega
  · by_cases H0 : a ≥ 1
    · by_cases H14 : e ≥ 1
      · by_cases H12 : b + d + e + f ≥ 1*(s+1)+1
        · by_cases H15 : a + c + d + e ≥ 1*(s+1)+2
          · by_cases H11 : d ≥ 1
            · by_cases H17 : a + d + f ≥ 1*(s+1)+1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
              · omega
            · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
              · by_cases H2 : c ≥ 1
                · by_cases H3 : b + c + e ≥ 1*(s+1)+1
                  · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                  · omega
                · by_cases H21 : z ≥ 1
                  · by_cases H1 : b ≥ 1
                    · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                      · omega
                    · by_cases H18 : f ≥ 1
                      · by_cases H20 : b + c + d + e + f + z ≥ 2*(s+1)+1
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))))
                        · omega
                      · omega
                  · omega
              · omega
          · by_cases H21 : z ≥ 1
            · by_cases H18 : f ≥ 1
              · by_cases H20 : b + c + d + e + f + z ≥ 2*(s+1)+1
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))))
                · omega
              · by_cases H1 : b ≥ 1
                · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
                  · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                    · omega
                  · omega
                · omega
            · omega
        · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
          · by_cases H1 : b ≥ 1
            · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
              · by_cases H21 : z ≥ 1
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                · omega
              · omega
            · by_cases H2 : c ≥ 1
              · by_cases H3 : b + c + e ≥ 1*(s+1)+1
                · by_cases H15 : a + c + d + e ≥ 1*(s+1)+2
                  · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                  · omega
                · omega
              · omega
          · omega
      · by_cases H1 : b ≥ 1
        · by_cases H8 : a + b + c + d + f + z ≥ 2*(s+1)+1
          · by_cases H16 : a + b + c + f ≥ 1*(s+1)+1
            · by_cases H21 : z ≥ 1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
              · omega
            · omega
          · omega
        · omega
    · by_cases H12 : b + d + e + f ≥ 1*(s+1)+1
      · by_cases H14 : e ≥ 1
        · by_cases H18 : f ≥ 1
          · by_cases H20 : b + c + d + e + f + z ≥ 2*(s+1)+1
            · by_cases H21 : z ≥ 1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))))
              · omega
            · omega
          · omega
        · omega
      · omega


def properBoundsL (k : Nat) (u : Exp7) : Prop :=
  u.old.c + u.old.d + u.z ≥ 1*k ∧
  u.old.b + u.old.d + u.old.e + u.old.f ≥ 1*k ∧
  u.old.b + u.old.c + u.old.e ≥ 1*k ∧
  u.old.b + u.old.c + u.old.d + u.old.f ≥ 1*k ∧
  u.old.b + u.old.c + u.old.d + u.old.e + u.old.f + u.z ≥ 2*k ∧
  2*u.old.b + u.old.c + u.old.d + u.old.e + u.old.f ≥ 2*k ∧
  u.old.a + u.old.d + u.old.f ≥ 1*k ∧
  u.old.a + u.old.c + u.old.d + u.old.e ≥ 1*k ∧
  u.old.a + u.old.b + u.old.c + u.old.f ≥ 1*k ∧
  u.old.a + u.old.b + u.old.c + u.old.d + u.old.f + u.z ≥ 2*k ∧
  u.old.a + u.old.b + u.old.c + u.old.d + 2*u.old.f ≥ 2*k

def boundsL (k : Nat) (u : Exp7) : Prop := properBoundsL k u ∧ 4*k ≤ weight u

theorem removeL (k : Nat) (u : Exp7) (h : boundsL (k+1) u) :
    ∃ g ∈ L, le7 g u ∧ boundsL k (sub7 u g) := by
  obtain ⟨⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10⟩,h11⟩ := h
  have hs := stepL u.old.a u.old.b u.old.c u.old.d u.old.e u.old.f u.z k h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
  simp only [weight] at h11
  rcases hs with h | h | h | h | h | h | h | h | h
  · refine ⟨⟨⟨1,1,1,0,0,0⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨0,1,0,1,0,0⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨0,0,1,1,0,0⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨1,0,1,0,1,0⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨1,0,0,1,1,0⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨0,0,1,0,0,1⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨0,0,0,1,1,1⟩,0⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨1,1,0,0,0,0⟩,1⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega
  · refine ⟨⟨⟨0,0,0,0,1,1⟩,1⟩, by simp [L], ?_, ?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [boundsL,properBoundsL,weight,sub7,sub]; repeat' constructor <;> omega

theorem powerL_iff (k : Nat) (u : Exp7) : Power7 L k u ↔ boundsL k u := by
  induction k generalizing u with
  | zero => simp [Power7,boundsL,properBoundsL]
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      have hh := (ih _).mp hp
      simp only [L, List.mem_cons, List.mem_nil_iff, or_false] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      all_goals simp [boundsL,properBoundsL,weight,sub7,sub,le7,le] at hh hgu ⊢
      all_goals repeat' constructor <;> omega
    · intro h
      obtain ⟨g,hg,hgu,hb⟩ := removeL k u h
      exact ⟨g,hg,hgu,(ih _).mpr hb⟩

def scale7 (t : Nat) (u : Exp7) : Exp7 := ⟨scale t u.old,t*u.z⟩

theorem normalL (t k : Nat) (u : Exp7) (ht : 0 < t)
    (h : Power7 L (t*k) (scale7 t u)) : Power7 L k u := by
  have hh := (powerL_iff (t*k) (scale7 t u)).mp h
  apply (powerL_iff k u).mpr
  simp only [boundsL, properBoundsL, weight, scale7, scale] at hh ⊢
  obtain ⟨⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10⟩,h11⟩ := hh
  repeat' constructor
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h0
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h1
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h3
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h4
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h5
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h6
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h7
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h8
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h9
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h10
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h11

-- A full socle is exactly a point satisfying the 11 proper-support rows
-- and one unit below the sole full-support inequality.
theorem socleL_iff (k : Nat) (u : Exp7) : socle7 L k u ↔
    properBoundsL k u ∧ weight u + 1 = 4*k := by
  constructor
  · intro h
    have h0 := (powerL_iff k (add7 u (basis7 0))).mp (h.2 0)
    have h1 := (powerL_iff k (add7 u (basis7 1))).mp (h.2 1)
    have h2 := (powerL_iff k (add7 u (basis7 2))).mp (h.2 2)
    have h3 := (powerL_iff k (add7 u (basis7 3))).mp (h.2 3)
    have h4 := (powerL_iff k (add7 u (basis7 4))).mp (h.2 4)
    have h5 := (powerL_iff k (add7 u (basis7 5))).mp (h.2 5)
    have h6 := (powerL_iff k (add7 u (basis7 6))).mp (h.2 6)
    change boundsL k (add7 u ⟨⟨1,0,0,0,0,0⟩,0⟩) at h0
    change boundsL k (add7 u ⟨⟨0,1,0,0,0,0⟩,0⟩) at h1
    change boundsL k (add7 u ⟨⟨0,0,1,0,0,0⟩,0⟩) at h2
    change boundsL k (add7 u ⟨⟨0,0,0,1,0,0⟩,0⟩) at h3
    change boundsL k (add7 u ⟨⟨0,0,0,0,1,0⟩,0⟩) at h4
    change boundsL k (add7 u ⟨⟨0,0,0,0,0,1⟩,0⟩) at h5
    change boundsL k (add7 u ⟨⟨0,0,0,0,0,0⟩,1⟩) at h6
    have hp : properBoundsL k u := by
      simp [boundsL,properBoundsL,weight,add7,add] at h0 h1 h2 h3 h4 h5 h6 ⊢
      repeat' constructor <;> omega
    have hl : ¬ 4*k ≤ weight u := by
      intro ht
      exact h.1 ((powerL_iff k u).mpr ⟨hp,ht⟩)
    refine ⟨hp,?_⟩
    have hw := h0.2
    simp [weight,add7,add] at hw
    simp [weight] at hl ⊢
    omega
  · rintro ⟨hp,hw⟩
    constructor
    · intro h
      have h' := ((powerL_iff k u).mp h).2
      omega
    · intro i
      apply (powerL_iff k _).mpr
      have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 := by omega
      simp only [properBoundsL,weight] at hp hw
      rcases hi with h|h|h|h|h|h|h
      · have he : i = 0 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨1,0,0,0,0,0⟩,0⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega
      · have he : i = 1 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨0,1,0,0,0,0⟩,0⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega
      · have he : i = 2 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨0,0,1,0,0,0⟩,0⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega
      · have he : i = 3 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨0,0,0,1,0,0⟩,0⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega
      · have he : i = 4 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨0,0,0,0,1,0⟩,0⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega
      · have he : i = 5 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨0,0,0,0,0,1⟩,0⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega
      · have he : i = 6 := Fin.ext h
        rw [he]
        change boundsL k (add7 u ⟨⟨0,0,0,0,0,0⟩,1⟩)
        simp [boundsL,properBoundsL,weight,add7,add]
        repeat' constructor <;> omega

-- The coordinates of a product of the seven weight-four generators,
-- with the base socle abcdefz added. The seven multiplicities are unique.
structure Counts where
  bd : Nat
  cd : Nat
  ace : Nat
  ade : Nat
  cf : Nat
  abz : Nat
  efz : Nat
  deriving DecidableEq

def countSum (q : Counts) : Nat := q.bd+q.cd+q.ace+q.ade+q.cf+q.abz+q.efz

def socleOf (q : Counts) : Exp7 :=
  ⟨⟨1+q.ace+q.ade+q.abz, 1+q.bd+q.abz, 1+q.cd+q.ace+q.cf,
    1+q.bd+q.cd+q.ade, 1+q.ace+q.ade+q.efz, 1+q.cf+q.efz⟩,
    1+q.abz+q.efz⟩

-- Seven proper-support slacks give a direct inverse, without division.
def decodeSocle (k : Nat) (u : Exp7) : Counts :=
  ⟨2*u.old.b+u.old.c+u.old.d+u.old.e+u.old.f-2*k,
   u.old.c+u.old.d+u.z-k,
   u.old.b+u.old.c+u.old.e-k,
   u.old.a+u.old.d+u.old.f-k,
   u.old.a+u.old.b+u.old.c+u.old.d+2*u.old.f-2*k,
   u.old.a+u.old.b+u.old.c+u.old.d+u.old.f+u.z-2*k,
   u.old.b+u.old.c+u.old.d+u.old.e+u.old.f+u.z-2*k⟩

theorem decode_inverse (k : Nat) (u : Exp7) (h : socle7 L k u) :
    countSum (decodeSocle k u) + 3 = k ∧ socleOf (decodeSocle k u) = u := by
  have hs := (socleL_iff k u).mp h
  obtain ⟨⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10⟩,hw⟩ := hs
  simp [weight] at hw
  constructor
  · simp [countSum,decodeSocle]; omega
  · cases u with
    | mk u z =>
      cases u
      simp only [socleOf,decodeSocle,Exp7.mk.injEq,Exp.mk.injEq] at *
      repeat' constructor <;> omega

theorem encode_socle (q : Counts) (k : Nat) (hk : countSum q + 3 = k) :
    socle7 L k (socleOf q) := by
  apply (socleL_iff _ _).mpr
  simp [properBoundsL,weight,socleOf,countSum] at hk ⊢
  repeat' constructor <;> omega

theorem encode_inverse (q : Counts) (k : Nat) (hk : countSum q + 3 = k) :
    decodeSocle k (socleOf q) = q := by
  cases q
  simp [decodeSocle,socleOf,countSum,Counts.mk.injEq] at hk ⊢
  repeat' constructor <;> omega

-- Exact bijection theorem, at every natural power including k<3.
theorem exact_socle_bijection (k : Nat) (u : Exp7) : socle7 L k u ↔
    ∃ q : Counts, (countSum q + 3 = k ∧ socleOf q = u) ∧
      ∀ r : Counts, (countSum r + 3 = k ∧ socleOf r = u) → r = q := by
  constructor
  · intro h
    have hh := decode_inverse k u h
    refine ⟨decodeSocle k u,hh,?_⟩
    intro q hq
    have hInv := encode_inverse q k hq.1
    rw [hq.2] at hInv
    exact hInv.symm
  · rintro ⟨q,hq,_⟩
    rw [← hq.2]
    exact encode_socle q k hq.1

#print axioms stepL
#print axioms removeL
#print axioms powerL_iff
#print axioms normalL
#print axioms socleL_iff
#print axioms decode_inverse
#print axioms encode_socle
#print axioms encode_inverse
#print axioms exact_socle_bijection
end LeafGreedy92

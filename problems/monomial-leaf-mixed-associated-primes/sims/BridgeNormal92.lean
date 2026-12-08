import LeafGreedy92

namespace BridgeNormal92
open LeafGreedy92

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem stepBridgeI (a b c d e f s : Nat)
    (h0 : b + c + e + f ≥ 1*(s+1))
    (h1 : b + c + d + f ≥ 1*(s+1))
    (h2 : b + c + d + e ≥ 1*(s+1))
    (h3 : 2*b + 2*c + d + e + f ≥ 2*(s+1))
    (h4 : a + c + e + f ≥ 1*(s+1))
    (h5 : a + c + d + f ≥ 1*(s+1))
    (h6 : a + c + d + e ≥ 1*(s+1))
    (h7 : a + b + d + f ≥ 1*(s+1))
    (h8 : a + b + d + e ≥ 1*(s+1))
    (h9 : a + b + c + d + e + f ≥ 2*(s+1))
    (h10 : a + b + c + 2*d + 2*f ≥ 2*(s+1))
    (h11 : a + b + c + 2*d + 2*e ≥ 2*(s+1))
    (h12 : 2*a + 2*c + d + e + f ≥ 2*(s+1))
    : (a ≥ 1 ∧ b ≥ 1 ∧ a + b + d + f ≥ 1*(s+1)+1 ∧ a + b + d + e ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ c ≥ 1 ∧ a + c + e + f ≥ 1*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ 2*a + 2*c + d + e + f ≥ 2*(s+1)+2)
      ∨ (b ≥ 1 ∧ c ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ 2*b + 2*c + d + e + f ≥ 2*(s+1)+2)
      ∨ (c ≥ 1 ∧ d ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ 2*b + 2*c + d + e + f ≥ 2*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + c + 2*d + 2*f ≥ 2*(s+1)+1 ∧ a + b + c + 2*d + 2*e ≥ 2*(s+1)+1 ∧ 2*a + 2*c + d + e + f ≥ 2*(s+1)+1)
      ∨ (d ≥ 1 ∧ e ≥ 1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + d + e ≥ 1*(s+1)+1 ∧ a + b + c + 2*d + 2*e ≥ 2*(s+1)+2)
      ∨ (d ≥ 1 ∧ f ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + b + d + f ≥ 1*(s+1)+1 ∧ a + b + c + 2*d + 2*f ≥ 2*(s+1)+2)
      ∨ (e ≥ 1 ∧ f ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+1 ∧ a + c + e + f ≥ 1*(s+1)+1) := by
  by_cases H0 : a ≥ 1
  · by_cases H1 : b ≥ 1
    · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
      · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
        · exact (Or.inl (by repeat' constructor <;> omega))
        · by_cases H5 : a + c + e + f ≥ 1*(s+1)+1
          · by_cases H9 : b + c + e + f ≥ 1*(s+1)+1
            · by_cases H20 : f ≥ 1
              · by_cases H18 : e ≥ 1
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
                · by_cases H4 : c ≥ 1
                  · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
                    · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                      · by_cases H8 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                        · omega
                      · omega
                    · omega
                  · omega
              · omega
            · omega
          · omega
      · by_cases H5 : a + c + e + f ≥ 1*(s+1)+1
        · by_cases H9 : b + c + e + f ≥ 1*(s+1)+1
          · by_cases H18 : e ≥ 1
            · by_cases H20 : f ≥ 1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
              · by_cases H4 : c ≥ 1
                · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                  · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
                    · by_cases H8 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                      · omega
                    · omega
                  · omega
                · omega
            · by_cases H4 : c ≥ 1
              · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
                · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                  · by_cases H8 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                    · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                    · omega
                  · omega
                · omega
              · omega
          · omega
        · omega
    · by_cases H5 : a + c + e + f ≥ 1*(s+1)+1
      · by_cases H18 : e ≥ 1
        · by_cases H20 : f ≥ 1
          · by_cases H9 : b + c + e + f ≥ 1*(s+1)+1
            · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
            · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
              · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                · by_cases H4 : c ≥ 1
                  · by_cases H8 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                    · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                    · omega
                  · by_cases H13 : d ≥ 1
                    · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
                      · by_cases H10 : b + c + d + f ≥ 1*(s+1)+1
                        · by_cases H21 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                          · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                          · omega
                        · omega
                      · omega
                    · omega
                · omega
              · omega
          · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
            · by_cases H4 : c ≥ 1
              · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
                · by_cases H8 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                  · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                  · omega
                · omega
              · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
                · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
                  · by_cases H13 : d ≥ 1
                    · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                      · omega
                    · omega
                  · omega
                · omega
            · omega
        · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
          · by_cases H4 : c ≥ 1
            · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
              · by_cases H8 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                · omega
              · omega
            · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
              · by_cases H10 : b + c + d + f ≥ 1*(s+1)+1
                · by_cases H13 : d ≥ 1
                  · by_cases H20 : f ≥ 1
                    · by_cases H21 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                      · omega
                    · omega
                  · omega
                · omega
              · omega
          · omega
      · omega
  · by_cases H9 : b + c + e + f ≥ 1*(s+1)+1
    · by_cases H18 : e ≥ 1
      · by_cases H20 : f ≥ 1
        · by_cases H5 : a + c + e + f ≥ 1*(s+1)+1
          · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
          · by_cases H10 : b + c + d + f ≥ 1*(s+1)+1
            · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
              · by_cases H13 : d ≥ 1
                · by_cases H4 : c ≥ 1
                  · by_cases H1 : b ≥ 1
                    · by_cases H12 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                      · omega
                    · omega
                  · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
                    · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
                      · by_cases H21 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                        · omega
                      · omega
                    · omega
                · omega
              · omega
            · omega
        · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
          · by_cases H4 : c ≥ 1
            · by_cases H10 : b + c + d + f ≥ 1*(s+1)+1
              · by_cases H1 : b ≥ 1
                · by_cases H12 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                  · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                  · omega
                · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                  · by_cases H13 : d ≥ 1
                    · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
                      · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                        · omega
                      · omega
                    · omega
                  · omega
              · omega
            · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
              · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                · by_cases H13 : d ≥ 1
                  · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                    · omega
                  · omega
                · omega
              · omega
          · omega
      · by_cases H10 : b + c + d + f ≥ 1*(s+1)+1
        · by_cases H4 : c ≥ 1
          · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
            · by_cases H1 : b ≥ 1
              · by_cases H12 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                · omega
              · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
                · by_cases H13 : d ≥ 1
                  · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
                    · by_cases H20 : f ≥ 1
                      · by_cases H21 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                        · omega
                      · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                        · by_cases H14 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                          · by_cases H15 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                            · by_cases H16 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                              · by_cases H17 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                                · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                                · omega
                              · omega
                            · omega
                          · omega
                        · omega
                    · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                      · by_cases H14 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                        · by_cases H15 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                          · by_cases H16 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                            · by_cases H17 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                              · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                              · omega
                            · omega
                          · omega
                        · omega
                      · omega
                  · omega
                · omega
            · omega
          · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
            · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
              · by_cases H13 : d ≥ 1
                · by_cases H20 : f ≥ 1
                  · by_cases H21 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                    · omega
                  · omega
                · omega
              · omega
            · omega
        · omega
    · by_cases H13 : d ≥ 1
      · by_cases H6 : a + c + d + f ≥ 1*(s+1)+1
        · by_cases H10 : b + c + d + f ≥ 1*(s+1)+1
          · by_cases H2 : a + b + d + f ≥ 1*(s+1)+1
            · by_cases H20 : f ≥ 1
              · by_cases H21 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                · omega
              · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
                · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
                  · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
                    · by_cases H18 : e ≥ 1
                      · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                        · omega
                      · by_cases H4 : c ≥ 1
                        · by_cases H14 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                          · by_cases H15 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                            · by_cases H16 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                              · by_cases H17 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                                · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                                · omega
                              · omega
                            · omega
                          · omega
                        · omega
                    · omega
                  · omega
                · omega
            · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
              · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
                · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
                  · by_cases H18 : e ≥ 1
                    · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                      · omega
                    · omega
                  · by_cases H4 : c ≥ 1
                    · by_cases H14 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                      · by_cases H15 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                        · by_cases H16 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                          · by_cases H17 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                            · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                            · omega
                          · omega
                        · omega
                      · omega
                    · omega
                · omega
              · omega
          · omega
        · by_cases H3 : a + b + d + e ≥ 1*(s+1)+1
          · by_cases H7 : a + c + d + e ≥ 1*(s+1)+1
            · by_cases H11 : b + c + d + e ≥ 1*(s+1)+1
              · by_cases H18 : e ≥ 1
                · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                  · omega
                · omega
              · omega
            · omega
          · omega
      · omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem stepBridgeJ (a b c d e f s : Nat)
    (h0 : c + d ≥ 1*(s+1))
    (h1 : b + c + e + f ≥ 1*(s+1))
    (h2 : a + c + e + f ≥ 1*(s+1))
    (h3 : a + b + d + f ≥ 1*(s+1))
    (h4 : a + b + d + e ≥ 1*(s+1))
    (h5 : a + b + 2*c + d + 2*e + 2*f ≥ 3*(s+1))
    (h6 : 2*a + 2*b + c + 2*d + e + f ≥ 3*(s+1))
    : (a ≥ 1 ∧ c ≥ 1 ∧ a + c + e + f ≥ 1*(s+1)+1)
      ∨ (b ≥ 1 ∧ c ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+1)
      ∨ (c ≥ 1 ∧ d ≥ 1 ∧ c + d ≥ 1*(s+1)+1)
      ∨ (d ≥ 1 ∧ e ≥ 1 ∧ a + b + d + e ≥ 1*(s+1)+1)
      ∨ (d ≥ 1 ∧ f ≥ 1 ∧ a + b + d + f ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ b ≥ 1 ∧ d ≥ 1 ∧ a + b + d + f ≥ 1*(s+1)+2 ∧ a + b + d + e ≥ 1*(s+1)+2 ∧ 2*a + 2*b + c + 2*d + e + f ≥ 3*(s+1)+3)
      ∨ (c ≥ 1 ∧ e ≥ 1 ∧ f ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+2 ∧ a + c + e + f ≥ 1*(s+1)+2 ∧ a + b + 2*c + d + 2*e + 2*f ≥ 3*(s+1)+3) := by
  by_cases H1 : c ≥ 1
  · by_cases H5 : d ≥ 1
    · by_cases H6 : c + d ≥ 1*(s+1)+1
      · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
      · by_cases H0 : a ≥ 1
        · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
          · exact (Or.inl (by repeat' constructor <;> omega))
          · by_cases H3 : b ≥ 1
            · by_cases H4 : b + c + e + f ≥ 1*(s+1)+1
              · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
              · omega
            · omega
        · by_cases H7 : e ≥ 1
          · by_cases H8 : a + b + d + e ≥ 1*(s+1)+1
            · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
            · by_cases H9 : f ≥ 1
              · by_cases H10 : a + b + d + f ≥ 1*(s+1)+1
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                · omega
              · omega
          · by_cases H3 : b ≥ 1
            · by_cases H4 : b + c + e + f ≥ 1*(s+1)+1
              · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
              · omega
            · omega
    · by_cases H0 : a ≥ 1
      · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
        · exact (Or.inl (by repeat' constructor <;> omega))
        · omega
      · by_cases H3 : b ≥ 1
        · by_cases H4 : b + c + e + f ≥ 1*(s+1)+1
          · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
          · omega
        · by_cases H7 : e ≥ 1
          · by_cases H9 : f ≥ 1
            · by_cases H14 : b + c + e + f ≥ 1*(s+1)+2
              · by_cases H15 : a + c + e + f ≥ 1*(s+1)+2
                · by_cases H16 : a + b + 2*c + d + 2*e + 2*f ≥ 3*(s+1)+3
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
                  · omega
                · omega
              · omega
            · omega
          · omega
  · by_cases H5 : d ≥ 1
    · by_cases H7 : e ≥ 1
      · by_cases H8 : a + b + d + e ≥ 1*(s+1)+1
        · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
        · omega
      · by_cases H9 : f ≥ 1
        · by_cases H10 : a + b + d + f ≥ 1*(s+1)+1
          · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
          · omega
        · by_cases H0 : a ≥ 1
          · by_cases H3 : b ≥ 1
            · by_cases H11 : a + b + d + f ≥ 1*(s+1)+2
              · by_cases H12 : a + b + d + e ≥ 1*(s+1)+2
                · by_cases H13 : 2*a + 2*b + c + 2*d + e + f ≥ 3*(s+1)+3
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                  · omega
                · omega
              · omega
            · omega
          · omega
    · omega

def BI : List Exp := [⟨1,1,0,0,0,0⟩, ⟨1,0,1,0,0,0⟩, ⟨0,1,1,0,0,0⟩, ⟨0,0,1,1,0,0⟩, ⟨0,0,0,1,1,0⟩, ⟨0,0,0,1,0,1⟩, ⟨0,0,0,0,1,1⟩]
def boundsBI (k : Nat) (u : Exp) : Prop :=
  u.b + u.c + u.e + u.f ≥ 1*k ∧
  u.b + u.c + u.d + u.f ≥ 1*k ∧
  u.b + u.c + u.d + u.e ≥ 1*k ∧
  2*u.b + 2*u.c + u.d + u.e + u.f ≥ 2*k ∧
  u.a + u.c + u.e + u.f ≥ 1*k ∧
  u.a + u.c + u.d + u.f ≥ 1*k ∧
  u.a + u.c + u.d + u.e ≥ 1*k ∧
  u.a + u.b + u.d + u.f ≥ 1*k ∧
  u.a + u.b + u.d + u.e ≥ 1*k ∧
  u.a + u.b + u.c + u.d + u.e + u.f ≥ 2*k ∧
  u.a + u.b + u.c + 2*u.d + 2*u.f ≥ 2*k ∧
  u.a + u.b + u.c + 2*u.d + 2*u.e ≥ 2*k ∧
  2*u.a + 2*u.c + u.d + u.e + u.f ≥ 2*k
theorem removeBI (k : Nat) (u : Exp) (h : boundsBI (k+1) u) :
    ∃ g ∈ BI, le g u ∧ boundsBI k (sub u g) := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12⟩ := h
  have hs := stepBridgeI u.a u.b u.c u.d u.e u.f k h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12
  rcases hs with h | h | h | h | h | h | h
  · refine ⟨⟨1,1,0,0,0,0⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨1,0,1,0,0,0⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,1,1,0,0,0⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,1,0,0⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,1,1,0⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,1,0,1⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,0,1,1⟩, by simp [BI], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBI, sub]; repeat' constructor <;> omega

theorem powerBI_iff (k : Nat) (u : Exp) : Power BI k u ↔ boundsBI k u := by
  induction k generalizing u with
  | zero => simp [Power, boundsBI]
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      have hh := (ih _).mp hp
      simp only [BI, List.mem_cons, List.mem_nil_iff, or_false] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      all_goals simp [boundsBI, sub, le] at hh hgu ⊢
      all_goals repeat' constructor <;> omega
    · intro h
      obtain ⟨g,hg,hgu,hb⟩ := removeBI k u h
      exact ⟨g,hg,hgu,(ih _).mpr hb⟩

theorem normalBI (t k : Nat) (u : Exp) (ht : 0 < t)
    (h : Power BI (t*k) (scale t u)) : Power BI k u := by
  have hh := (powerBI_iff (t*k) (scale t u)).mp h
  apply (powerBI_iff k u).mpr
  simp only [boundsBI, scale] at hh ⊢
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12⟩ := hh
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
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h12

def BJ : List Exp := [⟨1,0,1,0,0,0⟩, ⟨0,1,1,0,0,0⟩, ⟨0,0,1,1,0,0⟩, ⟨0,0,0,1,1,0⟩, ⟨0,0,0,1,0,1⟩, ⟨1,1,0,1,0,0⟩, ⟨0,0,1,0,1,1⟩]
def boundsBJ (k : Nat) (u : Exp) : Prop :=
  u.c + u.d ≥ 1*k ∧
  u.b + u.c + u.e + u.f ≥ 1*k ∧
  u.a + u.c + u.e + u.f ≥ 1*k ∧
  u.a + u.b + u.d + u.f ≥ 1*k ∧
  u.a + u.b + u.d + u.e ≥ 1*k ∧
  u.a + u.b + 2*u.c + u.d + 2*u.e + 2*u.f ≥ 3*k ∧
  2*u.a + 2*u.b + u.c + 2*u.d + u.e + u.f ≥ 3*k
theorem removeBJ (k : Nat) (u : Exp) (h : boundsBJ (k+1) u) :
    ∃ g ∈ BJ, le g u ∧ boundsBJ k (sub u g) := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := h
  have hs := stepBridgeJ u.a u.b u.c u.d u.e u.f k h0 h1 h2 h3 h4 h5 h6
  rcases hs with h | h | h | h | h | h | h
  · refine ⟨⟨1,0,1,0,0,0⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,1,1,0,0,0⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,1,0,0⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,1,1,0⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,1,0,1⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨1,1,0,1,0,0⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,0,1,1⟩, by simp [BJ], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsBJ, sub]; repeat' constructor <;> omega

theorem powerBJ_iff (k : Nat) (u : Exp) : Power BJ k u ↔ boundsBJ k u := by
  induction k generalizing u with
  | zero => simp [Power, boundsBJ]
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      have hh := (ih _).mp hp
      simp only [BJ, List.mem_cons, List.mem_nil_iff, or_false] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      all_goals simp [boundsBJ, sub, le] at hh hgu ⊢
      all_goals repeat' constructor <;> omega
    · intro h
      obtain ⟨g,hg,hgu,hb⟩ := removeBJ k u h
      exact ⟨g,hg,hgu,(ih _).mpr hb⟩

theorem normalBJ (t k : Nat) (u : Exp) (ht : 0 < t)
    (h : Power BJ (t*k) (scale t u)) : Power BJ k u := by
  have hh := (powerBJ_iff (t*k) (scale t u)).mp h
  apply (powerBJ_iff k u).mpr
  simp only [boundsBJ, scale] at hh ⊢
  obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := hh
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

def BL : List Exp7 := [⟨⟨1,0,1,0,0,0⟩,0⟩, ⟨⟨0,1,1,0,0,0⟩,0⟩, ⟨⟨0,0,1,1,0,0⟩,0⟩, ⟨⟨0,0,0,1,1,0⟩,0⟩, ⟨⟨0,0,0,1,0,1⟩,0⟩, ⟨⟨1,1,0,1,0,0⟩,0⟩, ⟨⟨0,0,1,0,1,1⟩,0⟩, ⟨⟨1,1,0,0,0,0⟩,1⟩, ⟨⟨0,0,0,0,1,1⟩,1⟩]

theorem exact_BJ (u : Exp) : member BJ u ↔ member BI u ∧ (0 < u.c ∨ 0 < u.d) := by
  simp [member,BI,BJ,le]
  omega

theorem exact_BL (u : Exp7) : member7 BL u ↔ member BI u.old ∧ (0 < u.old.c ∨ 0 < u.old.d ∨ 0 < u.z) := by
  simp [member7,member,BL,BI,le7,le]
  omega

structure BCounts where
  ac : Nat
  bc : Nat
  cd : Nat
  de : Nat
  df : Nat
  abd : Nat
  cef : Nat
  abz : Nat
  efz : Nat
  deriving DecidableEq

def countSum (q : BCounts) : Nat := q.ac+q.bc+q.cd+q.de+q.df+q.abd+q.cef+q.abz+q.efz

def countExp (q : BCounts) : Exp7 :=
  ⟨⟨q.ac+q.abd+q.abz, q.bc+q.abd+q.abz,
     q.ac+q.bc+q.cd+q.cef, q.cd+q.de+q.df+q.abd,
     q.de+q.cef+q.efz, q.df+q.cef+q.efz⟩, q.abz+q.efz⟩

def countZero : BCounts := ⟨0,0,0,0,0,0,0,0,0⟩

def countAdd (q r : BCounts) : BCounts :=
  ⟨q.ac+r.ac,q.bc+r.bc,q.cd+r.cd,q.de+r.de,q.df+r.df,q.abd+r.abd,q.cef+r.cef,q.abz+r.abz,q.efz+r.efz⟩

theorem countAdd_sum (q r : BCounts) : countSum (countAdd q r) = countSum q + countSum r := by
  simp [countSum,countAdd]; omega

theorem countAdd_exp (q r : BCounts) : countExp (countAdd q r) = add7 (countExp q) (countExp r) := by
  simp [countExp,countAdd,add7,add]; repeat' constructor <;> omega

theorem powerBL_counts (k : Nat) (u : Exp7) : Power7 BL k u ↔
    ∃ q : BCounts, countSum q = k ∧ le7 (countExp q) u := by
  induction k generalizing u with
  | zero =>
    constructor
    · intro _
      exact ⟨countZero,rfl,by simp [countExp,countZero,le7,le]⟩
    · intro _; trivial
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      obtain ⟨q,hq,hqu⟩ := (ih _).mp hp
      simp only [BL,List.mem_cons,List.mem_nil_iff,or_false] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · refine ⟨countAdd ⟨1,0,0,0,0,0,0,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,1,0,0,0,0,0,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,1,0,0,0,0,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,0,1,0,0,0,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,0,0,1,0,0,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,0,0,0,1,0,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,0,0,0,0,1,0,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,0,0,0,0,0,1,0⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · refine ⟨countAdd ⟨0,0,0,0,0,0,0,0,1⟩ q, ?_, ?_⟩
        · rw [countAdd_sum,hq]; simp [countSum,Nat.add_comm]
        · rw [countAdd_exp]; exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
    · rintro ⟨q,hq,hqu⟩
      have hp : q.ac>0 ∨ q.bc>0 ∨ q.cd>0 ∨ q.de>0 ∨ q.df>0 ∨ q.abd>0 ∨ q.cef>0 ∨ q.abz>0 ∨ q.efz>0 := by
        simp [countSum] at hq; omega
      rcases hp with h|h|h|h|h|h|h|h|h
      · let r : BCounts := ⟨q.ac-1,q.bc,q.cd,q.de,q.df,q.abd,q.cef,q.abz,q.efz⟩
        refine ⟨⟨⟨1,0,1,0,0,0⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc-1,q.cd,q.de,q.df,q.abd,q.cef,q.abz,q.efz⟩
        refine ⟨⟨⟨0,1,1,0,0,0⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd-1,q.de,q.df,q.abd,q.cef,q.abz,q.efz⟩
        refine ⟨⟨⟨0,0,1,1,0,0⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd,q.de-1,q.df,q.abd,q.cef,q.abz,q.efz⟩
        refine ⟨⟨⟨0,0,0,1,1,0⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd,q.de,q.df-1,q.abd,q.cef,q.abz,q.efz⟩
        refine ⟨⟨⟨0,0,0,1,0,1⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd,q.de,q.df,q.abd-1,q.cef,q.abz,q.efz⟩
        refine ⟨⟨⟨1,1,0,1,0,0⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd,q.de,q.df,q.abd,q.cef-1,q.abz,q.efz⟩
        refine ⟨⟨⟨0,0,1,0,1,1⟩,0⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd,q.de,q.df,q.abd,q.cef,q.abz-1,q.efz⟩
        refine ⟨⟨⟨1,1,0,0,0,0⟩,1⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega
      · let r : BCounts := ⟨q.ac,q.bc,q.cd,q.de,q.df,q.abd,q.cef,q.abz,q.efz-1⟩
        refine ⟨⟨⟨0,0,0,0,1,1⟩,1⟩,by simp [BL],?_,(ih _).mpr ⟨r,?_,?_⟩⟩
        · simp [countExp,le7,le] at hqu ⊢; repeat' constructor <;> omega
        · simp [r,countSum] at hq ⊢; omega
        · simp [r,countExp,le7,le,sub7,sub] at hqu ⊢; repeat' constructor <;> omega

def hole (p q : Nat) : Exp7 := ⟨⟨p+1,p+1,1,1,q+1,q+1⟩,p+q+1⟩

def scale7 (t : Nat) (u : Exp7) : Exp7 := ⟨scale t u.old,t*u.z⟩

theorem hole_square (p q : Nat) : Power7 BL (2*(p+q+3)) (scale7 2 (hole p q)) := by
  apply (powerBL_counts _ _).mpr
  refine ⟨⟨1,1,0,1,1,0,0,2*p+1,2*q+1⟩,?_,?_⟩
  · simp [countSum]; omega
  · simp [countExp,hole,scale7,scale,le7,le]; repeat' constructor <;> omega

theorem hole_missing (p q : Nat) : ¬ Power7 BL (p+q+3) (hole p q) := by
  intro h
  obtain ⟨r,hr,hru⟩ := (powerBL_counts _ _).mp h
  simp [countSum,countExp,hole,le7,le] at hr hru
  omega

-- All natural powers >=3 have an explicit square-root hole.
theorem every_high_power_nonnormal (k : Nat) (hk : k>=3) :
    ∃ u : Exp7, ¬ Power7 BL k u ∧ Power7 BL (2*k) (scale7 2 u) := by
  have he : k-3+0+3=k := by omega
  refine ⟨hole (k-3) 0,?_,?_⟩
  · rw [← he]; exact hole_missing (k-3) 0
  · have hh := hole_square (k-3) 0
    rw [he] at hh
    exact hh

#print axioms stepBridgeI
#print axioms stepBridgeJ
#print axioms powerBI_iff
#print axioms powerBJ_iff
#print axioms normalBI
#print axioms normalBJ
#print axioms exact_BJ
#print axioms exact_BL
#print axioms powerBL_counts
#print axioms hole_square
#print axioms hole_missing
#print axioms every_high_power_nonnormal
end BridgeNormal92

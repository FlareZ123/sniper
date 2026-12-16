import BridgeNormal92

namespace BridgeNormal92
open LeafGreedy92

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem stepBridgeClosure (a b c d e f z s : Nat)
    (h0 : c + d + z ≥ 1*(s+1))
    (h1 : b + c + e + f ≥ 1*(s+1))
    (h2 : b + c + d + f ≥ 1*(s+1))
    (h3 : b + c + d + e ≥ 1*(s+1))
    (h4 : 2*b + 2*c + d + e + f ≥ 2*(s+1))
    (h5 : a + c + e + f ≥ 1*(s+1))
    (h6 : a + c + d + f ≥ 1*(s+1))
    (h7 : a + c + d + e ≥ 1*(s+1))
    (h8 : a + b + d + f ≥ 1*(s+1))
    (h9 : a + b + d + e ≥ 1*(s+1))
    (h10 : a + b + c + d + e + f ≥ 2*(s+1))
    (h11 : a + b + c + 2*d + 2*f ≥ 2*(s+1))
    (h12 : a + b + c + 2*d + 2*e ≥ 2*(s+1))
    (h13 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1))
    (h14 : 2*a + 2*c + d + e + f ≥ 2*(s+1))
    (h15 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1))
    : (a ≥ 1 ∧ c ≥ 1 ∧ a + c + e + f ≥ 1*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ 2*a + 2*c + d + e + f ≥ 2*(s+1)+2)
      ∨ (b ≥ 1 ∧ c ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ 2*b + 2*c + d + e + f ≥ 2*(s+1)+2)
      ∨ (c ≥ 1 ∧ d ≥ 1 ∧ c + d + z ≥ 1*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ 2*b + 2*c + d + e + f ≥ 2*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + c + 2*d + 2*f ≥ 2*(s+1)+1 ∧ a + b + c + 2*d + 2*e ≥ 2*(s+1)+1 ∧ 2*a + 2*c + d + e + f ≥ 2*(s+1)+1)
      ∨ (d ≥ 1 ∧ e ≥ 1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + d + e ≥ 1*(s+1)+1 ∧ a + b + c + 2*d + 2*e ≥ 2*(s+1)+2)
      ∨ (d ≥ 1 ∧ f ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + b + d + f ≥ 1*(s+1)+1 ∧ a + b + c + 2*d + 2*f ≥ 2*(s+1)+2)
      ∨ (a ≥ 1 ∧ b ≥ 1 ∧ d ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ 2*b + 2*c + d + e + f ≥ 2*(s+1)+1 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + d + f ≥ 1*(s+1)+2 ∧ a + b + d + e ≥ 1*(s+1)+2 ∧ a + b + c + d + e + f ≥ 2*(s+1)+1 ∧ a + b + c + 2*d + 2*f ≥ 2*(s+1)+2 ∧ a + b + c + 2*d + 2*e ≥ 2*(s+1)+2 ∧ 2*a + 2*c + d + e + f ≥ 2*(s+1)+1 ∧ 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+3)
      ∨ (c ≥ 1 ∧ e ≥ 1 ∧ f ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+2 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ b + c + d + e ≥ 1*(s+1)+1 ∧ 2*b + 2*c + d + e + f ≥ 2*(s+1)+2 ∧ a + c + e + f ≥ 1*(s+1)+2 ∧ a + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1 ∧ a + b + c + d + e + f ≥ 2*(s+1)+1 ∧ a + b + c + 2*d + 2*f ≥ 2*(s+1)+1 ∧ a + b + c + 2*d + 2*e ≥ 2*(s+1)+1 ∧ a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+3 ∧ 2*a + 2*c + d + e + f ≥ 2*(s+1)+2)
      ∨ (a ≥ 1 ∧ b ≥ 1 ∧ z ≥ 1 ∧ a + b + d + f ≥ 1*(s+1)+1 ∧ a + b + d + e ≥ 1*(s+1)+1 ∧ 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2)
      ∨ (e ≥ 1 ∧ f ≥ 1 ∧ z ≥ 1 ∧ b + c + e + f ≥ 1*(s+1)+1 ∧ a + c + e + f ≥ 1*(s+1)+1 ∧ a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2)
      ∨ (s = 2 ∧ a = 1 ∧ b = 1 ∧ c = 1 ∧ d = 1 ∧ e = 1 ∧ f = 1 ∧ z = 1) := by
  by_cases H3 : a + c + d + f ≥ 1*(s+1)+1
  · by_cases H4 : a + c + d + e ≥ 1*(s+1)+1
    · by_cases H1 : c ≥ 1
      · by_cases H0 : a ≥ 1
        · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
          · by_cases H5 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
            · exact (Or.inl (by repeat' constructor <;> omega))
            · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
              · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
                · by_cases H11 : d ≥ 1
                  · by_cases H6 : b ≥ 1
                    · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                      · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                        · by_cases H17 : e ≥ 1
                          · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                            · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                              · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                              · by_cases H20 : f ≥ 1
                                · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                                  · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                                    · by_cases H30 : z ≥ 1
                                      · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                                        · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                                          · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                                          · by_cases H12 : c + d + z ≥ 1*(s+1)+1
                                            · omega
                                            · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega))))))))))
                                      · omega
                                  · omega
                                · omega
                            · omega
                          · omega
                      · omega
                    · omega
                  · omega
                · omega
              · omega
          · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
            · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
              · by_cases H11 : d ≥ 1
                · by_cases H6 : b ≥ 1
                  · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                    · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                      · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                      · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                        · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                          · by_cases H17 : e ≥ 1
                            · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                            · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                              · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                                · by_cases H20 : f ≥ 1
                                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                                  · by_cases H30 : z ≥ 1
                                    · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                                      · omega
                                    · by_cases H13 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                                      · by_cases H16 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                                        · by_cases H12 : c + d + z ≥ 1*(s+1)+1
                                          · by_cases H14 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                                            · by_cases H15 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                                              · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                                              · omega
                                            · omega
                                          · omega
                                        · omega
                                      · omega
                                · omega
                              · omega
                          · omega
                        · omega
                    · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                      · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                        · by_cases H17 : e ≥ 1
                          · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                          · omega
                        · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                          · by_cases H20 : f ≥ 1
                            · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                              · omega
                            · by_cases H30 : z ≥ 1
                              · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                                · omega
                              · omega
                          · omega
                      · omega
                  · omega
                · omega
              · omega
            · omega
        · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
          · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
            · by_cases H11 : d ≥ 1
              · by_cases H17 : e ≥ 1
                · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                  · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                    · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                    · omega
                  · by_cases H20 : f ≥ 1
                    · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                      · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                        · omega
                      · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                        · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                          · by_cases H6 : b ≥ 1
                            · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                            · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                              · by_cases H30 : z ≥ 1
                                · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                                  · omega
                                · by_cases H14 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                                  · by_cases H15 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                                    · by_cases H12 : c + d + z ≥ 1*(s+1)+1
                                      · by_cases H13 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                                        · by_cases H16 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                                          · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                                          · omega
                                        · omega
                                      · omega
                                    · omega
                                  · omega
                              · omega
                          · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                            · by_cases H30 : z ≥ 1
                              · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                                · omega
                              · omega
                            · omega
                        · omega
                    · omega
                · by_cases H6 : b ≥ 1
                  · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                    · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                      · omega
                    · omega
                  · by_cases H20 : f ≥ 1
                    · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                      · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                        · omega
                      · omega
                    · by_cases H12 : c + d + z ≥ 1*(s+1)+1
                      · by_cases H13 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                        · by_cases H14 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                          · by_cases H15 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                            · by_cases H16 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                              · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                              · omega
                            · omega
                          · omega
                        · omega
                      · omega
              · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                  · by_cases H6 : b ≥ 1
                    · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                    · by_cases H17 : e ≥ 1
                      · by_cases H20 : f ≥ 1
                        · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                          · by_cases H30 : z ≥ 1
                            · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                              · omega
                            · by_cases H5 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+2
                              · by_cases H14 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+1
                                · by_cases H15 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+1
                                  · by_cases H25 : a + b + c + d + e + f ≥ 2*(s+1)+1
                                    · by_cases H27 : b + c + e + f ≥ 1*(s+1)+2
                                      · by_cases H28 : a + c + e + f ≥ 1*(s+1)+2
                                        · by_cases H29 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+3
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
                      · omega
                  · omega
                · omega
            · omega
          · omega
      · by_cases H11 : d ≥ 1
        · by_cases H17 : e ≥ 1
          · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
            · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
              · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                · omega
              · by_cases H20 : f ≥ 1
                · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                  · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
                    · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                      · omega
                    · omega
                  · omega
                · omega
            · omega
          · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
            · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
              · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
                · by_cases H20 : f ≥ 1
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                  · by_cases H0 : a ≥ 1
                    · by_cases H6 : b ≥ 1
                      · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                        · by_cases H30 : z ≥ 1
                          · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                            · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                            · omega
                          · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
                            · by_cases H13 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+1
                              · by_cases H16 : 2*a + 2*c + d + e + f ≥ 2*(s+1)+1
                                · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                                  · by_cases H23 : a + b + d + f ≥ 1*(s+1)+2
                                    · by_cases H24 : a + b + d + e ≥ 1*(s+1)+2
                                      · by_cases H25 : a + b + c + d + e + f ≥ 2*(s+1)+1
                                        · by_cases H26 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+3
                                          · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                                          · omega
                                        · omega
                                      · omega
                                    · omega
                                  · omega
                                · omega
                              · omega
                            · omega
                        · omega
                      · omega
                    · omega
                · omega
              · omega
            · omega
        · by_cases H30 : z ≥ 1
          · by_cases H0 : a ≥ 1
            · by_cases H6 : b ≥ 1
              · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                  · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                    · omega
                  · omega
                · omega
              · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                  · by_cases H17 : e ≥ 1
                    · by_cases H20 : f ≥ 1
                      · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                        · omega
                      · omega
                    · omega
                  · omega
                · omega
            · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
              · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                · by_cases H17 : e ≥ 1
                  · by_cases H20 : f ≥ 1
                    · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                      · omega
                    · omega
                  · omega
                · omega
              · omega
          · omega
    · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
      · by_cases H20 : f ≥ 1
        · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
          · by_cases H11 : d ≥ 1
            · by_cases H22 : a + b + c + 2*d + 2*f ≥ 2*(s+1)+2
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
              · omega
            · by_cases H6 : b ≥ 1
              · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                · by_cases H30 : z ≥ 1
                  · by_cases H0 : a ≥ 1
                    · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                      · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                        · omega
                      · omega
                    · by_cases H1 : c ≥ 1
                      · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
                        · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                          · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                          · omega
                        · omega
                      · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                        · by_cases H17 : e ≥ 1
                          · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                            · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                            · omega
                          · omega
                        · omega
                  · by_cases H1 : c ≥ 1
                    · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
                      · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
                        · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                        · omega
                      · omega
                    · omega
                · omega
              · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
                  · by_cases H17 : e ≥ 1
                    · by_cases H30 : z ≥ 1
                      · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                        · omega
                      · omega
                    · omega
                  · omega
                · omega
          · omega
        · omega
      · omega
  · by_cases H6 : b ≥ 1
    · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
      · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
        · by_cases H1 : c ≥ 1
          · by_cases H8 : b + c + d + f ≥ 1*(s+1)+1
            · by_cases H10 : 2*b + 2*c + d + e + f ≥ 2*(s+1)+2
              · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
              · omega
            · omega
          · by_cases H17 : e ≥ 1
            · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
              · by_cases H30 : z ≥ 1
                · by_cases H0 : a ≥ 1
                  · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                    · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                      · omega
                    · omega
                  · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
                    · by_cases H20 : f ≥ 1
                      · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                        · omega
                      · by_cases H4 : a + c + d + e ≥ 1*(s+1)+1
                        · by_cases H11 : d ≥ 1
                          · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                            · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                            · omega
                          · omega
                        · omega
                    · by_cases H4 : a + c + d + e ≥ 1*(s+1)+1
                      · by_cases H11 : d ≥ 1
                        · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                          · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                          · omega
                        · omega
                      · omega
                · by_cases H4 : a + c + d + e ≥ 1*(s+1)+1
                  · by_cases H11 : d ≥ 1
                    · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                      · omega
                    · omega
                  · omega
              · omega
            · by_cases H0 : a ≥ 1
              · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                  · by_cases H30 : z ≥ 1
                    · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                      · omega
                    · omega
                  · omega
                · omega
              · omega
        · by_cases H30 : z ≥ 1
          · by_cases H0 : a ≥ 1
            · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
              · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
                · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                  · omega
                · omega
              · omega
            · omega
          · omega
      · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
        · by_cases H0 : a ≥ 1
          · by_cases H21 : a + b + d + f ≥ 1*(s+1)+1
            · by_cases H30 : z ≥ 1
              · by_cases H31 : 2*a + 2*b + c + 2*d + e + f + z ≥ 3*(s+1)+2
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))))
                · omega
              · omega
            · omega
          · omega
        · omega
    · by_cases H17 : e ≥ 1
      · by_cases H2 : a + c + e + f ≥ 1*(s+1)+1
        · by_cases H7 : b + c + e + f ≥ 1*(s+1)+1
          · by_cases H20 : f ≥ 1
            · by_cases H30 : z ≥ 1
              · by_cases H32 : a + b + 2*c + d + 2*e + 2*f + z ≥ 3*(s+1)+2
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))))))
                · omega
              · omega
            · by_cases H4 : a + c + d + e ≥ 1*(s+1)+1
              · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
                · by_cases H11 : d ≥ 1
                  · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                    · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                      · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                      · omega
                    · omega
                  · omega
                · omega
              · omega
          · omega
        · by_cases H4 : a + c + d + e ≥ 1*(s+1)+1
          · by_cases H9 : b + c + d + e ≥ 1*(s+1)+1
            · by_cases H11 : d ≥ 1
              · by_cases H18 : a + b + d + e ≥ 1*(s+1)+1
                · by_cases H19 : a + b + c + 2*d + 2*e ≥ 2*(s+1)+2
                  · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                  · omega
                · omega
              · omega
            · omega
          · omega
      · omega

def closureBounds (k : Nat) (u : Exp7) : Prop :=
  u.old.c + u.old.d + u.z ≥ 1*k ∧
  u.old.b + u.old.c + u.old.e + u.old.f ≥ 1*k ∧
  u.old.b + u.old.c + u.old.d + u.old.f ≥ 1*k ∧
  u.old.b + u.old.c + u.old.d + u.old.e ≥ 1*k ∧
  2*u.old.b + 2*u.old.c + u.old.d + u.old.e + u.old.f ≥ 2*k ∧
  u.old.a + u.old.c + u.old.e + u.old.f ≥ 1*k ∧
  u.old.a + u.old.c + u.old.d + u.old.f ≥ 1*k ∧
  u.old.a + u.old.c + u.old.d + u.old.e ≥ 1*k ∧
  u.old.a + u.old.b + u.old.d + u.old.f ≥ 1*k ∧
  u.old.a + u.old.b + u.old.d + u.old.e ≥ 1*k ∧
  u.old.a + u.old.b + u.old.c + u.old.d + u.old.e + u.old.f ≥ 2*k ∧
  u.old.a + u.old.b + u.old.c + 2*u.old.d + 2*u.old.f ≥ 2*k ∧
  u.old.a + u.old.b + u.old.c + 2*u.old.d + 2*u.old.e ≥ 2*k ∧
  u.old.a + u.old.b + 2*u.old.c + u.old.d + 2*u.old.e + 2*u.old.f + u.z ≥ 3*k ∧
  2*u.old.a + 2*u.old.c + u.old.d + u.old.e + u.old.f ≥ 2*k ∧
  2*u.old.a + 2*u.old.b + u.old.c + 2*u.old.d + u.old.e + u.old.f + u.z ≥ 3*k

def baseHole : Exp7 := hole 0 0

theorem closure_remove (k : Nat) (u : Exp7) (h : closureBounds (k+1) u) :
    (∃ g ∈ BL, le7 g u ∧ closureBounds k (sub7 u g)) ∨ (k=2 ∧ u=baseHole) := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15⟩ := h
  have hs := stepBridgeClosure u.old.a u.old.b u.old.c u.old.d u.old.e u.old.f u.z k h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15
  rcases hs with h | h | h | h | h | h | h | h | h | h
  · left
    refine ⟨⟨⟨1,0,1,0,0,0⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨0,1,1,0,0,0⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨0,0,1,1,0,0⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨0,0,0,1,1,0⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨0,0,0,1,0,1⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨1,1,0,1,0,0⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨0,0,1,0,1,1⟩,0⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨1,1,0,0,0,0⟩,1⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · left
    refine ⟨⟨⟨0,0,0,0,1,1⟩,1⟩,by simp [BL],?_,?_⟩
    · simp [le7,le]; repeat' constructor <;> omega
    · simp [closureBounds,sub7,sub]; repeat' constructor <;> omega
  · right
    refine ⟨h.1,?_⟩
    cases u with
    | mk u z =>
      cases u
      simp [baseHole,hole] at h ⊢
      repeat' constructor <;> omega

theorem generator_counts (g : Exp7) (hg : g ∈ BL) :
    ∃ r : BCounts, countSum r=1 ∧ countExp r=g := by
  simp only [BL,List.mem_cons,List.mem_nil_iff,or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨⟨1,0,0,0,0,0,0,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,1,0,0,0,0,0,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,1,0,0,0,0,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,0,1,0,0,0,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,0,0,1,0,0,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,0,0,0,1,0,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,0,0,0,0,1,0,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,0,0,0,0,0,1,0⟩,rfl,rfl⟩
  · exact ⟨⟨0,0,0,0,0,0,0,0,1⟩,rfl,rfl⟩

-- Degree-one generator semigroup plus a single degree-three generator.
-- Two copies of the extra generator are already an ordinary degree-six product.
def normCount (k : Nat) (u : Exp7) : Prop :=
    ∃ q : BCounts, (countSum q = k ∧ le7 (countExp q) u) ∨
      (countSum q + 3 = k ∧ le7 (add7 baseHole (countExp q)) u)

theorem bounds_normCount (k : Nat) (u : Exp7) (h : closureBounds k u) : normCount k u := by
  induction k generalizing u with
  | zero =>
    exact ⟨countZero,Or.inl ⟨rfl,by simp [countZero,countExp,le7,le]⟩⟩
  | succ k ih =>
    rcases closure_remove k u h with ⟨g,hg,hgu,hb⟩ | ⟨hk,hu⟩
    · obtain ⟨r,hr,hre⟩ := generator_counts g hg
      obtain ⟨q,hq⟩ := ih _ hb
      refine ⟨countAdd r q,?_⟩
      rcases hq with ⟨hqn,hqu⟩ | ⟨hqn,hqu⟩
      · left
        refine ⟨by rw [countAdd_sum,hr,hqn]; omega,?_⟩
        rw [countAdd_exp,hre]
        exact (le7_add_iff _ _ _).mpr ⟨hgu,hqu⟩
      · right
        refine ⟨by rw [countAdd_sum,hr]; omega,?_⟩
        rw [countAdd_exp,hre]
        have hh := (le7_add_iff g (add7 baseHole (countExp q)) u).mpr ⟨hgu,hqu⟩
        -- Additions commute and associate, so the extra generator can be moved to front.
        rw [←add7_assoc,add7_comm baseHole g,add7_assoc]
        exact hh
    · refine ⟨countZero,Or.inr ⟨?_,?_⟩⟩
      · simp [countSum,countZero,hk]
      · subst u
        simp [baseHole,hole,countZero,countExp,add7,add,le7,le]

def doubleBaseCounts : BCounts := ⟨1,1,0,1,1,0,0,1,1⟩

theorem normCount_square (k : Nat) (u : Exp7) (h : normCount k u) :
    Power7 BL (2*k) (scale7 2 u) := by
  apply (powerBL_counts _ _).mpr
  obtain ⟨q,hq⟩ := h
  rcases hq with ⟨hqn,hqu⟩ | ⟨hqn,hqu⟩
  · refine ⟨countAdd q q,?_,?_⟩
    · rw [countAdd_sum,hqn]; omega
    · simp [countAdd,countExp,scale7,scale,le7,le] at hqu ⊢
      repeat' constructor <;> omega
  · refine ⟨countAdd doubleBaseCounts (countAdd q q),?_,?_⟩
    · rw [countAdd_sum,countAdd_sum]; simp [doubleBaseCounts,countSum]; simp [countSum] at hqn; omega
    · simp [countAdd,countExp,scale7,scale,le7,le,baseHole,hole,add7,add,doubleBaseCounts] at hqu ⊢
      repeat' constructor <;> omega

theorem powerBL_bounds (k : Nat) (u : Exp7) (h : Power7 BL k u) : closureBounds k u := by
  obtain ⟨q,hqn,hqu⟩ := (powerBL_counts _ _).mp h
  simp [countSum,countExp,le7,le] at hqn hqu
  simp [closureBounds]
  repeat' constructor <;> omega

def inClosure (k : Nat) (u : Exp7) : Prop := ∃ t : Nat, t>0 ∧ Power7 BL (t*k) (scale7 t u)

theorem closure_iff_bounds (k : Nat) (u : Exp7) : inClosure k u ↔ closureBounds k u := by
  constructor
  · rintro ⟨t,ht,h⟩
    have hb := powerBL_bounds _ _ h
    simp only [closureBounds,scale7,scale] at hb ⊢
    obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15⟩ := hb
    repeat' constructor
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h0
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h1
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h3
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h4
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h5
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h6
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h7
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h8
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h9
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h10
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h11
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h12
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h13
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h14
    · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
      simpa [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h15
  · intro h
    exact ⟨2,by decide,normCount_square k u (bounds_normCount k u h)⟩

theorem closure_iff_normCount (k : Nat) (u : Exp7) : inClosure k u ↔ normCount k u := by
  constructor
  · intro h
    exact bounds_normCount k u ((closure_iff_bounds k u).mp h)
  · intro h
    exact ⟨2,by decide,normCount_square k u h⟩

-- Monotonicity and multiplication of powers, on literal exponent vectors.
theorem powerBL_mono (k : Nat) (u v : Exp7) (hu : Power7 BL k u) (h : le7 u v) : Power7 BL k v := by
  obtain ⟨q,hqn,hqu⟩ := (powerBL_counts _ _).mp hu
  apply (powerBL_counts _ _).mpr
  refine ⟨q,hqn,?_⟩
  simp [le7,le] at h hqu ⊢
  repeat' constructor <;> omega

theorem powerBL_mul (s t : Nat) (u v : Exp7) (hu : Power7 BL s u) (hv : Power7 BL t v) :
    Power7 BL (s+t) (add7 u v) := by
  obtain ⟨q,hqn,hqu⟩ := (powerBL_counts _ _).mp hu
  obtain ⟨r,hrn,hrv⟩ := (powerBL_counts _ _).mp hv
  apply (powerBL_counts _ _).mpr
  refine ⟨countAdd q r,by rw [countAdd_sum,hqn,hrn],?_⟩
  rw [countAdd_exp]
  simp [le7,le,add7,add] at hqu hrv ⊢
  repeat' constructor <;> omega

theorem exact_count_power (q : BCounts) : Power7 BL (countSum q) (countExp q) := by
  apply (powerBL_counts _ _).mpr
  exact ⟨q,rfl,by simp [le7,le]⟩

theorem base_times_variable (i : Fin 7) : Power7 BL 3 (add7 baseHole (basis7 i)) := by
  have hi : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 ∨ i.val=6 := by omega
  rcases hi with h|h|h|h|h|h|h
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨1,0,0,1,0,0,0,1,0⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨0,1,0,1,0,0,0,1,0⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨1,1,0,1,0,0,0,0,0⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨1,0,0,1,1,0,0,0,0⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨1,0,0,1,0,0,0,0,1⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨1,0,0,0,1,0,0,0,1⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩
  · apply (powerBL_counts _ _).mpr
    exact ⟨⟨0,0,1,0,0,0,0,1,1⟩,rfl,by simp [countExp,baseHole,hole,basis7,h,add7,add,le7,le]⟩

theorem strict_slack_enters (k : Nat) (u : Exp7) (q : BCounts) (hk : countSum q+3=k)
    (h : le7 (add7 baseHole (countExp q)) u) (hne : u ≠ add7 baseHole (countExp q)) : Power7 BL k u := by
  have hh : ∃ i : Fin 7, le7 (add7 (add7 baseHole (countExp q)) (basis7 i)) u := by
    simp [le7,le] at h
    have hs : u.old.a> (add7 baseHole (countExp q)).old.a ∨ u.old.b> (add7 baseHole (countExp q)).old.b ∨
      u.old.c> (add7 baseHole (countExp q)).old.c ∨ u.old.d> (add7 baseHole (countExp q)).old.d ∨
      u.old.e> (add7 baseHole (countExp q)).old.e ∨ u.old.f> (add7 baseHole (countExp q)).old.f ∨
      u.z> (add7 baseHole (countExp q)).z := by
      apply Classical.byContradiction
      intro hn
      apply hne
      cases u with
      | mk u z =>
        cases u
        simp [add7,add,baseHole,hole,countExp] at h hn ⊢
        repeat' constructor <;> omega
    rcases hs with hs|hs|hs|hs|hs|hs|hs
    · refine ⟨0,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨1,0,0,0,0,0⟩,0⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
    · refine ⟨1,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨0,1,0,0,0,0⟩,0⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
    · refine ⟨2,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨0,0,1,0,0,0⟩,0⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
    · refine ⟨3,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨0,0,0,1,0,0⟩,0⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
    · refine ⟨4,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨0,0,0,0,1,0⟩,0⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
    · refine ⟨5,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨0,0,0,0,0,1⟩,0⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
    · refine ⟨6,?_⟩
      change le7 (add7 (add7 baseHole (countExp q)) ⟨⟨0,0,0,0,0,0⟩,1⟩) u
      simp [le7,le,add7,add,baseHole,hole,countExp] at h hs ⊢
      repeat' constructor <;> omega
  obtain ⟨i,hi⟩ := hh
  have hp := powerBL_mul 3 (countSum q) _ _ (base_times_variable i) (exact_count_power q)
  rw [add7_assoc,add7_comm (basis7 i) (countExp q),←add7_assoc] at hp
  rw [Nat.add_comm 3, hk] at hp
  exact powerBL_mono k _ u hp hi

-- The three other generator factors absorb the base normalization hole.
theorem bad_factor_enters (q : BCounts) (k : Nat) (hk : countSum q+3=k)
    (hbad : q.cd>0 ∨ q.abd>0 ∨ q.cef>0) : Power7 BL k (add7 baseHole (countExp q)) := by
  apply (powerBL_counts _ _).mpr
  rcases hbad with hc | ha | he
  · refine ⟨⟨q.ac + 1,q.bc + 1,q.cd - 1,q.de + 1,q.df + 1,q.abd,q.cef,q.abz,q.efz⟩,?_,?_⟩
    · simp [countSum] at hk ⊢; omega
    · simp [countExp,baseHole,hole,add7,add,le7,le]; repeat' constructor <;> omega
  · refine ⟨⟨q.ac + 1,q.bc,q.cd,q.de + 1,q.df + 1,q.abd - 1,q.cef,q.abz + 1,q.efz⟩,?_,?_⟩
    · simp [countSum] at hk ⊢; omega
    · simp [countExp,baseHole,hole,add7,add,le7,le]; repeat' constructor <;> omega
  · refine ⟨⟨q.ac + 1,q.bc + 1,q.cd,q.de + 1,q.df,q.abd,q.cef - 1,q.abz,q.efz + 1⟩,?_,?_⟩
    · simp [countSum] at hk ⊢; omega
    · simp [countExp,baseHole,hole,add7,add,le7,le]; repeat' constructor <;> omega

def goodCounts (q : BCounts) : Prop := q.cd=0 ∧ q.abd=0 ∧ q.cef=0

theorem good_factor_missing (q : BCounts) (k : Nat) (hk : countSum q+3=k) (hgood : goodCounts q) :
    ¬ Power7 BL k (add7 baseHole (countExp q)) := by
  intro h
  obtain ⟨r,hr,hru⟩ := (powerBL_counts _ _).mp h
  simp [countSum,countExp,baseHole,hole,add7,add,le7,le,goodCounts] at hk hgood hr hru
  omega

theorem good_factor_unique (q r : BCounts) (hq : goodCounts q) (hr : goodCounts r)
    (h : add7 baseHole (countExp q)=add7 baseHole (countExp r)) : q=r := by
  cases q
  cases r
  simp [goodCounts,countExp,baseHole,hole,add7,add] at hq hr h ⊢
  repeat' constructor <;> omega

def normalizationHole (k : Nat) (u : Exp7) : Prop := inClosure k u ∧ ¬ Power7 BL k u

theorem exact_normalization_holes (k : Nat) (u : Exp7) : normalizationHole k u ↔
    ∃ q : BCounts, (countSum q+3=k ∧ goodCounts q ∧ u=add7 baseHole (countExp q)) ∧
      ∀ r : BCounts, (countSum r+3=k ∧ goodCounts r ∧ u=add7 baseHole (countExp r)) → r=q := by
  constructor
  · rintro ⟨hc,hn⟩
    obtain ⟨q,hq⟩ := (closure_iff_normCount _ _).mp hc
    rcases hq with ⟨hqn,hqu⟩ | ⟨hqn,hqu⟩
    · exact False.elim (hn ((powerBL_counts _ _).mpr ⟨q,hqn,hqu⟩))
    · have he : u=add7 baseHole (countExp q) := by
        apply Classical.byContradiction
        intro hne
        exact hn (strict_slack_enters k u q hqn hqu hne)
      have hg : goodCounts q := by
        apply Classical.byContradiction
        intro hbad
        have hh : q.cd>0 ∨ q.abd>0 ∨ q.cef>0 := by simp [goodCounts] at hbad; omega
        rw [he] at hn
        exact hn (bad_factor_enters q k hqn hh)
      refine ⟨q,⟨hqn,hg,he⟩,?_⟩
      intro r hr
      exact good_factor_unique r q hr.2.1 hg (hr.2.2.symm.trans he)
  · rintro ⟨q,⟨hqn,hg,he⟩,_⟩
    subst u
    constructor
    · apply (closure_iff_normCount _ _).mpr
      exact ⟨q,Or.inr ⟨hqn,by simp [le7,le]⟩⟩
    · exact good_factor_missing q k hqn hg

theorem hole_maximal_socle (k : Nat) (u : Exp7) (h : normalizationHole k u) : socle7 BL k u := by
  obtain ⟨q,⟨hqn,hg,he⟩,_⟩ := (exact_normalization_holes _ _).mp h
  refine ⟨h.2,?_⟩
  intro i
  have hp := powerBL_mul 3 (countSum q) _ _ (base_times_variable i) (exact_count_power q)
  rw [add7_assoc,add7_comm (basis7 i) (countExp q),←add7_assoc,Nat.add_comm 3,hqn] at hp
  rwa [he]

theorem first_two_closed (k : Nat) (hk : k<3) (u : Exp7) (h : inClosure k u) : Power7 BL k u := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨q,⟨hqn,_,_⟩,_⟩ := (exact_normalization_holes _ _).mp ⟨h,hn⟩
  omega

#print axioms stepBridgeClosure
#print axioms closure_remove
#print axioms bounds_normCount
#print axioms normCount_square
#print axioms closure_iff_bounds
#print axioms closure_iff_normCount
#print axioms strict_slack_enters
#print axioms bad_factor_enters
#print axioms good_factor_missing
#print axioms good_factor_unique
#print axioms exact_normalization_holes
#print axioms hole_maximal_socle
#print axioms first_two_closed
end BridgeNormal92

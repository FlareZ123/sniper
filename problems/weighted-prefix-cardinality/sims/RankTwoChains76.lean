import Std
namespace RankTwoChains76
variable {A : Type}
def flat (ws : List (List A)) : List A := ws.flatten
theorem twoEdge (L R X Y L' R' : List A) (t u : A) :
    flat [L ++ [t] ++ R, X, [u] ++ Y ++ L' ++ [t], R'] =
      flat [L, [t] ++ R ++ X ++ [u], Y, L' ++ [t] ++ R'] := by
  simp [flat, List.append_assoc]
theorem threeEdge (L R X Y L' R' K : List A) (t u : A) :
    flat [L ++ [t] ++ R, X, [u] ++ K ++ [t], Y, L' ++ [u] ++ R'] =
      flat [L, [t] ++ R ++ X ++ [u], K, [t] ++ Y ++ L' ++ [u], R'] := by
  simp [flat, List.append_assoc]
theorem globalOrientation (ar br al bl : Prop)
    (h1 : ¬ (ar ∧ al)) (h2 : ¬ (br ∧ bl))
    (h3 : ¬ (ar ∧ bl)) (h4 : ¬ (br ∧ al)) :
    (¬ ar ∧ ¬ br) ∨ (¬ al ∧ ¬ bl) := by
  classical
  by_cases ha : ar
  · exact Or.inr ⟨fun h => h1 ⟨ha,h⟩, fun h => h3 ⟨ha,h⟩⟩
  · by_cases hb : br
    · exact Or.inr ⟨fun h => h4 ⟨hb,h⟩, fun h => h2 ⟨hb,h⟩⟩
    · exact Or.inl ⟨ha,hb⟩
theorem oneOrderStock (G A B K : Nat)
    (ha : A ≤ G) (hb : B ≤ G) (hprod : A*B + K ≤ G*G) :
    G*(A+B)+K ≤ 2*G*G := by
  have h : (G-A)*(G-B) + G*(A+B) = G*G + A*B := by
    have hga : G-A+A=G := Nat.sub_add_cancel ha
    have hgb : G-B+B=G := Nat.sub_add_cancel hb
    calc
      (G-A)*(G-B)+G*(A+B)
        = (G-A)*(G-B)+G*A+G*B := by rw [Nat.mul_add, Nat.add_assoc]
      _ = (G-A)*(G-B)+(G-B+B)*A+G*B := by rw [hgb]
      _ = (G-A)*(G-B)+(G-B)*A+B*A+G*B := by rw [Nat.add_mul, ← Nat.add_assoc ((G-A)*(G-B)) ((G-B)*A) (B*A)]
      _ = ((G-A)+A)*(G-B)+B*A+G*B := by rw [Nat.add_mul, Nat.mul_comm A (G-B)]
      _ = G*(G-B)+B*A+G*B := by rw [hga]
      _ = G*(G-B)+G*B+A*B := by rw [Nat.mul_comm B A, Nat.add_right_comm]
      _ = G*G+A*B := by rw [← Nat.mul_add, hgb]
  rw [Nat.mul_assoc]
  omega
#print axioms twoEdge
#print axioms threeEdge
#print axioms globalOrientation
#print axioms oneOrderStock
end RankTwoChains76

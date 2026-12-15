import HybridPrecedence83

namespace HybridPrecedence83
variable {I V : Type}

/-- The union of two predecessor-closed switch sets is closed. -/
theorem closed_union {e : I → I → Prop} {s t : I → Bool}
    (hs : Closed e s) (ht : Closed e t) : Closed e (fun i => s i || t i) := by
  intro j i he hi
  cases hsi : s i <;> cases hti : t i
  · simp [hsi, hti] at hi
  · simp [ht j i he hti]
  · simp [hs j i he hsi]
  · simp [hs j i he hsi]

/-- The intersection of two predecessor-closed switch sets is closed. -/
theorem closed_inter {e : I → I → Prop} {s t : I → Bool}
    (hs : Closed e s) (ht : Closed e t) : Closed e (fun i => s i && t i) := by
  intro j i he hi
  cases hsi : s i <;> cases hti : t i
  · simp [hsi, hti] at hi
  · simp [hsi, hti] at hi
  · simp [hsi, hti] at hi
  · simp [hs j i he hsi, ht j i he hti]

theorem valid_union (good : I → I → V → V → Prop) (a b : I → V)
    (ha : Valid good a) (hb : Valid good b) {s t : I → Bool}
    (hs : Valid good (hybrid a b s)) (ht : Valid good (hybrid a b t)) :
    Valid good (hybrid a b (fun i => s i || t i)) :=
  (valid_iff_closed good a b ha hb _).mpr
    (closed_union ((valid_iff_closed good a b ha hb s).mp hs)
      ((valid_iff_closed good a b ha hb t).mp ht))

theorem valid_inter (good : I → I → V → V → Prop) (a b : I → V)
    (ha : Valid good a) (hb : Valid good b) {s t : I → Bool}
    (hs : Valid good (hybrid a b s)) (ht : Valid good (hybrid a b t)) :
    Valid good (hybrid a b (fun i => s i && t i)) :=
  (valid_iff_closed good a b ha hb _).mpr
    (closed_inter ((valid_iff_closed good a b ha hb s).mp hs)
      ((valid_iff_closed good a b ha hb t).mp ht))

#print axioms closed_union
#print axioms closed_inter
#print axioms valid_union
#print axioms valid_inter
end HybridPrecedence83

import Std

namespace OddTensorAgent2

/-- The longer prefix extends the shorter prefix, including equality. -/
theorem longerPrefix {α : Type} {a b c d : List α}
    (h : a ++ b = c ++ d) (hl : a.length ≤ c.length) :
    ∃ t, c = a ++ t ∧ b = t ++ d := by
  rcases List.append_eq_append_iff.mp h with h₁ | h₂
  · exact h₁
  · rcases h₂ with ⟨t, ht, hd⟩
    have ht0 : t.length = 0 := by
      have hh := congrArg List.length ht
      simp only [List.length_append] at hh
      omega
    have he : t = [] := List.length_eq_zero_iff.mp ht0
    subst t
    simp at ht hd
    exact ⟨[], by simpa using ht.symm, by simpa using hd.symm⟩

/-- Every context of greater prefix length contributing to a fixed prefix/suffix
    projection factors through the corresponding shorter middle word. -/
theorem projectedShift {α : Type} {u₀ v₀ u v w z : List α} {k d : Nat}
    (he : u ++ w ++ v = u₀ ++ z ++ v₀)
    (hu : u.length = u₀.length + d)
    (hw : w.length = k) (hz : z.length = k) (hd : d ≤ k) :
    ∃ s t w₁, u = u₀ ++ s ∧ w = w₁ ++ t ∧
      v₀ = t ++ v ∧ z = s ++ w₁ ∧ s.length = d ∧
      t.length = d ∧ w₁.length = k-d := by
  have he₁ : u₀ ++ (z ++ v₀) = u ++ (w ++ v) := by
    simpa only [List.append_assoc] using he.symm
  obtain ⟨s, hs, htail⟩ := longerPrefix he₁ (by omega)
  have hslen : s.length = d := by
    have hh := congrArg List.length hs
    simp only [List.length_append] at hh
    omega
  obtain ⟨w₁, hz₁, htail₁⟩ := longerPrefix htail.symm (by omega)
  have hw₁ : w₁.length = k-d := by
    have hh := congrArg List.length hz₁
    simp only [List.length_append] at hh
    omega
  obtain ⟨t, hw₂, hv⟩ := longerPrefix htail₁.symm (by omega)
  have ht : t.length = d := by
    have hh := congrArg List.length hw₂
    simp only [List.length_append] at hh
    omega
  exact ⟨s,t,w₁,hs,hw₂,hv,hz₁,hslen,ht,hw₁⟩

/-- Distinct contexts stay distinct on insertion of the same word. -/
theorem insertionInjective {α : Type} {u u' v v' x : List α}
    (h : (u ++ x, v) = (u' ++ x, v')) : u = u' ∧ v = v' := by
  have h₁ : u ++ x = u' ++ x := congrArg Prod.fst h
  have h₂ : v = v' := congrArg Prod.snd h
  have hl := congrArg List.length h₁
  simp only [List.length_append] at hl
  exact ⟨(List.append_inj h₁ (by omega)).1,h₂⟩

/-- Integral row elimination of the explicit n=3 six-column minor.
    The operations are only additive cancellation, so valid over every field. -/
theorem cutoffThreeMinor (l₁ l₂ l₃ r₁ r₂ r₃ : Int)
    (h11 : r₂ = 0) (h22 : r₃ = 0) (h33 : r₁ = 0)
    (h12 : l₁ + r₃ = 0) (h23 : l₁ + l₂ = 0) (h31 : l₃ = 0) :
    l₁ = 0 ∧ l₂ = 0 ∧ l₃ = 0 ∧ r₁ = 0 ∧ r₂ = 0 ∧ r₃ = 0 := by omega

/-- The odd-cutoff margin follows from 4 S ≤ 5 N and 2 F ≤ N,
    where N=n^m, S=sum_{j=1}^m n^j and F=(m+1)!. -/
theorem oddMargin (m N S F : Nat) (hm : 2 ≤ m) (hN : 25 ≤ N)
    (hS : 4*S ≤ 5*N) (hF : 2*F ≤ N) :
    (m+1)*N + 7 + S + F ≤ (2*m+1)*N := by
  have h : 2*N ≤ m*N := Nat.mul_le_mul_right N hm
  have hh : (2*m+1)*N = (m+1)*N + m*N := by
    simp [Nat.add_mul, Nat.mul_assoc]
    omega
  omega

/-- Even case, using 3 S ≤ 4 N, F≤N and 2 R=N. -/
theorem evenMargin (n N S F R : Nat) (hn : 4 ≤ n) (hN : 16 ≤ N)
    (hS : 3*S ≤ 4*N) (hF : F ≤ N) (hR : 2*R = N) :
    R + 18 + S + F ≤ n*N := by
  have h : 4*N ≤ n*N := Nat.mul_le_mul_right N hn
  omega

#print axioms longerPrefix
#print axioms projectedShift
#print axioms insertionInjective
#print axioms cutoffThreeMinor
#print axioms oddMargin
#print axioms evenMargin

end OddTensorAgent2

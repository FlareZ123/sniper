import Std

namespace Eight422Delta352

-- A finite interval of a third-difference sequence, with its first two
-- values zero modulo p. This uses divisibility, not a prime-field axiom.
theorem quadratic (p : Int) (f : Nat → Int) (M : Nat)
    (h0 : p ∣ f 0) (h1 : p ∣ f 1)
    (h : ∀ j : Nat, j+3 ≤ M →
      p ∣ f (j+3) - 3*f (j+2) + 3*f (j+1) - f j) :
    ∀ i : Nat, i ≤ M → p ∣ 2*f i - (i:Int)*((i:Int)-1)*f 2 := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    by_cases hz : i = 0
    · subst i
      obtain ⟨w, hw⟩ := h0
      refine ⟨2*w, ?_⟩
      simp only [Int.ofNat_zero]
      grind
    by_cases ho : i = 1
    · subst i
      obtain ⟨w, hw⟩ := h1
      refine ⟨2*w, ?_⟩
      grind
    by_cases ht : i = 2
    · subst i
      refine ⟨0, ?_⟩
      grind
    have hi3 : 3 ≤ i := by omega
    let j := i-3
    have he : i = j+3 := by omega
    rw [he]
    obtain ⟨a, ha⟩ := ih j (by omega) (by omega)
    obtain ⟨b, hb⟩ := ih (j+1) (by omega) (by omega)
    obtain ⟨c, hc⟩ := ih (j+2) (by omega) (by omega)
    obtain ⟨d, hd⟩ := h j (by omega)
    refine ⟨2*d+3*c-3*b+a, ?_⟩
    push_cast
    grind

-- Reflection makes the last two values zero as well. The resulting
-- moving coefficient is 2(M-1), with M=L-4 in the manuscript.
theorem endpoint (p : Int) (f : Nat → Int) (M : Nat) (hM : 3 ≤ M)
    (h0 : p ∣ f 0) (h1 : p ∣ f 1)
    (h : ∀ j : Nat, j+3 ≤ M →
      p ∣ f (j+3) - 3*f (j+2) + 3*f (j+1) - f j)
    (hEnd : p ∣ f M) (hPrev : p ∣ f (M-1)) :
    p ∣ 2*((M:Int)-1)*f 2 := by
  obtain ⟨a, ha⟩ := quadratic p f M h0 h1 h M (by omega)
  obtain ⟨b, hb⟩ := quadratic p f M h0 h1 h (M-1) (by omega)
  obtain ⟨c, hc⟩ := hEnd
  obtain ⟨d, hd⟩ := hPrev
  have hcast : ((M-1 : Nat):Int) = (M:Int)-1 := by omega
  rw [hcast] at hb
  refine ⟨2*c-a-2*d+b, ?_⟩
  grind

theorem bezout_cancel (p a c u v : Int)
    (h : u*p+v*a = 1) (hd : p ∣ a*c) : p ∣ c := by
  obtain ⟨w, hw⟩ := hd
  refine ⟨u*c+v*w, ?_⟩
  grind

#print axioms quadratic
#print axioms endpoint
#print axioms bezout_cancel
end Eight422Delta352

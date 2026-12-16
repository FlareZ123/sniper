import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace Holes66
abbrev F := Fin 7

def p1 (a b t : F) : F := a + b*t
def p2 (a b c t : F) : F := a + b*t + c*t*t
def p3 (a b c d t : F) : F := a + b*t + c*t*t + d*t*t*t

theorem root1 : ∀ a b : F, a ≠ 0 → ((List.finRange 7).filter fun t => p1 a b t == 0).length ≤ 1 := by decide
theorem root2 : ∀ a b c : F, a ≠ 0 → ((List.finRange 7).filter fun t => p2 a b c t == 0).length ≤ 2 := by decide
theorem root3 : ∀ a b c d : F, a ≠ 0 → ((List.finRange 7).filter fun t => p3 a b c d t == 0).length ≤ 3 := by decide

def mom (k : Nat) (xs : List F) : F := (xs.map fun x => x^k).sum
def nonzero (xs : List F) := xs.filter (fun x => x != 0)
def E1 (xs : List F) : F := mom 1 xs
def E2 (xs : List F) : F := (mom 1 xs)^2 - mom 2 xs
def E3 (xs : List F) : F := (mom 1 xs)^3 - 3 * mom 1 xs * mom 2 xs + 2 * mom 3 xs

theorem mom_nonzero (k : Nat) (hk : k=1 ∨ k=2 ∨ k=3) (xs : List F) : mom k (nonzero xs) = mom k xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x = 0
    · subst x
      have hz : (0 : F)^k = 0 := by
        rcases hk with rfl | rfl | rfl <;> decide
      simp [nonzero, mom, hz] at ih ⊢
      exact ih
    · simp [nonzero, mom, h] at ih ⊢
      rw [ih]

 theorem e1_nz (xs : List F) : E1 (nonzero xs) = E1 xs := by
   unfold E1; exact mom_nonzero 1 (by decide) xs
 theorem e2_nz (xs : List F) : E2 (nonzero xs) = E2 xs := by
   unfold E2; rw [mom_nonzero 1 (by decide), mom_nonzero 2 (by decide)]
 theorem e3_nz (xs : List F) : E3 (nonzero xs) = E3 xs := by
   unfold E3; rw [mom_nonzero 1 (by decide), mom_nonzero 2 (by decide), mom_nonzero 3 (by decide)]

 theorem e1_empty : E1 [] = 0 := by decide
 theorem e2_single : ∀ a : F, E2 [a] = 0 := by decide
 theorem e3_double : ∀ a b : F, E3 [a,b] = 0 := by decide
 theorem e1_single_nonzero : ∀ a : F, a ≠ 0 → E1 [a] ≠ 0 := by decide
 theorem e2_double_nonzero : ∀ a b : F, a ≠ 0 → b ≠ 0 → E2 [a,b] ≠ 0 := by decide
 theorem e3_triple_nonzero : ∀ a b c : F, a ≠ 0 → b ≠ 0 → c ≠ 0 → E3 [a,b,c] ≠ 0 := by decide

 theorem E1_small (xs : List F) (h : xs.length = 0) : E1 xs = 0 := by
   have h' := List.length_eq_zero_iff.mp h
   rw [h']; exact e1_empty
 theorem E2_small (xs : List F) (h : xs.length = 1) : E2 xs = 0 := by
   obtain ⟨a,rfl⟩ := List.length_eq_one_iff.mp h
   exact e2_single a
 theorem length_two (xs : List F) (h : xs.length = 2) : ∃ a b, xs = [a,b] := by
   cases xs with
   | nil => simp at h
   | cons a xs =>
     have h' : xs.length = 1 := by simp at h; omega
     obtain ⟨b,rfl⟩ := List.length_eq_one_iff.mp h'
     exact ⟨a,b,rfl⟩
 theorem length_three (xs : List F) (h : xs.length = 3) : ∃ a b c, xs = [a,b,c] := by
   cases xs with
   | nil => simp at h
   | cons a xs =>
     have h' : xs.length = 2 := by simp at h; omega
     obtain ⟨b,c,rfl⟩ := length_two xs h'
     exact ⟨a,b,c,rfl⟩
 theorem E3_small (xs : List F) (h : xs.length = 2) : E3 xs = 0 := by
   obtain ⟨a,b,rfl⟩ := length_two xs h
   exact e3_double a b

 theorem mem_nz (xs : List F) (a : F) (ha : a ∈ nonzero xs) : a ≠ 0 := by
   simpa [nonzero] using (List.mem_filter.mp ha).2
 theorem E1_center (xs : List F) (h : (nonzero xs).length = 1) : E1 xs ≠ 0 := by
   obtain ⟨a,ha⟩ := List.length_eq_one_iff.mp h
   have hna : a ≠ 0 := mem_nz xs a (by rw [ha]; simp)
   rw [← e1_nz xs,ha]
   exact e1_single_nonzero a hna
 theorem E2_center (xs : List F) (h : (nonzero xs).length = 2) : E2 xs ≠ 0 := by
   obtain ⟨a,b,ha⟩ := length_two (nonzero xs) h
   have hna : a ≠ 0 := mem_nz xs a (by rw [ha]; simp)
   have hnb : b ≠ 0 := mem_nz xs b (by rw [ha]; simp)
   rw [← e2_nz xs,ha]
   exact e2_double_nonzero a b hna hnb
 theorem E3_center (xs : List F) (h : (nonzero xs).length = 3) : E3 xs ≠ 0 := by
   obtain ⟨a,b,c,ha⟩ := length_three (nonzero xs) h
   have hna : a ≠ 0 := mem_nz xs a (by rw [ha]; simp)
   have hnb : b ≠ 0 := mem_nz xs b (by rw [ha]; simp)
   have hnc : c ≠ 0 := mem_nz xs c (by rw [ha]; simp)
   rw [← e3_nz xs,ha]
   exact e3_triple_nonzero a b c hna hnb hnc

 theorem p2_form (a b c d e t : F) :
   (p1 a b t)^2 - p2 c d e t = p2 (a*a-c) (2*a*b-d) (b*b-e) t := by
   unfold p1 p2; grind
 theorem p3_form (a b c d e f g h i t : F) :
   (p1 a b t)^3 - 3*(p1 a b t)*(p2 c d e t) + 2*p3 f g h i t =
   p3 (a^3-3*a*c+2*f) (3*a*a*b-3*(a*d+b*c)+2*g)
      (3*a*b*b-3*(a*e+b*d)+2*h) (b^3-3*b*e+2*i) t := by
   unfold p1 p2 p3; grind

 def light (rows : F → List F) (r : Nat) : Nat :=
   ((List.finRange 7).filter fun t => (rows t).length == r).length
 theorem light_roots (rows : F → List F) (r : Nat) (E : List F → F) (P : F → F)
   (hE : ∀ t, E (rows t) = P t) (hsmall : ∀ xs, xs.length = r → E xs = 0) :
   light rows r ≤ ((List.finRange 7).filter fun t => P t == 0).length := by
   simp only [light, ← List.countP_eq_length_filter]
   apply List.countP_mono_left
   intro t _ ht
   have h : (rows t).length = r := by simpa using ht
   simp [← hE t, hsmall _ h]

-- A projected small-hole witness supplies rows of integer multisets.
-- The analytic parallel-line congruence lemma supplies the polynomial moment forms.
-- The exact kernel theorem below excludes all three possible central row masses.
 theorem moment_obstruction (rows : F → List F) (r : Nat) (hr : r ≤ 2)
   (hc : (nonzero (rows 0)).length = r+1)
   (hl : r+2 ≤ light rows r)
   (a b c d e f g h i : F)
   (h1 : ∀ t, mom 1 (rows t) = p1 a b t)
   (h2 : ∀ t, mom 2 (rows t) = p2 c d e t)
   (h3 : ∀ t, mom 3 (rows t) = p3 f g h i t) : False := by
   have casesr : r=0 ∨ r=1 ∨ r=2 := by omega
   rcases casesr with rfl | rfl | rfl
   · have hn := E1_center (rows 0) hc
     have he : ∀ t, E1 (rows t) = p1 a b t := h1
     have hna : a ≠ 0 := by
       intro hh; apply hn; rw [he]; unfold p1; grind
     have hle := light_roots rows 0 E1 (p1 a b) he E1_small
     have hbound := root1 a b hna
     omega
   · have hn := E2_center (rows 0) hc
     have he : ∀ t, E2 (rows t) = p2 (a*a-c) (2*a*b-d) (b*b-e) t := by
       intro t; unfold E2; rw [h1,h2,p2_form]
     have hna : a*a-c ≠ 0 := by
       intro hh; apply hn; rw [he]; unfold p2; grind
     have hle := light_roots rows 1 E2 _ he E2_small
     have hbound := root2 (a*a-c) (2*a*b-d) (b*b-e) hna
     omega
   · have hn := E3_center (rows 0) hc
     have he : ∀ t, E3 (rows t) = p3 (a^3-3*a*c+2*f) (3*a*a*b-3*(a*d+b*c)+2*g)
         (3*a*b*b-3*(a*e+b*d)+2*h) (b^3-3*b*e+2*i) t := by
       intro t; unfold E3; rw [h1,h2,h3,p3_form]
     have hna : a^3-3*a*c+2*f ≠ 0 := by
       intro hh; apply hn; rw [he]; unfold p3; grind
     have hle := light_roots rows 2 E3 _ he E3_small
     have hbound := root3 (a^3-3*a*c+2*f) (3*a*a*b-3*(a*d+b*c)+2*g) (3*a*b*b-3*(a*e+b*d)+2*h) (b^3-3*b*e+2*i) hna
     omega

-- Radial count and light-row budget, with exact prime-field value 7.
 theorem radial_bound (M total : Nat) (hM : M ≤ 35) (ht : total = M + 7*6) : total < 8*10 := by omega
 theorem row_budget (r heavy : Nat) (_hr : r ≤ 2) (hm : 7*r+7*heavy ≤ 35) : heavy+r ≤ 5 := by omega
 theorem final_profiles (ell t s : Nat) (he : 7 ≤ ell) (hs : 4 ≤ s) (ht : 1 ≤ t)
    (hb : ell+t+s ≤ 12) : ell=7 ∧ t=1 ∧ s=4 := by omega
 theorem singleton_free (ell t : Nat) (he : 7 ≤ ell) (hb : ell+t ≤ 12) : t ≤ 5 := by omega

#print axioms root1
#print axioms root2
#print axioms root3
#print axioms mom_nonzero
#print axioms E1_center
#print axioms E2_center
#print axioms E3_center
#print axioms p2_form
#print axioms p3_form
#print axioms moment_obstruction
#print axioms radial_bound
#print axioms row_budget
#print axioms final_profiles
#print axioms singleton_free
end Holes66

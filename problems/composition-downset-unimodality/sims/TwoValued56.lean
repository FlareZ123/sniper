import Std

/- Scalar algebra and deterministic product estimates for the unbounded-run
   two-valued composition proof. This does not formalize probability or
   complex analysis. -/
namespace TwoValued56

def geom (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => geom a n + a^n

theorem geom_identity (a : Int) (s : Nat) :
    (a-1) * geom a s = a^s-1 := by
  induction s with
  | zero => simp [geom]
  | succ s ih =>
    simp only [geom, Int.mul_add, ih, Int.pow_succ]
    grind

def defect (a c : Int) (s : Nat) : Int := a^s+c*geom a s

theorem defect_identity (a c : Int) (s : Nat) :
    (a+c-1)*geom a s = defect a c s - 1 := by
  have h := geom_identity a s
  unfold defect
  grind

def defProd (a c : Int) : List Nat → Int
  | [] => 1
  | s::ss => defect a c s * defProd a c ss

def prefixRank (a c : Int) : List Nat → Int
  | [] => 0
  | s::ss => geom a s + defect a c s * prefixRank a c ss

theorem prefix_identity (a c : Int) (ss : List Nat) :
    (a+c-1)*prefixRank a c ss = defProd a c ss - 1 := by
  induction ss with
  | nil => simp [prefixRank, defProd]
  | cons s ss ih =>
    have h := defect_identity a c s
    simp only [prefixRank, defProd, Int.mul_add]
    calc
      (a+c-1)*geom a s+(a+c-1)*(defect a c s*prefixRank a c ss)
        = (defect a c s-1)+defect a c s*((a+c-1)*prefixRank a c ss) := by
          rw [h]; grind
      _ = defect a c s * defProd a c ss - 1 := by rw [ih]; grind

/-- The factor-product bound used to combine characteristic-function bounds. -/
theorem prod_ge_sum (xs : List Nat) :
    1+xs.sum ≤ (xs.map (fun x => 1+x)).prod := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.sum_cons, List.map_cons, List.prod_cons]
    have h := Nat.mul_le_mul_left (1+a) ih
    rw [Nat.mul_add, Nat.mul_one] at h
    have h2 : xs.sum ≤ (1+a)*xs.sum := by
      calc
        xs.sum = 1*xs.sum := by simp
        _ ≤ (1+a)*xs.sum := Nat.mul_le_mul_right _ (by omega)
    omega

/-- A prefix can cross the gap while leaving a gap in its complement.
    Integer scaling suffices for the real-valued grouping argument. -/
theorem group_prefix (xs : List Nat) (g T : Nat)
    (ht : xs.sum = T) (hg : 0 < g) (htg : 2*g ≤ T)
    (hb : ∀ x ∈ xs, x+2*g ≤ T) :
    ∃ ys zs : List Nat, xs = ys++zs ∧ g ≤ ys.sum ∧ g ≤ zs.sum := by
  -- A minimal prefix whose sum reaches g; prove its overshoot bound.
  have cut : ∀ (ls : List Nat) (q : Nat), q < g →
      g ≤ q+ls.sum → (∀ x ∈ ls, x+2*g ≤ T) →
      ∃ ys zs : List Nat, ls = ys++zs ∧ g ≤ q+ys.sum ∧ q+ys.sum+g ≤ T := by
    intro ls
    induction ls with
    | nil =>
      intro q hq hsum _
      simp at hsum
      omega
    | cons a ls ih =>
      intro q hq hsum hall
      have ha := hall a (by simp)
      by_cases h : g ≤ q+a
      · refine ⟨[a],ls,by simp,?_,?_⟩ <;> simp <;> omega
      · have hb' : ∀ x ∈ ls, x+2*g ≤ T := by
          intro x hx
          exact hall x (by simp [hx])
        have hs : g ≤ (q+a)+ls.sum := by simpa [List.sum_cons, Nat.add_assoc] using hsum
        obtain ⟨ys,zs,he,hlo,hhi⟩ := ih (q+a) (by omega) hs hb'
        refine ⟨a::ys,zs,?_,?_,?_⟩
        · simp [he]
        · simp only [List.sum_cons]; omega
        · simp only [List.sum_cons]; omega
  obtain ⟨ys,zs,he,hlo,hhi⟩ := cut xs 0 hg (by omega) hb
  have hh : ys.sum+zs.sum = T := by rw [he,List.sum_append] at ht; exact ht
  exact ⟨ys,zs,he,by omega,by omega⟩

#print axioms geom_identity
#print axioms defect_identity
#print axioms prefix_identity
#print axioms prod_ge_sum
#print axioms group_prefix
end TwoValued56

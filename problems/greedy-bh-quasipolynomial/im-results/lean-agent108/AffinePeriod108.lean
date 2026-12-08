import Std

set_option maxHeartbeats 0
set_option linter.unusedVariables false

namespace AffinePeriod108

abbrev Vec (k : Nat) := Fin k → Int

def add {k : Nat} (a b : Vec k) : Vec k := fun i => a i + b i
def scale {k : Nat} (n : Nat) (a : Vec k) : Vec k := fun i => (n : Int) * a i

def LexLE {k : Nat} (a b : Vec k) : Prop :=
  a=b ∨ ∃ i : Fin k, (∀ j : Fin k, j<i → a j=b j) ∧ a i<b i

theorem lex_refl {k} (a : Vec k) : LexLE a a := Or.inl rfl

theorem lex_trans {k} {a b c : Vec k} (hab : LexLE a b) (hbc : LexLE b c) : LexLE a c := by
  rcases hab with rfl | ⟨i,hi,hi'⟩
  · exact hbc
  rcases hbc with rfl | ⟨j,hj,hj'⟩
  · exact Or.inr ⟨i,hi,hi'⟩
  right
  by_cases hij : i<j
  · refine ⟨i,?_,?_⟩
    · intro l hl
      exact (hi l hl).trans (hj l (Fin.lt_trans hl hij))
    · rw [← hj i hij]
      exact hi'
  · by_cases hji : j<i
    · refine ⟨j,?_,?_⟩
      · intro l hl
        exact (hi l (Fin.lt_trans hl hji)).trans (hj l hl)
      · rw [hi j hji]
        exact hj'
    · have h : i=j := by apply Fin.ext; omega
      subst j
      exact ⟨i,fun l hl => (hi l hl).trans (hj l hl),by omega⟩

theorem lex_add_left {k} {a b : Vec k} (c : Vec k) (h : LexLE a b) : LexLE (add c a) (add c b) := by
  rcases h with rfl | ⟨i,hi,hi'⟩
  · exact lex_refl _
  · exact Or.inr ⟨i,fun j hj => by simp [add,hi j hj],by simp [add]; omega⟩

theorem lex_add_right {k} {a b : Vec k} (c : Vec k) (h : LexLE a b) : LexLE (add a c) (add b c) := by
  rcases h with rfl | ⟨i,hi,hi'⟩
  · exact lex_refl _
  · exact Or.inr ⟨i,fun j hj => by simp [add,hi j hj],by simp [add]; omega⟩

def vsum {k} : List (Vec k) → Vec k
  | [] => fun _ => 0
  | a::as => add a (vsum as)

theorem scale_succ {k} (r : Vec k) (n : Nat) : scale (n+1) r=add r (scale n r) := by
  funext i
  simp [scale,add,Int.add_mul,Int.add_comm]

theorem sum_ge_min {k} (r : Vec k) (as : List (Vec k)) (h : ∀ a ∈ as, LexLE r a) :
    LexLE (scale as.length r) (vsum as) := by
  induction as with
  | nil => exact Or.inl (by funext i; simp [vsum,scale])
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons,scale_succ,vsum]
    exact lex_trans (lex_add_right (scale as.length r) ha) (lex_add_left a ht)

theorem sum_replicate {k} (r : Vec k) (n : Nat) : vsum (List.replicate n r)=scale n r := by
  induction n with
  | zero => funext i; simp [vsum,scale]
  | succ n ih => simp [List.replicate_succ,vsum,ih,scale_succ]

-- A finite collection of integer recession vectors has common positive first
-- coordinate D. Fixing the first-coordinate increment fixes the total number
-- of vectors. A lex-minimal direction repeated q times is optimal.
theorem equal_period_fiber_min {k} (D q : Nat) (hD : 0<D) (b r : Vec k)
    (rays : List (Vec k)) (hr : r∈rays) (hmin : ∀ a∈rays, LexLE r a) :
    (∃ as : List (Vec k), D*as.length=D*q ∧ (∀ a∈as, a∈rays) ∧
      add b (vsum as)=add b (scale q r)) ∧
    (∀ as : List (Vec k), D*as.length=D*q → (∀ a∈as, a∈rays) →
      LexLE (add b (scale q r)) (add b (vsum as))) := by
  constructor
  · refine ⟨List.replicate q r,by simp,?_,by rw [sum_replicate]⟩
    intro a ha
    have he := List.eq_of_mem_replicate ha
    simpa [he] using hr
  · intro as he ha
    have hl : as.length=q := Nat.eq_of_mul_eq_mul_left hD he
    rw [← hl]
    exact lex_add_left b (sum_ge_min r as (fun a h => hmin a (ha a h)))

-- Integer RHS a*t+b divided by a fixed positive scalar q becomes affine on
-- residue classes of t modulo any multiple of q. This is the period factor
-- needed to reduce all subset-sum witness inequalities to primitive normals.
theorem floor_affine_residue (a b q L u v : Int) (hq : 0<q) (hL : q∣L) :
    (a*(L*u+v)+b)/q = a*(L/q)*u+(a*v+b)/q := by
  obtain ⟨c,hc⟩ := hL
  subst L
  have hn : a*(q*c*u+v)+b = (a*c*u)*q+(a*v+b) := by grind
  rw [hn,Int.mul_ediv_cancel_left _ (by omega : q≠0)]
  rw [Int.add_comm,Int.add_mul_ediv_right _ _ (by omega : q≠0)]
  omega

#print axioms lex_trans
#print axioms equal_period_fiber_min
#print axioms floor_affine_residue
end AffinePeriod108

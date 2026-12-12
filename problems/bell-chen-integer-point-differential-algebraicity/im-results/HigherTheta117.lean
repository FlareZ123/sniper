import Std

namespace HigherTheta117

def sq : List Nat → Nat
  | [] => 0
  | a::xs => a*a + sq xs

def fourth : List Nat → Nat
  | [] => 0
  | a::xs => a*a*a*a + fourth xs

def separated (B : Nat) : List Nat → Prop
  | [] => True
  | a::xs => 0 < a ∧ sq xs ≤ a ∧ B < a*a ∧ separated B xs

theorem sq_mem (xs : List Nat) (a : Nat) (h : a ∈ xs) : a*a ≤ sq xs := by
  induction xs with
  | nil => simp at h
  | cons b bs ih =>
    rcases List.mem_cons.mp h with rfl | h
    · simp [sq]
    · have := ih h
      simp [sq]
      omega

theorem bounded_fourth (xs : List Nat) (a : Nat) (h : ∀ b ∈ xs, b < a) :
    fourth xs + a * sq xs ≤ a*a*sq xs := by
  induction xs with
  | nil => simp [sq,fourth]
  | cons b bs ih =>
    have hb := h b (by simp)
    have hbs := ih (fun c hc => h c (by simp [hc]))
    have h1 : b*b + a ≤ a*a := by
      have hm := Nat.mul_le_mul_right b (show b+1 ≤ a by omega)
      have hn := Nat.mul_le_mul_left a (show b+1 ≤ a by omega)
      -- Combine b*b <= a*b and a*(b+1) <= a*a.
      have hbb : b*b ≤ a*b := Nat.mul_le_mul_right b (by omega)
      grind
    have h2 := Nat.mul_le_mul_right (b*b) h1
    simp [fourth,sq]
    grind

theorem forced_member (B a : Nat) (xs ys : List Nat)
    (ha : 0 < a) (hs : sq xs ≤ a) (hB : B < a*a)
    (h2 : sq ys = sq (a::xs)) (h4 : fourth (a::xs) ≤ fourth ys + B) :
    a ∈ ys := by
  classical
  by_cases hn : a ∈ ys
  · exact hn
  · exfalso
    have hlt : ∀ b ∈ ys, b < a := by
      intro b hb
      have hm := sq_mem ys b hb
      simp [sq] at h2
      have hne : b ≠ a := fun e => hn (e ▸ hb)
      by_cases hh : b < a
      · exact hh
      · exfalso
        have hba : a+1 ≤ b := by omega
        have hm1 := Nat.mul_le_mul_right (a+1) hba
        have hm2 := Nat.mul_le_mul_left b hba
        grind
    have hf := bounded_fourth ys a hlt
    simp [sq] at h2
    simp [fourth] at h4
    have ha2 : a ≤ a*a := by
      have hm := Nat.mul_le_mul_right a (show 1 ≤ a by omega)
      simpa using hm
    have heq : a*a-a+a=a*a := by omega
    have hle : sq ys ≤ a*a+a := by omega
    have hm := Nat.mul_le_mul_left (a*a-a) hle
    have hf' : fourth ys ≤ (a*a-a)*sq ys := by
      have h := congrArg (fun x : Nat => x * sq ys) heq
      simp [Nat.add_mul] at h
      omega
    have hproduct : (a*a-a)*(a*a+a)+a*a = a*a*a*a := by
      have e : (a*a-a)*(a*a+a)+a*(a*a+a) = (a*a)*(a*a+a) := by
        rw [← Nat.add_mul,heq]
      have e' : a*(a*a+a)=a*a*a+a*a := by grind
      have e'' : (a*a)*(a*a+a)=a*a*a*a+a*a*a := by grind
      omega
    omega


theorem sq_append (xs ys : List Nat) : sq (xs ++ ys) = sq xs + sq ys := by
  induction xs with
  | nil => simp [sq]
  | cons a xs ih => simp [sq,ih,Nat.add_assoc]

theorem fourth_append (xs ys : List Nat) : fourth (xs ++ ys) = fourth xs + fourth ys := by
  induction xs with
  | nil => simp [fourth]
  | cons a xs ih => simp [fourth,ih,Nat.add_assoc]

/-- Separation of successive square masses plus the fourth moment forces the
    complete multiset. The fourth-moment error is one-sided, bounded by B.
    Equal length rules out spurious zero entries. -/
theorem moment_isolation (B : Nat) (xs ys : List Nat)
    (hsep : separated B xs) (hl : xs.length = ys.length)
    (h2 : sq ys = sq xs) (h4 : fourth xs ≤ fourth ys + B) :
    xs.Perm ys := by
  induction xs generalizing ys with
  | nil =>
    have he : ys = [] := by simpa using hl.symm
    subst ys
    exact List.Perm.refl []
  | cons a xs ih =>
    rcases hsep with ⟨ha,hs,hB,htail⟩
    have hm := forced_member B a xs ys ha hs hB h2 h4
    obtain ⟨u,v,rfl⟩ := List.mem_iff_append.mp hm
    have hl' : xs.length = (u++v).length := by simp at hl ⊢; omega
    have h2' : sq (u++v) = sq xs := by
      simp [sq_append,sq] at h2 ⊢
      omega
    have h4' : fourth xs ≤ fourth (u++v) + B := by
      simp [fourth_append,fourth] at h4 ⊢
      omega
    exact (List.Perm.cons a (ih (u++v) htail hl' h2' h4')).trans List.perm_middle.symm

theorem perm_sum_int {xs ys : List Int} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b xs => simp only [List.sum_cons]; omega
  | trans _ _ ih ih' => exact ih.trans ih'

theorem abs_sum_ge (xs : List Int) : xs.sum ≤ (xs.map (fun x => (x.natAbs : Int))).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ (a.natAbs : Int) := Int.le_natAbs
    simp only [List.sum_cons,List.map_cons]
    omega

theorem abs_sum_eq_nonneg (xs : List Int)
    (h : xs.sum = (xs.map (fun x => (x.natAbs : Int))).sum) : ∀ a ∈ xs, 0 ≤ a := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have h1 := abs_sum_ge xs
    have ha : a ≤ (a.natAbs : Int) := Int.le_natAbs
    simp only [List.map_cons,List.sum_cons] at h
    have he : a = (a.natAbs : Int) := by omega
    have han : 0 ≤ a := by omega
    have ht : xs.sum = (xs.map (fun x => (x.natAbs : Int))).sum := by omega
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hb
    · exact han
    · exact ih ht b hb

/-- Signed isolation: the square and fourth moments of absolute values isolate
    all magnitudes, and the first moment rules out every negative sign. -/
theorem signed_isolation (B : Nat) (xs : List Nat) (ys : List Int)
    (hsep : separated B xs) (hl : xs.length = ys.length)
    (h1 : ys.sum = (xs.map (fun x : Nat => (x : Int))).sum)
    (h2 : sq (ys.map Int.natAbs) = sq xs)
    (h4 : fourth xs ≤ fourth (ys.map Int.natAbs) + B) :
    (xs.map (fun x : Nat => (x : Int))).Perm ys := by
  have p := moment_isolation B xs (ys.map Int.natAbs) hsep (by simpa using hl) h2 h4
  have p' := p.map (fun x : Nat => (x : Int))
  simp only [List.map_map,Function.comp_def] at p'
  have he := perm_sum_int p'
  have hn := abs_sum_eq_nonneg ys (h1.trans he)
  have eq : ys.map (fun x => (x.natAbs : Int)) = ys := by
    conv => rhs; rw [← List.map_id ys]
    apply List.map_congr_left
    intro a ha
    exact Int.natAbs_of_nonneg (hn a ha)
  rwa [eq] at p'

#print axioms sq_mem
#print axioms bounded_fourth
#print axioms forced_member
#print axioms sq_append
#print axioms fourth_append
#print axioms moment_isolation
#print axioms perm_sum_int
#print axioms abs_sum_ge
#print axioms abs_sum_eq_nonneg
#print axioms signed_isolation

end HigherTheta117

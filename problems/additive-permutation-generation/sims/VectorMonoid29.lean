import Std

namespace VectorMonoid29

def sq (x : Int) : Int := x*x
def norm : List Int -> Int
  | [] => 0
  | x :: xs => sq x + norm xs
def dot : List Int -> List Int -> Int
  | x :: xs, y :: ys => x*y + dot xs ys
  | _, _ => 0
def plus (x y : List Int) : List Int := List.zipWith (· + ·) x y
def neg (x : List Int) : List Int := x.map (- ·)
def zeros (e : List Int) : List Int := e.map (fun _ => 0)
def Additive (e p : List Int) : Prop := p.Perm e ∧ (plus e p).Perm e

inductive Word (e : List Int) : Nat -> List Int -> Prop where
  | empty : Word e 0 (zeros e)
  | push {t : Nat} {v p : List Int} : Additive e p -> Word e t v -> Word e (t+1) (plus p v)

theorem sq_nonneg (x : Int) : 0 ≤ sq x := by
  unfold sq
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : x ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos hn hn

theorem norm_nonneg (e : List Int) : 0 ≤ norm e := by
  induction e with
  | nil => decide
  | cons a e ih => simp only [norm]; have := sq_nonneg a; omega

theorem norm_perm {e p : List Int} (h : p.Perm e) : norm p = norm e := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [norm,ih]
  | swap a b l => simp only [norm]; omega
  | trans h k ih₁ ih₂ => exact ih₁.trans ih₂

theorem sq_add (a b : Int) : sq (a+b) = sq a + sq b + 2*(a*b) := by
  simp only [sq,Int.add_mul,Int.mul_add]
  rw [Int.mul_comm b a]
  omega

theorem norm_plus {e p : List Int} (h : e.length = p.length) :
    norm (plus e p) = norm e + norm p + 2*dot e p := by
  induction e generalizing p with
  | nil => cases p <;> simp_all [norm,plus,dot]
  | cons a e ih =>
    cases p with
    | nil => simp at h
    | cons b p =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [plus,List.zipWith_cons_cons,norm,dot,sq_add]
      change sq a + sq b + 2*(a*b) + norm (plus e p) = _
      rw [ih h]; omega

theorem additive_moment {e p : List Int} (h : Additive e p) :
    2*dot e p = -norm e := by
  have h₁ := norm_perm h.1
  have h₂ := norm_perm h.2
  have h₃ := norm_plus h.1.length_eq.symm
  omega

theorem plus_len (a b : List Int) : (plus a b).length = min a.length b.length := by
  exact List.length_zipWith

theorem plus_zeros {a e : List Int} (h : a.length = e.length) : plus a (zeros e) = a := by
  induction a generalizing e with
  | nil => cases e <;> simp_all [plus,zeros]
  | cons x a ih => cases e with
    | nil => simp at h
    | cons y e =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [plus,zeros,List.map_cons,List.zipWith_cons_cons,Int.add_zero]
      exact congrArg (List.cons x) (ih h)

theorem dot_zeros (e : List Int) : dot e (zeros e) = 0 := by
  induction e with
  | nil => rfl
  | cons x e ih =>
    change x*0 + dot e (zeros e) = 0
    rw [ih]; simp

theorem norm_zeros (e : List Int) : norm (zeros e) = 0 := by
  induction e with
  | nil => rfl
  | cons x e ih =>
    change sq 0 + norm (zeros e) = 0
    rw [ih]; decide

theorem dot_plus {e p v : List Int} (h₁ : e.length = p.length) (h₂ : e.length = v.length) :
    dot e (plus p v) = dot e p + dot e v := by
  induction e generalizing p v with
  | nil => cases p <;> cases v <;> simp_all [dot]
  | cons a e ih =>
    cases p with
    | nil => simp at h₁
    | cons b p => cases v with
      | nil => simp at h₂
      | cons c v =>
        simp only [List.length_cons,Nat.succ.injEq] at h₁ h₂
        simp only [plus,List.zipWith_cons_cons,dot,Int.mul_add]
        change a*b+a*c+dot e (plus p v) = _
        rw [ih h₁ h₂]; omega

theorem word_moment {e v : List Int} {t : Nat} (h : Word e t v) :
    v.length = e.length ∧ 2*dot e v = -(Int.ofNat t)*norm e := by
  induction h with
  | empty =>
    constructor
    · simp [zeros]
    · rw [dot_zeros]; simp
  | @push t v p hp hv ih =>
    constructor
    · rw [plus_len,hp.1.length_eq,ih.1,Nat.min_self]
    · rw [dot_plus hp.1.length_eq.symm ih.1.symm]
      have hm := additive_moment hp
      have hw := ih.2
      have hc : Int.ofNat (t+1) = Int.ofNat t + 1 := by
        simpa only [Int.ofNat_eq_natCast] using Int.natCast_succ t
      rw [hc, Int.neg_add, Int.add_mul]
      simp only [Int.neg_mul, Int.one_mul]
      rw [Int.neg_mul] at hw
      omega

theorem norm_plus_zero {e v : List Int} (h₁ : e.length = v.length) (h₂ : norm (plus e v) = 0) :
    v = neg e := by
  induction e generalizing v with
  | nil => cases v <;> simp_all [neg]
  | cons a e ih =>
    cases v with
    | nil => simp at h₁
    | cons b v =>
      simp only [List.length_cons,Nat.succ.injEq] at h₁
      change sq (a+b) + norm (plus e v) = 0 at h₂
      have h₃ := sq_nonneg (a+b)
      have h₄ := norm_nonneg (plus e v)
      have hz : (a+b)*(a+b) = 0 := by unfold sq at h₂; unfold sq at h₃; omega
      have hab : b = -a := by rcases Int.mul_eq_zero.mp hz with hz | hz <;> omega
      have ht : norm (plus e v) = 0 := by omega
      simp [neg,hab,ih h₁ ht]

theorem word_perm_cases {e v : List Int} {t : Nat} (hs : 0 < norm e) (hp : v.Perm e) (hw : Word e t v) :
    (t = 1 ∧ Additive e v) ∨ (t = 2 ∧ v = neg e) := by
  have hm := (word_moment hw).2
  have hn := norm_plus hp.length_eq.symm
  have hnp := norm_perm hp
  have hpos := norm_nonneg (plus e v)
  have ht : t ≤ 2 := by
    by_cases h : t ≤ 2
    · exact h
    exfalso
    have h₃ : (3:Int) ≤ (t:Int) := by omega
    have h₄ := Int.mul_le_mul_of_nonneg_right h₃ (Int.le_of_lt hs)
    have he : -(Int.ofNat t)*norm e = -(Int.ofNat t * norm e) := Int.neg_mul ..
    rw [he] at hm
    change 3*norm e ≤ Int.ofNat t * norm e at h₄
    omega
  have h0 : t ≠ 0 := by
    intro hz
    subst t
    cases hw
    rw [norm_zeros] at hnp
    omega
  by_cases h1 : t = 1
  · left
    subst t
    refine ⟨rfl, ?_⟩
    cases hw with
    | push ha hw =>
      cases hw
      simpa only [plus_zeros ha.1.length_eq] using ha
  · right
    have h2 : t = 2 := by omega
    subst t
    refine ⟨rfl, norm_plus_zero hp.length_eq.symm ?_⟩
    change 2*dot e v = -2*norm e at hm
    omega

theorem plus_neg_plus {e p : List Int} (h : e.length = p.length) :
    plus e (neg (plus e p)) = neg p := by
  induction e generalizing p with
  | nil => cases p <;> simp_all [plus,neg]
  | cons a e ih => cases p with
    | nil => simp at h
    | cons b p =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [plus,neg,List.zipWith_cons_cons,List.map_cons]
      change (a+(-(a+b))) :: plus e (neg (plus e p)) = (-b) :: neg p
      rw [ih h]; congr 1; omega

theorem p_neg_plus {e p : List Int} (h : e.length = p.length) :
    plus p (neg (plus e p)) = neg e := by
  induction e generalizing p with
  | nil => cases p <;> simp_all [plus,neg]
  | cons a e ih => cases p with
    | nil => simp at h
    | cons b p =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp only [plus,neg,List.zipWith_cons_cons,List.map_cons]
      change (b+(-(a+b))) :: plus p (neg (plus e p)) = (-a) :: neg e
      rw [ih h]; congr 1; omega

theorem single_word {e p : List Int} (h : Additive e p) : Word e 1 p := by
  have hw := Word.push h (Word.empty (e:=e))
  simpa only [plus_zeros h.1.length_eq] using hw

-- Exact intersection for arbitrary integer label lists, not just intervals.
theorem monoid_perm_iff {e v : List Int} (hs : 0 < norm e) (ha : ∃ p, Additive e p) :
    ((∃ t, Word e t v) ∧ v.Perm e) ↔ (Additive e v ∨ (v = neg e ∧ (neg e).Perm e)) := by
  constructor
  · rintro ⟨⟨t,hw⟩,hp⟩
    rcases word_perm_cases hs hp hw with ⟨_,h⟩ | ⟨_,h⟩
    · exact Or.inl h
    · exact Or.inr ⟨h,h ▸ hp⟩
  · intro h
    rcases h with hv | ⟨rfl,hsym⟩
    · exact ⟨⟨1,single_word hv⟩,hv.1⟩
    · obtain ⟨p,hp⟩ := ha
      let q := neg (plus e p)
      have hq : Additive e q := by
        constructor
        · exact (hp.2.map (- ·)).trans hsym
        · change (plus e (neg (plus e p))).Perm e
          rw [plus_neg_plus hp.1.length_eq.symm]
          exact (hp.1.map (- ·)).trans hsym
      have hw := Word.push hp (single_word hq)
      change Word e (1+1) (plus p (neg (plus e p))) at hw
      rw [p_neg_plus hp.1.length_eq.symm] at hw
      exact ⟨⟨2,hw⟩,hsym⟩


-- A source-faithful universal disproof: no positive-length word reaches the
-- identity vector when the label list has positive squared norm.
theorem dot_self (e : List Int) : dot e e = norm e := by
  induction e with
  | nil => rfl
  | cons x e ih => simp only [dot,norm,sq,ih]

theorem identity_not_generated {e : List Int} (hs : 0 < norm e) : ¬∃ t, Word e t e := by
  rintro ⟨t,hw⟩
  have hm := (word_moment hw).2
  rw [dot_self,Int.neg_mul] at hm
  have h₀ : 0 ≤ Int.ofNat t := Int.natCast_nonneg t
  have h₁ := Int.mul_nonneg h₀ (Int.le_of_lt hs)
  omega

theorem norm_pos_of_mem {e : List Int} {x : Int} (hm : x ∈ e) (hx : x ≠ 0) : 0 < norm e := by
  induction e with
  | nil => simp at hm
  | cons y e ih =>
    rcases List.mem_cons.mp hm with rfl | hm
    · have h₁ := sq_nonneg x
      have h₂ : sq x ≠ 0 := by
        intro h
        exact hx ((Int.mul_eq_zero.mp h).elim id id)
      have h₃ := norm_nonneg e
      change 0 < sq x + norm e
      omega
    · have h₁ := sq_nonneg y
      have h₂ := ih hm
      change 0 < sq y + norm e
      omega

def centered (r : Nat) : List Int := (List.range (2*r+1)).map (fun (i : Nat) => (i:Int)-(r:Int))
theorem centered_norm_pos (r : Nat) (hr : 0<r) : 0 < norm (centered r) := by
  apply norm_pos_of_mem (x:=-(r:Int))
  · apply List.mem_map.mpr
    refine ⟨0,List.mem_range.mpr (by omega),?_⟩
    simp
  · omega

theorem source_disproof (r : Nat) (hr : 0<r) : ¬∃ t, Word (centered r) t (centered r) :=
  identity_not_generated (centered_norm_pos r hr)

#print axioms source_disproof

#print axioms additive_moment
#print axioms word_perm_cases
#print axioms monoid_perm_iff
end VectorMonoid29

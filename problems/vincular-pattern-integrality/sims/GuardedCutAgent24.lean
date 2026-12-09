import Std
namespace GuardedCutAgent24
set_option linter.unusedSimpArgs false

def cnt (p : α → Bool) : List α → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + cnt p xs

theorem cnt_union_inter (p q : α → Bool) (xs : List α) :
    cnt p xs + cnt q xs = cnt (fun x => p x || q x) xs + cnt (fun x => p x && q x) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [cnt]
    by_cases hp : p x = true <;> by_cases hq : q x = true <;> simp [hp,hq] <;> omega

theorem cnt_all (p : α → Bool) (xs : List α) (h : ∀ x ∈ xs, p x = true) :
    cnt p xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [cnt, h x (by simp), ih (fun y hy => h y (by simp [hy]))] <;> omega

theorem cnt_pos (p : α → Bool) (xs : List α) (x : α) (hx : x ∈ xs) (hp : p x = true) :
    0 < cnt p xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with he | hm
    · subst y; simp [cnt, hp] <;> omega
    · have hpos := ih hm; simp only [cnt]; omega

theorem two_rectangle_escape {α β : Type} (xs : List α) (ys : List β)
    (I₁ I₂ A : α → Bool) (J₁ J₂ B : β → Bool)
    (hI₁ : ∃ x ∈ xs, I₁ x = false) (hI₂ : ∃ x ∈ xs, I₂ x = false)
    (hJ₁ : ∃ y ∈ ys, J₁ y = false) (hJ₂ : ∃ y ∈ ys, J₂ y = false)
    (hA : ∃ x ∈ xs, A x = false) (hB : ∃ y ∈ ys, B y = false)
    (hbudget : cnt I₁ xs + cnt I₂ xs + cnt J₁ ys + cnt J₂ ys ≤ xs.length + ys.length) :
    ∃ x ∈ xs, ∃ y ∈ ys,
      (I₁ x && J₁ y) = false ∧ (I₂ x && J₂ y) = false ∧ (A x && B y) = false := by
  apply Classical.byContradiction
  intro hn
  have cover : ∀ x ∈ xs, ∀ y ∈ ys, ((I₁ x && J₁ y) || (I₂ x && J₂ y) || (A x && B y)) = true := by
    intro x hx y hy
    cases h1 : (I₁ x && J₁ y) <;> cases h2 : (I₂ x && J₂ y) <;> cases h3 : (A x && B y) <;> simp_all only [Bool.false_or, Bool.true_or, Bool.or_true, Bool.or_false, Bool.false_eq_true]
    exact False.elim (hn ⟨x,hx,y,hy,h1,h2,h3⟩)
  rcases hA with ⟨x₀,hx₀,hax⟩
  rcases hB with ⟨y₀,hy₀,hby⟩
  rcases hI₁ with ⟨x₁,hx₁,hix₁⟩
  rcases hI₂ with ⟨x₂,hx₂,hix₂⟩
  rcases hJ₁ with ⟨y₁,hy₁,hjy₁⟩
  rcases hJ₂ with ⟨y₂,hy₂,hjy₂⟩
  have i₁ : I₁ x₀ = true := by
    have h := cover x₀ hx₀ y₂ hy₂
    simp [hax,hjy₂] at h
    exact h.1
  have i₂ : I₂ x₀ = true := by
    have h := cover x₀ hx₀ y₁ hy₁
    simp [hax,hjy₁] at h
    exact h.1
  have j₁ : J₁ y₀ = true := by
    have h := cover x₂ hx₂ y₀ hy₀
    simp [hby,hix₂] at h
    exact h.2
  have j₂ : J₂ y₀ = true := by
    have h := cover x₁ hx₁ y₀ hy₀
    simp [hby,hix₁] at h
    exact h.2
  have unionI : cnt (fun x => I₁ x || I₂ x) xs = xs.length := by
    apply cnt_all
    intro x hx
    simpa [hby,j₁,j₂] using cover x hx y₀ hy₀
  have unionJ : cnt (fun y => J₁ y || J₂ y) ys = ys.length := by
    apply cnt_all
    intro y hy
    simpa [hax,i₁,i₂] using cover x₀ hx₀ y hy
  have interI := cnt_pos (fun x => I₁ x && I₂ x) xs x₀ hx₀ (by simp [i₁,i₂])
  have interJ := cnt_pos (fun y => J₁ y && J₂ y) ys y₀ hy₀ (by simp [j₁,j₂])
  have ieI := cnt_union_inter I₁ I₂ xs
  have ieJ := cnt_union_inter J₁ J₂ ys
  omega

theorem extend_square {α β : Type} (a : α) (b : β)
    (xs : List α) (ys : List β)
    (A E C : α → Bool) (B D F : β → Bool)
    (hAB : (A a && B b) = false)
    (hC : ∃ c ∈ xs, C c = false) (hD : ∃ d ∈ ys, D d = false)
    (hE : ∃ c ∈ xs, E c = false) (hF : ∃ d ∈ ys, F d = false) :
    ∃ c ∈ xs, ∃ d ∈ ys,
      (A a && D d) = false ∧ (C c && B b) = false ∧ (E c && F d) = false := by
  rcases hC with ⟨c,hc,hcf⟩
  rcases hD with ⟨d,hd,hdf⟩
  rcases hE with ⟨c',hc',hce⟩
  rcases hF with ⟨d',hd',hde⟩
  cases ha : A a <;> cases hb : B b
  · exact ⟨c,hc,d',hd',by simp [ha,hb,hde]⟩
  · exact ⟨c,hc,d',hd',by simp [ha,hb,hcf,hde]⟩
  · exact ⟨c',hc',d,hd,by simp [ha,hb,hdf,hce]⟩
  · simp [ha,hb] at hAB

theorem square_cuts {α β : Type} (xs : List α) (ys : List β)
    (I₁ I₂ A C E : α → Bool) (J₁ J₂ B D F : β → Bool)
    (hI₁ : ∃ x ∈ xs, I₁ x = false) (hI₂ : ∃ x ∈ xs, I₂ x = false)
    (hJ₁ : ∃ y ∈ ys, J₁ y = false) (hJ₂ : ∃ y ∈ ys, J₂ y = false)
    (hA : ∃ x ∈ xs, A x = false) (hB : ∃ y ∈ ys, B y = false)
    (hC : ∃ x ∈ xs, C x = false) (hD : ∃ y ∈ ys, D y = false)
    (hE : ∃ x ∈ xs, E x = false) (hF : ∃ y ∈ ys, F y = false)
    (hbudget : cnt I₁ xs + cnt I₂ xs + cnt J₁ ys + cnt J₂ ys ≤ xs.length + ys.length) :
    ∃ a ∈ xs, ∃ b ∈ ys, ∃ c ∈ xs, ∃ d ∈ ys,
      (I₁ a && J₁ b) = false ∧ (I₂ a && J₂ b) = false ∧
      (A a && D d) = false ∧ (C c && B b) = false ∧ (E c && F d) = false := by
  rcases two_rectangle_escape xs ys I₁ I₂ A J₁ J₂ B hI₁ hI₂ hJ₁ hJ₂ hA hB hbudget with
    ⟨a,ha,b,hb,h1,h2,hAB⟩
  rcases extend_square a b xs ys A E C B D F hAB hC hD hE hF with ⟨c,hc,d,hd,h3,h4,h5⟩
  exact ⟨a,ha,b,hb,c,hc,d,hd,h1,h2,h3,h4,h5⟩

theorem charge_round (m a b r s lam mu : Int) (e f : Bool)
    (hzero : lam = 0 → mu = 0 ∧ e = false ∧ f = false)
    (hcharge : lam ≠ 0 → lam + mu = m)
    (ha : a-b = lam - (if e then m else 0))
    (hr : r-s = mu - (if f then m else 0))
    (havoid : (e && f) = false) : a-b+r-s = 0 ∨ a-b+r-s = m := by
  by_cases hz : lam = 0
  · rcases hzero hz with ⟨hmu,he,hf⟩
    simp [hz,hmu,he,hf] at ha hr
    exact Or.inl (by omega)
  · have hc := hcharge hz
    cases e <;> cases f <;> simp_all <;> omega

def residue (m z : Int) : Int := if 0 ≤ z then z else z+m

theorem edge_round (m a b : Int) (ha : 0 ≤ a ∧ a < m) (hb : 0 ≤ b ∧ b < m) :
    0 ≤ residue m (a-b) ∧ residue m (a-b) < m ∧
      (residue m (a-b) = a-b ∨ residue m (a-b) = a-b+m) := by
  unfold residue
  split <;> omega

def pathDiff (h : α → Int) (start : α) : List α → α → Int
  | [], finish => h start-h finish
  | x::xs, finish => h start-h x+pathDiff h x xs finish

theorem path_telescope (h : α → Int) (start finish : α) (xs : List α) :
    pathDiff h start xs finish = h start-h finish := by
  induction xs generalizing start with
  | nil => rfl
  | cons x xs ih => simp [pathDiff,ih]; omega

#print axioms two_rectangle_escape
#print axioms extend_square
#print axioms square_cuts
#print axioms charge_round
#print axioms edge_round
#print axioms path_telescope
end GuardedCutAgent24

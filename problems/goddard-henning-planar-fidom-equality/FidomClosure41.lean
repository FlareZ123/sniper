import Std

namespace FidomClosure41

abbrev W (l : List α) (f : α → Nat) : Nat := (l.map f).sum

private theorem w_mono (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : W l f ≤ W l g := by
  induction l with
  | nil => simp [W]
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    simp [W] at *
    omega

private theorem w_add (l : List α) (f g : α → Nat) :
    W l (fun a => f a + g a) = W l f + W l g := by
  induction l with
  | nil => simp [W]
  | cons a l ih => simp [W] at *; omega

private theorem w_mul (l : List α) (f : α → Nat) (k : Nat) :
    W l (fun a => f a * k) = W l f * k := by
  induction l with
  | nil => simp [W]
  | cons a l ih => simp [W, ih, Nat.add_mul]

private theorem w_zero (l : List α) : W l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [W] at *; exact ih

private theorem w_swap (l : List α) (r : List β) (f : α → β → Nat) :
    W l (fun a => W r (f a)) = W r (fun b => W l (fun a => f a b)) := by
  induction l with
  | nil => simp [W, w_zero]
  | cons a l ih =>
    change W r (f a) + W l (fun c => W r (f c)) = W r (fun b => f a b + W l (fun c => f c b))
    rw [w_add, ih]

private theorem w_const_indicator (l : List α) (p : α → Bool) (k : Nat) :
    W l (fun a => if p a then k else 0) = k * (l.filter p).length := by
  induction l with
  | nil => simp [W]
  | cons a l ih =>
    cases h : p a <;> simp [W, h, ih, Nat.mul_add, Nat.add_comm]

private theorem w_pos (l : List α) (f : α → Nat) (h : 0 < W l f) :
    ∃ a ∈ l, 0 < f a := by
  induction l with
  | nil => simp [W] at h
  | cons a l ih =>
    by_cases ha : 0 < f a
    · exact ⟨a, by simp, ha⟩
    · have h' : 0 < W l f := by simp [W] at h ⊢; omega
      obtain ⟨b,hb,hb'⟩ := ih h'
      exact ⟨b,by simp [hb],hb'⟩

private theorem w_ge_single (l : List α) (f : α → Nat) (a : α) (ha : a ∈ l) :
    f a ≤ W l f := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    rcases List.mem_cons.mp ha with h|h
    · subst b; simp [W]
    · have h' := ih h
      simp [W] at *; omega

private theorem w_eq_each (l : List α) (f g : α → Nat)
    (hle : ∀ a ∈ l, f a ≤ g a) (heq : W l f = W l g) :
    ∀ a ∈ l, f a = g a := by
  induction l with
  | nil => simp
  | cons b l ih =>
    have hb := hle b (by simp)
    have ht : ∀ a ∈ l, f a ≤ g a := fun a ha => hle a (by simp [ha])
    have hsum := w_mono l f g ht
    have hb' : f b = g b := by simp [W] at heq hsum; omega
    have ht' : W l f = W l g := by simp [W] at heq ⊢; omega
    intro a ha
    rcases List.mem_cons.mp ha with h|h
    · subst a; exact hb'
    · exact ih ht ht' a h

variable {X Y : Type} (xs : List X) (ys : List Y) (E : X → Y → Bool)

def subN (u x : X) : Bool := ys.all fun y => !E u y || E x y

def sigma (u : X) : Nat := (xs.filter fun x => subN ys E u x).length

def degreeY (y : Y) : Nat := (xs.filter fun x => E x y).length

def Csum (wx : X → Nat) (x : X) : Nat := W xs (fun u => if subN ys E u x then wx u else 0)

def Nsum (wy : Y → Nat) (x : X) : Nat := W ys (fun y => if E x y then wy y else 0)

def ID (A : X → Bool) (B : Y → Bool) : Prop :=
    (∀ x y, A x = true → B y = true → E x y = false) ∧
    (∀ x, A x = false → ∃ y, B y = true ∧ E x y = true) ∧
    (∀ y, B y = false → ∃ x, A x = true ∧ E x y = true)

def idWeight (wx : X → Nat) (wy : Y → Nat) (A : X → Bool) (B : Y → Bool) : Nat :=
    W xs (fun x => if A x then wx x else 0) + W ys (fun y => if B y then wy y else 0)

theorem subN_iff (hy : ∀ y, y ∈ ys) (u x : X) :
    subN ys E u x = true ↔ ∀ y, E u y = true → E x y = true := by
  rw [subN, List.all_eq_true]
  constructor
  · intro h y hu
    have := h y (hy y)
    simp [hu] at this
    exact this
  · intro h y _
    cases hu : E u y with
    | false => simp
    | true => simp [h y hu]

theorem self_sub (x : X) : subN ys E x x = true := by
  rw [subN, List.all_eq_true]
  intro y _
  cases E x y <;> decide

theorem closure_ID (hy : ∀ y, y ∈ ys) (x : X) :
    ID E (fun u => subN ys E u x) (fun y => !E x y) := by
  refine ⟨?_, ?_, ?_⟩
  · intro u y hu hb
    have h := (subN_iff ys E hy u x).mp hu y
    cases heu : E u y with
    | false => rfl
    | true => simp [h heu] at hb
  · intro u hu
    have hn : ¬ ∀ y, E u y = true → E x y = true := by
      intro h
      have := (subN_iff ys E hy u x).mpr h
      simp [hu] at this
    classical
    by_cases h : ∃ y, (!E x y) = true ∧ E u y = true
    · exact h
    · exfalso
      apply hn
      intro y hUy
      cases hXy : E x y with
      | true => rfl
      | false => exact False.elim (h ⟨y, by simp [hXy], hUy⟩)
  · intro y hyx
    refine ⟨x, self_sub ys E x, ?_⟩
    cases h : E x y <;> simp_all

theorem closure_bound (wx : X → Nat) (wy : Y → Nat) (t : Nat)
    (hy : ∀ y, y ∈ ys) (hwy : W ys wy = t)
    (dual : ∀ A B, ID E A B → t ≤ idWeight xs ys wx wy A B) (x : X) :
    Nsum ys E wy x ≤ Csum xs ys E wx x := by
  have h := dual _ _ (closure_ID ys E hy x)
  have split : W ys (fun y => if E x y then wy y else 0) +
      W ys (fun y => if !E x y then wy y else 0) = W ys wy := by
    rw [← w_add]
    congr 1
    funext y
    cases E x y <;> simp
  change t ≤ Csum xs ys E wx x + W ys (fun y => if !E x y then wy y else 0) at h
  change Nsum ys E wy x + W ys (fun y => if !E x y then wy y else 0) = W ys wy at split
  omega

theorem count_C (wx : X → Nat) :
    W xs (Csum xs ys E wx) = W xs (fun u => wx u * sigma xs ys E u) := by
  unfold Csum
  rw [w_swap]
  congr 1
  funext u
  exact w_const_indicator xs (fun x => subN ys E u x) (wx u)

theorem count_N (wy : Y → Nat) :
    W xs (Nsum ys E wy) = W ys (fun y => wy y * degreeY xs E y) := by
  unfold Nsum
  rw [w_swap]
  congr 1
  funext y
  exact w_const_indicator xs (fun x => E x y) (wy y)

theorem weighted_count_inequality (wx : X → Nat) (wy : Y → Nat) (t : Nat)
    (hy : ∀ y, y ∈ ys) (hwy : W ys wy = t)
    (dual : ∀ A B, ID E A B → t ≤ idWeight xs ys wx wy A B) :
    W ys (fun y => wy y * degreeY xs E y) ≤ W xs (fun x => wx x * sigma xs ys E x) := by
  rw [← count_N xs ys E wy, ← count_C xs ys E wx]
  apply w_mono
  intro x _
  exact closure_bound xs ys E wx wy t hy hwy dual x

theorem no_dual_of_strict_degree (wx : X → Nat) (wy : Y → Nat) (t k d : Nat)
    (hy : ∀ y, y ∈ ys) (hpos : 0 < t) (hk : k < d)
    (hWx : W xs wx = t) (hWy : W ys wy = t)
    (hSigma : ∀ x, sigma xs ys E x ≤ k) (hDeg : ∀ y, d ≤ degreeY xs E y)
    (dual : ∀ A B, ID E A B → t ≤ idWeight xs ys wx wy A B) : False := by
  have h := weighted_count_inequality xs ys E wx wy t hy hWy dual
  have hx : W xs (fun x => wx x * sigma xs ys E x) ≤ W xs (fun x => wx x * k) :=
    w_mono _ _ _ (fun x _ => Nat.mul_le_mul_left _ (hSigma x))
  have hy' : W ys (fun y => wy y * d) ≤ W ys (fun y => wy y * degreeY xs E y) :=
    w_mono _ _ _ (fun y _ => Nat.mul_le_mul_left _ (hDeg y))
  rw [w_mul, hWx] at hx
  rw [w_mul, hWy] at hy'
  have h1 : t * d ≤ t * k := Nat.le_trans hy' (Nat.le_trans h hx)
  exact (Nat.not_lt_of_ge h1) (Nat.mul_lt_mul_of_pos_left hk hpos)

private theorem other_of_two (l : List α) (nd : l.Nodup) (a : α) (ha : a ∈ l)
    (hl : l.length = 2) : ∃ b ∈ l, b ≠ a := by
  obtain ⟨u,v,heq⟩ : ∃ u v, l = [u,v] := by
    cases l with
    | nil => simp at hl
    | cons u l =>
      cases l with
      | nil => simp at hl
      | cons v l =>
        have h : l = [] := by simpa using hl
        subst l
        exact ⟨u,v,rfl⟩
  subst l
  simp at nd ha
  rcases ha with h|h
  · subst a; exact ⟨v, by simp, Ne.symm nd⟩
  · subst a; exact ⟨u, by simp, nd⟩

theorem nested_pair_from_dual (wx : X → Nat) (wy : Y → Nat) (t : Nat)
    (hy : ∀ y, y ∈ ys) (ndx : xs.Nodup)
    (hpos : 0 < t) (hWx : W xs wx = t) (hWy : W ys wy = t)
    (hSigma : ∀ x, 0 < wx x → sigma xs ys E x ≤ 2) (hDeg : ∀ y, 2 ≤ degreeY xs E y)
    (dual : ∀ A B, ID E A B → t ≤ idWeight xs ys wx wy A B) :
    ∃ x x' y, x ≠ x' ∧ E x y = true ∧ E x' y = true ∧
      degreeY xs E y = 2 ∧ subN ys E x x' = true := by
  have h := weighted_count_inequality xs ys E wx wy t hy hWy dual
  have hpart : ∀ x, wx x * sigma xs ys E x ≤ wx x * 2 := by
    intro x
    by_cases hz : wx x = 0
    · simp [hz]
    · exact Nat.mul_le_mul_left _ (hSigma x (Nat.pos_of_ne_zero hz))
  have hs : W xs (fun x => wx x * sigma xs ys E x) ≤ W xs (fun x => wx x * 2) :=
    w_mono _ _ _ (fun x _ => hpart x)
  have hd : W ys (fun y => wy y * 2) ≤ W ys (fun y => wy y * degreeY xs E y) :=
    w_mono _ _ _ (fun y _ => Nat.mul_le_mul_left _ (hDeg y))
  have hs' : W xs (fun x => wx x * 2) = t*2 := by rw [w_mul,hWx]
  have hd' : W ys (fun y => wy y * 2) = t*2 := by rw [w_mul,hWy]
  have eqs : W xs (fun x => wx x * sigma xs ys E x) = W xs (fun x => wx x * 2) := by omega
  have eqd : W ys (fun y => wy y * 2) = W ys (fun y => wy y * degreeY xs E y) := by omega
  have equal_rows : W xs (Nsum ys E wy) = W xs (Csum xs ys E wx) := by
    rw [count_N, count_C]; omega
  have roweq : ∀ x ∈ xs, Nsum ys E wy x = Csum xs ys E wx x :=
    w_eq_each _ _ _ (fun x _ => closure_bound xs ys E wx wy t hy hWy dual x) equal_rows
  have wp : 0 < W xs wx := hWx ▸ hpos
  obtain ⟨x,hxm,hxw⟩ := w_pos xs wx wp
  have hsc := w_eq_each _ _ _ (fun x _ => hpart x) eqs x hxm
  have hsl : sigma xs ys E x = 2 := Nat.eq_of_mul_eq_mul_left hxw hsc
  let L := xs.filter (fun z => subN ys E x z)
  have hL : L.length = 2 := hsl
  have hLm : x ∈ L := List.mem_filter.mpr ⟨hxm, self_sub ys E x⟩
  obtain ⟨x',hx'L,hne⟩ := other_of_two L (ndx.filter _) x hLm hL
  have hsub := (List.mem_filter.mp hx'L).2
  have hweight := w_ge_single xs (fun u => if subN ys E u x then wx u else 0) x hxm
  have hCpos : 0 < Csum xs ys E wx x := by
    simp [self_sub] at hweight
    exact Nat.lt_of_lt_of_le hxw hweight
  have hNpos : 0 < Nsum ys E wy x := by rw [roweq x hxm]; exact hCpos
  obtain ⟨y,hym,hyw⟩ := w_pos ys (fun y => if E x y then wy y else 0) hNpos
  have hey : E x y = true := by cases hxy : E x y <;> simp_all
  have hyw' : 0 < wy y := by simpa [hey] using hyw
  have hdc := w_eq_each _ _ _ (fun y _ => Nat.mul_le_mul_left _ (hDeg y)) eqd y hym
  have hdl : degreeY xs E y = 2 := (Nat.eq_of_mul_eq_mul_left hyw' hdc).symm
  exact ⟨x,x',y,Ne.symm hne,hey,(subN_iff ys E hy x x').mp hsub y hey,hdl,hsub⟩

-- A literal degree-two pair with nested neighborhoods hits every IDS.
theorem nested_pair_hits (hy : ∀ y, y ∈ ys)
    (x x' : X) (y : Y) (hsub : subN ys E x x' = true)
    (hpair : ∀ u, E u y = true ↔ u = x ∨ u = x')
    (A : X → Bool) (B : Y → Bool) (hID : ID E A B) : A x = true ∨ B y = true := by
  cases ha : A x with
  | true => exact Or.inl rfl
  | false =>
    obtain ⟨z,hbz,hex⟩ := hID.2.1 x ha
    have he' := (subN_iff ys E hy x x').mp hsub z hex
    have ha' : A x' = false := by
      cases h : A x' with
      | false => rfl
      | true => have := hID.1 x' z h hbz; simp_all
    right
    cases hb : B y with
    | true => rfl
    | false =>
      obtain ⟨u,hu,heu⟩ := hID.2.2 y hb
      rcases (hpair u).mp heu with h|h <;> subst u <;> simp_all

def NoK33 : Prop := ∀ us : List X, ∀ vs : List Y,
    us.Nodup → vs.Nodup → 3 ≤ us.length → 3 ≤ vs.length →
    (∀ u ∈ us, ∀ v ∈ vs, E u v = true) → False

def degreeX (x : X) : Nat := (ys.filter fun y => E x y).length

theorem sigma_le_two (hy : ∀ y, y ∈ ys) (ndx : xs.Nodup) (ndy : ys.Nodup)
    (free : NoK33 E) (x : X) (d : 3 ≤ degreeX ys E x) : sigma xs ys E x ≤ 2 := by
  by_cases h : sigma xs ys E x ≤ 2
  · exact h
  · exfalso
    let us := xs.filter (fun u => subN ys E x u)
    let vs := ys.filter (fun y => E x y)
    have hlen : 3 ≤ us.length := by change 3 ≤ sigma xs ys E x; omega
    apply free us vs (ndx.filter _) (ndy.filter _) hlen d
    intro u hu v hv
    have su := (List.mem_filter.mp hu).2
    have ev := (List.mem_filter.mp hv).2
    exact (subN_iff ys E hy x u).mp su v ev

private theorem two_members_exact (l : List α) (nd : l.Nodup) (u v : α)
    (hu : u ∈ l) (hv : v ∈ l) (hne : u ≠ v) (hl : l.length = 2) :
    ∀ z, z ∈ l ↔ z = u ∨ z = v := by
  obtain ⟨a,b,heq⟩ : ∃ a b, l = [a,b] := by
    cases l with
    | nil => simp at hl
    | cons a l =>
      cases l with
      | nil => simp at hl
      | cons b l =>
        have h : l = [] := by simpa using hl
        subst l
        exact ⟨a,b,rfl⟩
  subst l
  simp at hu hv
  intro z
  simp
  rcases hu with hu|hu <;> rcases hv with hv|hv <;> subst u <;> subst v <;> simp_all [or_comm]

theorem degree_two_exact (hx : ∀ x, x ∈ xs) (ndx : xs.Nodup) (x x' : X) (y : Y)
    (hne : x ≠ x') (h1 : E x y = true) (h2 : E x' y = true) (hd : degreeY xs E y = 2) :
    ∀ u, E u y = true ↔ u = x ∨ u = x' := by
  let l := xs.filter (fun u => E u y)
  have exactMem := two_members_exact l (ndx.filter _) x x'
    (List.mem_filter.mpr ⟨hx x,h1⟩) (List.mem_filter.mpr ⟨hx x',h2⟩) hne hd
  intro u
  have hm := exactMem u
  change u ∈ xs.filter (fun z => E z y) ↔ _ at hm
  simpa [List.mem_filter, hx u] using hm

theorem k33_free_nested_pair (wx : X → Nat) (wy : Y → Nat) (t : Nat)
    (hx : ∀ x, x ∈ xs) (hy : ∀ y, y ∈ ys) (ndx : xs.Nodup) (ndy : ys.Nodup)
    (free : NoK33 E) (hpos : 0 < t) (hWx : W xs wx = t) (hWy : W ys wy = t)
    (dx : ∀ x, 3 ≤ degreeX ys E x) (dy : ∀ y, 2 ≤ degreeY xs E y)
    (dual : ∀ A B, ID E A B → t ≤ idWeight xs ys wx wy A B) :
    ∃ x x' y, x ≠ x' ∧ (∀ u, E u y = true ↔ u = x ∨ u = x') ∧
      (∀ z, E x z = true → E x' z = true) := by
  obtain ⟨x,x',y,ne,h1,h2,hd,hs⟩ := nested_pair_from_dual xs ys E wx wy t hy ndx hpos hWx hWy
    (fun x _ => sigma_le_two xs ys E hy ndx ndy free x (dx x)) dy dual
  exact ⟨x,x',y,ne,degree_two_exact xs E hx ndx x x' y ne h1 h2 hd,(subN_iff ys E hy x x').mp hs⟩

theorem k33_free_no_dual (wx : X → Nat) (wy : Y → Nat) (t : Nat)
    (hy : ∀ y, y ∈ ys) (ndx : xs.Nodup) (ndy : ys.Nodup)
    (free : NoK33 E) (hpos : 0 < t) (hWx : W xs wx = t) (hWy : W ys wy = t)
    (dx : ∀ x, 3 ≤ degreeX ys E x) (dy : ∀ y, 3 ≤ degreeY xs E y)
    (dual : ∀ A B, ID E A B → t ≤ idWeight xs ys wx wy A B) : False :=
  no_dual_of_strict_degree xs ys E wx wy t 2 3 hy hpos (by decide) hWx hWy
    (fun x => sigma_le_two xs ys E hy ndx ndy free x (dx x)) dy dual

private theorem w_one (l : List α) : W l (fun _ => 1) = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [W] at *; omega

theorem nested_pair_packing_upper (hy : ∀ y, y ∈ ys) (x x' : X) (y : Y)
    (hsub : subN ys E x x' = true) (hpair : ∀ u, E u y = true ↔ u = x ∨ u = x')
    (family : List ((X → Bool) × (Y → Bool))) (cap : Nat)
    (valid : ∀ p ∈ family, ID E p.1 p.2)
    (capX : W family (fun p => if p.1 x then 1 else 0) ≤ cap)
    (capY : W family (fun p => if p.2 y then 1 else 0) ≤ cap) : family.length ≤ 2*cap := by
  have hl : W family (fun _ => 1) = family.length := w_one family
  have h := w_mono family (fun _ => 1)
    (fun p => (if p.1 x then 1 else 0) + (if p.2 y then 1 else 0)) (by
      intro p hp
      rcases nested_pair_hits ys E hy x x' y hsub hpair p.1 p.2 (valid p hp) with h|h <;> simp [h])
  rw [hl,w_add] at h
  omega

#print axioms closure_ID
#print axioms closure_bound
#print axioms count_C
#print axioms count_N
#print axioms weighted_count_inequality
#print axioms no_dual_of_strict_degree
#print axioms nested_pair_from_dual
#print axioms nested_pair_hits
#print axioms sigma_le_two
#print axioms degree_two_exact
#print axioms k33_free_nested_pair
#print axioms k33_free_no_dual
#print axioms nested_pair_packing_upper
end FidomClosure41

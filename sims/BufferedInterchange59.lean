import Std

/-! Supporting kernel checks for the buffered-interchange proof.
No Mathlib, no sorry, no custom axioms. The finite transducer model and
its finite profiles are treated separately in the manuscript. -/
namespace BufferedInterchange59

structure Mon (M : Type) where
  one : M
  mul : M → M → M
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)

def pow {M : Type} (m : Mon M) (x : M) : Nat → M
  | 0 => m.one
  | n+1 => m.mul (pow m x n) x

def wpow {α : Type} (w : List α) : Nat → List α
  | 0 => []
  | n+1 => wpow w n ++ w

@[simp] theorem wpow_zero {α : Type} (w : List α) : wpow w 0 = [] := rfl
@[simp] theorem wpow_succ {α : Type} (w : List α) (n : Nat) : wpow w (n+1) = wpow w n ++ w := rfl

theorem wpow_add {α : Type} (w : List α) (n k : Nat) :
    wpow w (n+k) = wpow w n ++ wpow w k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.add_succ, wpow_succ, wpow_succ, ih, List.append_assoc]

theorem wpow_left {α : Type} (w : List α) (n : Nat) : wpow w (n+1) = w ++ wpow w n := by
  rw [show n+1 = 1+n by omega, wpow_add]
  simp

theorem wpow_two {α : Type} (w : List α) : wpow w 2 = w ++ w := by simp

theorem wpow_double {α : Type} (w : List α) (n : Nat) :
    wpow (w ++ w) n = wpow w (2*n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [wpow_succ, ih, show 2*(n+1)=2*n+2 by omega, wpow_add, wpow_two]

theorem reverse_wpow {α : Type} (w : List α) (n : Nat) :
    (wpow w n).reverse = wpow w.reverse n := by
  induction n with
  | zero => simp
  | succ n ih => rw [wpow_succ, List.reverse_append, ih, wpow_left]

structure Morph (α M : Type) (m : Mon M) where
  f : List α → M
  nil : f [] = m.one
  append : ∀ x y, f (x++y) = m.mul (f x) (f y)

theorem map_wpow {α M : Type} {m : Mon M} (h : Morph α M m) (w : List α) (n : Nat) :
    h.f (wpow w n) = pow m (h.f w) n := by
  induction n with
  | zero => exact h.nil
  | succ n ih => rw [wpow_succ, h.append, ih]; rfl

def idem {M : Type} (m : Mon M) (e : M) : Prop := m.mul e e = e

theorem square_idem {M : Type} (m : Mon M) (t : M)
    (h : m.mul (m.mul t t) t = m.mul t t) : idem m (m.mul t t) := by
  unfold idem
  rw [← m.assoc, h, h]

def joined {α : Type} (x w u v y : List α) (r0 r1 r2 : Nat) : List α :=
  x ++ wpow w r0 ++ u ++ wpow w r1 ++ v ++ wpow w r2 ++ y

inductive Swap {α M : Type} {m : Mon M} (h : Morph α M m) (L : Nat) : List α → List α → Prop
  | mk (x w u v y : List α) (r0 r1 r2 : Nat)
       (hr0 : L ≤ r0) (hr1 : L ≤ r1) (hr2 : L ≤ r2)
       (hu : h.f u = h.f w) (hv : h.f v = h.f w) (he : idem m (h.f w)) :
       Swap h L (joined x w u v y r0 r1 r2) (joined x w v u y r0 r1 r2)

inductive Chain {α M : Type} {m : Mon M} (h : Morph α M m) (L : Nat) : List α → List α → Prop
  | refl (x : List α) : Chain h L x x
  | step {x y z : List α} : Swap h L x y → Chain h L y z → Chain h L x z

theorem chain_single {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat} {x y : List α}
    (hs : Swap h L x y) : Chain h L x y := .step hs (.refl y)

theorem chain_trans {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat} {x y z : List α}
    (hxy : Chain h L x y) (hyz : Chain h L y z) : Chain h L x z := by
  induction hxy with
  | refl => exact hyz
  | step hs _ ih => exact .step hs (ih hyz)

theorem swap_count {α M : Type} [BEq α] {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hs : Swap h L x y) (a : α) : x.count a = y.count a := by
  cases hs
  simp only [joined, List.count_append]
  omega

theorem chain_count {α M : Type} [BEq α] {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hc : Chain h L x y) (a : α) : x.count a = y.count a := by
  induction hc with
  | refl => rfl
  | step hs _ ih => exact (swap_count hs a).trans ih

theorem swap_length {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hs : Swap h L x y) : x.length = y.length := by
  cases hs
  simp only [joined, List.length_append]
  omega

theorem chain_length {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hc : Chain h L x y) : x.length = y.length := by
  induction hc with
  | refl => rfl
  | step hs _ ih => exact (swap_length hs).trans ih

theorem swap_context {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hs : Swap h L x y) (p q : List α) :
    Swap h L (p++x++q) (p++y++q) := by
  cases hs with
  | mk x w u v y r0 r1 r2 hr0 hr1 hr2 hu hv he =>
    simpa only [joined, List.append_assoc] using
      (Swap.mk (h:=h) (L:=L) (p++x) w u v (y++q) r0 r1 r2 hr0 hr1 hr2 hu hv he)

theorem chain_context {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hc : Chain h L x y) (p q : List α) :
    Chain h L (p++x++q) (p++y++q) := by
  induction hc with
  | refl => exact .refl _
  | step hs _ ih => exact .step (swap_context hs p q) ih

theorem chain_copy {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    {x y : List α} (hc : Chain h L x y) (letters : List α) :
    Chain h L (letters.flatMap fun a => a :: x) (letters.flatMap fun a => a :: y) := by
  induction letters with
  | nil => exact .refl []
  | cons a as ih =>
    simp only [List.flatMap_cons, List.cons_append]
    have h1 := chain_context hc [a] (as.flatMap fun a => a :: x)
    have h2 := chain_context ih (a::y) []
    simp only [List.singleton_append, List.append_nil] at h1 h2
    exact chain_trans h1 h2

theorem chain_pullback {α β M N : Type} {m : Mon M} {n : Mon N}
    {h : Morph α M m} {j : Morph β N n} {K L : Nat} (G : List α → List β)
    (stepPull : ∀ {x y}, Swap h K x y → Chain j L (G x) (G y))
    {x y : List α} (hc : Chain h K x y) : Chain j L (G x) (G y) := by
  induction hc with
  | refl => exact .refl _
  | step hs _ ih => exact chain_trans (stepPull hs) ih

-- Boolean alphabet: false = a, true = b.
def ca (x : List Bool) : Nat := x.count false
def cb (x : List Bool) : Nat := x.count true
def inv : List Bool → Nat
  | [] => 0
  | false::xs => cb xs + inv xs
  | true::xs => inv xs

@[simp] theorem ca_append (x y : List Bool) : ca (x++y) = ca x + ca y := List.count_append
@[simp] theorem cb_append (x y : List Bool) : cb (x++y) = cb x + cb y := List.count_append

@[simp] theorem ca_wpow (w : List Bool) (n : Nat) : ca (wpow w n) = n * ca w := by
  induction n with
  | zero => simp [ca]
  | succ n ih => rw [wpow_succ, ca_append, ih, Nat.succ_mul]

@[simp] theorem cb_wpow (w : List Bool) (n : Nat) : cb (wpow w n) = n * cb w := by
  induction n with
  | zero => simp [cb]
  | succ n ih => rw [wpow_succ, cb_append, ih, Nat.succ_mul]

theorem inv_append (x y : List Bool) : inv (x++y) = inv x + inv y + ca x * cb y := by
  induction x with
  | nil => simp [inv, ca]
  | cons b x ih =>
    cases b
    · simp [inv, ca, cb, ih, List.count_append, Nat.add_mul]
      omega
    · simp [inv, ca, ih]

theorem inv_swap_difference (w u v : List Bool) (n r : Nat)
    (hwa : ca w = n) (hwb : cb w = n)
    (hua : ca u = 2*n) (hub : cb u = n)
    (hva : ca v = n) (hvb : cb v = 2*n) :
    inv (u ++ wpow w r ++ v) = inv (v ++ wpow w r ++ u) + (2*r+3)*(n*n) := by
  simp only [inv_append, ca_append, ca_wpow, cb_wpow, hwa, hwb, hua, hub, hva, hvb]
  simp only [Nat.add_mul]
  rw [show 2*n*(r*n) = 2*(r*(n*n)) by ac_rfl]
  rw [show r*n*(2*n) = 2*(r*(n*n)) by ac_rfl]
  rw [show 2*n*(2*n) = 4*(n*n) by
    rw [show 2*n*(2*n) = (2*2)*(n*n) by ac_rfl]]
  rw [show n*(r*n) = r*(n*n) by ac_rfl]
  rw [show r*n*n = r*(n*n) by ac_rfl]
  rw [show 2*r*(n*n) = 2*(r*(n*n)) by ac_rfl]
  omega


-- Existence of idempotent powers: all finiteness is explicit enumeration.
@[simp] theorem pow_zero {M : Type} (m : Mon M) (x : M) : pow m x 0 = m.one := rfl
@[simp] theorem pow_succ {M : Type} (m : Mon M) (x : M) (n : Nat) :
    pow m x (n+1) = m.mul (pow m x n) x := rfl
@[simp] theorem pow_one {M : Type} (m : Mon M) (x : M) : pow m x 1 = x := m.one_mul x

theorem pow_add {M : Type} (m : Mon M) (x : M) (n k : Nat) :
    pow m x (n+k) = m.mul (pow m x n) (pow m x k) := by
  induction k with
  | zero => simp [m.mul_one]
  | succ k ih => rw [Nat.add_succ, pow_succ, pow_succ, ih, m.assoc]

theorem pow_mul {M : Type} (m : Mon M) (x : M) (n k : Nat) :
    pow m x (n*k) = pow m (pow m x n) k := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.mul_succ, pow_add, ih, pow_succ]

theorem idem_pow_pos {M : Type} (m : Mon M) (e : M) (he : idem m e)
    (k : Nat) (hk : k > 0) : pow m e k = e := by
  cases k with
  | zero => omega
  | succ k =>
    induction k with
    | zero => exact pow_one m e
    | succ k ih => rw [pow_succ, ih (by omega)]; exact he

theorem repeated_pow {M : Type} (m : Mon M) (x : M) (enum : List M)
    (covers : ∀ v, v ∈ enum) : ∃ i j : Nat, i < j ∧ pow m x i = pow m x j := by
  classical
  by_cases h : ∃ i j : Nat, i < j ∧ pow m x i = pow m x j
  · exact h
  · exfalso
    let l := (List.range (enum.length+1)).map (pow m x)
    have hl : l.length = enum.length + 1 := by simp [l]
    have nd : l.Nodup := by
      apply List.nodup_iff_eq_of_getElem_eq.mpr
      intro i j hi hj heq
      have ee : pow m x i = pow m x j := by simpa [l] using heq
      by_cases hij : i < j
      · exact False.elim (h ⟨i,j,hij,ee⟩)
      · by_cases hji : j < i
        · exact False.elim (h ⟨j,i,hji,ee.symm⟩)
        · omega
    have bound := nd.length_le_of_subset (l₂ := enum) (fun {a} _ => covers a)
    omega

theorem idempotent_power {M : Type} (m : Mon M) (x : M) (enum : List M)
    (covers : ∀ v, v ∈ enum) : ∃ p : Nat, p > 0 ∧ idem m (pow m x p) := by
  obtain ⟨i,j,hij,heq⟩ := repeated_pow m x enum covers
  let d := j-i
  have hd : d > 0 := by omega
  have hper : ∀ n : Nat, i ≤ n → pow m x (n+d) = pow m x n := by
    intro n hn
    have h1 : n+d = j+(n-i) := by omega
    have h2 : n = i+(n-i) := by omega
    calc
      pow m x (n+d) = m.mul (pow m x j) (pow m x (n-i)) := by rw [h1,pow_add]
      _ = m.mul (pow m x i) (pow m x (n-i)) := by rw [heq]
      _ = pow m x n := by rw [← pow_add]; congr 1; omega
  let p := (i+1)*d
  have hp : p > 0 := Nat.mul_pos (by omega) hd
  have hip : i ≤ p := by
    have hh := Nat.le_mul_of_pos_right (i+1) hd
    omega
  have hmany : ∀ k : Nat, pow m x (p+k*d) = pow m x p := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc, hper _ (by omega), ih]
  refine ⟨p,hp,?_⟩
  unfold idem
  rw [← pow_add]
  exact hmany (i+1)

theorem common_idempotent_power {M : Type} (m : Mon M) (a b : M)
    (enum : List M) (covers : ∀ v, v ∈ enum) :
    ∃ p : Nat, p > 0 ∧ idem m (pow m a p) ∧ idem m (pow m b p) := by
  obtain ⟨pa,hpa,ha⟩ := idempotent_power m a enum covers
  obtain ⟨pb,hpb,hb⟩ := idempotent_power m b enum covers
  refine ⟨pa*pb,Nat.mul_pos hpa hpb,?_,?_⟩
  · rwa [pow_mul, idem_pow_pos m _ ha pb hpb]
  · rwa [Nat.mul_comm, pow_mul, idem_pow_pos m _ hb pa hpa]


-- Context cancellation and explicit separating words.
theorem inv_context_add (x y p q : List Bool) (k : Nat)
    (ha : ca x = ca y) (hb : cb x = cb y) (hi : inv x = inv y + k) :
    inv (p++x++q) = inv (p++y++q) + k := by
  simp only [inv_append, ca_append, ha, hb, hi]
  omega

theorem joined_factor {α : Type} (x w u v y : List α) (r0 r1 r2 : Nat) :
    joined x w u v y r0 r1 r2 =
      (x++wpow w r0) ++ (u++wpow w r1++v) ++ (wpow w r2++y) := by
  simp only [joined, List.append_assoc]

theorem joined_inv_difference (x w u v y : List Bool) (n r0 r1 r2 : Nat)
    (hwa : ca w = n) (hwb : cb w = n)
    (hua : ca u = 2*n) (hub : cb u = n)
    (hva : ca v = n) (hvb : cb v = 2*n) :
    inv (joined x w u v y r0 r1 r2) =
      inv (joined x w v u y r0 r1 r2) + (2*r1+3)*(n*n) := by
  rw [joined_factor, joined_factor]
  apply inv_context_add
  · simp only [ca_append]; omega
  · simp only [cb_append]; omega
  · exact inv_swap_difference w u v n r1 hwa hwb hua hub hva hvb

theorem finite_monoid_separating_swap {M : Type} {m : Mon M}
    (h : Morph Bool M m) (enum : List M) (covers : ∀ v, v ∈ enum) (L : Nat) :
    ∃ z z' : List Bool, Swap h L z z' ∧ inv z > inv z' := by
  obtain ⟨p,hp,ha,hb⟩ := common_idempotent_power m (h.f [false]) (h.f [true]) enum covers
  let a := wpow [false] p
  let b := wpow [true] p
  have haa : idem m (h.f a) := by simpa [a,map_wpow] using ha
  have hbb : idem m (h.f b) := by simpa [b,map_wpow] using hb
  obtain ⟨q,hq,he⟩ := idempotent_power m (h.f (a++b)) enum covers
  let w := wpow (a++b) q
  let u := wpow (a++a++b) q
  let v := wpow (a++b++b) q
  have hwu : h.f u = h.f w := by
    simp only [u,w,map_wpow,h.append]
    rw [haa]
  have hwv : h.f v = h.f w := by
    simp only [v,w,map_wpow,h.append,m.assoc]
    rw [hbb]
  have hwe : idem m (h.f w) := by simpa [w,map_wpow] using he
  have caa : ca a = p := by simp only [a, ca_wpow]; simp [ca]
  have cab : ca b = 0 := by simp only [b, ca_wpow]; simp [ca]
  have cba : cb a = 0 := by simp only [a, cb_wpow]; simp [cb]
  have cbb : cb b = p := by simp only [b, cb_wpow]; simp [cb]
  let n := q*p
  have hwa : ca w = n := by simp [w,n,caa,cab]
  have hwb : cb w = n := by simp [w,n,cba,cbb]
  have hua : ca u = 2*n := by simp [u,n,caa,cab,Nat.mul_add,Nat.two_mul]
  have hub : cb u = n := by simp [u,n,cba,cbb]
  have hva : ca v = n := by simp [v,n,caa,cab]
  have hvb : cb v = 2*n := by simp [v,n,cba,cbb,Nat.mul_add,Nat.two_mul]
  refine ⟨joined [] w u v [] L L L, joined [] w v u [] L L L, ?_, ?_⟩
  · exact .mk [] w u v [] L L L (by omega) (by omega) (by omega) hwu hwv hwe
  · rw [joined_inv_difference [] w u v [] n L L L hwa hwb hua hub hva hvb]
    have hn : n > 0 := Nat.mul_pos hq hp
    have hpos : (2*L+3)*(n*n) > 0 := Nat.mul_pos (by omega) (Nat.mul_pos hn hn)
    omega

-- A full necessary-condition contradiction with a finite buffered invariant.
theorem pair_count_no_finite_buffer_invariant {M : Type} {m : Mon M}
    (h : Morph Bool M m) (enum : List M) (covers : ∀ v, v ∈ enum) (L : Nat) :
    ¬ (∀ z z' : List Bool, Chain h L z z' → inv z = inv z') := by
  intro hInv
  obtain ⟨z,z',hs,hgt⟩ := finite_monoid_separating_swap h enum covers L
  have heq := hInv z z' (chain_single hs)
  omega


-- Rebuffering after cyclic separator cuts, including odd middle exponents.
theorem joined_rebuffer_even {α : Type} (x w u v y : List α)
    (r0 r1 r2 s0 s2 : Nat) :
    joined x w u v y (s0+2*r0) (2*r1) (2*r2+s2) =
      joined (x++wpow w s0) (w++w) u v (wpow w s2++y) r0 r1 r2 := by
  simp only [joined, wpow_double, wpow_add, List.append_assoc]

theorem joined_rebuffer_odd {α : Type} (x w u v y : List α)
    (r0 r1 r2 : Nat) :
    joined x w u v y r0 (r1+1) (r2+1) =
      joined x w (u++w) (v++w) y r0 r1 r2 := by
  simp only [joined, wpow_left, List.append_assoc]

theorem rebuffer_even {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    (x w u v y : List α) (r0 r1 r2 s0 s2 : Nat)
    (hr0 : L ≤ r0) (hr1 : L ≤ r1) (hr2 : L ≤ r2)
    (hu : h.f u = m.mul (h.f w) (h.f w))
    (hv : h.f v = m.mul (h.f w) (h.f w))
    (ht : m.mul (m.mul (h.f w) (h.f w)) (h.f w) = m.mul (h.f w) (h.f w)) :
    Swap h L
      (joined x w u v y (s0+2*r0) (2*r1) (2*r2+s2))
      (joined x w v u y (s0+2*r0) (2*r1) (2*r2+s2)) := by
  rw [joined_rebuffer_even, joined_rebuffer_even]
  apply Swap.mk _ _ _ _ _ _ _ _ hr0 hr1 hr2
  · rwa [h.append]
  · rwa [h.append]
  · rw [h.append]; exact square_idem m (h.f w) ht

theorem rebuffer {α M : Type} {m : Mon M} {h : Morph α M m} {L : Nat}
    (x w u v y : List α) (r0 r1 r2 : Nat)
    (hr0 : 2*L+1 ≤ r0) (hr1 : 2*L+1 ≤ r1) (hr2 : 2*L+1 ≤ r2)
    (hu : h.f u = m.mul (h.f w) (h.f w))
    (hv : h.f v = m.mul (h.f w) (h.f w))
    (ht : m.mul (m.mul (h.f w) (h.f w)) (h.f w) = m.mul (h.f w) (h.f w)) :
    Swap h L (joined x w u v y r0 r1 r2) (joined x w v u y r0 r1 r2) := by
  have hd0 := Nat.div_add_mod r0 2
  have hd1 := Nat.div_add_mod r1 2
  rcases Nat.mod_two_eq_zero_or_one r1 with hm | hm
  · have hd2 := Nat.div_add_mod r2 2
    have H := rebuffer_even (h:=h) (L:=L) x w u v y
      (r0/2) (r1/2) (r2/2) (r0%2) (r2%2) (by omega) (by omega) (by omega) hu hv ht
    rw [show r0%2+2*(r0/2)=r0 by omega, show 2*(r1/2)=r1 by omega,
      show 2*(r2/2)+r2%2=r2 by omega] at H
    exact H
  · have hU : h.f (u++w) = m.mul (h.f w) (h.f w) := by rw [h.append,hu,ht]
    have hV : h.f (v++w) = m.mul (h.f w) (h.f w) := by rw [h.append,hv,ht]
    have hd2 := Nat.div_add_mod (r2-1) 2
    have H := rebuffer_even (h:=h) (L:=L) x w (u++w) (v++w) y
      (r0/2) (r1/2) ((r2-1)/2) (r0%2) ((r2-1)%2)
      (by omega) (by omega) (by omega) hU hV ht
    rw [show r0%2+2*(r0/2)=r0 by omega, show 2*(r1/2)=r1-1 by omega,
      show 2*((r2-1)/2)+(r2-1)%2=r2-1 by omega] at H
    rw [← joined_rebuffer_odd, ← joined_rebuffer_odd,
      show r1-1+1=r1 by omega, show r2-1+1=r2 by omega] at H
    exact H

-- Rotation identity for a buffer cut at a separator.
theorem wpow_rotate {α : Type} (p s : List α) (r : Nat) :
    wpow (p++s) (r+1) = p ++ wpow (s++p) r ++ s := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [wpow_succ, ih, wpow_succ]
    simp only [List.append_assoc]

theorem joined_rotate {α : Type} (x p s u v y : List α) (r0 r1 r2 : Nat) :
    joined x (p++s) u v y (r0+1) (r1+1) (r2+1) =
      joined (x++p) (s++p) (s++u++p) (s++v++p) (s++y) r0 r1 r2 := by
  simp only [joined, wpow_rotate, List.append_assoc]

-- An abstract cut-compatible generator sends cyclic-buffer swaps to rebuffered swaps.
theorem map_wpow_cut {α β : Type} (G : List α → List β) (w : List α)
    (hcut : ∀ x, G (w++x) = G w ++ G x) (hnil : G [] = []) (n : Nat) :
    G (wpow w n) = wpow (G w) n := by
  induction n with
  | zero => simp [hnil]
  | succ n ih => rw [wpow_left, hcut, ih, wpow_left]

theorem map_wpow_cut_context {α β : Type} (G : List α → List β) (w : List α)
    (hcut : ∀ x, G (w++x) = G w ++ G x) (n : Nat) (y : List α) :
    G (wpow w n++y) = wpow (G w) n ++ G y := by
  induction n with
  | zero => simp
  | succ n ih => rw [wpow_left, List.append_assoc, hcut, ih, wpow_left, List.append_assoc]

theorem joined_cut {α β : Type} (G : List α → List β) (x w u v y : List α)
    (hx : ∀ z, G (x++z) = G x ++ G z)
    (hw : ∀ z, G (w++z) = G w ++ G z)
    (hu : ∀ z, G (u++z) = G u ++ G z)
    (hv : ∀ z, G (v++z) = G v ++ G z)
    (r0 r1 r2 : Nat) :
    G (joined x w u v y r0 r1 r2) =
      joined (G x) (G w) (G u) (G v) (G y) r0 r1 r2 := by
  simp only [joined, List.append_assoc, hx]
  rw [map_wpow_cut_context G w hw, hu, map_wpow_cut_context G w hw,
    hv,map_wpow_cut_context G w hw]


-- The cyclic-buffer type equations, proved from a finite profile refining h ∘ G.
theorem cyclic_profile_pullback {α β M N : Type} {m : Mon M} {n : Mon N}
    (h : Morph β M m) (j : Morph α N n) (G : List α → List β)
    (profile : ∀ a b, j.f a = j.f b → h.f (G a) = h.f (G b))
    (x p s u v y : List α)
    (hcut : ∀ z t, G (z++p++t) = G (z++p) ++ G t)
    (hu : j.f u = j.f (p++s)) (hv : j.f v = j.f (p++s))
    (he : idem n (j.f (p++s))) (L r0 r1 r2 : Nat)
    (hr0 : 2*L+1 ≤ r0) (hr1 : 2*L+1 ≤ r1) (hr2 : 2*L+1 ≤ r2) :
    Swap h L
      (G (joined x (p++s) u v y (r0+1) (r1+1) (r2+1)))
      (G (joined x (p++s) v u y (r0+1) (r1+1) (r2+1))) := by
  let w := s++p
  let t := h.f (G w)
  have huw : j.f (s++u++p) = j.f (w++w) := by
    simp only [w, List.append_assoc, j.append]
    rw [hu,j.append,n.assoc]
  have hvw : j.f (s++v++p) = j.f (w++w) := by
    simp only [w, List.append_assoc, j.append]
    rw [hv,j.append,n.assoc]
  have htt : j.f (w++w++w) = j.f (w++w) := by
    have H := congrArg (fun z => n.mul (j.f s) (n.mul z (j.f p))) he
    simp only [j.append] at H
    simp only [w, j.append, n.assoc] at H ⊢
    exact H
  have huu : h.f (G (s++u++p)) = m.mul t t := by
    rw [profile _ _ huw]
    change h.f (G ((s++p)++w)) = _
    rw [hcut, h.append]
  have hvv : h.f (G (s++v++p)) = m.mul t t := by
    rw [profile _ _ hvw]
    change h.f (G ((s++p)++w)) = _
    rw [hcut, h.append]
  have htt : m.mul (m.mul t t) t = m.mul t t := by
    have H := profile _ _ htt
    change h.f (G (((s++p)++w)++w)) = h.f (G ((s++p)++w)) at H
    rw [List.append_assoc,hcut,hcut,h.append,h.append] at H
    rw [m.assoc]
    exact H
  rw [joined_rotate,joined_rotate]
  rw [joined_cut G _ _ _ _ _ (hcut x) (hcut s) (hcut (s++u)) (hcut (s++v)),
      joined_cut G _ _ _ _ _ (hcut x) (hcut s) (hcut (s++v)) (hcut (s++u))]
  exact rebuffer _ _ _ _ _ _ _ _ hr0 hr1 hr2 huu hvv htt


-- Two-sided finite-state local output profiles (rational-transducer model).
structure Machine (α β Q R : Type) where
  back : α → R → R
  next : α → Q → R → Q
  emit : α → Q → R → List β
  initial : R → Q
  preout : R → List β
  finish : Q → List β
  endR : R

variable {α β Q R M : Type}

def right (t : Machine α β Q R) : List α → R → R
  | [], r => r
  | a::w, r => t.back a (right t w r)

def run (t : Machine α β Q R) : List α → Q → R → Q × List β
  | [], q, _ => (q, [])
  | a::w, q, r =>
    let rr := right t w r
    let qr := t.next a q rr
    let v := run t w qr r
    (v.1, t.emit a q rr ++ v.2)

def output (t : Machine α β Q R) (w : List α) : List β :=
  let r := right t w t.endR
  let v := run t w (t.initial r) t.endR
  t.preout r ++ v.2 ++ t.finish v.1

@[simp] theorem right_nil (t : Machine α β Q R) (r : R) : right t [] r = r := rfl
@[simp] theorem run_nil (t : Machine α β Q R) (q : Q) (r : R) : run t [] q r = (q, []) := rfl

theorem right_append (t : Machine α β Q R) (x y : List α) (r : R) :
    right t (x++y) r = right t x (right t y r) := by
  induction x with
  | nil => rfl
  | cons a xs ih => simp only [List.cons_append, right, ih]

theorem run_append (t : Machine α β Q R) (x y : List α) (q : Q) (r : R) :
    run t (x++y) q r =
      let v := run t x q (right t y r)
      let w := run t y v.1 r
      (w.1,v.2++w.2) := by
  induction x generalizing q with
  | nil => simp
  | cons a xs ih =>
    simp only [List.cons_append, run, right_append, ih, List.append_assoc]

structure Profile (Q R M : Type) where
  b : R → R
  s : Q → R → Q
  o : Q → R → M

def pOne (m : Mon M) : Profile Q R M where
  b := id
  s := fun q _ => q
  o := fun _ _ => m.one

def pMul (m : Mon M) (x y : Profile Q R M) : Profile Q R M where
  b := fun r => x.b (y.b r)
  s := fun q r => y.s (x.s q (y.b r)) r
  o := fun q r => m.mul (x.o q (y.b r)) (y.o (x.s q (y.b r)) r)

@[ext] theorem Profile.extensional {x y : Profile Q R M}
    (hb : ∀ r, x.b r = y.b r) (hs : ∀ q r, x.s q r = y.s q r)
    (ho : ∀ q r, x.o q r = y.o q r) : x = y := by
  cases x; cases y
  congr
  · funext r; exact hb r
  · funext q r; exact hs q r
  · funext q r; exact ho q r

def profMon (m : Mon M) : Mon (Profile Q R M) where
  one := pOne m
  mul := pMul m
  one_mul := by intro x; ext <;> simp [pOne,pMul,m.one_mul]
  mul_one := by intro x; ext <;> simp [pOne,pMul,m.mul_one]
  assoc := by intro x y z; ext <;> simp [pMul,m.assoc]

def profile (t : Machine α β Q R) (m : Mon M) (h : Morph β M m) (x : List α) : Profile Q R M where
  b := right t x
  s := fun q r => (run t x q r).1
  o := fun q r => h.f (run t x q r).2

def profMorph (t : Machine α β Q R) (m : Mon M) (h : Morph β M m) :
    Morph α (Profile Q R M) (profMon m) where
  f := profile t m h
  nil := by ext <;> simp [profile,profMon,pOne,h.nil]
  append := by
    intro x y; ext
    · simp [profile,profMon,pMul,right_append]
    · simp [profile,profMon,pMul,run_append]
    · simp [profile,profMon,pMul,run_append,h.append]


-- A stable fragment is entered and left at the same left/right boundary states.
def Stable (t : Machine α β Q R) (q : Q) (r : R) (w : List α) : Prop :=
  right t w r = r ∧ (run t w q r).1 = q

theorem stable_nil (t : Machine α β Q R) (q : Q) (r : R) : Stable t q r [] := by
  simp [Stable]

theorem stable_append (t : Machine α β Q R) (q : Q) (r : R) (x y : List α)
    (hx : Stable t q r x) (hy : Stable t q r y) : Stable t q r (x++y) := by
  rcases hx with ⟨hxb,hxs⟩
  rcases hy with ⟨hyb,hys⟩
  simp [Stable,right_append,run_append,hxb,hxs,hyb,hys]

theorem stable_output_append (t : Machine α β Q R) (q : Q) (r : R) (x y : List α)
    (hx : Stable t q r x) (hy : Stable t q r y) :
    (run t (x++y) q r).2 = (run t x q r).2 ++ (run t y q r).2 := by
  rcases hx with ⟨_,hxs⟩
  rcases hy with ⟨hyb,_⟩
  simp [run_append,hyb,hxs]

theorem stable_wpow (t : Machine α β Q R) (q : Q) (r : R) (w : List α)
    (hw : Stable t q r w) (k : Nat) : Stable t q r (wpow w k) := by
  induction k with
  | zero => exact stable_nil t q r
  | succ k ih => rw [wpow_succ]; exact stable_append t q r _ _ ih hw

theorem stable_wpow_output (t : Machine α β Q R) (q : Q) (r : R) (w : List α)
    (hw : Stable t q r w) (k : Nat) :
    (run t (wpow w k) q r).2 = wpow (run t w q r).2 k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [wpow_succ,stable_output_append t q r _ _ (stable_wpow t q r w hw k) hw,ih,wpow_succ]

theorem stable_joined (t : Machine α β Q R) (q : Q) (r : R) (w u v : List α)
    (hw : Stable t q r w) (hu : Stable t q r u) (hv : Stable t q r v)
    (r0 r1 r2 : Nat) : Stable t q r (joined [] w u v [] r0 r1 r2) := by
  simp only [joined, List.nil_append, List.append_nil]
  apply stable_append
  · apply stable_append
    · apply stable_append
      · apply stable_append
        · exact stable_wpow t q r w hw r0
        · exact hu
      · exact stable_wpow t q r w hw r1
    · exact hv
  · exact stable_wpow t q r w hw r2

theorem stable_joined_output (t : Machine α β Q R) (q : Q) (r : R) (w u v : List α)
    (hw : Stable t q r w) (hu : Stable t q r u) (hv : Stable t q r v)
    (r0 r1 r2 : Nat) :
    (run t (joined [] w u v [] r0 r1 r2) q r).2 =
      joined [] (run t w q r).2 (run t u q r).2 (run t v q r).2 [] r0 r1 r2 := by
  have hw0 := stable_wpow t q r w hw r0
  have hw1 := stable_wpow t q r w hw r1
  have hw2 := stable_wpow t q r w hw r2
  have h1 := stable_append t q r _ _ hw0 hu
  have h2 := stable_append t q r _ _ h1 hw1
  have h3 := stable_append t q r _ _ h2 hv
  simp only [joined,List.nil_append,List.append_nil]
  rw [stable_output_append t q r _ _ h3 hw2,
      stable_output_append t q r _ _ h2 hv,
      stable_output_append t q r _ _ h1 hw1,
      stable_output_append t q r _ _ hw0 hu,
      stable_wpow_output t q r w hw r0,stable_wpow_output t q r w hw r1,
      stable_wpow_output t q r w hw r2]

-- The output of a stable middle segment can be isolated with fixed exterior context.
theorem output_stable_middle (t : Machine α β Q R) (x w v y : List α)
    (r : R) (q : Q)
    (hr : right t (w++y) t.endR = r)
    (hq : (run t (x++w) (t.initial (right t (x++w) r)) r).1 = q)
    (hv : Stable t q r v) :
    output t (x++w++v++w++y) =
      (t.preout (right t (x++w) r) ++
        (run t (x++w) (t.initial (right t (x++w) r)) r).2) ++
      (run t v q r).2 ++
      ((run t (w++y) q t.endR).2 ++ t.finish (run t (w++y) q t.endR).1) := by
  rcases hv with ⟨hvb,hvs⟩
  rw [show x++w++v++w++y = (x++w)++(v++(w++y)) by simp only [List.append_assoc]]
  unfold output
  have hrall : right t (v++(w++y)) t.endR = r := by rw [right_append,hr,hvb]
  simp only [right_append t (x++w) (v++(w++y)),hrall]
  simp only [run_append t (x++w) (v++(w++y)),hrall,hq,run_append t v (w++y),hr,hvs]
  simp only [List.append_assoc]

theorem joined_trim {α : Type} (x w u v y : List α) (r0 r1 r2 : Nat) :
    joined x w u v y (r0+1) r1 (r2+1) =
      x++w++(joined [] w u v [] r0 r1 r2)++w++y := by
  simp only [joined,List.nil_append,List.append_nil]
  rw [wpow_left,wpow_succ]
  simp only [List.append_assoc]

theorem local_profile_buffered_swap (t : Machine α β Q R) (m : Mon M) (h : Morph β M m)
    (x w u v y : List α) (L r0 r1 r2 : Nat)
    (hr0 : L ≤ r0) (hr1 : L ≤ r1) (hr2 : L ≤ r2)
    (hu : profile t m h u = profile t m h w) (hv : profile t m h v = profile t m h w)
    (he : idem (profMon m) (profile t m h w)) :
    Swap h L
      (output t (joined x w u v y (r0+1) r1 (r2+1)))
      (output t (joined x w v u y (r0+1) r1 (r2+1))) := by
  let rY := right t y t.endR
  let r := right t w rY
  have hb (rr : R) : right t w (right t w rr) = right t w rr :=
    congrArg (fun p : Profile Q R M => p.b rr) he
  have hstate (qq : Q) (rr : R) :
      (run t w (run t w qq (right t w rr)).1 rr).1 = (run t w qq rr).1 :=
    congrArg (fun p : Profile Q R M => p.s qq rr) he
  have hOut (qq : Q) (rr : R) :
      m.mul (h.f (run t w qq (right t w rr)).2)
        (h.f (run t w (run t w qq (right t w rr)).1 rr).2) = h.f (run t w qq rr).2 :=
    congrArg (fun p : Profile Q R M => p.o qq rr) he
  have hbr : right t w r = r := hb rY
  let q0 := (run t x (t.initial (right t (x++w) r)) r).1
  let q := (run t w q0 r).1
  have hqr : (run t w q r).1 = q := by
    have H := hstate q0 r
    rw [hbr] at H
    exact H
  have hwS : Stable t q r w := ⟨hbr,hqr⟩
  have huS : Stable t q r u := by
    constructor
    · exact (congrArg (fun p : Profile Q R M => p.b r) hu).trans hbr
    · exact (congrArg (fun p : Profile Q R M => p.s q r) hu).trans hqr
  have hvS : Stable t q r v := by
    constructor
    · exact (congrArg (fun p : Profile Q R M => p.b r) hv).trans hbr
    · exact (congrArg (fun p : Profile Q R M => p.s q r) hv).trans hqr
  have hr : right t (w++y) t.endR = r := right_append t w y t.endR
  have hq : (run t (x++w) (t.initial (right t (x++w) r)) r).1 = q := by
    rw [run_append,hbr]
  have huw : h.f (run t u q r).2 = h.f (run t w q r).2 :=
    congrArg (fun p : Profile Q R M => p.o q r) hu
  have hvw : h.f (run t v q r).2 = h.f (run t w q r).2 :=
    congrArg (fun p : Profile Q R M => p.o q r) hv
  have hww : idem m (h.f (run t w q r).2) := by
    have H := hOut q r
    rw [hbr,hqr] at H
    exact H
  rw [joined_trim,joined_trim]
  rw [output_stable_middle t _ _ _ _ r q hr hq (stable_joined t q r w u v hwS huS hvS r0 r1 r2),
      output_stable_middle t _ _ _ _ r q hr hq (stable_joined t q r w v u hwS hvS huS r0 r1 r2)]
  rw [stable_joined_output t q r w u v hwS huS hvS,
      stable_joined_output t q r w v u hwS hvS huS]
  exact swap_context (Swap.mk [] (run t w q r).2 (run t u q r).2 (run t v q r).2 []
      r0 r1 r2 hr0 hr1 hr2 huw hvw hww) _ _


-- Explicit enumeration of all functions between two finite types.
def fnList {A B : Type} [DecidableEq A] (keys : List A) (vals : List B) (d : B) :
    List (A → B) :=
  match keys with
  | [] => [fun _ => d]
  | k::ks => (fnList ks vals d).flatMap fun f => vals.map fun b => fun x => if x=k then b else f x

theorem fnList_covers_keys {A B : Type} [DecidableEq A] (keys : List A) (vals : List B)
    (covers : ∀ b, b ∈ vals) (d : B) (f : A → B) :
    ∃ g ∈ fnList keys vals d, ∀ k ∈ keys, g k = f k := by
  induction keys with
  | nil => exact ⟨fun _ => d, by simp [fnList], by simp⟩
  | cons k ks ih =>
    obtain ⟨g,hg,hmatch⟩ := ih
    let g' := fun x => if x=k then f k else g x
    refine ⟨g',?_,?_⟩
    · apply List.mem_flatMap.mpr
      refine ⟨g,hg,?_⟩
      apply List.mem_map.mpr
      exact ⟨f k,covers (f k),rfl⟩
    · intro a ha
      by_cases e : a=k
      · subst a; simp [g']
      · have hk : a∈ks := by simpa [e] using ha
        simp [g',e,hmatch a hk]

theorem fnList_covers {A B : Type} [DecidableEq A] (keys : List A) (vals : List B)
    (kcover : ∀ a, a ∈ keys) (vcover : ∀ b, b ∈ vals) (d : B) :
    ∀ f : A→B, f ∈ fnList keys vals d := by
  intro f
  obtain ⟨g,hg,hmatch⟩ := fnList_covers_keys keys vals vcover d f
  have he : g=f := funext (fun a => hmatch a (kcover a))
  rwa [he] at hg

theorem profile_finite (m : Mon M) (qs : List Q) (rs : List R) (ms : List M)
    (qcover : ∀ q, q∈qs) (rcover : ∀ r, r∈rs) (mcover : ∀ v, v∈ms)
    (q0 : Q) (r0 : R) : ∃ ps : List (Profile Q R M), ∀ p, p∈ps := by
  classical
  let bs := fnList rs rs r0
  let st := fnList qs (fnList rs qs q0) (fun _ => q0)
  let os := fnList qs (fnList rs ms m.one) (fun _ => m.one)
  let ps := bs.flatMap fun b => st.flatMap fun s => os.map fun o => Profile.mk b s o
  refine ⟨ps,?_⟩
  intro p
  cases p with
  | mk b s o =>
    apply List.mem_flatMap.mpr
    refine ⟨b,fnList_covers rs rs rcover rcover r0 b,?_⟩
    apply List.mem_flatMap.mpr
    refine ⟨s,fnList_covers qs _ qcover (fnList_covers rs qs rcover qcover q0) _ s,?_⟩
    apply List.mem_map.mpr
    exact ⟨o,fnList_covers qs _ qcover (fnList_covers rs ms rcover mcover m.one) _ o,rfl⟩

theorem local_profile_pullback (t : Machine α β Q R) (m : Mon M) (h : Morph β M m) (L : Nat)
    {x y : List α} (hs : Swap (profMorph t m h) (L+1) x y) :
    Swap h L (output t x) (output t y) := by
  cases hs with
  | mk x w u v y r0 r1 r2 hr0 hr1 hr2 hu hv he =>
    cases r0 with
    | zero => omega
    | succ r0 =>
      cases r2 with
      | zero => omega
      | succ r2 =>
        exact local_profile_buffered_swap t m h x w u v y L r0 r1 r2
          (by omega) (by omega) (by omega) hu hv he

end BufferedInterchange59

#print axioms BufferedInterchange59.chain_count
#print axioms BufferedInterchange59.chain_copy
#print axioms BufferedInterchange59.chain_pullback
#print axioms BufferedInterchange59.inv_swap_difference

#print axioms BufferedInterchange59.idempotent_power
#print axioms BufferedInterchange59.common_idempotent_power

#print axioms BufferedInterchange59.finite_monoid_separating_swap
#print axioms BufferedInterchange59.pair_count_no_finite_buffer_invariant

#print axioms BufferedInterchange59.rebuffer
#print axioms BufferedInterchange59.joined_rotate
#print axioms BufferedInterchange59.joined_cut

#print axioms BufferedInterchange59.cyclic_profile_pullback

#print axioms BufferedInterchange59.local_profile_buffered_swap

#print axioms BufferedInterchange59.profile_finite
#print axioms BufferedInterchange59.local_profile_pullback

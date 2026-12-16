import Std

namespace ResidualShadow17

def hit (l a : Nat) : Nat := if l <= a then 1 else 0

def hits (l : Nat) : List Nat -> Nat
  | [] => 0
  | a :: as => hit l a + hits l as

def overlap : List Nat -> List Nat -> Nat
  | a :: as, b :: bs => min a b + overlap as bs
  | _, _ => 0

def translate : List Nat -> List Nat -> List Nat
  | w :: ws, a :: as => (w + a) :: translate ws as
  | _, _ => []

theorem coordinate (l a b : Nat) :
    l * (hit l a + hit l b) <= min a b + l := by
  unfold hit
  split <;> split <;> simp_all
  all_goals omega

theorem intersection_bound (l : Nat) (a b : List Nat)
    (hlen : a.length = b.length) :
    l * (hits l a + hits l b) <= overlap a b + l * a.length := by
  induction a generalizing b with
  | nil =>
    cases b <;> simp_all [hits, overlap]
  | cons x xs ih =>
    cases b with
    | nil => simp at hlen
    | cons y ys =>
      have h := ih ys (by simpa using hlen)
      have hxy := coordinate l x y
      simp only [Nat.mul_add] at h hxy
      simp only [hits, overlap, List.length_cons, Nat.mul_add, Nat.mul_succ]
      omega

theorem translate_overlap (w a b : List Nat)
    (ha : w.length = a.length) (hb : w.length = b.length) :
    overlap (translate w a) (translate w b) = w.sum + overlap a b := by
  induction w generalizing a b with
  | nil =>
    cases a <;> cases b <;> simp_all [translate, overlap]
  | cons x xs ih =>
    cases a with
    | nil => simp at ha
    | cons y ys =>
      cases b with
      | nil => simp at hb
      | cons z zs =>
        have h := ih ys zs (by simpa using ha) (by simpa using hb)
        simp only [translate, overlap, List.sum_cons]
        rw [h]
        omega

theorem residual_shadow (w a b : List Nat) (l r : Nat)
    (ha : w.length = a.length) (hb : w.length = b.length)
    (hs : w.length = 6)
    (h1 : r <= hits l a) (h2 : r <= hits l b)
    (gate : 10 + l * 6 <= w.sum + l * (r + r)) :
    10 <= overlap (translate w a) (translate w b) := by
  have h := intersection_bound l a b (ha.symm.trans hb)
  have h3 := Nat.mul_le_mul_left l (Nat.add_le_add h1 h2)
  rw [← ha, hs] at h
  rw [translate_overlap w a b ha hb]
  omega

theorem shadow_families (w a b : List Nat) (s r l : Nat)
    (ha : w.length = a.length) (hb : w.length = b.length)
    (hs : w.length = 6) (hm : w.sum = s)
    (h1 : r <= hits l a) (h2 : r <= hits l b)
    (hf : (s,r,l) ∈ [(10,0,0),(8,4,1),(6,4,2),(4,4,3),(2,4,4),
      (6,5,1),(2,5,2),(0,5,3),(4,6,1),(0,6,2)]) :
    10 <= overlap (translate w a) (translate w b) := by
  apply residual_shadow w a b l r ha hb hs h1 h2
  simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at hf
  rcases hf with h|h|h|h|h|h|h|h|h|h <;> obtain ⟨rfl,rfl,rfl⟩ := h <;>
    rw [hm] <;> decide

theorem scalar_dual_contradiction (m c t : Int)
    (h1 : 19*m <= t) (h2 : t <= c) (h3 : c < 19*m) : False := by omega

#print axioms coordinate
#print axioms intersection_bound
#print axioms translate_overlap
#print axioms residual_shadow
#print axioms shadow_families
#print axioms scalar_dual_contradiction
end ResidualShadow17

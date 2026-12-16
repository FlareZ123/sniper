import Std

namespace SortedShadow77

def hit (l a : Nat) : Nat := if l <= a then 1 else 0

def hits (l : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => hit l a + hits l as

def mins : List Nat → List Nat → List Nat
  | a :: as, b :: bs => min a b :: mins as bs
  | _, _ => []

def translate : List Nat → List Nat → List Nat
  | a :: as, b :: bs => (a+b) :: translate as bs
  | _, _ => []

def layers (a : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => layers a k + hits (k+1) a

def guaranteed (p : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => guaranteed p k + (2 * hits (k+1) p - 6)

def dominates (p a : List Nat) : Prop := ∀ l, hits l p ≤ hits l a

theorem hit_intersection (l a b : Nat) :
    hit l a + hit l b ≤ hit l (min a b) + 1 := by
  unfold hit
  split <;> split <;> split <;> omega

theorem hits_intersection (l : Nat) (a b : List Nat)
    (hlen : a.length = b.length) :
    hits l a + hits l b ≤ hits l (mins a b) + a.length := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [hits, mins]
  | cons x xs ih =>
    cases b with
    | nil => simp at hlen
    | cons y ys =>
      have hh := ih ys (by simpa using hlen)
      have hc := hit_intersection l x y
      simp only [hits, mins, List.length_cons]
      omega

theorem layers_cons (x : Nat) (xs : List Nat) (k : Nat) :
    layers (x :: xs) k = min x k + layers xs k := by
  induction k with
  | zero => simp [layers]
  | succ k ih =>
    simp only [layers, hits, ih]
    unfold hit
    split <;> omega

theorem layers_le_sum (a : List Nat) (k : Nat) : layers a k ≤ a.sum := by
  induction a with
  | nil => induction k <;> simp_all [layers, hits]
  | cons x xs ih => rw [layers_cons, List.sum_cons]; omega

theorem lower_layers (p a b : List Nat) (k : Nat)
    (ha : a.length = 6) (hb : b.length = 6)
    (pa : dominates p a) (pb : dominates p b) :
    guaranteed p k ≤ layers (mins a b) k := by
  induction k with
  | zero => simp [guaranteed, layers]
  | succ k ih =>
    have h := hits_intersection (k+1) a b (ha.trans hb.symm)
    have h1 := pa (k+1)
    have h2 := pb (k+1)
    rw [ha] at h
    simp only [guaranteed, layers]
    omega

theorem translated_mins_sum (w a b : List Nat)
    (ha : w.length = a.length) (hb : w.length = b.length) :
    (mins (translate w a) (translate w b)).sum = w.sum + (mins a b).sum := by
  induction w generalizing a b with
  | nil => cases a <;> cases b <;> simp_all [translate, mins]
  | cons x xs ih =>
    cases a with
    | nil => simp at ha
    | cons y ys =>
      cases b with
      | nil => simp at hb
      | cons z zs =>
        have h := ih ys zs (by simpa using ha) (by simpa using hb)
        simp only [translate, mins, List.sum_cons]
        rw [h]
        omega

theorem sorted_shadow (p w a b : List Nat) (k : Nat)
    (ha : a.length = 6) (hb : b.length = 6) (hw : w.length = 6)
    (pa : dominates p a) (pb : dominates p b)
    (gate : 10 ≤ w.sum + guaranteed p k) :
    10 ≤ (mins (translate w a) (translate w b)).sum := by
  have h1 := lower_layers p a b k ha hb pa pb
  have h2 := layers_le_sum (mins a b) k
  rw [translated_mins_sum w a b (hw.trans ha.symm) (hw.trans hb.symm)]
  omega

def families : List (Nat × List Nat) := [
 (0,[0,1,4,4,4,4]), (0,[0,2,3,3,3,3]), (0,[1,1,3,3,3,3]), (0,[1,2,2,2,2,2]),
 (2,[0,0,4,4,4,4]), (2,[0,1,3,3,3,3]), (2,[0,2,2,2,2,2]), (2,[1,1,2,2,2,2]),
 (4,[0,0,3,3,3,3]), (4,[0,1,2,2,2,2]), (4,[1,1,1,1,1,1]),
 (6,[0,0,2,2,2,2]), (6,[0,1,1,1,1,1]), (8,[0,0,1,1,1,1]), (10,[0,0,0,0,0,0])]

theorem family_gate (s : Nat) (p : List Nat) (h : (s,p) ∈ families) :
    10 ≤ s + guaranteed p 4 := by
  simp only [families, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    obtain ⟨rfl,rfl⟩ := h <;> decide

theorem family_shadow (p w a b : List Nat) (s : Nat)
    (ha : a.length = 6) (hb : b.length = 6) (hw : w.length = 6)
    (pa : dominates p a) (pb : dominates p b)
    (hs : w.sum = s) (hf : (s,p) ∈ families) :
    10 ≤ (mins (translate w a) (translate w b)).sum := by
  apply sorted_shadow p w a b 4 ha hb hw pa pb
  rw [hs]
  exact family_gate s p hf

theorem dual (m cost total : Int) (h1 : 19*m ≤ total)
    (h2 : total ≤ cost) (h3 : cost < 19*m) : False := by omega

#print axioms hit_intersection
#print axioms hits_intersection
#print axioms layers_cons
#print axioms layers_le_sum
#print axioms lower_layers
#print axioms translated_mins_sum
#print axioms sorted_shadow
#print axioms family_gate
#print axioms family_shadow
#print axioms dual
end SortedShadow77

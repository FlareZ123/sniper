import Std.Tactic
namespace Depth4
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
abbrev Mask := BitVec 4
@[inline] def pc4 (x : Mask) : Nat :=
  (x &&& 1).toNat + ((x >>> 1) &&& 1).toNat +
  ((x >>> 2) &&& 1).toNat + ((x >>> 3) &&& 1).toNat
@[inline] def rot (x : Mask) : Mask := (x <<< 1) ||| (x >>> 3)
@[inline] def subset (x y : Mask) : Bool := x &&& ~~~y == 0
@[inline] def allowed3 (T E G f : Mask) : Mask := T &&& ~~~(f &&& E) &&& ~~~(rot (f &&& G))
@[inline] def cost (T F E G H f : Mask) : Nat :=
 if subset f F && (rot (f &&& H) &&& f == 0) then pc4 f + pc4 (allowed3 T E G f) else 0
@[inline] def cap (T F E G H : Mask) : Nat :=
  (List.range 16).foldl (fun c i => max c (cost T F E G H (BitVec.ofNat 4 i))) 0
set_option maxHeartbeats 0 in
 theorem pc_mono : ∀ x y : Fin 16, subset (BitVec.ofNat 4 x.val) (BitVec.ofNat 4 y.val) = true →
  pc4 (BitVec.ofNat 4 x.val) ≤ pc4 (BitVec.ofNat 4 y.val) := by decide
 theorem mask_pc_mono (x y : Mask) (h : subset x y = true) : pc4 x ≤ pc4 y := by
  have hxy := pc_mono x.toFin y.toFin
  change subset (BitVec.ofNat 4 x.toNat) (BitVec.ofNat 4 y.toNat) = true →
    pc4 (BitVec.ofNat 4 x.toNat) ≤ pc4 (BitVec.ofNat 4 y.toNat) at hxy
  rw [BitVec.ofNat_toNat, BitVec.ofNat_toNat] at hxy
  exact hxy h
 theorem fold_max_ge {α : Type} (f : α → Nat) (xs : List α) (a : Nat) :
  a ≤ xs.foldl (fun c x => max c (f x)) a := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih => simp only [List.foldl_cons]; exact Nat.le_trans (Nat.le_max_left ..) (ih _)
 theorem fold_max_mem {α : Type} (f : α → Nat) (xs : List α) (a : Nat) (x : α) (h : x ∈ xs) :
  f x ≤ xs.foldl (fun c y => max c (f y)) a := by
  induction xs generalizing a with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.mem_cons] at h
    simp only [List.foldl_cons]
    rcases h with rfl | h
    · exact Nat.le_trans (Nat.le_max_right ..) (fold_max_ge f ys _)
    · exact ih _ h
 theorem local_bound (T F E G H f t : Mask) (hf : subset f F = true)
  (hr : rot (f &&& H) &&& f = 0) (ht : subset t (allowed3 T E G f) = true) :
  pc4 f + pc4 t ≤ cap T F E G H := by
  have hm : cost T F E G H f ≤ cap T F E G H := by
    have h := fold_max_mem (fun i : Nat => cost T F E G H (BitVec.ofNat 4 i))
      (List.range 16) 0 f.toNat (List.mem_range.mpr f.isLt)
    rw [BitVec.ofNat_toNat] at h
    exact h
  have hcost : cost T F E G H f = pc4 f + pc4 (allowed3 T E G f) := by
    unfold cost
    rw [hf, hr]
    rfl
  rw [hcost] at hm
  exact Nat.le_trans (Nat.add_le_add_left (mask_pc_mono t _ ht) _) hm

-- A letter-to-letter map cannot create a new ambiguity in a UD pullback.
def UD {α : Type} (C : List α → Prop) : Prop :=
  ∀ xs ys : List (List α), (∀ w ∈ xs, C w) → (∀ w ∈ ys, C w) → xs.flatten = ys.flatten → xs = ys
 theorem flatten_map {α β : Type} (f : α → β) (xs : List (List α)) :
   (xs.map (List.map f)).flatten = xs.flatten.map f := by
   induction xs with
   | nil => rfl
   | cons x xs ih => simp only [List.map_cons,List.flatten_cons,List.map_append,ih]
 theorem eq_of_map_factorization {α β : Type} (f : α → β) (xs ys : List (List α))
  (hm : xs.map (List.map f) = ys.map (List.map f)) (hf : xs.flatten = ys.flatten) : xs = ys := by
   induction xs generalizing ys with
   | nil => cases ys <;> simp_all
   | cons x xs ih =>
     cases ys with
     | nil => simp at hm
     | cons y ys =>
       simp only [List.map_cons, List.cons.injEq] at hm
       simp only [List.flatten_cons] at hf
       have hl : x.length = y.length := by simpa using congrArg List.length hm.1
       have htake := congrArg (List.take x.length) hf
       rw [List.take_append_of_le_length (Nat.le_refl _), List.take_append_of_le_length (Nat.le_of_eq hl)] at htake
       rw [List.take_length, hl, List.take_length] at htake
       subst y
       have hrest := List.append_cancel_left hf
       simp [ih ys hm.2 hrest]
 theorem pullback_ud {α β : Type} (f : α → β) (C : List β → Prop) (hC : UD C) (P : List α → Prop) :
  UD (fun w => C (w.map f) ∧ P w) := by
  intro xs ys hx hy hf
  apply eq_of_map_factorization f xs ys _ hf
  apply hC
  · intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    exact (hx v hv).1
  · intro w hw
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
    exact (hy v hv).1
  · rw [flatten_map,flatten_map,hf]
#print axioms pc_mono
#print axioms local_bound
#print axioms eq_of_map_factorization
#print axioms pullback_ud
end Depth4

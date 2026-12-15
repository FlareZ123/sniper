import Coefficient117
open Lean.Grind

/-! Fourier averaging over the sixteen characters of F₂⁴, coupled to
finite differences of the characteristic-five delta polynomial.
No rank assumption on the binary columns, and no distinctness assumption
on the indexed occurrences. -/
namespace DavenportCover19
open DavenportCoefficient117

abbrev B := BitVec 4
structure Entry where
  bin : B
  odd : V
  tag : Bool

def parity (b : B) : Bool := b.getLsbD 0 ^^ b.getLsbD 1 ^^ b.getLsbD 2 ^^ b.getLsbD 3
def dot (a b : B) : Bool := parity (a &&& b)
def sgn (b : Bool) : F := if b then -1 else 1
def character (a b : B) : F := sgn (dot a b)
def mismatch (a : B) (t : Entry) : Bool := t.tag ^^ dot a t.bin

def rowWeight (a : B) (t : Entry) : F := sgn (mismatch a t)
def distance (a : B) (ts : List Entry) : Nat := (ts.filter (mismatch a)).length

def sumB : List Entry → B
  | [] => 0
  | t::ts => t.bin ^^^ sumB ts

def sumY : List Entry → V
  | [] => zeroV
  | t::ts => addV t.odd (sumY ts)

def tagSign : List Entry → F
  | [] => 1
  | t::ts => sgn t.tag * tagSign ts

def rowSign (a : B) : List Entry → F
  | [] => 1
  | t::ts => rowWeight a t * rowSign a ts

def rows : List B := (List.range 16).map (BitVec.ofNat 4)

theorem rows_complete : ∀ a : B, a ∈ rows := by decide

theorem sgn_xor : ∀ b c : Bool, sgn (b ^^ c) = sgn b * sgn c := by decide

theorem char_add : ∀ a b c : B, character a (b ^^^ c) = character a b * character a c := by decide

theorem char_zero : ∀ a : B, character a 0 = 1 := by decide

theorem char_average : ∀ b : B,
    sumF (rows.map (fun a => character a b)) = if b=0 then 1 else 0 := by decide

theorem rowSign_factor (a : B) (ts : List Entry) :
    rowSign a ts = tagSign ts * character a (sumB ts) := by
  induction ts with
  | nil => rw [rowSign,tagSign,sumB,char_zero]; decide
  | cons t ts ih =>
    simp only [rowSign,tagSign,sumB,ih,rowWeight,mismatch,sgn_xor,char_add]
    change sgn t.tag * character a t.bin * (tagSign ts * character a (sumB ts)) = _
    grind

def sumOver {α : Type} (ls : List α) (f : α → F) : F := sumF (ls.map f)

theorem sumOver_congr {α : Type} (ls : List α) (f g : α → F)
    (h : ∀ x ∈ ls, f x = g x) : sumOver ls f = sumOver ls g := by
  induction ls with
  | nil => rfl
  | cons x ls ih =>
    simp only [sumOver,List.map_cons,sumF] at ih ⊢
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sumOver_add {α : Type} (ls : List α) (f g : α → F) :
    sumOver ls (fun x => f x + g x) = sumOver ls f + sumOver ls g := by
  induction ls with
  | nil => simp [sumOver,sumF]
  | cons x ls ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; grind

theorem sumOver_mul {α : Type} (ls : List α) (f : α → F) (c : F) :
    sumOver ls (fun x => c * f x) = c * sumOver ls f := by
  induction ls with
  | nil => simp [sumOver,sumF,Fin.mul_zero]
  | cons x ls ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; grind

theorem sumOver_zero {α : Type} (ls : List α) : sumOver ls (fun _ => 0) = 0 := by
  induction ls with
  | nil => rfl
  | cons x ls ih => simp only [sumOver,List.map_cons,sumF] at ih ⊢; grind

theorem sumOver_swap {α β : Type} (ls : List α) (ms : List β) (f : α → β → F) :
    sumOver ls (fun x => sumOver ms (fun y => f x y)) =
      sumOver ms (fun y => sumOver ls (fun x => f x y)) := by
  induction ls with
  | nil => simpa [sumOver,sumF] using (sumOver_zero ms).symm
  | cons x ls ih =>
    change sumOver ms (f x) + sumOver ls (fun z => sumOver ms (f z)) =
      sumOver ms (fun y => f x y + sumOver ls (fun z => f z y))
    rw [ih, sumOver_add]

def weighted (a : B) (ts : List Entry) (p : Poly) (x : V) : F :=
  sumOver (selections ts) (fun us => rowSign a us * eval p (subV x (sumY us)))

-- The plus step is 2p - D_t p; the minus step is D_t p.
def step (a : B) (t : Entry) (p : Poly) : Poly :=
  if mismatch a t then diff t.odd p else scale 2 p ++ scale (-1) (diff t.odd p)

theorem eval_step (a : B) (t : Entry) (p : Poly) (x : V) :
    eval (step a t p) x = eval p x + rowWeight a t * eval p (subV x t.odd) := by
  unfold step rowWeight sgn
  split <;> simp only [eval_append,eval_scale,eval_diff] <;> grind

theorem addV_comm (a b : V) : addV a b = addV b a := by
  funext k; simp only [addV]; grind

theorem subV_subV_comm (x a b : V) : subV (subV x a) b = subV (subV x b) a := by
  rw [← subV_add, ← subV_add, addV_comm a b]

theorem weighted_cons (a : B) (t : Entry) (ts : List Entry) (p : Poly) (x : V) :
    weighted a (t::ts) p x = weighted a ts (step a t p) x := by
  simp only [weighted,selections,sumOver,List.map_append,sumF_append,List.map_map]
  change sumOver (selections ts) (fun us => rowSign a us * eval p (subV x (sumY us))) +
    sumOver (selections ts) (fun us => rowSign a (t::us) * eval p (subV x (sumY (t::us)))) =
    sumOver (selections ts) (fun us => rowSign a us * eval (step a t p) (subV x (sumY us)))
  rw [← sumOver_add]
  apply sumOver_congr
  intro us _
  simp only [eval_step,rowSign,sumY,subV_add]
  rw [subV_subV_comm x t.odd (sumY us)]
  grind

theorem weighted_zero (a : B) (ts : List Entry) (x : V) : weighted a ts [] x = 0 := by
  unfold weighted sumOver
  apply sumF_zero
  intro f hf
  obtain ⟨us,_,rfl⟩ := List.mem_map.mp hf
  simp [eval,Fin.mul_zero]

theorem diff_degree_lt (t : V) (p : Poly) {m : Mon} (hm : m ∈ diff t p) :
    ∃ n ∈ p, m.2.length < n.2.length := by
  obtain ⟨⟨c,is⟩,hi,hm⟩ := List.mem_flatMap.mp hm
  obtain ⟨⟨b,js⟩,hj,rfl⟩ := List.mem_map.mp hm
  exact ⟨(c,is),hi,degree_diffMon t is (b,js) hj⟩

theorem diff_degree_le (t : V) {p : Poly} {d : Nat} (hp : degreeLE d p) : degreeLE d (diff t p) := by
  intro m hm
  obtain ⟨n,hn,hlt⟩ := diff_degree_lt t p hm
  exact Nat.le_trans (Nat.le_of_lt hlt) (hp n hn)

theorem diff_degree_zero (t : V) {p : Poly} (hp : degreeLE 0 p) : diff t p = [] := by
  apply Classical.byContradiction
  intro h
  obtain ⟨m,hm⟩ := List.exists_mem_of_ne_nil _ h
  obtain ⟨n,hn,hlt⟩ := diff_degree_lt t p hm
  have h0 := hp n hn
  omega

theorem distance_cons (a : B) (t : Entry) (ts : List Entry) :
    distance a (t::ts) = distance a ts + if mismatch a t then 1 else 0 := by
  unfold distance
  simp only [List.filter_cons]
  split <;> simp_all

-- A product of translation/difference operators with more than d minus
-- signs annihilates every polynomial of total degree at most d.
theorem weighted_vanish (a : B) (ts : List Entry) (p : Poly) (x : V) (d : Nat)
    (hp : degreeLE d p) (h : d < distance a ts) : weighted a ts p x = 0 := by
  induction ts generalizing p d with
  | nil => simp [distance] at h
  | cons t ts ih =>
    rw [weighted_cons]
    rw [distance_cons] at h
    by_cases hm : mismatch a t = true
    · simp [step,hm] at h ⊢
      cases d with
      | zero => rw [diff_degree_zero t.odd hp]; exact weighted_zero a ts x
      | succ d => exact ih (diff t.odd p) d (degree_diff t.odd hp) (by omega)
    · have hm' : mismatch a t = false := Bool.eq_false_iff.mpr hm
      simp [step,hm'] at h ⊢
      exact ih _ d (degree_append (degree_scale hp 2) (degree_scale (diff_degree_le t.odd hp) (-1))) h

def deltaP := deltaPoly coords

theorem deltaP_degree : degreeLE 16 deltaP := by
  exact degree_deltaPoly coords

theorem row_vanish (a : B) (ts : List Entry) (h : 16 < distance a ts) :
    weighted a ts deltaP zeroV = 0 := weighted_vanish a ts deltaP zeroV 16 deltaP_degree h

-- Character orthogonality leaves exactly the binary-zero selections.
def kernelTerm (us : List Entry) : F :=
  if sumB us = 0 then tagSign us * delta (subV zeroV (sumY us)) else 0

theorem avg_single (us : List Entry) :
    sumOver rows (fun a => rowSign a us * eval deltaP (subV zeroV (sumY us))) = kernelTerm us := by
  have he : ∀ a, rowSign a us * eval deltaP (subV zeroV (sumY us)) =
      (tagSign us * delta (subV zeroV (sumY us))) * character a (sumB us) := by
    intro a
    rw [rowSign_factor]
    change tagSign us * character a (sumB us) * eval (deltaPoly coords) (subV zeroV (sumY us)) = _
    rw [delta_eval]
    grind
  rw [sumOver_congr _ _ _ (fun a _ => he a),sumOver_mul]
  change _ * sumF (rows.map (fun a => character a (sumB us))) = _
  rw [char_average]
  unfold kernelTerm
  by_cases hb : sumB us = (0 : B)
  · rw [ite_eq_left hb, ite_eq_left hb]; exact Fin.mul_one _
  · rw [ite_eq_right hb, ite_eq_right hb]; exact Fin.mul_zero _

theorem averaged (ts : List Entry) :
    sumOver rows (fun a => weighted a ts deltaP zeroV) = sumOver (selections ts) kernelTerm := by
  unfold weighted
  rw [sumOver_swap]
  exact sumOver_congr _ _ _ (fun us _ => avg_single us)

def ZeroSumFree (ts : List Entry) : Prop :=
  ∀ us : List Entry, us.Sublist ts → us ≠ [] → sumB us = 0 → sumY us ≠ zeroV

theorem kernelTerm_nil : kernelTerm [] = 1 := by decide

theorem kernelTerm_nonempty (ts us : List Entry) (hf : ZeroSumFree ts) (hs : us.Sublist ts) (hn : us ≠ []) :
    kernelTerm us = 0 := by
  unfold kernelTerm
  split
  · rename_i hb
    have hy := hf us hs hn hb
    have hd : subV zeroV (sumY us) ≠ zeroV := by
      intro h; exact hy ((subV_eq_zero _ _).mp h).symm
    rw [delta_zero _ hd,Fin.mul_zero]
  · rfl

theorem kernelSum_one (ts : List Entry) (hf : ZeroSumFree ts) : sumOver (selections ts) kernelTerm = 1 := by
  induction ts with
  | nil => simp [selections,sumOver,sumF,kernelTerm_nil]
  | cons t ts ih =>
    have ht : ZeroSumFree ts := fun us hs => hf us (hs.cons t)
    unfold selections sumOver
    rw [List.map_append,sumF_append,List.map_map]
    change sumOver (selections ts) kernelTerm + sumOver (selections ts) (fun us => kernelTerm (t::us)) = 1
    rw [ih ht]
    rw [sumOver_congr _ _ (fun _ => 0) (fun us hm => kernelTerm_nonempty _ _ hf ((selections_sublist ts us).mp hm |>.cons_cons t) (by simp)),sumOver_zero]
    decide

/-- The covering-radius transfer, for arbitrary signed occurrences.  If a
    test word differs in at least 17 positions from every binary character
    row, the underlying CRT sequence contains a nonempty zero sum. -/
theorem no_large_cover_word (ts : List Entry) (hf : ZeroSumFree ts) :
    ¬ (∀ a : B, 16 < distance a ts) := by
  intro h
  have hv : sumOver rows (fun a => weighted a ts deltaP zeroV) = 0 := by
    rw [sumOver_congr _ _ (fun _ => 0) (fun a _ => row_vanish a ts (h a)),sumOver_zero]
  rw [averaged, kernelSum_one ts hf] at hv
  contradiction

theorem exists_close_row (ts : List Entry) (hf : ZeroSumFree ts) : ∃ a : B, distance a ts ≤ 16 := by
  apply Classical.byContradiction
  intro h
  apply no_large_cover_word ts hf
  intro a
  have h' : ¬ distance a ts ≤ 16 := fun ha => h ⟨a,ha⟩
  omega

#print axioms weighted_vanish
#print axioms no_large_cover_word
#print axioms exists_close_row
end DavenportCover19

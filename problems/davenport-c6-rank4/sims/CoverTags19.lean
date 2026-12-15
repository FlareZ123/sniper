import CoverTransfer19
open Lean.Grind

/-! Arbitrary per-binary-fiber tag assignments on indexed occurrences.
These lemmas do not assume sorted input, distinct labels, or nonzero binary types. -/
namespace DavenportTags19
open DavenportCover19 DavenportCoefficient117

def countB (b : B) (ts : List Entry) : Nat := ts.countP (fun t => t.bin == b)

theorem countB_cons (b : B) (t : Entry) (ts : List Entry) :
    countB b (t::ts) = countB b ts + if t.bin=b then 1 else 0 := by
  simp [countB,List.countP_cons,beq_iff_eq]

def retag (choose : B → Nat → Bool) : List Entry → List Entry
  | [] => []
  | t::ts => {t with tag := choose t.bin (countB t.bin ts)} :: retag choose ts

def strip (t : Entry) : B × V := (t.bin,t.odd)

theorem retag_strip (choose : B → Nat → Bool) (ts : List Entry) :
    (retag choose ts).map strip = ts.map strip := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp only [retag,List.map_cons,strip,ih]

theorem retag_length (choose : B → Nat → Bool) (ts : List Entry) :
    (retag choose ts).length = ts.length := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [retag,ih]

def rawB : List (B × V) → B
  | [] => 0
  | t::ts => t.1 ^^^ rawB ts

def rawY : List (B × V) → V
  | [] => zeroV
  | t::ts => addV t.2 (rawY ts)

theorem rawB_eq (ts : List Entry) : rawB (ts.map strip) = sumB ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [rawB,strip,sumB,ih]

theorem rawY_eq (ts : List Entry) : rawY (ts.map strip) = sumY ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [rawY,strip,sumY,ih]

theorem retag_zsf (choose : B → Nat → Bool) (ts : List Entry) (hf : ZeroSumFree ts) :
    ZeroSumFree (retag choose ts) := by
  intro us hs hn hb hy
  have h := hs.map strip
  rw [retag_strip] at h
  obtain ⟨vs,hvs,he⟩ := List.sublist_map_iff.mp h
  have heB := congrArg rawB he
  have heY := congrArg rawY he
  rw [rawB_eq,rawB_eq] at heB
  rw [rawY_eq,rawY_eq] at heY
  have hl := congrArg List.length he
  simp only [List.length_map] at hl
  have hv : vs ≠ [] := by
    intro hnil
    subst vs
    exact hn (List.length_eq_zero_iff.mp hl)
  exact hf vs hvs hv (heB ▸ hb) (heY ▸ hy)

def intSign (b : Bool) : Int := if b then -1 else 1

theorem intSign_not (b : Bool) : intSign (!b) = -intSign b := by cases b <;> decide

theorem intSign_xor_true (b : Bool) : intSign (true ^^ b) = -intSign b := by cases b <;> decide

def corr (a : B) (ts : List Entry) : Int := (ts.length : Int) - 2 * (distance a ts : Int)

theorem corr_cons (a : B) (t : Entry) (ts : List Entry) :
    corr a (t::ts) = corr a ts + intSign (mismatch a t) := by
  simp only [corr,List.length_cons,distance_cons,intSign]
  split <;> omega

def patSum (choose : B → Nat → Bool) (a b : B) : Nat → Int
  | 0 => 0
  | n+1 => patSum choose a b n + intSign (choose b n ^^ dot a b)

def sumInt {α : Type} (ls : List α) (f : α → Int) : Int := (ls.map f).sum

theorem sumInt_congr {α : Type} (ls : List α) (f g : α → Int) (h : ∀ x ∈ ls, f x = g x) :
    sumInt ls f = sumInt ls g := by
  induction ls with
  | nil => rfl
  | cons x ls ih =>
    simp only [sumInt,List.map_cons,List.sum_cons] at ih ⊢
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sumInt_add {α : Type} (ls : List α) (f g : α → Int) :
    sumInt ls (fun x => f x + g x) = sumInt ls f + sumInt ls g := by
  induction ls with
  | nil => rfl
  | cons x ls ih => simp only [sumInt,List.map_cons,List.sum_cons] at ih ⊢; omega

theorem sumInt_zero {α : Type} (ls : List α) : sumInt ls (fun _ => 0) = 0 := by
  induction ls with
  | nil => rfl
  | cons x ls ih => simp only [sumInt,List.map_cons,List.sum_cons] at ih ⊢; omega

theorem sumInt_single (ls : List B) (hnd : ls.Nodup) (b : B) (w : Int) :
    sumInt ls (fun c => if c=b then w else 0) = if b∈ls then w else 0 := by
  induction ls with
  | nil => simp [sumInt]
  | cons c ls ih =>
    rw [List.nodup_cons] at hnd
    simp only [sumInt,List.map_cons,List.sum_cons,List.mem_cons] at ih ⊢
    rw [ih hnd.2]
    by_cases h : c=b
    · subst c; simp [hnd.1]
    · have h' : b≠c := Ne.symm h
      simp [h,h']

theorem rows_nodup : rows.Nodup := by decide

theorem corr_grouped (choose : B → Nat → Bool) (a : B) (ts : List Entry) :
    corr a (retag choose ts) = sumInt rows (fun b => patSum choose a b (countB b ts)) := by
  induction ts with
  | nil =>
    change 0 = sumInt rows (fun _ => 0)
    rw [sumInt_zero]
  | cons t ts ih =>
    rw [retag,corr_cons,ih]
    let w := intSign (choose t.bin (countB t.bin ts) ^^ dot a t.bin)
    have hp : ∀ b : B, patSum choose a b (countB b (t::ts)) =
        patSum choose a b (countB b ts) + if b=t.bin then w else 0 := by
      intro b
      by_cases h : b=t.bin
      · subst b; simp [countB_cons,patSum,w]
      · have h' : t.bin≠b := Ne.symm h
        simp [countB_cons,h,h']
    rw [sumInt_congr _ _ _ (fun b _ => hp b),sumInt_add,sumInt_single _ rows_nodup]
    rw [ite_eq_left (rows_complete t.bin)]
    rfl

theorem dot_zero : ∀ a : B, dot a 0 = false := by decide

-- All zero types are tagged negative; all nonzero even fibers cancel;
-- each odd nonzero fiber contributes the sign selected by g.
def normalTag (g : Nat) (b : B) (n : Nat) : Bool :=
  if b=0 then true else (decide (n%2=1)) ^^ g.testBit (b.toNat-1)

theorem normalTag_period (g : Nat) (b : B) (n : Nat) : normalTag g b (n+2) = normalTag g b n := by
  unfold normalTag
  have h : (n+2)%2 = n%2 := by omega
  rw [h]

theorem pat_normal_zero (g : Nat) (a : B) (n : Nat) :
    patSum (normalTag g) a 0 n = -(n : Int) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [patSum,ih]
    have ht : normalTag g (0:B) n = true := by simp [normalTag]
    rw [ht,dot_zero]
    change -(n:Int) + (-1) = -(↑(n+1) : Int)
    omega

theorem pat_normal_nonzero (g : Nat) (a b : B) (hb : b≠0) (n : Nat) :
    patSum (normalTag g) a b n = if n%2=1 then intSign (g.testBit (b.toNat-1) ^^ dot a b) else 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [patSum,ih,normalTag,ite_eq_right hb]
    by_cases h : n%2=1
    · have h' : ¬ (n+1)%2=1 := by omega
      rw [ite_eq_left h,ite_eq_right h']
      simp only [h,decide_true]
      cases hg : g.testBit (b.toNat-1) <;> cases ha : dot a b <;> decide
    · have h' : (n+1)%2=1 := by omega
      rw [ite_eq_right h,ite_eq_left h']
      simp only [h,decide_false]
      cases hg : g.testBit (b.toNat-1) <;> cases ha : dot a b <;> decide

-- A nonzero forbidden even fiber can contribute two extra negative signs.
-- Change the last two occurrences of that fiber to negative, leaving the
-- alternating assignment unchanged on all other occurrences.
def extraTag (g : Nat) (v b : B) (n : Nat) : Bool :=
  if b=v ∧ n<2 then true else normalTag g b n

theorem pat_extra_other (g : Nat) (a v b : B) (hb : b≠v) (n : Nat) :
    patSum (extraTag g v) a b n = patSum (normalTag g) a b n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [patSum,extraTag,hb,ih]

theorem pat_extra_v (g : Nat) (a v : B) (n : Nat) :
    patSum (extraTag g v) a v (n+2) = 2*intSign (true ^^ dot a v) + patSum (normalTag g) a v n := by
  induction n with
  | zero =>
    have h0 : extraTag g v v 0 = true := by simp [extraTag]
    have h1 : extraTag g v v 1 = true := by simp [extraTag]
    simp only [patSum,h0,h1]
    omega
  | succ n ih =>
    change patSum (extraTag g v) a v (n+2) + intSign (extraTag g v v (n+2) ^^ dot a v) =
      2*intSign (true ^^ dot a v) + (patSum (normalTag g) a v n + intSign (normalTag g v n ^^ dot a v))
    rw [ih,extraTag,ite_eq_right (by omega : ¬(v=v ∧ n+2<2)),normalTag_period]
    omega

theorem pat_extra_even (g : Nat) (a v : B) (hv : v≠0) (n : Nat) (hpos : 2≤n) (heven : n%2=0) :
    patSum (extraTag g v) a v n = patSum (normalTag g) a v n + 2*intSign (true ^^ dot a v) := by
  have he : n = n-2+2 := by omega
  have h3 := pat_extra_v g a v (n-2)
  rw [← he] at h3
  rw [h3,pat_normal_nonzero g a v hv,pat_normal_nonzero g a v hv]
  have h1 : ¬ (n-2)%2=1 := by omega
  have h2 : ¬ n%2=1 := by omega
  simp [h1,h2]

theorem corr_extra (g : Nat) (a v : B) (ts : List Entry) (hv : v≠0)
    (hpos : 2≤countB v ts) (heven : countB v ts%2=0) :
    corr a (retag (extraTag g v) ts) = corr a (retag (normalTag g) ts) + 2*intSign (true ^^ dot a v) := by
  rw [corr_grouped,corr_grouped]
  have hp : ∀ b : B, patSum (extraTag g v) a b (countB b ts) =
      patSum (normalTag g) a b (countB b ts) + if b=v then 2*intSign (true ^^ dot a v) else 0 := by
    intro b
    by_cases h : b=v
    · subst b; rw [ite_eq_left rfl,pat_extra_even g a v hv _ hpos heven]
    · rw [ite_eq_right h,pat_extra_other g a v b h]; omega
  rw [sumInt_congr _ _ _ (fun b _ => hp b),sumInt_add,sumInt_single _ rows_nodup,ite_eq_left (rows_complete v)]

#print axioms retag_zsf
#print axioms corr_grouped
#print axioms corr_extra
end DavenportTags19

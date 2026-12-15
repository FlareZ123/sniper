import Linear96

namespace Ordered96
open Quotient96 Mask96 Checker96 Cover96 Linear96

inductive RowFilled : List (List Mask) → List V → Prop where
  | nil : RowFilled [] []
  | cons {row rows m xs ys} : m ∈ row → Approx m xs → RowFilled rows ys → RowFilled (row::rows) (xs++ys)

theorem RowFilled.reorder {rows rows' : List (List Mask)} (hp : rows.Perm rows')
    {l : List V} (hf : RowFilled rows l) : ∃ r, r.Perm l ∧ RowFilled rows' r := by
  induction hp generalizing l with
  | nil => exact ⟨l,List.Perm.refl _,hf⟩
  | cons row hp ih =>
    cases hf with
    | @cons _ _ m xs ys hm ha ht =>
      obtain ⟨r,hp',hr⟩ := ih ht
      exact ⟨xs++r,hp'.append_left xs,.cons hm ha hr⟩
  | swap a b rows =>
    cases hf with
    | @cons _ _ m xs ys hm ha ht =>
      cases ht with
      | @cons _ _ n us vs hn hb hv =>
        refine ⟨us++(xs++vs),?_,.cons hn hb (.cons hm ha hv)⟩
        rw [←List.append_assoc,←List.append_assoc]
        exact List.Perm.append_right _ List.perm_append_comm
  | trans p q ihp ihq =>
    obtain ⟨r,hr,hf'⟩ := ihp hf
    obtain ⟨s,hs,hf''⟩ := ihq hf'
    exact ⟨s,hs.trans hr,hf''⟩

def selectRows : List Table → List Nat → Option (List (List Mask))
  | [], [] => some []
  | T::Ts, n::ns => if h : n<T.length then (selectRows Ts ns).map (fun rs => T[n]::rs) else none
  | _,_ => none

theorem selectRows_sound {B : Mask} {bad : V → Prop} {gs bs : List _} {l : List V} {Ts : List Table}
    {rows : List (List Mask)} (hB : ∀ v, memMask v B → bad v) (hT : TablesValid B gs Ts)
    (hf : Filled gs bs l) (hs : Safe bad l) (hsel : selectRows Ts bs = some rows) : RowFilled rows l := by
  induction hf generalizing Ts rows with
  | nil =>
    cases Ts with
    | nil => simp [selectRows] at hsel; subst rows; exact .nil
    | cons T Ts => simp [TablesValid] at hT
  | @cons g gs n ns xs ys hm hl hf ih =>
    cases Ts with
    | nil => simp [TablesValid] at hT
    | cons T Ts =>
      simp only [TablesValid] at hT
      by_cases hlt : n<T.length
      · have hx : Safe bad xs := safe_sublist (List.sublist_append_left xs ys) hs
        have hy : Safe bad ys := safe_sublist (List.sublist_append_right xs ys) hs
        obtain ⟨m,hm',ha⟩ := table_complete hB hT.1 xs (hl ▸ hlt) hm hx
        have hm'' : m ∈ T[n] := by simpa [hl] using hm'
        simp only [selectRows,dif_pos hlt] at hsel
        cases hsel' : selectRows Ts ns with
        | none => simp [hsel'] at hsel
        | some rs =>
          simp [hsel'] at hsel; subst rows
          exact .cons hm'' ha (ih hT.2 hy hsel')
      · simp [selectRows,hlt] at hsel

def insertRow (r : List Mask) : List (List Mask) → List (List Mask)
  | [] => [r]
  | s::ss => if r.length≤s.length then r::s::ss else s::insertRow r ss

theorem insertRow_perm (r : List Mask) (ss : List (List Mask)) : (insertRow r ss).Perm (r::ss) := by
  induction ss with
  | nil => exact List.Perm.refl _
  | cons s ss ih =>
    by_cases h : r.length≤s.length
    · simp [insertRow,h]
    · simp only [insertRow,if_neg h]
      exact (ih.cons s).trans (List.Perm.swap r s ss)

def orderedRows : List (List Mask) → List (List Mask)
  | [] => []
  | r::rs => insertRow r (orderedRows rs)

theorem orderedRows_perm (rows : List (List Mask)) : (orderedRows rows).Perm rows := by
  induction rows with
  | nil => exact .nil
  | cons r rs ih => exact (insertRow_perm r (orderedRows rs)).trans (ih.cons r)

def blockRows (B m : Mask) : List (List Mask) → Bool
  | [] => false
  | row::rows => row.all (fun p => let vs := points p; clashes B m vs || blockRows B (merge m vs) rows)

theorem blockRows_sound {B m : Mask} {bad : V → Prop} {rows : List (List Mask)} {l pre : List V}
    (hB : ∀ v, memMask v B → bad v) (hf : RowFilled rows l) (hm : Approx m pre)
    (hs : Safe bad (pre++l)) (hc : blockRows B m rows=true) : False := by
  induction hf generalizing m pre with
  | nil => simp [blockRows] at hc
  | @cons row rows p xs ys hp ha hf ih =>
    have hcheck := List.all_eq_true.mp hc p hp
    have hpre : Safe bad (pre++xs) := by
      apply safe_sublist _ hs
      rw [←List.append_assoc]
      exact List.sublist_append_left _ _
    change (clashes B m (points p) || blockRows B (merge m (points p)) rows)=true at hcheck
    rw [clash_merge hB hm ha (points p) (fun v hv => points_mem hv) hpre] at hcheck
    simp only [Bool.false_or] at hcheck
    exact ih (merge_approx hm ha (points p) (fun v hv => (points_mem hv).1)) (by simpa [List.append_assoc] using hs) hcheck

def checkOrdered (B : Mask) (Ts : List Table) (b : List Nat) : Bool :=
  decide (b.sum≤12) && match selectRows Ts b with
    | none => false
    | some rows => blockRows B 1 (orderedRows rows)

theorem ordered_sound {B : Mask} {bad : V → Prop} {gs : List Fiber} {Ts : List Table} {b : List Nat}
    (hB : ∀ v, memMask v B → bad v) (hT : TablesValid B gs Ts) (hc : checkOrdered B Ts b=true) :
    b.sum≤12 ∧ ∀ l, Filled gs b l → ¬ Safe bad l := by
  refine ⟨of_decide_eq_true (Bool.and_eq_true_iff.mp hc).1,?_⟩
  intro l hf hs
  have hcheck := (Bool.and_eq_true_iff.mp hc).2
  cases hsel : selectRows Ts b with
  | none => simp [hsel] at hcheck
  | some rows =>
    simp [hsel] at hcheck
    have hfr := selectRows_sound hB hT hf hs hsel
    obtain ⟨r,hp,hr⟩ := hfr.reorder (orderedRows_perm rows).symm
    exact blockRows_sound hB hr (approx_one []) (by simpa using safe_perm hp hs) hcheck

#print axioms ordered_sound
end Ordered96

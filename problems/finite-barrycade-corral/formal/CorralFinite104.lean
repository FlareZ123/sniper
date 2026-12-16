import Corral104

namespace Corral104
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

def intRange (l : Int) (n : Nat) : List Int := (List.range n).map (fun i : Nat=>l+(i:Int))

theorem intRange_exact (l : Int) (n : Nat) : Exact (intRange l n) (Icc l (l+(n:Int)-1)) := by
  refine ⟨map_nodup_on _ List.nodup_range (by intro a b ha hb he; omega),?_⟩
  intro x; unfold intRange Icc
  simp only [List.mem_map,List.mem_range]
  constructor
  · rintro ⟨i,hi,he⟩; omega
  · intro hx; exact ⟨(x-l).toNat,by omega,by omega⟩

theorem intRange_nodup (l : Int) (n : Nat) : (intRange l n).Nodup := (intRange_exact l n).1

theorem flatMap_indices {α β : Type} (f : α→List β) (rs : List α) (H : (rs.flatMap f).Nodup) :
    (∀ i : Nat, ∀ hi : i<rs.length, (f rs[i]).Nodup) ∧
    (∀ i j : Nat, ∀ hi : i<rs.length, ∀ hj : j<rs.length, i≠j →
       ∀ x, x∈f rs[i] → x∈f rs[j] → False) := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    rw [List.flatMap_cons,List.nodup_append] at H
    have H' := ih H.2.1
    constructor
    · intro i hi; cases i with
      | zero => exact H.1
      | succ i => exact H'.1 i (by simpa using hi)
    · intro i j hi hj hne x hx hy
      cases i with
      | zero =>
        cases j with
        | zero => exact hne rfl
        | succ j =>
          have hjb : j<rs.length := by simpa using hj
          exact H.2.2 x hx x (List.mem_flatMap.mpr ⟨rs[j],List.getElem_mem hjb,hy⟩) rfl
      | succ i =>
        cases j with
        | zero =>
          have hib : i<rs.length := by simpa using hi
          exact H.2.2 x hy x (List.mem_flatMap.mpr ⟨rs[i],List.getElem_mem hib,hx⟩) rfl
        | succ j => exact H'.2 i j (by simpa using hi) (by simpa using hj) (by omega) x hx hy

def rowAt (rows : List (Int×List Int)) (i : Int) : Int×List Int := rows[i.toNat]?.getD (0,[])

/-- A structural radix partition with a checked permutation invariant. -/
def radixSort (lo : Int) : Nat → List Int → List Int
  | 0, xs => xs
  | k+1, [] => []
  | k+1, x::xs =>
    let mid := lo+(2:Int)^k
    radixSort lo k ((x::xs).filter (fun a=>decide (a<mid))) ++
      radixSort mid k ((x::xs).filter (fun a=>!(decide (a<mid))))

theorem radix_perm (lo : Int) (k : Nat) (xs : List Int) : (radixSort lo k xs).Perm xs := by
  induction k generalizing lo xs with
  | zero => exact List.Perm.refl _
  | succ k ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      simp only [radixSort]
      apply List.Perm.trans (List.Perm.append (ih _ _) (ih _ _))
      exact List.filter_append_perm _ _

def checkWidths (n : Int) (rows : List (Int×List Int)) : Bool :=
  rows.all fun row=>radixSort 0 6 row.2 == intRange 1 n.toNat

def checkJoints (W : Int) (rows : List (Int×List Int)) : Bool :=
  radixSort 0 11 (rows.flatMap fun row=>modJoints W row.1 row.2) == intRange 0 W.toNat

theorem finite_certificate (h n : Int) (hh : 0<h) (hn : 0<n) (rows : List (Int×List Int))
    (hlen : (rows.length:Int)=h) (hw : checkWidths n rows=true)
    (hj : checkJoints (n*(n+1)/2) rows=true) (hW : 0<n*(n+1)/2) : BreakfreeCorral h n := by
  let W := n*(n+1)/2
  have hw' : ∀ row, row∈rows → Exact row.2 (Icc 1 n) := by
    intro row hr
    have he := beq_iff_eq.mp (List.all_eq_true.mp hw row hr)
    have hp := radix_perm 0 6 row.2
    rw [he] at hp
    apply exact_perm (exact_congr (intRange_exact 1 n.toNat) (by intro x; unfold Icc; omega)) hp.symm
  have hj' : (rows.flatMap fun row=>modJoints W row.1 row.2).Nodup := by
    have he := beq_iff_eq.mp hj
    have hp := radix_perm 0 11 (rows.flatMap fun row=>modJoints W row.1 row.2)
    change radixSort 0 11 (rows.flatMap fun row=>modJoints W row.1 row.2) = intRange 0 W.toNat at he
    rw [he] at hp
    exact hp.nodup (intRange_nodup 0 W.toNat)
  have HF := flatMap_indices (fun row=>modJoints W row.1 row.2) rows hj'
  refine ⟨hh,hn,hW,fun i=>(rowAt rows i).1,fun i=>(rowAt rows i).2,?_,?_,?_⟩
  · intro i hi hi'
    have hb : i.toNat<rows.length := by omega
    dsimp only [rowAt]; rw [List.getElem?_eq_getElem hb,Option.getD_some]
    exact hw' _ (List.getElem_mem hb)
  · intro i hi hi'
    have hb : i.toNat<rows.length := by omega
    dsimp only [rowAt]; rw [List.getElem?_eq_getElem hb,Option.getD_some]
    exact HF.1 _ hb
  · intro i j hi hi' hj hj' hij x hx hy
    have hb : i.toNat<rows.length := by omega
    have hb' : j.toNat<rows.length := by omega
    dsimp only [rowAt] at hx hy; rw [List.getElem?_eq_getElem hb,Option.getD_some] at hx
    rw [List.getElem?_eq_getElem hb',Option.getD_some] at hy
    exact HF.2 _ _ hb hb' (by omega) x hx hy

/-- Literal finite corral certificate at height 1. -/
def rows1 : List (Int×List Int) := [
  (0,[1])
]
theorem corral1 : BreakfreeCorral 1 1 :=
  finite_certificate 1 1 (by decide) (by decide) rows1 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 2. -/
def rows2 : List (Int×List Int) := [
  (0,[3, 2, 1]),
  (1,[1, 2, 3])
]
theorem corral2 : BreakfreeCorral 2 3 :=
  finite_certificate 2 3 (by decide) (by decide) rows2 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 3. -/
def rows3 : List (Int×List Int) := [
  (0,[1, 2, 3, 4, 5]),
  (8,[1, 2, 3, 5, 4]),
  (12,[1, 4, 3, 2, 5])
]
theorem corral3 : BreakfreeCorral 3 5 :=
  finite_certificate 3 5 (by decide) (by decide) rows3 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 5. -/
def rows5 : List (Int×List Int) := [
  (0,[5, 4, 6, 2, 8, 9, 1, 3, 7]),
  (1,[2, 8, 9, 1, 5, 4, 6, 7, 3]),
  (2,[6, 2, 8, 9, 1, 5, 4, 3, 7]),
  (4,[9, 1, 5, 4, 6, 2, 8, 3, 7]),
  (6,[1, 5, 4, 6, 2, 8, 9, 3, 7])
]
theorem corral5 : BreakfreeCorral 5 9 :=
  finite_certificate 5 9 (by decide) (by decide) rows5 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 7. -/
def rows7 : List (Int×List Int) := [
  (0,[12, 6, 8, 9, 1, 2, 4, 10, 13, 7, 5, 3, 11]),
  (1,[6, 8, 9, 1, 2, 4, 10, 13, 7, 5, 12, 11, 3]),
  (2,[1, 2, 4, 10, 13, 7, 5, 12, 6, 8, 9, 3, 11]),
  (4,[9, 1, 2, 4, 10, 13, 7, 5, 12, 6, 8, 3, 11]),
  (6,[5, 12, 6, 8, 9, 1, 2, 4, 10, 13, 7, 3, 11]),
  (8,[13, 7, 5, 12, 6, 8, 9, 1, 2, 4, 10, 3, 11]),
  (10,[7, 5, 12, 6, 8, 9, 1, 2, 4, 10, 13, 3, 11])
]
theorem corral7 : BreakfreeCorral 7 13 :=
  finite_certificate 7 13 (by decide) (by decide) rows7 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 9. -/
def rows9 : List (Int×List Int) := [
  (0,[16, 6, 4, 8, 5, 12, 7, 14, 17, 11, 13, 9, 1, 2, 10, 3, 15]),
  (1,[6, 4, 8, 5, 12, 7, 14, 17, 11, 13, 9, 1, 2, 10, 16, 15, 3]),
  (2,[1, 2, 10, 16, 6, 4, 8, 5, 12, 7, 14, 17, 11, 13, 9, 3, 15]),
  (4,[5, 12, 7, 14, 17, 11, 13, 9, 1, 2, 10, 16, 6, 4, 8, 3, 15]),
  (6,[7, 14, 17, 11, 13, 9, 1, 2, 10, 16, 6, 4, 8, 5, 12, 3, 15]),
  (8,[9, 1, 2, 10, 16, 6, 4, 8, 5, 12, 7, 14, 17, 11, 13, 3, 15]),
  (10,[13, 9, 1, 2, 10, 16, 6, 4, 8, 5, 12, 7, 14, 17, 11, 3, 15]),
  (12,[17, 11, 13, 9, 1, 2, 10, 16, 6, 4, 8, 5, 12, 7, 14, 3, 15]),
  (14,[11, 13, 9, 1, 2, 10, 16, 6, 4, 8, 5, 12, 7, 14, 17, 3, 15])
]
theorem corral9 : BreakfreeCorral 9 17 :=
  finite_certificate 9 17 (by decide) (by decide) rows9 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 11. -/
def rows11 : List (Int×List Int) := [
  (0,[20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 21, 15, 17, 9, 1, 6, 10, 3, 19]),
  (1,[4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 21, 15, 17, 9, 1, 6, 10, 20, 19, 3]),
  (2,[1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 21, 15, 17, 9, 3, 19]),
  (4,[7, 14, 11, 18, 21, 15, 17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 3, 19]),
  (6,[11, 18, 21, 15, 17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 3, 19]),
  (8,[5, 16, 13, 7, 14, 11, 18, 21, 15, 17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 3, 19]),
  (10,[13, 7, 14, 11, 18, 21, 15, 17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 3, 19]),
  (12,[9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 21, 15, 17, 3, 19]),
  (14,[17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 21, 15, 3, 19]),
  (16,[21, 15, 17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 3, 19]),
  (18,[15, 17, 9, 1, 6, 10, 20, 4, 2, 8, 12, 5, 16, 13, 7, 14, 11, 18, 21, 3, 19])
]
theorem corral11 : BreakfreeCorral 11 21 :=
  finite_certificate 11 21 (by decide) (by decide) rows11 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 13. -/
def rows13 : List (Int×List Int) := [
  (0,[24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 13, 3, 23]),
  (1,[2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 13, 24, 23, 3]),
  (2,[7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 3, 23]),
  (4,[1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 3, 23]),
  (6,[5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 3, 23]),
  (8,[9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 3, 23]),
  (10,[13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 3, 23]),
  (12,[17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 3, 23]),
  (14,[11, 7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 3, 23]),
  (16,[21, 11, 7, 12, 22, 25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 3, 23]),
  (18,[15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 19, 3, 23]),
  (20,[25, 19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 3, 23]),
  (22,[19, 15, 13, 24, 2, 4, 6, 14, 1, 10, 16, 9, 18, 17, 5, 8, 20, 21, 11, 7, 12, 22, 25, 3, 23])
]
theorem corral13 : BreakfreeCorral 13 25 :=
  finite_certificate 13 25 (by decide) (by decide) rows13 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 15. -/
def rows15 : List (Int×List Int) := [
  (0,[28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 3, 27]),
  (1,[2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 27, 3]),
  (2,[5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 3, 27]),
  (4,[1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 3, 27]),
  (6,[7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 3, 27]),
  (8,[13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 3, 27]),
  (10,[9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 3, 27]),
  (12,[11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 3, 27]),
  (14,[15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 3, 27]),
  (16,[17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 3, 27]),
  (18,[19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 3, 27]),
  (20,[25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 3, 27]),
  (22,[21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 23, 3, 27]),
  (24,[29, 23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 3, 27]),
  (26,[23, 21, 17, 7, 18, 1, 10, 12, 28, 2, 6, 8, 22, 11, 24, 25, 19, 9, 16, 13, 20, 15, 5, 4, 14, 26, 29, 3, 27])
]
theorem corral15 : BreakfreeCorral 15 29 :=
  finite_certificate 15 29 (by decide) (by decide) rows15 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 17. -/
def rows17 : List (Int×List Int) := [
  (0,[32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 3, 31]),
  (1,[4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 31, 3]),
  (2,[1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 3, 31]),
  (4,[5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 3, 31]),
  (6,[7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 3, 31]),
  (8,[9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 3, 31]),
  (10,[11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 3, 31]),
  (12,[13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 3, 31]),
  (14,[17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 3, 31]),
  (16,[21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 3, 31]),
  (18,[15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 3, 31]),
  (20,[23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 3, 31]),
  (22,[19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 3, 31]),
  (24,[25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 29, 3, 31]),
  (26,[29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 27, 3, 31]),
  (28,[33, 27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 3, 31]),
  (30,[27, 29, 25, 15, 1, 8, 16, 24, 23, 13, 28, 19, 11, 26, 21, 7, 10, 22, 17, 32, 4, 2, 12, 20, 9, 18, 5, 6, 14, 30, 33, 3, 31])
]
theorem corral17 : BreakfreeCorral 17 33 :=
  finite_certificate 17 33 (by decide) (by decide) rows17 (by decide) (by decide) (by decide) (by decide)

/-- Literal finite corral certificate at height 23. -/
def rows23 : List (Int×List Int) := [
  (0,[44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 3, 43]),
  (1,[4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 43, 3]),
  (2,[1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 3, 43]),
  (4,[5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 3, 43]),
  (6,[7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 3, 43]),
  (8,[13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 3, 43]),
  (10,[9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 3, 43]),
  (12,[15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 3, 43]),
  (14,[11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 3, 43]),
  (16,[21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 3, 43]),
  (18,[17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 3, 43]),
  (20,[25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 3, 43]),
  (22,[19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 3, 43]),
  (24,[27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 3, 43]),
  (26,[23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 3, 43]),
  (28,[33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 3, 43]),
  (30,[29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 3, 43]),
  (32,[31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 3, 43]),
  (34,[35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 37, 29, 21, 40, 3, 43]),
  (36,[37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 41, 3, 43]),
  (38,[41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 39, 3, 43]),
  (40,[45, 39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 3, 43]),
  (42,[39, 41, 37, 29, 21, 40, 35, 23, 7, 16, 26, 15, 30, 11, 28, 9, 20, 36, 31, 25, 1, 8, 12, 24, 5, 6, 18, 38, 33, 17, 32, 27, 13, 22, 44, 4, 2, 10, 14, 34, 19, 42, 45, 3, 43])
]
theorem corral23 : BreakfreeCorral 23 45 :=
  finite_certificate 23 45 (by decide) (by decide) rows23 (by decide) (by decide) (by decide) (by decide)

/-- All positive odd heights, including the finite exceptions. -/
theorem odd_optimal (h : Int) (hh : 0<h) (hodd : h%2=1) : BreakfreeCorral h (2*h-1) := by
  by_cases H : h=1 ∨ h=3 ∨ h=5 ∨ h=7 ∨ h=9 ∨ h=11 ∨ h=13 ∨ h=15 ∨ h=17 ∨ h=23
  · rcases H with H|H|H|H|H|H|H|H|H|H <;> subst h <;>
      first | exact corral1 | exact corral3 | exact corral5 | exact corral7 | exact corral9 |
        exact corral11 | exact corral13 | exact corral15 | exact corral17 | exact corral23
  · let q:=(h-1)/2
    have H' : q=9 ∨ q=10 ∨ 12≤q := by unfold q; omega
    have hq : h=2*q+1 := by unfold q; omega
    rw [hq,show 2*(2*q+1)-1=4*q+1 by omega]
    exact odd_optimal_q q H'

#print axioms odd_optimal
#print axioms corral23
end Corral104

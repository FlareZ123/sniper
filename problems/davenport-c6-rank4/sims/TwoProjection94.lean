import Std

/-! Kernel-checked arithmetic components of the mass-p two-projection proof.
No claim that the ambient finite-field Fourier argument is formalized. -/
namespace TwoProjection94
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def weighted {α : Type} (rows : List (α × Int)) (f : α → Int) : Int :=
  (rows.map (fun r => r.2 * f r.1)).sum

def lincomb {α : Type} (terms : List (Int × (α → Int))) (x : α) : Int :=
  (terms.map (fun t => t.1 * t.2 x)).sum

theorem weighted_add {α : Type} (rows : List (α × Int)) (f g : α → Int) :
    weighted rows (fun x => f x + g x) = weighted rows f + weighted rows g := by
  induction rows with
  | nil => simp [weighted]
  | cons r rs ih =>
    simp only [weighted, List.map_cons, List.sum_cons] at ih ⊢
    rw [Int.mul_add, ih]
    omega

theorem weighted_scale {α : Type} (rows : List (α × Int)) (a : Int) (f : α → Int) :
    weighted rows (fun x => a * f x) = a * weighted rows f := by
  induction rows with
  | nil => simp [weighted]
  | cons r rs ih =>
    simp only [weighted, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, Int.mul_add, Int.mul_left_comm r.2 a]

theorem dual_divisibility {α : Type} (p : Int) (rows : List (α × Int))
    (terms : List (Int × (α → Int)))
    (h : ∀ t ∈ terms, p ∣ weighted rows t.2) :
    p ∣ weighted rows (lincomb terms) := by
  induction terms with
  | nil =>
    have hz : weighted rows (lincomb ([] : List (Int × (α → Int)))) = 0 := by
      induction rows with
      | nil => rfl
      | cons r rs ih => simp [weighted, lincomb] at ih ⊢; exact ih
    rw [hz]; exact Int.dvd_zero p
  | cons t ts ih =>
    have ht : p ∣ weighted rows t.2 := h t (by simp)
    have hs : ∀ u ∈ ts, p ∣ weighted rows u.2 := by
      intro u hu; exact h u (by simp [hu])
    have he : lincomb (t::ts) = fun x => t.1 * t.2 x + lincomb ts x := by
      funext x; simp [lincomb]
    rw [he, weighted_add, weighted_scale]
    obtain ⟨k,hk⟩ := ht
    apply Int.dvd_add _ (ih hs)
    refine ⟨t.1*k, ?_⟩
    rw [hk, ← Int.mul_assoc, Int.mul_comm t.1 p, Int.mul_assoc]

theorem weighted_dvd {α : Type} (p : Int) (rows : List (α × Int))
    (f : α → Int) (h : ∀ r ∈ rows, p ∣ f r.1) : p ∣ weighted rows f := by
  induction rows with
  | nil => exact Int.dvd_zero p
  | cons r rs ih =>
    have hr := h r (by simp)
    have hs : ∀ r ∈ rs, p ∣ f r.1 := by
      intro r hm; exact h r (by simp [hm])
    change p ∣ r.2 * f r.1 + weighted rs f
    exact Int.dvd_add (Int.dvd_mul_of_dvd_right hr) (ih hs)

theorem dual_obstruction {α : Type} (p : Int) (rows : List (α × Int))
    (terms : List (Int × (α → Int))) (target : α → Int)
    (h : ∀ t ∈ terms, p ∣ weighted rows t.2)
    (hbad : ¬ p ∣ weighted rows target)
    (heq : ∀ r ∈ rows, p ∣ lincomb terms r.1 - target r.1) : False := by
  have hd := weighted_dvd p rows (fun x => lincomb terms x - target x) heq
  have hw : weighted rows (fun x => lincomb terms x - target x) =
      weighted rows (lincomb terms) - weighted rows target := by
    clear h hbad heq hd
    induction rows with
    | nil => simp [weighted]
    | cons r rs ih =>
      simp only [weighted, List.map_cons, List.sum_cons] at ih ⊢
      rw [Int.mul_sub, ih]
      omega
  rw [hw] at hd
  have hlin := dual_divisibility p rows terms h
  have hc := Int.dvd_sub hlin hd
  have he : weighted rows (lincomb terms) -
      (weighted rows (lincomb terms) - weighted rows target) = weighted rows target := by omega
  rw [he] at hc
  exact hbad hc

def dot2 (w g : Nat) : Nat :=
  ((List.range 4).filter (fun i => w.testBit i && g.testBit i)).length % 2

def types : List Nat := (List.range 12).map (·+4)

def gap (E Q : List Nat) (w : Nat) : Int :=
  ((types.filter (fun g => !E.contains g && dot2 w g == 1)).map
    (fun g => if Q.contains g then (-1 : Int) else 1)).sum

def choose : Nat → Nat → Nat
  | 0, k => if k == 0 then 1 else 0
  | _n+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def kraw (n j k : Nat) : Int :=
  ((List.range (j+1)).map (fun h =>
    if h ≤ k && j-h ≤ n-k then
      (if h % 2 == 0 then (1 : Int) else -1) * (choose k h) * (choose (n-k) (j-h))
    else 0)).sum

def boxCounts : List Nat → List (List Nat)
  | [] => [[]]
  | n::ns => (List.range (n+1)).flatMap (fun x => (boxCounts ns).map (x::·))

def dist (w : Nat) (ts ns js : List Nat) : Nat :=
  ((List.zip ts (List.zip ns js)).map (fun (t,n,j) => if dot2 w t == 1 then n-j else j)).sum

def cols (E Q ts ns : List Nat) : List (List Nat) :=
  (boxCounts ns).filter (fun js => js.sum % 2 == 0 && (List.range 16).any
    (fun w => decide (gap E Q w + (dist w ts ns js : Int) ≤ 2)))

def colVal (ns js ks : List Nat) : Int :=
  (List.zip ns (List.zip js ks)).foldl (fun a (n,j,k) => a*kraw n j k) 1

def groups (E B : List Nat) (g c s : Nat) : List Nat × List Nat × List Int :=
  let r := B.length
  let den : Int := 2*c+4-r
  let num : Int := (2*c : Int)-r
  let others := if B.contains g then E.filter (· != g) else E
  let ns := c::(2*s + if B.contains g then 1 else 0)::others.map (fun _ => 1)
  let ts := 0::g::others
  let vs := (2*num)::den::others.map (fun t => if B.contains t then den else num)
  (ts,ns,vs)

def rowDiffs (ks : List Nat) (vs : List Int) (den : Int) (C : Nat) : List Int :=
  let v := (List.zipWith (fun (k : Nat) (a : Int) => (k : Int)*a) ks vs).sum
  (List.range (C-1)).map (fun h => v - 2*den*(h+1 : Nat))

def exceptions : List Nat := [2,3,5,7,11,13,17,19,23,29,31,37,41,53,59,67]

def smoothNonzero (x : Int) : Bool :=
  x != 0 && ((exceptions.foldl (·*·) 1)^32) % x.natAbs == 0

def certCheck (E B : List Nat) (g c s : Nat) (Q : List Nat)
    (rows : List (List Nat × Int)) (p : Nat) : Bool :=
  let (ts,ns,vs) := groups E B g c s
  let den : Int := 2*c+4-B.length
  let num : Int := (2*c : Int)-B.length
  let nz := fun x : Int => if p == 0 then smoothNonzero x else x % (p : Int) != 0
  let wt := weighted rows (fun ks => if ks.all (· == 0) || ks == ns then 1 else 0)
  Q.length == 2 && Q.all (fun g => types.contains g && !E.contains g) && decide Q.Nodup &&
  (List.range 16).all (fun w => decide (0 ≤ gap E Q w)) &&
  nz den && nz num && nz (num-den) && nz wt &&
  rows.all (fun r => r.1.length == ns.length && (List.zipWith (fun k n => decide (k ≤ n)) r.1 ns).all id &&
      (rowDiffs r.1 vs den (c+s)).all nz) &&
  (cols E Q ts ns).all (fun js => let v := weighted rows (colVal ns js)
      if p == 0 then v == 0 else v % (p : Int) == 0)

def hit13 (m d : Nat) : Nat := ((List.range m).filter (fun x =>
    let r := (d*(x+1)) % 13
    1 ≤ r && r ≤ 13-m)).length

theorem largePair13 : ([5,6] : List Nat).all (fun m =>
    (List.range 11).all (fun d => decide (3 ≤ hit13 m (d+1)))) = true := by decide

def reps : List (List Nat × List Nat) :=
  [([4,5,6,8],[7,15]),([4,5,8,10],[6,12]),
   ([4,5,8,12],[6,7]),([4,5,8,14],[6,7])]

theorem validProfiles : reps.all (fun r => (List.range 16).all
    (fun w => decide (0 ≤ gap r.1 r.2 w))) = true := by decide

theorem rowwordWeights : (List.range 15).all (fun w =>
    let n := (types.filter (fun g => dot2 (w+1) g == 1)).length
    n == 6 || n == 8) = true := by decide

theorem hardCase0 : certCheck [4, 5, 6, 8] [4, 5, 6, 8] 4 1 2 [7, 12]
    [([0, 0, 0, 0, 0], -2), ([0, 0, 0, 0, 1], 6), ([0, 0, 0, 1, 0], -6), ([0, 0, 1, 0, 0], -6), ([0, 0, 1, 1, 1], 4), ([0, 1, 0, 1, 1], 3), ([0, 1, 1, 0, 1], 3), ([0, 1, 1, 1, 0], -2), ([0, 2, 0, 0, 1], -16), ([0, 2, 0, 1, 0], 15), ([0, 2, 1, 0, 0], 15), ([0, 2, 1, 1, 1], -6), ([0, 3, 0, 0, 0], 2), ([0, 3, 0, 1, 1], -3), ([0, 3, 1, 0, 1], -3), ([0, 3, 1, 1, 1], -4), ([0, 4, 0, 0, 1], 12), ([0, 4, 0, 1, 0], -9), ([0, 4, 1, 0, 0], -9), ([0, 4, 1, 1, 0], 2), ([0, 5, 0, 0, 1], -2), ([0, 5, 1, 1, 1], 6)] 0 = true := by decide
#print axioms hardCase0

theorem hardCase1 : certCheck [4, 5, 8, 10] [4, 5, 8, 10] 4 1 2 [6, 12]
    [([0, 0, 0, 0, 0], -1), ([0, 0, 0, 0, 1], -3), ([0, 0, 1, 1, 1], 2), ([0, 1, 0, 1, 1], 2), ([0, 1, 1, 0, 1], -1), ([0, 1, 1, 1, 0], 1), ([0, 2, 0, 0, 1], 8), ([0, 2, 0, 1, 0], -2), ([0, 2, 1, 0, 0], 1), ([0, 2, 1, 1, 1], -3), ([0, 3, 0, 0, 0], 1), ([0, 3, 0, 1, 1], -3), ([0, 3, 1, 1, 1], -2), ([0, 4, 0, 0, 1], -6), ([0, 4, 0, 1, 0], 3), ([0, 4, 0, 1, 1], 1), ([0, 4, 1, 0, 1], 1), ([0, 4, 1, 1, 0], -1), ([0, 5, 0, 0, 1], 1), ([0, 5, 0, 1, 0], -1), ([0, 5, 1, 0, 0], -1), ([0, 5, 1, 1, 1], 3)] 0 = true := by decide
#print axioms hardCase1

theorem hardCase2 : certCheck [4, 5, 8, 12] [4, 5, 8, 12] 4 1 2 [6, 7]
    [([0, 0, 0, 0, 0], -1), ([0, 0, 1, 0, 0], -3), ([0, 0, 1, 1, 1], 2), ([0, 1, 0, 1, 1], 1), ([0, 2, 1, 0, 0], 8), ([0, 2, 1, 1, 1], -3), ([0, 3, 0, 0, 0], 1), ([0, 3, 1, 1, 1], -2), ([0, 4, 0, 1, 1], -1), ([0, 4, 1, 0, 0], -6), ([0, 5, 1, 0, 0], 1), ([0, 5, 1, 1, 1], 3)] 0 = true := by decide
#print axioms hardCase2

theorem hardCase3 : certCheck [4, 5, 8, 14] [4, 5, 8, 14] 4 1 2 [6, 7]
    [([0, 0, 0, 0, 0], -1), ([0, 0, 0, 0, 1], -6), ([0, 0, 0, 1, 0], 3), ([0, 0, 1, 0, 0], 3), ([0, 0, 1, 1, 1], -1), ([0, 1, 0, 0, 0], -3), ([0, 1, 0, 1, 1], 1), ([0, 1, 1, 0, 1], 1), ([0, 1, 1, 1, 0], 1), ([0, 2, 0, 0, 1], 14), ([0, 2, 0, 1, 0], -4), ([0, 2, 1, 0, 0], -4), ([0, 3, 0, 0, 0], 4), ([0, 3, 1, 1, 1], -2), ([0, 4, 0, 0, 1], -9), ([0, 4, 0, 1, 1], -1), ([0, 4, 1, 0, 1], -1), ([0, 4, 1, 1, 0], -1), ([0, 5, 0, 0, 1], 1), ([0, 5, 0, 1, 0], 1), ([0, 5, 1, 0, 0], 1), ([0, 5, 1, 1, 1], 3)] 0 = true := by decide
#print axioms hardCase3
#print axioms dual_obstruction
#print axioms largePair13
#print axioms validProfiles
#print axioms rowwordWeights
end TwoProjection94
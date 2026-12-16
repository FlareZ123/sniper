import Std

namespace Hypertree40

-- The rational charge on a vertex in a tight support of size k+a.
def charge (k a : Rat) : Rat := (a + 1) / (k + a)

def excessSum (xs : List Rat) : Rat := xs.sum

def totalCharge (k : Rat) (xs : List Rat) : Rat := (xs.map (charge k)).sum

private theorem le_add_pair {a b c d : Rat} (h : a ≤ b) (h' : c ≤ d) : a+c ≤ b+d := by
  have h1 := (Rat.add_le_add_right (c:=c)).2 h
  have h2 := (Rat.add_le_add_left (c:=b)).2 h'
  exact Rat.le_trans h1 h2

private theorem mul_le_iff_of_pos {a b c : Rat} (hc : 0 < c) : a*c ≤ b*c ↔ a ≤ b :=
  ⟨fun h => Rat.le_of_mul_le_mul_right h hc, fun h => Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)⟩

-- Cross-multiplied one-support inequality, no approximation.
theorem charge_mul_lower (k a A : Rat) (hk : 1 ≤ k) (ha : 0 ≤ a) (hA : a ≤ A) :
    k*(k+A)*charge k a ≥ k+A+(k-1)*a := by
  have kp : 0 < k := by grind
  have ap : 0 < k+a := by grind
  have hp : 0 ≤ (k-1)*a*(A-a) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) ha) (by grind)
  apply (mul_le_iff_of_pos ap).1
  have he : (k*(k+A)*charge k a)*(k+a) = k*(k+A)*(a+1) := by
    unfold charge
    rw [Rat.mul_assoc, Rat.div_mul_cancel (Rat.ne_of_gt ap)]
  rw [he]
  grind

-- Sum the lower bound with any common upper bound A on every excess.
theorem sum_charge_mul_lower (k A : Rat) (xs : List Rat) (hk : 1 ≤ k)
    (hx : ∀ a ∈ xs, 0 ≤ a ∧ a ≤ A) :
    k*(k+A)*totalCharge k xs ≥ (xs.length : Rat)*(k+A)+(k-1)*xs.sum := by
  induction xs with
  | nil => simp [totalCharge, Rat.zero_add]
  | cons a xs ih =>
    have ha := hx a (by simp)
    have ht : ∀ b ∈ xs, 0 ≤ b ∧ b ≤ A := fun b hb => hx b (by simp [hb])
    have h1 := charge_mul_lower k a A hk ha.1 ha.2
    have h2 := ih ht
    have h3 := le_add_pair h1 h2
    simp only [totalCharge, List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at *
    grind

-- Every nonnegative entry is bounded by the sum.
theorem nonneg_sum (xs : List Rat) (hx : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.sum_cons]
    exact Rat.add_nonneg (hx a (by simp)) (ih (fun b hb => hx b (by simp [hb])))

theorem le_sum_of_mem (xs : List Rat) (hx : ∀ a ∈ xs, 0 ≤ a) (a : Rat) (ha : a ∈ xs) : a ≤ xs.sum := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    have hb := hx b (by simp)
    have ht : ∀ c ∈ xs, 0 ≤ c := fun c hc => hx c (by simp [hc])
    simp only [List.mem_cons] at ha
    simp only [List.sum_cons]
    rcases ha with h | h
    · subst b
      have hs := nonneg_sum xs ht
      grind
    · have h' := ih ht h
      grind

-- Local charge lower bound for all nonnegative finite lists, with A the total excess.
theorem local_lower (k : Rat) (xs : List Rat) (hk : 1 ≤ k) (hx : ∀ a ∈ xs, 0 ≤ a) :
    k*(k+xs.sum)*totalCharge k xs ≥ (xs.length : Rat)*(k+xs.sum)+(k-1)*xs.sum :=
  sum_charge_mul_lower k xs.sum xs hk (fun a ha => ⟨hx a ha, le_sum_of_mem xs hx a ha⟩)

-- Positivity of the low-degree margin. h=k-2-r, t=r-2, z=extra excess.
theorem low_degree_polynomial (h t z : Rat) (hh : 0 ≤ h) (ht : 0 ≤ t) (hz : 0 ≤ z) :
    let k := h+t+4
    let r := t+2
    let A := 1+h*(k-1)+z
    0 < (k-2)*(r*(k+A)+(k-1)*A)-k*(k+A)*(k-3) := by
  dsimp
  have hht : 0 ≤ h*t := Rat.mul_nonneg hh ht
  have h2 : 0 ≤ h*h := Rat.mul_nonneg hh hh
  have t2 : 0 ≤ t*t := Rat.mul_nonneg ht ht
  have h3 : 0 ≤ h*h*h := Rat.mul_nonneg h2 hh
  have t3 : 0 ≤ t*t*t := Rat.mul_nonneg t2 ht
  have p1 : 0 ≤ h*h*h*t := Rat.mul_nonneg h3 ht
  have p2 : 0 ≤ h*h*t*t := Rat.mul_nonneg (Rat.mul_nonneg h2 ht) ht
  have p3 : 0 ≤ h*h*t := Rat.mul_nonneg h2 ht
  have p4 : 0 ≤ h*t*t*t := Rat.mul_nonneg (Rat.mul_nonneg hht ht) ht
  have p5 : 0 ≤ h*t*t := Rat.mul_nonneg hht ht
  have p6 : 0 ≤ h*t*z := Rat.mul_nonneg hht hz
  have p7 : 0 ≤ h*z := Rat.mul_nonneg hh hz
  have p8 : 0 ≤ t*t*z := Rat.mul_nonneg t2 hz
  have p9 : 0 ≤ t*z := Rat.mul_nonneg ht hz
  grind

-- High-degree margin (r>=k-1), no coverage assumption needed.
theorem high_degree_polynomial (k r A : Rat) (hk : 4 ≤ k) (hr : k-1 ≤ r) (ha : 0 ≤ A) :
    0 < (k-2)*(r*(k+A)+(k-1)*A)-k*(k+A)*(k-3) := by
  have h1 : 0 ≤ (k-2)*(r-(k-1))*(k+A) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have h2 : 0 ≤ (k-2)*(k-1)*A := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) ha
  grind

-- This is the cross-multiplied margin for the actual average cost 1-k/n.
def margin (k n r A : Rat) : Rat :=
  n*(r*(k+A)+(k-1)*A)-(n-k)*k*(k+A)

-- The earlier fixed-threshold polynomial proves the base margin.
theorem base_margin (k r : Rat) (hk : 4 ≤ k) (hr : 2 ≤ r) (hr' : r ≤ k-2) :
    let n0 := (k-2)*(k-1)+2
    let A0 := n0-1-r*(k-1)
    0 < margin k n0 r A0 := by
  dsimp
  let n0 := (k-2)*(k-1)+2
  let A0 := n0-1-r*(k-1)
  change 0 < margin k n0 r A0
  let h := k-2-r
  let t := r-2
  have hh : 0 ≤ h := by dsimp [h]; grind
  have ht : 0 ≤ t := by dsimp [t]; grind
  have hP := low_degree_polynomial h t 0 hh ht (by decide)
  have ke : h+t+4 = k := by dsimp [h,t]; grind
  have re : t+2 = r := by dsimp [t]; grind
  have ae : 1+h*(k-1)+0 = A0 := by dsimp [A0,n0,h]; grind
  dsimp at hP
  rw [ke,re,ae] at hP
  have hA : 0 ≤ A0 := by
    have hp : 0 ≤ h*(k-1) := Rat.mul_nonneg hh (by grind)
    grind
  have hn : 0 < n0 := by
    have hp : 0 ≤ (k-2)*(k-1) := Rat.mul_nonneg (by grind) (by grind)
    dsimp [n0]; grind
  have hnle : n0 ≤ k*(k-2) := by dsimp [n0]; grind
  have h1 := Rat.mul_pos hn hP
  have h2 : 0 ≤ (k*(k-2)-n0)*k*(k+A0) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have he : (k-2)*margin k n0 r A0 =
      n0*((k-2)*(r*(k+A0)+(k-1)*A0)-k*(k+A0)*(k-3)) +
      (k*(k-2)-n0)*k*(k+A0) := by unfold margin; grind
  have hp : 0 < (k-2)*margin k n0 r A0 := by rw [he]; grind
  exact (Rat.mul_pos_iff_of_pos_left (by grind : 0 < k-2)).1 hp

-- Increasing n past n0 cannot spoil the local margin at low incidence degree.
theorem low_degree_margin (k n r A : Rat) (hk : 4 ≤ k) (hr : 2 ≤ r) (hr' : r ≤ k-2)
    (hn : (k-2)*(k-1)+2 ≤ n) (hcov : n-1 ≤ r*(k-1)+A) :
    0 < margin k n r A := by
  let n0 := (k-2)*(k-1)+2
  let A0 := n0-1-r*(k-1)
  let u := n-n0
  let z := A-(n-1-r*(k-1))
  have hu : 0 ≤ u := by dsimp [u,n0]; grind
  have hz : 0 ≤ z := by dsimp [z]; grind
  have hA0 : 0 ≤ A0 := by
    have h : 0 ≤ (k-2-r)*(k-1) := Rat.mul_nonneg (by grind) (by grind)
    dsimp [A0,n0]; grind
  have hn0 : 0 ≤ n0 := by
    have h : 0 ≤ (k-2)*(k-1) := Rat.mul_nonneg (by grind) (by grind)
    dsimp [n0]; grind
  have hnr : 0 ≤ n := by dsimp [u] at hu; grind
  have hcoef1 : 0 ≤ (r-1)*(n+A0)+r*k := by
    exact Rat.add_nonneg (Rat.mul_nonneg (by grind) (by grind)) (Rat.mul_nonneg (by grind) (by grind))
  have hcoef2 : 0 ≤ n*(r-1)+k*k := Rat.add_nonneg (Rat.mul_nonneg hnr (by grind)) (Rat.mul_nonneg (by grind) (by grind))
  have h1 := Rat.mul_nonneg hu hcoef1
  have h2 := Rat.mul_nonneg hz hcoef2
  have h0 := base_margin k r hk hr hr'
  change 0 < margin k n0 r A0 at h0
  have he : margin k n r A = margin k n0 r A0 + u*((r-1)*(n+A0)+r*k)+z*(n*(r-1)+k*k) := by
    unfold margin u z A0
    grind
  rw [he]
  grind

-- High incidence degree r>=k: any nonnegative excess works.
theorem large_degree_margin (k n r A : Rat) (hk : 4 ≤ k) (hn : 0 ≤ n) (hr : k ≤ r) (hA : 0 ≤ A) :
    0 < margin k n r A := by
  have h1 : 0 ≤ n*(r-k)*(k+A) := Rat.mul_nonneg (Rat.mul_nonneg hn (by grind)) (by grind)
  have h2 : 0 ≤ n*(k-1)*A := Rat.mul_nonneg (Rat.mul_nonneg hn (by grind)) hA
  have h3 : 0 < k*k*(k+A) := Rat.mul_pos (Rat.mul_pos (by grind) (by grind)) (by grind)
  unfold margin
  grind

-- The only intermediate degree is r=k-1.
theorem intermediate_degree_margin (k n A : Rat) (hk : 4 ≤ k) (hn : 0 < n)
    (hA : 0 ≤ A) (hcov : n-1 ≤ (k-1)*(k-1)+A) :
    0 < margin k n (k-1) A := by
  by_cases hn' : n < k*k
  · have h1 : 0 < (k*k-n)*(k+A) := Rat.mul_pos (by grind) (by grind)
    have h2 : 0 ≤ n*(k-1)*A := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hn) (by grind)) hA
    unfold margin
    grind
  · have hA' : 2*k-2 ≤ A := by grind
    have h1 : 0 ≤ (k-2)*(A-(2*k-2)) := Rat.mul_nonneg (by grind) (by grind)
    have h2 : 0 ≤ (k-4)*(2*k-2) := Rat.mul_nonneg (by grind) (by grind)
    have hc : 0 ≤ (k-2)*A-k := by grind
    have h3 : 0 ≤ n*((k-2)*A-k) := Rat.mul_nonneg (Rat.le_of_lt hn) hc
    have h4 : 0 < k*k*(k+A) := Rat.mul_pos (Rat.mul_pos (by grind) (by grind)) (by grind)
    unfold margin
    grind

-- A local list of support excesses covering n-1 other vertices has
-- cost share strictly larger than the global budget 1-k/n.
theorem local_strict (k n : Nat) (xs : List Rat) (hk : 4 ≤ k)
    (hn : ((k : Rat)-2)*((k : Rat)-1)+2 ≤ (n : Rat))
    (hr : 2 ≤ xs.length) (hx : ∀ a ∈ xs, 0 ≤ a)
    (hcov : (n : Rat)-1 ≤ (xs.length : Rat)*((k : Rat)-1)+xs.sum) :
    ((n : Rat)-(k : Rat)) < (n : Rat)*totalCharge k xs := by
  let K : Rat := k
  let N : Rat := n
  let R : Rat := xs.length
  let A := xs.sum
  have hk' : 4 ≤ K := by exact Rat.natCast_le_natCast.mpr hk
  have hr' : 2 ≤ R := by exact Rat.natCast_le_natCast.mpr hr
  have hA : 0 ≤ A := nonneg_sum xs hx
  have hN : 0 < N := by
    have h := Rat.mul_nonneg (a:=K-2) (b:=K-1) (by grind) (by grind)
    change (K-2)*(K-1)+2 ≤ N at hn
    grind
  change (K-2)*(K-1)+2 ≤ N at hn
  change N-1 ≤ R*(K-1)+A at hcov
  have hm : 0 < margin K N R A := by
    by_cases hlarge : k ≤ xs.length
    · apply large_degree_margin K N R A hk' (Rat.le_of_lt hN) (Rat.natCast_le_natCast.mpr hlarge) hA
    · by_cases heq : xs.length+1 = k
      · have heq' : R = K-1 := by
          have hh : (xs.length : Rat)+1 = (k : Rat) := by exact_mod_cast heq
          change R+1=K at hh
          grind
        rw [heq'] at hcov ⊢
        exact intermediate_degree_margin K N A hk' hN hA hcov
      · have hh : xs.length+2 ≤ k := by omega
        have hh' : R+2 ≤ K := by
          have hcast := Rat.natCast_le_natCast.mpr hh
          rw [Rat.natCast_add] at hcast
          exact hcast
        exact low_degree_margin K N R A hk' hr' (by grind) hn hcov
  have hlow := local_lower K xs (by grind) hx
  change K*(K+A)*totalCharge K xs ≥ R*(K+A)+(K-1)*A at hlow
  have hp := Rat.mul_le_mul_of_nonneg_left hlow (Rat.le_of_lt hN)
  have hpos : 0 < K*(K+A) := Rat.mul_pos (by grind) (by grind)
  change N-K < N*totalCharge K xs
  apply (Rat.mul_lt_mul_left hpos).1
  unfold margin at hm
  grind

-- A concrete finite pair cover. Repeated support sets are permitted, but a
-- support itself is a list of distinct vertices.
def incident {n : Nat} (Bs : List (List (Fin n))) (x : Fin n) : List (List (Fin n)) :=
  Bs.filter (fun B => B.contains x)

def extras {n : Nat} (k : Nat) (Bs : List (List (Fin n))) (x : Fin n) : List Rat :=
  (incident Bs x).map (fun B => (B.length : Rat)-(k : Rat))

def pairCover {n : Nat} (Bs : List (List (Fin n))) : Prop :=
  ∀ x y : Fin n, x ≠ y → ∃ B ∈ Bs, x ∈ B ∧ y ∈ B

def weightedCost {n : Nat} (k : Nat) (Bs : List (List (Fin n))) : Rat :=
  (Bs.map (fun B => (B.length : Rat)-(k : Rat)+1)).sum

theorem mem_incident {n : Nat} {Bs : List (List (Fin n))} {x : Fin n} {B : List (Fin n)} :
    B ∈ incident Bs x ↔ B ∈ Bs ∧ x ∈ B := by
  simp [incident, List.mem_filter]

-- Every other vertex occurs in the concatenation of the incident supports
-- with x removed. This is the exact finite pair-coverage counting step.
theorem neighbor_count {n : Nat} (Bs : List (List (Fin n))) (x : Fin n) (hc : pairCover Bs) :
    n-1 ≤ ((incident Bs x).map (fun B => B.length-1)).sum := by
  let U := (List.finRange n).erase x
  let L := incident Bs x
  let V := L.flatMap (fun B => B.erase x)
  have hU : U.Nodup := (List.nodup_finRange n).erase x
  have hUV : U ⊆ V := by
    intro y hy
    have hne : y ≠ x := ((List.nodup_finRange n).mem_erase_iff.mp hy).1
    rcases hc x y (Ne.symm hne) with ⟨B,hB,hx,hyB⟩
    exact List.mem_flatMap.mpr ⟨B,mem_incident.mpr ⟨hB,hx⟩,(List.mem_erase_of_ne hne).mpr hyB⟩
  have hlen := hU.length_le_of_subset hUV
  have h1 : U.length = n-1 := by
    dsimp [U]; rw [List.length_erase_of_mem (List.mem_finRange x), List.length_finRange]
  have h2 : V.length = (L.map (fun B => B.length-1)).sum := by
    dsimp [V]; rw [List.length_flatMap]
    congr 1
    apply List.map_congr_left
    intro B hB
    exact List.length_erase_of_mem (mem_incident.mp hB).2
  rw [h1,h2] at hlen
  exact hlen

-- A proper-support pair cover has at least two incident supports per point.
theorem incident_at_least_two {n : Nat} (Bs : List (List (Fin n))) (x : Fin n) (hc : pairCover Bs)
    (hn : 2 ≤ n) (hp : ∀ B ∈ Bs, B.length < n) : 2 ≤ (incident Bs x).length := by
  have hcount := neighbor_count Bs x hc
  generalize he : incident Bs x = L at hcount ⊢
  cases L with
  | nil => simp at hcount; omega
  | cons B L =>
    cases L with
    | nil =>
      have hB : B ∈ incident Bs x := by rw [he]; simp
      have hs := hp B (mem_incident.mp hB).1
      simp at hcount ⊢
      omega
    | cons C L => simp

private theorem cast_sub_one (a : Nat) (ha : 1 ≤ a) : ((a-1 : Nat) : Rat) = (a : Rat)-1 := by
  have h : a-1+1 = a := by omega
  have h' : ((a-1 : Nat):Rat)+1 = (a : Rat) := by exact_mod_cast h
  grind

private theorem neighbor_formula {n : Nat} (k : Nat) (L : List (List (Fin n)))
    (hk : 1 ≤ k) (hsize : ∀ B ∈ L, k ≤ B.length) :
    (((L.map (fun B => B.length-1)).sum : Nat):Rat) =
      (L.length : Rat)*((k : Rat)-1) + (L.map (fun B => (B.length : Rat)-(k : Rat))).sum := by
  induction L with
  | nil => simp [Rat.zero_add]
  | cons B L ih =>
    have hb := hsize B (by simp)
    have ht := ih (fun B hB => hsize B (by simp [hB]))
    have he := cast_sub_one B.length (by omega)
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at *
    grind

private theorem extras_nonneg {n k : Nat} (Bs : List (List (Fin n))) (x : Fin n)
    (hsize : ∀ B ∈ Bs, k ≤ B.length) : ∀ a ∈ extras k Bs x, 0 ≤ a := by
  intro a ha
  rcases List.mem_map.mp ha with ⟨B,hB,hEq⟩
  have h := Rat.natCast_le_natCast.mpr (hsize B (mem_incident.mp hB).1)
  rw [← hEq]
  grind

private theorem coverage_inequality {n k : Nat} (Bs : List (List (Fin n))) (x : Fin n)
    (hc : pairCover Bs) (hn : 1 ≤ n) (hk : 1 ≤ k) (hsize : ∀ B ∈ Bs, k ≤ B.length) :
    (n : Rat)-1 ≤ ((extras k Bs x).length : Rat)*((k : Rat)-1)+(extras k Bs x).sum := by
  have h := Rat.natCast_le_natCast.mpr (neighbor_count Bs x hc)
  rw [cast_sub_one n hn, neighbor_formula k (incident Bs x) hk (fun B hB => hsize B (mem_incident.mp hB).1)] at h
  simpa [extras] using h

private theorem sum_map_add {α : Type} (L : List α) (f g : α → Rat) :
    (L.map (fun x => f x+g x)).sum = (L.map f).sum+(L.map g).sum := by
  induction L with
  | nil => simp [Rat.zero_add]
  | cons a L ih => simp only [List.map_cons, List.sum_cons, ih]; grind

private theorem sum_map_mul {α : Type} (L : List α) (c : Rat) (f : α → Rat) :
    (L.map (fun x => c*f x)).sum = c*(L.map f).sum := by
  induction L with
  | nil => simp
  | cons a L ih => simp only [List.map_cons, List.sum_cons, ih]; grind

private theorem sum_indicators {α : Type} (L : List α) (p : α → Bool) (c : Rat) :
    (L.map (fun x => if p x then c else 0)).sum = ((L.filter p).length : Rat)*c := by
  induction L with
  | nil => simp
  | cons a L ih =>
    by_cases h : p a = true
    · simp [h,ih,Rat.natCast_add]; grind
    · simp [h,ih,Rat.zero_add]

private theorem filter_finRange_length {n : Nat} (B : List (Fin n)) (hB : B.Nodup) :
    ((List.finRange n).filter (fun x => B.contains x)).length = B.length := by
  let L := (List.finRange n).filter (fun x => B.contains x)
  have hL : L.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)
  have hLB : L ⊆ B := fun x hx => List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have hBL : B ⊆ L := fun x hx => List.mem_filter.mpr ⟨List.mem_finRange x,List.contains_iff_mem.mpr hx⟩
  exact Nat.le_antisymm (hL.length_le_of_subset hLB) (hB.length_le_of_subset hBL)

private def vertexWeight {n : Nat} (k : Nat) (B : List (Fin n)) (x : Fin n) : Rat :=
  if B.contains x then charge k ((B.length : Rat)-(k : Rat)) else 0

private theorem total_eq_row {n k : Nat} (Bs : List (List (Fin n))) (x : Fin n) :
    totalCharge k (extras k Bs x) = (Bs.map (fun B => vertexWeight k B x)).sum := by
  induction Bs with
  | nil => simp [totalCharge,extras,incident]
  | cons B Bs ih =>
    by_cases h : B.contains x = true
    · simp only [totalCharge,extras,incident,List.filter_cons,h,ite_true,List.map_cons,List.sum_cons,vertexWeight] at *
      rw [ih]
    · have h' : x ∉ B := fun hx => h (List.contains_iff_mem.mpr hx)
      simp [totalCharge,extras,incident,h',vertexWeight,Rat.zero_add] at *
      exact ih

private theorem column_sum {n k : Nat} (B : List (Fin n)) (hB : B.Nodup) (hsize : 1 ≤ B.length) :
    ((List.finRange n).map (fun x => vertexWeight k B x)).sum = (B.length : Rat)-(k : Rat)+1 := by
  unfold vertexWeight
  rw [sum_indicators, filter_finRange_length B hB]
  have hpos : 0 < (B.length : Rat) := Rat.natCast_lt_natCast.mpr (by omega : 0 < B.length)
  unfold charge
  have he : (k : Rat) + ((B.length : Rat)-(k : Rat)) = (B.length : Rat) := by grind
  rw [he,Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hpos)]

-- Exact double counting: the sum of vertex charges is precisely support cost.
theorem double_count {n k : Nat} (Bs : List (List (Fin n)))
    (hB : ∀ B ∈ Bs, B.Nodup ∧ 1 ≤ B.length) :
    ((List.finRange n).map (fun x => totalCharge k (extras k Bs x))).sum = weightedCost k Bs := by
  induction Bs with
  | nil =>
    unfold weightedCost
    have e : (fun x : Fin n => totalCharge k (extras k [] x)) = fun _ => (0 : Rat) := by funext x; rfl
    rw [e]
    induction List.finRange n with
    | nil => rfl
    | cons x L ih => simp [ih,Rat.zero_add]
  | cons B Bs ih =>
    have hB' := hB B (by simp)
    have ht := ih (fun C hC => hB C (by simp [hC]))
    have e : (fun x : Fin n => totalCharge k (extras k (B::Bs) x)) =
        fun x => vertexWeight k B x + totalCharge k (extras k Bs x) := by
      funext x
      rw [total_eq_row (B::Bs) x,total_eq_row Bs x]
      rfl
    rw [e,sum_map_add,column_sum B hB'.1 hB'.2,ht]
    rfl

private theorem sum_ge_const {α : Type} (L : List α) (f : α → Rat) (c : Rat)
    (h : ∀ x ∈ L, c ≤ f x) : (L.length : Rat)*c ≤ (L.map f).sum := by
  induction L with
  | nil => simp
  | cons x L ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hp := le_add_pair hx ht
    simp only [List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
    grind

private theorem sum_gt_const {α : Type} (L : List α) (f : α → Rat) (c : Rat)
    (h : ∀ x ∈ L, c < f x) (hne : L ≠ []) : (L.length : Rat)*c < (L.map f).sum := by
  cases L with
  | nil => contradiction
  | cons x L =>
    have hx := h x (by simp)
    have ht := sum_ge_const L f c (fun y hy => Rat.le_of_lt (h y (by simp [hy])))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add]
    grind

-- Main theorem: the entire finite weighted pair-cover bound, unbounded in n,k.
-- No input is a finite enumeration or a pre-assumed cost inequality.
theorem weighted_cover_bound {n k : Nat} (Bs : List (List (Fin n))) (hk : 4 ≤ k)
    (hsize : ∀ B ∈ Bs, B.Nodup ∧ k ≤ B.length ∧ B.length < n) (hc : pairCover Bs)
    (hbig : (k-2)*(k-1)+2 ≤ n) : (n : Rat)-(k : Rat) < weightedCost k Bs := by
  have hk2 : 2 ≤ k := by omega
  have hn : 2 ≤ n := by omega
  have hbig' : ((k : Rat)-2)*((k : Rat)-1)+2 ≤ (n : Rat) := by
    have h := Rat.natCast_le_natCast.mpr hbig
    have e1 : ((k-2 : Nat):Rat) = (k : Rat)-2 := by
      have e : k-2+2 = k := by omega
      have e' : ((k-2:Nat):Rat)+2 = (k : Rat) := by exact_mod_cast e
      grind
    rw [Rat.natCast_add,Rat.natCast_mul,e1,cast_sub_one k (by omega)] at h
    exact h
  have hloc : ∀ x : Fin n, (n : Rat)-(k : Rat) < (n : Rat)*totalCharge k (extras k Bs x) := by
    intro x
    apply local_strict k n (extras k Bs x) hk hbig'
    · simpa [extras] using incident_at_least_two Bs x hc hn (fun B hB => (hsize B hB).2.2)
    · exact extras_nonneg Bs x (fun B hB => (hsize B hB).2.1)
    · exact coverage_inequality Bs x hc (by omega) (by omega) (fun B hB => (hsize B hB).2.1)
  have hne : List.finRange n ≠ [] := by
    intro h
    have e := List.length_finRange (n:=n)
    rw [h] at e
    simp at e
    omega
  have hs := sum_gt_const (List.finRange n) (fun x => (n : Rat)*totalCharge k (extras k Bs x))
      ((n : Rat)-(k : Rat)) (fun x _ => hloc x) hne
  rw [List.length_finRange,sum_map_mul,double_count Bs (fun B hB => ⟨(hsize B hB).1,by have h := (hsize B hB).2.1; omega⟩)] at hs
  exact (Rat.mul_lt_mul_left (Rat.natCast_lt_natCast.mpr (by omega : 0 < n))).1 hs

end Hypertree40
#print axioms Hypertree40.charge_mul_lower
#print axioms Hypertree40.sum_charge_mul_lower
#print axioms Hypertree40.local_lower
#print axioms Hypertree40.low_degree_polynomial
#print axioms Hypertree40.high_degree_polynomial

#print axioms Hypertree40.base_margin
#print axioms Hypertree40.low_degree_margin
#print axioms Hypertree40.large_degree_margin
#print axioms Hypertree40.intermediate_degree_margin
#print axioms Hypertree40.local_strict

#print axioms Hypertree40.neighbor_count
#print axioms Hypertree40.incident_at_least_two
#print axioms Hypertree40.double_count
#print axioms Hypertree40.weighted_cover_bound

import Std

/-! Independent discrete counterexample to MO 512663.
No Mathlib, no numerical integration, no asymptotic assumptions in the theorem. -/
namespace SevaDiscrete42
set_option maxHeartbeats 1000000
set_option maxRecDepth 10000
set_option Elab.async false

abbrev T := Int × Int × Int

def prod (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun x => ys.map fun y => (x,y)

def triples (xs : List α) : List (α × α × α) := prod xs (prod xs xs)

theorem mem_prod {xs : List α} {ys : List β} {a : α} {b : β} :
    (a,b) ∈ prod xs ys ↔ a ∈ xs ∧ b ∈ ys := by
  simp [prod, List.mem_flatMap, List.mem_map]

theorem mem_triples {xs : List α} {t : α × α × α} :
    t ∈ triples xs ↔ t.1 ∈ xs ∧ t.2.1 ∈ xs ∧ t.2.2 ∈ xs := by
  rcases t with ⟨a,b,c⟩
  simp [triples, mem_prod]

theorem length_prod (xs : List α) (ys : List β) :
    (prod xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [prod]
  | cons x xs ih =>
    change ((ys.map fun y => (x,y)) ++ prod xs ys).length = (xs.length+1)*ys.length
    simp [ih, Nat.add_mul, Nat.add_comm]

theorem nodup_map_on {xs : List α} {f : α → β} (hn : xs.Nodup)
    (hi : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y, hy, he⟩ := List.mem_map.mp hm
      have h := hi y (List.mem_cons_of_mem _ hy) x (by simp) he
      exact hn.1 (h ▸ hy)
    · exact ih hn.2 (fun a ha b hb => hi a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))

theorem nodup_prod {xs : List α} {ys : List β} (hx : xs.Nodup) (hy : ys.Nodup) :
    (prod xs ys).Nodup := by
  unfold prod List.Nodup at *
  rw [List.pairwise_flatMap]
  constructor
  · intro x _
    exact hy.map _ (fun a b hab he => hab (congrArg Prod.snd he))
  · apply hx.imp
    intro a b hab x hx y hy he
    obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hx
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hy
    exact hab (congrArg Prod.fst he)

theorem nodup_triples {xs : List α} (h : xs.Nodup) : (triples xs).Nodup :=
  nodup_prod h (nodup_prod h h)

def cells : List Int := 0 :: (List.range 14).map (fun i : Nat => (i : Int) + 17)

theorem cells_length : cells.length = 15 := by decide

theorem cells_nodup : cells.Nodup := by decide

theorem cell_bounds {i : Int} (hi : i ∈ cells) : 0 ≤ i ∧ i < 48 := by
  simp [cells] at hi
  rcases hi with rfl | ⟨a,ha,rfl⟩
  · decide
  · omega

def cellGood (k : Int) (i : T) : Bool :=
  cells.contains ((i.1 + 2 * (i.2.1 - i.2.2) + k) % 48)

def goodCells (k : Int) : List T := (triples cells).filter (cellGood k)

def row (z : Int) : Nat := ((prod cells cells).filter (fun cd => cells.contains ((z+2*(cd.1-cd.2))%48))).length

theorem goodCells_rows (k : Int) : (goodCells k).length = (cells.map fun b => row (b+k)).sum := by
  change ((cells.flatMap fun b => (prod cells cells).map fun cd => (b,cd)).filter (cellGood k)).length = _
  rw [List.filter_flatMap, List.length_flatMap]
  simp only [List.filter_map,List.length_map,Function.comp_def]
  congr 1
  apply List.map_congr_left
  intro b _
  unfold row
  congr 1
  apply List.filter_congr
  intro cd _
  unfold cellGood
  have he : b + 2*(cd.1-cd.2) + k = (b+k)+2*(cd.1-cd.2) := by omega
  rw [he]

theorem cells_explicit : cells = [0,17,18,19,20,21,22,23,24,25,26,27,28,29,30] := by decide

theorem row_m2 : row (-2) = 46 := by decide
theorem row_m1 : row (-1) = 30 := by decide
theorem row_0 : row 0 = 47 := by decide
theorem row_1 : row 1 = 31 := by decide
theorem row_2 : row 2 = 46 := by decide
theorem row_15 : row 15 = 83 := by decide
theorem row_16 : row 16 = 89 := by decide
theorem row_17 : row 17 = 92 := by decide
theorem row_18 : row 18 = 97 := by decide
theorem row_19 : row 19 = 97 := by decide
theorem row_20 : row 20 = 101 := by decide
theorem row_21 : row 21 = 100 := by decide
theorem row_22 : row 22 = 104 := by decide
theorem row_23 : row 23 = 101 := by decide
theorem row_24 : row 24 = 105 := by decide
theorem row_25 : row 25 = 100 := by decide
theorem row_26 : row 26 = 104 := by decide
theorem row_27 : row 27 = 97 := by decide
theorem row_28 : row 28 = 101 := by decide
theorem row_29 : row 29 = 92 := by decide
theorem row_30 : row 30 = 97 := by decide
theorem row_31 : row 31 = 83 := by decide
theorem row_32 : row 32 = 89 := by decide

theorem row_sum_m2 (f : Int → Nat) : (cells.map fun b => f (b + (-2))).sum =
  f (-2) + (f (15) + (f (16) + (f (17) + (f (18) + (f (19) + (f (20) + (f (21) + (f (22) + (f (23) + (f (24) + (f (25) + (f (26) + (f (27) + (f (28) + (0))))))))))))))) := by
  simp only [cells_explicit,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rfl

theorem row_sum_m1 (f : Int → Nat) : (cells.map fun b => f (b + (-1))).sum =
  f (-1) + (f (16) + (f (17) + (f (18) + (f (19) + (f (20) + (f (21) + (f (22) + (f (23) + (f (24) + (f (25) + (f (26) + (f (27) + (f (28) + (f (29) + (0))))))))))))))) := by
  simp only [cells_explicit,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rfl

theorem row_sum_0 (f : Int → Nat) : (cells.map fun b => f (b + (0))).sum =
  f (0) + (f (17) + (f (18) + (f (19) + (f (20) + (f (21) + (f (22) + (f (23) + (f (24) + (f (25) + (f (26) + (f (27) + (f (28) + (f (29) + (f (30) + (0))))))))))))))) := by
  simp only [cells_explicit,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rfl

theorem row_sum_1 (f : Int → Nat) : (cells.map fun b => f (b + (1))).sum =
  f (1) + (f (18) + (f (19) + (f (20) + (f (21) + (f (22) + (f (23) + (f (24) + (f (25) + (f (26) + (f (27) + (f (28) + (f (29) + (f (30) + (f (31) + (0))))))))))))))) := by
  simp only [cells_explicit,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rfl

theorem row_sum_2 (f : Int → Nat) : (cells.map fun b => f (b + (2))).sum =
  f (2) + (f (19) + (f (20) + (f (21) + (f (22) + (f (23) + (f (24) + (f (25) + (f (26) + (f (27) + (f (28) + (f (29) + (f (30) + (f (31) + (f (32) + (0))))))))))))))) := by
  simp only [cells_explicit,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rfl

section
attribute [local irreducible] row goodCells

theorem count_m2 : (goodCells (-2)).length = 1417 := by
  have h := (goodCells_rows (-2)).trans (row_sum_m2 row)
  simp only [row_m2,row_15,row_16,row_17,row_18,row_19,row_20,row_21,row_22,row_23,row_24,row_25,row_26,row_27,row_28] at h
  exact h.trans (by decide)
theorem count_m1 : (goodCells (-1)).length = 1410 := by
  have h := (goodCells_rows (-1)).trans (row_sum_m1 row)
  simp only [row_m1,row_16,row_17,row_18,row_19,row_20,row_21,row_22,row_23,row_24,row_25,row_26,row_27,row_28,row_29] at h
  exact h.trans (by decide)
theorem count_0 : (goodCells 0).length = 1435 := by
  have h := (goodCells_rows (0)).trans (row_sum_0 row)
  simp only [row_0,row_17,row_18,row_19,row_20,row_21,row_22,row_23,row_24,row_25,row_26,row_27,row_28,row_29,row_30] at h
  exact h.trans (by decide)
theorem count_1 : (goodCells 1).length = 1410 := by
  have h := (goodCells_rows (1)).trans (row_sum_1 row)
  simp only [row_1,row_18,row_19,row_20,row_21,row_22,row_23,row_24,row_25,row_26,row_27,row_28,row_29,row_30,row_31] at h
  exact h.trans (by decide)
theorem count_2 : (goodCells 2).length = 1417 := by
  have h := (goodCells_rows (2)).trans (row_sum_2 row)
  simp only [row_2,row_19,row_20,row_21,row_22,row_23,row_24,row_25,row_26,row_27,row_28,row_29,row_30,row_31,row_32] at h
  exact h.trans (by decide)

theorem carry_table : ((goodCells (-2)).length, (goodCells (-1)).length,
    (goodCells 0).length, (goodCells 1).length, (goodCells 2).length) =
    (1417,1410,1435,1410,1417) := by simp only [count_m2,count_m1,count_0,count_1,count_2]

theorem carry_count (k : Int) (hk1 : -2 ≤ k) (hk2 : k ≤ 2) :
    1410 ≤ (goodCells k).length := by
  have h : k = -2 ∨ k = -1 ∨ k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl <;> simp only [count_m2,count_m1,count_0,count_1,count_2] <;> decide
end

def vals (m : Nat) : List Int := (List.range m).map Int.ofNat

theorem mem_vals {m : Nat} {t : Int} : t ∈ vals m ↔ 0 ≤ t ∧ t < (m : Int) := by
  constructor
  · intro h
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp h
    have hlt := List.mem_range.mp ha
    change 0 ≤ (a : Int) ∧ (a : Int) < (m : Int)
    omega
  · rintro ⟨h0,hm⟩
    apply List.mem_map.mpr
    exact ⟨t.toNat, List.mem_range.mpr (by omega), Int.toNat_of_nonneg h0⟩

theorem vals_nodup (m : Nat) : (vals m).Nodup := by
  unfold vals List.Nodup
  exact List.nodup_range.map _ (fun a b hab he => hab (Int.ofNat_inj.mp he))

def encode (m : Nat) (i t : Int) : Int := (m : Int)*i+t

theorem decode_encode (m : Nat) (hm : 0 < m) (i t : Int) (ht0 : 0 ≤ t) (ht : t < (m : Int)) :
    encode m i t / (m : Int) = i ∧ encode m i t % (m : Int) = t := by
  apply (Int.ediv_emod_unique (by omega : 0 < (m : Int))).mpr
  exact ⟨by simp [encode, Int.add_comm], ht0, ht⟩

def A (m : Nat) : List Int := (prod cells (vals m)).map fun it => encode m it.1 it.2

theorem A_length (m : Nat) : (A m).length = 15*m := by
  simp [A, length_prod, cells_length, vals]

theorem mem_A {m : Nat} {a : Int} : a ∈ A m ↔ ∃ i ∈ cells, ∃ t, 0 ≤ t ∧ t < (m : Int) ∧ encode m i t = a := by
  unfold A
  constructor
  · intro h
    obtain ⟨⟨i,t⟩,hit,rfl⟩ := List.mem_map.mp h
    obtain ⟨hi,ht⟩ := mem_prod.mp hit
    exact ⟨i,hi,t,(mem_vals.mp ht).1,(mem_vals.mp ht).2,rfl⟩
  · rintro ⟨i,hi,t,h0,ht,rfl⟩
    exact List.mem_map.mpr ⟨(i,t),mem_prod.mpr ⟨hi,mem_vals.mpr ⟨h0,ht⟩⟩,rfl⟩

theorem A_nodup (m : Nat) (hm : 0 < m) : (A m).Nodup := by
  apply nodup_map_on (nodup_prod cells_nodup (vals_nodup m))
  rintro ⟨i,t⟩ hit ⟨j,u⟩ hju he
  obtain ⟨_,ht⟩ := mem_prod.mp hit
  obtain ⟨_,hu⟩ := mem_prod.mp hju
  have dt := decode_encode m hm i t (mem_vals.mp ht).1 (mem_vals.mp ht).2
  have du := decode_encode m hm j u (mem_vals.mp hu).1 (mem_vals.mp hu).2
  change encode m i t = encode m j u at he
  rw [he] at dt
  exact Prod.ext (dt.1.symm.trans du.1) (dt.2.symm.trans du.2)

theorem A_range {m r : Nat} {a : Int} (ha : a ∈ A m) : 0 ≤ a ∧ a < ((48*m+r : Nat) : Int) := by
  obtain ⟨i,hi,t,h0,ht,rfl⟩ := mem_A.mp ha
  obtain ⟨hi0,hi48⟩ := cell_bounds hi
  have hmul0 := Int.mul_nonneg (by omega : 0 ≤ (m : Int)) hi0
  have hmul47 := Int.mul_le_mul_of_nonneg_left (by omega : i ≤ 47) (by omega : 0 ≤ (m : Int))
  unfold encode
  simp only [Int.natCast_add, Int.natCast_mul] at *
  omega

-- A second parameterization of offset triples uses the carry remainder u.
def mid (m r : Nat) : List Int := (List.range (m-4*r)).map (fun i : Nat => (i : Int) + 2*(r : Int))

def params (m r : Nat) : List T := prod (mid m r) (prod (vals m) (vals m))

theorem mid_bounds {m r : Nat} (hm : 4*r ≤ m) {u : Int} (hu : u ∈ mid m r) :
    2*(r : Int) ≤ u ∧ u < (m : Int)-2*(r : Int) := by
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hu
  have := List.mem_range.mp ha
  omega

theorem mid_nodup (m r : Nat) : (mid m r).Nodup := by
  unfold mid List.Nodup
  exact List.nodup_range.map _ (fun a b hab he => hab (by omega))

theorem params_nodup (m r : Nat) : (params m r).Nodup :=
  nodup_prod (mid_nodup m r) (nodup_prod (vals_nodup m) (vals_nodup m))

theorem params_length (m r : Nat) : (params m r).length = (m-4*r)*m*m := by
  simp [params, mid, vals, length_prod, Nat.mul_assoc]

theorem params_bounds {m r : Nat} (hm : 4*r ≤ m) {t : T} (ht : t ∈ params m r) :
    (2*(r : Int) ≤ t.1 ∧ t.1 < (m : Int)-2*(r : Int)) ∧
    (0 ≤ t.2.1 ∧ t.2.1 < (m : Int)) ∧ (0 ≤ t.2.2 ∧ t.2.2 < (m : Int)) := by
  rcases t with ⟨u,v,w⟩
  unfold params at ht
  obtain ⟨hu,hvw⟩ := mem_prod.mp ht
  obtain ⟨hv,hw⟩ := mem_prod.mp hvw
  exact ⟨mid_bounds hm hu,mem_vals.mp hv,mem_vals.mp hw⟩

def t2 (m : Nat) (t : T) : Int := (t.1-2*(t.2.1-t.2.2)) % (m : Int)

def residual (m : Nat) (t : T) : Int := t2 m t + 2*(t.2.1-t.2.2)

def carry (m : Nat) (t : T) : Int := residual m t / (m : Int)

theorem t2_bounds {m : Nat} (hm : 0 < m) (t : T) : 0 ≤ t2 m t ∧ t2 m t < (m : Int) :=
  ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ (by omega)⟩

theorem remainder_eq {m : Nat} (_hm : 0 < m) (t : T) (h0 : 0 ≤ t.1) (h1 : t.1 < (m : Int)) :
    residual m t % (m : Int) = t.1 := by
  unfold residual t2
  rw [Int.emod_add_emod]
  have he : t.1 - 2*(t.2.1-t.2.2) + 2*(t.2.1-t.2.2) = t.1 := by omega
  rw [he, Int.emod_eq_of_lt h0 h1]

theorem carry_bounds {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) {t : T} (ht : t ∈ params m r) :
    -2 ≤ carry m t ∧ carry m t ≤ 2 := by
  obtain ⟨_,hv,hw⟩ := params_bounds h4 ht
  have h2 := t2_bounds hm t
  have h0 : 0 < (m : Int) := by omega
  unfold carry
  constructor
  · apply (Int.le_ediv_iff_mul_le h0).mpr
    unfold residual
    omega
  · have hlt : residual m t / (m : Int) < 3 := by
      apply (Int.ediv_lt_iff_lt_mul h0).mpr
      unfold residual
      omega
    omega

def encodeTrip (m : Nat) (t i : T) : T :=
  (encode m i.1 (t2 m t), encode m i.2.1 t.2.1, encode m i.2.2 t.2.2)

def raw (t : T) : Int := t.1 + 2*(t.2.1-t.2.2)

def validTriples (p : Nat) (xs : List Int) : List T :=
  (triples xs).filter fun t => xs.contains (raw t % (p : Int))

def valid (m p : Nat) : List T := validTriples p (A m)

def witnesses (m r : Nat) : List T := (params m r).flatMap fun t =>
  (goodCells (carry m t)).map (encodeTrip m t)

-- The carry-dependent cell test is a genuine sufficient condition for a solution
-- modulo p=48m+r, not just modulo 48m.
theorem raw_mem_A {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) {t i : T}
    (ht : t ∈ params m r) (hi : i ∈ goodCells (carry m t)) :
    raw (encodeTrip m t i) % ((48*m+r : Nat) : Int) ∈ A m := by
  obtain ⟨hu,hv,hw⟩ := params_bounds h4 ht
  have hcarry := carry_bounds hm h4 ht
  have h2 := t2_bounds hm t
  have hrem := remainder_eq hm t (by omega) (by omega)
  have hdecomp := Int.emod_add_ediv_mul (residual m t) (m : Int)
  change residual m t % (m : Int) + carry m t * (m : Int) = residual m t at hdecomp
  rw [hrem] at hdecomp
  obtain ⟨hitr,hic⟩ := List.mem_filter.mp hi
  obtain ⟨hi1,hi2,hi3⟩ := mem_triples.mp hitr
  have hi1b := cell_bounds hi1
  have hi2b := cell_bounds hi2
  have hi3b := cell_bounds hi3
  let s := i.1 + 2*(i.2.1-i.2.2) + carry m t
  let j := s % 48
  let l := s / 48
  have hj : j ∈ cells := List.contains_iff_mem.mp hic
  have hl : -2 ≤ l ∧ l ≤ 2 := by
    change -2 ≤ s / 48 ∧ s / 48 ≤ 2
    unfold s
    omega
  have hs : j + l * 48 = s := Int.emod_add_ediv_mul s 48
  let u' := t.1 - l*(r : Int)
  have hlow := Int.mul_le_mul_of_nonneg_right hl.1 (by omega : 0 ≤ (r : Int))
  have hhigh := Int.mul_le_mul_of_nonneg_right hl.2 (by omega : 0 ≤ (r : Int))
  have hu' : 0 ≤ u' ∧ u' < (m : Int) := by
    unfold u'
    omega
  have hmem : encode m j u' ∈ A m := mem_A.mpr ⟨j,hj,u',hu'.1,hu'.2,rfl⟩
  have hrange := A_range (r:=r) hmem
  have he : raw (encodeTrip m t i) = encode m j u' + l*((48*m+r : Nat) : Int) := by
    have hmul := congrArg (fun x : Int => (m : Int)*x) hs
    unfold raw encodeTrip encode u' s at *
    simp only [Int.natCast_add, Int.natCast_mul, Int.mul_add, Int.mul_sub] at *
    unfold residual at hdecomp
    grind
  rw [he, Int.add_mul_emod_self_right, Int.emod_eq_of_lt hrange.1 hrange.2]
  exact hmem

-- Decode all six parameters from the three encoded residues.
def recoverCells (m : Nat) (x : T) : T :=
  (x.1 / (m : Int), x.2.1 / (m : Int), x.2.2 / (m : Int))

def recoverParams (m : Nat) (x : T) : T :=
  ((x.1 % (m : Int) + 2*(x.2.1 % (m : Int)-x.2.2 % (m : Int))) % (m : Int),
    x.2.1 % (m : Int), x.2.2 % (m : Int))

theorem recover_encode {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) {t : T}
    (ht : t ∈ params m r) (i : T) :
    recoverCells m (encodeTrip m t i) = i ∧ recoverParams m (encodeTrip m t i) = t := by
  obtain ⟨hu,hv,hw⟩ := params_bounds h4 ht
  have h2 := t2_bounds hm t
  have hrem := remainder_eq hm t (by omega) (by omega)
  have d1 := decode_encode m hm i.1 (t2 m t) h2.1 h2.2
  have d2 := decode_encode m hm i.2.1 t.2.1 hv.1 hv.2
  have d3 := decode_encode m hm i.2.2 t.2.2 hw.1 hw.2
  constructor
  · simp only [recoverCells, encodeTrip, d1.1, d2.1, d3.1]
  · simp only [recoverParams, encodeTrip, d1.2, d2.2, d3.2]
    change (residual m t % (m : Int), t.2.1,t.2.2) = t
    rw [hrem]

theorem nodup_flatMap_on {xs : List α} {f : α → List β} (hn : xs.Nodup)
    (hinside : ∀ x ∈ xs, (f x).Nodup)
    (hdisj : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → ∀ x ∈ f a, ∀ y ∈ f b, x ≠ y) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨hinside a (by simp), ih hn.2 (fun x hx => hinside x (List.mem_cons_of_mem _ hx))
      (fun a ha b hb => hdisj a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb)), ?_⟩
    intro x hx y hy
    obtain ⟨b,hb,hyb⟩ := List.mem_flatMap.mp hy
    exact hdisj a (by simp) b (List.mem_cons_of_mem _ hb) (fun h => hn.1 (h ▸ hb)) x hx y hyb

theorem witnesses_nodup {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) :
    (witnesses m r).Nodup := by
  unfold witnesses
  apply nodup_flatMap_on (params_nodup m r)
  · intro t ht
    apply nodup_map_on ((nodup_triples cells_nodup).filter (cellGood (carry m t)))
    intro i _ j _ he
    have di := (recover_encode hm h4 ht i).1
    have dj := (recover_encode hm h4 ht j).1
    rw [he] at di
    exact di.symm.trans dj
  · intro t ht u hu hne x hx y hy he
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
    have dt := (recover_encode hm h4 ht i).2
    have du := (recover_encode hm h4 hu j).2
    rw [he] at dt
    exact hne (dt.symm.trans du)

theorem witnesses_subset {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) :
    witnesses m r ⊆ valid m (48*m+r) := by
  intro x hx
  obtain ⟨t,ht,hx⟩ := List.mem_flatMap.mp hx
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
  obtain ⟨hu,hv,hw⟩ := params_bounds h4 ht
  have h2 := t2_bounds hm t
  obtain ⟨hi1,hi2,hi3⟩ := mem_triples.mp (List.mem_filter.mp hi).1
  have h1 : encode m i.1 (t2 m t) ∈ A m := mem_A.mpr ⟨i.1,hi1,t2 m t,h2.1,h2.2,rfl⟩
  have h2' : encode m i.2.1 t.2.1 ∈ A m := mem_A.mpr ⟨i.2.1,hi2,t.2.1,hv.1,hv.2,rfl⟩
  have h3 : encode m i.2.2 t.2.2 ∈ A m := mem_A.mpr ⟨i.2.2,hi3,t.2.2,hw.1,hw.2,rfl⟩
  exact List.mem_filter.mpr ⟨mem_triples.mpr ⟨h1,h2',h3⟩,
    List.contains_iff_mem.mpr (raw_mem_A hm h4 ht hi)⟩

theorem length_flatMap_lower {xs : List α} {f : α → List β} {c : Nat}
    (h : ∀ x ∈ xs, c ≤ (f x).length) : c*xs.length ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    rw [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem energy_lower {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) :
    1410*((m-4*r)*m*m) ≤ (valid m (48*m+r)).length := by
  have hlen : 1410*(params m r).length ≤ (witnesses m r).length := by
    apply length_flatMap_lower
    intro t ht
    rw [List.length_map]
    exact carry_count _ (carry_bounds hm h4 ht).1 (carry_bounds hm h4 ht).2
  rw [params_length] at hlen
  exact Nat.le_trans hlen ((witnesses_nodup hm h4).length_le_of_subset (witnesses_subset hm h4))

-- Literal ordered quadruples; the congruence is a1-a2=2(a3-a4) mod p.
def solutions (p : Nat) (xs : List Int) : List (Int × T) :=
  (prod xs (triples xs)).filter fun q => (q.1 - raw q.2) % (p : Int) == 0

theorem solutions_length {p : Nat} {xs : List Int} (hn : xs.Nodup)
    (hr : ∀ x ∈ xs, 0 ≤ x ∧ x < (p : Int)) :
    (solutions p xs).length = (validTriples p xs).length := by
  let f : T → Int × T := fun t => (raw t % (p : Int),t)
  have hn1 : (solutions p xs).Nodup := (nodup_prod hn (nodup_triples hn)).filter _
  have hn2 : ((validTriples p xs).map f).Nodup := by
    apply nodup_map_on ((nodup_triples hn).filter _)
    intro a _ b _ he
    exact congrArg Prod.snd he
  have hperm : (solutions p xs).Perm ((validTriples p xs).map f) := by
    apply (List.perm_ext_iff_of_nodup hn1 hn2).mpr
    rintro ⟨a,t⟩
    constructor
    · intro h
      obtain ⟨hmem,hmod⟩ := List.mem_filter.mp h
      obtain ⟨ha,ht⟩ := mem_prod.mp hmem
      have he : a % (p : Int) = raw t % (p : Int) := by
        apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
        exact beq_iff_eq.mp hmod
      rw [Int.emod_eq_of_lt (hr a ha).1 (hr a ha).2] at he
      exact List.mem_map.mpr ⟨t,List.mem_filter.mpr ⟨ht,List.contains_iff_mem.mpr (he ▸ ha)⟩,Prod.ext he.symm rfl⟩
    · intro h
      obtain ⟨u,hu,he⟩ := List.mem_map.mp h
      have hut : u = t := congrArg Prod.snd he
      subst u
      have ha : raw t % (p : Int) = a := congrArg Prod.fst he
      obtain ⟨ht,hmem⟩ := List.mem_filter.mp hu
      have ham : a ∈ xs := ha ▸ (List.contains_iff_mem.mp hmem)
      apply List.mem_filter.mpr
      refine ⟨mem_prod.mpr ⟨ham,ht⟩,beq_iff_eq.mpr ?_⟩
      apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mp
      rw [Int.emod_eq_of_lt (hr a ham).1 (hr a ham).2,ha]
  simpa using hperm.length_eq

theorem literal_energy_lower {m r : Nat} (hm : 0 < m) (h4 : 4*r ≤ m) :
    1410*((m-4*r)*m*m) ≤ (solutions (48*m+r) (A m)).length := by
  rw [solutions_length (A_nodup m hm) (fun x hx => A_range (r:=r) hx)]
  exact energy_lower hm h4

-- A fixed positive excess: 751/1800 = 5/12 + 1/1800.
theorem quantitative {m r : Nat} (hm : 150000 ≤ m) (hr : r < 48) :
    1800 * (solutions (48*m+r) (A m)).length ≥ 751 * (A m).length^3 := by
  have h4 : 4*r ≤ m := by omega
  have hlo := literal_energy_lower (by omega : 0 < m) h4
  have hlin : 751 * 15^3 * m ≤ 1800*1410*(m-4*r) := by omega
  have hmul := Nat.mul_le_mul_right (m*m) hlin
  have hmul2 := Nat.mul_le_mul_left 1800 hlo
  rw [A_length]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at *
  grind

theorem density {m r : Nat} (hm : 0 < m) : 3*(A m).length < 48*m+r := by
  rw [A_length]
  omega

-- Every sufficiently large modulus, hence in particular every prime modulus.
theorem counterexample_all_large (p : Nat) (hp : 7200000 ≤ p) :
    ∃ xs : List Int, xs.Nodup ∧ (∀ x ∈ xs, 0 ≤ x ∧ x < (p : Int)) ∧
      xs.length = 15*(p/48) ∧ 3*xs.length < p ∧
      1800*(solutions p xs).length ≥ 751*xs.length^3 := by
  let m := p/48
  let r := p%48
  have he : 48*m+r = p := Nat.div_add_mod p 48
  have hr : r < 48 := Nat.mod_lt p (by decide)
  have hm : 150000 ≤ m := by omega
  refine ⟨A m,A_nodup m (by omega),?_,A_length m,?_,?_⟩
  · rw [← he]
    exact fun x hx => A_range (r:=r) hx
  · rw [← he]
    exact density (r:=r) (by omega)
  · rw [← he]
    exact quantitative hm hr

#print axioms carry_table
#print axioms raw_mem_A
#print axioms witnesses_nodup
#print axioms literal_energy_lower
#print axioms counterexample_all_large
end SevaDiscrete42

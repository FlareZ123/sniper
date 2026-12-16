import RotationDiscrepancy81
import EulerSplice88

/-! A concrete rotation-system interpretation of the abstract sign theorem.
Number the adjacent local pairs globally by `Fin m`; at a vertex the local
pairs are the increasing subsequence with that owner. Every even-degree
rotation system admits such a numbering: cut each circular order at any dart,
pair consecutive darts, then concatenate the lists of pairs over vertices.
The two darts of a pair are distinguished by a Boolean. The edge matching
is an arbitrary fixed-point-free involution, including parallel edges/loops. -/
namespace RotatedEuler88
open EulerSplice88
open RotationDiscrepancy81 (segment)
variable {V : Type} [DecidableEq V] {m : Nat}
abbrev Dart (m : Nat) := Fin m × Bool

def pair (d : Dart m) : Dart m := (d.1, !d.2)
@[simp] theorem pair_pair (d : Dart m) : pair (pair d) = d := by
  rcases d with ⟨i,b⟩
  cases b <;> rfl
theorem pair_free (d : Dart m) : pair d ≠ d := by
  rcases d with ⟨i,b⟩
  cases b <;> simp [pair]

def allDarts (m : Nat) : List (Dart m) :=
  (List.finRange m).flatMap (fun i => [(i,false),(i,true)])

theorem mem_allDarts (d : Dart m) : d ∈ allDarts m := by
  rcases d with ⟨i,b⟩
  apply List.mem_flatMap.mpr
  refine ⟨i, List.mem_finRange i, ?_⟩
  cases b <;> simp

theorem allDarts_nodup (m : Nat) : (allDarts m).Nodup := by
  unfold allDarts List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · intro i hi
    simp
  · apply (List.nodup_finRange m).imp
    intro a b hab x hx y hy he
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
      exact hab (congrArg Prod.fst he)

theorem nodup_map_of_inj {A B : Type} {f : A → B} {l : List A}
    (hi : ∀ a b, f a = f b → a = b) (h : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2⟩
    intro hm
    obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
    exact h.1 (hi b a he ▸ hb)

theorem map_allDarts_perm (f : Dart m → Dart m) (hf : ∀ d, f (f d) = d) :
    ((allDarts m).map f).Perm (allDarts m) := by
  have hi : ∀ a b, f a = f b → a = b := by
    intro a b h
    simpa [hf] using congrArg f h
  apply (List.perm_ext_iff_of_nodup (nodup_map_of_inj hi (allDarts_nodup m))
    (allDarts_nodup m)).mpr
  intro d
  constructor
  · intro _
    exact mem_allDarts d
  · intro _
    exact List.mem_map.mpr ⟨f d, mem_allDarts _, hf d⟩

def arc (owner : Fin m → V) (mate : Dart m → Dart m) (d : Dart m) :
    Arc V (Dart m) := ⟨owner d.1, owner (mate d).1, d⟩

def arcs (owner : Fin m → V) (mate : Dart m → Dart m) (sign : Dart m → Bool) :
    List (Arc V (Dart m)) := ((allDarts m).filter sign).map (arc owner mate)

omit [DecidableEq V] in
theorem arc_mem_iff (owner : Fin m → V) (mate : Dart m → Dart m)
    (sign : Dart m → Bool) (d : Dart m) :
    arc owner mate d ∈ arcs owner mate sign ↔ sign d = true := by
  unfold arcs
  constructor
  · intro h
    obtain ⟨e, he, heq⟩ := List.mem_map.mp h
    have hed : e = d := congrArg Arc.label heq
    subst e
    exact (List.mem_filter.mp he).2
  · intro h
    exact List.mem_map.mpr ⟨d, List.mem_filter.mpr ⟨mem_allDarts d,h⟩, rfl⟩

theorem arcs_balanced (owner : Fin m → V) (mate : Dart m → Dart m)
    (sign : Dart m → Bool) (hm : ∀ d, mate (mate d) = d)
    (hs : ∀ d, sign (mate d) = !sign d) (hp : ∀ d, sign (pair d) = !sign d) :
    Balanced (arcs owner mate sign) := by
  intro v
  have hc := (map_allDarts_perm mate hm).countP_eq
    (fun d => decide (owner (mate d).1 = v) && sign d)
  rw [List.countP_map] at hc
  simp only [Function.comp_def, hm, hs] at hc
  have hc' := (map_allDarts_perm pair pair_pair).countP_eq
    (fun d => decide (owner d.1 = v) && sign d)
  rw [List.countP_map] at hc'
  simp only [Function.comp_def, pair] at hc'
  -- Fold pair back in the sign term if simplification unfolded it first.
  change (allDarts m).countP (fun d => decide (owner d.1 = v) && sign (pair d)) = _ at hc'
  simp only [hp] at hc'
  unfold out inc arcs
  rw [List.countP_map, List.countP_map, List.countP_filter, List.countP_filter]
  change (allDarts m).countP (fun d => decide (owner d.1 = v) && sign d) =
    (allDarts m).countP (fun d => decide (owner (mate d).1 = v) && sign d)
  exact hc'.symm.trans hc

/-- Weak connectedness on the nonisolated dart support. A graph cut is
constant across every edge iff it is constant on the connected component. -/
def DartConnected (owner : Fin m → V) (mate : Dart m → Dart m) : Prop :=
  ∀ p : V → Prop, (∀ d, p (owner d.1) ↔ p (owner (mate d).1)) →
    ∀ d e : Dart m, p (owner d.1) → p (owner e.1)

omit [DecidableEq V] in
theorem arcs_connected (owner : Fin m → V) (mate : Dart m → Dart m)
    (sign : Dart m → Bool) (hm : ∀ d, mate (mate d) = d)
    (hs : ∀ d, sign (mate d) = !sign d) (hc : DartConnected owner mate) :
    Connected (arcs owner mate sign) := by
  intro p hcut a ha b hb hpa
  have hd : ∀ d, p (owner d.1) ↔ p (owner (mate d).1) := by
    intro d
    by_cases h : sign d = true
    · exact hcut (arc owner mate d) ((arc_mem_iff owner mate sign d).mpr h)
    · have h' : sign (mate d) = true := by
        rw [hs]
        cases hh : sign d <;> simp_all
      have hh := hcut (arc owner mate (mate d)) ((arc_mem_iff owner mate sign _).mpr h')
      simpa [arc, hm] using hh.symm
  unfold arcs at ha hb
  obtain ⟨d, hdmem, rfl⟩ := List.mem_map.mp ha
  obtain ⟨e, hemem, rfl⟩ := List.mem_map.mp hb
  exact hc p hd d e hpa

def localPairs (owner : Fin m → V) (v : V) : List (Fin m) :=
  (List.finRange m).filter (fun i => decide (owner i = v))

theorem mem_localPairs (owner : Fin m → V) (v : V) (i : Fin m) :
    i ∈ localPairs owner v ↔ owner i = v := by
  simp [localPairs, List.mem_filter, List.mem_finRange]

/-- For a nonisolated vertex, repeat its literal circular dart order on Nat.
Index 2j is the false dart of pair j, index 2j+1 the true dart. -/
def periodicDart (owner : Fin m → V) (v : V)
    (h : 0 < (localPairs owner v).length) (j : Nat) : Dart m :=
  ((localPairs owner v)[(j / 2) % (localPairs owner v).length]'(Nat.mod_lt _ h),
    j % 2 == 1)

def unitSign {D : Type} (sign : D → Bool) (d : D) : Int := if sign d then 1 else -1

def sequence (owner : Fin m → V) (sign : Dart m → Bool) (v : V)
    (h : 0 < (localPairs owner v).length) (j : Nat) : Int :=
  unitSign sign (periodicDart owner v h j)

theorem periodicDart_pair (owner : Fin m → V) (v : V)
    (h : 0 < (localPairs owner v).length) (k : Nat) :
    periodicDart owner v h (2*k+1) = pair (periodicDart owner v h (2*k)) := by
  have h0 : (2*k)/2 = k := by omega
  have h1 : (2*k+1)/2 = k := by omega
  have hm0 : (2*k)%2 = 0 := by omega
  have hm1 : (2*k+1)%2 = 1 := by omega
  simp [periodicDart, pair, h0, h1, hm0, hm1]

theorem periodicDart_period (owner : Fin m → V) (v : V)
    (h : 0 < (localPairs owner v).length) (j : Nat) :
    periodicDart owner v h (j+2*(localPairs owner v).length) = periodicDart owner v h j := by
  let n := (localPairs owner v).length
  have hd : (j+2*n)/2 = j/2+n := by omega
  have hm : (j+2*n)%2 = j%2 := by omega
  have hmod : (j/2+n)%n = (j/2)%n := by simp
  simp [periodicDart, ← show n = (localPairs owner v).length from rfl, hd, hm, hmod]

theorem sequence_unit (owner : Fin m → V) (sign : Dart m → Bool) (v : V)
    (h : 0 < (localPairs owner v).length) (j : Nat) :
    -1 ≤ sequence owner sign v h j ∧ sequence owner sign v h j ≤ 1 := by
  unfold sequence unitSign
  split <;> omega

theorem sequence_cancel (owner : Fin m → V) (sign : Dart m → Bool) (v : V)
    (hp : ∀ d, sign (pair d) = !sign d)
    (h : 0 < (localPairs owner v).length) (k : Nat) :
    sequence owner sign v h (2*k) + sequence owner sign v h (2*k+1) = 0 := by
  unfold sequence unitSign
  rw [periodicDart_pair owner v h k, hp]
  cases sign (periodicDart owner v h (2*k)) <;> decide

theorem circular_segment_bound (owner : Fin m → V) (sign : Dart m → Bool) (v : V)
    (hp : ∀ d, sign (pair d) = !sign d)
    (h : 0 < (localPairs owner v).length) (i l : Nat) :
    -2 ≤ segment (sequence owner sign v h) i l ∧
      segment (sequence owner sign v h) i l ≤ 2 :=
  RotationDiscrepancy81.segment_bound _ (sequence_cancel owner sign v hp h)
    (sequence_unit owner sign v h) i l


theorem localPairs_nodup (owner : Fin m → V) (v : V) :
    (localPairs owner v).Nodup := (List.nodup_finRange m).filter _

theorem periodicDart_owner (owner : Fin m → V) (v : V)
    (h : 0 < (localPairs owner v).length) (j : Nat) :
    owner (periodicDart owner v h j).1 = v :=
  (mem_localPairs owner v _).mp (List.getElem_mem _)

theorem periodicDart_covers (owner : Fin m → V) (v : V)
    (h : 0 < (localPairs owner v).length) (d : Dart m) (hd : owner d.1 = v) :
    ∃ j, j < 2*(localPairs owner v).length ∧ periodicDart owner v h j = d := by
  obtain ⟨i, hi, he⟩ := List.getElem_of_mem ((mem_localPairs owner v d.1).mpr hd)
  rcases d with ⟨a,b⟩
  change (localPairs owner v)[i] = a at he
  cases b
  · refine ⟨2*i, by omega, ?_⟩
    have hdiv : (2*i)/2 = i := by omega
    have hmod : (2*i)%2 = 0 := by omega
    simp [periodicDart, hdiv, hmod, Nat.mod_eq_of_lt hi, he]
  · refine ⟨2*i+1, by omega, ?_⟩
    have hdiv : (2*i+1)/2 = i := by omega
    have hmod : (2*i+1)%2 = 1 := by omega
    simp [periodicDart, hdiv, hmod, Nat.mod_eq_of_lt hi, he]

theorem periodicDart_injective_period (owner : Fin m → V) (v : V)
    (h : 0 < (localPairs owner v).length) (i j : Nat)
    (hi : i < 2*(localPairs owner v).length) (hj : j < 2*(localPairs owner v).length)
    (he : periodicDart owner v h i = periodicDart owner v h j) : i = j := by
  have hdivi : i/2 < (localPairs owner v).length := by omega
  have hdivj : j/2 < (localPairs owner v).length := by omega
  have heq : (localPairs owner v)[i/2] = (localPairs owner v)[j/2] := by
    have heq := congrArg Prod.fst he
    simpa [periodicDart, Nat.mod_eq_of_lt hdivi, Nat.mod_eq_of_lt hdivj] using heq
  have hdiv : i/2 = j/2 := (List.Nodup.getElem_inj (localPairs_nodup owner v)).mp heq
  have hrem : (i%2 == 1) = (j%2 == 1) := congrArg Prod.snd he
  have him : i%2 = 0 ∨ i%2 = 1 := by omega
  have hjm : j%2 = 0 ∨ j%2 = 1 := by omega
  rcases him with him | him <;> rcases hjm with hjm | hjm <;>
    simp [him,hjm] at hrem <;> omega

/-- The actual list of darts in a cyclic segment, starting at index i,
with length l. Repeated periods are allowed; ordinary cyclic segments have
l no greater than the period. -/
def segmentDarts {D : Type} (f : Nat → D) (i : Nat) : Nat → List D
  | 0 => []
  | l+1 => segmentDarts f i l ++ [f (i+l)]

theorem signed_segment_counts {D : Type} (f : Nat → D) (sign : D → Bool)
    (i l : Nat) :
    segment (fun j => if sign (f j) then (1 : Int) else -1) i l =
      Int.ofNat ((segmentDarts f i l).countP sign) -
      Int.ofNat ((segmentDarts f i l).countP (fun d => !sign d)) := by
  induction l with
  | zero => rfl
  | succ l ih =>
    rw [segmentDarts, RotationDiscrepancy81.segment, ih]
    rw [List.countP_append, List.countP_append]
    cases hs : sign (f (i+l)) <;> simp [hs] <;> omega

omit [DecidableEq V] in
theorem arcs_nodup (owner : Fin m → V) (mate : Dart m → Dart m)
    (sign : Dart m → Bool) : (arcs owner mate sign).Nodup := by
  apply nodup_map_of_inj
  · intro a b h
    exact congrArg Arc.label h
  · exact (allDarts_nodup m).filter sign

omit [DecidableEq V] in
theorem arcs_start (owner : Fin m → V) (mate : Dart m → Dart m)
    (sign : Dart m → Bool) (hp : ∀ d, sign (pair d) = !sign d)
    (root : V) (hr : m = 0 ∨ ∃ i : Fin m, owner i = root) :
    arcs owner mate sign = [] ∨ Occurs root (arcs owner mate sign) := by
  rcases hr with hm | ⟨i, hi⟩
  · subst m
    left
    rfl
  · right
    by_cases h : sign (i,false) = true
    · exact ⟨arc owner mate (i,false), (arc_mem_iff owner mate sign _).mpr h, hi⟩
    · have h' : sign (i,true) = true := by
        have he := hp (i,false)
        change sign (i,true) = !sign (i,false) at he
        rw [he]
        cases hs : sign (i,false) <;> simp_all
      exact ⟨arc owner mate (i,true), (arc_mem_iff owner mate sign _).mpr h', hi⟩

/-- Full finite rotation-system theorem. The tour is a single closed ordered
list of labelled arcs. For every edge orbit, exactly one of its two oriented
representatives occurs, no arc is repeated, and the actual in/out count
difference on every cyclic segment is in [-2,2]. -/
theorem rotated_euler (owner : Fin m → V) (mate : Dart m → Dart m)
    (hm : ∀ d, mate (mate d) = d) (hf : ∀ d, mate d ≠ d)
    (hc : DartConnected owner mate) (root : V)
    (hr : m = 0 ∨ ∃ i : Fin m, owner i = root) :
    ∃ sign : Dart m → Bool, ∃ tour : List (Arc V (Dart m)),
      (arcs owner mate sign).Perm tour ∧ Walk root tour root ∧ tour.Nodup ∧
      (∀ d, sign (mate d) = !sign d) ∧
      (∀ d, (arc owner mate d ∈ tour ↔ sign d = true) ∧
        (arc owner mate (mate d) ∈ tour ↔ sign d = false)) ∧
      (∀ v (h : 0 < (localPairs owner v).length) i l,
        let seg := segmentDarts (periodicDart owner v h) i l;
        let diff := Int.ofNat (seg.countP sign) - Int.ofNat (seg.countP (fun d => !sign d));
        (-2 : Int) ≤ diff ∧ diff ≤ 2) := by
  let step : Bool → Dart m → Dart m := fun b => if b then mate else pair
  have hi : ∀ b d, step b (step b d) = d := by
    intro b d
    cases b <;> simp [step, hm]
  have hfree : ∀ b d, step b d ≠ d := by
    intro b d
    cases b <;> simp [step, hf, pair_free]
  obtain ⟨sign, hs⟩ := RotationDiscrepancy81.two_involutions_bipartite step hi hfree
  have hsm : ∀ d, sign (mate d) = !sign d := hs true
  have hsp : ∀ d, sign (pair d) = !sign d := hs false
  obtain ⟨tour, hperm, hw⟩ := euler_tour (arcs owner mate sign) root
    (arcs_connected owner mate sign hm hsm hc)
    (arcs_balanced owner mate sign hm hsm hsp) (arcs_start owner mate sign hsp root hr)
  refine ⟨sign, tour, hperm, hw, hperm.nodup (arcs_nodup owner mate sign), hsm, ?_, ?_⟩
  · intro d
    constructor
    · exact hperm.mem_iff.symm.trans (arc_mem_iff owner mate sign d)
    · rw [← hperm.mem_iff, arc_mem_iff, hsm]
      cases sign d <;> decide
  · intro v h i l
    dsimp
    have hcount := signed_segment_counts (periodicDart owner v h) sign i l
    change segment (sequence owner sign v h) i l = _ at hcount
    simpa [hcount] using circular_segment_bound owner sign v hsp h i l

/-- Literal K5 witness with rotation rows (1,3,2,4), (0,3,2,4),
(0,3,1,4), (0,1,2,4), (0,1,2,3). Each vertex owns two pairs. -/
def k5Owner (i : Fin 10) : Fin 5 := ⟨i.val/2, by omega⟩
def dartIndex (d : Dart 10) : Fin 20 :=
  ⟨2*d.1.val + (if d.2 then 1 else 0), by
    have h := d.1.isLt
    cases d.2 <;> simp <;> omega⟩
def indexDart (i : Fin 20) : Dart 10 := ⟨⟨i.val/2, by omega⟩, i.val%2 == 1⟩
def k5Table : Array (Fin 20) := #[4,12,8,16,0,13,10,17,2,14,6,18,1,5,9,19,3,7,11,15]
def k5Mate (d : Dart 10) : Dart 10 :=
  indexDart (k5Table[(dartIndex d).val]'(by
    have h := (dartIndex d).isLt
    simp [k5Table]))

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem k5_involution : ∀ i : Fin 10, ∀ b : Bool, k5Mate (k5Mate (i,b)) = (i,b) := by decide
set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem k5_free : ∀ i : Fin 10, ∀ b : Bool, k5Mate (i,b) ≠ (i,b) := by decide
set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem k5_no_loop : ∀ i : Fin 10, ∀ b : Bool, k5Owner (k5Mate (i,b)).1 ≠ k5Owner i := by decide
set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem k5_complete : ∀ u v : Fin 5, u ≠ v →
    ∃ i : Fin 10, ∃ b : Bool, k5Owner i = u ∧ k5Owner (k5Mate (i,b)).1 = v := by decide
set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem k5_simple : ∀ i j : Fin 10, ∀ b c : Bool,
    k5Owner i = k5Owner j → k5Owner (k5Mate (i,b)).1 = k5Owner (k5Mate (j,c)).1 →
    (i,b) = (j,c) := by decide

theorem k5_connected : DartConnected k5Owner k5Mate := by
  intro p h d e hp
  by_cases he : k5Owner d.1 = k5Owner e.1
  · rwa [← he]
  · obtain ⟨i,b,hi,hj⟩ := k5_complete _ _ he
    have h' := (h (i,b)).mp (hi.symm ▸ hp)
    exact hj ▸ h'

theorem k5_pair_count : ∀ v : Fin 5, (localPairs k5Owner v).length = 2 := by decide

theorem k5_positive (v : Fin 5) : 0 < (localPairs k5Owner v).length := by
  rw [k5_pair_count]
  decide

theorem adjacent_opposite {D : Type} (sign : D → Bool) (x y : D)
    (h : -1 ≤ unitSign sign x + unitSign sign y ∧ unitSign sign x + unitSign sign y ≤ 1) :
    sign x = !sign y := by
  cases hx : sign x <;> cases hy : sign y <;> simp_all [unitSign]

theorem even_positions_same (sign : Dart 10 → Bool)
    (h : ∀ v (hv : 0 < (localPairs k5Owner v).length) i, i < 2*(localPairs k5Owner v).length →
      -1 ≤ segment (sequence k5Owner sign v hv) i 2 ∧
        segment (sequence k5Owner sign v hv) i 2 ≤ 1) (v : Fin 5) :
    sign (periodicDart k5Owner v (k5_positive v) 0) =
      sign (periodicDart k5Owner v (k5_positive v) 2) := by
  let d := periodicDart k5Owner v (k5_positive v)
  have h0 := h v (k5_positive v) 0 (by rw [k5_pair_count]; decide)
  have h1 := h v (k5_positive v) 1 (by rw [k5_pair_count]; decide)
  have hop0 : sign (d 0) = !sign (d 1) := by
    apply adjacent_opposite sign
    simpa [d, sequence, RotationDiscrepancy81.segment] using h0
  have hop1 : sign (d 1) = !sign (d 2) := by
    apply adjacent_opposite sign
    simpa [d, sequence, RotationDiscrepancy81.segment] using h1
  change sign (d 0) = sign (d 2)
  rw [hop0, hop1]
  simp

/-- The actual K5 cyclic orders force a contradiction even for the three
triangle vertices' length-two segments. No orientation, let alone Euler
tour, can attain discrepancy one. -/
theorem k5_no_discrepancy_one (sign : Dart 10 → Bool)
    (hs : ∀ d, sign (k5Mate d) = !sign d) :
    ¬ (∀ v (hv : 0 < (localPairs k5Owner v).length) i, i < 2*(localPairs k5Owner v).length →
      -1 ≤ segment (sequence k5Owner sign v hv) i 2 ∧
        segment (sequence k5Owner sign v hv) i 2 ≤ 1) := by
  intro h
  have h0 : sign (0,false) = sign (1,false) := by
    exact even_positions_same sign h 0
  have h1 : sign (2,false) = sign (3,false) := by
    exact even_positions_same sign h 1
  have h2 : sign (4,false) = sign (5,false) := by
    exact even_positions_same sign h 2
  have a : sign (2,false) = !sign (0,false) := hs (0,false)
  have b : sign (4,false) = !sign (1,false) := hs (1,false)
  have c : sign (5,false) = !sign (3,false) := hs (3,false)
  rw [← h0] at b
  rw [← h1] at c
  rw [← h2] at c
  rw [a] at c
  rw [b] at c
  cases hz : sign (0,false) <;> simp [hz] at c

/-- The sharpness statement uses literal in/out counts, not a surrogate norm. -/
theorem k5_counts_no_one (sign : Dart 10 → Bool)
    (hs : ∀ d, sign (k5Mate d) = !sign d) :
    ¬ (∀ v (hv : 0 < (localPairs k5Owner v).length) i, i < 2*(localPairs k5Owner v).length →
      let seg := segmentDarts (periodicDart k5Owner v hv) i 2;
      let diff := (seg.countP sign : Int) - (seg.countP (fun d => !sign d) : Int);
      (-1 : Int) ≤ diff ∧ diff ≤ 1) := by
  intro h
  apply k5_no_discrepancy_one sign hs
  intro v hv i hi
  have hc := signed_segment_counts (periodicDart k5Owner v hv) sign i 2
  change segment (sequence k5Owner sign v hv) i 2 = _ at hc
  simpa [hc] using h v hv i hi


#print axioms arcs_balanced
#print axioms arcs_connected
#print axioms periodicDart_period
#print axioms periodicDart_covers
#print axioms periodicDart_injective_period
#print axioms signed_segment_counts
#print axioms rotated_euler
#print axioms k5_involution
#print axioms k5_free
#print axioms k5_no_loop
#print axioms k5_complete
#print axioms k5_simple
#print axioms k5_connected
#print axioms k5_counts_no_one
end RotatedEuler88

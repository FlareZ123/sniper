import Std

/-! Finite-list counting bridges for the mixed-transversal overlap.
The additive-group statements establishing the hypotheses are in the manuscript. -/
namespace GohMixed25

variable {α : Type} [DecidableEq α]

def meet (X Y : List α) : List α := X.filter (fun a => decide (a ∈ Y))

theorem commonSubset (A X Y : List α) (hA : A.Nodup)
    (hx : A ⊆ X) (hy : A ⊆ Y) : A.length ≤ (meet X Y).length := by
  apply hA.length_le_of_subset
  intro a ha
  exact List.mem_filter.mpr ⟨hx ha, decide_eq_true (hy ha)⟩

theorem disjointCommonSubsets (A Q X Y : List α) (hA : A.Nodup)
    (hQ : Q.Nodup) (hd : ∀ a ∈ A, ∀ q ∈ Q, a ≠ q)
    (hAX : A ⊆ X) (hAY : A ⊆ Y) (hQX : Q ⊆ X) (hQY : Q ⊆ Y) :
    A.length + Q.length ≤ (meet X Y).length := by
  have hn : (A ++ Q).Nodup := List.nodup_append.mpr ⟨hA, hQ, hd⟩
  have hx : A ++ Q ⊆ X := by
    intro a ha
    exact (List.mem_append.mp ha).elim (fun h => hAX h) (fun h => hQX h)
  have hy : A ++ Q ⊆ Y := by
    intro a ha
    exact (List.mem_append.mp ha).elim (fun h => hAY h) (fun h => hQY h)
  simpa only [List.length_append] using commonSubset (A ++ Q) X Y hn hx hy

omit [DecidableEq α] in
private theorem partitionLength (l : List α) (f : α → Bool) :
    (l.filter f).length + (l.filter fun x => !(f x)).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : f a <;> simp [h] <;> omega

/-- A common A-pool plus the part of a common U-pool not already in A.
If the U-pool's overlap with A is confined to the pure D-pool, this gives
exactly the cardinality correction used in each signed parity lane. -/
theorem mixedMissingOverlap (A Q Dpure X Y : List α) (hA : A.Nodup)
    (hQ : Q.Nodup) (hAX : A ⊆ X) (hAY : A ⊆ Y)
    (hQX : Q ⊆ X) (hQY : Q ⊆ Y)
    (hcap : ∀ a ∈ Q, a ∈ A → a ∈ Dpure) :
    A.length + (Q.length - Dpure.length) ≤ (meet X Y).length := by
  let Qin := Q.filter (fun a => decide (a ∈ A))
  let Qout := Q.filter (fun a => !(decide (a ∈ A)))
  have hpart : Qin.length + Qout.length = Q.length := partitionLength Q (fun a => decide (a ∈ A))
  have hni : Qin.Nodup := List.Nodup.sublist (List.filter_sublist) hQ
  have hno : Qout.Nodup := List.Nodup.sublist (List.filter_sublist) hQ
  have hqin : Qin ⊆ Dpure := by
    intro a ha
    have hh := List.mem_filter.mp ha
    exact hcap a hh.1 (of_decide_eq_true hh.2)
  have hlen := hni.length_le_of_subset hqin
  have hdis : ∀ a ∈ A, ∀ q ∈ Qout, a ≠ q := by
    intro a ha q hq heq
    subst q
    have hh := (List.mem_filter.mp hq).2
    simp [ha] at hh
  have hxo : Qout ⊆ X := by
    intro a ha
    exact hQX (List.mem_filter.mp ha).1
  have hyo : Qout ⊆ Y := by
    intro a ha
    exact hQY (List.mem_filter.mp ha).1
  have hov := disjointCommonSubsets A Qout X Y hA hno hdis hAX hAY hxo hyo
  omega

/-- If each translated U-pool loses at most K points, the intersection in a
fixed parity lane is at least max(u1,u2)-K. -/
theorem laneLower (u1 u2 K q : Nat) (h1 : u1 ≤ q+K) (h2 : u2 ≤ q+K) :
    max u1 u2 - K ≤ q := by omega

theorem laneCorrection (a q pure u1 u2 K ov : Nat)
    (h1 : u1 ≤ q+K) (h2 : u2 ≤ q+K) (hov : a+(q-pure) ≤ ov) :
    a + ((max u1 u2 - K)-pure) ≤ ov := by omega

/-- The aggregate strict reduction uses the even/odd overlap formula. -/
theorem evenLaneToK (p a k i : Nat) (h : i+k ≤ a) :
    p-2*(a-i) ≤ p-2*k := by omega
theorem oddLaneToK (k i : Nat) (h : i ≤ k) : 2*i ≤ 2*k := by omega

#print axioms commonSubset
#print axioms disjointCommonSubsets
#print axioms mixedMissingOverlap
#print axioms laneLower
#print axioms laneCorrection
#print axioms evenLaneToK
#print axioms oddLaneToK
end GohMixed25

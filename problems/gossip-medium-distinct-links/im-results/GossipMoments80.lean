import GossipCalls80

/-! Outer-block second moment, using chronological calls as the reverse
of the reachability schedule. Each active endpoint contributes the smaller
of the two pre-call knowledge sizes; each undirected call is counted twice.
The remaining graph component charge bound is a separate argument. -/
namespace GossipMoments80
open GossipBlock80 GossipPortal80 GossipCalls80

def sumOver (l : List α) (f : α → Nat) : Nat := (l.map f).sum

theorem sumOver_mono (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x) :
    sumOver l f ≤ sumOver l g := by
  induction l with
  | nil => simp [sumOver]
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [sumOver] at ht ⊢
    omega

theorem sumOver_add (l : List α) (f g : α → Nat) :
    sumOver l (fun x => f x + g x) = sumOver l f + sumOver l g := by
  induction l with
  | nil => rfl
  | cons x l ih => simp [sumOver] at ih ⊢; omega

theorem sumOver_mul (l : List α) (f : α → Nat) (k : Nat) :
    sumOver l (fun x => k*f x) = k*sumOver l f := by
  induction l with
  | nil => simp [sumOver]
  | cons x l ih => simp [sumOver] at ih ⊢; rw [Nat.mul_add,ih]

theorem sumOver_const (l : List α) (k : Nat) : sumOver l (fun _ => k) = l.length*k := by
  induction l with
  | nil => simp [sumOver]
  | cons x l ih => simp [sumOver] at ih ⊢; rw [ih,Nat.succ_mul,Nat.add_comm]

theorem sumOver_filter (l : List α) (p : α → Bool) (f : α → Nat) :
    sumOver l (fun x => if p x then f x else 0) = sumOver (l.filter p) f := by
  induction l with
  | nil => rfl
  | cons x l ih => cases hp : p x <;> simp [sumOver,hp] at ih ⊢ <;> omega

theorem sumOver_append (l m : List α) (f : α → Nat) :
    sumOver (l++m) f = sumOver l f + sumOver m f := by simp [sumOver,List.sum_append]

theorem involution_perm (r : Round n) (hr : ∀ v, r (r v) = v) :
    ((List.finRange n).map r).Perm (List.finRange n) := by
  have hn := List.nodup_finRange n
  have hm : ((List.finRange n).map r).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply List.Pairwise.imp _ (List.nodup_iff_pairwise_ne.mp hn)
    intro a b hab he
    exact hab (by simpa [hr] using congrArg r he)
  apply (List.perm_ext_iff_of_nodup hm hn).mpr
  intro v
  simp only [List.mem_finRange,List.mem_map]
  exact ⟨fun _ => trivial,fun _ => ⟨r v,trivial,hr v⟩⟩

theorem involution_sum (r : Round n) (hr : ∀ v, r (r v) = v) (f : V n → Nat) :
    sumOver (List.finRange n) (fun v => f (r v)) = sumOver (List.finRange n) f := by
  have h := ((involution_perm r hr).map f).sum_nat
  simpa [sumOver,List.map_map,Function.comp_def] using h

def sizeAt (s : Schedule n) (v : V n) : Nat := (reachSet s v).length

theorem sizeAt_upper (s : Schedule n) (v : V n) : sizeAt s v ≤ 2^s.length := reachSet_upper s v

theorem sizeAt_idle (r : Round n) (s : Schedule n) (v : V n) (h : r v = v) :
    sizeAt (r::s) v = sizeAt s v := by
  have he (w : V n) : w ∈ reachSet (r::s) v ↔ w ∈ reachSet s v := by
    simp [mem_reachSet,Reach,histories,h]
  have hn1 := uniq_nodup (histories (r::s) v)
  have hn2 := uniq_nodup (histories s v)
  exact Nat.le_antisymm (hn1.length_le_of_subset (fun w hw => (he w).mp hw))
    (hn2.length_le_of_subset (fun w hw => (he w).mpr hw))

theorem sizeAt_union (r : Round n) (s : Schedule n) (v : V n) :
    sizeAt (r::s) v ≤ sizeAt s v + sizeAt s (r v) := by
  have sub : reachSet (r::s) v ⊆ reachSet s v ++ reachSet s (r v) := by
    intro w hw
    simp only [mem_reachSet,Reach,histories,List.mem_append] at hw ⊢
    exact hw
  have h := (uniq_nodup (histories (r::s) v)).length_le_of_subset sub
  simpa [sizeAt,reachSet,List.length_append] using h

def endpointMin (r : Round n) (s : Schedule n) (v : V n) : Nat :=
  if r v = v then 0 else min (sizeAt s v) (sizeAt s (r v))

def endpointCharge (r : Round n) (s : Schedule n) : Nat := sumOver (List.finRange n) (endpointMin r s)

def chargeSum : Schedule n → Nat
  | [] => 0
  | r::rs => chargeSum rs + endpointCharge r rs

theorem mul_min_upper (x y K : Nat) (hx : x ≤ K) (hy : y ≤ K) : x*y ≤ K*min x y := by
  rcases Nat.le_total x y with h | h
  · rw [Nat.min_eq_left h,Nat.mul_comm x y]
    exact Nat.mul_le_mul_right x hy
  · rw [Nat.min_eq_right h]
    exact Nat.mul_le_mul_right y hx

theorem vertex_square (r : Round n) (s : Schedule n) (v : V n) :
    sizeAt (r::s) v * sizeAt (r::s) v ≤
      sizeAt s v * sizeAt s v + sizeAt s (r v)*sizeAt s (r v) +
      (2*2^s.length)*endpointMin r s v := by
  by_cases h : r v = v
  · rw [sizeAt_idle r s v h]
    simp [endpointMin,h]
  · have hb := sizeAt_union r s v
    have hs := Nat.mul_le_mul hb hb
    have hm := mul_min_upper (sizeAt s v) (sizeAt s (r v)) (2^s.length) (sizeAt_upper s v) (sizeAt_upper s (r v))
    rw [endpointMin,ite_eq_right h,Nat.mul_assoc]
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_comm (sizeAt s (r v)) (sizeAt s v)] at hs
    omega

theorem second_moment_step (r : Round n) (s : Schedule n) (hr : ∀ v, r (r v) = v) :
    moment (r::s) ≤ 2*moment s + (2*2^s.length)*endpointCharge r s := by
  let vs := List.finRange n
  let a := fun v : V n => sizeAt s v * sizeAt s v
  let b := fun v : V n => sizeAt s (r v) * sizeAt s (r v)
  let c := fun v : V n => (2*2^s.length)*endpointMin r s v
  have h := sumOver_mono vs (fun v => sizeAt (r::s) v * sizeAt (r::s) v)
    (fun v => a v + b v + c v) (fun v _ => vertex_square r s v)
  rw [sumOver_add,sumOver_add] at h
  have hb : sumOver vs b = sumOver vs a := involution_sum r hr a
  rw [hb] at h
  have hc : sumOver vs c = (2*2^s.length)*endpointCharge r s := sumOver_mul vs (endpointMin r s) _
  rw [hc] at h
  change moment (r::s) ≤ moment s + moment s + _ at h
  omega

theorem moment_nil (n : Nat) : moment ([] : Schedule n) = n := by
  change sumOver (List.finRange n) (fun v => sizeAt [] v * sizeAt [] v) = n
  have he : (fun v : V n => sizeAt [] v * sizeAt [] v) = fun _ => 1 := by
    funext v; simp [sizeAt,reachSet,histories,uniq]
  rw [he,sumOver_const,List.length_finRange,Nat.mul_one]

theorem second_moment_bound (s : Schedule n) (hv : valid s) :
    moment s ≤ 2^s.length * (n + chargeSum s) := by
  induction s with
  | nil => simp [moment_nil,chargeSum]
  | cons r s ih =>
    have h := second_moment_step r s (hv r (by simp))
    have ht := ih (fun q hq => hv q (by simp [hq]))
    have hm := Nat.mul_le_mul_left 2 ht
    simp only [List.length_cons,Nat.pow_succ,chargeSum]
    calc
      moment (r::s) ≤ 2*moment s + (2*2^s.length)*endpointCharge r s := h
      _ ≤ 2*(2^s.length*(n+chargeSum s)) + (2*2^s.length)*endpointCharge r s := Nat.add_le_add_right hm _
      _ = _ := by
        simp only [Nat.mul_add]
        ac_rfl

#print axioms second_moment_step
#print axioms second_moment_bound
end GossipMoments80

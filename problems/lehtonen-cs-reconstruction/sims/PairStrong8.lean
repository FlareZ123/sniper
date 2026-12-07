import Std

/-! Core all-size certificates for strong reconstruction from disjoint-pair decks.
The literal deck interpretation, transfer paths on ordered cs states, and order
reassembling theorem are supplied by the accompanying analytic manuscript. -/
namespace PairStrong8

private theorem fresh_set_nodup {a : Type} {xs : List a} {z : a}
    (hn : xs.Nodup) (hz : z ∉ xs) (i : Nat) : (xs.set i z).Nodup := by
  induction xs generalizing i with
  | nil => simp
  | cons x xs ih =>
    have hx : x ∉ xs := (List.nodup_cons.mp hn).1
    have hxs : xs.Nodup := (List.nodup_cons.mp hn).2
    have hz' : z ∉ xs := fun h => hz (List.mem_cons_of_mem _ h)
    cases i with
    | zero => simpa [List.set_cons_zero, List.nodup_cons] using And.intro hz' hxs
    | succ i =>
      rw [List.set_cons_succ, List.nodup_cons]
      refine ⟨?_, ih hxs hz' i⟩
      intro h
      rcases List.mem_or_eq_of_mem_set h with h | h
      · exact hx h
      · exact hz (h ▸ List.mem_cons_self)

private theorem set_sub {a : Type} {xs avail : List a} {z : a}
    (hsub : xs ⊆ avail) (hz : z ∈ avail) (i : Nat) : xs.set i z ⊆ avail := by
  intro x hx
  rcases List.mem_or_eq_of_mem_set hx with h | h
  · exact hsub h
  · simpa [h] using hz

private theorem old_not_mem_set {a : Type} {xs : List a} {b z : a} {i : Nat}
    (hn : xs.Nodup) (hi : i < xs.length) (hb : xs[i] = b) (hz : z ≠ b) : b ∉ xs.set i z := by
  intro h
  obtain ⟨j,hj,hbj⟩ := List.getElem_of_mem h
  have hj' : j < xs.length := by simpa using hj
  by_cases hij : i = j
  · subst j
    rw [List.getElem_set_self] at hbj
    exact hz hbj
  · rw [List.getElem_set_ne hij] at hbj
    exact hij (hn.eq_of_getElem_eq hi hj' (hb.trans hbj.symm))

private theorem spare {a : Type} {avail xs : List a} (hn : avail.Nodup)
    (h : xs.length < avail.length) : ∃ z, z ∈ avail ∧ z ∉ xs := by
  classical
  apply Classical.byContradiction
  intro hnz
  have hsub : avail ⊆ xs := by
    intro z hz
    apply Classical.byContradiction
    intro hz'
    exact hnz ⟨z,hz,hz'⟩
  exact (Nat.not_le_of_lt h) (hn.length_le_of_subset hsub)

/-- Ordered injections into an available set with a spare element are connected by
one-coordinate fresh replacements. This is an invariant formulation, so no graph
or choice of a particular path representation is assumed. -/
theorem fresh_replacement_connected {a b : Type} [DecidableEq a]
    (m : Nat) (avail : List a) (ha : avail.Nodup) (hsp : m < avail.length)
    (F : List a → b)
    (step : ∀ xs i z, xs.Nodup → xs.length = m → xs ⊆ avail →
       i < xs.length → z ∈ avail → z ∉ xs → F xs = F (xs.set i z)) :
    ∀ xs ys, xs.Nodup → ys.Nodup → xs.length = m → ys.length = m →
      xs ⊆ avail → ys ⊆ avail → F xs = F ys := by
  induction m generalizing avail F with
  | zero =>
    intro xs ys _ _ hx hy _ _
    have hx' := List.eq_nil_of_length_eq_zero hx
    have hy' := List.eq_nil_of_length_eq_zero hy
    rw [hx',hy']
  | succ m ih =>
    intro xs ys hxn hyn hxl hyl hxs hys
    cases xs with
    | nil => simp at hxl
    | cons x xs =>
      cases ys with
      | nil => simp at hyl
      | cons y ys =>
        have hy : y ∈ avail := hys List.mem_cons_self
        have hy' : y ∉ ys := (List.nodup_cons.mp hyn).1
        have hyl' : ys.length = m := by simpa using hyl
        have hx' : xs.length = m := by simpa using hxl
        -- Produce a source beginning with the target's first element.
        have hhead : ∃ zs, (y::zs).Nodup ∧ (y::zs).length = m+1 ∧
            (y::zs) ⊆ avail ∧ F (x::xs) = F (y::zs) := by
          by_cases hxy : x = y
          · subst x
            exact ⟨xs,hxn,hxl,hxs,rfl⟩
          by_cases hmem : y ∈ x::xs
          · obtain ⟨i,hi,hbi⟩ := List.getElem_of_mem hmem
            obtain ⟨z,hza,hzf⟩ := spare ha (by rw [hxl]; exact hsp)
            let ws := (x::xs).set i z
            have hwn : ws.Nodup := fresh_set_nodup hxn hzf i
            have hwl : ws.length = m+1 := by simp [ws,hxl]
            have hws : ws ⊆ avail := set_sub hxs hza i
            have hzneq : z ≠ y := fun h => hzf (h.symm ▸ hmem)
            have hyw : y ∉ ws := old_not_mem_set hxn hi hbi hzneq
            have hstep := step (x::xs) i z hxn hxl hxs hi hza hzf
            have hstep2 := step ws 0 y hwn hwl hws (by omega) hy hyw
            cases hws' : ws with
            | nil => simp [hws'] at hwl
            | cons q qs =>
              have hn' := fresh_set_nodup hwn hyw 0
              have hsub' := set_sub hws hy 0
              have heq : F (x::xs) = F (ws.set 0 y) := hstep.trans hstep2
              rw [hws',List.set_cons_zero] at hn' hsub' heq
              refine ⟨qs,hn',?_,hsub',heq⟩
              simp [hws'] at hwl
              simp [hwl]
          · have hn' := fresh_set_nodup hxn hmem 0
            have hs' := set_sub hxs hy 0
            have heq := step (x::xs) 0 y hxn hxl hxs (by simp) hy hmem
            simpa [List.set_cons_zero,hx'] using
              (show ∃ zs, (y::zs).Nodup ∧ (y::zs).length=m+1 ∧
                (y::zs) ⊆ avail ∧ F (x::xs)=F (y::zs) from
                  ⟨xs,by simpa using hn',by simp [hx'],by simpa using hs',by simpa using heq⟩)
        obtain ⟨zs,hzn,hzl,hzs,heq⟩ := hhead
        let rest := avail.erase y
        have hrn : rest.Nodup := ha.erase y
        have hrl : rest.length = avail.length - 1 := List.length_erase_of_mem hy
        have hrs : m < rest.length := by omega
        have hzsub : zs ⊆ rest := by
          intro v hv
          apply ha.mem_erase_iff.mpr
          exact ⟨fun h => (List.nodup_cons.mp hzn).1 (h ▸ hv),hzs (List.mem_cons_of_mem _ hv)⟩
        have hysub : ys ⊆ rest := by
          intro v hv
          apply ha.mem_erase_iff.mpr
          exact ⟨fun h => hy' (h ▸ hv),hys (List.mem_cons_of_mem _ hv)⟩
        have htailstep : ∀ ws i z, ws.Nodup → ws.length = m → ws ⊆ rest →
            i < ws.length → z ∈ rest → z ∉ ws →
            F (y::ws) = F (y::ws.set i z) := by
          intro ws i z hwn hwl hws hi hz hz'
          have hyn' : y ∉ ws := by
            intro h
            exact (ha.mem_erase_iff.mp (hws h)).1 rfl
          have hfulln : (y::ws).Nodup := List.nodup_cons.mpr ⟨hyn',hwn⟩
          have hfulls : y::ws ⊆ avail := by
            intro v hv
            rcases List.mem_cons.mp hv with h | h
            · simpa [h] using hy
            · exact (ha.mem_erase_iff.mp (hws h)).2
          have hfullz : z ∉ y::ws := by
            intro h
            rcases List.mem_cons.mp h with h | h
            · exact (ha.mem_erase_iff.mp hz).1 h
            · exact hz' h
          have he := step (y::ws) (i+1) z hfulln (by simp [hwl]) hfulls
              (by simp; omega) (ha.mem_erase_iff.mp hz).2 hfullz
          simpa using he
        exact heq.trans (ih rest hrn hrs (fun l => F (y::l)) htailstep zs ys
          (List.nodup_cons.mp hzn).2 (List.nodup_cons.mp hyn).2
          (by simpa using hzl) hyl' hzsub hysub)

end PairStrong8
#print axioms PairStrong8.fresh_replacement_connected

namespace PairStrong8

/-- The numerical room used by greedy placement of every neutral block of size 2 or 3. -/
theorem neutral_room (n t k W z : Nat) (hn : 3*t+2*k ≤ n)
    (hW : W ≤ 3*t+2) (hk : 2 ≤ k) (hz : z=2 ∨ z=3) :
    n-W+z > (z-1)*k := by
  rcases hz with rfl | rfl <;> simp <;> omega

private theorem sum_bound {xs : List Nat} (z : Nat) (h : ∀ a ∈ xs, a < z) :
    xs.sum ≤ (z-1)*xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hi := ih (fun b hb => h b (by simp [hb]))
    simp [Nat.mul_succ]
    omega

/-- Pigeonhole step for packing: some residual count accommodates the neutral block. -/
theorem exists_capacity (xs : List Nat) (z : Nat)
    (hs : xs.sum > (z-1)*xs.length) : ∃ a ∈ xs, z ≤ a := by
  apply Classical.byContradiction
  intro h
  have ha : ∀ a ∈ xs, a < z := by
    intro a hm
    apply Nat.lt_of_not_ge
    intro hge
    exact h ⟨a,hm,hge⟩
  exact (Nat.not_le_of_lt hs) (sum_bound z ha)

/-- One step between concentrated singleton-free profiles is legal in at least one direction. -/
theorem transfer_direction (a b H : Nat) (ha : 3 ≤ a) (_hb : 2 ≤ b)
    (hH : H ≤ 5) (hs : 10 ≤ a+b) : H ≤ a ∨ H ≤ b+1 := by
  omega

/-- With a common quadruple anchor, a forward transfer can reserve it at the donor
or at the recipient. -/
theorem anchored_transfer_direction (a b : Nat) (hs : 10 ≤ a+b) :
    6 ≤ a ∨ 5 ≤ b := by omega

/-- Endpoint replacement can be simulated by two disjoint replacements when there
are three free endpoints. This arithmetic encodes the availability requirement. -/
theorem buffer_room (N t : Nat) (h : 2*t+3 ≤ N) : 2 ≤ N-(2*t+1) := by omega

/-- At the lower obstruction, the remaining domain has only r-3 outside points.
Any different r-subset containing the exchanged pair has a preceding point. -/
theorem lower_predecessor (r outside : Nat) (hr : 3 ≤ r) (ho : outside ≤ r-3) :
    2+outside < r := by omega

/-- The counterexample has enough copies of the repeated letter to realize t pairs. -/
theorem lower_visible (r t : Nat) (hr : 3 ≤ r) : 2*t ≤ 2*r+2*t-3-r := by omega

end PairStrong8
#print axioms PairStrong8.neutral_room
#print axioms PairStrong8.exists_capacity
#print axioms PairStrong8.transfer_direction
#print axioms PairStrong8.anchored_transfer_direction
#print axioms PairStrong8.buffer_room
#print axioms PairStrong8.lower_predecessor
#print axioms PairStrong8.lower_visible

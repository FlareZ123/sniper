import Std

namespace SharpWindowBandAgent5

/-- The two complementary filters partition a finite list. -/
theorem filter_partition {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    cases h : p a <;> simp [h] at * <;> omega

/-- A finite directed list relation admits a greedy independent sublist:
if at most D members (including self) are removed in any one step,
its length times D covers the original length. -/
theorem greedy_sublist (bad : Nat → Nat → Bool) (D : Nat) (xs : List Nat)
    (hdeg : ∀ a ∈ xs, (xs.filter (fun b => (a == b) || bad a b)).length ≤ D) :
    ∃ ys : List Nat, ys.Sublist xs ∧ ys.Pairwise (fun a b => bad a b = false) ∧
      xs.length ≤ D * ys.length := by
  induction hlen : xs.length using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    cases xs with
    | nil =>
      simp at hlen
      subst n
      exact ⟨[], List.Sublist.slnil, by simp, by simp⟩
    | cons a xs =>
      let p := fun b => (a == b) || bad a b
      let rest := xs.filter (fun b => !(p b))
      have hsub : rest.Sublist xs := List.filter_sublist
      have hs : rest.Sublist (a :: xs) := hsub.cons a
      have hsmall : rest.length < n := by
        have := hsub.length_le
        simp at hlen
        omega
      have hrest : ∀ b ∈ rest, (rest.filter (fun c => (b == c) || bad b c)).length ≤ D := by
        intro b hb
        exact Nat.le_trans ((hs.filter _).length_le) (hdeg b (hs.subset hb))
      obtain ⟨ys, hy, hind, hbound⟩ := ih rest.length hsmall rest hrest rfl
      refine ⟨a :: ys, (hy.trans hsub).cons_cons a, ?_, ?_⟩
      · rw [List.pairwise_cons]
        refine ⟨?_, hind⟩
        intro b hb
        have hmem : b ∈ rest := hy.subset hb
        have hval := (List.mem_filter.mp hmem).2
        simp [p] at hval
        exact hval.2
      · have hc := hdeg a (by simp)
        have hpa : p a = true := by simp [p]
        change ((a :: xs).filter p).length ≤ D at hc
        simp only [List.filter_cons, hpa, ↓reduceIte] at hc
        simp only [List.length_cons] at hc
        have hp := filter_partition p xs
        change (xs.filter p).length + rest.length = xs.length at hp
        simp only [List.length_cons, Nat.mul_succ]
        simp only [List.length_cons] at hlen
        omega

/-- Undirected support obtained from a Boolean function on increasing pairs. -/
def adj (bad : Nat → Nat → Bool) (a b : Nat) : Bool :=
  if a ≤ b then bad a b else bad b a

def dist (a b : Nat) : Nat := (a-b)+(b-a)

/-- The closed R-band neighborhood of each vertex in [lo,hi] has at most D members.
Written without a particular enumeration, using any distinct list of its members. -/
def Low (bad : Nat → Nat → Bool) (R D lo hi : Nat) : Prop :=
  ∀ a, lo ≤ a → a ≤ hi → ∀ xs : List Nat, xs.Nodup →
    (∀ b ∈ xs, lo ≤ b ∧ b ≤ hi ∧ (a = b ∨ (dist a b ≤ R ∧ adj bad a b = true))) →
    xs.length ≤ D

/-- Every bad pair has at most B mutually good intermediate vertices. -/
def BridgeBound (bad : Nat → Nat → Bool) (B lo hi : Nat) : Prop :=
  ∀ i j, lo ≤ i → i < j → j ≤ hi → bad i j = true → ∀ xs : List Nat,
    xs.Nodup → (∀ a ∈ xs, i < a ∧ a < j ∧ bad i a = false ∧ bad a j = false) →
    xs.Pairwise (fun a b => adj bad a b = false) → xs.length ≤ B

/-- The sharp upper bound: if all vertices in a consecutive interval are low,
there is no bad pair of distance greater than (B+2)D-1 (or a larger band R).
This proves the full finite graph implication including greedy independence. -/
theorem sharp_band (bad : Nat → Nat → Bool) (B D R lo hi : Nat)
    (_hD : 0 < D) (hR : (B+2)*D-1 ≤ R)
    (hlo : Low bad R D lo hi) (hbridge : BridgeBound bad B lo hi) :
    ∀ i j, lo ≤ i → j ≤ hi → R < j-i → bad i j = false := by
  have hall : ∀ d i j, lo ≤ i → j ≤ hi → j-i = d → R < d → bad i j = false := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro i j hli hjh he hd
      cases hbad : bad i j with
      | false => rfl
      | true =>
        exfalso
        have hij : i < j := by omega
        have hshort : ∀ a b, i ≤ a → a < b → b ≤ j → b-a < d → bad a b = true → b-a ≤ R := by
          intro a b hia hab hbj hlen hpos
          by_cases hn : b-a ≤ R
          · exact hn
          · have hf := ih (b-a) hlen a b (by omega) (by omega) rfl (by omega)
            simp [hf] at hpos
        let mid := List.range' (i+1) (j-i-1)
        have hmid : ∀ a ∈ mid, i < a ∧ a < j := by
          intro a ha
          obtain ⟨k,hk,hak⟩ := List.mem_range'.mp ha
          simp at hak
          omega
        have hmidN : mid.Nodup := List.nodup_range' 1
        let leftBad := mid.filter (fun a => bad i a)
        let leftGood := mid.filter (fun a => !bad i a)
        let rightBad := leftGood.filter (fun a => bad a j)
        let bothGood := leftGood.filter (fun a => !bad a j)
        have hlgsub : leftGood.Sublist mid := List.filter_sublist
        have hbgsub : bothGood.Sublist mid := (List.filter_sublist : bothGood.Sublist leftGood).trans hlgsub
        have hleft : leftBad.length + 1 ≤ D := by
          apply hlo i hli (by omega) (i::leftBad)
          · rw [List.nodup_cons]
            refine ⟨?_, (List.filter_sublist : leftBad.Sublist mid).nodup hmidN⟩
            intro hc
            have := hmid i ((List.filter_sublist : leftBad.Sublist mid).subset hc)
            omega
          · intro a ha
            rcases List.mem_cons.mp ha with rfl | ha
            · exact ⟨hli, by omega, Or.inl rfl⟩
            · have hma := hmid a (List.mem_filter.mp ha).1
              have hba := (List.mem_filter.mp ha).2
              have hs := hshort i a (by omega) (by omega) (by omega) (by omega) hba
              refine ⟨by omega, by omega, Or.inr ⟨?_, ?_⟩⟩
              · unfold dist; omega
              · simp [adj, Nat.le_of_lt hma.1, hba]
        have hright : rightBad.length + 1 ≤ D := by
          apply hlo j (by omega) hjh (j::rightBad)
          · rw [List.nodup_cons]
            refine ⟨?_, ((List.filter_sublist : rightBad.Sublist leftGood).trans hlgsub).nodup hmidN⟩
            intro hc
            have := hmid j (((List.filter_sublist : rightBad.Sublist leftGood).trans hlgsub).subset hc)
            omega
          · intro a ha
            rcases List.mem_cons.mp ha with rfl | ha
            · exact ⟨by omega, hjh, Or.inl rfl⟩
            · have hma := hmid a (hlgsub.subset (List.mem_filter.mp ha).1)
              have hba := (List.mem_filter.mp ha).2
              have hs := hshort a j (by omega) (by omega) (by omega) (by omega) hba
              refine ⟨by omega, by omega, Or.inr ⟨?_, ?_⟩⟩
              · unfold dist; omega
              · simp [adj, Nat.not_le.mpr hma.2, hba]
        have hpartition1 : leftBad.length + leftGood.length = mid.length := filter_partition (bad i) mid
        have hpartition2 : rightBad.length + bothGood.length = leftGood.length := filter_partition (fun a => bad a j) leftGood
        have hmlen : mid.length = j-i-1 := List.length_range'
        have hbig : B*D < bothGood.length := by
          rw [Nat.add_mul] at hR
          omega
        have hgdegree : ∀ a ∈ bothGood, (bothGood.filter (fun b => (a == b) || adj bad a b)).length ≤ D := by
          intro a ha
          have ham := hmid a (hbgsub.subset ha)
          apply hlo a (by omega) (by omega) _ ((List.filter_sublist : (bothGood.filter (fun b => (a == b) || adj bad a b)).Sublist bothGood).nodup (hbgsub.nodup hmidN))
          intro b hb
          have hbm := hmid b (hbgsub.subset (List.mem_filter.mp hb).1)
          have hval := (List.mem_filter.mp hb).2
          simp only [Bool.or_eq_true, beq_iff_eq] at hval
          refine ⟨by omega, by omega, ?_⟩
          rcases hval with h | h
          · exact Or.inl h
          · refine Or.inr ⟨?_, h⟩
            by_cases hab : a < b
            · have hh : bad a b = true := by simpa [adj, Nat.le_of_lt hab] using h
              have hshorter := hshort a b (by omega) hab (by omega) (by omega) hh
              unfold dist; omega
            · by_cases hba : b < a
              · have hh : bad b a = true := by simpa [adj, Nat.not_le.mpr hba] using h
                have hshorter := hshort b a (by omega) hba (by omega) (by omega) hh
                unfold dist; omega
              · unfold dist; omega
        obtain ⟨ys, hys, hygood, hycover⟩ := greedy_sublist (adj bad) D bothGood hgdegree
        have hybd : ys.length ≤ B := by
          apply hbridge i j hli hij hjh hbad ys (hys.nodup (hbgsub.nodup hmidN)) _ hygood
          intro a ha
          have haa := hys.subset ha
          have hma := hmid a (hbgsub.subset haa)
          have hr := (List.mem_filter.mp haa).2
          have hl := (List.mem_filter.mp (List.mem_filter.mp haa).1).2
          simp at hr hl
          exact ⟨hma.1, hma.2, hl, hr⟩
        have hmul := Nat.mul_le_mul_left D hybd
        rw [Nat.mul_comm D B] at hmul
        omega
  intro i j hli hjh hr
  exact hall (j-i) i j hli hjh rfl hr

#print axioms greedy_sublist
#print axioms sharp_band
end SharpWindowBandAgent5

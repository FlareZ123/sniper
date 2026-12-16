import Std
import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 32768
namespace Fort37
abbrev V := Fin 11
abbrev Mask := Fin 2048
-- Ordering a,b,c,x,y,u1,u2,u3,v1,v2,v3.
def nbr : V → List V := fun i =>
  match i.val with
  | 0 => [1,2,3,5]
  | 1 => [0,2,4,8]
  | 2 => [0,1,7,10]
  | 3 => [0]
  | 4 => [1]
  | 5 => [0,6]
  | 6 => [5,7]
  | 7 => [6,2]
  | 8 => [1,9]
  | 9 => [8,10]
  | _ => [9,2]

theorem graph_simple : (∀ v : V, v ∉ nbr v) ∧ (∀ v : V, (nbr v).Nodup) ∧
    (∀ u v : V, u ∈ nbr v ↔ v ∈ nbr u) := by decide

def mem (m : Mask) (v : V) : Bool := m.val.testBit v.val

def count (m : Mask) (v : V) : Nat := ((nbr v).filter (mem m)).length

def Fort (m : Mask) : Prop := m.val ≠ 0 ∧ ∀ v : V, mem m v = false → count m v ≠ 1

instance (m : Mask) : Decidable (Fort m) := inferInstanceAs (Decidable (_ ∧ _))

def hit (m s : Mask) : Prop := ∃ v : V, mem m v = true ∧ mem s v = true
instance (m s : Mask) : Decidable (hit m s) := inferInstanceAs (Decidable (∃ v : V, _ ∧ _))

def sub (m s : Mask) : Prop := ∀ v : V, mem m v = true → mem s v = true
instance (m s : Mask) : Decidable (sub m s) := inferInstanceAs (Decidable (∀ v : V, _ → _))

def forts : List Mask := [932,1380,217,1562]

theorem witnesses : ∀ m ∈ forts, Fort m := by decide

theorem each_vertex_at_most_two : ∀ v : V, (forts.filter fun m => mem m v).length ≤ 2 := by decide

def seed : Mask := 40

theorem seed_hits : ∀ m : Mask, Fort m → hit m seed := by decide

def minimalForts : List Mask := [185,217,868,932,1306,1380,1444,1562,630,694,845,1357,1449,1458,1464,1481,1714,607]

theorem minimal_cover_bool : ∀ m : Mask, Fort m → minimalForts.any (fun f => (f.val &&& m.val) == f.val) = true := by decide

theorem minimal_cover (m : Mask) (hm : Fort m) : ∃ f ∈ minimalForts, sub f m := by
  obtain ⟨f, hf, he⟩ := List.any_eq_true.mp (minimal_cover_bool m hm)
  refine ⟨f, hf, ?_⟩
  intro v hv
  have h := congrArg (fun x : Nat => x.testBit v.val) (beq_iff_eq.mp he)
  rw [Nat.testBit_and] at h
  unfold mem at hv ⊢
  rw [hv, Bool.true_and] at h
  exact h

theorem minimal_pairs_bool : minimalForts.all (fun f => minimalForts.all (fun g => decide (hit f g))) = true := by decide

theorem minimal_pairs (f : Mask) (hf : f ∈ minimalForts) (g : Mask) (hg : g ∈ minimalForts) : hit f g :=
  of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp minimal_pairs_bool f hf) g hg)

theorem no_disjoint (m s : Mask) (hm : Fort m) (hs : Fort s) : hit m s := by
  obtain ⟨f, hf, hfm⟩ := minimal_cover m hm
  obtain ⟨g, hg, hgs⟩ := minimal_cover s hs
  obtain ⟨v, hfv, hgv⟩ := minimal_pairs f hf g hg
  exact ⟨v, hfm v hfv, hgs v hgv⟩

-- Encode every Boolean subset by a mask, not just a restricted collection.
theorem mask_surj (n : Nat) (f : Fin n → Bool) :
    ∃ x : Nat, x < 2^n ∧ ∀ i : Fin n, x.testBit i.val = f i := by
  induction n with
  | zero =>
    refine ⟨0, by decide, ?_⟩
    intro i; exact Fin.elim0 i
  | succ n ih =>
    obtain ⟨x, hx, hbits⟩ := ih (fun i => f i.castSucc)
    let y := if f (Fin.last n) then 2^n else 0
    have hpow : 2^n < 2^(n+1) := Nat.pow_lt_pow_right (by decide) (by omega)
    have hy : y < 2^(n+1) := by
      dsimp [y]; split
      · exact hpow
      · exact Nat.two_pow_pos _
    refine ⟨x ||| y, Nat.or_lt_two_pow (Nat.lt_trans hx hpow) hy, ?_⟩
    intro i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · have hxb : x.testBit n = false := Nat.testBit_lt_two_pow hx
      change (x ||| y).testBit n = f (Fin.last n)
      rw [Nat.testBit_or, hxb, Bool.false_or]
      dsimp [y]
      cases h : f (Fin.last n) <;> simp [h, Nat.testBit_two_pow]
    · change (x ||| y).testBit j.val = f j.castSucc
      rw [Nat.testBit_or, hbits j]
      have hn : n ≠ j.val := by omega
      have hyb : y.testBit j.val = false := by
        dsimp [y]; split <;> simp [Nat.testBit_two_pow, hn]
      simp [hyb]

theorem subset_encoding (f : V → Bool) : ∃ m : Mask, ∀ v, mem m v = f v := by
  obtain ⟨x, hx, h⟩ := mask_surj 11 f
  exact ⟨⟨x,hx⟩, h⟩

def FortSet (f : V → Bool) : Prop :=
  (∃ v, f v = true) ∧ ∀ v, f v = false → ((nbr v).filter f).length ≠ 1

theorem mem_nonempty : ∀ m : Mask, (m.val ≠ 0) ↔ ∃ v, mem m v = true := by decide

theorem fort_equiv (f : V → Bool) (m : Mask) (h : ∀ v, mem m v = f v) : Fort m ↔ FortSet f := by
  have he : mem m = f := funext h
  unfold Fort FortSet count
  rw [mem_nonempty, he]

theorem all_subsets_overlap (f g : V → Bool) (hf : FortSet f) (hg : FortSet g) : ∃ v, f v = true ∧ g v = true := by
  obtain ⟨m, hm⟩ := subset_encoding f
  obtain ⟨s, hs⟩ := subset_encoding g
  obtain ⟨v, hv, hw⟩ := no_disjoint m s ((fort_equiv f m hm).2 hf) ((fort_equiv g s hs).2 hg)
  exact ⟨v, hm v ▸ hv, hs v ▸ hw⟩

def weight (m : Mask) (w : V → Nat) : Nat := ((List.ofFn fun v : V => if mem m v then w v else 0)).sum

def total (w : V → Nat) : Nat := (List.ofFn w).sum

def scaledCover (w : V → Nat) (d : Nat) : Prop := ∀ m : Mask, Fort m → d ≤ weight m w

theorem sum_four_le (w : V → Nat) :
    weight 932 w + weight 1380 w + weight 217 w + weight 1562 w ≤ 2 * total w := by
  change (0 + (0 + (w 2 + (0 + (0 + (w 5 + (0 + (w 7 + (w 8 + (w 9 + (0 + (0)))))))))))) + (0 + (0 + (w 2 + (0 + (0 + (w 5 + (w 6 + (0 + (w 8 + (0 + (w 10 + (0)))))))))))) + (w 0 + (0 + (0 + (w 3 + (w 4 + (0 + (w 6 + (w 7 + (0 + (0 + (0 + (0)))))))))))) + (0 + (w 1 + (0 + (w 3 + (w 4 + (0 + (0 + (0 + (0 + (w 9 + (w 10 + (0)))))))))))) ≤ 2 * (w 0 + (w 1 + (w 2 + (w 3 + (w 4 + (w 5 + (w 6 + (w 7 + (w 8 + (w 9 + (w 10 + (0))))))))))))
  omega
theorem fractional_lower (w : V → Nat) (d : Nat) (h : scaledCover w d) : 2*d ≤ total w := by
  have h1 := h 932 (witnesses 932 (by decide))
  have h2 := h 1380 (witnesses 1380 (by decide))
  have h3 := h 217 (witnesses 217 (by decide))
  have h4 := h 1562 (witnesses 1562 (by decide))
  have hu := sum_four_le w
  omega

-- A second exact witness: the two seed vertices suffice as a fort transversal.
def seedW (v : V) : Nat := if mem seed v then 1 else 0

theorem seed_cover : scaledCover seedW 1 := by
  unfold scaledCover
  decide

theorem seed_total : total seedW = 2 := by decide

theorem literal_counterexample :
    (∃ f : V → Bool, FortSet f) ∧
    (∀ f g : V → Bool, FortSet f → FortSet g → ∃ v, f v = true ∧ g v = true) ∧
    (scaledCover seedW 1 ∧ total seedW = 2) ∧
    (∀ w : V → Nat, ∀ d : Nat, scaledCover w d → 2*d ≤ total w) := by
  refine ⟨⟨mem 932, (fort_equiv _ _ (fun _ => rfl)).1 (witnesses 932 (by decide))⟩, all_subsets_overlap, ⟨seed_cover, seed_total⟩, fractional_lower⟩

#print axioms graph_simple
#print axioms mask_surj
#print axioms subset_encoding
#print axioms all_subsets_overlap
#print axioms fractional_lower
#print axioms literal_counterexample
end Fort37

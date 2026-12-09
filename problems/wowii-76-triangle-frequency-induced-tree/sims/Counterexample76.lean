import Std

namespace WOWII76

def edges : List (Nat × Nat) :=
  [(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),
   (6,7),(6,8),(7,8),(9,10),(9,11),(10,11),
   (12,13),(12,14),(13,14),(15,16),(15,17),(16,17),
   (0,3),(1,6),(2,9),(4,12),(5,15)]

def Adj (u v : Fin 18) : Prop :=
  (u.val,v.val) ∈ edges ∨ (v.val,u.val) ∈ edges

instance (u v : Fin 18) : Decidable (Adj u v) := by unfold Adj; infer_instance

theorem adj_symm : ∀ u v : Fin 18, Adj u v ↔ Adj v u := by decide
theorem no_loop : ∀ u : Fin 18, ¬ Adj u u := by decide

def degree (v : Fin 18) : Nat := ((List.finRange 18).filter (fun u => decide (Adj u v))).length

def triangleCount (v : Fin 18) : Nat :=
  ((List.finRange 18).flatMap (fun u => (List.finRange 18).filterMap
    (fun w => if u.val < w.val ∧ Adj v u ∧ Adj v w ∧ Adj u w then some (u,w) else none))).length

theorem uniform_triangles : ∀ v : Fin 18, triangleCount v = 1 := by decide
theorem degree_range : ∀ v : Fin 18, 2 ≤ degree v ∧ degree v ≤ 3 := by decide
theorem degree_sum : ((List.finRange 18).map degree).sum = 46 := by decide
theorem edge_count : edges.length = 23 := by decide

def CutConnected (s : Fin 18 → Bool) : Prop :=
  ∀ c : Fin 18 → Bool,
    (∃ u, s u = true ∧ c u = true) →
    (∃ v, s v = true ∧ c v = false) →
    ∃ u v, s u = true ∧ s v = true ∧ c u = true ∧ c v = false ∧ Adj u v

def NoTriangle (s : Fin 18 → Bool) : Prop :=
  ∀ u v w : Fin 18, Adj u v → Adj v w → Adj w u →
    ¬ (s u = true ∧ s v = true ∧ s w = true)

def bit (s : Fin 18 → Bool) (v : Fin 18) : Nat := if s v then 1 else 0

def order (s : Fin 18 → Bool) : Nat := ((List.finRange 18).map (bit s)).sum

def c0 (s : Fin 18 → Bool) := bit s 0 + bit s 1 + bit s 2
def c1 (s : Fin 18 → Bool) := bit s 3 + bit s 4 + bit s 5
def c2 (s : Fin 18 → Bool) := bit s 6 + bit s 7 + bit s 8
def c3 (s : Fin 18 → Bool) := bit s 9 + bit s 10 + bit s 11
def c4 (s : Fin 18 → Bool) := bit s 12 + bit s 13 + bit s 14
def c5 (s : Fin 18 → Bool) := bit s 15 + bit s 16 + bit s 17

theorem order_blocks (s : Fin 18 → Bool) :
  order s = c0 s + c1 s + c2 s + c3 s + c4 s + c5 s := by
  unfold order c0 c1 c2 c3 c4 c5
  change bit s 0 + (bit s 1 + (bit s 2 + (bit s 3 + (bit s 4 + (bit s 5 +
    (bit s 6 + (bit s 7 + (bit s 8 + (bit s 9 + (bit s 10 + (bit s 11 +
    (bit s 12 + (bit s 13 + (bit s 14 + (bit s 15 + (bit s 16 + (bit s 17 + 0))))))))))))))))) = _
  omega

theorem bit_bound (s : Fin 18 → Bool) (v : Fin 18) : bit s v ≤ 1 := by
  unfold bit; split <;> decide

theorem bit_true (s : Fin 18 → Bool) (v : Fin 18) : bit s v = 1 ↔ s v = true := by
  unfold bit; cases s v <;> decide

theorem triple_bound (s : Fin 18 → Bool) (u v w : Fin 18)
    (h : NoTriangle s) (huv : Adj u v) (hvw : Adj v w) (hwu : Adj w u) :
    bit s u + bit s v + bit s w ≤ 2 := by
  have hu := bit_bound s u
  have hv := bit_bound s v
  have hw := bit_bound s w
  apply Classical.byContradiction
  intro hb
  have x : bit s u = 1 ∧ bit s v = 1 ∧ bit s w = 1 := by omega
  exact h u v w huv hvw hwu ⟨(bit_true s u).mp x.1,(bit_true s v).mp x.2.1,(bit_true s w).mp x.2.2⟩

theorem block_bounds (s : Fin 18 → Bool) (h : NoTriangle s) :
    c0 s ≤ 2 ∧ c1 s ≤ 2 ∧ c2 s ≤ 2 ∧ c3 s ≤ 2 ∧ c4 s ≤ 2 ∧ c5 s ≤ 2 := by
  exact ⟨triple_bound s 0 1 2 h (by decide) (by decide) (by decide),
         triple_bound s 3 4 5 h (by decide) (by decide) (by decide),
         triple_bound s 6 7 8 h (by decide) (by decide) (by decide),
         triple_bound s 9 10 11 h (by decide) (by decide) (by decide),
         triple_bound s 12 13 14 h (by decide) (by decide) (by decide),
         triple_bound s 15 16 17 h (by decide) (by decide) (by decide)⟩

def blockCut (b : Nat) (v : Fin 18) : Bool := v.val / 3 == b

def leftCut (v : Fin 18) : Bool := v.val / 3 == 0 || v.val / 3 == 2 || v.val / 3 == 3

theorem crossing2 : ∀ u v : Fin 18, blockCut 2 u = true → blockCut 2 v = false → Adj u v → u = 6 ∧ v = 1 := by decide
theorem crossing3 : ∀ u v : Fin 18, blockCut 3 u = true → blockCut 3 v = false → Adj u v → u = 9 ∧ v = 2 := by decide
theorem crossing4 : ∀ u v : Fin 18, blockCut 4 u = true → blockCut 4 v = false → Adj u v → u = 12 ∧ v = 4 := by decide
theorem crossing5 : ∀ u v : Fin 18, blockCut 5 u = true → blockCut 5 v = false → Adj u v → u = 15 ∧ v = 5 := by decide
theorem crossingL : ∀ u v : Fin 18, leftCut u = true → leftCut v = false → Adj u v → u = 0 ∧ v = 3 := by decide

theorem positive_witness (s : Fin 18 → Bool) (a b c : Fin 18)
    (h : bit s a + bit s b + bit s c > 0) :
    ∃ v, s v = true ∧ (v = a ∨ v = b ∨ v = c) := by
  have ha := bit_bound s a
  have hb := bit_bound s b
  have hc := bit_bound s c
  have hs : bit s a = 1 ∨ bit s b = 1 ∨ bit s c = 1 := by omega
  rcases hs with ha' | hb' | hc'
  · exact ⟨a,(bit_true s a).mp ha',Or.inl rfl⟩
  · exact ⟨b,(bit_true s b).mp hb',Or.inr (Or.inl rfl)⟩
  · exact ⟨c,(bit_true s c).mp hc',Or.inr (Or.inr rfl)⟩

theorem occupiedCut (s : Fin 18 → Bool) (cut : Fin 18 → Bool) (a b c : Fin 18)
    (ha : cut a = true) (hb : cut b = true) (hc : cut c = true)
    (h : bit s a + bit s b + bit s c > 0) : ∃ v, s v = true ∧ cut v = true := by
  rcases positive_witness s a b c h with ⟨v,hv,heq⟩
  rcases heq with heq | heq | heq <;> subst v
  · exact ⟨a,hv,ha⟩
  · exact ⟨b,hv,hb⟩
  · exact ⟨c,hv,hc⟩

theorem occupiedCutFalse (s : Fin 18 → Bool) (cut : Fin 18 → Bool) (a b c : Fin 18)
    (ha : cut a = false) (hb : cut b = false) (hc : cut c = false)
    (h : bit s a + bit s b + bit s c > 0) : ∃ v, s v = true ∧ cut v = false := by
  rcases positive_witness s a b c h with ⟨v,hv,heq⟩
  rcases heq with heq | heq | heq <;> subst v
  · exact ⟨a,hv,ha⟩
  · exact ⟨b,hv,hb⟩
  · exact ⟨c,hv,hc⟩

theorem selectedBridge (s : Fin 18 → Bool) (h : CutConnected s) (cut : Fin 18 → Bool)
    (a b : Fin 18)
    (uniq : ∀ u v, cut u = true → cut v = false → Adj u v → u = a ∧ v = b)
    (hL : ∃ u, s u = true ∧ cut u = true)
    (hR : ∃ v, s v = true ∧ cut v = false) : s a = true ∧ s b = true := by
  rcases h cut hL hR with ⟨u,v,hu,hv,cu,cv,he⟩
  rcases uniq u v cu cv he with ⟨rfl,rfl⟩
  exact ⟨hu,hv⟩

theorem upper (s : Fin 18 → Bool) (hc : CutConnected s) (ht : NoTriangle s) : order s ≤ 8 := by
  have ho := order_blocks s
  rcases block_bounds s ht with ⟨h0,h1,h2,h3,h4,h5⟩
  apply Classical.byContradiction
  intro bad
  have left : c0 s > 0 ∨ c2 s > 0 ∨ c3 s > 0 := by omega
  have right : c1 s > 0 ∨ c4 s > 0 ∨ c5 s > 0 := by omega
  have both : s 0 = true ∧ s 3 = true := by
    apply selectedBridge s hc leftCut 0 3 crossingL
    · rcases left with h | h | h
      · exact occupiedCut s leftCut 0 1 2 (by decide) (by decide) (by decide) h
      · exact occupiedCut s leftCut 6 7 8 (by decide) (by decide) (by decide) h
      · exact occupiedCut s leftCut 9 10 11 (by decide) (by decide) (by decide) h
    · rcases right with h | h | h
      · exact occupiedCutFalse s leftCut 3 4 5 (by decide) (by decide) (by decide) h
      · exact occupiedCutFalse s leftCut 12 13 14 (by decide) (by decide) (by decide) h
      · exact occupiedCutFalse s leftCut 15 16 17 (by decide) (by decide) (by decide) h
  have leaves : (c2 s > 0 ∧ c3 s > 0) ∨ (c4 s > 0 ∧ c5 s > 0) := by omega
  rcases leaves with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · have hA := selectedBridge s hc (blockCut 2) 6 1 crossing2
        (occupiedCut s (blockCut 2) 6 7 8 (by decide) (by decide) (by decide) ha)
        ⟨0,both.1,by decide⟩
    have hB := selectedBridge s hc (blockCut 3) 9 2 crossing3
        (occupiedCut s (blockCut 3) 9 10 11 (by decide) (by decide) (by decide) hb)
        ⟨0,both.1,by decide⟩
    exact ht 0 1 2 (by decide) (by decide) (by decide) ⟨both.1,hA.2,hB.2⟩
  · have hA := selectedBridge s hc (blockCut 4) 12 4 crossing4
        (occupiedCut s (blockCut 4) 12 13 14 (by decide) (by decide) (by decide) ha)
        ⟨3,both.2,by decide⟩
    have hB := selectedBridge s hc (blockCut 5) 15 5 crossing5
        (occupiedCut s (blockCut 5) 15 16 17 (by decide) (by decide) (by decide) hb)
        ⟨3,both.2,by decide⟩
    exact ht 3 4 5 (by decide) (by decide) (by decide) ⟨both.2,hA.2,hB.2⟩

-- A path of order eight, using a leaf, the two centers, and an opposite leaf.
def path : Fin 8 → Fin 18 := fun i => ([7,6,1,0,3,4,12,13] : List (Fin 18))[i.val]!
theorem path_exact : ∀ i j : Fin 8, Adj (path i) (path j) ↔ i.val+1=j.val ∨ j.val+1=i.val := by decide
theorem path_injective : ∀ i j : Fin 8, path i = path j → i=j := by decide

-- All nonzero vertices have a lower-index neighbor: a connected spanning certificate.
theorem descent : ∀ v : Fin 18, v ≠ 0 → ∃ u : Fin 18, u.val < v.val ∧ Adj u v := by decide

theorem connected_all : CutConnected (fun _ => true) := by
  intro c hL hR
  apply Classical.byContradiction
  intro hnone
  have same (u v : Fin 18) (huv : Adj u v) : c u = c v := by
    cases hcu : c u <;> cases hcv : c v
    · rfl
    · exact False.elim (hnone ⟨v,u,rfl,rfl,hcv,hcu,(adj_symm u v).mp huv⟩)
    · exact False.elim (hnone ⟨u,v,rfl,rfl,hcu,hcv,huv⟩)
    · rfl
  have allsame : ∀ n : Nat, ∀ v : Fin 18, v.val = n → c v = c 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro v hv
      by_cases hz : v = 0
      · rw [hz]
      · rcases descent v hz with ⟨u,hu,huv⟩
        exact (same u v huv).symm.trans (ih u.val (by omega) u rfl)
  rcases hL with ⟨u,_,hu⟩
  rcases hR with ⟨v,_,hv⟩
  have heq := (allsame u.val u rfl).trans (allsame v.val v rfl).symm
  rw [hu,hv] at heq
  contradiction

-- The exact numerical violation is a consequence of the cut and triangle bounds.
theorem conjecture_failure (s : Fin 18 → Bool) (hc : CutConnected s) (ht : NoTriangle s) :
    order s < 18 / (((List.finRange 18).map degree).sum / 18) := by
  rw [degree_sum]
  have h := upper s hc ht
  omega

#print axioms connected_all
#print axioms conjecture_failure
#print axioms upper
#print axioms uniform_triangles
#print axioms degree_sum
#print axioms path_exact
#print axioms path_injective
#print axioms descent
end WOWII76

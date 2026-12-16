import GossipPortal80

/-! Finite core of the total-call obstruction. All reachability states use
exact distinct source-location pairs. Counts are integers, including the
normalized mass inequality multiplied by its common denominator. -/
namespace GossipCalls80
open GossipBlock80 GossipPortal80

def active (r : Round n) : List (V n) := (List.finRange n).filter (fun v => decide (r v ≠ v))

theorem mem_active (r : Round n) (v : V n) : v ∈ active r ↔ r v ≠ v := by
  simp [active]

def activeTotal (s : Schedule n) : Nat := (s.map (fun r => (active r).length)).sum

def middleSeeds (s : Schedule n) : List (V n) := uniq (s.flatMap active)

theorem middleSeeds_length (s : Schedule n) : (middleSeeds s).length ≤ activeTotal s := by
  have h := uniq_length (s.flatMap active)
  simpa [middleSeeds,activeTotal,List.length_flatMap] using h

theorem middleSeeds_spec (s : Schedule n) (v : V n) : v ∈ middleSeeds s ↔ ∃ r ∈ s, r v ≠ v := by
  simp [middleSeeds,mem_uniq,List.mem_flatMap,mem_active]

theorem one_round_contribution (r : Round n) (X : Pairs n) :
    contributions [r] X ≤ X.length + (highPairs X (active r)).length := by
  induction X with
  | nil => simp [contributions,highPairs]
  | cons p X ih =>
    by_cases h : r p.1 = p.1
    · have hnot : p.1 ∉ active r := by simpa [mem_active] using h
      simp only [contributions,List.map_cons,List.sum_cons,List.length_cons] at ih ⊢
      simp [histories,uniq,h,highPairs,hnot] at ih ⊢
      omega
    · have hp : p.1 ∈ active r := (mem_active r p.1).mpr h
      have hl := uniq_length (histories [r] p.1)
      rw [histories_length] at hl
      have hl2 : (uniq (histories [r] p.1)).length ≤ 2 := by simpa using hl
      simp only [contributions,List.map_cons,List.sum_cons,List.length_cons] at ih ⊢
      simp [highPairs,hp] at ih ⊢
      omega

-- Exact normalized mass increment: multiply Z_(i+1) <= Z_i/2 + m_i
-- by 2^(i+1); each active endpoint counts one in active r.
theorem middle_round_budget (s : Schedule n) (r : Round n) (S : List (V n)) (hv : valid s) :
    (state (s++[r]) S).length ≤ (state s S).length + (active r).length * 2^s.length := by
  rw [state_append_length]
  have h1 := advance_upper [r] (state s S)
  have h2 := one_round_contribution r (state s S)
  have h3 := high_state_upper s S (active r) hv
  omega

theorem initial_mass_upper (S : List (V n)) : (state [] S).length ≤ S.length := by
  have h := advance_upper [] (initial S)
  have h0 : ∀ X : Pairs n, contributions [] X = X.length := by
    intro X
    induction X with
    | nil => rfl
    | cons p X ih => simp [contributions,histories,uniq] at ih ⊢; omega
  rw [h0] at h
  simpa [state,initial] using h

-- Telescoped finite form for arbitrary valid prefix and future block.
-- The mass at the final cut is a lower bound for all normalized masses.
theorem middle_budget_general (s t : Schedule n) (S : List (V n)) (hv : valid (s++t)) :
    (t.length+1) * (state (s++t) S).length ≤
      2^t.length * (state s S).length + activeTotal t * 2^(s.length+t.length) := by
  induction t generalizing s with
  | nil => simp [activeTotal]
  | cons r rs ih =>
    have hvs : valid s := fun f hf => hv f (List.mem_append_left _ hf)
    have hv' : valid ((s++[r])++rs) := by simpa [List.append_assoc] using hv
    have hb := middle_round_budget s r S hvs
    have hg := seeded_growth (s++[r]) rs S
    have ht := ih (s++[r]) hv'
    have hm := Nat.mul_le_mul_left (2^rs.length) hb
    simp only [List.append_assoc,List.singleton_append,List.length_append,List.length_singleton] at hg ht
    have hp : 2^rs.length * ((active r).length * 2^s.length) =
        (active r).length * 2^(s.length+rs.length) := by
      rw [Nat.pow_add]
      ac_rfl
    rw [Nat.mul_add,hp] at hm
    have hc : 2^(s.length+1+rs.length) = 2*2^(s.length+rs.length) := by
      rw [show s.length+1+rs.length = s.length+rs.length+1 by omega,Nat.pow_succ]
      ac_rfl
    rw [hc] at ht
    have hfin : (rs.length+1+1) * (state (s++r::rs) S).length ≤
        2*(2^rs.length * (state s S).length) +
        2*((active r).length * 2^(s.length+rs.length)) +
        activeTotal rs * (2*2^(s.length+rs.length)) := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    calc
      _ = (rs.length+1+1) * (state (s++r::rs) S).length := by simp
      _ ≤ _ := hfin
      _ = _ := by
        simp only [List.length_cons,Nat.pow_succ]
        have hp' : 2^(s.length+(rs.length+1)) = 2*2^(s.length+rs.length) := by
          rw [← Nat.add_assoc,Nat.pow_succ]; ac_rfl
        rw [hp']
        change 2*(2^rs.length*(state s S).length) +
          2*((active r).length*2^(s.length+rs.length)) +
          activeTotal rs*(2*2^(s.length+rs.length)) =
          (2^rs.length*2)*(state s S).length +
          ((active r).length+activeTotal rs)*(2*2^(s.length+rs.length))
        rw [Nat.add_mul]
        ac_rfl

-- Actual middle seeded on every vertex that makes a call.
-- activeTotal = 2m (the active endpoints of disjoint calls).
theorem middle_budget (s : Schedule n) (hv : valid s) :
    (s.length+1) * (state s (middleSeeds s)).length ≤
       2 * activeTotal s * 2^s.length := by
  have h := middle_budget_general [] s (middleSeeds s) (by simpa using hv)
  simp only [List.nil_append,List.length_nil,Nat.zero_add] at h
  have h0 := initial_mass_upper (middleSeeds s)
  have h1 := middleSeeds_length s
  have h2 := Nat.mul_le_mul_left (2^s.length) (Nat.le_trans h0 h1)
  rw [Nat.mul_comm (2^s.length) (activeTotal s)] at h2
  rw [Nat.mul_assoc,Nat.mul_comm 2 (activeTotal s * 2^s.length)]
  omega

-- A vertex outside the middle seed set never moves during that block.
theorem idle_histories (s : Schedule n) (v : V n)
    (h : ∀ r ∈ s, r v = v) (w : V n) : Reach s v w → w = v := by
  induction s with
  | nil => simp [Reach,histories]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht : ∀ q ∈ rs, q v = v := fun q hq => h q (by simp [hq])
    intro hw
    have hs : Reach rs v w := by simpa [Reach,histories,hr] using hw
    exact ih ht hs

def reachSet (s : Schedule n) (v : V n) : List (V n) := uniq (histories s v)

theorem reachSet_upper (s : Schedule n) (v : V n) : (reachSet s v).length ≤ 2^s.length := by
  simpa [reachSet,histories_length] using uniq_length (histories s v)

theorem mem_reachSet (s : Schedule n) (v w : V n) : w ∈ reachSet s v ↔ Reach s v w := by
  exact mem_uniq _ _

def moment (s : Schedule n) : Nat := ((List.finRange n).map (fun v => (reachSet s v).length * (reachSet s v).length)).sum

def idleCover (A E : Schedule n) : Pairs n :=
  (List.finRange n).flatMap (fun v => cart (reachSet A.reverse v) (reachSet E v))

-- 2xy <= x^2+y^2, without field axioms or division.
theorem two_mul_le_squares (x y : Nat) : 2*(x*y) ≤ x*x+y*y := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    rw [hd]
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_comm d x]
    omega
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    rw [hd]
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_comm d y]
    omega

theorem sum_mul_le_squares (l : List α) (a f : α → Nat) :
    2*(l.map (fun v => a v * f v)).sum ≤
      (l.map (fun v => a v * a v)).sum + (l.map (fun v => f v * f v)).sum := by
  induction l with
  | nil => simp
  | cons v l ih =>
    have h := two_mul_le_squares (a v) (f v)
    simp only [List.map_cons,List.sum_cons]
    omega

theorem idle_cover_length (A E : Schedule n) :
    2*(idleCover A E).length ≤ moment A.reverse + moment E := by
  unfold idleCover moment
  rw [List.length_flatMap]
  simpa only [length_cart] using sum_mul_le_squares (List.finRange n)
    (fun v => (reachSet A.reverse v).length) (fun v => (reachSet E v).length)

-- Exact cover of all n^2 pairs: idle rectangles and active-middle rectangles.
-- The seed list is exactly the active vertices, not all n vertices.
theorem active_rectangle_bound (A M E : Schedule n) (hvA : valid A)
    (hcomplete : ∀ x y, Reach (A++M++E) x y) :
    2*(n*n) ≤ moment A.reverse + moment E +
       2*((state M (middleSeeds M)).length * (2^A.length * 2^E.length)) := by
  let vs := List.finRange n
  let X := state M (middleSeeds M)
  let L := X.flatMap (fun p => cart (reachSet A.reverse p.2) (reachSet E p.1))
  have sub : cart vs vs ⊆ idleCover A E ++ L := by
    intro p _
    rcases p with ⟨x,y⟩
    have h := (histories_append (A++M) E x y).mp (hcomplete x y)
    obtain ⟨v,hv,hy⟩ := h
    obtain ⟨u,hxu,huv⟩ := (histories_append A M x v).mp hv
    have hx := (mem_reachSet A.reverse u x).mpr ((histories_reverse A hvA x u).mp hxu)
    have hy' := (mem_reachSet E v y).mpr hy
    by_cases hu : u ∈ middleSeeds M
    · have hp : (v,u) ∈ X := (mem_state M (middleSeeds M) v u).mpr ⟨hu,huv⟩
      have hc : (x,y) ∈ L := List.mem_flatMap.mpr ⟨(v,u),hp,(mem_cart _ _ x y).mpr ⟨hx,hy'⟩⟩
      simp [hc]
    · have hi : ∀ r ∈ M, r u = u := by
        intro r hr
        apply Classical.byContradiction
        intro hn
        exact hu ((middleSeeds_spec M u).mpr ⟨r,hr,hn⟩)
      have he := idle_histories M u hi v huv
      subst v
      have hc : (x,y) ∈ idleCover A E := List.mem_flatMap.mpr
        ⟨u,List.mem_finRange u,(mem_cart _ _ x y).mpr ⟨hx,hy'⟩⟩
      simp [hc]
  have nd : (cart vs vs).Nodup := nodup_cart vs vs (List.nodup_finRange n) (List.nodup_finRange n)
  have ht := nd.length_le_of_subset sub
  rw [length_cart,List.length_append] at ht
  have hvs : vs.length = n := List.length_finRange
  rw [hvs] at ht
  have h1 := idle_cover_length A E
  have h2 : L.length ≤ X.length * (2^A.length * 2^E.length) := by
    dsimp [L]
    apply flatMap_upper
    intro p _
    rw [length_cart]
    have ha := reachSet_upper A.reverse p.2
    rw [List.length_reverse] at ha
    exact Nat.mul_le_mul ha (reachSet_upper E p.1)
  change 2*(n*n) ≤ moment A.reverse + moment E + 2*(X.length * (2^A.length*2^E.length))
  omega

-- Combine the two exact inequalities to eliminate middle reachability P.
-- This is the finite core of the asymptotic call lower bound, conditional
-- only on the two outer moments; activeTotal counts twice the middle calls.
theorem total_call_finite (A M E : Schedule n) (hvA : valid A) (hvM : valid M)
    (hcomplete : ∀ x y, Reach (A++M++E) x y) :
    (M.length+1) * (2*(n*n)) ≤
      (M.length+1) * (moment A.reverse + moment E) +
        4 * activeTotal M * 2^(A.length + M.length + E.length) := by
  have h1 := active_rectangle_bound A M E hvA hcomplete
  have h2 := middle_budget M hvM
  have h3 := Nat.mul_le_mul_left (M.length+1) h1
  rw [Nat.mul_add] at h3
  have h4 := Nat.mul_le_mul_right (2*(2^A.length*2^E.length)) h2
  have hL : (M.length+1) * (2*((state M (middleSeeds M)).length*(2^A.length*2^E.length))) =
      (M.length+1) * (state M (middleSeeds M)).length * (2*(2^A.length*2^E.length)) := by ac_rfl
  rw [hL] at h3
  have hR : 2 * activeTotal M * 2^M.length * (2*(2^A.length*2^E.length)) =
      4 * activeTotal M * 2^(A.length+M.length+E.length) := by
    rw [Nat.pow_add,Nat.pow_add,show 4=2*2 by decide]
    ac_rfl
  rw [hR] at h4
  omega

-- Refine the leading constant: discard seeds that do not participate in an
-- early subblock B. Each discarded seed stays fixed during B and therefore
-- has only 2^D.length possible final locations. Charge the retained seeds
-- to the early active endpoint budget, then apply the late telescope.
theorem activeTotal_append (B D : Schedule n) :
    activeTotal (B++D) = activeTotal B + activeTotal D := by
  simp [activeTotal,List.sum_append]

theorem early_seed_budget (B D : Schedule n) (hv : valid (B++D)) :
    (D.length+1)*(state (B++D) (middleSeeds B)).length ≤
      activeTotal (B++D)*2^(B.length+D.length) := by
  have h := middle_budget_general B D (middleSeeds B) hv
  have hg := seeded_growth [] B (middleSeeds B)
  simp only [List.nil_append] at hg
  have hi := Nat.le_trans (initial_mass_upper (middleSeeds B)) (middleSeeds_length B)
  have hB := Nat.le_trans hg (Nat.mul_le_mul_left _ hi)
  have hh := Nat.mul_le_mul_left (2^D.length) hB
  have he : 2^D.length * (2^B.length * activeTotal B) = activeTotal B * 2^(B.length+D.length) := by
    rw [Nat.pow_add]; ac_rfl
  rw [he] at hh
  rw [activeTotal_append,Nat.add_mul (activeTotal B) (activeTotal D)]
  omega

theorem late_seed_bound (B D : Schedule n) :
    (state (B++D) (middleSeeds (B++D))).length ≤
       (state (B++D) (middleSeeds B)).length + activeTotal (B++D)*2^D.length := by
  let S := middleSeeds (B++D)
  let L : Pairs n := S.flatMap (fun u => (histories D u).map (fun v => (v,u)))
  have sub : state (B++D) S ⊆ state (B++D) (middleSeeds B) ++ L := by
    intro p hp
    rcases p with ⟨v,u⟩
    obtain ⟨hu,hr⟩ := (mem_state (B++D) S v u).mp hp
    by_cases h : u ∈ middleSeeds B
    · exact List.mem_append_left _ ((mem_state _ _ v u).mpr ⟨h,hr⟩)
    · have hfix : ∀ r ∈ B, r u = u := by
        intro r hr
        apply Classical.byContradiction
        intro hn
        exact h ((middleSeeds_spec B u).mpr ⟨r,hr,hn⟩)
      obtain ⟨z,huz,hzv⟩ := (histories_append B D u v).mp hr
      have he := idle_histories B u hfix z huz
      subst z
      have hl : (v,u) ∈ L := List.mem_flatMap.mpr ⟨u,hu,List.mem_map.mpr ⟨v,hzv,rfl⟩⟩
      exact List.mem_append_right _ hl
  have hh := (state_nodup (B++D) S).length_le_of_subset sub
  rw [List.length_append] at hh
  have hl : L.length ≤ S.length*2^D.length := by
    dsimp [L]
    apply flatMap_upper
    intro u _
    simp [histories_length]
  have hS := Nat.mul_le_mul_right (2^D.length) (middleSeeds_length (B++D))
  change S.length*2^D.length ≤ _ at hS
  change (state (B++D) S).length ≤ _
  omega

theorem middle_budget_sharp (B D : Schedule n) (hv : valid (B++D)) :
    (D.length+1)*(state (B++D) (middleSeeds (B++D))).length ≤
      activeTotal (B++D)*2^(B.length+D.length) +
      (D.length+1)*(activeTotal (B++D)*2^D.length) := by
  have h1 := early_seed_budget B D hv
  have h2 := Nat.mul_le_mul_left (D.length+1) (late_seed_bound B D)
  rw [Nat.mul_add] at h2
  omega

-- The exact strengthened inequality in the same model. Taking B of length
-- o(W) with 2^B.length >> W makes the second error term negligible.
theorem total_call_finite_sharp (A B D E : Schedule n) (hvA : valid A)
    (hvM : valid (B++D)) (hcomplete : ∀ x y, Reach (A++(B++D)++E) x y) :
    (D.length+1)*(2*(n*n)) ≤ (D.length+1)*(moment A.reverse + moment E) +
      2*activeTotal (B++D)*2^(A.length+B.length+D.length+E.length) +
      (D.length+1)*(2*activeTotal (B++D)*2^(A.length+D.length+E.length)) := by
  have h1 := active_rectangle_bound A (B++D) E hvA hcomplete
  have h2 := middle_budget_sharp B D hvM
  have h3 := Nat.mul_le_mul_left (D.length+1) h1
  rw [Nat.mul_add] at h3
  have h4 := Nat.mul_le_mul_right (2*(2^A.length*2^E.length)) h2
  rw [Nat.add_mul (activeTotal (B++D)*2^(B.length+D.length))] at h4
  have hL : (D.length+1)*(2*((state (B++D) (middleSeeds (B++D))).length*(2^A.length*2^E.length))) =
      (D.length+1)*(state (B++D) (middleSeeds (B++D))).length*(2*(2^A.length*2^E.length)) := by ac_rfl
  rw [hL] at h3
  have hR1 : activeTotal (B++D)*2^(B.length+D.length)*(2*(2^A.length*2^E.length)) =
      2*activeTotal (B++D)*2^(A.length+B.length+D.length+E.length) := by
    simp only [Nat.pow_add]; ac_rfl
  have hR2 : (D.length+1)*(activeTotal (B++D)*2^D.length)*(2*(2^A.length*2^E.length)) =
      (D.length+1)*(2*activeTotal (B++D)*2^(A.length+D.length+E.length)) := by
    simp only [Nat.pow_add]; ac_rfl
  rw [hR1,hR2] at h4
  -- Align the two summations explicitly.
  omega

#print axioms middle_round_budget
#print axioms middle_budget_general
#print axioms middle_budget
#print axioms active_rectangle_bound
#print axioms total_call_finite
#print axioms early_seed_budget
#print axioms late_seed_bound
#print axioms total_call_finite_sharp
end GossipCalls80

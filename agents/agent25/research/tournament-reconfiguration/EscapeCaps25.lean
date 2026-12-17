import EscapeRigidity25

namespace EscapeCaps25
open EscapeRigidity25
variable {V : Type} [DecidableEq V]

-- A region closed under every feasible move using its truncated capacities.
structure CapRegion (V : Type) [DecidableEq V] where
  vs : List V
  arc : V → V → Prop
  b : Counts V
  k : Nat
  C : Counts V → Prop
  nodup : vs.Nodup
  complete : ∀ x, x ∈ vs
  feasible : ∀ c, C c → Feasible vs arc b k c
  closed : ∀ c, C c → ∀ i j, Move vs arc b k c i j → C (shift c i j 1)

-- Persistence of a donor limits the free capacity of every occupied target.
theorem pair_deficit (D : CapRegion V) {c : Counts V} (hc : D.C c)
    {i j : V} (hij : i ≠ j) (ha : D.arc i j) (hcj : 0 < c j)
    (hp : ∀ d, D.C d → 3 ≤ d i) : 3 + (D.b j - c j) ≤ c i := by
  have hci := hp c hc
  have hf := D.feasible c hc
  apply Classical.byContradiction
  intro h
  have hroom : c j + (c i - 2) ≤ D.b j := by omega
  have hrep : ∀ t, t ≤ c i - 2 → D.C (shift c i j t) := by
    intro t
    induction t with
    | zero =>
      intro _
      have hz : shift c i j 0 = c := by funext x; simp [shift]
      simpa only [hz] using hc
    | succ t ih =>
      intro ht
      have hct := ih (by omega)
      have hmove : Move D.vs D.arc D.b D.k (shift c i j t) i j := by
        apply move_occupied D.vs D.nodup D.complete D.arc D.b D.k
          (shift c i j t) hij ha
        · rw [shift_src]; omega
        · rw [shift_dst c hij]; omega
        · rw [shift_dst c hij]; omega
        · exact D.feasible _ hct
      have hnext := D.closed _ hct i j hmove
      rwa [shift_compose c hij] at hnext
  have hlast := hp _ (hrep (c i - 2) (by omega))
  rw [shift_src] at hlast
  omega

-- A feasible untruncated move leaving a capped region must exceed the
-- recipient cap, and must start precisely at that cap.
theorem port_at_cap (D : CapRegion V) (alpha : Counts V)
    {c : Counts V} (hc : D.C c) {i j : V}
    (hm : Move D.vs D.arc alpha D.k c i j) (hout : ¬ D.C (shift c i j 1)) :
    c j = D.b j := by
  have hf := D.feasible c hc
  have hle := hf.2.1 j
  apply Classical.byContradiction
  intro heq
  have hwithin : ∀ x, shift c i j 1 x ≤ D.b x := by
    intro x
    by_cases hxi : x = i
    · subst x; rw [shift_src]; exact Nat.le_trans (Nat.sub_le ..) (hf.2.1 i)
    by_cases hxj : x = j
    · subst x; rw [shift_dst c hm.1]; omega
    rw [shift_other c hxi hxj]; exact hf.2.1 x
  have hm' : Move D.vs D.arc D.b D.k c i j :=
    ⟨hm.1, hm.2.1, hm.2.2.1, hm.2.2.2.1, hwithin, hm.2.2.2.2.2⟩
  exact hout (D.closed c hc i j hm')

-- If the earliest of two persistent escapes has a port from outside this
-- pair, both truncated caps are at most k-4. This proof uses neither high
-- capacities nor any hypothesis about the other children.
theorem two_escape_caps (D : CapRegion V) (alpha : Counts V)
    {a b : V} (hab : a ≠ b) (ha : D.arc a b) (hba : ¬ D.arc b a)
    (hpa : ∀ d, D.C d → 3 ≤ d a) (hpb : ∀ d, D.C d → 3 ≤ d b)
    (hport : ∃ c j, D.C c ∧ Move D.vs D.arc alpha D.k c j a ∧ ¬ D.C (shift c j a 1)) :
    3 ≤ D.b a ∧ 3 ≤ D.b b ∧ D.b a ≤ D.k - 4 ∧ D.b b ≤ D.k - 4 := by
  obtain ⟨c,j,hc,hm,hout⟩ := hport
  have hja : j ≠ a := hm.1
  have hjb : j ≠ b := by intro h; subst j; exact hba hm.2.1
  have hj := hm.2.2.1
  have hca := hpa c hc
  have hcb := hpb c hc
  have hf := D.feasible c hc
  have hcap := port_at_cap D alpha hc hm hout
  have hbcap := hf.2.1 b
  have hmass := mass_triple_bound D.vs c (D.complete a) (D.complete b) (D.complete j)
    hab (Ne.symm hja) (Ne.symm hjb)
  rw [hf.1] at hmass
  have hdef := pair_deficit D hc hab ha (by omega : 0 < c b) hpa
  omega

theorem rank_eight_caps (D : CapRegion V) (alpha : Counts V) (hk : D.k = 8)
    {a b : V} (hab : a ≠ b) (ha : D.arc a b) (hba : ¬ D.arc b a)
    (hpa : ∀ d, D.C d → 3 ≤ d a) (hpb : ∀ d, D.C d → 3 ≤ d b)
    (hport : ∃ c j, D.C c ∧ Move D.vs D.arc alpha D.k c j a ∧ ¬ D.C (shift c j a 1)) :
    (D.b a = 3 ∨ D.b a = 4) ∧ (D.b b = 3 ∨ D.b b = 4) ∧
      ∀ c, D.C c → c a ≥ 3 + (D.b b - c b) := by
  have h := two_escape_caps D alpha hab ha hba hpa hpb hport
  refine ⟨by omega, by omega, ?_⟩
  intro c hc
  exact pair_deficit D hc hab ha (by have := hpb c hc; omega) hpa

-- The multirecipient version used for an arbitrary ordered escape set.
theorem mass_one (xs : List V) (f : Counts V) {j : V} (hj : j ∈ xs) :
    mass xs f = f j + mass (xs.erase j) f := by
  rw [mass_perm (List.perm_cons_erase hj) f]
  simp [mass]

omit [DecidableEq V] in theorem positive_mass (xs : List V) (f : Counts V) (h : 0 < mass xs f) :
    ∃ j, j ∈ xs ∧ 0 < f j := by
  induction xs with
  | nil => simp [mass] at h
  | cons x xs ih =>
    have he : mass (x :: xs) f = f x + mass xs f := by simp [mass]
    rw [he] at h
    by_cases hx : 0 < f x
    · exact ⟨x, by simp, hx⟩
    · obtain ⟨j,hj,hpos⟩ := ih (by omega)
      exact ⟨j, by simp [hj], hpos⟩

def deficit (b c : Counts V) (xs : List V) : Nat :=
  mass xs (fun x => b x - c x)

theorem deficit_step (b c : Counts V) (xs : List V) (hn : xs.Nodup)
    {i j : V} (hi : i ∉ xs) (hj : j ∈ xs) (hroom : c j < b j) :
    deficit b (shift c i j 1) xs + 1 = deficit b c xs := by
  have hij : i ≠ j := by intro h; subst j; exact hi hj
  unfold deficit
  rw [mass_one xs _ hj, mass_one xs _ hj]
  simp only [shift_dst c hij]
  have he : mass (xs.erase j) (fun x => b x - shift c i j 1 x) =
      mass (xs.erase j) (fun x => b x - c x) := by
    apply mass_congr
    intro x hx
    obtain ⟨hxj,hxs⟩ := (List.Nodup.mem_erase_iff hn).mp hx
    have hxi : x ≠ i := by intro h; subst x; exact hi hxs
    rw [shift_other c hxi hxj]
  rw [he]
  omega

theorem suffix_deficit (D : CapRegion V) (rs : List V) (hn : rs.Nodup)
    {i : V} (hi : i ∉ rs) (ha : ∀ j ∈ rs, D.arc i j)
    (hp : ∀ d, D.C d → 3 ≤ d i)
    (hocc : ∀ d, D.C d → ∀ j ∈ rs, 0 < d j)
    {c : Counts V} (hc : D.C c) : 3 + deficit D.b c rs ≤ c i := by
  have claim : ∀ n : Nat, ∀ d, D.C d → d i = n →
      3 + deficit D.b d rs ≤ d i := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro d hd hdi
      have hpi := hp d hd
      by_cases good : 3 + deficit D.b d rs ≤ d i
      · exact good
      have hpos : 0 < deficit D.b d rs := by omega
      obtain ⟨j,hj,hroom⟩ := positive_mass rs (fun x => D.b x - d x) hpos
      have hij : i ≠ j := by intro h; subst j; exact hi hj
      have hm : Move D.vs D.arc D.b D.k d i j :=
        move_occupied D.vs D.nodup D.complete D.arc D.b D.k d hij (ha j hj)
          (by omega) (hocc d hd j hj) (by omega) (D.feasible d hd)
      have hnxt := D.closed d hd i j hm
      have hdi' : shift d i j 1 i < n := by rw [shift_src]; omega
      have hineq := ih _ hdi' _ hnxt rfl
      have hstep := deficit_step D.b d rs hn hi hj (by omega)
      rw [shift_src] at hineq
      omega
  exact claim (c i) c hc rfl

#print axioms suffix_deficit
#print axioms pair_deficit
#print axioms port_at_cap
#print axioms two_escape_caps
#print axioms rank_eight_caps
end EscapeCaps25

import Std

namespace LadderRadix99

-- A graded ladder has two rank-r cells and one each of ranks 2,...,r-1.
def cellRank (r i : Nat) : Nat := if i<2 then r else r+1-i

theorem high_prefix (r d i : Nat) (hd : d+2≤r) (hi : i<d+2) :
    i<r ∧ r-d≤cellRank r i := by
  unfold cellRank
  split <;> omega

theorem filter_split {A : Type} (xs : List A) (p : A → Bool) :
    (xs.filter p).length+(xs.filter (fun x => !p x)).length=xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases hx : p x <;> simp [List.filter_cons,hx] <;> omega

theorem two_high_survivors (r d : Nat) (damaged : List Nat)
    (hd : d+2≤r) (hsize : damaged.length≤d) :
    ∃ i j, i≠j ∧ i<r ∧ j<r ∧ i∉damaged ∧ j∉damaged ∧
      r-d≤cellRank r i ∧ r-d≤cellRank r j := by
  let xs := List.range (d+2)
  let bad := xs.filter (fun x => damaged.contains x)
  let good := xs.filter (fun x => !damaged.contains x)
  have hbad : bad.Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have hsub : bad ⊆ damaged := by
    intro x hx
    have hb := (List.mem_filter.mp hx).2
    simpa using hb
  have hbadlen := hbad.length_le_of_subset hsub
  have hsplit : bad.length+good.length=d+2 := by
    simpa [bad,good,xs] using filter_split xs (fun x => damaged.contains x)
  have hgood : good.Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have hi : 0<good.length := by omega
  have hj : 1<good.length := by omega
  let i := good[0]
  let j := good[1]
  have hne : i≠j := by
    intro he
    have hh := (hgood.getElem_inj (hi:=hi) (hj:=hj)).mp he
    omega
  have hmi : i∈good := List.getElem_mem hi
  have hmj : j∈good := List.getElem_mem hj
  have hfi := List.mem_filter.mp hmi
  have hfj := List.mem_filter.mp hmj
  have hri : i<d+2 := List.mem_range.mp hfi.1
  have hrj : j<d+2 := List.mem_range.mp hfj.1
  have hni : i∉damaged := by simpa using hfi.2
  have hnj : j∉damaged := by simpa using hfj.2
  have hi' := high_prefix r d i hd hri
  have hj' := high_prefix r d j hd hrj
  exact ⟨i,j,hne,hi'.1,hj'.1,hni,hnj,hi'.2,hj'.2⟩

-- Every positive digit age belongs to the half-open interval of its place.
-- For later places, weight >= earlier weight times its radix, even with unit radices.
theorem age_intervals_disjoint (w1 w2 b1 d1 d2 : Nat)
    (hw : 0<w1) (hd1 : d1<b1) (hd2 : 1≤d2) (horder : b1*w1≤w2) :
    d1*w1 < d2*w2 := by
  calc
    d1*w1 < b1*w1 := Nat.mul_lt_mul_of_pos_right hd1 hw
    _ ≤ w2 := horder
    _ = 1*w2 := by simp
    _ ≤ d2*w2 := Nat.mul_le_mul_right w2 hd2

-- Distinct integer positions with the same residue are separated by a period.
theorem residue_gap (p i j : Nat) (hp : 0<p) (hij : i<j) (hres : i%p=j%p) : i+p≤j := by
  have hdiv : i/p < j/p := by
    have hi := Nat.mod_add_div i p
    have hj := Nat.mod_add_div j p
    by_cases hn : i/p < j/p
    · exact hn
    · have hmul := Nat.mul_le_mul_left p (Nat.le_of_not_gt hn)
      omega
  have hmul := Nat.mul_le_mul_left p (Nat.succ_le_of_lt hdiv)
  rw [Nat.mul_succ] at hmul
  have hi := Nat.mod_add_div i p
  have hj := Nat.mod_add_div j p
  omega

theorem separated_positions (f : Nat → Nat) (p n : Nat)
    (hstep : ∀ i<n, f i+p≤f (i+1)) : f 0+p*n≤f n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hb := ih (fun i hi => hstep i (by omega))
    have hs := hstep n (by omega)
    rw [Nat.mul_succ]
    omega

-- On each fresh path, at most I/p+1 occurrences of a phase. Combining
-- interior vertices and highest-phase macro vertices gives p*count <= 7*n.
theorem phase_balance (p I P V c z : Nat)
    (hinterior : p*c≤I+p*P) (hpaths : p*P≤2*I)
    (hmacro : V≤2*P) (hphase : z≤c+V) : p*z≤7*(I+V) := by
  have h1 := Nat.mul_le_mul_left p hmacro
  have h2 := Nat.mul_le_mul_left p hphase
  rw [Nat.mul_add] at h2
  rw [Nat.mul_comm 2 P, ← Nat.mul_assoc] at h1
  omega

theorem square_geometric (r : Nat) : r*r≤4^r := by
  induction r with
  | zero => decide
  | succ r ih =>
    by_cases hz : r=0
    · subst r; decide
    have hr : r+1≤2*r := by omega
    calc
      (r+1)*(r+1) ≤ (2*r)*(2*r) := Nat.mul_le_mul hr hr
      _ = 4*(r*r) := by change (2*r)*(2*r)=(2*2)*(r*r); ac_rfl
      _ ≤ 4*(4^r) := Nat.mul_le_mul_left 4 ih
      _ = 4^(r+1) := by rw [Nat.pow_succ,Nat.mul_comm]

-- A forcing term bounded by the same geometric envelope costs one extra factor.
theorem recurrence_geometric (S : Nat → Nat) (B D C p : Nat)
    (hD : B+1≤D) (h0 : S 0≤C*p)
    (hstep : ∀ r, S (r+1)≤B*S r+C*p*D^r) :
    ∀ r, S r≤C*p*D^r := by
  intro r
  induction r with
  | zero => simpa using h0
  | succ r ih =>
    calc
      S (r+1) ≤ B*S r+C*p*D^r := hstep r
      _ ≤ B*(C*p*D^r)+C*p*D^r := Nat.add_le_add_right (Nat.mul_le_mul_left B ih) _
      _ = (B+1)*(C*p*D^r) := by rw [Nat.add_mul,Nat.one_mul]
      _ ≤ D*(C*p*D^r) := Nat.mul_le_mul_right _ hD
      _ = C*p*D^(r+1) := by rw [Nat.pow_succ]; ac_rfl

#print axioms high_prefix
#print axioms filter_split
#print axioms two_high_survivors
#print axioms age_intervals_disjoint
#print axioms residue_gap
#print axioms separated_positions
#print axioms phase_balance
#print axioms square_geometric
#print axioms recurrence_geometric

end LadderRadix99

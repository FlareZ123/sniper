import Std
namespace MeteredPreferenceRepair46
abbrev Car := Nat × Nat

def prefTail (k : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun x => k <= x.1)).length
def outTail (k : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun x => k <= x.2)).length
def crossing (k : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun x => x.1 < k && k <= x.2)).length
def Valid (cs : List Car) : Prop := ∀ x ∈ cs, x.1 <= x.2
def demand (k a : Nat) (cs : List Car) : Nat :=
  prefTail k cs + (if k <= a then 1 else 0)

theorem tail_mass (k : Nat) (cs : List Car) (hv : Valid cs) :
    outTail k cs = prefTail k cs + crossing k cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc : c.1 <= c.2 := hv c (by simp)
    have ht : Valid cs := fun u hu => hv u (by simp [hu])
    specialize ih ht
    simp only [prefTail, outTail, crossing, List.filter_cons] at ih ⊢
    split <;> split <;> split <;> simp_all <;> omega

theorem positive_crossing (k : Nat) (cs : List Car) (h : 0 < crossing k cs) :
    ∃ a y pre post, cs = pre ++ (a,y) :: post ∧ a < k ∧ k <= y := by
  induction cs with
  | nil => simp [crossing] at h
  | cons u us ih =>
    rcases u with ⟨a,y⟩
    by_cases hxy : a < k ∧ k <= y
    · exact ⟨a,y,[],us,by simp,hxy.1,hxy.2⟩
    · have hp : 0 < crossing k us := by
        simpa [crossing, hxy] using h
      obtain ⟨b,z,pre,post,he,hb,hz⟩ := ih hp
      exact ⟨b,z,(a,y)::pre,post,by simp [he],hb,hz⟩

/-- A full suffix plus a feasible incoming tail demand forces a car whose
    original preference is smaller than the carried preference but whose
    parking position can accept that carried preference. -/
theorem crossing_witness (n k : Nat) (cs : List Car) (hv : Valid cs)
    (hfull : outTail k cs = n+1-k)
    (hfeas : demand k k cs <= n+1-k) :
    ∃ a y pre post, cs = pre ++ (a,y) :: post ∧ a < k ∧ k <= y := by
  have hm := tail_mass k cs hv
  have hd : demand k k cs = prefTail k cs + 1 := by simp [demand]
  apply positive_crossing
  omega

/-- Swap the carried preference into an earlier car, preserving total
    tail demand at every cut. The parked outcome is unchanged. -/
theorem swap_demand (k a b y : Nat) (pre post : List Car) :
    demand k b (pre ++ (a,y)::post) = demand k a (pre ++ (b,y)::post) := by
  by_cases ha : k <= a <;> by_cases hb : k <= b <;>
    simp [demand, prefTail, List.filter_append, ha, hb] <;> omega

theorem swap_out (k a b y : Nat) (pre post : List Car) :
    outTail k (pre ++ (a,y)::post) = outTail k (pre ++ (b,y)::post) := by
  by_cases hy : k <= y <;> simp [outTail, List.filter_append, hy]

/-- Raising the old preference to a value no greater than the original
    outcome retains the first-free property in its original occupancy. -/
theorem raise_preference (occupied : Nat → Prop) (a b y : Nat)
    (hab : a <= b) (hby : b <= y) (hy : ¬ occupied y)
    (hblocked : ∀ x, a <= x → x < y → occupied x) :
    b <= y ∧ ¬ occupied y ∧ ∀ x, b <= x → x < y → occupied x := by
  exact ⟨hby,hy,fun x hx hz => hblocked x (by omega) hz⟩

/-- Moving a higher preference earlier does not increase any suffix count
    in a future window which contains the current index but not the old one. -/
theorem future_window (k a b : Nat) (hab : a <= b) :
    (if k <= a then 1 else 0 : Nat) <= (if k <= b then 1 else 0 : Nat) := by
  split <;> split <;> omega

inductive Repair (M : Nat) : List Car → Nat → List Car → Nat → Prop
  | stop (cs : List Car) (a : Nat) (h : a <= M) : Repair M cs a cs a
  | swap (pre post : List Car) (a b y : Nat) (hab : a < b) (hby : b <= y)
      (ds : List Car) (z : Nat)
      (h : Repair M (pre ++ (b,y)::post) a ds z) :
      Repair M (pre ++ (a,y)::post) b ds z

/-- The repair algorithm always terminates when every cut has feasible tail
    demand and all suffixes above the largest vacancy are full. -/
theorem repair_exists (n M b : Nat) (cs : List Car) (hv : Valid cs)
    (hfull : ∀ k, M < k → outTail k cs = n+1-k)
    (hfeas : ∀ k, demand k b cs <= n+1-k) :
    ∃ ds z, Repair M cs b ds z ∧ z <= M := by
  induction b using Nat.strongRecOn generalizing cs with
  | ind b ih =>
    by_cases h : b <= M
    · exact ⟨cs,b,Repair.stop cs b h,h⟩
    · have hmb : M < b := by omega
      obtain ⟨a,y,pre,post,he,hab,hby⟩ := crossing_witness n b cs hv (hfull b hmb) (hfeas b)
      subst cs
      let ns := pre ++ (b,y)::post
      have hn : Valid ns := by
        intro u hu
        simp [ns] at hu
        rcases hu with hu | hu | hu
        · exact hv u (by simp [hu])
        · subst u; exact hby
        · exact hv u (by simp [hu])
      have hf : ∀ k, M < k → outTail k ns = n+1-k := by
        intro k hk
        rw [show outTail k ns = outTail k (pre ++ (a,y)::post) from (swap_out k a b y pre post).symm]
        exact hfull k hk
      have hd : ∀ k, demand k a ns <= n+1-k := by
        intro k
        rw [show demand k a ns = demand k b (pre ++ (a,y)::post) from (swap_demand k a b y pre post).symm]
        exact hfeas k
      obtain ⟨ds,z,hr,hz⟩ := ih a hab ns hn hf hd
      exact ⟨ds,z,Repair.swap pre post a b y hab hby ds z hr,hz⟩

theorem repair_conservation (M : Nat) (cs ds : List Car) (a b : Nat)
    (h : Repair M cs a ds b) : ∀ k, demand k a cs = demand k b ds := by
  induction h with
  | stop => intro k; rfl
  | swap pre post a b y hab hby ds z h ih =>
    intro k
    rw [swap_demand, ih]

theorem repair_terminates (M : Nat) (cs ds : List Car) (a b : Nat)
    (h : Repair M cs a ds b) : b <= M := by
  induction h with
  | stop cs a h => exact h
  | swap pre post a b y hab hby ds z h ih => exact ih

#print axioms tail_mass
#print axioms crossing_witness
#print axioms swap_demand
#print axioms swap_out
#print axioms raise_preference
#print axioms future_window
#print axioms repair_exists
#print axioms repair_conservation
#print axioms repair_terminates
end MeteredPreferenceRepair46

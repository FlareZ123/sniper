import Std

namespace RootedCritical84

-- A feature's support is the list of its new root coordinates.
structure Arc where
  target : Nat
  mass : Int

structure Feature where
  roots : List Nat
  arcs : List Arc

def contained (S : Nat → Bool) (R : List Nat) : Bool := R.all S

def totalMass (f : Feature) : Int := (f.arcs.map (·.mass)).sum

def insideMass (S : Nat → Bool) (f : Feature) : Int :=
  ((f.arcs.filter (fun a => S a.target)).map (·.mass)).sum

def supply (S : Nat → Bool) (f : Feature) : Int :=
  if contained S f.roots then totalMass f else 0

def crossing (S : Nat → Bool) (f : Feature) : Int :=
  if contained S f.roots then 0 else insideMass S f

def valid (f : Feature) : Prop :=
  ∀ a ∈ f.arcs, a.target ∈ f.roots ∧ 0 ≤ a.mass

def closedFeature (S : Nat → Bool) (f : Feature) : Prop :=
  ∀ a ∈ f.arcs, 0 < a.mass → S a.target = true → contained S f.roots = true

theorem sum_nonneg (xs : List Int) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons]
    omega

theorem sum_eq_zero_iff (xs : List Int) (h : ∀ a ∈ xs, 0 ≤ a) :
    xs.sum = 0 ↔ ∀ a ∈ xs, a = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hh : ∀ b ∈ xs, 0 ≤ b := fun b hb => h b (by simp [hb])
    have hnon := sum_nonneg xs hh
    have hi := ih hh
    simp only [List.sum_cons, List.mem_cons]
    constructor
    · intro hz b hb
      have ha0 : a = 0 := by omega
      have ht0 : xs.sum = 0 := by omega
      rcases hb with rfl | hb
      · exact ha0
      · exact hi.mp ht0 b hb
    · intro h0
      have ha0 := h0 a (Or.inl rfl)
      have ht0 := hi.mpr (fun b hb => h0 b (Or.inr hb))
      omega

theorem contained_iff (S : Nat → Bool) (R : List Nat) :
    contained S R = true ↔ ∀ i ∈ R, S i = true := by
  simp [contained, List.all_eq_true]

theorem inside_nonneg (S : Nat → Bool) (f : Feature) (h : valid f) :
    0 ≤ insideMass S f := by
  apply sum_nonneg
  intro x hx
  simp only [List.mem_map, List.mem_filter] at hx
  obtain ⟨a, ha, rfl⟩ := hx
  exact (h a ha.1).2

theorem inside_eq_total (S : Nat → Bool) (f : Feature) (h : valid f)
    (hc : contained S f.roots = true) : insideMass S f = totalMass f := by
  have ha : ∀ a ∈ f.arcs, S a.target = true := fun a hm =>
    (contained_iff S f.roots).mp hc a.target (h a hm).1
  have hfilter : f.arcs.filter (fun a => S a.target) = f.arcs := by
    apply List.filter_eq_self.mpr
    exact ha
  simp [insideMass, totalMass, hfilter]

theorem crossing_nonneg (S : Nat → Bool) (f : Feature) (h : valid f) :
    0 ≤ crossing S f := by
  unfold crossing
  split
  · omega
  · exact inside_nonneg S f h

theorem mass_decomposition (S : Nat → Bool) (f : Feature) (h : valid f) :
    insideMass S f = supply S f + crossing S f := by
  by_cases hc : contained S f.roots = true
  · simp [supply,crossing,hc,inside_eq_total S f h hc]
  · simp [supply,crossing,hc]

theorem inside_zero_iff (S : Nat → Bool) (f : Feature) (h : valid f) :
    insideMass S f = 0 ↔ ∀ a ∈ f.arcs, S a.target = true → a.mass = 0 := by
  have hnon : ∀ x ∈ (f.arcs.filter (fun a => S a.target)).map (·.mass), 0 ≤ x := by
    intro x hx
    simp only [List.mem_map, List.mem_filter] at hx
    obtain ⟨a,ha,rfl⟩ := hx
    exact (h a ha.1).2
  rw [insideMass, sum_eq_zero_iff _ hnon]
  constructor
  · intro h0 a ha hs
    exact h0 a.mass (List.mem_map.mpr ⟨a,List.mem_filter.mpr ⟨ha,hs⟩,rfl⟩)
  · intro h0 x hx
    simp only [List.mem_map, List.mem_filter] at hx
    obtain ⟨a,ha,rfl⟩ := hx
    exact h0 a ha.1 ha.2

theorem crossing_zero_iff_closed (S : Nat → Bool) (f : Feature) (h : valid f) :
    crossing S f = 0 ↔ closedFeature S f := by
  by_cases hc : contained S f.roots = true
  · simp [crossing,closedFeature,hc]
  · simp only [crossing,ite_eq_right hc]
    rw [inside_zero_iff S f h]
    constructor
    · intro h0 a ha hp hs
      have hz := h0 a ha hs
      omega
    · intro hcl a ha hs
      have hn := (h a ha).2
      by_cases hp : 0 < a.mass
      · exact False.elim (hc (hcl a ha hp hs))
      · omega

def massIn (S : Nat → Bool) (fs : List Feature) : Int := (fs.map (insideMass S)).sum

def supplyIn (S : Nat → Bool) (fs : List Feature) : Int := (fs.map (supply S)).sum

def totalCrossing (S : Nat → Bool) (fs : List Feature) : Int := (fs.map (crossing S)).sum

def closed (S : Nat → Bool) (fs : List Feature) : Prop :=
  ∀ f ∈ fs, closedFeature S f

theorem all_mass_decomposition (S : Nat → Bool) (fs : List Feature)
    (h : ∀ f ∈ fs, valid f) : massIn S fs = supplyIn S fs + totalCrossing S fs := by
  induction fs with
  | nil => rfl
  | cons f fs ih =>
    have hf := mass_decomposition S f (h f (by simp))
    have ht := ih (fun g hg => h g (by simp [hg]))
    simp only [massIn,supplyIn,totalCrossing,List.map_cons,List.sum_cons] at *
    omega

theorem total_crossing_nonneg (S : Nat → Bool) (fs : List Feature)
    (h : ∀ f ∈ fs, valid f) : 0 ≤ totalCrossing S fs := by
  apply sum_nonneg
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨f,hf,rfl⟩ := hx
  exact crossing_nonneg S f (h f hf)

theorem balance_inequality (S : Nat → Bool) (fs : List Feature)
    (h : ∀ f ∈ fs, valid f) : supplyIn S fs ≤ massIn S fs := by
  have he := all_mass_decomposition S fs h
  have hn := total_crossing_nonneg S fs h
  omega

theorem critical_iff_closed (S : Nat → Bool) (fs : List Feature)
    (h : ∀ f ∈ fs, valid f) : supplyIn S fs = massIn S fs ↔ closed S fs := by
  have he := all_mass_decomposition S fs h
  have hn : ∀ x ∈ fs.map (crossing S), 0 ≤ x := by
    intro x hx
    obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hx
    exact crossing_nonneg S f (h f hf)
  constructor
  · intro hc f hf
    have hz : totalCrossing S fs = 0 := by omega
    have hi := (sum_eq_zero_iff _ hn).mp hz (crossing S f) (List.mem_map.mpr ⟨f,hf,rfl⟩)
    exact (crossing_zero_iff_closed S f (h f hf)).mp hi
  · intro hc
    have hz : totalCrossing S fs = 0 := (sum_eq_zero_iff _ hn).mpr (by
      intro x hx
      obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hx
      exact (crossing_zero_iff_closed S f (h f hf)).mpr (hc f hf))
    omega

theorem closed_union (S T : Nat → Bool) (fs : List Feature)
    (hs : closed S fs) (ht : closed T fs) : closed (fun i => S i || T i) fs := by
  intro f hf a ha hp hin
  simp only [Bool.or_eq_true] at hin
  apply (contained_iff _ f.roots).mpr
  intro i hi
  rcases hin with hin | hin
  · have hh := (contained_iff S f.roots).mp (hs f hf a ha hp hin) i hi
    simp [hh]
  · have hh := (contained_iff T f.roots).mp (ht f hf a ha hp hin) i hi
    simp [hh]

theorem closed_intersection (S T : Nat → Bool) (fs : List Feature)
    (hs : closed S fs) (ht : closed T fs) : closed (fun i => S i && T i) fs := by
  intro f hf a ha hp hin
  simp only [Bool.and_eq_true] at hin
  apply (contained_iff _ f.roots).mpr
  intro i hi
  have h1 := (contained_iff S f.roots).mp (hs f hf a ha hp hin.1) i hi
  have h2 := (contained_iff T f.roots).mp (ht f hf a ha hp hin.2) i hi
  simp [h1,h2]

-- Directed edges describe the implications generated by positive allocations.
structure Implication where
  src : Nat
  dst : Nat

def net (S : Nat → Bool) (e : Implication) : Int :=
  (if S e.src then 1 else 0) - (if S e.dst then 1 else 0)

def noOutgoing (S : Nat → Bool) (es : List Implication) : Prop :=
  ∀ e ∈ es, S e.src = true → S e.dst = true

theorem net_nonpos (S : Nat → Bool) (e : Implication)
    (h : S e.src = true → S e.dst = true) : net S e ≤ 0 := by
  unfold net
  cases h1 : S e.src <;> cases h2 : S e.dst <;> simp_all

theorem sum_net_nonpos (S : Nat → Bool) (es : List Implication)
    (h : noOutgoing S es) : ((es.map (net S)).sum) ≤ 0 := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := net_nonpos S e (h e (by simp))
    have ht := ih (fun f hf => h f (by simp [hf]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem strict_cut (S : Nat → Bool) (es : List Implication)
    (h : noOutgoing S es)
    (hex : ∃ e ∈ es, S e.src = false ∧ S e.dst = true) :
    (es.map (net S)).sum < 0 := by
  induction es with
  | nil => simp at hex
  | cons e es ih =>
    have he := net_nonpos S e (h e (by simp))
    have hh : noOutgoing S es := fun f hf => h f (by simp [hf])
    have ht := sum_net_nonpos S es hh
    obtain ⟨f,hf,hsrc,hdst⟩ := hex
    simp only [List.mem_cons] at hf
    rcases hf with rfl | hf
    · have hnet : net S f = -1 := by simp [net,hsrc,hdst]
      simp only [List.map_cons,List.sum_cons]
      omega
    · have hlt := ih hh ⟨f,hf,hsrc,hdst⟩
      simp only [List.map_cons,List.sum_cons]
      omega

-- Retention loss inequality: equality of totals forces every local loss to saturate.
structure Loss where
  overlap : Int
  discarded : Int

def slack (x : Loss) : Int := x.overlap - x.discarded

theorem all_losses_tight (xs : List Loss) (h : ∀ x ∈ xs, x.discarded ≤ x.overlap)
    (ht : (xs.map slack).sum = 0) : ∀ x ∈ xs, x.discarded = x.overlap := by
  have hn : ∀ z ∈ xs.map slack, 0 ≤ z := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    have hh := h x hx
    unfold slack
    omega
  intro x hx
  have he := (sum_eq_zero_iff _ hn).mp ht (slack x) (List.mem_map.mpr ⟨x,hx,rfl⟩)
  unfold slack at he
  omega

-- Homogeneous rational-sphere identities for actual rooted-pattern realization.
theorem internal_conic (c p q : Int) :
    2*(2*q*q-c*p*p)*(2*q*q-c*p*p) + c*(4*p*q)*(4*p*q) =
      2*(2*q*q+c*p*p)*(2*q*q+c*p*p) := by grind

theorem external_sphere (s u : Int) :
    (u-s)*(u-s)+4*u*s = (u+s)*(u+s) := by grind

theorem scaled_vertex_balance (d r e c : Int)
    (h1 : d*d+e=r*r) (h2 : r*r+c=1) : d*d+e+c=1 := by omega

end RootedCritical84

#print axioms RootedCritical84.sum_eq_zero_iff
#print axioms RootedCritical84.mass_decomposition
#print axioms RootedCritical84.balance_inequality
#print axioms RootedCritical84.critical_iff_closed
#print axioms RootedCritical84.closed_union
#print axioms RootedCritical84.closed_intersection
#print axioms RootedCritical84.strict_cut
#print axioms RootedCritical84.all_losses_tight
#print axioms RootedCritical84.internal_conic
#print axioms RootedCritical84.external_sphere
#print axioms RootedCritical84.scaled_vertex_balance

import SlaterExact111

namespace Packing111
open SlaterExact111

/-- Greedy packing of pairwise disjoint lists. Every processed vertex's list
    meets a selected list. This construction needs no graph structure. -/
theorem greedy {V : Type} (N : V → List V)
    (hself : ∀ v, v ∈ N v) (hnodup : ∀ v, (N v).Nodup) :
    ∀ xs : List V, ∃ P : List V, (P.flatMap N).Nodup ∧
      ∀ v ∈ xs, ∃ c ∈ P, ∃ w, w ∈ N v ∧ w ∈ N c := by
  classical
  intro xs
  induction xs with
  | nil => exact ⟨[],List.nodup_nil,by simp⟩
  | cons v xs ih =>
    obtain ⟨P,hP,hcover⟩ := ih
    by_cases h : ∃ c ∈ P, ∃ w, w ∈ N v ∧ w ∈ N c
    · refine ⟨P,hP,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with he | he
      · subst x; exact h
      · exact hcover x he
    · refine ⟨v::P,?_,?_⟩
      · rw [List.flatMap_cons,List.nodup_append]
        refine ⟨hnodup v,hP,?_⟩
        intro a ha b hb he
        subst b
        obtain ⟨c,hc,hw⟩ := List.mem_flatMap.mp hb
        exact h ⟨c,hc,a,ha,hw⟩
      · intro x hx
        rcases List.mem_cons.mp hx with he | he
        · subst x
          exact ⟨v,List.mem_cons.mpr (Or.inl rfl),v,hself v,hself v⟩
        · obtain ⟨c,hc,w,hv,hw⟩ := hcover x he
          exact ⟨c,List.mem_cons.mpr (Or.inr hc),w,hv,hw⟩

theorem packed_length {V : Type} (N : V → List V) (q : Nat)
    (hN : ∀ v, q ≤ (N v).length) (P : List V) :
    q*P.length ≤ (P.flatMap N).length := by
  induction P with
  | nil => simp
  | cons p P ih =>
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.mul_add,Nat.mul_one]
    have hp := hN p
    omega

theorem saturation {V : Type} (U L : List V) (hU : ∀ v, v ∈ U)
    (hL : L.Nodup) (hs : U.length ≤ L.length) : ∀ v, v ∈ L := by
  classical
  intro v
  by_cases hv : v ∈ L
  · exact hv
  · have hnd : (v::L).Nodup := List.nodup_cons.mpr ⟨hv,hL⟩
    have sub : v::L ⊆ U := fun _ _ => hU _
    have h := hnd.length_le_of_subset sub
    simp only [List.length_cons] at h
    omega

/-- Lift a uniform-radius cover by a list to a burning cover with distinct
    available radii. Arbitrary unused centers are harmless. -/
theorem cover_list {V : Type} (adj : V → V → Prop) (default : V)
    (P : List V) (R k : Nat) (hsize : P.length+R ≤ k)
    (hcover : ∀ v, ∃ c ∈ P, Reach adj R c v) : BurnsIn adj k := by
  let ign : Fin k → V := fun i => P.getD (i.val-R) default
  refine ⟨ign,?_⟩
  intro v
  obtain ⟨c,hc,hr⟩ := hcover v
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hc
  let j : Fin k := ⟨i+R,by omega⟩
  have hcenter : ign j = c := by
    change P.getD (i+R-R) default=c
    rw [Nat.add_sub_cancel]
    rw [← List.getElem_eq_getD (h:=hi) default]
    exact he
  refine ⟨j,?_⟩
  rw [hcenter]
  exact reach_mono hr (by dsimp [j]; omega)

def closed {V : Type} [DecidableEq V] (U : List V) (adj : V → V → Prop)
    [DecidableRel adj] (u : V) : List V :=
  U.filter (fun v => decide (u=v ∨ adj u v))

theorem closed_mem {V : Type} [DecidableEq V] {U : List V} (hU : ∀ v, v ∈ U)
    {adj : V → V → Prop} [DecidableRel adj] {u v : V} :
    v ∈ closed U adj u ↔ u=v ∨ adj u v := by
  simp [closed,hU v]

theorem overlap_reach {V : Type} [DecidableEq V] {U : List V} (hU : ∀ v, v ∈ U)
    {adj : V → V → Prop} [DecidableRel adj]
    (hs : ∀ u v, adj u v → adj v u) {c v w : V}
    (hc : w ∈ closed U adj c) (hv : w ∈ closed U adj v) : Reach adj 2 c v := by
  rcases (closed_mem hU).mp hc with h | h
  · subst w
    rcases (closed_mem hU).mp hv with h | h
    · subst v; exact .wait (.wait (.refl c))
    · exact .wait (.step (.refl c) (hs _ _ h))
  · rcases (closed_mem hU).mp hv with h' | h'
    · subst w; exact .wait (.step (.refl c) h)
    · exact .step (.step (.refl c) h) (hs _ _ h')

/-- Minimum closed-neighborhood size q>0 gives a sharp uniform bound:
    whenever |V| <= s*q, there is a burning cover with s+1 rounds.
    Connectedness is NOT required. -/
theorem minimum_degree_burning {V : Type} [DecidableEq V]
    (U : List V) (hU : ∀ v, v ∈ U) (hnd : U.Nodup) (default : V)
    (adj : V → V → Prop) [DecidableRel adj]
    (hsymm : ∀ u v, adj u v → adj v u)
    (q s : Nat) (hq : 0<q) (hdeg : ∀ u, q≤(closed U adj u).length)
    (hs : U.length ≤ s*q) : BurnsIn adj (s+1) := by
  let N := closed U adj
  have hself : ∀ v, v ∈ N v := fun v => (closed_mem hU).mpr (Or.inl rfl)
  have hN : ∀ v, (N v).Nodup := fun v => List.Pairwise.filter _ hnd
  obtain ⟨P,hP,hcover⟩ := greedy N hself hN U
  have hl := packed_length N q hdeg P
  have hsubl : P.flatMap N ⊆ U := fun _ _ => hU _
  have hbound := hP.length_le_of_subset hsubl
  have hPsize : P.length ≤ s := Nat.le_of_mul_le_mul_left
    (Nat.le_trans hl (Nat.le_trans hbound (by simpa [Nat.mul_comm] using hs))) hq
  by_cases hlt : P.length < s
  · apply cover_list adj default P 2 (s+1) (by omega)
    intro v
    obtain ⟨c,hc,w,hv,hw⟩ := hcover v (hU v)
    exact ⟨c,hc,overlap_reach hU hsymm hw hv⟩
  · have he : P.length=s := by omega
    have hsat : U.length ≤ (P.flatMap N).length := by
      rw [he] at hl
      exact Nat.le_trans (by simpa [Nat.mul_comm] using hs) hl
    have hfull := saturation U (P.flatMap N) hU hP hsat
    apply cover_list adj default P 1 (s+1) (by omega)
    intro v
    obtain ⟨c,hc,hv⟩ := List.mem_flatMap.mp (hfull v)
    refine ⟨c,hc,?_⟩
    rcases (closed_mem hU).mp hv with h | h
    · subst v; exact .wait (.refl c)
    · exact .step (.refl c) h

/-- The equivalent maximum-degree-sum witness definition of the Slater
    threshold: some s distinct vertices have sufficient closed degree sum. -/
def SlaterWitness {V : Type} [DecidableEq V] (U : List V) (adj : V → V → Prop)
    [DecidableRel adj] (s : Nat) : Prop :=
  ∃ P : List V, P.Nodup ∧ P.length=s ∧
    U.length ≤ (P.map (fun v => (closed U adj v).length)).sum

def SlaterExact {V : Type} [DecidableEq V] (U : List V) (adj : V → V → Prop)
    [DecidableRel adj] (s : Nat) : Prop :=
  SlaterWitness U adj s ∧ ∀ j<s, ¬SlaterWitness U adj j

theorem regular_sum {V : Type} (f : V → Nat) (q : Nat) (hf : ∀ v, f v=q)
    (P : List V) : (P.map f).sum=q*P.length := by
  induction P with
  | nil => simp
  | cons v P ih =>
    simp [hf v,ih,Nat.mul_add,Nat.add_comm]

/-- Literal regular-graph form of touch 250, for every finite nonempty
    graph with the source's Slater threshold witness. -/
theorem regular_slater_burning {V : Type} [DecidableEq V]
    (U : List V) (hU : ∀ v, v ∈ U) (hnd : U.Nodup) (default : V)
    (adj : V → V → Prop) [DecidableRel adj]
    (hsymm : ∀ u v, adj u v → adj v u)
    (q s : Nat) (hq : 0<q) (hreg : ∀ u, (closed U adj u).length=q)
    (hsl : SlaterWitness U adj s) : BurnsIn adj (s+1) := by
  obtain ⟨P,_,hsize,hs⟩ := hsl
  rw [regular_sum _ q hreg P,hsize] at hs
  exact minimum_degree_burning U hU hnd default adj hsymm q s hq
    (fun u => Nat.le_of_eq (hreg u).symm) (by simpa [Nat.mul_comm] using hs)

#print axioms greedy
#print axioms packed_length
#print axioms saturation
#print axioms cover_list
#print axioms overlap_reach
#print axioms minimum_degree_burning
#print axioms regular_sum
#print axioms regular_slater_burning
end Packing111

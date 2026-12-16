import Std

namespace CoverProjection41

abbrev Mask (α : Type) := α → Bool
abbrev Demand (α : Type) := α → Nat

def Cover {α : Type} (edge : α → α → Prop) (c : Mask α) : Prop :=
  ∀ u v, edge u v → c u=true ∨ c v=true

def Indep {α : Type} (edge : α → α → Prop) (c : Mask α) : Prop :=
  ∀ u v, edge u v → ¬(c u=true ∧ c v=true)

def counts {α : Type} (cs : List (Mask α)) (v : α) : Nat := cs.countP (fun c => c v)

-- Exponent divisibility by a product of exactly s cover monomials.
-- Each mask is squarefree; all covers can be used since every cover contains
-- a minimal cover (the same generated monomial ideal).
def PowMem {α : Type} (edge : α → α → Prop) (s : Nat) (a : Demand α) : Prop :=
  ∃ cs : List (Mask α), cs.length=s ∧ (∀ c ∈ cs, Cover edge c) ∧ ∀ v, counts cs v≤a v

-- x^(a) times a positive power of the squarefree monomial on the complement of T.
def RadTest {α : Type} (edge : α → α → Prop) (s : Nat) (a : Demand α) (T : Mask α) : Prop :=
  ∃ q : Nat, 0<q ∧ PowMem edge s (fun v => a v+if T v then 0 else q)

-- A schedule for induced T, represented by independent masks supported on T.
def Colorable {α : Type} (edge : α → α → Prop) (b : Demand α) (T : Mask α) (s : Nat) : Prop :=
  ∃ cs : List (Mask α), cs.length≤s ∧
    (∀ c ∈ cs, Indep edge c ∧ ∀ v, c v=true → T v=true) ∧
    ∀ v, T v=true → b v≤counts cs v

def trimComplement {α : Type} (T c : Mask α) : Mask α := fun v => T v && !(c v)

def complement {α : Type} (c : Mask α) : Mask α := fun v => !(c v)

theorem counts_cons {α : Type} (c : Mask α) (cs : List (Mask α)) (v : α) :
    counts (c::cs) v=(if c v then 1 else 0)+counts cs v := by
  cases h : c v <;> simp [counts,h,Nat.add_comm]

theorem counts_append {α : Type} (cs ds : List (Mask α)) (v : α) :
    counts (cs++ds) v=counts cs v+counts ds v := by simp [counts,List.countP_append]

theorem counts_le_length {α : Type} (cs : List (Mask α)) (v : α) : counts cs v≤cs.length := List.countP_le_length

theorem counts_trim {α : Type} (T : Mask α) (cs : List (Mask α)) (v : α) (hv : T v=true) :
    counts (cs.map (trimComplement T)) v+counts cs v=cs.length := by
  induction cs with
  | nil => simp [counts]
  | cons c cs ih =>
    rw [List.map_cons,counts_cons,counts_cons,List.length_cons]
    cases h : c v <;> simp [trimComplement,h,hv] <;> omega

theorem counts_complement {α : Type} (cs : List (Mask α)) (v : α) :
    counts (cs.map complement) v+counts cs v=cs.length := by
  induction cs with
  | nil => simp [counts]
  | cons c cs ih =>
    rw [List.map_cons,counts_cons,counts_cons,List.length_cons]
    cases h : c v <;> simp [complement,h] <;> omega

theorem trim_indep {α : Type} {edge : α → α → Prop} {c : Mask α} (T : Mask α)
    (hc : Cover edge c) : Indep edge (trimComplement T c) ∧ ∀ v, trimComplement T c v=true → T v=true := by
  constructor
  · intro u v huv hboth
    have hor := hc u v huv
    simp [trimComplement] at hboth
    rcases hor with hu | hv <;> simp_all
  · intro v hv
    simp [trimComplement] at hv
    exact hv.1

theorem complement_cover {α : Type} {edge : α → α → Prop} {c : Mask α}
    (hc : Indep edge c) : Cover edge (complement c) := by
  intro u v huv
  have hn := hc u v huv
  cases hu : c u <;> cases hv : c v <;> simp [complement,hu,hv] at *

theorem false_indep {α : Type} (edge : α → α → Prop) : Indep edge (fun _ => false) := by
  intro u v h
  simp

theorem replicate_false_counts {α : Type} (n : Nat) (v : α) :
    counts (List.replicate n (fun _ => false)) v=0 := by
  induction n with
  | zero => simp [counts]
  | succ n ih => rw [List.replicate_succ,counts_cons,ih]; simp

theorem radical_colorable {α : Type} (edge : α → α → Prop) (s : Nat) (a : Demand α) (T : Mask α) :
    RadTest edge s a T ↔ Colorable edge (fun v => s-a v) T s := by
  constructor
  · rintro ⟨q,hq,cs,hcs,hcover,hmem⟩
    refine ⟨cs.map (trimComplement T),by simp [hcs],?_,?_⟩
    · intro c hm
      obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hm
      exact trim_indep T (hcover d hd)
    · intro v hv
      have hm := hmem v
      simp [hv] at hm
      have he := counts_trim T cs v hv
      change s-a v≤counts (cs.map (trimComplement T)) v
      rw [hcs] at he
      omega
  · rintro ⟨cs,hcs,hind,hcover⟩
    let ds := cs++List.replicate (s-cs.length) (fun _ => false)
    have hlen : ds.length=s := by simp [ds]; omega
    have hd : ∀ c ∈ ds, Indep edge c := by
      intro c hc
      rcases List.mem_append.mp hc with hm | hm
      · exact (hind c hm).1
      · have he := List.eq_of_mem_replicate hm
        subst c
        exact false_indep edge
    refine ⟨s+1,by omega,ds.map complement,by simp [hlen],?_,?_⟩
    · intro c hm
      obtain ⟨d,hdm,rfl⟩ := List.mem_map.mp hm
      exact complement_cover (hd d hdm)
    · intro v
      have he := counts_complement ds v
      have hm := counts_le_length (ds.map complement) v
      rw [List.length_map,hlen] at hm
      cases hv : T v
      · simp [hv]; omega
      · have hcov := hcover v hv
        change s-a v≤counts cs v at hcov
        rw [hlen] at he
        have hs : counts ds v=counts cs v := by rw [counts_append,replicate_false_counts,Nat.add_zero]
        simp [hv]
        omega

#print axioms radical_colorable
end CoverProjection41

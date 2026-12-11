import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SeriesParallel70

def vertices : List Nat := [1,2,3,4,5,6]
def pEdges : List (Nat × Nat) := [6,3,4,1].flatMap (fun x => [2,5].map (fun y => (x,y)))
def qEdges : List (Nat × Nat) := [(2,1),(3,1),(5,4),(3,4),(5,6),(2,6)]

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | v::vs => subsets vs ++ (subsets vs).map (fun s => v::s)

theorem mem_subsets_iff (b rem : List Nat) : b ∈ subsets rem ↔ b.Sublist rem := by
  induction rem generalizing b with
  | nil => simp [subsets]
  | cons v vs ih =>
    simp only [subsets, List.mem_append, List.mem_map, ih, List.sublist_cons_iff]
    constructor
    · rintro (h | ⟨a, ha, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨a, rfl, ha⟩
    · rintro (h | ⟨a, rfl, ha⟩)
      · exact Or.inl h
      · exact Or.inr ⟨a, ha, rfl⟩

theorem cons_map_nodup (a : Nat) (bs : List (List Nat)) (h : bs.Nodup) :
    (bs.map (fun b => a::b)).Nodup := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map]
    refine ⟨?_, ih h.2⟩
    rintro ⟨c,hc,he⟩
    have he' : c = b := by injection he
    exact h.1 (he' ▸ hc)

theorem subsets_nodup (rem : List Nat) (h : rem.Nodup) : (subsets rem).Nodup := by
  induction rem with
  | nil => simp [subsets]
  | cons v vs ih =>
    simp only [List.nodup_cons] at h
    simp only [subsets,List.nodup_append,List.mem_map]
    refine ⟨ih h.2,cons_map_nodup v (subsets vs) (ih h.2),?_⟩
    intro b hb c hc he
    obtain ⟨a,ha,rfl⟩ := hc
    have hv : v ∈ b := by simp [he]
    exact h.1 ((mem_subsets_iff b vs).mp hb |>.subset hv)

def admissible (E : List (Nat × Nat)) (rem b : List Nat) : Bool :=
  E.all fun (u,v) => !b.contains v || !rem.contains u || (b.contains u && u < v)

def coeff (E : List (Nat × Nat)) (rem : List Nat) : List Nat → Nat
  | [] => if rem.isEmpty then 1 else 0
  | k::ks => ((subsets rem).filter fun b => b.length == k && admissible E rem b).foldl
      (fun z b => z + coeff E (rem.filter fun v => !b.contains v) ks) 0

def raiseFirst : List Nat → Option (List Nat)
  | [] => none
  | x::xs => some ((x+1)::xs)

def compositions : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (compositions n).map (fun a => 1::a) ++ (compositions n).filterMap raiseFirst

theorem comp_complete (a : List Nat) (n : Nat) (hs : a.sum = n)
    (hp : ∀ x ∈ a, 0 < x) : a ∈ compositions n := by
  induction n generalizing a with
  | zero =>
    cases a with
    | nil => simp [compositions]
    | cons x xs =>
      have hx := hp x (by simp)
      simp at hs
      omega
  | succ n ih =>
    cases a with
    | nil => simp at hs
    | cons x xs =>
      have hx := hp x (by simp)
      have hxs : ∀ t ∈ xs, 0 < t := by
        intro t ht
        exact hp t (by simp [ht])
      simp only [List.sum_cons] at hs
      by_cases h : x = 1
      · subst x
        have hs' : xs.sum = n := by omega
        have hm := ih xs hs' hxs
        simp [compositions, List.mem_map, hm]
      · have hx' : 0 < x-1 := by omega
        have hs' : ((x-1)::xs).sum = n := by simp; omega
        have hp' : ∀ t ∈ (x-1)::xs, 0 < t := by
          intro t ht
          simp only [List.mem_cons] at ht
          rcases ht with rfl | ht
          · exact hx'
          · exact hxs t ht
        have hm := ih ((x-1)::xs) hs' hp'
        apply List.mem_append.mpr
        right
        apply List.mem_filterMap.mpr
        refine ⟨(x-1)::xs, hm, ?_⟩
        simp [raiseFirst]
        omega

def agrees (a : List Nat) : Bool := coeff pEdges vertices a == coeff qEdges vertices a

theorem check_all : (compositions 6).all agrees = true := by decide

theorem monomial_agreement (a : List Nat) (hs : a.sum = 6)
    (hp : ∀ x ∈ a, 0 < x) : coeff pEdges vertices a = coeff qEdges vertices a := by
  have hm := comp_complete a 6 hs hp
  have hh := List.all_eq_true.mp check_all a hm
  exact beq_iff_eq.mp hh

theorem comp_count : (compositions 6).length = 32 := by decide

theorem p_no_two_step : pEdges.all (fun (_,v) => pEdges.all (fun (u,_) => u != v)) = true := by decide

theorem q_no_two_step : qEdges.all (fun (_,v) => qEdges.all (fun (u,_) => u != v)) = true := by decide

theorem q_induced_n : qEdges.filter (fun (u,v) => [1,3,4,5].contains u && [1,3,4,5].contains v) = [(3,1),(5,4),(3,4)] := by decide

#print axioms mem_subsets_iff
#print axioms subsets_nodup
#print axioms comp_complete
#print axioms check_all
#print axioms monomial_agreement
#print axioms comp_count
#print axioms p_no_two_step
#print axioms q_no_two_step
#print axioms q_induced_n
end SeriesParallel70

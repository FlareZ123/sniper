import Std

namespace Transversal29
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Pair := Nat × Nat

def ends : List Pair → List Nat
  | [] => []
  | (a,b)::ps => a::b::ends ps

def missing (S : List Nat) (ps : List Pair) : List Nat :=
  ps.map (fun p => if p.1 ∈ S then p.2 else p.1)

theorem missing_subset (S : List Nat) (ps : List Pair) : missing S ps ⊆ ends ps := by
  induction ps with
  | nil => simp [missing, ends]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    intro x h
    simp only [missing, List.map_cons, List.mem_cons] at h
    simp only [ends, List.mem_cons]
    rcases h with h | h
    · by_cases ha : a ∈ S <;> simp [ha] at h <;> simp [h]
    · exact Or.inr (Or.inr (ih h))

theorem missing_nodup (S : List Nat) (ps : List Pair) (h : (ends ps).Nodup) :
    (missing S ps).Nodup := by
  induction ps with
  | nil => simp [missing]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [ends, List.nodup_cons] at h
    simp only [missing, List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h.2.2⟩
    intro hm
    have he := missing_subset S ps hm
    by_cases ha : a ∈ S
    · simp [ha] at he
      exact h.2.1 he
    · simp [ha] at he
      exact h.1 (List.mem_cons.mpr (Or.inr he))

theorem missing_outside (S : List Nat) (ps : List Pair)
    (h : ∀ p ∈ ps, ¬ (p.1 ∈ S ∧ p.2 ∈ S)) :
    ∀ x ∈ missing S ps, x ∉ S := by
  intro x hx
  simp only [missing, List.mem_map] at hx
  obtain ⟨p,hp,rfl⟩ := hx
  by_cases ha : p.1 ∈ S
  · simp [ha]
    exact fun hb => h p hp ⟨ha,hb⟩
  · simp [ha]

theorem matching_bound (U S : List Nat) (ps : List Pair)
    (hs : S.Nodup) (hsub : S ⊆ U) (hp : (ends ps).Nodup)
    (he : ends ps ⊆ U) (havoid : ∀ p ∈ ps, ¬ (p.1 ∈ S ∧ p.2 ∈ S)) :
    S.length + ps.length ≤ U.length := by
  have hn : (S ++ missing S ps).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hs, missing_nodup S ps hp, ?_⟩
    intro a ha b hb hab
    exact missing_outside S ps havoid b hb (hab ▸ ha)
  have sub : S ++ missing S ps ⊆ U := by
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hsub hx
    · exact he (missing_subset S ps hx)
  have hl := hn.length_le_of_subset sub
  simpa [missing] using hl

-- All numbers are computed modulo 11. Projective time 11 denotes infinity.
abbrev Triple := Nat × Nat × Nat
abbrev Vec := Nat × Nat × Nat × Nat
abbrev Grid := Triple × Triple × Triple × Triple
abbrev Mat := Vec × Vec × Vec × Vec

def get3 (A : Triple) (i : Nat) : Nat := if i == 0 then A.1 else if i == 1 then A.2.1 else A.2.2

def coords (G : Grid) (i : Nat) : Vec :=
  (get3 G.1 (i/27%3), get3 G.2.1 (i/9%3), get3 G.2.2.1 (i/3%3), get3 G.2.2.2 (i%3))
def dot (a b : Vec) : Nat :=
  (a.1*b.1 + a.2.1*b.2.1 + a.2.2.1*b.2.2.1 + a.2.2.2*b.2.2.2) % 11
def X (I : Mat) (G : Grid) (i : Nat) : Vec :=
  let y := coords G i
  (dot I.1 y, dot I.2.1 y, dot I.2.2.1 y, dot I.2.2.2 y)
def ev (x : Vec) (t : Nat) : Nat × Nat :=
  if t == 11 then (x.2.1, x.2.2.2) else ((x.1+t*x.2.1)%11,(x.2.2.1+t*x.2.2.2)%11)
def idx (lo hi : Nat) : List Nat := (List.range 81).filter (fun i => (lo+hi*2^64).testBit i)
def G1 : Grid := ((0,1,2),(0,1,2),(0,3,7),(0,3,7))
def G2 : Grid := ((0,1,2),(0,2,4),(0,1,2),(0,2,4))
def I1 : Mat := ((0,5,9,9),(4,6,0,1),(4,6,1,0),(6,4,6,6))
def I2 : Mat := ((5,9,0,9),(0,7,10,5),(0,5,10,7),(2,6,8,6))
def U1 := idx 4925972308210075914 68210
def U2 := idx 4923935592573916244 21589
abbrev Edge := Nat × Nat × Nat
def E1 : List Edge := [(11,40,11),(14,18,3),(15,62,7),(16,58,4),(26,32,8),(34,36,10)]
def E2 : List Edge := [(2,22,8),(4,26,3),(10,44,4),(12,54,7),(14,18,3),(16,28,9),(30,52,3),(32,36,3),(48,58,6),(50,66,6)]
def pairs (E : List Edge) : List Pair := E.map (fun (i,j,_) => (i,j))
def times : List Nat := [3,4,6,7,8,9,10,11]
def checkEdges (I : Mat) (G : Grid) (E : List Edge) : Bool := E.all (fun (i,j,t) => times.contains t && ev (X I G i) t == ev (X I G j) t)

theorem data1 : U1.length = 33 ∧ (ends (pairs E1)).Nodup ∧
  (ends (pairs E1)).all (fun i => U1.contains i) = true ∧ checkEdges I1 G1 E1 = true := by decide

theorem data2 : U2.length = 33 ∧ (ends (pairs E2)).Nodup ∧
  (ends (pairs E2)).all (fun i => U2.contains i) = true ∧ checkEdges I2 G2 E2 = true := by decide

theorem leaf1_bound (S : List Nat) (hn : S.Nodup) (hs : S ⊆ U1)
    (h : ∀ p ∈ pairs E1, ¬(p.1 ∈ S ∧ p.2 ∈ S)) : S.length ≤ 27 := by
  have he : ends (pairs E1) ⊆ U1 := by
    intro x hx
    exact List.contains_iff_mem.mp ((List.all_eq_true.mp data1.2.2.1) x hx)
  have hb := matching_bound U1 S (pairs E1) hn hs data1.2.1 he h
  rw [data1.1] at hb
  have hp : (pairs E1).length = 6 := by decide
  omega

theorem leaf2_bound (S : List Nat) (hn : S.Nodup) (hs : S ⊆ U2)
    (h : ∀ p ∈ pairs E2, ¬(p.1 ∈ S ∧ p.2 ∈ S)) : S.length ≤ 23 := by
  have he : ends (pairs E2) ⊆ U2 := by
    intro x hx
    exact List.contains_iff_mem.mp ((List.all_eq_true.mp data2.2.2.1) x hx)
  have hb := matching_bound U2 S (pairs E2) hn hs data2.2.1 he h
  rw [data2.1] at hb
  have hp : (pairs E2).length = 10 := by decide
  omega

theorem fiveCycle_bound (a b c d e : Nat)
    (h1 : a+b ≤ 11) (h2 : b+c ≤ 11) (h3 : c+d ≤ 11)
    (h4 : d+e ≤ 11) (h5 : e+a ≤ 11) : a+b+c+d+e ≤ 27 := by omega

#print axioms missing_subset
#print axioms missing_nodup
#print axioms missing_outside
#print axioms matching_bound
#print axioms data1
#print axioms data2
#print axioms leaf1_bound
#print axioms leaf2_bound
#print axioms fiveCycle_bound
end Transversal29

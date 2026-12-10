import GridLower5

namespace EternalGrid56
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option maxSynthPendingDepth 100
set_option synthInstance.maxHeartbeats 0
abbrev V := Fin 30
open EternalGrid88 (Wins Indep independent_wins)
open EternalGridLower5 (acyclic_size_bound)

def adjacent (u v : V) : Bool :=
  (u.val / 6 == v.val / 6 && (u.val + 1 == v.val || v.val + 1 == u.val)) ||
  (u.val + 6 == v.val || v.val + 6 == u.val)

def Orientation (a : V → V → Bool) : Prop :=
  ∀ u v, (a u v || a v u) = adjacent u v ∧ (a u v && a v u) = false

theorem arc_adj {a : V → V → Bool} (ha : Orientation a) {u v : V} (h : a u v = true) : adjacent u v = true := by
  have hh := (ha u v).1
  simpa [h] using hh.symm

theorem arc_reverse {a : V → V → Bool} (ha : Orientation a) {u v : V} (h : a u v = true) : a v u = false := by
  have hh := (ha u v).2
  simpa [h] using hh

def SA : List V := [0,1,2,4,5,6,8,9,11,12,13,14,16,17,19,21,23,24,25,26,27,28,29]
def SB : List V := [0,1,2,3,4,5,7,9,11,12,13,14,16,17,18,21,23,24,25,26,27,28,29]
def pathA : V → List (V × V)
  | 0 => [(1,0)]
  | 1 => []
  | 2 => [(1,0),(0,6),(6,12),(12,13),(13,14),(14,8),(8,2)]
  | 4 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5),(5,4)]
  | 5 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5)]
  | 6 => [(1,0),(0,6)]
  | 8 => [(1,0),(0,6),(6,12),(12,13),(13,14),(14,8)]
  | 9 => [(1,0),(0,6),(6,12),(12,13),(13,14),(14,8),(8,9)]
  | 11 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11)]
  | 12 => [(1,0),(0,6),(6,12)]
  | 13 => [(1,0),(0,6),(6,12),(12,13)]
  | 14 => [(1,0),(0,6),(6,12),(12,13),(13,14)]
  | 16 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,16)]
  | 17 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17)]
  | 19 => [(1,0),(0,6),(6,12),(12,13),(13,19)]
  | 21 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,21)]
  | 23 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29),(29,23)]
  | 24 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,24)]
  | 25 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25)]
  | 26 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26)]
  | 27 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27)]
  | 28 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28)]
  | 29 => [(1,0),(0,6),(6,12),(12,13),(13,19),(19,25),(25,26),(26,27),(27,28),(28,29)]
  | _ => []
def pathB : V → List (V × V)
  | 0 => [(1,0)]
  | 1 => []
  | 2 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5),(5,4),(4,3),(3,2)]
  | 3 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5),(5,4),(4,3)]
  | 4 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5),(5,4)]
  | 5 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5)]
  | 7 => [(1,7)]
  | 9 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5),(5,4),(4,3),(3,9)]
  | 11 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11)]
  | 12 => [(1,7),(7,13),(13,12)]
  | 13 => [(1,7),(7,13)]
  | 14 => [(1,7),(7,13),(13,14)]
  | 16 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,16)]
  | 17 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17)]
  | 18 => [(1,7),(7,13),(13,12),(12,18)]
  | 21 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,21)]
  | 23 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23)]
  | 24 => [(1,7),(7,13),(13,12),(12,18),(18,24)]
  | 25 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25)]
  | 26 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26)]
  | 27 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27)]
  | 28 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28)]
  | 29 => [(1,7),(7,13),(13,12),(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29)]
  | _ => []

-- A rooted-tree path certificate, with only edge {1,2} excepted.
def ForestCert (S : List V) (path : V → List (V × V)) : Prop :=
  ∀ u v : V, u ∈ S → v ∈ S → adjacent u v = true →
    (u = 1 ∧ v = 2) ∨ (u = 2 ∧ v = 1) ∨
    path v = path u ++ [(u,v)] ∨ path u = path v ++ [(v,u)]

def forestCheck (S : List V) (path : V → List (V × V)) (u v : V) : Bool :=
  if S.contains u && S.contains v && adjacent u v then
    (u == 1 && v == 2) || (u == 2 && v == 1) ||
    (path v == path u ++ [(u,v)]) || (path u == path v ++ [(v,u)])
  else true

theorem forestCheckA : ∀ u v : V, forestCheck SA pathA u v = true := by decide
theorem forestCheckB : ∀ u v : V, forestCheck SB pathB u v = true := by decide

theorem forest_sound (S : List V) (path : V → List (V × V))
    (h : ∀ u v, forestCheck S path u v = true) : ForestCert S path := by
  intro u v hu hv hadj
  have hh := h u v
  have huc : S.contains u = true := List.contains_iff_mem.mpr hu
  have hvc : S.contains v = true := List.contains_iff_mem.mpr hv
  simp [forestCheck,hu,hv,hadj] at hh
  rcases hh with ((h|h)|h)|h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr h))

theorem forestA : ForestCert SA pathA := forest_sound SA pathA forestCheckA
theorem forestB : ForestCert SB pathB := forest_sound SB pathB forestCheckB

def special (e : V × V) : Bool := (e.1 == 12 && e.2 == 13) || (e.1 == 13 && e.2 == 12)
def cost (e : V × V) : Int := if special e then 100 else 1

theorem cost_pos (e : V × V) : 0 < cost e := by unfold cost; split <;> omega

def delta (a : V → V → Bool) (e : V × V) : Int := if a e.1 e.2 then cost e else -cost e

def score (a : V → V → Bool) : List (V × V) → Int
  | [] => 0
  | e::es => delta a e + score a es

theorem score_append (a : V → V → Bool) (xs ys : List (V × V)) :
    score a (xs ++ ys) = score a xs + score a ys := by
  induction xs with
  | nil => simp [score]
  | cons e es ih => simp [score,ih]; omega

theorem delta_bound (a : V → V → Bool) (e : V × V) : -100 ≤ delta a e ∧ delta a e ≤ 100 := by
  unfold delta cost; split <;> split <;> omega

theorem score_bound (a : V → V → Bool) (p : List (V × V)) :
    -(100 * (p.length : Int)) ≤ score a p ∧ score a p ≤ 100 * (p.length : Int) := by
  induction p with
  | nil => simp [score]
  | cons e es ih => have h := delta_bound a e; simp only [score,List.length_cons,Int.natCast_succ]; omega

theorem score_unit_bound (a : V → V → Bool) (p : List (V × V))
    (h : ∀ e ∈ p, special e = false) :
    -(p.length : Int) ≤ score a p ∧ score a p ≤ p.length := by
  induction p with
  | nil => simp [score]
  | cons e es ih =>
    have he := h e (by simp)
    have hr := ih (fun d hd => h d (by simp [hd]))
    have hd : -1 ≤ delta a e ∧ delta a e ≤ 1 := by
      simp only [delta,cost,he, Bool.false_eq_true, ite_false]; split <;> omega
    simp only [score,List.length_cons,Int.natCast_succ]; omega

def preA : List (V × V) := [(1,0),(0,6),(6,12)]
def postA : List (V × V) := [(13,14),(14,8),(8,2)]
def preB : List (V × V) := [(1,7),(7,13)]
def postB : List (V × V) := [(12,18),(18,24),(24,25),(25,26),(26,27),(27,28),(28,29),(29,23),(23,17),(17,11),(11,5),(5,4),(4,3),(3,2)]

theorem omittedA (a : V → V → Bool) (hh : a 1 2 = a 12 13) :
    (a 1 2 = true → score a (pathA 1) < score a (pathA 2)) ∧
    (a 1 2 = false → score a (pathA 2) < score a (pathA 1)) := by
  have hp := score_unit_bound a preA (by decide)
  have hq := score_unit_bound a postA (by decide)
  have hpath : pathA 2 = preA ++ [(12,13)] ++ postA := by decide
  have he : score a (pathA 2) = score a preA + delta a (12,13) + score a postA := by
    rw [hpath,score_append,score_append]; simp [score]
  have hz : score a (pathA 1) = 0 := rfl
  have hpl : preA.length = 3 := rfl
  have hql : postA.length = 3 := rfl
  rw [hpl] at hp; rw [hql] at hq
  rw [hz,he]
  constructor <;> intro h <;> have h' := hh.symm.trans h
  · have hd : delta a (12,13) = 100 := by simp [delta,h',cost,special]
    omega
  · have hd : delta a (12,13) = -100 := by simp [delta,h',cost,special]
    omega

theorem omittedB (a : V → V → Bool) (ha : Orientation a) (hh : a 1 2 ≠ a 12 13) :
    (a 1 2 = true → score a (pathB 1) < score a (pathB 2)) ∧
    (a 1 2 = false → score a (pathB 2) < score a (pathB 1)) := by
  have hp := score_unit_bound a preB (by decide)
  have hq := score_unit_bound a postB (by decide)
  have hpath : pathB 2 = preB ++ [(13,12)] ++ postB := by decide
  have he : score a (pathB 2) = score a preB + delta a (13,12) + score a postB := by
    rw [hpath,score_append,score_append]; simp [score]
  have hz : score a (pathB 1) = 0 := rfl
  have hpl : preB.length = 2 := rfl
  have hql : postB.length = 14 := rfl
  rw [hpl] at hp; rw [hql] at hq
  have hAdj : adjacent (12 : V) 13 = true := by decide
  have hr := ha 12 13
  have hb : a 13 12 = a 1 2 := by
    cases h1 : a 1 2 <;> cases h2 : a 12 13 <;> cases h3 : a 13 12 <;> simp_all
  rw [hz,he]
  constructor <;> intro h <;> have h' := hb.trans h
  · have hd : delta a (13,12) = 100 := by simp [delta,h',cost,special]
    omega
  · have hd : delta a (13,12) = -100 := by simp [delta,h',cost,special]
    omega

def weight (a : V → V → Bool) (S : List V) (path : V → List (V × V)) (v : V) : Nat :=
  if v ∈ S then (10000 + score a (path v)).toNat else 0

theorem weight_pos (a : V → V → Bool) (S : List V) (path : V → List (V × V))
    (hlen : ∀ v : V, (path v).length ≤ 30) {v : V} (hv : v ∈ S) :
    0 < weight a S path v := by
  have hb := score_bound a (path v)
  have hl := hlen v
  simp [weight,hv]; omega

theorem weight_mono (a : V → V → Bool) (ha : Orientation a) (S : List V)
    (path : V → List (V × V)) (fc : ForestCert S path) (hlen : ∀ v : V, (path v).length ≤ 30)
    (ho : (a 1 2 = true → score a (path 1) < score a (path 2)) ∧
      (a 1 2 = false → score a (path 2) < score a (path 1))) :
    ∀ u v : V, a u v = true → 0 < weight a S path v → weight a S path u < weight a S path v := by
  intro u v hv huv
  have hvs : v ∈ S := by
    by_cases h : v ∈ S
    · exact h
    · simp [weight,h] at huv
  by_cases hus : u ∈ S
  · have hscore : score a (path u) < score a (path v) := by
      rcases fc u v hus hvs (arc_adj ha hv) with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|h|h
      · exact ho.1 hv
      · exact ho.2 (arc_reverse ha hv)
      · rw [h,score_append]; simp [score,delta,hv]; have hp := cost_pos (u,v); omega
      · have hr := arc_reverse ha hv
        rw [h,score_append]; simp [score,delta,hr]; have hp := cost_pos (v,u); omega
    have hb := score_bound a (path u)
    have hc := score_bound a (path v)
    have hl := hlen u
    have hm := hlen v
    simp [weight,hus,hvs]; omega
  · simpa [weight,hus] using huv

theorem lengthA : ∀ v : V, (pathA v).length ≤ 30 := by decide
theorem lengthB : ∀ v : V, (pathB v).length ≤ 30 := by decide

theorem grid_at_most_seven_holes (a : V → V → Bool) (ha : Orientation a) (k : Nat) (hw : Wins a k) : k ≤ 7 := by
  by_cases h : a 1 2 = a 12 13
  · have hh := acyclic_size_bound a SA (by decide) (weight a SA pathA)
      (fun e he => weight_pos a SA pathA lengthA he) (weight_mono a ha SA pathA forestA lengthA (omittedA a h)) k hw
    have hl : SA.length = 23 := rfl; omega
  · have hh := acyclic_size_bound a SB (by decide) (weight a SB pathB)
      (fun e he => weight_pos a SB pathB lengthB he) (weight_mono a ha SB pathB forestB lengthB (omittedB a ha h)) k hw
    have hl : SB.length = 23 := rfl; omega

-- Binary nullspace certificate for seven holes. Every listed vector is the
-- XOR of its chosen incoming-neighbour vectors. The seven free labels
-- are unit vectors, so they give an initial independent hole set.
abbrev Cut := BitVec 7
def arcs : List (V × V) := [(0,1),(6,0),(1,7),(2,3),(8,2),(4,3),(3,9),(4,5),(10,4),(5,11),(7,6),(9,8),(10,9),(11,10),(10,16),(11,17),(12,13),(18,12),(13,14),(13,19),(14,20),(15,16),(21,15),(16,17),(22,16),(17,23),(19,18),(24,18),(19,20),(25,19),(21,20),(20,26),(21,22),(27,21),(23,22),(22,28),(23,29),(25,24),(26,25),(27,26),(28,27),(29,28),(1,2),(6,12),(7,8),(7,13),(8,14),(9,15),(14,15)]
def arc (u v : V) : Bool := arcs.contains (u,v)
theorem grid_orientation : Orientation arc := by unfold Orientation; decide
def label : V → Cut
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | 3 => 70
  | 4 => 68
  | 5 => 68
  | 6 => 1
  | 7 => 1
  | 8 => 2
  | 9 => 2
  | 10 => 68
  | 11 => 68
  | 12 => 24
  | 13 => 24
  | 14 => 24
  | 15 => 32
  | 16 => 4
  | 17 => 64
  | 18 => 24
  | 19 => 8
  | 20 => 48
  | 21 => 32
  | 22 => 96
  | 23 => 64
  | 24 => 16
  | 25 => 16
  | 26 => 16
  | 27 => 32
  | 28 => 32
  | 29 => 64
  | _ => 0
def initial : List V := [7,9,16,19,26,28,29]
def initialCut : V → Cut
  | 7 => 1
  | 9 => 2
  | 16 => 4
  | 19 => 8
  | 26 => 16
  | 28 => 32
  | 29 => 64
  | _ => 0

def dot (c l : Cut) : List Nat → Bool
  | [] => false
  | i::is => (c.getLsbD i && l.getLsbD i) ^^ dot c l is

def cross (c : Cut) (v : V) : Bool := dot c (label v) [0,1,2,3,4,5,6]

theorem and_xor (b c e : Bool) : ((b ^^ c) && e) = ((b && e) ^^ (c && e)) := by
  cases b <;> cases c <;> cases e <;> decide

theorem xor_shuffle (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem dot_add (c d l : Cut) (is : List Nat) :
    dot (c ^^^ d) l is = (dot c l is ^^ dot d l is) := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [dot,BitVec.getLsbD_xor,and_xor,ih]; apply xor_shuffle

theorem cross_add (c d : Cut) (v : V) : cross (c ^^^ d) v = (cross c v ^^ cross d v) := dot_add c d (label v) _

def predCheck (e : V) (c : Cut) : Bool :=
  (List.finRange 30).any (fun f => f != e && arc f e && cross c f)

theorem pred_checks : ∀ e : V, ∀ c : Cut, cross c e = true → predCheck e c = true := by decide

theorem predecessors (e : V) (c : Cut) (he : cross c e = true) :
    ∃ f, f ≠ e ∧ arc f e = true ∧ cross c f = true := by
  obtain ⟨f,_,hf⟩ := List.any_eq_true.mp (pred_checks e c he)
  simp only [Bool.and_eq_true, bne_iff_ne] at hf
  exact ⟨f,hf.1.1,hf.1.2,hf.2⟩

theorem initial_nodup : initial.Nodup := by decide
theorem initial_length : initial.length = 7 := by decide

theorem initial_checks : ∀ e : V, e ∈ initial →
    cross (initialCut e) e = true ∧
    ∀ g : V, g ∈ initial → g ≠ e → cross (initialCut e) g = false := by decide

theorem initial_indep : Indep cross initial := by
  intro e he
  exact ⟨initialCut e,initial_checks e he⟩

theorem grid_seven_holes : Wins arc 7 := by
  have h := independent_wins arc cross (fun c d => c ^^^ d) cross_add predecessors
    initial initial_nodup initial_indep
  simpa [initial_length] using h

theorem grid_exact_twenty_three :
    (∃ a : V → V → Bool, Orientation a ∧ Wins a (30 - 23)) ∧
    (∀ a : V → V → Bool, Orientation a → ∀ k : Nat, Wins a k → k ≤ 30 - 23) := by
  exact ⟨⟨arc,grid_orientation,grid_seven_holes⟩,grid_at_most_seven_holes⟩

#print axioms forestCheckA
#print axioms forestCheckB
#print axioms omittedA
#print axioms omittedB
#print axioms weight_mono
#print axioms grid_at_most_seven_holes
#print axioms grid_orientation
#print axioms cross_add
#print axioms pred_checks
#print axioms initial_checks
#print axioms grid_seven_holes
#print axioms grid_exact_twenty_three
end EternalGrid56

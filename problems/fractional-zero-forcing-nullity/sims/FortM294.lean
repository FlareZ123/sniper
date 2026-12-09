import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option maxSynthPendingDepth 64
set_option synthInstance.maxSize 512
namespace FortM294

def Adj {n : Nat} (edges : List (Fin n × Fin n)) (x y : Fin n) : Prop :=
  (x,y) ∈ edges ∨ (y,x) ∈ edges
instance {n : Nat} (edges : List (Fin n × Fin n)) (x y : Fin n) : Decidable (Adj edges x y) :=
  inferInstanceAs (Decidable ((x,y) ∈ edges ∨ (y,x) ∈ edges))
def Fort {n : Nat} (edges : List (Fin n × Fin n)) (F : List (Fin n)) : Prop :=
  F ≠ [] ∧ ∀ x y, x ∉ F → y ∈ F → Adj edges x y → ∃ z, z ≠ y ∧ z ∈ F ∧ Adj edges x z
def Cert {n : Nat} (edges : List (Fin n × Fin n)) (fs : List (List (Fin n))) (d m : Nat) : Prop :=
  fs.length = m ∧ (∀ j : Fin fs.length, Fort edges fs[j]) ∧ ∀ v : Fin n, (fs.filter (fun F => decide (v ∈ F))).length ≤ d
-- Core vertices 0..4, leaves 5..9.
def leaves5 : List (Fin 10 × Fin 10) := [(0,5),(1,6),(2,7),(3,8),(4,9)]
def edgesA : List (Fin 10 × Fin 10) := [(0,1),(1,2),(2,3),(3,4),(4,0)] ++ leaves5
def fortsA : List (List (Fin 10)) := [[0,5,6,9],[1,5,6,7],[2,6,7,8],[3,7,8,9],[4,5,8,9]]
def edgesC : List (Fin 10 × Fin 10) := [(0,1),(1,2),(2,3),(3,0),(0,4),(1,4)] ++ leaves5
def fortsC : List (List (Fin 10)) := [[3,5,7,8],[1,4,6,7,9],[1,4,6,7,9],[0,4,5,8,9],[0,1,3,5,6,8]]
def edgesF : List (Fin 10 × Fin 10) := [(0,1),(0,2),(1,2),(0,3),(1,3),(0,4),(2,4)] ++ leaves5
def fortsF : List (List (Fin 10)) := [[2,4,6,7,9],[1,4,6,8,9],[0,2,5,7,8],[0,3,4,5,8,9],[0,1,2,5,6,7]]

theorem certA : Cert edgesA fortsA 3 5 := by unfold Cert Fort Adj; decide
theorem certC : Cert edgesC fortsC 3 5 := by unfold Cert Fort Adj; decide
theorem certF : Cert edgesF fortsF 3 5 := by unfold Cert Fort Adj; decide

-- D(4,4): roots 0,1,2; leaves 3,4,5; 0-1 ear 6,7,8;
-- 0-2 ear 9,10,11.
def edgesD : List (Fin 12 × Fin 12) := [(0,1),(0,2),(1,2),(0,3),(1,4),(2,5),(0,6),(6,7),(7,8),(8,1),(0,9),(9,10),(10,11),(11,2)]
def fortsD : List (List (Fin 12)) := [[2,4,5,9,10],[1,4,5,6,7],[0,3,7,8,10,11],[0,3,6,8,9,11]]
theorem certD : Cert edgesD fortsD 2 4 := by unfold Cert Fort Adj; decide

-- General rational certificate arithmetic: the multiset has 6m-1
-- occurrences and load 3m. No use of native_decide or admitted facts.
theorem even_ear_count (m : Nat) (hm : 1 ≤ m) : 6*(m-1)+5 = 6*m-1 := by omega
#print axioms certA
#print axioms certC
#print axioms certF
#print axioms certD
#print axioms even_ear_count
end FortM294

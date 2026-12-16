import Std

/-! Independent finite lobe certificates for *every* order-22 5-regular graph
without a perfect matching, after the graph-theoretic canonical-form reduction. -/
namespace WangExtremal58
set_option synthInstance.maxSize 512
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000
abbrev Edge := Nat × Nat

def deg (E : List Edge) (v : Nat) : Nat := E.countP (fun e => e.1 == v || e.2 == v)
def pairs (n : Nat) : List Edge := (List.range n).flatMap (fun i => (List.range n).filterMap (fun j => if i<j then some (i,j) else none))
def M : Fin 4 → List Edge
  | 0 => [(0,1),(1,2),(3,4),(5,6)]
  | 1 => [(0,1),(1,2),(0,2),(3,4),(5,6)]
  | 2 => [(0,1),(1,2),(2,3),(3,4),(5,6)]
  | 3 => [(0,1),(1,2),(3,4),(4,5),(5,6)]
def H : Fin 4 → List Edge
  | 0 => [(0,2),(0,4),(0,6),(1,3),(1,5),(2,3),(2,5),(3,6),(4,5),(4,6)]
  | 1 => [(0,3),(0,6),(1,3),(1,4),(1,5),(2,3),(2,5),(2,6),(4,5),(4,6)]
  | 2 => [(0,2),(0,3),(0,6),(1,4),(1,5),(2,4),(2,5),(3,5),(3,6),(4,6)]
  | 3 => [(0,2),(0,4),(0,6),(1,4),(1,5),(2,3),(2,5),(3,5),(3,6),(4,6)]
def N : Fin 4 → List Edge
  | 0 => [(0,2),(0,4),(0,5),(0,6),(1,3)]
  | 1 => [(0,3),(0,4),(0,6),(1,3),(2,3),(3,5)]
  | 2 => [(0,6),(2,4),(3,5)]
  | 3 => [(0,3),(1,3),(1,4),(1,6),(2,3),(3,5)]
def hp (i : Fin 4) : Nat := if i=1 then 0 else 1
def np (i : Fin 4) : List Nat := if i=0 then [] else [hp i]
def ports (i : Fin 4) : List Nat := (List.range 7).filter (fun v => deg (M i) v == 2)
def E (i : Fin 4) : List Edge := (pairs 7).filter (fun e => !(M i).contains e)

def localOK (i : Fin 4) : Prop :=
  (M i).Nodup ∧ (H i).Nodup ∧ (N i).Nodup ∧
  (∀ e ∈ M i, e ∈ pairs 7) ∧ (∀ e ∈ H i, e ∈ E i) ∧ (∀ e ∈ N i, e ∈ E i) ∧
  hp i ∈ ports i ∧ (∀ v ∈ np i, v ∈ ports i) ∧
  (∀ v : Fin 7, (deg (M i) v.val = 1 ∨ deg (M i) v.val = 2)) ∧
  (∀ v : Fin 7, deg (E i) v.val + (if v.val ∈ ports i then 1 else 0) = 5) ∧
  (∀ v : Fin 7, deg (H i) v.val + (if v.val = hp i then 1 else 0) = 3) ∧
  (∀ v : Fin 7, deg (N i) v.val + (if v.val ∈ np i then 1 else 0)=1 ∨ deg (N i) v.val + (if v.val ∈ np i then 1 else 0)=4)

instance (i : Fin 4) : Decidable (localOK i) := by
  unfold localOK
  infer_instance

theorem local_certificates : ∀ i : Fin 4, localOK i := by
  decide

def shift (a : Nat) (E : List Edge) : List Edge := E.map (fun e => (a+e.1,a+e.2))
def hubEdges (a : Nat) (P : List Nat) : List Edge := P.map (fun v => (0,a+v))
def lobes (i : Fin 3) : List (Nat × Fin 4) := [(1,⟨i.val+1,by omega⟩),(8,0),(15,0)]
def graph (i : Fin 3) : List Edge := (lobes i).flatMap (fun (a,j) => shift a (E j) ++ hubEdges a (ports j))
def cubic (i : Fin 3) : List Edge := (lobes i).flatMap (fun (a,j) => shift a (H j) ++ hubEdges a [hp j])
def negative (i : Fin 3) : List Edge := (lobes i).flatMap (fun (a,j) => shift a (N j) ++ hubEdges a (np j))
def lobeIndex (v : Nat) : Nat := (v-1)/7

def wholeOK (i : Fin 3) : Prop :=
  (graph i).Nodup ∧ (cubic i).Nodup ∧ (negative i).Nodup ∧
  (∀ e ∈ graph i, e ∈ pairs 22) ∧
  (∀ e ∈ cubic i, e ∈ graph i) ∧ (∀ e ∈ negative i, e ∈ graph i) ∧
  (∀ v : Fin 22, deg (graph i) v.val=5) ∧
  (∀ v : Fin 22, deg (cubic i) v.val=3) ∧
  (∀ v : Fin 22, deg (negative i) v.val=1 ∨ deg (negative i) v.val=4) ∧
  (∀ e ∈ graph i, e.1=0 ∨ lobeIndex e.1=lobeIndex e.2)

instance (i : Fin 3) : Decidable (wholeOK i) := by
  unfold wholeOK
  infer_instance

theorem all_three_canonical_graphs : ∀ i : Fin 3, wholeOK i := by
  decide

-- Cut-budget arithmetic for the general equality case.
theorem equality_tutte (r n s t b : Nat) (hr : 3≤r) (hs : 1≤s)
    (hcut : r*t+b≤r*s) (hodd : s+2≤t+b)
    (hn : s+t+(r+2)*b≤n) (hmin : n=3*r+7) :
    s=1 ∧ t=0 ∧ b=3 := by
  have ht : t<s := by
    by_cases h : t<s
    · exact h
    exfalso
    have hts : s≤t := by omega
    have hmul := Nat.mul_le_mul_left r hts
    have hb : b=0 := by omega
    have hts' : s+2≤t := by omega
    have hmul' := Nat.mul_le_mul_left r hts'
    have he : r*(s+2)=r*s+2*r := by grind
    rw [he] at hmul'
    omega
  have hb : 3≤b := by omega
  have hmul := Nat.mul_le_mul_left (r+2) hb
  have h3 : (r+2)*3=3*r+6 := by omega
  rw [h3] at hmul
  have hs' : s=1 ∧ t=0 := by omega
  have hb' : b=3 := by
    by_cases h : b=3
    · exact h
    exfalso
    have hb4 : 4≤b := by omega
    have hmul' := Nat.mul_le_mul_left (r+2) hb4
    have h4 : (r+2)*4=4*r+8 := by omega
    rw [h4] at hmul'
    omega
  omega

-- Matching obstruction on an eight-vertex residual graph of minimum degree 3:
-- Tutte's witness forces exactly five isolated odd components after removing S.
theorem eight_vertex_tutte (s b : Nat) (orders : List Nat)
    (hnum : orders.length=b) (hodd : s+2≤b)
    (hsize : orders.sum+s≤8) (hmin : ∀ c ∈ orders, c%2=1 ∧ 4≤c+s) :
    s=3 ∧ b=5 ∧ ∀ c ∈ orders, c=1 := by
  have sum_lower (L : List Nat) (a : Nat) (h : ∀ c ∈ L, a≤c) : a*L.length≤L.sum := by
    induction L with
    | nil => simp
    | cons x L ih =>
      have hx := h x (by simp)
      have hL : ∀ c ∈ L, a≤c := fun c hc => h c (by simp [hc])
      have h' := ih hL
      simp only [List.length_cons,List.sum_cons]
      rw [Nat.mul_add]
      omega
  have h1 : ∀ c ∈ orders, 1≤c := by
    intro c hc; have := hmin c hc; omega
  have hsum := sum_lower orders 1 h1
  rw [hnum,Nat.one_mul] at hsum
  have hs : s≤3 := by omega
  have hs3 : s=3 := by
    by_cases hh : s=3
    · exact hh
    exfalso
    have hs2 : s≤2 := by omega
    have h3 : ∀ c ∈ orders, 3≤c := by
      intro c hc; have := hmin c hc; omega
    have hsum3 := sum_lower orders 3 h3
    rw [hnum] at hsum3
    have hs0 : s=0 := by omega
    have h5 : ∀ c ∈ orders, 5≤c := by
      intro c hc; have := hmin c hc; omega
    have hsum5 := sum_lower orders 5 h5
    rw [hnum] at hsum5
    omega
  have hb : b=5 := by omega
  refine ⟨hs3,hb,?_⟩
  intro c hc
  have hsum_eq : orders.sum=orders.length := by omega
  have one_of_sum (L : List Nat) (h : ∀ z ∈ L, 1≤z) (he : L.sum=L.length) : ∀ z ∈ L, z=1 := by
    induction L with
    | nil => simp
    | cons a L ih =>
      have ha := h a (by simp)
      have ht : ∀ z ∈ L, 1≤z := fun z hz => h z (by simp [hz])
      have hsum := sum_lower L 1 ht
      rw [Nat.one_mul] at hsum
      simp only [List.sum_cons,List.length_cons] at he
      have ha1 : a=1 := by omega
      have he' : L.sum=L.length := by omega
      intro z hz
      simp only [List.mem_cons] at hz
      rcases hz with h|h
      · omega
      · exact ih ht he' z h
  exact one_of_sum orders h1 hsum_eq c hc

#print axioms local_certificates
#print axioms all_three_canonical_graphs
#print axioms equality_tutte
#print axioms eight_vertex_tutte
end WangExtremal58

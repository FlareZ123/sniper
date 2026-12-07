import Std

/-! Finite weighted-count cores for binary strong reconstruction from disjoint pairs.
The manuscript proves that every adjacent mismatch at n>=3t+1 is an extension
of one of these cores, except the two explicit t=2,n=7 boundary types.
The checks use Lean's kernel evaluator, not native_decide. -/
namespace PairBinary8

/-- All two weighted counts obtained by assigning a binary label to every class. -/
def sums : List (Nat × Nat) → List (Nat × Nat)
  | [] => [(0,0)]
  | p::ps => sums ps ++ (sums ps).map (fun q => (p.1+q.1,p.2+q.2))

def advance (edges : List (Nat × Nat)) (seen : List Nat) : List Nat :=
  (seen ++ edges.filterMap (fun (u,v) => if seen.contains u then some v else none) ++
    edges.filterMap (fun (u,v) => if seen.contains v then some u else none)).eraseDups

def reach (edges : List (Nat × Nat)) : Nat → List Nat
  | 0 => [1]
  | i+1 => advance edges (reach edges i)

def check (edges : List (Nat × Nat)) (n : Nat) : Bool :=
  (List.range (n-1)).all (fun i => (reach edges n).contains (i+1))

private theorem advance_sound {α : Type} (f : Nat → α) (edges : List (Nat × Nat))
    (he : ∀ p ∈ edges, f p.1 = f p.2) (seen : List Nat)
    (hs : ∀ i ∈ seen, f i = f 1) : ∀ i ∈ advance edges seen, f i = f 1 := by
  intro i hi
  simp only [advance, List.mem_eraseDups, List.mem_append, List.mem_filterMap] at hi
  rcases hi with (h | ⟨p,hp,h⟩) | ⟨p,hp,h⟩
  · exact hs i h
  · rcases p with ⟨u,v⟩
    simp at h
    rcases h with ⟨hu,rfl⟩
    exact (he (u,v) hp).symm.trans (hs u hu)
  · rcases p with ⟨u,v⟩
    simp at h
    rcases h with ⟨hv,rfl⟩
    exact (he (u,v) hp).trans (hs v hv)

theorem reach_sound {α : Type} (f : Nat → α) (edges : List (Nat × Nat))
    (he : ∀ p ∈ edges, f p.1 = f p.2) (n : Nat) : ∀ i ∈ reach edges n, f i = f 1 := by
  induction n with
  | zero => intro i hi; simp [reach] at hi; subst i; rfl
  | succ n ih => exact advance_sound f edges he _ ih

/-- A computed connected component is an exact equality-path certificate for ANY codomain. -/
theorem check_sound {α : Type} (f : Nat → α) (edges : List (Nat × Nat)) (n : Nat)
    (he : ∀ p ∈ edges, f p.1 = f p.2) (hc : check edges n = true) :
    ∀ i, 1 ≤ i → i < n → f i = f 1 := by
  intro i hlo hhi
  simp only [check, List.all_eq_true] at hc
  have hm : i-1 ∈ List.range (n-1) := List.mem_range.mpr (by omega)
  have hr := hc (i-1) hm
  have hi : i-1+1 = i := by omega
  rw [hi] at hr
  exact reach_sound f edges he n i (List.contains_iff_mem.mp hr)

def core (a b q e s : Nat) : List (Nat × Nat) :=
  (a,b) :: List.replicate s (1,1) ++ List.replicate (q+a-b) (1,2) ++
    List.replicate q (2,1) ++ List.replicate e (2,2)

def coreN (a b q e s : Nat) : Nat := a+(q+a-b)+2*q+2*e+s

/-- All minimal t=3 cores (n>=10) and t=2 cores (n>=8) are connected. -/
theorem finite_cores : ∀ a b q e : Fin 5, ∀ t : Fin 4,
    (t.val=2 ∨ t.val=3) → 2 ≤ b.val → b.val ≤ a.val → a.val ≤ 4 →
    q.val+e.val+a.val=t.val+2 → (a.val≠b.val ∨ q.val>0) →
    let s := a.val+b.val+e.val+(if t.val=2 then 2 else 1)-6
    check (sums (core a.val b.val q.val e.val s)) (coreN a.val b.val q.val e.val s) = true := by
  decide

/-- Increasing an equal-weight block extends interior constancy, since the two
translated connected intervals overlap. The proof uses the actual binary choices
not a claim that the full weight list is a complete sequence. -/
theorem shift_extension {α : Type} (f : Nat → α) (edges : List (Nat × Nat))
    (n w : Nat) (hw : w+2 ≤ n)
    (force : ∀ h : Nat → α, (∀ p ∈ edges, h p.1 = h p.2) →
      ∀ i, 1 ≤ i → i < n → h i = h 1)
    (h0 : ∀ p ∈ edges, f p.1 = f p.2)
    (h1 : ∀ p ∈ edges, f (p.1+w) = f (p.2+w)) :
    ∀ i, 1 ≤ i → i < n+w → f i = f 1 := by
  intro i hlo hhi
  by_cases hn : i < n
  · exact force f h0 i hlo hn
  · have hs : f (1+w) = f 1 := force f h0 (1+w) (by omega) (by omega)
    have he := force (fun j => f (j+w)) h1 (i-w) (by omega) (by omega)
    have hsum : i-w+w=i := by omega
    simp only [hsum] at he
    exact he.trans hs

/-- The two exceptional t=2,n=7 adjacency types imply the specified block equalities.
All other types already force interior constancy. -/
def eqBlockA : List (Nat × Nat) := [(1,2),(3,4),(5,6)]
def eqBlockB : List (Nat × Nat) := [(1,2),(2,3),(4,5),(5,6)]

/-- At the binary boundary the possible exception classes are obtained directly
from the two actual exceptional lists. A table below supplies literal paths by
checking each needed equality separately. -/
theorem boundary_types : ∀ a b q e : Fin 5,
    2 ≤ b.val → b.val ≤ a.val → a.val ≤ 4 →
    q.val+e.val+a.val=4 → (a.val≠b.val ∨ q.val>0) → 5 ≤ a.val+b.val+e.val →
    let s := a.val+b.val+e.val-5
    check (sums (core a.val b.val q.val e.val s)) 7 = true ∨
    (a.val=2 ∧ b.val=2 ∧ q.val=1 ∧ e.val=1) ∨
    (a.val=3 ∧ b.val=3 ∧ q.val=1 ∧ e.val=0) := by decide

/-- Every needed boundary block equality is a literal weighted-count edge. -/
theorem boundary_A_edges : ∀ p ∈ eqBlockA, p ∈ sums (core 2 2 1 1 0) ∨
    (p.2,p.1) ∈ sums (core 2 2 1 1 0) := by decide

theorem boundary_B_edges : ∀ p ∈ eqBlockB, p ∈ sums (core 3 3 1 0 1) ∨
    (p.2,p.1) ∈ sums (core 3 3 1 0 1) := by decide

/-- Literal weighted overlap of P=(01)(23), Q=(01)(45), with common pair,
old pair, new pair and free vertex 6 as the four independent variables.
Q's five classes are (01),(45),2,3,6; choose any two doubled classes. -/
def overlap (w : List Nat) (i j : Nat) : List (Nat × Nat) :=
  let mark := fun p : Nat => if p=i ∨ p=j then 1 else 0
  w.zip [1+mark 0,2+mark 2+mark 3,1+mark 1,1+mark 4]

/-- The two bad-mark orbits on P have weights (2,1,3,1) or (1,1,4,1).
Either exception block relation plus any representation on Q forces constancy. -/
theorem boundary_repair : ∀ i j : Fin 5, i.val < j.val →
    (check (eqBlockA ++ sums (overlap [2,1,3,1] i.val j.val)) 7 = true ∧
     check (eqBlockB ++ sums (overlap [2,1,3,1] i.val j.val)) 7 = true ∧
     check (eqBlockA ++ sums (overlap [1,1,4,1] i.val j.val)) 7 = true ∧
     check (eqBlockB ++ sums (overlap [1,1,4,1] i.val j.val)) 7 = true) := by decide

end PairBinary8
#print axioms PairBinary8.check_sound
#print axioms PairBinary8.finite_cores
#print axioms PairBinary8.shift_extension
#print axioms PairBinary8.boundary_types
#print axioms PairBinary8.boundary_A_edges
#print axioms PairBinary8.boundary_B_edges
#print axioms PairBinary8.boundary_repair

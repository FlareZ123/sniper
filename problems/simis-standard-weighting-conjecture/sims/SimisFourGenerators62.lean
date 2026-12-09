import Std

namespace SimisFourGenerators62
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

-- Names correspond to the four cross signatures: A=23, B=24,
-- D=13, E=14; the four counts are p=4, q=3, u=1, v=2.
def Table (A B D E k p q u v : Nat) : Prop :=
  p+q+u+v=k ∧ q+v≤A ∧ p+v≤B ∧ q+u≤D ∧ p+u≤E

-- This independent elementary table allocation is also proved via marginals
-- in SimisTransport62.lean; here a short three-case proof keeps the file standalone.
theorem table_exact (A B D E k : Nat) (hAE : k≤A+E) (hBD : k≤B+D) :
    ∃ p q u v, Table A B D E k p q u v ∧
      u=k-(A+B) ∧ v=k-(D+E) ∧ (u=0 ∨ v=0) := by
  by_cases hu : A+B<k
  · refine ⟨B,A,k-(A+B),0,?_,rfl,?_,Or.inr rfl⟩
    · unfold Table; omega
    · omega
  · by_cases hv : D+E<k
    · refine ⟨E,D,0,k-(D+E),?_,?_,rfl,Or.inl rfl⟩
      · unfold Table; omega
      · omega
    · let p := min k (min B E)
      refine ⟨p,k-p,0,0,?_,?_,?_,Or.inl rfl⟩
      · unfold Table; dsimp [p]; omega
      · omega
      · omega

-- U and V are the capacities on the respective decorated diagonal, taking
-- the minimum of singleton and all common-variable floor capacities.
-- T3 and T4 are the triple-signature capacities; W is the universal one.
def Cuts (A B D E U V T3 T4 W k : Nat) : Prop :=
  k≤A+E ∧ k≤B+D ∧ k≤A+B+U ∧ k≤D+E+V ∧
  k≤A+T4 ∧ k≤D+T4 ∧ k≤B+T3 ∧ k≤E+T3 ∧ k≤T3+T4 ∧ k≤W

def Fit (A B D E U V T3 T4 W k : Nat) : Prop :=
  ∃ p q u v, Table A B D E k p q u v ∧
    u≤U ∧ v≤V ∧ k-p≤T3 ∧ k-q≤T4 ∧ k≤W

def ExclusiveFit (A B D E U V T3 T4 W k : Nat) : Prop :=
  ∃ p q u v, Table A B D E k p q u v ∧
    u≤U ∧ v≤V ∧ k-p≤T3 ∧ k-q≤T4 ∧ k≤W ∧ (u=0 ∨ v=0)

theorem fit_cuts (A B D E U V T3 T4 W k : Nat) :
    Fit A B D E U V T3 T4 W k → Cuts A B D E U V T3 T4 W k := by
  rintro ⟨p,q,u,v,ht,hu,hv,h3,h4,hw⟩
  unfold Table at ht
  unfold Cuts
  omega

theorem shift_table (A B D E k p0 q0 p q u v : Nat)
    (hpB : p0≤B) (hpE : p0≤E) (hqA : q0≤A) (hqD : q0≤D) (hpk : p0+q0≤k)
    (ht : Table (A-q0) (B-p0) (D-q0) (E-p0) (k-p0-q0) p q u v) :
    Table A B D E k (p+p0) (q+q0) u v := by
  unfold Table at *
  omega

-- Forced lower counts of p and q consume capacity but leave both diagonal
-- deficits unchanged. This is the new structural packing step.
theorem shift_deficits (A B D E k p0 q0 : Nat)
    (hpB : p0≤B) (hpE : p0≤E) (hqA : q0≤A) (hqD : q0≤D) (_hpk : p0+q0≤k) :
    (k-p0-q0)-((A-q0)+(B-p0))=k-(A+B) ∧
    (k-p0-q0)-((D-q0)+(E-p0))=k-(D+E) := by omega

theorem cuts_exclusive (A B D E U V T3 T4 W k : Nat) :
    Cuts A B D E U V T3 T4 W k → ExclusiveFit A B D E U V T3 T4 W k := by
  rintro ⟨hAE,hBD,hAB,hDE,hA4,hD4,hB3,hE3,h34,hW⟩
  let p0 := k-T3
  let q0 := k-T4
  have hpB : p0≤B := by dsimp [p0]; omega
  have hpE : p0≤E := by dsimp [p0]; omega
  have hqA : q0≤A := by dsimp [q0]; omega
  have hqD : q0≤D := by dsimp [q0]; omega
  have hpk : p0+q0≤k := by dsimp [p0,q0]; omega
  have ha : k-p0-q0≤(A-q0)+(E-p0) := by omega
  have hb : k-p0-q0≤(B-p0)+(D-q0) := by omega
  obtain ⟨p,q,u,v,ht,hu,hv,hz⟩ := table_exact _ _ _ _ _ ha hb
  obtain ⟨hdu,hdv⟩ := shift_deficits A B D E k p0 q0 hpB hpE hqA hqD hpk
  have hu' : u=k-(A+B) := hu.trans hdu
  have hv' : v=k-(D+E) := hv.trans hdv
  refine ⟨p+p0,q+q0,u,v,shift_table A B D E k p0 q0 p q u v hpB hpE hqA hqD hpk ht,?_,?_,?_,?_,hW,hz⟩
  · omega
  · omega
  · dsimp [p0]; omega
  · dsimp [q0]; omega

theorem exclusive_fit (A B D E U V T3 T4 W k : Nat) :
    ExclusiveFit A B D E U V T3 T4 W k → Fit A B D E U V T3 T4 W k := by
  rintro ⟨p,q,u,v,ht,hu,hv,h3,h4,hw,_⟩
  exact ⟨p,q,u,v,ht,hu,hv,h3,h4,hw⟩

theorem exact_cuts (A B D E U V T3 T4 W k : Nat) :
    Fit A B D E U V T3 T4 W k ↔ Cuts A B D E U V T3 T4 W k :=
  ⟨fit_cuts _ _ _ _ _ _ _ _ _ _, fun h => exclusive_fit _ _ _ _ _ _ _ _ _ _ (cuts_exclusive _ _ _ _ _ _ _ _ _ _ h)⟩

-- If both diagonal capacities derive from a shared fresh-variable budget,
-- a fit with one diagonal zero makes the two budgets simultaneously valid.
theorem actual_shared_budget (r s C u v : Nat) (hr : 0<r) (hs : 0<s)
    (hu : u≤C/r) (hv : v≤C/s) (hz : u=0 ∨ v=0) : r*u+s*v≤C := by
  have hu' := (Nat.le_div_iff_mul_le hr).1 hu
  have hv' := (Nat.le_div_iff_mul_le hs).1 hv
  rcases hz with h|h
  · simpa [h,Nat.mul_comm] using hv'
  · simpa [h,Nat.mul_comm] using hu'

inductive Sig where
  | U | V | X | D | A | E | B | T3 | T4 | W
  deriving DecidableEq, Repr

def hits1 : Sig → Bool
  | .U | .X | .D | .E | .T3 | .T4 | .W => true
  | _ => false

def hits2 : Sig → Bool
  | .V | .X | .A | .B | .T3 | .T4 | .W => true
  | _ => false

def hits3 : Sig → Bool
  | .D | .A | .T3 | .W => true
  | _ => false

def hits4 : Sig → Bool
  | .E | .B | .T4 | .W => true
  | _ => false

def cover (s : List Sig) : Bool :=
  s.any hits1 && s.any hits2 && s.any hits3 && s.any hits4

def minimal (s : List Sig) : Bool := cover s && s.all (fun a => !(cover (s.erase a)))

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::as => let t := subsets as; t ++ t.map (a::·)

def signatures : List Sig := [.U,.V,.X,.D,.A,.E,.B,.T3,.T4,.W]

def minimalLists : List (List Sig) := (subsets signatures).filter minimal

#eval minimalLists

-- The exact set of 12 types; absence of a type just removes the corresponding
-- cover choices. Repeated signature types cannot occur in a minimal cover.
def expected : List (List Sig) := [[.D,.B],[.A,.E],[.U,.A,.B],[.V,.D,.E],[.X,.D,.E],[.X,.A,.B],
  [.E,.T3],[.B,.T3],[.D,.T4],[.A,.T4],[.T3,.T4],[.W]]

theorem exact_cover_inventory : minimalLists.length=12 ∧
    minimalLists.all (fun s => expected.contains s)=true ∧
    expected.all (fun s => minimalLists.contains s)=true := by decide

#print axioms table_exact
#print axioms fit_cuts
#print axioms shift_table
#print axioms shift_deficits
#print axioms cuts_exclusive
#print axioms exact_cuts
#print axioms actual_shared_budget
#print axioms exact_cover_inventory
end SimisFourGenerators62

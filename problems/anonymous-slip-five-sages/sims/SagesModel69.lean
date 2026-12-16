import Std
namespace SagesModel69

-- Bit masks and guarded cardinality clauses exactly as in core69.cpp.
def bit (m : Nat) (i : Nat) : Bool := m.testBit i
def count5 (m : Nat) : Nat :=
  (List.range 5).foldl (fun n i => n + (if bit m i then 1 else 0)) 0

def subset5 (m w : Nat) : Bool := (List.range 5).all fun i => !bit m i || bit w i
def disjoint5 (m w : Nat) : Bool := (List.range 5).all fun i => !bit m i || !bit w i

def guarded (w k : Nat) : Bool := (List.range 32).all fun m =>
  (count5 m != k+1 || !subset5 m w) && (count5 m != 6-k || !disjoint5 m w)

-- Every possible five-bit incidence word, every allowed histogram coordinate.
theorem guarded_exact : ∀ (w : Fin 32) (k : Fin 6),
    guarded w.val k.val = true ↔ count5 w.val = k.val := by decide

-- Exact histogram equality is the simultaneous CRT equality, not two separately
-- chosen assignments to the seats.
theorem countCRT (a b : Nat) (ha : a ≤ 5) (hb : b ≤ 5)
    (h2 : a % 2 = b % 2) (h3 : a % 3 = b % 3) : a = b := by omega

theorem histogramCRT (a b c x y z : Nat) (h : a+b+c=5) (h' : x+y+z=5)
    (h2a : a%2=x%2) (h2b : b%2=y%2) (h3a : a%3=x%3) (h3b : b%3=y%3) :
    a=x ∧ b=y ∧ c=z := by
  have p := countCRT a x (by omega) (by omega) h2a h3a
  have q := countCRT b y (by omega) (by omega) h2b h3b
  exact ⟨p,q,by omega⟩

-- A common-view color multiplicity cancels in each histogram coordinate.
theorem cancelCommon (a b c x y z u v w : Nat) :
    (a+u=x+u ∧ b+v=y+v ∧ c+w=z+w) ↔ (a=x ∧ b=y ∧ c=z) := by omega

-- The exact endpoint and residual pair index, independent of order.
def pairCode (a b : Fin 3) : Nat :=
  let x := min a.val b.val; let y := max a.val b.val
  x*3-x*(x-1)/2+y-x

def pairHist (a b : Fin 3) (c : Fin 3) : Nat :=
  (if a=c then 1 else 0)+(if b=c then 1 else 0)

theorem pair_index_correct : ∀ (a b x y : Fin 3),
    pairCode a b = pairCode x y ↔ ∀ c : Fin 3, pairHist a b c = pairHist x y c := by decide

theorem pair_index_range : ∀ (a b : Fin 3), pairCode a b < 6 := by decide

-- A core is impossible under a model predicate; any extension is impossible.
theorem coreExtension {V C : Type} (P : (V → C) → Prop) (core anchor : V → Option C)
    (h : ∀ f, P f → (∀ v c, core v = some c → f v = c) → False)
    (ext : ∀ v c, core v = some c → anchor v = some c) :
    ∀ f, P f → (∀ v c, anchor v = some c → f v = c) → False := by
  intro f hp hf
  exact h f hp (fun v c hc => hf v c (ext v c hc))

-- The core orbit rule, using an actual model symmetry rather than an arbitrary
-- permutation of literals. 'pull' maps an assignment in the transformed model
-- back to one in the original model.
theorem orbitCore {V C : Type} (P : (V → C) → Prop) (core : V → Option C)
    (g : V → V) (p : C → C) (pull : (V → C) → (V → C))
    (pres : ∀ f, P f → P (pull f))
    (recover : ∀ f v c, f (g v) = p c → pull f v = c)
    (h : ∀ f, P f → (∀ v c, core v = some c → f v = c) → False) :
    ∀ f, P f → (∀ v c, core v = some c → f (g v) = p c) → False := by
  intro f hp hf
  exact h (pull f) (pres f hp) (fun v c hc => recover f v c (hf v c hc))

#print axioms guarded_exact
#print axioms histogramCRT
#print axioms cancelCommon
#print axioms pair_index_correct
#print axioms pair_index_range
#print axioms coreExtension
#print axioms orbitCore
end SagesModel69

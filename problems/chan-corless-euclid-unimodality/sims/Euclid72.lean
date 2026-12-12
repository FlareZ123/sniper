import Std

namespace Euclid72

-- Original formulation uses positive coefficients, including the constant 1.
-- F_t=E_(t+1)-1, F_0=x and F_(t+1)=F_t+F_t^2.
def fcoeff : Nat → Nat → Nat
  | 0, j => if j = 1 then 1 else 0
  | t+1, j => fcoeff t j + ((List.range (j+1)).map (fun i => fcoeff t i * fcoeff t (j-i))).sum

def ecoeff (t j : Nat) : Nat := if j = 0 then 1 else fcoeff t j

def Unimodal (a : Nat → Nat) (d : Nat) : Prop :=
  ∃ m ≤ d, (∀ j, j < m → a j ≤ a (j+1)) ∧
          (∀ j, m ≤ j → j < d → a (j+1) ≤ a j)

def OriginalConjecture : Prop := ∀ t, Unimodal (ecoeff t) (2^t)

-- If the sequence decreases strictly, LC at the middle coefficient prevents
-- the next step from increasing or being flat. Positivity is indispensable.
theorem lc_propagates (a b c : Nat) (hb : 0 < b) (h : b < a)
    (hlc : a*c ≤ b*b) : c < b := by
  by_cases hc : c < b
  · exact hc
  · have hbc : b ≤ c := by omega
    have h1 : b*b < a*b := Nat.mul_lt_mul_of_pos_right h hb
    have h2 : a*b ≤ a*c := Nat.mul_le_mul_left a hbc
    omega

-- Find the first strict drop in a finite interval, or its right boundary.
theorem first_drop (a : Nat → Nat) (d : Nat) :
    ∃ m ≤ d, (∀ j, j < m → a j ≤ a (j+1)) ∧ (m < d → a (m+1) < a m) := by
  induction d with
  | zero => exact ⟨0, Nat.le_refl _, fun j h => by omega, fun h => by omega⟩
  | succ d ih =>
    obtain ⟨m, hm, hi, hd⟩ := ih
    by_cases h : m < d
    · exact ⟨m, by omega, hi, fun _ => hd h⟩
    · have he : m = d := by omega
      subst m
      by_cases h2 : a d ≤ a (d+1)
      · refine ⟨d+1, Nat.le_refl _, ?_, fun h => by omega⟩
        intro j hj
        by_cases h3 : j < d
        · exact hi j h3
        · have e : j = d := by omega
          simpa [e] using h2
      · exact ⟨d, by omega, hi, fun _ => by omega⟩

-- The strict decrease propagation is only used inside the central window.
theorem bridge (a : Nat → Nat) (d l u : Nat)
    (_hlu : l ≤ u) (hud : u ≤ d)
    (hpos : ∀ j, j ≤ d → 0 < a j)
    (hleft : ∀ j, j < l → a j ≤ a (j+1))
    (hright : ∀ j, u ≤ j → j < d → a (j+1) ≤ a j)
    (hlc : ∀ j, l < j → j ≤ u → a (j-1)*a (j+1) ≤ a j*a j) :
    Unimodal a d := by
  have prop : ∀ k j, k ≤ j → j < u → a (k+1) < a k → l ≤ k → a (j+1) < a j := by
    intro k j
    induction j with
    | zero =>
      intro hkj _ hk _
      have e : k = 0 := by omega
      simpa [e] using hk
    | succ j ih =>
      intro hkj hju hk hlk
      by_cases he : k = j+1
      · simpa [he] using hk
      · have hprev := ih (by omega) (by omega) hk hlk
        have hmid := hlc (j+1) (by omega) (by omega)
        have hpos' := hpos (j+1) (by omega)
        have eq : j+1-1=j := by omega
        rw [eq] at hmid
        exact lc_propagates (a j) (a (j+1)) (a (j+1+1)) hpos' hprev hmid
  obtain ⟨m, hm, hi, hd⟩ := first_drop a d
  refine ⟨m, hm, hi, ?_⟩
  intro j hmj hjd
  by_cases hj : u ≤ j
  · exact hright j hj hjd
  · have drop := hd (by omega)
    have hlm : l ≤ m := by
      by_cases h : l ≤ m
      · exact h
      · have hh := hleft m (by omega)
        omega
    exact Nat.le_of_lt (prop m j hmj (by omega) drop hlm)

-- Literal numerical window of the candidate.  The 0.49d and 0.68d
-- bounds are encoded by integer cross-multiplication, with no rounding gap.
theorem window_bridge (a : Nat → Nat) (d : Nat) (hd : 8192 ≤ d)
    (hpos : ∀ j, j ≤ d → 0 < a j)
    (hleft : ∀ j, j ≤ d/2 → a j ≤ a (j+1))
    (hright : ∀ j, 2*d ≤ 3*j+1 → j < d → a (j+1) ≤ a j)
    (hcentral : ∀ j, 49*d ≤ 100*j → 100*j ≤ 68*d →
      a (j-1)*a (j+1) ≤ a j*a j) : Unimodal a d := by
  apply bridge a d (d/2+1) ((2*d+1)/3)
  · omega
  · omega
  · exact hpos
  · intro j hj
    exact hleft j (by omega)
  · intro j hj hlt
    exact hright j (by omega) hlt
  · intro j hj hju
    exact hcentral j (by omega) (by omega)

-- Polynomial evaluations of the shifted and source recurrences agree over Nat.
def Fval (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => Fval x n + Fval x n * Fval x n

def Eval (x : Nat) : Nat → Nat
  | 0 => x+1
  | n+1 => Eval x n * (Eval x n - 1) + 1

theorem source_shift (x t : Nat) : Eval x t = Fval x t + 1 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp [Eval, Fval, ih, Nat.add_mul, Nat.add_comm]

#print axioms source_shift
#print axioms window_bridge
#print axioms lc_propagates
#print axioms first_drop
#print axioms bridge

end Euclid72

namespace Euclid72

-- Independent finite certificate: no real or complex analytic theorem is claimed here.
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def polyStep (a : Array Nat) : Array Nat :=
  ((List.range (2*a.size-1)).map fun j =>
    a[j]?.getD 0 + ((List.range (j+1)).map fun i => (a[i]?.getD 0) * (a[j-i]?.getD 0)).sum).toArray

def poly : Nat → Array Nat
  | 0 => #[0,1]
  | n+1 => polyStep (poly n)

def coeffB : Array Nat := #[0, 1, 5, 20, 70, 220, 630, 1656, 4014, 8994, 18654, 35832, 63750, 105024, 160120, 225696, 293685, 352074, 387820, 391232, 359992, 300664, 226580, 152952, 91656, 48204, 21924, 8456, 2692, 680, 128, 16, 1]

def weights (k : Nat) : List Nat :=
  (List.range 33).map fun i => (coeffB[i]?.getD 0) * k^i * 1200^(32-i)

def row (k : Nat) : List Nat × Nat × Nat :=
  let w := weights k
  (w,w.sum,((List.range 33).map fun i => i*w[i]?.getD 0).sum)

-- Four integer corner products enclose probability times centered power.
-- Common denominator = S0*S1*10000^r, exactly as in the mathematical proof.
def enclosure (lo hi : List Nat × Nat × Nat) (r : Nat) : Int × Int × Int :=
  let (w0,s0,n0) := lo
  let (w1,s1,n1) := hi
  let l := n0*10000/s0
  let h := (n1*10000+s1-1)/s1
  let terms := (List.range 33).map fun i =>
    let x : Int := (i*10000 : Nat) - (h : Int)
    let y : Int := (i*10000 : Nat) - (l : Int)
    let a := if x ≤ 0 ∧ 0 ≤ y then min 0 (min (x^r) (y^r)) else min (x^r) (y^r)
    let b := if x ≤ 0 ∧ 0 ≤ y then max 0 (max (x^r) (y^r)) else max (x^r) (y^r)
    let p : Int := w0[i]?.getD 0 * s0
    let q : Int := w1[i]?.getD 0 * s1
    (min (min (a*p) (a*q)) (min (b*p) (b*q)), max (max (a*p) (a*q)) (max (b*p) (b*q)))
  ((terms.map Prod.fst).sum,(terms.map Prod.snd).sum,(s0*s1*10000^r : Nat))

def checkCell (k : Nat) : Bool :=
  let a := row k
  let b := row (k+1)
  let (v,V,D) := enclosure a b 2
  decide (V ≤ 13*D) &&
    if 900 ≤ k ∧ k < 1800 then
      let (l3,u3,D3) := enclosure a b 3
      let (_,u4,D4) := enclosure a b 4
      let (_,u6,D6) := enclosure a b 6
      decide (8*D ≤ v ∧ -7*D3 ≤ l3 ∧ u3 ≤ 7*D3 ∧ 4*u4*D*D ≤ 13*v*v*D4 ∧ u6 ≤ 30000*D6)
    else true

def cells (start n : Nat) : Bool := ((List.range n).map fun i => checkCell (start+i)).all id

theorem coefficientB_exact : poly 5 = coeffB := by
  decide

-- Check representative central and boundary cells first.
theorem first_cell : checkCell 800 = true := by decide
theorem first_central : checkCell 900 = true := by decide
#print axioms coefficientB_exact
#print axioms first_cell
#print axioms first_central

-- Executable evaluation, distinct from the kernel proof of two individual cells.
#eval cells 800 1200

end Euclid72

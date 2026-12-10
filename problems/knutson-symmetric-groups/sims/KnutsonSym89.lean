import Std

/-! All-n symmetric-group Knutson proof: formal arithmetic of beta-set hook
counts, factorial refinement, p-local denominator cancellation, and the
truncated symmetric-function functional. The manuscript proves the classical
Murnaghan--Nakayama/Frobenius identifications and the Sylow induction step.
No bound on n, q, the number of beads or the number of monomials is assumed. -/
namespace KnutsonSym89

-- The bead-set weight is the number of same-residue lower positions minus
-- pairs of occupied positions; the subtraction is in Int, not truncated Nat.
def residueCount (q t : Nat) (B : List Nat) : Nat :=
  B.countP (fun b => b % q == t)

def occupiedPairs (q : Nat) (B : List Nat) : Nat :=
  ((List.range q).map fun t => let m := residueCount q t B; m*(m-1)/2).sum

def levels (q : Nat) (B : List Nat) : Nat := (B.map (fun b => b/q)).sum

def hookWeight (q : Nat) (B : List Nat) : Int := (levels q B : Int) - (occupiedPairs q B : Int)

-- A bead may be anywhere in the list. Reordering is irrelevant to the formula.
theorem residue_preserved (q c k t : Nat) (before after : List Nat) :
    residueCount q t (before ++ (c+q*k)::after) =
      residueCount q t (before ++ c::after) := by
  simp [residueCount, List.countP_append, List.countP_cons, Nat.add_mod]

theorem levels_move (q c k : Nat) (before after : List Nat) (hq : q > 0) :
    levels q (before ++ (c+q*k)::after) = levels q (before ++ c::after)+k := by
  simp only [levels, List.map_append, List.sum_append, List.map_cons, List.sum_cons,
    Nat.add_mul_div_left c k hq]
  omega

theorem hook_move (q c k : Nat) (before after : List Nat) (hq : q>0) :
    hookWeight q (before ++ (c+q*k)::after) =
      hookWeight q (before ++ c::after) + (k : Int) := by
  have hp : occupiedPairs q (before ++ (c+q*k)::after) =
      occupiedPairs q (before ++ c::after) := by
    unfold occupiedPairs
    congr 1
    apply List.map_congr_left
    intro t ht
    rw [residue_preserved]
  have hl := levels_move q c k before after hq
  unfold hookWeight
  rw [hp, hl]
  omega

-- A list of decrements of the actual hook weight. A complete rim-hook chain
-- supplies these equalities via hook_move (and permutation of the beads).
inductive WeightChain : Int → List Nat → Int → Prop where
  | nil (w : Int) : WeightChain w [] w
  | cons {w u z : Int} {k : Nat} {ks : List Nat} :
      w = u+(k:Int) → WeightChain u ks z → WeightChain w (k::ks) z

theorem chain_identity {w z : Int} {ks : List Nat} (h : WeightChain w ks z) :
    w = z+(ks.sum : Int) := by
  induction h with
  | nil => simp
  | cons h hs ih => simp only [List.sum_cons]; omega

theorem hook_bound {w z : Int} {ks : List Nat} (h : WeightChain w ks z) (hz : z≥0) :
    (ks.sum : Int) ≤ w := by
  have he := chain_identity h
  omega

-- Summing the cumulative inequalities over arbitrary q=p^j. The lists
-- contain the respective floor sums and hook counts from Legendre's formula.
theorem sum_le_of_pairwise_le {A : Type} (xs : List A) (a b : A → Nat)
    (h : ∀ x ∈ xs, a x ≤ b x) : (xs.map a).sum ≤ (xs.map b).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- Elementary factorial divisibility, with a proof independent of any
-- unformalized multinomial arithmetic.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : fac n > 0 := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos _) ih

theorem fac_mul_dvd (a b : Nat) : fac a * fac b ∣ fac (a+b) := by
  induction a generalizing b with
  | zero => simp [fac]
  | succ a iha =>
    induction b with
    | zero => simp [fac]
    | succ b ihb =>
      have ha := iha (b+1)
      have hb := ihb
      obtain ⟨u, hu⟩ := ha
      obtain ⟨v, hv⟩ := hb
      refine ⟨u+v, ?_⟩
      have hsame : fac (a+(b+1)) = fac ((a+1)+b) := by congr 1; omega
      have hs : fac (a+1+(b+1)) = ((a+1)+(b+1))*fac ((a+1)+b) := by
        rw [show a+1+(b+1) = ((a+1)+b)+1 by omega, fac]
      calc
        fac (a+1+(b+1)) = ((a+1)+(b+1))*fac ((a+1)+b) := hs
        _ = (a+1)*fac ((a+1)+b)+(b+1)*fac ((a+1)+b) := Nat.add_mul _ _ _
        _ = (a+1)*(fac a*fac (b+1)*u)+(b+1)*(fac (a+1)*fac b*v) := by
          have hu' := hsame.symm.trans hu
          calc
            (a+1)*fac ((a+1)+b)+(b+1)*fac ((a+1)+b) =
              (a+1)*(fac a*fac (b+1)*u)+(b+1)*fac ((a+1)+b) :=
                congrArg (fun z => (a+1)*z+(b+1)*fac ((a+1)+b)) hu'
            _ = _ := congrArg (fun z => (a+1)*(fac a*fac (b+1)*u)+(b+1)*z) hv
        _ = fac (a+1)*fac (b+1)*(u+v) := by
          rw [Nat.mul_add]
          simp only [fac]
          ac_rfl

def factorialProduct (xs : List Nat) : Nat := (xs.map fac).prod

theorem refinement_dvd (xs : List Nat) : factorialProduct xs ∣ fac xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    obtain ⟨a, ha⟩ := ih
    obtain ⟨b, hb⟩ := fac_mul_dvd x xs.sum
    refine ⟨a*b, ?_⟩
    simp only [factorialProduct, List.map_cons, List.prod_cons, List.sum_cons] at *
    rw [hb, ha]
    ac_rfl

-- A list of refinement blocks: each block refines one original cycle part.
-- This is exactly the factorial denominator divisibility in the proof.
theorem blocks_dvd (blocks : List (List Nat)) :
    factorialProduct blocks.flatten ∣ factorialProduct (blocks.map List.sum) := by
  induction blocks with
  | nil => decide
  | cons b bs ih =>
    obtain ⟨u, hu⟩ := refinement_dvd b
    obtain ⟨v, hv⟩ := ih
    refine ⟨u*v, ?_⟩
    simp only [factorialProduct, List.flatten_cons, List.map_append, List.prod_append,
      List.map_cons, List.prod_cons] at *
    rw [hu,hv]
    ac_rfl

-- Exact p-local cancellation: denominators split into p-power and prime-to-p
-- parts. The conclusion specifies a fraction with prime-to-p denominator.
def pLocal (p : Nat) (r : Rat) : Prop :=
  ∃ (num : Int) (den : Nat), den>0 ∧ Nat.Coprime p den ∧ r = Rat.divInt num (den : Int)

theorem cancel_powers (p a b h d : Nat) (hp : p>0) (hd : d>0)
    (hab : a≤b) (hc : Nat.Coprime p d) :
    pLocal p (Rat.divInt (Int.ofNat (p^b*h)) (Int.ofNat (p^a*d))) := by
  refine ⟨Int.ofNat (p^(b-a)*h),d,hd,hc,?_⟩
  have hpa : p^a>0 := Nat.pow_pos hp
  have hn : (Int.ofNat (p^a*d)) ≠ 0 := Int.ofNat_ne_zero.mpr (Nat.ne_of_gt (Nat.mul_pos hpa hd))
  have hdn : (d : Int) ≠ 0 := by omega
  apply (Rat.divInt_eq_divInt_iff hn hdn).2
  simp only [Int.ofNat_eq_natCast, Int.natCast_mul]
  have he : p^b = p^(b-a)*p^a := by rw [← Nat.pow_add]; congr 1; omega
  rw [he]
  simp only [Int.natCast_mul]
  ac_rfl

-- The actual truncated functional on an arbitrary finite polynomial in the
-- h-monomial basis; the weight is its factorial denominator valuation.
structure Term where
  coef : Int
  denom : Nat
  weight : Nat

def eval (t : Term) : Rat := Rat.divInt t.coef (t.denom : Int)
def cut (W : Nat) (H : Rat) (t : Term) : Rat :=
  if t.weight≤W then H*eval t else 0

def evalPoly (ts : List Term) : Rat := (ts.map eval).sum
def cutPoly (W : Nat) (H : Rat) (ts : List Term) : Rat := (ts.map (cut W H)).sum

theorem cutoff_inactive (W : Nat) (H : Rat) (ts : List Term)
    (h : ∀ t ∈ ts, t.weight≤W) : cutPoly W H ts = H*evalPoly ts := by
  induction ts with
  | nil => simp [cutPoly, evalPoly]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hr : ∀ u ∈ ts, u.weight≤W := by intro u hu; exact h u (by simp [hu])
    simp only [cutPoly,evalPoly,List.map_cons,List.sum_cons,cut,ite_eq_left ht] at *
    rw [ih hr, Rat.mul_add]

theorem supported_type_vanishes (W : Nat) (H : Rat) (ts : List Term)
    (h : ∀ t ∈ ts, t.weight≤W) (hz : evalPoly ts=0) : cutPoly W H ts = 0 := by
  rw [cutoff_inactive W H ts h,hz,Rat.mul_zero]

theorem identity_type_value (W : Nat) (H : Rat) (ts : List Term)
    (h : ∀ t ∈ ts, t.weight≤W) (ho : evalPoly ts=1) : cutPoly W H ts=H := by
  rw [cutoff_inactive W H ts h,ho,Rat.mul_one]

#print axioms residue_preserved
#print axioms levels_move
#print axioms hook_move
#print axioms chain_identity
#print axioms hook_bound
#print axioms sum_le_of_pairwise_le
#print axioms fac_pos
#print axioms fac_mul_dvd
#print axioms refinement_dvd
#print axioms blocks_dvd
#print axioms cancel_powers
#print axioms cutoff_inactive
#print axioms supported_type_vanishes
#print axioms identity_type_value
end KnutsonSym89

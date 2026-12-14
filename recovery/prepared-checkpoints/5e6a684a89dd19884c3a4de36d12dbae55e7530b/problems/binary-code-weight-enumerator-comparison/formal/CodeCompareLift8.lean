import Std

namespace CodeCompareLift8

/-- Homogeneous evaluation of coefficients in increasing order. For a list of
length n+1 it equals sum_i c_i * a^(n-i) * b^i. -/
def homEval (a b : Int) : List Int → Int
  | [] => 0
  | c :: cs => c * a ^ cs.length + b * homEval a b cs

/-- A power of a number congruent to one is again congruent to one. -/
theorem pow_sub_one_dvd (x a : Int) (h : x ∣ a - 1) (n : Nat) :
    x ∣ a^n - 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨u, hu⟩ := h
    obtain ⟨v, hv⟩ := ih
    refine ⟨v*a+u, ?_⟩
    rw [Int.pow_succ]
    calc
      a^n*a-1 = (a^n-1)*a+(a-1) := by grind
      _ = (x*v)*a+x*u := by rw [hu, hv]
      _ = x*(v*a+u) := by grind

/-- A block substitution with A == 1 mod x and B == 0 mod x
    preserves the constant coefficient modulo x. -/
theorem head_residue (x a b c : Int) (cs : List Int)
    (ha : x ∣ a-1) (hb : x ∣ b) : x ∣ homEval a b (c::cs)-c := by
  obtain ⟨u, hu⟩ := pow_sub_one_dvd x a ha cs.length
  obtain ⟨v, hv⟩ := hb
  refine ⟨c*u+v*homEval a b cs, ?_⟩
  simp only [homEval]
  calc
    c * a ^ cs.length + b * homEval a b cs - c =
      c*(a^cs.length-1)+b*homEval a b cs := by grind
    _ = c*(x*u)+(x*v)*homEval a b cs := by rw [hu, hv]
    _ = x*(c*u+v*homEval a b cs) := by grind

/-- Generic injection for the full polynomial block transform.  It suffices
    to have equality at all sufficiently large integer points; no evaluation
    or polynomial factorization oracle is used. A and B here are arbitrary
    integer-valued functions satisfying the congruence and nonvanishing data.
    Integer polynomials A(0)=1 and B(0)=0, B nonzero, meet these data. -/
theorem homEval_injective (A B : Nat → Int) (T : Nat)
    (ha : ∀ x ≥ T, (x : Int) ∣ A x - 1)
    (hb : ∀ x ≥ T, (x : Int) ∣ B x)
    (hnz : ∀ x ≥ T, B x ≠ 0)
    (cs ds : List Int) (hl : cs.length = ds.length)
    (he : ∀ x ≥ T, homEval (A x) (B x) cs = homEval (A x) (B x) ds) :
    cs = ds := by
  induction cs generalizing ds with
  | nil => cases ds <;> simp_all
  | cons c cs ih =>
    cases ds with
    | nil => simp at hl
    | cons d ds =>
      have hh : cs.length = ds.length := by simpa using hl
      let x : Nat := T + (c-d).natAbs + 1
      have hx : x ≥ T := by dsimp [x]; omega
      have hdiv : (x : Int) ∣ c-d := by
        have hc := head_residue (x : Int) (A x) (B x) c cs (ha x hx) (hb x hx)
        have hd := head_residue (x : Int) (A x) (B x) d ds (ha x hx) (hb x hx)
        have hh' := he x hx
        rw [hh'] at hc
        have hs := Int.dvd_sub hd hc
        have hval : homEval (A x) (B x) (d::ds)-d - (homEval (A x) (B x) (d::ds)-c) = c-d := by omega
        rw [hval] at hs
        exact hs
      have hcd : c = d := by
        by_cases hne : c = d
        · exact hne
        · exfalso
          have hp : 0 < (c-d).natAbs := by omega
          have hle : x ≤ (c-d).natAbs := Nat.le_of_dvd hp (by
            have h := Int.natAbs_dvd_natAbs.mpr hdiv
            simpa using h)
          dsimp [x] at hle
          omega
      subst d
      apply congrArg (List.cons c)
      apply ih ds hh
      intro y hy
      have h := he y hy
      simp only [homEval, hh] at h
      have hc : B y * homEval (A y) (B y) cs =
          B y * homEval (A y) (B y) ds := by omega
      exact (Int.mul_eq_mul_left_iff (hnz y hy)).mp hc

/-- Enumerate one product per independent choice of a term from each list. -/
def products : List (List Int) → List Int
  | [] => [1]
  | ys :: yss => ys.flatMap (fun y => (products yss).map (fun z => y*z))

theorem sum_map_mul (a : Int) (xs : List Int) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem sum_flat_products (ys zs : List Int) :
    (ys.flatMap (fun y => zs.map (fun z => y*z))).sum = ys.sum*zs.sum := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp [List.flatMap_cons, List.sum_append, sum_map_mul, ih, Int.add_mul]

/-- Literal finite enumeration identity, including negative contributions. -/
theorem products_sum (ys : List (List Int)) :
    (products ys).sum = (ys.map List.sum).prod := by
  induction ys with
  | nil => simp [products]
  | cons y ys ih => simp [products, sum_flat_products, ih]

/-- A bit string selects which of two local cosets is enumerated per block. -/
def blockLists (a b : List Int) : List Bool → List (List Int)
  | [] => []
  | c::cs => (if c then b else a) :: blockLists a b cs

def ones : List Bool → Nat
  | [] => 0
  | c::cs => (if c then 1 else 0) + ones cs

theorem ones_le_length (cs : List Bool) : ones cs ≤ cs.length := by
  induction cs with
  | nil => simp [ones]
  | cons c cs ih => cases c <;> simp [ones] <;> omega

/-- The factor for an outer codeword depends only on its Hamming weight,
    not its support.  This is the exact weight-enumerator substitution. -/
theorem block_weight_factor (a b : List Int) (cs : List Bool) :
    (products (blockLists a b cs)).sum =
      a.sum^(cs.length-ones cs) * b.sum^(ones cs) := by
  rw [products_sum]
  induction cs with
  | nil => simp [blockLists, ones]
  | cons c cs ih =>
    have hb := ones_le_length cs
    cases c with
    | false =>
      simp only [blockLists, Bool.false_eq_true, ite_false, List.map_cons,
        List.prod_cons, List.length_cons, ones, Nat.zero_add, ih]
      have hl : cs.length+1-ones cs = (cs.length-ones cs)+1 := by omega
      rw [hl, Int.pow_succ]
      grind
    | true =>
      simp only [blockLists, ite_true, List.map_cons, List.prod_cons,
        List.length_cons, ones, ih]
      have hl : cs.length+1-(1+ones cs) = cs.length-ones cs := by omega
      rw [hl, Nat.add_comm 1 (ones cs), Int.pow_succ]
      grind

/-- The signed local affine gate contribution. -/
def gateTerms (x : Int) (m : Nat) (ok : Bool) : List Int :=
  [x^m, -(x^(m+(if ok then 8 else 0)))]

theorem gate_sum (x : Int) (m : Nat) (ok : Bool) :
    (gateTerms x m ok).sum = if ok then x^m*(1-x^8) else 0 := by
  cases ok <;> simp [gateTerms, Int.pow_add, Int.mul_sub] <;> omega

/-- A signed product vanishes on an invalid gate, and on a valid gate system
    its polynomial factor is independent of the satisfying assignment. -/
theorem signed_gates (x : Int) (ms : List (Nat × Bool)) :
    (products (ms.map (fun (m,ok) => gateTerms x m ok))).sum =
      if ms.all (fun p => p.2) then
        x^((ms.map (fun p => p.1)).sum) * (1-x^8)^ms.length
      else 0 := by
  rw [products_sum]
  induction ms with
  | nil => simp
  | cons p ps ih =>
    rcases p with ⟨m,ok⟩
    simp only [List.map_cons, List.prod_cons]
    rw [ih, gate_sum]
    cases ok with
    | false => simp
    | true =>
      simp only [ite_true, List.all_cons, Bool.true_and,
        List.sum_cons, List.length_cons]
      by_cases h : ps.all (fun p => p.2) = true
      · simp [h, Int.pow_add, Int.pow_succ]
        grind
      · simp [h]

end CodeCompareLift8

#print axioms CodeCompareLift8.pow_sub_one_dvd
#print axioms CodeCompareLift8.head_residue
#print axioms CodeCompareLift8.homEval_injective
#print axioms CodeCompareLift8.products_sum
#print axioms CodeCompareLift8.block_weight_factor
#print axioms CodeCompareLift8.gate_sum
#print axioms CodeCompareLift8.signed_gates

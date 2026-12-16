import Std
namespace FinitePaletteAgent49

-- A finite universe is a list of candidate tuples; rows encode forbidden
-- equalities (including row equality and equality of distinct palette slots).
def avoid (xs : List α) (rows : List (α → Bool)) : List α :=
  xs.filter (fun x => rows.all (fun r => !(r x)))

def intersect (xs : List α) (rows : List (α → Bool)) : List α :=
  xs.filter (fun x => rows.all (fun r => r x))

-- The subsets are lists of row indices in their inherited order. Repeated
-- predicates are allowed; they remain distinct indexed events.
def subs (xs : List β) : List (List β) :=
  match xs with
  | [] => [[]]
  | x :: xs => subs xs ++ (subs xs).map (fun s => x::s)

def ie (xs : List α) (rows : List (α → Bool)) : Int :=
  ((subs rows).map (fun s => (-1 : Int)^s.length * (intersect xs s).length)).sum

theorem filterSplit (xs : List α) (p : α → Bool) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> simp [hp] <;> omega

theorem avoidCons (xs : List α) (r : α → Bool) (rs : List (α → Bool)) :
    avoid xs (r::rs) = (avoid xs rs).filter (fun x => !r x) := by
  simp [avoid,List.filter_filter]

theorem avoidFilter (xs : List α) (r : α → Bool) (rs : List (α → Bool)) :
    avoid (xs.filter r) rs = (avoid xs rs).filter r := by
  simp [avoid, List.filter_filter, Bool.and_comm]

theorem intersectCons (xs : List α) (r : α → Bool) (rs : List (α → Bool)) :
    intersect xs (r::rs) = intersect (xs.filter r) rs := by
  simp [intersect, List.filter_filter, Bool.and_comm]

theorem sumNeg (xs : List Int) : (xs.map (fun x => -x)).sum = -xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem ieCons (xs : List α) (r : α → Bool) (rs : List (α → Bool)) :
    ie xs (r::rs) = ie xs rs - ie (xs.filter r) rs := by
  unfold ie
  simp only [subs, List.map_append, List.map_map, List.sum_append]
  change ((subs rs).map (fun s => (-1 : Int)^s.length * (intersect xs s).length)).sum + ((subs rs).map (fun s => (-1 : Int)^(s.length+1) * (intersect xs (r::s)).length)).sum = _
  have he : (fun s : List (α → Bool) => (-1 : Int)^(s.length+1) * (intersect xs (r::s)).length) = (fun s => -((-1 : Int)^s.length * (intersect (xs.filter r) s).length)) := by
    funext s
    rw [Int.pow_succ, intersectCons]
    grind
  rw [he]
  have hn : ((subs rs).map (fun s => -((-1 : Int)^s.length * (intersect (xs.filter r) s).length))).sum = -((subs rs).map (fun s => (-1 : Int)^s.length * (intersect (xs.filter r) s).length)).sum := by
    rw [← sumNeg]
    simp [List.map_map, Function.comp_def]
  rw [hn]
  omega

theorem inclusionExclusion (xs : List α) (rows : List (α → Bool)) :
    ie xs rows = (avoid xs rows).length := by
  induction rows generalizing xs with
  | nil => simp [ie, subs, intersect, avoid]
  | cons r rs ih =>
    rw [ieCons, ih xs, ih (xs.filter r), avoidFilter, avoidCons]
    have h := filterSplit (avoid xs rs) r
    omega

-- Cyclic torsion: d*x=0 mod m iff x is a multiple of m/gcd(m,d).
-- This is the exact scalar step used on every cyclic primary factor in SNF.
theorem cyclicTorsionIff (m d x : Nat) (hm : 0 < m) :
    m ∣ d*x ↔ m / m.gcd d ∣ x := by
  let g := m.gcd d
  have hg : 0 < g := Nat.gcd_pos_of_pos_left d hm
  have hm' : m / g * g = m := Nat.div_mul_cancel (Nat.gcd_dvd_left m d)
  have hd' : d / g * g = d := Nat.div_mul_cancel (Nat.gcd_dvd_right m d)
  have hc : Nat.Coprime (m/g) (d/g) := Nat.coprime_div_gcd_div_gcd hg
  constructor
  · intro h
    obtain ⟨k,hk⟩ := h
    have he : (d/g*x)*g = (m/g*k)*g := by grind
    have he' : d/g*x = m/g*k := Nat.eq_of_mul_eq_mul_right hg he
    exact hc.dvd_of_dvd_mul_left ⟨k,he'⟩
  · intro h
    obtain ⟨k,hk⟩ := h
    refine ⟨d/g*k,?_⟩
    grind

-- Explicit bounded parametrization: all roots are exactly x=M*j for
-- 0<=j<g.  In particular the two finite sets have equal cardinality.
theorem cyclicTorsionParam (m d x : Nat) (hm : 0 < m) :
    (x < m ∧ m ∣ d*x) ↔ ∃ j, j < m.gcd d ∧ x = (m / m.gcd d)*j := by
  let g := m.gcd d
  let M := m/g
  have hM : 0 < M := Nat.div_gcd_pos_of_pos_left d hm
  have hprod : M*g = m := Nat.div_mul_cancel (Nat.gcd_dvd_left m d)
  rw [cyclicTorsionIff m d x hm]
  constructor
  · rintro ⟨hx,⟨j,hj⟩⟩
    refine ⟨j,?_,hj⟩
    change x = M*j at hj
    rw [hj, ← hprod] at hx
    exact Nat.lt_of_mul_lt_mul_left hx
  · rintro ⟨j,hj,he⟩
    constructor
    · change x = M*j at he
      change j < g at hj
      rw [he, ← hprod]
      exact Nat.mul_lt_mul_of_pos_left hj hM
    · exact ⟨j,he⟩

theorem cyclicTorsionInjective (m d a b : Nat) (hm : 0 < m)
    (h : (m / m.gcd d)*a = (m / m.gcd d)*b) : a = b := by
  exact Nat.eq_of_mul_eq_mul_left (Nat.div_gcd_pos_of_pos_left d hm) h

end FinitePaletteAgent49
#print axioms FinitePaletteAgent49.inclusionExclusion
#print axioms FinitePaletteAgent49.cyclicTorsionIff
#print axioms FinitePaletteAgent49.cyclicTorsionParam
#print axioms FinitePaletteAgent49.cyclicTorsionInjective

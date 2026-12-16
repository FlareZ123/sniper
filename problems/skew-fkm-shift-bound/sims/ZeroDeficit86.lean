import Std
namespace ZeroDeficit86
abbrev Coeffs := Nat → Rat
def linear (a : Rat) (p : Coeffs) : Coeffs
 | 0 => a * p 0
 | n+1 => a * p (n+1) + p n
def one : Coeffs
 | 0 => 1
 | _+1 => 0
def poly : List Rat → Coeffs
 | [] => one
 | a::r => linear a (poly r)
theorem nonneg (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a) : ∀ n, 0 ≤ poly xs n := by
 induction xs with
 | nil => intro n; cases n <;> simp [poly, one] <;> grind
 | cons a xs ih =>
   have ha := h a (by simp)
   have hh : ∀ a ∈ xs, 0 ≤ a := fun b hb => h b (by simp [hb])
   intro n
   cases n with
   | zero => exact Rat.mul_nonneg ha (ih hh 0)
   | succ n =>
     change 0 ≤ a * poly xs (n+1) + poly xs n
     have h1 := Rat.mul_nonneg ha (ih hh (n+1))
     have h2 := ih hh n
     grind

theorem paired_mono (xs : List (Rat × Rat))
    (h : ∀ a ∈ xs, 0 ≤ a.2 ∧ a.2 ≤ a.1) (n : Nat) :
    poly (xs.map Prod.snd) n ≤ poly (xs.map Prod.fst) n := by
  induction xs generalizing n with
  | nil => simp
  | cons a xs ih =>
    rcases a with ⟨a,b⟩
    have hb := h (a,b) (by simp)
    have hh : ∀ c ∈ xs, 0 ≤ c.2 ∧ c.2 ≤ c.1 := fun c hc => h c (by simp [hc])
    have hp := nonneg (xs.map Prod.fst) (by
      intro c hc; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
      have := hh d hd; grind)
    cases n with
    | zero =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh 0) hb.1
      have h2 := Rat.mul_le_mul_of_nonneg_right hb.2 (hp 0)
      simp [poly,linear]; grind
    | succ n =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh (n+1)) hb.1
      have h2 := Rat.mul_le_mul_of_nonneg_right hb.2 (hp (n+1))
      have h3 := ih hh n
      simp [poly,linear]; grind

-- A two-root transfer keeps the sum and decreases the product.
theorem transfer (x y d : Rat) (hxy : y ≤ x) (hd : 0 ≤ d) :
    x*y ≥ (x+d)*(y-d) ∧ x+y=(x+d)+(y-d) := by
  have hh : 0 ≤ d*(x-y+d) := Rat.mul_nonneg hd (by grind)
  grind

-- Arbitrarily many paired roots, with one common upper gap bound.
theorem derivative_deficit (delta : Rat) (hd : 0 ≤ delta) (xs : List (Rat × Rat))
    (h : ∀ a ∈ xs, 0 ≤ a.2 ∧ a.2 ≤ a.1 ∧ a.1-a.2 ≤ delta) (n : Nat) :
    poly (xs.map Prod.fst) n - poly (xs.map Prod.snd) n ≤
      delta*((n : Rat)+1)*poly (xs.map Prod.fst) (n+1) := by
  induction xs generalizing n with
  | nil => cases n <;> simp [poly,one] <;> grind
  | cons a xs ih =>
    rcases a with ⟨a,b⟩
    have hb := h (a,b) (by simp)
    have hh : ∀ c ∈ xs, 0 ≤ c.2 ∧ c.2 ≤ c.1 ∧ c.1-c.2 ≤ delta :=
      fun c hc => h c (by simp [hc])
    have ha : 0 ≤ a := by grind
    have hp := nonneg (xs.map Prod.fst) (by
      intro c hc; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
      have := hh d hd; grind)
    have hq := nonneg (xs.map Prod.snd) (by
      intro c hc; obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
      exact (hh d hd).1)
    have hm := paired_mono xs (fun c hc => ⟨(hh c hc).1,(hh c hc).2.1⟩)
    have bound (n : Nat) : (a-b)*poly (xs.map Prod.snd) n ≤
        delta*poly (xs.map Prod.fst) n := by
      have h1 := Rat.mul_le_mul_of_nonneg_right hb.2.2 (hq n)
      have h2 := Rat.mul_le_mul_of_nonneg_left (hm n) hd
      grind
    cases n with
    | zero =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh 0) ha
      have h2 := bound 0
      simp [poly,linear] at *
      grind
    | succ n =>
      have h1 := Rat.mul_le_mul_of_nonneg_left (ih hh (n+1)) ha
      have h2 := bound (n+1)
      have h3 := ih hh n
      simp [poly,linear,Rat.natCast_add] at *
      grind

-- One coefficientwise derivative charge. A signed C is allowed; if it is
-- negative the nonnegative difference helps instead of consuming budget.
theorem charge (n d c s p loss : Rat)
    (hn : 0 ≤ n) (hd : 0 ≤ d) (hp : 0 ≤ p)
    (hl : 0 ≤ loss) (hmax : loss ≤ d*n*p)
    (hs : 0 ≤ s) (hsc : d*n*c ≤ s) :
    0 ≤ s*p - loss*c := by
  by_cases hc : 0 ≤ c
  · have h1 := Rat.mul_le_mul_of_nonneg_right hmax hc
    have h2 := Rat.mul_le_mul_of_nonneg_right hsc hp
    grind
  · have h1 := Rat.mul_nonneg hs hp
    have h2 := Rat.mul_nonneg hl (by grind : 0 ≤ -c)
    grind

-- Combined local transport: losing at most l+1 at each of two capacities.
theorem split_capacity (k l a b x y : Int)
    (hk : 0 ≤ k) (hl : 0 ≤ l) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : a ≤ x+l+1) (hb : b ≤ y+l+1)
    (h : k+2*l+2 ≤ a+b) :
    ∃ k1 k2 : Int, 0 ≤ k1 ∧ 0 ≤ k2 ∧ k1+k2=k ∧ k1≤x ∧ k2≤y := by
  by_cases h1 : k ≤ x
  · exact ⟨k,0,hk,by omega,by omega,h1,hy⟩
  · exact ⟨x,k-x,hx,by omega,by omega,by omega,by omega⟩
end ZeroDeficit86
#print axioms ZeroDeficit86.transfer
#print axioms ZeroDeficit86.derivative_deficit
#print axioms ZeroDeficit86.charge
#print axioms ZeroDeficit86.split_capacity

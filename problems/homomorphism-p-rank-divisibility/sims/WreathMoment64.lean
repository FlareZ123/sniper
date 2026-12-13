import Std

/-! Finite modular kernels of the wreath-moment construction.
The augmentation-ideal embedding, group action on the evaluation
subgroup, and group-algebra expansion are proved analytically in the
paired manuscript. No extra axioms are introduced here. -/
namespace WreathMoment64

def total : List Nat → Nat
  | [] => 0
  | a::as => a + total as

def countPos : List Nat → Nat
  | [] => 0
  | a::as => (if 0 < a then 1 else 0) + countPos as

/-- If every positive block degree is at least d, the total degree
    dominates d times the number of occupied blocks. -/
theorem occupied_bound (d : Nat) (degrees : List Nat)
    (h : ∀ a ∈ degrees, a = 0 ∨ d ≤ a) :
    d * countPos degrees ≤ total degrees := by
  induction degrees with
  | nil => simp [countPos,total]
  | cons a as ih =>
    have ht : ∀ b ∈ as, b = 0 ∨ d ≤ b := by
      intro b hb
      exact h b (List.mem_cons_of_mem _ hb)
    have ha := h a (by simp)
    have hi := ih ht
    by_cases hz : a = 0
    · simp [countPos,total,hz,hi]
    · have hp : 0 < a := Nat.pos_of_ne_zero hz
      have hd : d ≤ a := ha.resolve_left hz
      simp only [countPos,total,hp,ite_true,Nat.mul_add,Nat.mul_one]
      omega

theorem total_zero_of_empty_support (degrees : List Nat) (h : countPos degrees = 0) :
    total degrees = 0 := by
  induction degrees with
  | nil => rfl
  | cons a as ih =>
    by_cases hz : a = 0
    · simp [countPos,hz] at h
      simp [total,hz,ih h]
    · have hp : 0 < a := Nat.pos_of_ne_zero hz
      simp [countPos,hp] at h

/-- The decisive doubling dichotomy: either a positive block degree
    is below d, or there is exactly one occupied block. -/
theorem doubling_dichotomy (d : Nat) (degrees : List Nat) (_hd : 0 < d)
    (hpos : 0 < total degrees) (hsmall : total degrees < 2*d) :
    (∃ a ∈ degrees, 0 < a ∧ a < d) ∨ countPos degrees = 1 := by
  by_cases hx : ∃ a ∈ degrees, 0 < a ∧ a < d
  · exact Or.inl hx
  · right
    have hb : ∀ a ∈ degrees, a = 0 ∨ d ≤ a := by
      intro a ha
      by_cases hz : a = 0
      · exact Or.inl hz
      · right
        exact Nat.le_of_not_gt (fun hn => hx ⟨a,ha,Nat.pos_of_ne_zero hz,hn⟩)
    have hbound := occupied_bound d degrees hb
    have hnonzero : countPos degrees ≠ 0 := by
      intro hz
      have h := total_zero_of_empty_support degrees hz
      omega
    by_cases he : countPos degrees = 1
    · exact he
    · have htwo : 2 ≤ countPos degrees := by omega
      have hm := Nat.mul_le_mul_left d htwo
      rw [Nat.mul_comm d 2] at hm
      omega

def sumI : List Int → Int
  | [] => 0
  | a::as => a + sumI as

def prodI : List Int → Int
  | [] => 1
  | a::as => a * prodI as

/-- A vanished block moment makes the independent product vanish. -/
theorem product_multiple (Q : Int) (xs : List Int)
    (h : ∃ a ∈ xs, Q ∣ a) : Q ∣ prodI xs := by
  induction xs with
  | nil => simp at h
  | cons a as ih =>
    obtain ⟨b,hb,hQ⟩ := h
    rcases List.mem_cons.mp hb with rfl | hb
    · obtain ⟨k,hk⟩ := hQ
      refine ⟨k*prodI as, ?_⟩
      simp only [prodI,hk,Int.mul_assoc]
    · obtain ⟨k,hk⟩ := ih ⟨b,hb,hQ⟩
      refine ⟨a*k, ?_⟩
      simp only [prodI,hk]
      ac_rfl

theorem sum_multiple (Q : Int) (xs : List Int)
    (h : ∀ a ∈ xs, Q ∣ a) : Q ∣ sumI xs := by
  induction xs with
  | nil => exact ⟨0,by simp [sumI]⟩
  | cons a as ih =>
    have ht : ∀ b ∈ as, Q ∣ b := by
      intro b hb
      exact h b (List.mem_cons_of_mem _ hb)
    obtain ⟨b,hb⟩ := h a (by simp)
    obtain ⟨c,hc⟩ := ih ht
    refine ⟨b+c, ?_⟩
    simp only [sumI,hb,hc,Int.mul_add]

/-- The sum over each independent set of choices factors. -/
def allProducts : List (List Int) → List Int
  | [] => [1]
  | xs::xss => xs.flatMap (fun x => (allProducts xss).map (fun y => x*y))

theorem sum_append (xs ys : List Int) : sumI (xs++ys) = sumI xs + sumI ys := by
  induction xs with
  | nil => simp [sumI]
  | cons a as ih => simp [sumI,ih,Int.add_assoc]

theorem sum_scale (a : Int) (xs : List Int) : sumI (xs.map (fun x => a*x)) = a*sumI xs := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih => simp [sumI,ih,Int.mul_add]

theorem sum_flat_products (xs ys : List Int) :
    sumI (xs.flatMap (fun x => ys.map (fun y => x*y))) = sumI xs * sumI ys := by
  induction xs with
  | nil => simp [sumI]
  | cons a as ih => simp [List.flatMap_cons,sum_append,sum_scale,ih,sumI,Int.add_mul]

theorem independent_moment_factorization (xss : List (List Int)) :
    sumI (allProducts xss) = prodI (xss.map sumI) := by
  induction xss with
  | nil => simp [allProducts,sumI,prodI]
  | cons xs xss ih => simp [allProducts,sum_flat_products,ih,prodI]

def selected (b : Bool) (C : Int) : Int := if b then C else 0

def countTrue : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + countTrue bs

theorem repeated_block_sum (bs : List Bool) (C : Int) :
    sumI (bs.map (fun b => selected b C)) = (countTrue bs : Int)*C := by
  induction bs with
  | nil => simp [sumI,countTrue]
  | cons b bs ih =>
    change selected b C + sumI (bs.map (fun b => selected b C)) = _
    rw [ih]
    cases b <;> simp [selected,countTrue,Int.add_mul]

/-- In the single-occupied-block case, exactly Q rotations place one
    of the Q identical copies in that block. Their moment sum is a
    multiple of Q, with no division by a nonunit. -/
theorem repeated_block_vanish (Q : Nat) (bs : List Bool) (C : Int)
    (h : countTrue bs = Q) : (Q : Int) ∣ sumI (bs.map (fun b => selected b C)) := by
  rw [repeated_block_sum,h]
  exact ⟨C,rfl⟩

/-- Unified arithmetic kernel of one wreath-doubling step. In the
    small-block case every rotation contains a vanished independent
    factor; in the one-block case the cyclic shift has Q active copies. -/
theorem wreath_doubling_kernel (Q d : Nat) (degrees : List Nat)
    (hd : 0 < d) (hp : 0 < total degrees) (hs : total degrees < 2*d)
    (rotations : List Int)
    (smallBlock : (∃ a ∈ degrees, 0 < a ∧ a < d) → ∀ r ∈ rotations, (Q : Int) ∣ r)
    (oneBlock : countPos degrees = 1 → ∃ bs C, countTrue bs = Q ∧ rotations = bs.map (fun b => selected b C)) :
    (Q : Int) ∣ sumI rotations := by
  rcases doubling_dichotomy d degrees hd hp hs with h | h
  · exact sum_multiple Q rotations (smallBlock h)
  · obtain ⟨bs,C,hc,rfl⟩ := oneBlock h
    exact repeated_block_vanish Q bs C hc

/-- Cancelling a bounded p-part of a falling-factorial denominator.
    The Bezout pair is the explicit coprimality certificate. -/
theorem denominator_clear (p a b u S t v w : Int)
    (ha : a ≠ 0) (h : a*u*S = a*p*b*t)
    (bezout : u*v+p*w = 1) : p ∣ S := by
  have h1 : a*(u*S) = a*(p*(b*t)) := by
    simpa only [Int.mul_assoc] using h
  have h2 : u*S = p*(b*t) := by
    exact Int.eq_of_mul_eq_mul_left ha h1
  refine ⟨v*b*t+w*S, ?_⟩
  calc
    S = (u*v+p*w)*S := by rw [bezout,Int.one_mul]
    _ = v*(u*S)+p*(w*S) := by
      rw [Int.add_mul, ← Int.mul_assoc v, Int.mul_comm v u, Int.mul_assoc]
      rw [Int.mul_assoc]
    _ = p*(v*b*t+w*S) := by
      rw [h2,Int.mul_add]
      ac_rfl

end WreathMoment64

#print axioms WreathMoment64.occupied_bound
#print axioms WreathMoment64.doubling_dichotomy
#print axioms WreathMoment64.product_multiple
#print axioms WreathMoment64.sum_multiple
#print axioms WreathMoment64.independent_moment_factorization
#print axioms WreathMoment64.repeated_block_sum
#print axioms WreathMoment64.repeated_block_vanish
#print axioms WreathMoment64.wreath_doubling_kernel
#print axioms WreathMoment64.denominator_clear

import Std

/-! Core of the box-integral VLC support argument.
All coordinates are signed integers (Laurent exponents). A nonempty list
of rounded midpoint points encodes rational convex weights by repetition.
The integer score D*(H - ||x||²) + u·x encodes logarithmic monomial weights
at rational log evaluations (D>0). The geometric/separation and density
bridges, and the final real series estimate, are proved in the manuscript.
-/
namespace VLCSupport23

-- A coordinatewise rounded midpoint is specified without divisions.
def Rounded (a b c : Int) : Prop := -1 ≤ 2*c-a-b ∧ 2*c-a-b ≤ 1

-- The endpoint-to-rounded-point product is never positive.
theorem offset_nonpos (x y : Int) (h1 : -1 ≤ x+y) (h2 : x+y ≤ 1) : x*y ≤ 0 := by
  by_cases hx : x ≤ 0
  · by_cases hy : y ≤ 0
    · have h : x=0 ∨ y=0 := by omega
      rcases h with h | h <;> simp [h]
    · exact Int.mul_nonpos_of_nonpos_of_nonneg hx (by omega)
  · have hy : y ≤ 0 := by omega
    exact Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hy

-- The product is constant across the floor/ceiling choices.
theorem rounded_product_constant (a b c d : Int) (hc : Rounded a b c)
    (hd : Rounded a b d) : (a-c)*(b-c) = (a-d)*(b-d) := by
  unfold Rounded at hc hd
  have h : c=d ∨ c+d=a+b := by omega
  rcases h with h | h
  · simp [h]
  · have he : (a-c)*(b-c) - (a-d)*(b-d) = (c-d)*(c+d-a-b) := by grind
    rw [show c+d-a-b=0 by omega, Int.mul_zero] at he
    omega

theorem rounded_product_nonpos (a b c : Int) (h : Rounded a b c) : (a-c)*(b-c) ≤ 0 := by
  unfold Rounded at h
  exact offset_nonpos (a-c) (b-c) (by omega) (by omega)

theorem varied_coordinate (k a b c : Int) (ha : a=k-1) (hb : b=k+1)
    (hc : Rounded a b c) : c=k ∧ (a-c)*(b-c) = -1 := by
  unfold Rounded at hc
  have h : c=k := by omega
  simp [ha,hb,h]
  omega

-- Elementary finite summation, explicit coordinate enumeration.
def sumOn (xs : List α) (f : α → Int) : Int := (xs.map f).sum

@[simp] theorem sumOn_nil (f : α → Int) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons (x : α) (xs : List α) (f : α → Int) :
    sumOn (x::xs) f = f x + sumOn xs f := rfl

theorem sumOn_congr (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOn_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sumOn_add (xs : List α) (f g : α → Int) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumOn_cons,ih]; omega

theorem sumOn_sub (xs : List α) (f g : α → Int) :
    sumOn xs (fun x => f x - g x) = sumOn xs f - sumOn xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumOn_cons,ih]; omega

theorem sumOn_mul (xs : List α) (t : Int) (f : α → Int) :
    sumOn xs (fun x => t * f x) = t * sumOn xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumOn_cons,ih,Int.mul_add]

theorem sumOn_const (xs : List α) (t : Int) :
    sumOn xs (fun _ => t) = (xs.length : Int) * t := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumOn_cons,ih,List.length_cons,Int.natCast_succ]; grind

theorem sumOn_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    sumOn xs (fun x => sumOn ys (f x)) = sumOn ys (fun y => sumOn xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [sumOn_nil]; symm; rw [sumOn_const]; simp
  | cons x xs ih =>
    simp only [sumOn_cons, sumOn_add, ih]

theorem sumOn_le (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn_cons]; omega

theorem sumOn_negative_of_one (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, f x ≤ 0) (i : α) (hi : i ∈ xs) (hneg : f i ≤ -1) :
    sumOn xs f ≤ -1 := by
  induction xs with
  | nil => simp at hi
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ 0 := fun y hy => h y (by simp [hy])
    have hs := sumOn_le xs f (fun _ => 0) ht
    rw [sumOn_const] at hs
    simp only [Int.mul_zero] at hs
    simp only [List.mem_cons] at hi
    simp only [sumOn_cons]
    rcases hi with hi | hi
    · rw [← hi] at hx ⊢; omega
    · have hh := ih ht hi; omega

abbrev Point (n : Nat) := Fin n → Int

def dot (x y : Point n) : Int := sumOn (List.finRange n) (fun j => x j * y j)
def sqnorm (x : Point n) : Int := dot x x
def prodGap (a b c : Point n) : Int := sumOn (List.finRange n) (fun j => (a j-c j)*(b j-c j))
def score (D H : Int) (u x : Point n) : Int := D*(H-sqnorm x)+dot u x

def MidpointWitness (a b : Point n) (cs : List (Point n)) : Prop :=
    cs ≠ [] ∧ (∀ c ∈ cs, ∀ j, Rounded (a j) (b j) (c j)) ∧
    (∀ j, 2 * sumOn cs (fun c => c j) = (cs.length : Int) * (a j+b j))

-- Exact coordinatewise norm identity, with rational weights cleared.
theorem scalar_square_identity (a b d : Int) (cs : List Int)
    (hd : Rounded a b d) (hc : ∀ c ∈ cs, Rounded a b c)
    (hm : 2*sumOn cs id = (cs.length : Int)*(a+b)) :
    2*sumOn cs (fun c => c*c) = (cs.length : Int)*(a*a+b*b+2*(a-d)*(b-d)) := by
  have hpoint : ∀ c ∈ cs, c*c = (a+b)*c-a*b+(a-d)*(b-d) := by
    intro c h
    have he := rounded_product_constant a b c d (hc c h) hd
    grind
  have hs := sumOn_congr cs (fun c => c*c) (fun c => (a+b)*c-a*b+(a-d)*(b-d)) hpoint
  rw [sumOn_add, sumOn_sub, sumOn_mul, sumOn_const, sumOn_const] at hs
  change 2*sumOn cs (fun c => c) = (cs.length : Int)*(a+b) at hm
  grind

-- Vector gap is at most -1 if one coordinate crosses two consecutive levels.
theorem strict_gap (a b c : Point n) (hc : ∀ j, Rounded (a j) (b j) (c j))
    (i : Fin n) (k : Int) (ha : a i=k-1) (hb : b i=k+1) : prodGap a b c ≤ -1 := by
  exact sumOn_negative_of_one (List.finRange n) _
    (fun j _ => rounded_product_nonpos (a j) (b j) (c j) (hc j)) i
    (List.mem_finRange i) (by rw [(varied_coordinate k (a i) (b i) (c i) ha hb (hc i)).2]; decide)

-- No convexity/separation axiom is used in this finite average theorem.
theorem score_average (D H : Int) (u a b d : Point n) (cs : List (Point n))
    (h : MidpointWitness a b cs) (hd : ∀ j, Rounded (a j) (b j) (d j)) :
    2*sumOn cs (score D H u) = (cs.length : Int)*
      (score D H u a + score D H u b - 2*D*prodGap a b d) := by
  obtain ⟨hne,hr,hm⟩ := h
  have hcoord : ∀ j, 2*sumOn cs (fun c => c j * c j) =
      (cs.length : Int)*(a j*a j+b j*b j+2*(a j-d j)*(b j-d j)) := by
    intro j
    have h1 := scalar_square_identity (a j) (b j) (d j) (cs.map (fun c => c j)) (hd j)
      (by intro c hc; obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hc; exact hr p hp j)
      (by simpa [sumOn,List.map_map,Function.comp_def] using hm j)
    simpa [sumOn,List.map_map,Function.comp_def] using h1
  have hnorm : 2*sumOn cs sqnorm = (cs.length : Int)*(sqnorm a+sqnorm b+2*prodGap a b d) := by
    unfold sqnorm dot prodGap
    rw [sumOn_swap cs (List.finRange n) (fun c j => c j*c j)]
    rw [← sumOn_mul]
    rw [sumOn_congr _ _ _ (fun j _ => hcoord j), sumOn_mul, sumOn_add, sumOn_add]
    have hmul := sumOn_mul (List.finRange n) 2 (fun j => (a j-d j)*(b j-d j))
    simp only [← Int.mul_assoc] at hmul
    rw [hmul]
  have hdot : 2*sumOn cs (dot u) = (cs.length : Int)*(dot u a+dot u b) := by
    unfold dot
    rw [sumOn_swap cs (List.finRange n) (fun c j => u j*c j)]
    rw [← sumOn_mul]
    have hh : ∀ j : Fin n, 2*sumOn cs (fun c => u j*c j) =
        (cs.length : Int)*(u j*a j+u j*b j) := by
      intro j
      rw [sumOn_mul]
      have hj := hm j
      grind
    rw [sumOn_congr _ _ _ (fun j _ => hh j), sumOn_mul, sumOn_add]
  unfold score
  rw [sumOn_add, sumOn_mul, sumOn_sub, sumOn_const]
  grind

-- A real linear log evaluation is obtained from these rational scores by
-- density and the continuity of the finite maximum (outside this file).
theorem exists_score_dominating (D H : Int) (u a b d : Point n) (cs : List (Point n))
    (h : MidpointWitness a b cs) (hd : ∀ j, Rounded (a j) (b j) (d j)) :
    ∃ c ∈ cs, 2*score D H u c ≥ score D H u a + score D H u b - 2*D*prodGap a b d := by
  let target := score D H u a + score D H u b - 2*D*prodGap a b d
  classical
  by_cases hn : ∃ c ∈ cs, 2*score D H u c ≥ target
  · exact hn
  · exfalso
    have hh : ∀ c ∈ cs, 2*score D H u c ≤ target-1 := by
      intro c hc
      have hc' : ¬ (2*score D H u c ≥ target) := fun hc2 => hn ⟨c,hc,hc2⟩
      omega
    have hs := sumOn_le cs (fun c => 2*score D H u c) (fun _ => target-1) hh
    rw [sumOn_mul,sumOn_const,score_average D H u a b d cs h hd] at hs
    have hpos : 0 < (cs.length : Int) := by
      have hlen := List.length_pos_iff.mpr h.1
      omega
    change (cs.length : Int)*target ≤ (cs.length : Int)*(target-1) at hs
    grind

#print axioms offset_nonpos
#print axioms rounded_product_constant
#print axioms varied_coordinate
#print axioms scalar_square_identity
#print axioms strict_gap
#print axioms score_average
#print axioms exists_score_dominating
end VLCSupport23

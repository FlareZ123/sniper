import Std

namespace RobustModules55

-- The Fourier expansion's factor is exactly 2 or 0.
def targetFactor (b t : Bool) : Int := if b = t then 2 else 0

def targetProduct (xs : List (Bool × Bool)) : Int :=
  (xs.map fun p => targetFactor p.1 p.2).prod

theorem target_product (xs : List (Bool × Bool)) :
    targetProduct xs = if xs.all (fun p => p.1 == p.2) then 2 ^ xs.length else 0 := by
  induction xs with
  | nil => simp [targetProduct]
  | cons p xs ih =>
    rcases p with ⟨b,t⟩
    cases b <;> cases t <;> simp [targetProduct, targetFactor, List.prod_cons] at ih ⊢ <;>
      rw [ih] <;> split <;> simp_all [Int.pow_succ, Int.mul_comm]

-- Internal skew pairs give (-1) once for each unordered pair.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => n + tri n

def pairProduct (s : α → α → Int) : List α → Int
  | [] => 1
  | x :: xs => (xs.map (fun y => s x y * s y x)).prod * pairProduct s xs

theorem prod_const_int (xs : List α) (f : α → Int) (a : Int)
    (h : ∀ x ∈ xs, f x = a) : (xs.map f).prod = a ^ xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.prod_cons, List.length_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy])), Int.pow_succ]
    exact Int.mul_comm _ _

theorem skew_internal_pairs (s : α → α → Int)
    (h : ∀ x y, x ≠ y → s x y * s y x = -1)
    (xs : List α) (hn : xs.Nodup) : pairProduct s xs = (-1 : Int) ^ tri xs.length := by
  induction xs with
  | nil => simp [pairProduct, tri]
  | cons x xs ih =>
    have hx : x ∉ xs := (List.nodup_cons.mp hn).1
    have ht : xs.Nodup := (List.nodup_cons.mp hn).2
    simp only [pairProduct, List.length_cons, tri]
    rw [prod_const_int xs (fun y => s x y * s y x) (-1) (fun y hy => h x y (fun he => hx (he ▸ hy))), ih ht, Int.pow_add]

-- Coefficient selectors of the exponential's cosine and sine series.
def cs (r : Nat) : Int := if r % 4 = 0 then 1 else if r % 4 = 2 then -1 else 0

def sn (r : Nat) : Int := if r % 4 = 1 then 1 else if r % 4 = 3 then -1 else 0

def phaseSign (r : Nat) : Int := if r % 4 < 2 then 1 else -1

theorem phaseSign_step (n : Nat) : phaseSign (n+1) = (-1 : Int) ^ n * phaseSign n := by
  have hpow : ∀ k : Nat, (-1 : Int) ^ k = if k % 2 = 0 then 1 else -1 := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      rw [Int.pow_succ, ih]
      have h : k%2=0 ∨ k%2=1 := by omega
      have hs : (k+1)%2 = (k%2+1)%2 := by omega
      rcases h with h|h <;> simp [h, hs]
  rw [hpow]
  unfold phaseSign
  have h : (n+1)%4=(n%4+1)%4 := by omega
  have h2 : n%2=(n%4)%2 := by omega
  have hr : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
  rcases hr with hr|hr|hr|hr <;> simp [hr,h,h2]

theorem phaseSign_eq (n : Nat) : phaseSign n = (-1 : Int) ^ tri n := by
  induction n with
  | zero => decide
  | succ n ih => rw [phaseSign_step, ih, tri, Int.pow_add]

theorem cos_sin_split (r d e : Nat) (he : e < 2) :
    (if (r+d)%2 = e then phaseSign r else 0) =
      (if d%2 = e then cs r else sn r) := by
  unfold phaseSign cs sn
  have hr : r % 4 = 0 ∨ r % 4 = 1 ∨ r % 4 = 2 ∨ r % 4 = 3 := by omega
  have hd : d % 2 = 0 ∨ d % 2 = 1 := by omega
  have he' : e=0 ∨ e=1 := by omega
  have hp : (r+d)%2 = (r%4+d%2)%2 := by omega
  rcases hr with hr|hr|hr|hr <;> rcases hd with hd|hd <;> rcases he' with he'|he' <;>
    simp [hr, hd, he', hp]

-- A maximal matching has an endpoint at every edge. Every nonisolated
-- unmatched vertex therefore belongs to the neighbor pool of the matching.
theorem maximal_matching_neighbor_cover (adj : α → α → Prop)
    (matched : α → Prop) (hmax : ∀ x y, adj x y → matched x ∨ matched y)
    (x : α) (hx : ∃ y, adj x y) :
    matched x ∨ ∃ y, adj x y ∧ matched y := by
  obtain ⟨y, hxy⟩ := hx
  rcases hmax x y hxy with hm | hm
  · exact Or.inl hm
  · exact Or.inr ⟨y,hxy,hm⟩

-- Cross-error absence for a single prospective vertex multiplies the
-- independent edge-survival factors; deterministic bookkeeping for the tilt.
def avoidance (xs : List Bool) : Bool := xs.all not

theorem avoidance_append (xs ys : List Bool) :
    avoidance (xs ++ ys) = (avoidance xs && avoidance ys) := by
  simp [avoidance, List.all_append]

#print axioms target_product
#print axioms prod_const_int
#print axioms skew_internal_pairs
#print axioms phaseSign_step
#print axioms phaseSign_eq
#print axioms cos_sin_split
#print axioms maximal_matching_neighbor_cover
#print axioms avoidance_append

end RobustModules55

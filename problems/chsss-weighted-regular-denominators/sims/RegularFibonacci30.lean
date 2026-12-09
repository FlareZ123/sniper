import Std

namespace RegularFibonacci30

-- V n has n+1 vertices.  A new vertex is None, old vertices are Some.
def V : Nat → Type
  | 0 => Unit
  | n+1 => Option (V n)

-- Exhaustive, duplicate-free list of the recursively defined vertices.
def vertices : (n : Nat) → List (V n)
  | 0 => [()]
  | n+1 => none :: (vertices n).map some

theorem vertices_length (n : Nat) : (vertices n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ((none : Option (V n)) :: (vertices n).map some).length = n+1+1
    rw [List.length_cons,List.length_map,ih]

theorem vertices_complete (n : Nat) (u : V n) : u ∈ vertices n := by
  induction n with
  | zero => cases u; exact List.mem_cons_self
  | succ n ih =>
    change Option (V n) at u
    cases u with
    | none => exact List.mem_cons_self
    | some u => exact List.mem_cons_of_mem none (List.mem_map_of_mem (ih u))

theorem vertices_nodup (n : Nat) : (vertices n).Nodup := by
  induction n with
  | zero =>
    change ([()] : List Unit).Nodup
    simp
  | succ n ih =>
    change ((none : Option (V n)) :: (vertices n).map some).Nodup
    rw [List.nodup_cons]
    constructor
    · intro h
      rcases List.mem_map.mp h with ⟨u,_,hu⟩
      contradiction
    · exact List.Pairwise.map some (fun _ _ h he => h (Option.some.inj he)) ih

def p : Nat → Nat
  | 0 => 1
  | n+1 => match n with
    | 0 => 1
    | j+1 => p (j+1) + p j

def q (n : Nat) : Nat := p (n+1)

theorem p_succ (n : Nat) : p (n+1) = q n := rfl

theorem q_succ (n : Nat) : q (n+1) = q n + p n := by
  rfl

theorem p_pos : (n : Nat) → 0 < p n
  | 0 => by decide
  | 1 => by decide
  | j+2 => by
    have h := p_pos (j+1)
    rw [show p (j+2) = p (j+1) + p j from rfl]
    omega

theorem q_pos (n : Nat) : 0 < q n := p_pos (n+1)

theorem coprime (n : Nat) : Nat.gcd (p n) (q n) = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [p_succ, q_succ, Nat.add_comm (q n) (p n), Nat.gcd_add_self_right, Nat.gcd_comm, ih]

-- Complement of the block-diagonal adjacency matrix with a singleton edge.
def adj : (n : Nat) → V n → V n → Bool
  | 0, _, _ => true
  | n+1, none, none => false
  | n+1, none, some _ => true
  | n+1, some _, none => true
  | n+1, some u, some v => !(adj n u v)

def w : (n : Nat) → V n → Int
  | 0, _ => 1
  | n+1, none => Int.ofNat (p n)
  | n+1, some u => w n u

def sm : (n : Nat) → (V n → Int) → Int
  | 0, f => f ()
  | n+1, f => f none + sm n (fun v => f (some v))

def ev (n : Nat) (f : V n → Int) (u : V n) : Int :=
  sm n (fun v => if adj n u v then f v else 0)

theorem symm (n : Nat) (u v : V n) : adj n u v = adj n v u := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Option (V n) at u v
    cases u <;> cases v <;> simp only [adj]
    rw [ih]

theorem sm_add (n : Nat) (f g : V n → Int) :
    sm n (fun v => f v + g v) = sm n f + sm n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sm, ih]
    omega

theorem sm_mul (n : Nat) (a : Int) (f : V n → Int) :
    sm n (fun v => a * f v) = a * sm n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sm, ih, Int.mul_add]

theorem ev_new (n : Nat) (f : V (n+1) → Int) :
    ev (n+1) f none = sm n (fun v => f (some v)) := by
  simp [ev, sm, adj]

theorem ev_old (n : Nat) (f : V (n+1) → Int) (u : V n) :
    ev (n+1) f (some u) = f none + sm n (fun v => f (some v)) - ev n (fun v => f (some v)) u := by
  have heq : (fun v : V n => (if !(adj n u v) then f (some v) else 0) + (if adj n u v then f (some v) else 0)) = (fun v => f (some v)) := by
    funext v
    cases h : adj n u v <;> simp [h]
  have h := sm_add n (fun v => if !(adj n u v) then f (some v) else 0) (fun v => if adj n u v then f (some v) else 0)
  rw [heq] at h
  change f none + sm n (fun v => if !(adj n u v) then f (some v) else 0) =
    f none + sm n (fun v => f (some v)) - sm n (fun v => if adj n u v then f (some v) else 0)
  omega

theorem w_pos (n : Nat) (u : V n) : 0 < w n u := by
  induction n with
  | zero => change (0 : Int) < 1; decide
  | succ n ih =>
    change Option (V n) at u
    cases u with
    | none =>
      have h := p_pos n
      change 0 < (p n : Int)
      omega
    | some u => exact ih u

theorem w_sum (n : Nat) : sm n (w n) = Int.ofNat (q n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [sm, w, ih, q_succ]
    change (p n : Int) + (q n : Int) = (↑(q n + p n) : Int)
    omega

theorem regular (n : Nat) (u : V n) : ev n (w n) u = Int.ofNat (p n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Option (V n) at u
    cases u with
    | none => rw [ev_new]; exact w_sum n
    | some u =>
      rw [ev_old]
      change Int.ofNat (p n) + sm n (w n) - ev n (w n) u = Int.ofNat (p (n+1))
      rw [w_sum, ih, p_succ]
      omega

-- Sum a pointwise equality after scalar multiplication.
theorem constant_output (n : Nat) (f : V n → Int) (c : Int)
    (h : ∀ u, ev n f u = c) : ∀ u, Int.ofNat (p n) * f u = c * w n u := by
  induction n generalizing c with
  | zero =>
    intro u
    cases u
    have hu := h ()
    simp [ev,sm,adj] at hu
    simp [p,w,hu]
  | succ n ih =>
    let g : V n → Int := fun v => f (some v)
    have hs : sm n g = c := by
      have hn := h none
      rw [ev_new] at hn
      exact hn
    have hc : ∀ u, ev n g u = f none := by
      intro u
      have hu := h (some u)
      rw [ev_old] at hu
      change f none + sm n g - ev n g u = c at hu
      omega
    have hg := ih g (f none) hc
    have hfun : (fun v => Int.ofNat (p n) * g v) = (fun v => f none * w n v) := funext hg
    have hsum : Int.ofNat (p n) * c = f none * Int.ofNat (q n) := by
      have hh := congrArg (sm n) hfun
      rw [sm_mul,sm_mul,hs,w_sum] at hh
      exact hh
    intro u
    change Option (V n) at u
    cases u with
    | none =>
      rw [p_succ]
      change Int.ofNat (q n) * f none = c * Int.ofNat (p n)
      simpa only [Int.mul_comm] using hsum.symm
    | some u =>
      rw [p_succ]
      change Int.ofNat (q n) * g u = c * w n u
      have he : Int.ofNat (p n) * (Int.ofNat (q n) * g u) = Int.ofNat (p n) * (c * w n u) := by
        calc
          _ = Int.ofNat (q n) * (Int.ofNat (p n) * g u) := Int.mul_left_comm ..
          _ = Int.ofNat (q n) * (f none * w n u) := by rw [hg]
          _ = (f none * Int.ofNat (q n)) * w n u := by rw [Int.mul_assoc, Int.mul_left_comm (f none)]
          _ = _ := by rw [← hsum, Int.mul_assoc]
      have hz : Int.ofNat (p n) * (Int.ofNat (q n) * g u - c * w n u) = 0 := by
        rw [Int.mul_sub, he, Int.sub_self]
      have hp : Int.ofNat (p n) ≠ 0 := by
        have h := p_pos n
        change (p n : Int) ≠ 0
        omega
      rcases Int.mul_eq_zero.mp hz with hbad | hgood
      · contradiction
      · omega

theorem kernel_zero (n : Nat) (f : V n → Int) (h : ∀ u, ev n f u = 0) : ∀ u, f u = 0 := by
  intro u
  have hh := constant_output n f 0 h u
  rw [Int.zero_mul] at hh
  rcases Int.mul_eq_zero.mp hh with hp | hf
  · have h := p_pos n
    change (p n : Int) = 0 at hp
    omega
  · exact hf

theorem q_monotone (n : Nat) : q n ≤ q (n+1) := by rw [q_succ]; omega

theorem double_growth (n : Nat) : 2 * q n ≤ q (n+2) := by
  rw [show q (n+2) = q (n+1) + p (n+1) from q_succ (n+1), p_succ]
  have h := q_monotone n
  omega

theorem exponential (m : Nat) : 2^m ≤ q (2*m) := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [Nat.pow_succ, show 2*(m+1)=2*m+2 by omega, Nat.mul_comm (2^m) 2]
    exact Nat.le_trans (Nat.mul_le_mul_left 2 ih) (double_growth (2*m))

#print axioms vertices_length
#print axioms vertices_complete
#print axioms vertices_nodup
#print axioms coprime
#print axioms symm
#print axioms w_pos
#print axioms w_sum
#print axioms regular
#print axioms kernel_zero
#print axioms exponential

end RegularFibonacci30

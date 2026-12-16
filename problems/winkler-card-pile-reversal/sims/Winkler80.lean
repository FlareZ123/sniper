import Std
namespace Winkler80

abbrev Pile := Nat × Nat
abbrev Board := List Pile

def pair (a b : Nat) : Pile := (min a b, max a b)
def ib (a b : Nat) : Int := if b < a then 1 else 0

theorem ib_nonneg (a b : Nat) : 0 ≤ ib a b := by unfold ib; split <;> omega
theorem ib_le (a b : Nat) : ib a b ≤ 1 := by unfold ib; split <;> omega
theorem ib_same (a : Nat) : ib a a = 0 := by simp [ib]
theorem pair_eq (a b : Nat) : pair a b = (a,b) ∨ pair a b = (b,a) := by
  by_cases h : a ≤ b
  · left; simp [pair, Nat.min_eq_left h, Nat.max_eq_right h]
  · right; have hh : b ≤ a := by omega
    simp [pair, Nat.min_eq_right hh, Nat.max_eq_left hh]

def cross (p q : Pile) : Int := ib p.1 q.1 + ib p.1 q.2 + ib p.2 q.1 + ib p.2 q.2

theorem cross_left (a b : Nat) (q : Pile) : cross (pair a b) q = cross (a,b) q := by
  rcases pair_eq a b with h | h <;> rw [h] <;> simp only [cross] <;> omega

theorem cross_right (p : Pile) (a b : Nat) : cross p (pair a b) = cross p (a,b) := by
  rcases pair_eq a b with h | h <;> rw [h] <;> simp only [cross] <;> omega

def row (p : Pile) : Board → Int
  | [] => 0
  | q::r => cross p q + row p r

def invs : Board → Int
  | [] => 0
  | p::r => row p r + invs r

-- A correct pile contains two copies of its destination label.
def hit (k : Nat) (p : Pile) : Int := if p.1 = k ∧ p.2 = k then 1 else 0

def exitHit (k : Nat) (p q : Pile) : Int := if hit k p = 1 ∧ hit k q = 0 then 1 else 0

theorem hit_bounds (k : Nat) (p : Pile) : 0 ≤ hit k p ∧ hit k p ≤ 1 := by
  unfold hit; split <;> omega

theorem hit_pair (k a b : Nat) : hit k (pair a b) = hit k (a,b) := by
  rcases pair_eq a b with h | h
  · rw [h]
  · rw [h]; simp [hit, and_comm]

theorem exit_nonneg (k : Nat) (p q : Pile) : 0 ≤ exitHit k p q := by unfold exitHit; split <;> omega

theorem exit_same (k : Nat) (p : Pile) : exitHit k p p = 0 := by
  unfold exitHit; split <;> omega

theorem exit_pair (k a b c d : Nat) : exitHit k (pair a b) (pair c d) = exitHit k (a,b) (c,d) := by
  simp [exitHit, hit_pair]

def enter (k : Nat) (p q : Pile) : Int := if hit k p = 0 ∧ hit k q = 1 then 1 else 0

theorem hit_change (k : Nat) (p q : Pile) : hit k q - hit k p + exitHit k p q = enter k p q := by
  unfold enter exitHit hit
  split <;> split <;> simp_all <;> omega

-- Strict inversion loss plus number of new correct homogeneous piles <= 3.
-- For the left pile, its contribution is zero or negative if it becomes correct.
theorem left_bound (k x y z : Nat) :
    ib z y - ib z x + hit k (y,z) - hit k (x,z) + exitHit k (x,z) (y,z) ≤ 1 := by
  have h := hit_change k (x,z) (y,z)
  have h1 := ib_le z y; have h2 := ib_nonneg z x
  have h3 : ib z y - ib z x + enter k (x,z) (y,z) ≤ 1 := by
    unfold enter
    split
    · rename_i henter
      have hz : y = z := by
        have hh := henter.2
        unfold hit at hh; split at hh <;> omega
      subst z; rw [ib_same]; omega
    · omega
  omega

theorem right_bound (k x y w : Nat) :
    ib x w - ib y w + hit k (x,w) - hit k (y,w) + exitHit k (y,w) (x,w) ≤ 1 := by
  have h := hit_change k (y,w) (x,w)
  have h1 := ib_le x w; have h2 := ib_nonneg y w
  have h3 : ib x w - ib y w + enter k (y,w) (x,w) ≤ 1 := by
    unfold enter
    split
    · rename_i henter
      have hw : x = w := by
        have hh := henter.2
        unfold hit at hh; split at hh <;> omega
      subst w; rw [ib_same]; omega
    · omega
  omega

inductive Move : Board → Board → Prop
  | head (x z y w : Nat) (r : Board) (h : x ≠ y) :
      Move (pair x z :: pair y w :: r) (pair y z :: pair x w :: r)
  | tail (p : Pile) {s t : Board} : Move s t → Move (p::s) (p::t)

theorem row_move (p : Pile) {s t : Board} (h : Move s t) : row p s = row p t := by
  induction h with
  | head x z y w r h => simp only [row,cross_right]; simp only [cross]; omega
  | tail q h ih => simp [row,ih]

theorem row_swap (x z y w : Nat) (r : Board) :
    row (pair x z) r + row (pair y w) r = row (pair y z) r + row (pair x w) r := by
  induction r with
  | nil => simp [row]
  | cons p r ih => simp only [row,cross_left]; simp only [cross]; omega

def hits (i : Nat) : Board → Int
  | [] => 0
  | p::r => hit (i+1) p + hits (i+1) r

def exits (i : Nat) : Board → Board → Int
  | p::r,q::s => exitHit (i+1) p q + exits (i+1) r s
  | _,_ => 0

theorem exits_nonneg (i : Nat) (s t : Board) : 0 ≤ exits i s t := by
  induction s generalizing i t with
  | nil => simp [exits]
  | cons p r ih =>
    cases t with
    | nil => simp [exits]
    | cons q u => have h1 := exit_nonneg (i+1) p q; have h2 := ih (i+1) u; simp only [exits]; omega

theorem exits_self (i : Nat) (s : Board) : exits i s s = 0 := by
  induction s generalizing i with
  | nil => simp [exits]
  | cons p r ih => simp [exits,exit_same,ih]

def energy (i : Nat) (s : Board) : Int := invs s - hits i s

theorem head_energy (i x z y w : Nat) (r : Board) :
    energy i (pair x z :: pair y w :: r) - energy i (pair y z :: pair x w :: r) +
      exits i (pair x z :: pair y w :: r) (pair y z :: pair x w :: r) ≤ 3 := by
  have hrow := row_swap x z y w r
  have h1 := left_bound (i+1) x y z
  have h2 := right_bound (i+1+1) x y w
  have h3 := ib_le x y; have h4 := ib_nonneg y x
  simp only [energy,invs,row,hits,exits,hit_pair,exit_pair,cross_left,cross_right,exits_self]
  simp only [cross]
  omega

theorem move_energy (i : Nat) {s t : Board} (h : Move s t) :
    energy i s - energy i t + exits i s t ≤ 3 := by
  induction h generalizing i with
  | head x z y w r h => exact head_energy i x z y w r
  | tail p h ih =>
    have he := row_move p h
    have hh := ih (i+1)
    simp only [energy,invs,hits,exits,exit_same] at *; omega

theorem move_bound (i : Nat) {s t : Board} (h : Move s t) : energy i s - energy i t ≤ 3 := by
  have h1 := move_energy i h; have h2 := exits_nonneg i s t; omega

inductive Path : Nat → Board → Board → Prop
  | nil (s : Board) : Path 0 s s
  | cons {m : Nat} {s t u : Board} : Move s t → Path m t u → Path (m+1) s u

theorem path_bound (i m : Nat) {s t : Board} (h : Path m s t) : energy i s - energy i t ≤ 3*(m:Int) := by
  induction h with
  | nil => simp
  | cons h ht ih => have h1 := move_bound i h; omega

-- The zero-exit equality case preserves every pile that was already correct.
theorem move_length {s t : Board} (h : Move s t) : s.length = t.length := by
  induction h with
  | head => rfl
  | tail p h ih => simp [ih]

theorem no_exit_preserve (i k : Nat) (s t : Board) (hlen : s.length = t.length)
    (he : exits i s t = 0) (hs : s[k]? = some (i+k+1,i+k+1)) :
    t[k]? = some (i+k+1,i+k+1) := by
  induction k generalizing i s t with
  | zero =>
    cases s with
    | nil => simp at hs
    | cons p r =>
      cases t with
      | nil => simp at hlen
      | cons q u =>
        simp only [List.getElem?_cons_zero,Option.some.injEq,Nat.add_zero] at hs ⊢
        subst p
        have h1 := exit_nonneg (i+1) (i+1,i+1) q
        have h2 := exits_nonneg (i+1) r u
        simp only [exits] at he
        have h3 : exitHit (i+1) (i+1,i+1) q = 0 := by omega
        simp [exitHit,hit] at h3
        rcases q with ⟨a,b⟩
        simp_all
  | succ k ih =>
    cases s with
    | nil => simp at hs
    | cons p r =>
      cases t with
      | nil => simp at hlen
      | cons q u =>
        have h1 := exit_nonneg (i+1) p q
        have h2 := exits_nonneg (i+1) r u
        simp only [exits] at he
        have hz : exits (i+1) r u = 0 := by omega
        simp only [List.length_cons,Nat.succ.injEq] at hlen
        simp only [List.getElem?_cons_succ] at hs ⊢
        have ha : i+(k+1)+1 = (i+1)+k+1 := by omega
        rw [ha] at hs ⊢
        exact ih (i+1) r u hlen hz hs

def prefixSum : Nat → Board → Nat
  | 0,_ => 0
  | _+1,[] => 0
  | k+1,p::r => p.1+p.2+prefixSum k r

theorem pair_sum (a b : Nat) : (pair a b).1+(pair a b).2 = a+b := by
  rcases pair_eq a b with h | h <;> rw [h] <;> simp <;> omega

theorem pair_hom (a b c : Nat) (h : pair a b = (c,c)) : a=c ∧ b=c := by
  rcases pair_eq a b with h1 | h1 <;> rw [h1] at h <;> simp_all <;> omega

-- No move can cross the cut immediately to the left of a pile frozen at two equal cards.
theorem frozen_cut {s t : Board} (h : Move s t) (k c : Nat)
    (hs : s[k]? = some (c,c)) (ht : t[k]? = some (c,c)) :
    prefixSum k s = prefixSum k t := by
  induction h generalizing k with
  | head x z y w r hxy =>
    cases k with
    | zero => rfl
    | succ k =>
      cases k with
      | zero =>
        simp only [List.getElem?_cons_succ,List.getElem?_cons_zero,Option.some.injEq] at hs ht
        have ha := pair_hom _ _ _ hs; have hb := pair_hom _ _ _ ht
        omega
      | succ k => simp only [prefixSum]; have ha := pair_sum x z; have hb := pair_sum y w; have hc := pair_sum y z; have hd := pair_sum x w; omega
  | tail p h ih =>
    cases k with
    | zero => rfl
    | succ k => simp only [List.getElem?_cons_succ] at hs ht; simp [prefixSum, ih k hs ht]

theorem tight_path_frozen (i m k : Nat) {s t : Board} (h : Path m s t)
    (he : energy i s - energy i t = 3*(m:Int))
    (hs : s[k]? = some (i+k+1,i+k+1)) :
    t[k]? = some (i+k+1,i+k+1) ∧ prefixSum k s = prefixSum k t := by
  induction h with
  | nil => exact ⟨hs,rfl⟩
  | @cons m s v t hm hp ih =>
    have h1 := move_energy i hm
    have h2 := exits_nonneg i s v
    have h3 := path_bound i m hp
    have hz : exits i s v = 0 := by omega
    have hv := no_exit_preserve i k s v (move_length hm) hz hs
    have hc := frozen_cut hm k (i+k+1) hs hv
    have hh : energy i v - energy i t = 3*(m:Int) := by omega
    have hrest := ih hh hv
    exact ⟨hrest.1, hc.trans hrest.2⟩

-- Literal endpoints, defined recursively to simplify the all-n proof.
def desc : Nat → Board
  | 0 => []
  | n+1 => (n+1,n+1)::desc n

def asc (i : Nat) : Nat → Board
  | 0 => []
  | n+1 => (i+1,i+1)::asc (i+1) n

def start := desc
def goal := asc 0

theorem row_desc (a n : Nat) (h : n < a) : row (a,a) (desc n) = 4*(n:Int) := by
  induction n with
  | zero => simp [desc,row]
  | succ n ih =>
    have ha : n+1 < a := h
    have hb : n < a := by omega
    simp [desc,row,cross,ib,ha,ih hb]; omega

theorem inv_desc (n : Nat) : invs (desc n) = 2*(n:Int)*((n:Int)-1) := by
  induction n with
  | zero => simp [desc,invs]
  | succ n ih =>
    have hr := row_desc (n+1) n (by omega)
    simp only [desc,invs,hr,ih,Int.natCast_succ]
    simp [Int.mul_sub,Int.add_mul,Int.mul_add,Int.mul_assoc]; omega

theorem row_asc (a i n : Nat) (h : a ≤ i+1) : row (a,a) (asc i n) = 0 := by
  induction n generalizing i with
  | zero => simp [asc,row]
  | succ n ih =>
    have ha : ¬ i+1 < a := by omega
    have hb : a ≤ i+1+1 := by omega
    simp [asc,row,cross,ib,ha,ih _ hb]

theorem inv_asc (i n : Nat) : invs (asc i n) = 0 := by
  induction n generalizing i with
  | zero => simp [asc,invs]
  | succ n ih => simp [asc,invs,row_asc,ih]

theorem hits_asc (i n : Nat) : hits i (asc i n) = (n:Int) := by
  induction n generalizing i with
  | zero => simp [asc,hits]
  | succ n ih => simp [asc,hits,hit,ih]; omega

theorem hits_desc (i n : Nat) : hits i (desc n) = if i < n ∧ (n-i)%2 = 1 then 1 else 0 := by
  induction n generalizing i with
  | zero => simp [desc,hits]
  | succ n ih =>
    simp only [desc,hits,hit,ih]
    split <;> split <;> split <;> omega

theorem desc_at (n k : Nat) (h : k<n) : (desc n)[k]? = some (n-k,n-k) := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    cases k with
    | zero => simp [desc]
    | succ k => simp only [desc,List.getElem?_cons_succ]; rw [ih k (by omega)]; congr 2 <;> omega

theorem cut_desc_asc (k n i : Nat) (hk : k>0) (h : i+2*k ≤ n) :
    prefixSum k (asc i n) < prefixSum k (desc n) := by
  induction k generalizing n i with
  | zero => omega
  | succ k ih =>
    cases n with
    | zero => omega
    | succ n =>
      simp only [asc,desc,prefixSum]
      by_cases hzero : k=0
      · subst k; simp [prefixSum]; omega
      · have ht := ih n (i+1) (by omega) (by omega)
        omega

-- Full all-n source lower bound (n>=2), including the initially correct middle
-- pile of odd n. Equality in the weaker static bound would freeze that pile and
-- hence the cut, contrary to the distinct endpoint sums.
theorem all_n_lower (n m : Nat) (hn : 2≤n) (h : Path m (start n) (goal n)) :
    2*(n:Int)*((n:Int)-1)+(n:Int) ≤ 3*(m:Int) := by
  have hb := path_bound 0 m h
  unfold start goal at h hb
  simp only [energy,inv_desc,inv_asc,hits_asc,hits_desc] at hb
  by_cases heven : n%2=0
  · simp [heven] at hb; omega
  · have hodd : n%2=1 := by omega
    have hpos : 0<n := by omega
    simp [hodd,hpos] at hb
    apply Classical.byContradiction
    intro hbad
    have he : energy 0 (desc n) - energy 0 (asc 0 n) = 3*(m:Int) := by
      simp [energy,inv_desc,inv_asc,hits_asc,hits_desc,hodd,hpos]; omega
    let k := n/2
    have hk : k>0 := by dsimp [k]; omega
    have hnk : n=2*k+1 := by dsimp [k]; omega
    have ha := desc_at n k (by omega)
    have hlabel : n-k = 0+k+1 := by omega
    rw [hlabel] at ha
    have hfreeze := tight_path_frozen 0 m k h he ha
    have hstrict := cut_desc_asc k n 0 hk (by omega)
    omega

-- An arbitrary genuine boundary swap; the certificate convention chooses the
-- high left card and the low right card, which need only be unequal.
def replayStep : Nat → Board → Option Board
  | 0,(a,b)::(c,d)::r => if a≤b ∧ c≤d ∧ b≠c then some (pair c a::pair b d::r) else none
  | j+1,p::r => (replayStep j r).map (fun s => p::s)
  | _,_ => none

theorem replayStep_sound (j : Nat) (s t : Board) (h : replayStep j s = some t) : Move s t := by
  induction j generalizing s t with
  | zero =>
    cases s with
    | nil => simp [replayStep] at h
    | cons p r =>
      cases r with
      | nil => simp [replayStep] at h
      | cons q r =>
        rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
        simp only [replayStep] at h
        split at h
        · rename_i hp
          injection h with ht; subst t
          have hm := Move.head b a c d r hp.2.2
          simp [pair,Nat.min_eq_right hp.1,Nat.max_eq_left hp.1,Nat.min_eq_left hp.2.1,Nat.max_eq_right hp.2.1] at hm
          simpa [pair] using hm
        · contradiction
  | succ j ih =>
    cases s with
    | nil => simp [replayStep] at h
    | cons p r =>
      cases he : replayStep j r with
      | none => simp [replayStep,he] at h
      | some u => simp only [replayStep,he,Option.map_some,Option.some.injEq] at h; subst t; exact Move.tail p (ih r u he)

def replay : List Nat → Board → Option Board
  | [],s => some s
  | j::js,s => if j=0 then none else (replayStep (j-1) s).bind (replay js)

theorem replay_sound (js : List Nat) (s t : Board) (h : replay js s = some t) : Path js.length s t := by
  induction js generalizing s t with
  | nil => simp [replay] at h; subst t; exact Path.nil s
  | cons j js ih =>
    simp only [replay] at h; split at h
    · contradiction
    cases he : replayStep (j-1) s with
    | none => simp [he] at h
    | some u => simp only [he,Option.bind_some] at h; exact Path.cons (replayStep_sound _ _ _ he) (ih _ _ h)

def Optimum (n m : Nat) : Prop := Path m (start n) (goal n) ∧ ∀ t, Path t (start n) (goal n) → m≤t

#print axioms move_energy
#print axioms tight_path_frozen
#print axioms all_n_lower
#print axioms replay_sound

set_option maxHeartbeats 0
set_option maxRecDepth 8192

def moves24 : List Nat :=
  [2, 1, 3, 2, 4, 3, 5, 4, 7, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17,
   16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 22, 23, 1, 2, 3, 2, 1, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9,
   11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 18, 17, 19, 18, 16, 15,
   17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1, 3, 2, 20, 19,
   21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3,
   5, 4, 2, 1, 3, 2, 1, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 13, 14, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20,
   19, 21, 20, 13, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 10, 9, 11, 10, 12, 11, 13, 12, 15, 14, 13, 14, 6, 5, 7, 6,
   8, 7, 9, 8, 10, 9, 11, 10, 9, 12, 11, 13, 12, 15, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 6, 5,
   7, 6, 8, 7, 8, 9, 10, 9, 11, 10, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 16, 15, 17, 16, 14, 13,
   15, 14, 12, 11, 13, 12, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 8, 7, 9, 8, 7, 6, 5, 6, 7, 4,
   3, 5, 4, 14, 13, 15, 14, 12, 11, 13, 12, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 11, 10, 9, 10, 8,
   7, 9, 8, 18, 17, 19, 18, 17, 16, 15, 16, 14, 13, 15, 14, 11, 12, 11, 13, 12, 10, 9, 11, 10]
theorem replay24 : replay moves24 (start 24) = some (goal 24) := by decide

theorem optimum24 : Optimum 24 376 := by
  constructor
  · have h := replay_sound moves24 (start 24) (goal 24) replay24
    rw [show moves24.length = 376 by decide] at h
    exact h
  · intro t h
    have hb := all_n_lower 24 t (by decide) h
    change 1128 ≤ 3*(t:Int) at hb
    omega

#print axioms optimum24

def moves26 : List Nat :=
  [24, 23, 25, 24, 22, 21, 23, 22, 21, 20, 19, 20, 17, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11,
   10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1, 3, 2, 24, 23, 25, 24, 21, 22, 21, 23, 22, 20, 19, 21, 20, 18, 17,
   19, 18, 16, 15, 17, 16, 15, 14, 13, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1,
   3, 2, 5, 4, 3, 4, 6, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 15, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17,
   19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 5, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14,
   13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 4, 3, 5, 4, 7, 6, 5, 6, 8,
   9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 16, 15,
   17, 16, 13, 14, 15, 14, 13, 12, 11, 13, 12, 10, 9, 11, 10, 7, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 12, 11, 13, 12,
   14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 19, 20, 21, 20, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16,
   19, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 13, 14, 15, 14, 16, 15, 17,
   16, 18, 17, 19, 18, 8, 7, 9, 8, 10, 9, 11, 10, 13, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19,
   21, 20, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3,
   5, 4, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7,
   9, 8, 12, 11, 13, 12, 9, 10, 11, 10, 14, 13, 15, 14, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16]
theorem replay26 : replay moves26 (start 26) = some (goal 26) := by decide

theorem optimum26 : Optimum 26 442 := by
  constructor
  · have h := replay_sound moves26 (start 26) (goal 26) replay26
    rw [show moves26.length = 442 by decide] at h
    exact h
  · intro t h
    have hb := all_n_lower 26 t (by decide) h
    change 1326 ≤ 3*(t:Int) at hb
    omega

#print axioms optimum26

def moves28 : List Nat :=
  [27, 26, 25, 27, 26, 24, 23, 25, 24, 22, 21, 23, 22, 23, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 13,
   12, 11, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1, 3, 2, 26, 25, 27, 26, 24, 25, 24, 23, 22, 21,
   23, 22, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5,
   7, 6, 4, 3, 5, 4, 1, 2, 3, 2, 5, 6, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15,
   17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 26, 25, 27, 26, 5, 4, 3, 5, 4, 6, 5, 7, 6, 8,
   7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24,
   23, 25, 24, 26, 25, 27, 26, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 13, 12, 11, 12, 13, 10, 9, 11, 10,
   8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 22, 21, 23, 22, 21, 20, 19, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14,
   12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14,
   12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 14, 13, 15, 14, 15, 16, 17, 16, 18, 17, 19, 18, 21, 20, 19, 21,
   20, 22, 21, 23, 22, 24, 23, 25, 24, 22, 21, 23, 22, 21, 20, 19, 20, 18, 17, 19, 18, 15, 16, 15, 17, 16, 12, 11, 13, 12, 11, 10,
   9, 10, 11, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 14, 13, 15, 14, 12, 11, 13, 12, 10,
   9, 11, 10, 8, 7, 9, 8, 18, 17, 19, 18, 21, 20, 19, 21, 20, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22,
   24, 23, 25, 24, 22, 21, 23, 22, 20, 19, 21, 20, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 12, 11, 13, 12,
   14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8,
   12, 11, 13, 12, 14, 13, 15, 14, 15, 16, 17, 16, 18, 17, 19, 18, 10, 9, 11, 10, 12, 11, 13, 12, 15, 14, 13, 15, 14, 16, 15, 17,
   16, 17]
theorem replay28 : replay moves28 (start 28) = some (goal 28) := by decide

theorem optimum28 : Optimum 28 514 := by
  constructor
  · have h := replay_sound moves28 (start 28) (goal 28) replay28
    rw [show moves28.length = 514 by decide] at h
    exact h
  · intro t h
    have hb := all_n_lower 28 t (by decide) h
    change 1540 ≤ 3*(t:Int) at hb
    omega

#print axioms optimum28

def moves30 : List Nat :=
  [2, 1, 3, 2, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 11, 14, 13, 15, 14, 16, 15, 17,
   16, 18, 17, 19, 18, 20, 19, 21, 20, 23, 22, 21, 22, 23, 25, 24, 23, 25, 24, 26, 25, 27, 26, 28, 27, 29, 28, 2, 1, 3, 2, 4,
   3, 5, 4, 3, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 10, 11, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18,
   20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 26, 25, 27, 26, 28, 27, 29, 28, 4, 5, 4, 3, 6, 5, 7, 6, 8, 7, 9, 8,
   10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 13, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25,
   24, 26, 25, 27, 26, 2, 1, 3, 2, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 9, 12, 11, 12, 13, 14, 13,
   15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 26, 25, 27, 26, 20, 19, 21, 20, 18, 17,
   19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 11, 10, 9, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1,
   3, 2, 22, 21, 23, 22, 20, 19, 21, 20, 19, 18, 17, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7,
   9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1, 3, 2, 19, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10,
   9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 7, 4, 3, 5, 4, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18,
   21, 20, 19, 20, 21, 22, 21, 23, 22, 24, 23, 25, 24, 23, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21,
   22, 23, 10, 9, 11, 10, 8, 9, 8, 7, 6, 5, 7, 6, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 12, 11,
   13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17,
   19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21,
   23, 22, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 10, 9,
   11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 12, 11,
   13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 5, 6, 7, 6, 12, 11, 13, 12, 14, 13, 15, 14, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11,
   13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18]
theorem replay30 : replay moves30 (start 30) = some (goal 30) := by decide

theorem optimum30 : Optimum 30 590 := by
  constructor
  · have h := replay_sound moves30 (start 30) (goal 30) replay30
    rw [show moves30.length = 590 by decide] at h
    exact h
  · intro t h
    have hb := all_n_lower 30 t (by decide) h
    change 1770 ≤ 3*(t:Int) at hb
    omega

#print axioms optimum30

end Winkler80

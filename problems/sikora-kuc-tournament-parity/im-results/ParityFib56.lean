import Std

namespace ParityFib56

-- A selected subset is listed in its original linear order. The tournament
-- has the forward arc on pairs of equal colours and the backward arc on
-- pairs of different colours. The indegree at pre ++ c :: post is exact.
def degree (pre : List Bool) (c : Bool) (post : List Bool) : Nat :=
  pre.count c + post.count (!c)

theorem count_partition (l : List Bool) :
    l.count true + l.count false = l.length := by
  induction l with
  | nil => simp
  | cons c cs ih => cases c <;> simp <;> omega

theorem adjacent_odd (pre post : List Bool) (c d : Bool)
    (h : (pre.length + 2 + post.length) % 2 = 1) :
    degree pre c (d :: post) % 2 = degree (pre ++ [c]) d post % 2 ↔ c ≠ d := by
  have hp := count_partition pre
  have hs := count_partition post
  cases c <;> cases d <;> simp [degree, List.count_append] <;> omega

theorem adjacent_even (pre post : List Bool) (c d : Bool)
    (h : (pre.length + 2 + post.length) % 2 = 0) :
    degree pre c (d :: post) % 2 ≠ degree (pre ++ [c]) d post % 2 := by
  have hp := count_partition pre
  have hs := count_partition post
  cases c <;> cases d <;> simp [degree, List.count_append] <;> omega

def adjacent {α : Type} (r : α → α → Prop) : List α → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => r a b ∧ adjacent r (b :: xs)

def parityList (pre : List Bool) : List Bool → List Nat
  | [] => []
  | c :: cs => degree pre c cs % 2 :: parityList (pre ++ [c]) cs

theorem odd_uniform_iff_alternating (pre w : List Bool)
    (h : (pre.length + w.length) % 2 = 1) :
    adjacent Eq (parityList pre w) ↔ adjacent Ne w := by
  induction w generalizing pre with
  | nil => simp [parityList, adjacent]
  | cons c cs ih =>
    cases cs with
    | nil => simp [parityList, adjacent]
    | cons d ds =>
      have hh : (pre.length + 2 + ds.length) % 2 = 1 := by
        simp only [List.length_cons] at h
        omega
      have ht : ((pre ++ [c]).length + (d :: ds).length) % 2 = 1 := by
        simp only [List.length_append, List.length_cons, List.length_nil]
        omega
      change (degree pre c (d :: ds) % 2 = degree (pre ++ [c]) d ds % 2 ∧
          adjacent Eq (parityList (pre ++ [c]) (d :: ds))) ↔
        (c ≠ d ∧ adjacent Ne (d :: ds))
      rw [adjacent_odd pre ds c d hh, ih (pre ++ [c]) ht]

theorem even_nonuniform (pre post : List Bool) (c d : Bool)
    (h : (pre.length + 2 + post.length) % 2 = 0) :
    ¬ adjacent Eq (parityList pre (c :: d :: post)) := by
  intro ha
  exact adjacent_even pre post c d h ha.1

-- Count all subsequences with multiplicities: every occurrence of a word in
-- this list corresponds to a distinct take/skip choice of original indices.
def subseqs (w : List Bool) : List (List Bool) :=
  match w with
  | [] => [[]]
  | c :: cs => subseqs cs ++ (subseqs cs).map (List.cons c)

def accepts (s t : Bool) : List Bool → Bool
  | [] => s == t
  | c :: cs => (s == c) && accepts (!s) t cs

def paths (s t : Bool) : List Bool → Nat
  | [] => if s == t then 1 else 0
  | c :: cs => paths s t cs + if s == c then paths (!s) t cs else 0

theorem path_count (s t : Bool) (w : List Bool) :
    (subseqs w).countP (accepts s t) = paths s t w := by
  induction w generalizing s t with
  | nil => cases s <;> cases t <;> rfl
  | cons c cs ih =>
    simp only [subseqs, List.countP_append, List.countP_map, paths, ih]
    congr 1
    cases s <;> cases c <;> simp [Function.comp_def, accepts, ih]

def follows (s : Bool) : List Bool → Prop
  | [] => True
  | c :: cs => s = c ∧ follows (!s) cs

theorem follows_nonempty (s c : Bool) (cs : List Bool) :
    follows s (c :: cs) ↔ s = c ∧ adjacent Ne (c :: cs) := by
  induction cs generalizing s c with
  | nil => simp [follows, adjacent]
  | cons d ds ih =>
    change (s = c ∧ follows (!s) (d :: ds)) ↔
      (s = c ∧ c ≠ d ∧ adjacent Ne (d :: ds))
    rw [ih (!s) d]
    cases s <;> cases c <;> cases d <;> simp

theorem accepts_iff (s t : Bool) (w : List Bool) :
    accepts s t w = true ↔ follows s w ∧ (w.length % 2 = 0 ↔ s = t) := by
  induction w generalizing s t with
  | nil => cases s <;> cases t <;> simp [accepts, follows]
  | cons c cs ih =>
    cases s <;> cases t <;> cases c <;>
      simp [accepts, follows, ih] <;> omega

theorem opposite_accepts (s c : Bool) (cs : List Bool) :
    accepts s (!s) (c :: cs) = true ↔
      (c :: cs).length % 2 = 1 ∧ s = c ∧ adjacent Ne (c :: cs) := by
  rw [accepts_iff, follows_nonempty]
  have hne : s ≠ !s := by cases s <;> decide
  simp only [hne, iff_false]
  constructor
  · rintro ⟨⟨hc,ha⟩,hp⟩
    exact ⟨by omega,hc,ha⟩
  · rintro ⟨hp,hc,ha⟩
    exact ⟨⟨hc,ha⟩,by omega⟩

def oddAlt (w : List Bool) : Bool := accepts true false w || accepts false true w

theorem oddAlt_iff (w : List Bool) :
    oddAlt w = true ↔ w.length % 2 = 1 ∧ adjacent Ne w := by
  cases w with
  | nil => simp [oddAlt, accepts]
  | cons c cs =>
    simp only [oddAlt, Bool.or_eq_true]
    rw [show accepts true false (c::cs) = true ↔ _ from opposite_accepts true c cs,
        show accepts false true (c::cs) = true ↔ _ from opposite_accepts false c cs]
    cases c <;> simp

theorem nonempty_uniform_iff (w : List Bool) (hn : w ≠ []) :
    adjacent Eq (parityList [] w) ↔ oddAlt w = true := by
  rw [oddAlt_iff]
  by_cases ho : w.length % 2 = 1
  · have h : (([] : List Bool).length + w.length) % 2 = 1 := by simpa using ho
    rw [odd_uniform_iff_alternating [] w h]
    simp [ho]
  · have he : w.length % 2 = 0 := by omega
    cases w with
    | nil => contradiction
    | cons c cs =>
      cases cs with
      | nil => simp at he
      | cons d ds =>
        have h : (([] : List Bool).length + 2 + ds.length) % 2 = 0 := by
          simp only [List.length_cons, List.length_nil] at he ⊢
          omega
        have hu := even_nonuniform [] ds c d h
        exact iff_of_false hu (fun hp => ho hp.1)

theorem disjoint_accepts (w : List Bool) :
    ¬ (accepts true false w = true ∧ accepts false true w = true) := by
  cases w with
  | nil => simp [accepts]
  | cons c cs => cases c <;> simp [accepts]

theorem count_or_disjoint {α : Type} (p q : α → Bool) (xs : List α)
    (h : ∀ x, ¬(p x = true ∧ q x = true)) :
    xs.countP (fun x => p x || q x) = xs.countP p + xs.countP q := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x
    cases hp : p x <;> cases hq : q x <;>
      simp [hp, hq, ih] at hx ⊢ <;> omega

theorem oddAlt_count (w : List Bool) :
    (subseqs w).countP oddAlt = paths true false w + paths false true w := by
  unfold oddAlt
  rw [count_or_disjoint _ _ _ disjoint_accepts, path_count, path_count]

def altWord (s : Bool) : Nat → List Bool
  | 0 => []
  | n + 1 => s :: altWord (!s) n

theorem paths_flip (s t : Bool) (w : List Bool) :
    paths (!s) (!t) (w.map (! ·)) = paths s t w := by
  induction w generalizing s t with
  | nil => cases s <;> cases t <;> rfl
  | cons c cs ih =>
    have h00 := ih false false
    have h01 := ih false true
    have h10 := ih true false
    have h11 := ih true true
    simp only [Bool.not_false, Bool.not_true] at h00 h01 h10 h11
    cases s <;> cases t <;> cases c <;> simp [paths, h00, h01, h10, h11]

theorem altWord_flip (s : Bool) (n : Nat) :
    (altWord s n).map (! ·) = altWord (!s) n := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih => simp [altWord, ih]

theorem altPaths_flip (s t first : Bool) (n : Nat) :
    paths (!s) (!t) (altWord (!first) n) = paths s t (altWord first n) := by
  rw [← altWord_flip, paths_flip]

def A (n : Nat) : Nat := paths true true (altWord true n)
def B (n : Nat) : Nat := paths true false (altWord true n)
def C (n : Nat) : Nat := paths false true (altWord true n)
def D (n : Nat) : Nat := paths false false (altWord true n)

theorem stepA (n : Nat) : A (n+1) = D n + B n := by
  change paths true true (altWord false n) + paths false true (altWord false n) = _
  rw [show paths true true (altWord false n) = D n from altPaths_flip false false true n,
      show paths false true (altWord false n) = B n from altPaths_flip true false true n]

theorem stepB (n : Nat) : B (n+1) = C n + A n := by
  change paths true false (altWord false n) + paths false false (altWord false n) = _
  rw [show paths true false (altWord false n) = C n from altPaths_flip false true true n,
      show paths false false (altWord false n) = A n from altPaths_flip true true true n]

theorem stepC (n : Nat) : C (n+1) = B n := by
  change paths false true (altWord false n) = _
  exact altPaths_flip true false true n

theorem stepD (n : Nat) : D (n+1) = A n := by
  change paths false false (altWord false n) = _
  exact altPaths_flip true true true n

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib (n+1) + fib n

theorem fib_step (n : Nat) : fib (n+2) = fib (n+1) + fib n := rfl

theorem exact_formulas (r : Nat) :
    (A (2*r+1) = fib (2*r+1) ∧ B (2*r+1) = fib (2*r+2) ∧
     C (2*r+1) = fib (2*r) ∧ D (2*r+1) = fib (2*r+1)) ∧
    (A (2*r+2) = fib (2*r+3) ∧ B (2*r+2) = fib (2*r+2) ∧
     C (2*r+2) = fib (2*r+2) ∧ D (2*r+2) = fib (2*r+1)) := by
  induction r with
  | zero => decide
  | succ r ih =>
    obtain ⟨_, ⟨ha,hb,hc,hd⟩⟩ := ih
    have h3 : 2 * (r+1) + 1 = (2*r+2)+1 := by omega
    have h4 : 2 * (r+1) + 2 = ((2*r+2)+1)+1 := by omega
    have h5 : 2 * (r+1) + 3 = (((2*r+2)+1)+1)+1 := by omega
    have h2 : 2 * (r+1) = 2*r+2 := by omega
    have f3 : fib (2*r+3) = fib (2*r+2) + fib (2*r+1) := fib_step (2*r+1)
    have f4 : fib (2*r+2+1+1) = fib (2*r+3) + fib (2*r+2) := fib_step (2*r+2)
    have f5 : fib (2*r+2+1+1+1) = fib (2*r+2+1+1) + fib (2*r+3) := fib_step (2*r+3)
    have a3 : A (2*r+2+1) = fib (2*r+3) := by rw [stepA,hd,hb,f3]; omega
    have b3 : B (2*r+2+1) = fib (2*r+2+1+1) := by rw [stepB,hc,ha,f4]; omega
    have c3 : C (2*r+2+1) = fib (2*r+2) := by rw [stepC,hb]
    have d3 : D (2*r+2+1) = fib (2*r+3) := by rw [stepD,ha]
    rw [h3,h4,h5,h2]
    refine ⟨⟨a3,b3,c3,d3⟩, ?_⟩
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [stepA,d3,b3,f5]; omega
    · rw [stepB,c3,a3,f4]; omega
    · rw [stepC,b3]
    · rw [stepD,a3]

-- The empty set is added separately. These two equalities enumerate all
-- nonempty odd equal-parity subtournaments in the switched linear order.
theorem odd_count_odd_n (r : Nat) :
    (subseqs (altWord true (2*r+1))).countP oddAlt = fib (2*r+2) + fib (2*r) := by
  rw [oddAlt_count]
  change B (2*r+1) + C (2*r+1) = _
  rw [(exact_formulas r).1.2.1,(exact_formulas r).1.2.2.1]

theorem odd_count_even_n (r : Nat) :
    (subseqs (altWord true (2*r+2))).countP oddAlt = 2 * fib (2*r+2) := by
  rw [oddAlt_count]
  change B (2*r+2) + C (2*r+2) = _
  rw [(exact_formulas r).2.2.1,(exact_formulas r).2.2.2.1]
  omega

#print axioms adjacent_odd
#print axioms adjacent_even
#print axioms odd_uniform_iff_alternating
#print axioms even_nonuniform
#print axioms oddAlt_iff
#print axioms nonempty_uniform_iff
#print axioms path_count
#print axioms oddAlt_count
#print axioms exact_formulas
#print axioms odd_count_odd_n
#print axioms odd_count_even_n

end ParityFib56

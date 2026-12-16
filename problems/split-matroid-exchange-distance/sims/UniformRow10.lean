import Std

namespace UniformRow10

/-- Indicator for nested supports: empty, A, and A union B. -/
def wt (t : Fin 3) (a b : Bool) : Bool :=
  if t.val = 0 then false else if t.val = 1 then a else a || b

def ind (b : Bool) : Int := if b then 1 else 0

/-- For nested 0/1 supports any transposition lowers the potential by at most one. -/
theorem nested_swap_drop : ∀ (p q : Fin 3) (aA aB bA bB : Bool),
    ind (wt p aA aB) + ind (wt q bA bB) ≤
    ind (wt p bA bB) + ind (wt q aA aB) + 1 := by
  decide +kernel

variable {α : Type} [DecidableEq α]

def repl (l : List α) (a b : α) : List α := b :: l.erase a

/-- A literal replacement changes the weighted membership count by the two indicators. -/
theorem count_repl (f : α → Bool) (l : List α) (a b : α) (ha : a ∈ l) :
    (l.countP f : Int) + ind (f b) = ((repl l a b).countP f : Int) + ind (f a) := by
  have h := (List.perm_cons_erase ha).countP_eq f
  simp only [List.countP_cons] at h
  simp only [repl, List.countP_cons, ind]
  split <;> split <;> simp_all <;> omega

/-- The two row cardinalities and absence conditions guarantee literal set exchange. -/
theorem repl_valid (l : List α) (a b : α) (hn : l.Nodup) (ha : a ∈ l) (hb : b ∉ l) :
    (repl l a b).Nodup ∧ (repl l a b).length = l.length := by
  have hne : b ≠ a := by intro h; exact hb (h ▸ ha)
  have hb' : b ∉ l.erase a := fun h => hb ((List.mem_erase_of_ne hne).mp h)
  constructor
  · exact List.nodup_cons.mpr ⟨hb', hn.erase a⟩
  · simp only [repl, List.length_cons, List.length_erase_of_mem ha]
    have hp : 0 < l.length := List.length_pos_of_mem ha
    omega

structure TaggedRow (α : Type) where
  kind : Fin 3
  labels : List α

def rowScore (A B : α → Bool) (row : TaggedRow α) : Int :=
  row.labels.countP (fun e => wt row.kind (A e) (B e))

def score (A B : α → Bool) (rows : List (TaggedRow α)) : Int :=
  (rows.map (rowScore A B)).sum

/-- Ordered rows, with fixed tags. Every legal exchange is an instance of this relation. -/
inductive Swap : List (TaggedRow α) → List (TaggedRow α) → Prop where
  | mk (pre mid post : List (TaggedRow α)) (p q : Fin 3) (l m : List α) (a b : α)
      (ha : a ∈ l) (hb : b ∈ m) (hba : b ∉ l) (hab : a ∉ m) :
      Swap (pre ++ ⟨p,l⟩ :: (mid ++ ⟨q,m⟩ :: post))
           (pre ++ ⟨p,repl l a b⟩ :: (mid ++ ⟨q,repl m b a⟩ :: post))

/-- Potential drop <=1 for every actual legal exchange, even when labels recur in other rows. -/
theorem swap_score (A B : α → Bool) {xs ys : List (TaggedRow α)} (h : Swap xs ys) :
    score A B xs ≤ score A B ys + 1 := by
  cases h with
  | mk pre mid post p q l m a b ha hb hba hab =>
    have hp := count_repl (fun e => wt p (A e) (B e)) l a b ha
    have hq := count_repl (fun e => wt q (A e) (B e)) m b a hb
    have h := nested_swap_drop p q (A a) (B a) (A b) (B b)
    simp only [score, List.map_append, List.map_cons, List.sum_append, List.sum_cons, rowScore]
    omega

inductive Path : Nat → List (TaggedRow α) → List (TaggedRow α) → Prop where
  | nil (s) : Path 0 s s
  | cons {n s t u} : Swap s t → Path n t u → Path (n+1) s u

theorem path_score (A B : α → Bool) {n : Nat} {xs ys : List (TaggedRow α)} (h : Path n xs ys) :
    score A B xs ≤ score A B ys + n := by
  induction h with
  | nil s => simp
  | @cons n s t u h₁ h₂ ih =>
    have h := swap_score A B h₁
    omega

/-- The rectangle potential lower bound: d+deficiency, with arbitrary repeated labels. -/
theorem hall_rectangle_lower (d b nb n : Nat) (hs : nb ≤ d) (hb : nb ≤ b)
    (A B : α → Bool) {xs ys : List (TaggedRow α)} (h : Path n xs ys)
    (hend : score A B ys + (d-nb : Nat) + b ≤ score A B xs) :
    d + (b-nb) ≤ n := by
  have hpath := path_score A B h
  omega

/-- The two-step helper is literal: each exchanged label is absent from the recipient. -/
theorem helper_valid (pivot donor helper : List α) (a b x : α)
    (hpn : pivot.Nodup) (hdn : donor.Nodup) (hhn : helper.Nodup)
    (ha : a ∈ pivot) (hb : b ∉ pivot) (hdb : b ∈ donor)
    (hdx : x ∉ donor) (hhx : x ∈ helper) (hha : a ∉ helper)
    (hhb : b ∉ helper) :
    (repl pivot a b).Nodup ∧ (repl pivot a b).length = pivot.length ∧
    (repl donor b x).Nodup ∧ (repl donor b x).length = donor.length ∧
    (repl (repl helper x b) b a).Nodup ∧
      (repl (repl helper x b) b a).length = helper.length := by
  have p := repl_valid pivot a b hpn ha hb
  have d := repl_valid donor b x hdn hdb hdx
  have h := repl_valid helper x b hhn hhx hhb
  have hb' : b ∈ repl helper x b := by simp [repl]
  have hab : a ≠ b := by intro e; exact hb (e ▸ ha)
  have hax : a ≠ x := by intro e; exact hha (e ▸ hhx)
  have ha' : a ∉ repl helper x b := by
    simp [repl, hab, List.mem_erase_of_ne hax, hha]
  have h' := repl_valid (repl helper x b) b a h.1 hb' ha'
  exact ⟨p.1, p.2, d.1, d.2, h'.1, h'.2.trans h.2⟩

/-- Capacity consequence of a Hall obstruction: with m available donor rows,
    d missing labels and deficiency t, d + m*t <= m*r. -/
theorem donor_capacity (m r d s q t : Nat) (hm : 0 < m) (hdr : d ≤ r)
    (hs : s = q+t) (hsd : s ≤ d) (hcap : s ≤ m*(r-d+q)) :
    d + m*t ≤ m*r := by
  let e := d-s
  have hsum : (r-d+q)+t+e = r := by omega
  have hmul := congrArg (fun x : Nat => m*x) hsum
  simp only [Nat.mul_add] at hmul hcap
  have he : e ≤ m*e := by
    have h := Nat.mul_le_mul_right e (show 1 ≤ m by omega)
    simpa using h
  dsimp [e] at *
  omega

/-- Ceiling version of the capacity inequality. -/
theorem donor_ceil (m r d t : Nat) (hm : 0 < m) (h : d+m*t ≤ m*r) :
    t + (d+m-1)/m ≤ r := by
  have htm : m*t ≤ m*r := by omega
  have ht : t ≤ r := Nat.le_of_mul_le_mul_left htm hm
  have hd : d ≤ m*(r-t) := by
    have hsum : m*(r-t)+m*t = m*r := by rw [← Nat.mul_add, Nat.sub_add_cancel ht]
    omega
  have hceil : (d+m-1)/m ≤ r-t := by
    apply (Nat.div_le_iff_le_mul hm).2
    rw [Nat.mul_comm (r-t) m]
    omega
  omega

#print axioms nested_swap_drop
#print axioms count_repl
#print axioms repl_valid
#print axioms swap_score
#print axioms path_score
#print axioms hall_rectangle_lower
#print axioms helper_valid
#print axioms donor_capacity
#print axioms donor_ceil
end UniformRow10

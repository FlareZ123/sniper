import Std
namespace SetValued33

-- A local tag records incoming natural and outgoing strict edges.
abbrev Tag := Bool × Bool

def bad (t : Tag) : Bool := t.1 && t.2
def root (t : Tag) : Bool := !t.1 && !t.2
def neg (t : Tag) : Bool := t.2

def copies (t : Tag) : Nat → List Tag
  | 0 => []
  | 1 => [t]
  | n+2 => (t.1,true) :: List.replicate n (false,true) ++ [(false,t.2)]

def count (p : Tag → Bool) (ts : List Tag) := (ts.filter p).length

theorem copy_length (t : Tag) (m : Nat) : (copies t m).length = m := by
  cases m with
  | zero => rfl
  | succ m => cases m <;> simp [copies]

theorem bad_count (t : Tag) (m : Nat) (hm : 0 < m) :
    count bad (copies t m) = if t.1 && (t.2 || decide (1 < m)) then 1 else 0 := by
  rcases t with ⟨w,s⟩
  cases m with
  | zero => omega
  | succ m =>
    cases m with
    | zero => cases w <;> cases s <;> rfl
    | succ n => cases w <;> cases s <;> simp [copies,count,bad]

theorem admissible_iff (t : Tag) (m : Nat) (hm : 0 < m) :
    count bad (copies t m) = 0 ↔ bad t = false ∧ (t.1 = true → m = 1) := by
  rw [bad_count t m hm]
  rcases t with ⟨w,s⟩
  cases w <;> cases s <;> simp [bad] <;> omega

theorem root_count (t : Tag) (m : Nat) (hm : 0 < m)
    (h : count bad (copies t m) = 0) :
    count root (copies t m) = if root t then 1 else 0 := by
  have ha := (admissible_iff t m hm).mp h
  rcases t with ⟨w,s⟩
  cases m with
  | zero => omega
  | succ m =>
    cases m with
    | zero => cases w <;> cases s <;> rfl
    | succ n =>
      have hw : w = false := by cases w <;> simp_all
      subst w
      cases s <;> simp [copies,count,root]

theorem neg_count (t : Tag) (m : Nat) (hm : 0 < m) :
    count neg (copies t m) = m-1 + (if neg t then 1 else 0) := by
  rcases t with ⟨w,s⟩
  cases m with
  | zero => omega
  | succ m => cases m with
    | zero => cases w <;> cases s <;> rfl
    | succ n => cases w <;> cases s <;> simp [copies,count,neg,List.filter_cons,List.filter_append,List.filter_replicate] <;> omega

def expanded : List (Tag × Nat) → List Tag
  | [] => []
  | (t,m)::xs => copies t m ++ expanded xs

def original : List (Tag × Nat) → List Tag := List.map Prod.fst

def extra : List (Tag × Nat) → Nat
  | [] => 0
  | (_,m)::xs => m-1 + extra xs

theorem count_append (p : Tag → Bool) (a b : List Tag) :
    count p (a++b) = count p a + count p b := by simp [count,List.filter_append]

theorem admissible_global (xs : List (Tag × Nat))
    (hp : ∀ x ∈ xs, 0 < x.2) :
    count bad (expanded xs) = 0 ↔
    (∀ x ∈ xs, bad x.1 = false ∧ (x.1.1 = true → x.2 = 1)) := by
  induction xs with
  | nil => simp [expanded,count]
  | cons x xs ih =>
    rcases x with ⟨t,m⟩
    have hm : 0 < m := hp (t,m) (by simp)
    have ht : ∀ x ∈ xs, 0 < x.2 := fun x hx => hp x (by simp [hx])
    simp only [expanded,count_append,Nat.add_eq_zero_iff,admissible_iff t m hm,ih ht,List.mem_cons,forall_eq_or_imp]

theorem root_global (xs : List (Tag × Nat))
    (hp : ∀ x ∈ xs, 0 < x.2) (ha : count bad (expanded xs) = 0) :
    count root (expanded xs) = count root (original xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨t,m⟩
    have hm : 0 < m := hp (t,m) (by simp)
    have ht : ∀ x ∈ xs, 0 < x.2 := fun x hx => hp x (by simp [hx])
    have hh : count bad (copies t m) = 0 ∧ count bad (expanded xs) = 0 := by
      simpa [expanded,count_append,Nat.add_eq_zero_iff] using ha
    rw [expanded,count_append,root_count t m hm hh.1,ih ht hh.2]
    change (if root t then 1 else 0) + count root (original xs) = count root (t :: original xs)
    cases h : root t <;> simp [count,h] <;> omega

theorem neg_global (xs : List (Tag × Nat))
    (hp : ∀ x ∈ xs, 0 < x.2) :
    count neg (expanded xs) = extra xs + count neg (original xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨t,m⟩
    have hm : 0 < m := hp (t,m) (by simp)
    have ht : ∀ x ∈ xs, 0 < x.2 := fun x hx => hp x (by simp [hx])
    rw [expanded,count_append,neg_count t m hm,ih ht]
    change (m-1 + (if neg t then 1 else 0)) + (extra xs + count neg (original xs)) = (m-1 + extra xs) + count neg (t :: original xs)
    cases h : neg t <;> simp [count,h] <;> omega

-- Positive one-variable basis evaluations (after common denominator clearing).
def wsum : List (Int × Int) → Int
  | [] => 0
  | (c,w)::xs => c*w + wsum xs

theorem wsum_nonneg (xs : List (Int × Int))
    (hw : ∀ x ∈ xs, 0 < x.2) (hc : ∀ x ∈ xs, 0 ≤ x.1) : 0 ≤ wsum xs := by
  induction xs with
  | nil => simp [wsum]
  | cons x xs ih =>
    rcases x with ⟨c,w⟩
    have hw0 : 0 < w := hw (c,w) (by simp)
    have hc0 : 0 ≤ c := hc (c,w) (by simp)
    have hwt : ∀ x ∈ xs, 0 < x.2 := fun x hx => hw x (by simp [hx])
    have hct : ∀ x ∈ xs, 0 ≤ x.1 := fun x hx => hc x (by simp [hx])
    have hrest := ih hwt hct
    have hprod := Int.mul_nonneg hc0 (Int.le_of_lt hw0)
    simp only [wsum]
    omega

theorem wsum_pos (xs : List (Int × Int))
    (hw : ∀ x ∈ xs, 0 < x.2) (hc : ∀ x ∈ xs, 0 ≤ x.1)
    (hne : ∃ x ∈ xs, x.1 ≠ 0) : 0 < wsum xs := by
  induction xs with
  | nil => simp at hne
  | cons x xs ih =>
    rcases x with ⟨c,w⟩
    have hw0 : 0 < w := hw (c,w) (by simp)
    have hc0 : 0 ≤ c := hc (c,w) (by simp)
    have hwt : ∀ x ∈ xs, 0 < x.2 := fun x hx => hw x (by simp [hx])
    have hct : ∀ x ∈ xs, 0 ≤ x.1 := fun x hx => hc x (by simp [hx])
    rcases hne with ⟨x,hx,hx'⟩
    rcases List.mem_cons.mp hx with he | ht
    · subst x
      have hcp : 0 < c := by omega
      have hm := Int.mul_pos hcp hw0
      have hr := wsum_nonneg xs hwt hct
      simp only [wsum]; omega
    · have hpos := ih hwt hct ⟨x,ht,hx'⟩
      have hm := Int.mul_nonneg hc0 (Int.le_of_lt hw0)
      simp only [wsum]; omega

def flip : List (Int × Int) → List (Int × Int)
  | [] => []
  | (c,w)::xs => (-c,w)::flip xs

theorem wsum_flip (xs : List (Int × Int)) : wsum (flip xs) = -wsum xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rcases x with ⟨c,w⟩; simp [flip,wsum,ih,Int.neg_mul] <;> omega

theorem mem_flip (xs : List (Int × Int)) (x : Int × Int) :
    x ∈ flip xs ↔ (-x.1,x.2) ∈ xs := by
  induction xs with
  | nil => simp [flip]
  | cons y ys ih =>
    rcases x with ⟨a,b⟩; rcases y with ⟨c,w⟩
    simp [flip,ih,Prod.mk.injEq]
    constructor
    · rintro (⟨h1,h2⟩ | h); exact Or.inl ⟨by omega,h2⟩; exact Or.inr h
    · rintro (⟨h1,h2⟩ | h); exact Or.inl ⟨by omega,h2⟩; exact Or.inr h

theorem has_neg (xs : List (Int × Int))
    (hw : ∀ x ∈ xs, 0 < x.2) (hne : ∃ x ∈ xs, x.1 ≠ 0)
    (hz : wsum xs = 0) : ∃ x ∈ xs, x.1 < 0 := by
  by_cases h : ∃ x ∈ xs, x.1 < 0
  · exact h
  · have hc : ∀ x ∈ xs, 0 ≤ x.1 := by
      intro x hx
      by_cases hn : x.1 < 0
      · exact False.elim (h ⟨x,hx,hn⟩)
      · omega
    have hpos := wsum_pos xs hw hc hne
    omega

theorem mixed_signs (xs : List (Int × Int))
    (hw : ∀ x ∈ xs, 0 < x.2) (hne : ∃ x ∈ xs, x.1 ≠ 0)
    (hz : wsum xs = 0) :
    (∃ x ∈ xs, 0 < x.1) ∧ (∃ x ∈ xs, x.1 < 0) := by
  have hw' : ∀ x ∈ flip xs, 0 < x.2 := fun x hx => hw (-x.1,x.2) ((mem_flip xs x).mp hx)
  have hne' : ∃ x ∈ flip xs, x.1 ≠ 0 := by
    obtain ⟨y,hy,hy'⟩ := hne
    refine ⟨(-y.1,y.2),(mem_flip xs _).mpr ?_,by simp [hy']⟩
    simpa using hy
  have hz' : wsum (flip xs) = 0 := by rw [wsum_flip,hz]; simp
  obtain ⟨x,hx,hneg⟩ := has_neg (flip xs) hw' hne' hz'
  exact ⟨⟨(-x.1,x.2),(mem_flip xs x).mp hx,by simp; omega⟩,has_neg xs hw hne hz⟩

#print axioms copy_length
#print axioms admissible_iff
#print axioms root_count
#print axioms neg_count
#print axioms admissible_global
#print axioms root_global
#print axioms neg_global
#print axioms mixed_signs
end SetValued33

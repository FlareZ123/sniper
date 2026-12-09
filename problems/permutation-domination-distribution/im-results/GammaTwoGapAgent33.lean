import Std

/-! Exact arithmetic of the gap projection of the min-max-cover automaton.
The graph/poset invariant and the adaptive rank-history bijection are proved
in the accompanying manuscript, not asserted as Lean axioms. The results here
check all live grouped multiplicities and gap/birth invariance for arbitrary
orders and admissible markers, using ordinary kernel proofs. -/
namespace GammaTwoGap

def slots (j : Nat) : List Nat := List.range' 1 (j+1)
def count (j : Nat) (p : Nat → Bool) : Nat := List.countP p (slots j)
def inI (a b k : Nat) : Bool := decide (a < k ∧ k ≤ b)
def outside (a b l r k : Nat) : Bool := inI a b k && !(inI l r k)

theorem range_mem {a n k : Nat} :
    k ∈ List.range' a n ↔ a ≤ k ∧ k < a+n := by
  rw [List.mem_range']
  simp only [Nat.one_mul]
  constructor
  · rintro ⟨i, hi, rfl⟩
    omega
  · intro h
    exact ⟨k-a, by omega, by omega⟩

theorem range_split (s m n : Nat) :
    List.range' s (m+n) = List.range' s m ++ List.range' (s+m) n := by
  simpa using (List.range'_append (s:=s) (m:=m) (n:=n) (step:=1)).symm

theorem interval_count (j a b : Nat) (hab : a ≤ b) (hb : b ≤ j+1) :
    count j (inI a b) = b-a := by
  unfold count slots
  have hs : j+1 = a+((b-a)+(j+1-b)) := by omega
  rw [hs, range_split, range_split]
  have he : 1+a+(b-a) = 1+b := by omega
  rw [he]
  simp only [List.countP_append]
  have h0 : List.countP (inI a b) (List.range' 1 a) = 0 := by
    apply List.countP_eq_zero.mpr
    intro x hx
    rw [range_mem] at hx
    simp [inI]
    omega
  have h1 : List.countP (inI a b) (List.range' (1+a) (b-a)) = b-a := by
    have H := (List.countP_eq_length (l:=List.range' (1+a) (b-a)) (p:=inI a b)).mpr (by
      intro x hx
      rw [range_mem] at hx
      simp [inI]
      omega)
    simpa using H
  have h2 : List.countP (inI a b) (List.range' (1+b) (j+1-b)) = 0 := by
    apply List.countP_eq_zero.mpr
    intro x hx
    rw [range_mem] at hx
    simp [inI]
    omega
  rw [h0,h1,h2]
  omega

theorem count_union_disjoint {l : List Nat} (p q : Nat → Bool)
    (h : ∀ k, ¬ (p k = true ∧ q k = true)) :
    List.countP (fun k => p k || q k) l = List.countP p l + List.countP q l := by
  induction l with
  | nil => simp
  | cons k ks ih =>
    have hk := h k
    cases hp : p k <;> cases hq : q k <;>
      simp_all [List.countP_cons] <;> omega

theorem outside_count (j a b l r : Nat)
    (ha : a ≤ l) (hl : l ≤ r) (hr : r ≤ b) (hb : b ≤ j+1) :
    count j (outside a b l r) = b-a-(r-l) := by
  unfold count
  calc
    List.countP (outside a b l r) (slots j) =
        List.countP (fun k => inI a l k || inI r b k) (slots j) := by
      apply List.countP_congr
      intro k _
      simp [outside, inI]
      omega
    _ = List.countP (inI a l) (slots j) + List.countP (inI r b) (slots j) := by
      apply count_union_disjoint
      intro k
      simp [inI]
      omega
    _ = b-a-(r-l) := by
      change count j (inI a l) + count j (inI r b) = _
      rw [interval_count j a l ha (by omega), interval_count j r b hr hb]
      omega

def shift (k x : Nat) : Nat := if x=0 then 0 else if k≤x then x+1 else x

theorem gap_invariant (l r k : Nat) (hl : 1 ≤ l) (hr : l<r)
    (h : k≤l ∨ r<k) : shift k r - shift k l = r-l := by
  rcases h with h | h
  · simp [shift,show l≠0 by omega,show r≠0 by omega,h,show k≤r by omega]
  · simp [shift,show l≠0 by omega,show r≠0 by omega,show ¬k≤l by omega,show ¬k≤r by omega]

-- A new cross cover contains the old canonical interval, so does not change it.
theorem contained_birth (l r b t : Nat) (h1 : b≤l) (h2 : r≤t) :
    max l b = l ∧ min r t = r := by omega

theorem bt_birth_gap (j b : Nat) (hb : 1≤b) (h : b≤j) :
    (j+1)-shift (j+1) b = j+1-b := by simp [shift,show b≠0 by omega,show ¬j+1≤b by omega]

theorem tt_birth_gap (t : Nat) (ht : 3≤t) : shift 2 t-2 = t-1 := by
  simp [shift,show t≠0 by omega,show 2≤t by omega]

-- Live grouped counts. Each tuple lists the nonzero categories in the exact
-- update order. The interval predicates give disjoint surviving insertion
-- slots, with the canonical death interval removed where necessary.

theorem bt_B (j l r b : Nat) (hb : 1≤b) (hbl : b≤l) (hlr : l<r) (hrj : r≤j) :
    (count j (inI 0 1), count j (inI 1 b), count j (outside b (j+1) l r),
      count j (inI l r)) = (1,b-1,j+1-b-(r-l),r-l) := by
  rw [interval_count j 0 1 (by omega) (by omega), interval_count j 1 b hb (by omega),
      outside_count j b (j+1) l r hbl (by omega) (by omega) (by omega),
      interval_count j l r (by omega) (by omega)]

theorem tt_B_pos (j l r b : Nat) (hb : 2≤b) (hbl : b≤l) (hlr : l<r) (hrj : r≤j) :
    (count j (inI 0 1), count j (inI 1 b), count j (outside b j l r),
      count j (inI l r), count j (inI j (j+1))) = (1,b-1,j-b-(r-l),r-l,1) := by
  rw [interval_count j 0 1 (by omega) (by omega), interval_count j 1 b (by omega) (by omega),
      outside_count j b j l r hbl (by omega) hrj (by omega),
      interval_count j l r (by omega) (by omega), interval_count j j (j+1) (by omega) (by omega)]
  simp

theorem tt_B_zero (j l r : Nat) (hl : 2≤l) (hlr : l<r) (hrj : r≤j) :
    (count j (inI 0 1), count j (inI 1 2), count j (outside 2 j l r),
      count j (inI l r), count j (inI j (j+1))) = (1,1,j-2-(r-l),r-l,1) := by
  rw [interval_count j 0 1 (by omega) (by omega), interval_count j 1 2 (by omega) (by omega),
      outside_count j 2 j l r hl (by omega) hrj (by omega),
      interval_count j l r (by omega) (by omega), interval_count j j (j+1) (by omega) (by omega)]
  simp

theorem bt_T_pos (j l r t : Nat) (hl : 1≤l) (hlr : l<r) (hrt : r≤t) (htj : t≤j) :
    (count j (inI 0 1), count j (outside 1 t l r), count j (inI t (j+1)),
      count j (inI l r)) = (1,t-1-(r-l),j+1-t,r-l) := by
  rw [interval_count j 0 1 (by omega) (by omega), outside_count j 1 t l r hl (by omega) hrt (by omega),
      interval_count j t (j+1) (by omega) (by omega), interval_count j l r (by omega) (by omega)]

theorem bt_T_zero (j l r : Nat) (hl : 1≤l) (hlr : l<r) (hrj : r≤j) :
    (count j (inI 0 1), count j (inI j (j+1)), count j (outside 1 j l r),
      count j (inI l r)) = (1,1,j-1-(r-l),r-l) := by
  rw [interval_count j 0 1 (by omega) (by omega), interval_count j j (j+1) (by omega) (by omega),
      outside_count j 1 j l r hl (by omega) hrj (by omega), interval_count j l r (by omega) (by omega)]
  simp

theorem tt_T_pos (j l r t : Nat) (hl : 2≤l) (hlr : l<r) (hrt : r≤t) (htj : t≤j) :
    (count j (inI 0 1), count j (outside 1 t l r), count j (inI t j),
      count j (inI l r), count j (inI j (j+1))) = (1,t-1-(r-l),j-t,r-l,1) := by
  rw [interval_count j 0 1 (by omega) (by omega), outside_count j 1 t l r (by omega) (by omega) hrt (by omega),
      interval_count j t j htj (by omega), interval_count j l r (by omega) (by omega),
      interval_count j j (j+1) (by omega) (by omega)]
  simp

theorem tt_T_zero (j l r : Nat) (hl : 2≤l) (hlr : l<r) (hrj : r≤j) :
    (count j (inI 0 1), count j (outside 1 j l r), count j (inI l r), count j (inI j (j+1))) =
      (1,j-1-(r-l),r-l,1) := by
  rw [interval_count j 0 1 (by omega) (by omega), outside_count j 1 j l r (by omega) (by omega) hrj (by omega),
      interval_count j l r (by omega) (by omega), interval_count j j (j+1) (by omega) (by omega)]
  simp

-- Death routing: in BT the B marker is unchanged; in TT the T marker shifts
-- (or remains the absent sentinel). The opposite marker is killed.
theorem death_BT (l r b t k : Nat) (h : b≤l) (hb : b>0) (ht : t=0 ∨ r≤t)
    (hk : l<k ∧ k≤r) : shift k b=b ∧ (if 0<t ∧ t<k then shift k t else 0)=0 := by
  constructor
  · simp [shift, show b≠0 by omega, show ¬k≤b by omega]
  · split <;> omega

theorem death_TT (l r b t k : Nat) (h : b≤l) (hl : 2≤l) (ht : t=0 ∨ r≤t)
    (hk : l<k ∧ k≤r) :
    (if b≥k then shift k b else 0)=0 ∧ shift k t=(if t=0 then 0 else t+1) ∧ k>2 := by
  constructor
  · simp [show ¬b≥k by omega]
  · constructor
    · rcases ht with ht|ht
      · simp [ht,shift]
      · simp [shift,show t≠0 by omega,show k≤t by omega]
    · omega

#print axioms interval_count
#print axioms outside_count
#print axioms gap_invariant
#print axioms contained_birth
#print axioms bt_birth_gap
#print axioms tt_birth_gap
#print axioms bt_B
#print axioms tt_B_pos
#print axioms tt_B_zero
#print axioms bt_T_pos
#print axioms bt_T_zero
#print axioms tt_T_pos
#print axioms tt_T_zero
#print axioms death_BT
#print axioms death_TT
end GammaTwoGap

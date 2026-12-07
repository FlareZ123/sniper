import Std

namespace MultiThetaPump67

inductive Color where
  | r | g | b
  deriving DecidableEq, Repr

abbrev Counts := Color -> Nat
abbrev Pair := Color × Color
abbrev Allowed := Pair -> Prop

def firstOther : Color -> Color
  | .r => .g
  | .g => .r
  | .b => .r

def secondOther : Color -> Color
  | .r => .b
  | .g => .b
  | .b => .g

def indicator (a x : Color) : Nat := if a = x then 1 else 0

def leftCount : List Pair -> Counts
  | [] => fun _ => 0
  | p :: ps => fun x => indicator p.1 x + leftCount ps x

def rightCount : List Pair -> Counts
  | [] => fun _ => 0
  | p :: ps => fun x => indicator p.2 x + rightCount ps x

def add (a b : Counts) : Counts := fun x => a x + b x

def balanced (m : Color) (k : Nat) : Counts := fun x => if x = m then 0 else 2*k

def projection (m : Color) (c : Counts) : Nat × Int × Nat :=
  (c m, Int.ofNat (c (firstOther m)) - Int.ofNat (c (secondOther m)), c (firstOther m) % 2)

def degree (c : Counts) : Nat := c .r + c .g + c .b

def tag (n : Nat) : Nat := if n < 4 then n else 4 + n % 4

def Compatible : List Allowed -> List Pair -> Prop
  | [], [] => True
  | a::as, p::ps => a p ∧ Compatible as ps
  | _, _ => False

theorem pair_indicator (a b m x : Color) (ha : a ≠ m) (hb : b ≠ m) (hab : a ≠ b) :
    indicator a x + indicator b x = (if x = m then 0 else 1) := by
  cases a <;> cases b <;> cases m <;> cases x <;> simp_all [indicator]

theorem balanced_projection (m : Color) (c : Counts) (k : Nat) :
    projection m (add c (balanced m k)) = projection m c := by
  cases m <;> simp [projection, add, balanced, firstOther, secondOther] <;> omega

theorem balanced_degree (m : Color) (c : Counts) (k : Nat) :
    degree (add c (balanced m k)) = degree c + 4*k := by
  cases m <;> simp [degree, add, balanced] <;> omega

theorem balanced_tag (m : Color) (c : Counts) (k : Nat) (hc : 4 ≤ degree c) :
    tag (degree (add c (balanced m k))) = tag (degree c) := by
  rw [balanced_degree]
  simp [tag, show ¬ degree c < 4 by omega, show ¬ degree c + 4*k < 4 by omega]

theorem compatible_append {as bs : List Allowed} {xs ys : List Pair}
    (ha : Compatible as xs) (hb : Compatible bs ys) : Compatible (as ++ bs) (xs ++ ys) := by
  induction as generalizing xs with
  | nil => cases xs <;> simp_all [Compatible]
  | cons a as ih =>
    cases xs with
    | nil => simp [Compatible] at ha
    | cons x xs =>
      simp only [Compatible] at ha
      exact ⟨ha.1, ih ha.2⟩

theorem left_append (xs ys : List Pair) : leftCount (xs ++ ys) = add (leftCount xs) (leftCount ys) := by
  funext x
  induction xs with
  | nil => simp [leftCount, add]
  | cons a as ih => simp [leftCount, add] at *; omega

theorem right_append (xs ys : List Pair) : rightCount (xs ++ ys) = add (rightCount xs) (rightCount ys) := by
  funext x
  induction xs with
  | nil => simp [rightCount, add]
  | cons a as ih => simp [rightCount, add] at *; omega

-- The two pairs form a matching between the two nonmarker colors.
structure Match (m1 m2 : Color) (u v : Pair) : Prop where
  leftU : u.1 ≠ m1
  leftV : v.1 ≠ m1
  leftDiff : u.1 ≠ v.1
  rightU : u.2 ≠ m2
  rightV : v.2 ≠ m2
  rightDiff : u.2 ≠ v.2

-- Every additional path may have a DIFFERENT allowed relation. Only the two
-- common witnesses are needed; this is not a marginal-independence argument.
theorem pump_exists (m1 m2 : Color) (u v : Pair) (hm : Match m1 m2 u v)
    (k : Nat) (as : List Allowed) (hlen : as.length = 4*k)
    (hall : ∀ a ∈ as, a u ∧ a v) :
    ∃ ps, Compatible as ps ∧ ps.length = 4*k ∧
      leftCount ps = balanced m1 k ∧ rightCount ps = balanced m2 k := by
  induction k generalizing as with
  | zero =>
    have he : as = [] := by simpa using hlen
    subst as
    refine ⟨[], trivial, rfl, ?_, ?_⟩ <;> funext x <;> simp [leftCount, rightCount, balanced]
  | succ k ih =>
    cases as with
    | nil => simp at hlen
    | cons a as =>
      cases as with
      | nil => simp at hlen; omega
      | cons b as =>
        cases as with
        | nil => simp at hlen; omega
        | cons c as =>
          cases as with
          | nil => simp at hlen; omega
          | cons d as =>
            have hlen' : as.length = 4*k := by simp at hlen; omega
            have hall' : ∀ e ∈ as, e u ∧ e v := by intro e he; exact hall e (by simp [he])
            obtain ⟨ps,hp,hn,hl,hr⟩ := ih as hlen' hall'
            refine ⟨u::u::v::v::ps, ?_, ?_, ?_, ?_⟩
            · exact ⟨(hall a (by simp)).1, (hall b (by simp)).1,
                (hall c (by simp)).2, (hall d (by simp)).2, hp⟩
            · simp [hn]; omega
            · funext x
              have h := pair_indicator u.1 v.1 m1 x hm.leftU hm.leftV hm.leftDiff
              simp [leftCount, hl, balanced]
              by_cases hx : x=m1 <;> simp [hx] at h ⊢ <;> omega
            · funext x
              have h := pair_indicator u.2 v.2 m2 x hm.rightU hm.rightV hm.rightDiff
              simp [rightCount, hr, balanced]
              by_cases hx : x=m2 <;> simp [hx] at h ⊢ <;> omega

theorem finite_residue (base n : Nat) (h : base ≤ n) :
    ∃ r k, base ≤ r ∧ r < base+4 ∧ n = r+4*k := by
  refine ⟨base+(n-base)%4,(n-base)/4,?_⟩
  omega

-- Literal pair assignments are extended, and arbitrary external endpoint
-- contributions are permitted. Both projection and actual degree class agree.
theorem extend_joint (m1 m2 : Color) (u v : Pair) (hm : Match m1 m2 u v)
    (as bs : List Allowed) (xs : List Pair) (hx : Compatible as xs)
    (k : Nat) (hlen : bs.length=4*k) (hall : ∀ a ∈ bs, a u ∧ a v)
    (L R : Counts) (hL : 4 ≤ degree (add L (leftCount xs)))
    (hR : 4 ≤ degree (add R (rightCount xs))) :
    ∃ ys, Compatible (as++bs) (xs++ys) ∧ ys.length=4*k ∧
      projection m1 (add L (leftCount (xs++ys))) = projection m1 (add L (leftCount xs)) ∧
      projection m2 (add R (rightCount (xs++ys))) = projection m2 (add R (rightCount xs)) ∧
      tag (degree (add L (leftCount (xs++ys)))) = tag (degree (add L (leftCount xs))) ∧
      tag (degree (add R (rightCount (xs++ys)))) = tag (degree (add R (rightCount xs))) := by
  obtain ⟨ys,hy,hn,hl,hr⟩ := pump_exists m1 m2 u v hm k bs hlen hall
  refine ⟨ys,compatible_append hx hy,hn,?_,?_,?_,?_⟩
  · rw [left_append,hl,show add L (add (leftCount xs) (balanced m1 k)) =
        add (add L (leftCount xs)) (balanced m1 k) by funext x; simp [add,Nat.add_assoc]]
    exact balanced_projection m1 _ k
  · rw [right_append,hr,show add R (add (rightCount xs) (balanced m2 k)) =
        add (add R (rightCount xs)) (balanced m2 k) by funext x; simp [add,Nat.add_assoc]]
    exact balanced_projection m2 _ k
  · rw [left_append,hl,show add L (add (leftCount xs) (balanced m1 k)) =
        add (add L (leftCount xs)) (balanced m1 k) by funext x; simp [add,Nat.add_assoc]]
    exact balanced_tag m1 _ k hL
  · rw [right_append,hr,show add R (add (rightCount xs) (balanced m2 k)) =
        add (add R (rightCount xs)) (balanced m2 k) by funext x; simp [add,Nat.add_assoc]]
    exact balanced_tag m2 _ k hR

#print axioms pair_indicator
#print axioms balanced_projection
#print axioms balanced_degree
#print axioms balanced_tag
#print axioms pump_exists
#print axioms finite_residue
#print axioms extend_joint

-- Even groups of paths may support opposite matching orientations.
def halfBalanced (m : Color) (k : Nat) : Counts := fun x => if x = m then 0 else k

theorem pair_fill_exists (m1 m2 : Color) (u v : Pair) (hm : Match m1 m2 u v)
    (k : Nat) (as : List Allowed) (hlen : as.length = 2*k)
    (hall : ∀ a ∈ as, a u ∧ a v) :
    ∃ ps, Compatible as ps ∧ ps.length = 2*k ∧
      leftCount ps = halfBalanced m1 k ∧ rightCount ps = halfBalanced m2 k := by
  induction k generalizing as with
  | zero =>
    have he : as = [] := by simpa using hlen
    subst as
    refine ⟨[], trivial, rfl, ?_, ?_⟩ <;> funext x <;> simp [leftCount, rightCount, halfBalanced]
  | succ k ih =>
    cases as with
    | nil => simp at hlen
    | cons a as =>
      cases as with
      | nil => simp at hlen; omega
      | cons b as =>
        have hlen' : as.length = 2*k := by simp at hlen; omega
        have hall' : ∀ e ∈ as, e u ∧ e v := by intro e he; exact hall e (by simp [he])
        obtain ⟨ps,hp,hn,hl,hr⟩ := ih as hlen' hall'
        refine ⟨u::v::ps, ⟨(hall a (by simp)).1,(hall b (by simp)).2,hp⟩, ?_,?_,?_⟩
        · simp [hn]; omega
        · funext x
          have h := pair_indicator u.1 v.1 m1 x hm.leftU hm.leftV hm.leftDiff
          simp [leftCount,hl,halfBalanced]
          by_cases hx : x=m1 <;> simp [hx] at h ⊢ <;> omega
        · funext x
          have h := pair_indicator u.2 v.2 m2 x hm.rightU hm.rightV hm.rightDiff
          simp [rightCount,hr,halfBalanced]
          by_cases hx : x=m2 <;> simp [hx] at h ⊢ <;> omega

-- Reserve a specified total base of at least two paths, leaving even
-- counts in both orientations. No restriction on their individual parities.
theorem reserve_counts (a b base k : Nat) (h : a+b=base+4*k) (hb : 2≤base) :
    ∃ a0 b0 a1 b1 : Nat, a=a0+2*a1 ∧ b=b0+2*b1 ∧
      a0+b0=base ∧ a1+b1=2*k := by
  have htotal : 2*k≤a/2+b/2 := by omega
  let a1 := min (a/2) (2*k)
  let b1 := 2*k-a1
  have ha1 : a1≤a/2 := Nat.min_le_left ..
  have hak : a1≤2*k := Nat.min_le_right ..
  have hb1 : b1≤b/2 := by
    dsimp [a1,b1]
    by_cases hmin : a/2≤2*k
    · rw [Nat.min_eq_left hmin]; omega
    · rw [Nat.min_eq_right (by omega)]; omega
  refine ⟨a-2*a1,b-2*b1,a1,b1,?_,?_,?_,?_⟩ <;> dsimp [b1] at * <;> omega

theorem compatible_all (as : List Allowed) (xs : List Pair) (hlen : as.length=xs.length)
    (hall : ∀ a∈as, ∀ x∈xs, a x) : Compatible as xs := by
  induction as generalizing xs with
  | nil => cases xs <;> simp_all [Compatible]
  | cons a as ih =>
    cases xs with
    | nil => simp at hlen
    | cons x xs =>
      exact ⟨hall a (by simp) x (by simp),ih xs (by simpa using hlen)
        (fun b hb y hy => hall b (by simp [hb]) y (by simp [hy]))⟩

-- The actual two orientation classes are arbitrary. A common base witness
-- may be split between them after their sizes are known. Each remaining
-- class gets its own matching; the aggregate endpoint profiles still lift.
theorem flexible_pump (m1 m2 : Color) (u v w z : Pair)
    (huv : Match m1 m2 u v) (hwz : Match m1 m2 w z)
    (as bs : List Allowed) (xs : List Pair) (k : Nat)
    (hbase : 2≤xs.length) (hlen : as.length+bs.length=xs.length+4*k)
    (ha : ∀ a∈as, a u ∧ a v) (hb : ∀ b∈bs, b w ∧ b z)
    (hc : ∀ a∈as++bs, ∀ x∈xs, a x) :
    ∃ a0 b0 ys1 ys2, a0+b0=xs.length ∧
      Compatible as (xs.take a0 ++ ys1) ∧ Compatible bs (xs.drop a0 ++ ys2) ∧
      leftCount ((xs.take a0 ++ ys1) ++ (xs.drop a0 ++ ys2)) =
        add (leftCount xs) (balanced m1 k) ∧
      rightCount ((xs.take a0 ++ ys1) ++ (xs.drop a0 ++ ys2)) =
        add (rightCount xs) (balanced m2 k) := by
  obtain ⟨a0,b0,a1,b1,ha0,hb0,hbase0,hk⟩ := reserve_counts as.length bs.length xs.length k hlen hbase
  have hla : (as.drop a0).length=2*a1 := by simp; omega
  have hlb : (bs.drop b0).length=2*b1 := by simp; omega
  obtain ⟨ys1,hy1,_,hl1,hr1⟩ := pair_fill_exists m1 m2 u v huv a1 (as.drop a0) hla
    (fun a h => ha a (List.mem_of_mem_drop h))
  obtain ⟨ys2,hy2,_,hl2,hr2⟩ := pair_fill_exists m1 m2 w z hwz b1 (bs.drop b0) hlb
    (fun b h => hb b (List.mem_of_mem_drop h))
  have hca : Compatible (as.take a0) (xs.take a0) := compatible_all _ _
    (by simp [Nat.min_eq_left (show a0≤as.length by omega),Nat.min_eq_left (show a0≤xs.length by omega)])
    (fun a h x hx => hc a (List.mem_append_left _ (List.mem_of_mem_take h)) x (List.mem_of_mem_take hx))
  have hcb : Compatible (bs.take b0) (xs.drop a0) := compatible_all _ _
    (by simp [Nat.min_eq_left (show b0≤bs.length by omega)]; omega)
    (fun b h x hx => hc b (List.mem_append_right _ (List.mem_of_mem_take h)) x (List.mem_of_mem_drop hx))
  have hxa := compatible_append hca hy1
  have hxb := compatible_append hcb hy2
  rw [List.take_append_drop] at hxa hxb
  refine ⟨a0,b0,ys1,ys2,hbase0,hxa,hxb,?_,?_⟩
  · have hs := left_append (xs.take a0) (xs.drop a0)
    rw [List.take_append_drop] at hs
    simp only [left_append,hl1,hl2]
    funext x
    rw [hs]
    simp [add,halfBalanced,balanced]
    by_cases hx : x=m1 <;> simp [hx] <;> omega
  · have hs := right_append (xs.take a0) (xs.drop a0)
    rw [List.take_append_drop] at hs
    simp only [right_append,hr1,hr2]
    funext x
    rw [hs]
    simp [add,halfBalanced,balanced]
    by_cases hx : x=m2 <;> simp [hx] <;> omega

#print axioms pair_fill_exists
#print axioms reserve_counts
#print axioms compatible_all
#print axioms flexible_pump

end MultiThetaPump67

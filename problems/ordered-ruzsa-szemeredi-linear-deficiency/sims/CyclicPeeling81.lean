import Std

namespace CyclicPeeling81

abbrev State := Nat → Prop

def full (m : Nat) : State := fun x => 0 < x ∧ x ≤ m
def gap (L : Nat) : State := fun x => full L x ∧ x ≠ L - 3
def erase (S : State) (c d : Nat) : State := fun x => S x ∧ x ≠ c ∧ x ≠ d

/-- One complete translated parallelogram sweep. c is the folded sum,
    d is the positive difference. The four live classes are distinct
    and nonantipodal. -/
inductive Sweep (n : Nat) : State → State → Prop where
  | mk (S : State) (a b c d : Nat)
      (hab : 0 < a ∧ a < b ∧ 2*b < n)
      (hc : 0 < c ∧ 2*c < n ∧ (c = a+b ∨ c+a+b = n))
      (hd : d = b-a)
      (hneq : a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d)
      (hlive : S a ∧ S b ∧ S c ∧ S d) : Sweep n S (erase S c d)

inductive Reach (n : Nat) : State → State → Prop where
  | refl (S) : Reach n S S
  | cons {S T U : State} : Sweep n S T → Reach n T U → Reach n S U

theorem Reach.trans {n : Nat} {S T U : State} (h : Reach n S T) (k : Reach n T U) : Reach n S U := by
  induction h with
  | refl => exact k
  | cons h _ ih => exact Reach.cons h (ih k)

theorem plain {n : Nat} {S : State} (a b : Nat)
    (hab : 0 < a ∧ a < b ∧ 2*(a+b) < n)
    (hneq : a ≠ b-a ∧ b ≠ b-a)
    (hLive : S a ∧ S b ∧ S (a+b) ∧ S (b-a)) :
    Sweep n S (erase S (a+b) (b-a)) := by
  apply Sweep.mk S a b (a+b) (b-a)
  · omega
  · omega
  · rfl
  · omega
  · exact hLive

theorem first {n m : Nat} (hm : 9 ≤ m) (hn : 2*m < n) : Reach n (full m) (gap (m-1)) := by
  have h := plain (n:=n) (S:=full m) 2 (m-2) (by omega) (by omega) (by simp [full]; omega)
  have he : erase (full m) (2+(m-2)) ((m-2)-2) = gap (m-1) := by
    funext x; simp only [erase, gap, full]; apply propext; omega
  rw [he] at h
  exact Reach.cons h (Reach.refl _)

theorem four_step {n L : Nat} (hL : 12 ≤ L) (hn : 2*L < n) : Reach n (gap L) (gap (L-4)) := by
  have h1 := plain (n:=n) (S:=gap L) 1 (L-1) (by omega) (by omega) (by simp [gap, full]; omega)
  let T := erase (gap L) (1+(L-1)) ((L-1)-1)
  have h2 := plain (n:=n) (S:=T) 3 (L-4) (by omega) (by omega) (by simp [T,erase,gap,full]; omega)
  have he : erase T (3+(L-4)) ((L-4)-3) = gap (L-4) := by
    funext x; simp only [T,erase,gap,full]; apply propext; omega
  rw [he] at h2
  exact Reach.cons h1 (Reach.cons h2 (Reach.refl _))

-- Concrete terminal schedules are checked symbolically for every n > 2L.
-- The following tactic proves only arithmetic membership and the declared
-- state equality; it does not enumerate bounded graph orders.

theorem terminal8 {n : Nat} (hn : 16 < n) : Reach n (gap 8) (fun x => x = 1 ∨ x = 3 ∨ x = 7) := by
  have h1 := plain (n:=n) (S:=gap 8) 1 3 (by omega) (by decide) (by simp [gap,full])
  have h2 := plain (n:=n) (S:=erase (gap 8) 4 2) 1 7 (by omega) (by decide) (by simp [erase,gap,full])
  have he : erase (erase (gap 8) 4 2) 8 6 = (fun x => x = 1 ∨ x = 3 ∨ x = 7) := by
    funext x; simp only [erase,gap,full]; apply propext; omega
  rw [← he]
  exact Reach.cons h1 (Reach.cons h2 (Reach.refl _))

theorem terminal9 {n : Nat} (hn : 18 < n) : Reach n (gap 9) (fun x => x = 1 ∨ x = 4) := by
  have h1 := plain (n:=n) (S:=gap 9) 1 8 (by omega) (by decide) (by simp [gap,full])
  let T := erase (gap 9) 9 7
  have h2 := plain (n:=n) (S:=T) 3 5 (by omega) (by decide) (by simp [erase,gap,full,T])
  let U := erase T 8 2
  have h3 := plain (n:=n) (S:=U) 1 4 (by omega) (by decide) (by simp [erase,gap,full,T,U])
  have he : erase U 5 3 = (fun x => x = 1 ∨ x = 4) := by
    funext x; simp only [U,T,erase,gap,full]; apply propext; omega
  rw [← he]
  exact Reach.cons h1 (Reach.cons h2 (Reach.cons h3 (Reach.refl _)))

theorem terminal10 {n : Nat} (hn : 20 < n) : Reach n (gap 10) (fun x => x = 2 ∨ x = 3 ∨ x = 9) := by
  have h1 := plain (n:=n) (S:=gap 10) 1 5 (by omega) (by decide) (by simp [gap,full])
  let T := erase (gap 10) 6 4
  have h2 := plain (n:=n) (S:=T) 1 9 (by omega) (by decide) (by simp [erase,gap,full,T])
  let U := erase T 10 8
  have h3 := plain (n:=n) (S:=U) 2 3 (by omega) (by decide) (by simp [erase,gap,full,T,U])
  have he : erase U 5 1 = (fun x => x = 2 ∨ x = 3 ∨ x = 9) := by
    funext x; simp only [U,T,erase,gap,full]; apply propext; omega
  rw [← he]
  exact Reach.cons h1 (Reach.cons h2 (Reach.cons h3 (Reach.refl _)))

theorem terminal11 {n : Nat} (hn : 22 < n) : Reach n (gap 11) (fun x => x = 1 ∨ x = 5) := by
  have h1 := plain (n:=n) (S:=gap 11) 1 10 (by omega) (by decide) (by simp [gap,full])
  let T := erase (gap 11) 11 9
  have h2 := plain (n:=n) (S:=T) 2 5 (by omega) (by decide) (by simp [erase,gap,full,T])
  let U := erase T 7 3
  have h3 := plain (n:=n) (S:=U) 4 6 (by omega) (by decide) (by simp [erase,gap,full,T,U])
  let V := erase U 10 2
  have h4 := plain (n:=n) (S:=V) 1 5 (by omega) (by decide) (by simp [erase,gap,full,T,U,V])
  have he : erase V 6 4 = (fun x => x = 1 ∨ x = 5) := by
    funext x; simp only [V,U,T,erase,gap,full]; apply propext; omega
  rw [← he]
  exact Reach.cons h1 (Reach.cons h2 (Reach.cons h3 (Reach.cons h4 (Reach.refl _))))

/-- The gap state has an all-order schedule with at most 3 survivors,
    and at most 2 when L is odd. Repetitions in the displayed triple
    are allowed in order to encode the two-class case without finsets. -/
def Small (L : Nat) (S : State) : Prop :=
  ∃ a b c, (L % 2 = 1 → c=b) ∧ ∀ x, S x ↔ x=a ∨ x=b ∨ x=c

theorem gap_small {n L : Nat} (hL : 8 ≤ L) (hn : 2*L < n) : ∃ T, Reach n (gap L) T ∧ Small L T := by
  induction L using Nat.strongRecOn with
  | ind L ih =>
    by_cases large : 12 ≤ L
    · obtain ⟨T, hT, a,b,c,hpar,he⟩ := ih (L-4) (by omega) (by omega) (by omega)
      exact ⟨T, (four_step large hn).trans hT, a,b,c, (by intro h; apply hpar; omega), he⟩
    · have hcases : L=8 ∨ L=9 ∨ L=10 ∨ L=11 := by omega
      rcases hcases with h|h|h|h <;> subst L
      · exact ⟨_, terminal8 hn, 1,3,7, by omega, by intro x; rfl⟩
      · exact ⟨_, terminal9 hn, 1,4,4, by omega, by intro x; simp⟩
      · exact ⟨_, terminal10 hn, 2,3,9, by omega, by intro x; rfl⟩
      · exact ⟨_, terminal11 hn, 1,5,5, by omega, by intro x; simp⟩

theorem large_orders {n m : Nat} (hm : 9 ≤ m) (hn : 2*m < n) :
    ∃ T, Reach n (full m) T ∧ Small (m-1) T := by
  obtain ⟨T,hT,hsmall⟩ := gap_small (n:=n) (L:=m-1) (by omega) (by omega)
  exact ⟨T, (first hm hn).trans hT,hsmall⟩

#print axioms first
#print axioms four_step
#print axioms terminal8
#print axioms terminal9
#print axioms terminal10
#print axioms terminal11
#print axioms gap_small
#print axioms large_orders
end CyclicPeeling81

namespace CyclicPeeling81

theorem tiny4 {n : Nat} (hn : 8 < n) : Reach n (full 4) (fun x => x=1 ∨ x=3) := by
  have h := plain (n:=n) (S:=full 4) 1 3 (by omega) (by decide) (by simp [full])
  have he : erase (full 4) 4 2 = (fun x => x=1 ∨ x=3) := by
    funext x; simp only [erase,full]; apply propext; omega
  rw [← he]; exact Reach.cons h (Reach.refl _)

theorem tiny5 {n : Nat} (hn : 10 < n) : Reach n (full 5) (fun x => x=1 ∨ x=3 ∨ x=5) := by
  have h := plain (n:=n) (S:=full 5) 1 3 (by omega) (by decide) (by simp [full])
  have he : erase (full 5) 4 2 = (fun x => x=1 ∨ x=3 ∨ x=5) := by
    funext x; simp only [erase,full]; apply propext; omega
  rw [← he]; exact Reach.cons h (Reach.refl _)

theorem tiny6 {n : Nat} (hn : 12 < n) : Reach n (full 6) (fun x => x=2 ∨ x=3) := by
  have h1 := plain (n:=n) (S:=full 6) 1 5 (by omega) (by decide) (by simp [full])
  let T := erase (full 6) 6 4
  have h2 := plain (n:=n) (S:=T) 2 3 (by omega) (by decide) (by simp [T,erase,full])
  have he : erase T 5 1 = (fun x => x=2 ∨ x=3) := by
    funext x; simp only [T,erase,full]; apply propext; omega
  rw [← he]; exact Reach.cons h1 (Reach.cons h2 (Reach.refl _))

theorem tiny7 {n : Nat} (hn : 14 < n) : Reach n (full 7) (fun x => x=1 ∨ x=3 ∨ x=6) := by
  have h1 := plain (n:=n) (S:=full 7) 1 3 (by omega) (by decide) (by simp [full])
  let T := erase (full 7) 4 2
  have h2 := plain (n:=n) (S:=T) 1 6 (by omega) (by decide) (by simp [T,erase,full])
  have he : erase T 7 5 = (fun x => x=1 ∨ x=3 ∨ x=6) := by
    funext x; simp only [T,erase,full]; apply propext; omega
  rw [← he]; exact Reach.cons h1 (Reach.cons h2 (Reach.refl _))

theorem tiny8odd : Reach 17 (full 8) (fun x => x=2 ∨ x=8) := by
  have h1 := plain (n:=17) (S:=full 8) 1 4 (by decide) (by decide) (by simp [full])
  let T := erase (full 8) 5 3
  have h2 : Sweep 17 T (erase T 4 1) := by
    apply Sweep.mk T 6 7 4 1 <;> simp [T,erase,full]
  let U := erase T 4 1
  have h3 : Sweep 17 U (erase U 7 6) := by
    apply Sweep.mk U 2 8 7 6 <;> simp [U,T,erase,full]
  have he : erase U 7 6 = (fun x => x=2 ∨ x=8) := by
    funext x; simp only [U,T,erase,full]; apply propext; omega
  rw [← he]; exact Reach.cons h1 (Reach.cons h2 (Reach.cons h3 (Reach.refl _)))

theorem tiny8even : Reach 18 (full 8) (fun x => x=1 ∨ x=7) := by
  have h1 := plain (n:=18) (S:=full 8) 1 4 (by decide) (by decide) (by simp [full])
  let T := erase (full 8) 5 3
  have h2 : Sweep 18 T (erase T 4 2) := by
    apply Sweep.mk T 6 8 4 2 <;> simp [T,erase,full]
  let U := erase T 4 2
  have h3 := plain (n:=18) (S:=U) 1 7 (by decide) (by decide) (by simp [U,T,erase,full])
  have he : erase U 8 6 = (fun x => x=1 ∨ x=7) := by
    funext x; simp only [U,T,erase,full]; apply propext; omega
  rw [← he]; exact Reach.cons h1 (Reach.cons h2 (Reach.cons h3 (Reach.refl _)))

/-- All orders n>=5; m counts nonantipodal distance classes. -/
theorem all_orders {n m : Nat} (hm : 2 ≤ m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ T, Reach n (full m) T ∧ Small (m-1) T := by
  by_cases large : 9 ≤ m
  · exact large_orders large (by omega)
  · have hc : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 := by omega
    rcases hc with h|h|h|h|h|h|h <;> subst m
    · exact ⟨_, Reach.refl _, 1,2,2, by omega, by intro x; simp [full]; omega⟩
    · exact ⟨_, Reach.refl _, 1,2,3, by omega, by intro x; simp [full]; omega⟩
    · exact ⟨_, tiny4 (by omega),1,3,3,by omega,by intro x; simp⟩
    · exact ⟨_, tiny5 (by omega),1,3,5,by omega,by intro x; rfl⟩
    · exact ⟨_, tiny6 (by omega),2,3,3,by omega,by intro x; simp⟩
    · exact ⟨_, tiny7 (by omega),1,3,6,by omega,by intro x; rfl⟩
    · have h' : n=17 ∨ n=18 := by omega
      rcases h' with h|h <;> subst n
      · exact ⟨_,tiny8odd,2,8,8,by omega,by intro x; simp⟩
      · exact ⟨_,tiny8even,1,7,7,by omega,by intro x; simp⟩

#print axioms tiny8odd
#print axioms tiny8even
#print axioms all_orders
end CyclicPeeling81

namespace CyclicPeeling81

/-- A graph is represented by its symmetric adjacency relation on Naturals;
    every constructed graph is supported on vertices 0,...,n-1. -/
abbrev Graph := Nat → Nat → Prop

def addC (n x z : Nat) : Nat := if x+z<n then x+z else x+z-n

def forward (n r x y : Nat) : Prop := x<n ∧ y<n ∧ (x+r=y ∨ x+r=y+n)
def cls (n r x y : Nat) : Prop := forward n r x y ∨ forward n r y x

def pair (u v x y : Nat) : Prop := (u=x ∧ v=y) ∨ (u=y ∧ v=x)

def graph (n : Nat) (S : State) : Graph := fun x y =>
  ∃ r, 0<r ∧ 2*r≤n ∧ (S r ∨ 2*r=n) ∧ cls n r x y

def delete (G : Graph) (u v w z : Nat) : Graph := fun x y =>
  G x y ∧ ¬ pair u z x y ∧ ¬ pair v w x y

/-- All six edges of the K4 must be present before the two opposite
    diagonals u-z and v-w are removed. Distinctness is explicit. -/
inductive Peel : Graph → Graph → Prop where
 | mk (G : Graph) (u v w z : Nat)
    (distinct : u≠v ∧ u≠w ∧ u≠z ∧ v≠w ∧ v≠z ∧ w≠z)
    (live : G u v ∧ G u w ∧ G u z ∧ G v w ∧ G v z ∧ G w z) :
    Peel G (delete G u v w z)

inductive PeelReach : Graph → Graph → Prop where
 | refl (G) : PeelReach G G
 | cons {G H I : Graph} : Peel G H → PeelReach H I → PeelReach G I

theorem PeelReach.trans {G H I : Graph} (h : PeelReach G H) (k : PeelReach H I) : PeelReach G I := by
  induction h with
  | refl => exact k
  | cons h _ ih => exact PeelReach.cons h (ih k)

theorem forward_add {n x i j : Nat} (hx : x<n) (hi : i≤j) (hj : j<n) :
    forward n (j-i) (addC n x i) (addC n x j) := by
  simp only [forward,addC]; split <;> split <;> omega

theorem add_zero {n x : Nat} (h : x<n) : addC n x 0=x := by
  simp [addC,h]

theorem add_injective {n x y r : Nat} (hx : x<n) (hy : y<n) (_hr : r<n)
    (h : addC n x r=addC n y r) : x=y := by
  simp only [addC] at h; split at h <;> split at h <;> omega

theorem add_surjective {n r y : Nat} (hr : r<n) (hy : y<n) :
    ∃ x, x<n ∧ addC n x r=y := by
  by_cases h : r≤y
  · refine ⟨y-r,by omega,?_⟩; simp [addC]; split <;> omega
  · refine ⟨y+n-r,by omega,?_⟩; simp [addC]; split <;> omega

theorem cls_unique {n r s x y : Nat} (hr : 0<r ∧ 2*r≤n) (hs : 0<s ∧ 2*s≤n)
    (h1 : cls n r x y) (h2 : cls n s x y) : r=s := by
  simp only [cls,forward] at *; omega

theorem cls_symm {n r x y : Nat} (h : cls n r x y) : cls n r y x := by
  exact h.elim Or.inr Or.inl

theorem forward_unique {n r x y z : Nat} (_hr : r<n)
    (h1 : forward n r x y) (h2 : forward n r x z) : y=z := by
  simp only [forward] at *; omega

theorem forward_no_reverse {n r x y : Nat} (hr : 0<r ∧ 2*r<n)
    (h1 : forward n r x y) (h2 : forward n r y x) : False := by
  simp only [forward] at *; omega

theorem forward_fold {n r s x y : Nat} (h : forward n r x y)
    (hs : s=r ∨ s+r=n) : cls n s x y := by
  simp only [cls,forward] at *; omega

theorem cls_not_loop {n r x y : Nat} (hr : 0<r ∧ 2*r≤n) (h : cls n r x y) : x≠y := by
  simp only [cls,forward] at *; omega

theorem pair_class {n r u v x y : Nat} (h : cls n r u v) (hp : pair u v x y) : cls n r x y := by
  rcases hp with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact h
  · exact cls_symm h

/-- Reversal cannot duplicate a translated nonantipodal edge. -/
theorem pair_forward_injective {n r u v x y : Nat} (hr : 0<r ∧ 2*r<n)
    (h1 : forward n r u v) (h2 : forward n r x y) (hp : pair u v x y) : u=x := by
  rcases hp with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rfl
  · exact False.elim (forward_no_reverse hr h1 h2)

def diag1 (n a b t x y : Nat) : Prop := pair t (addC n t (a+b)) x y
def diag2 (n a b t x y : Nat) : Prop := pair (addC n t a) (addC n t b) x y

structure Params (n a b c d : Nat) : Prop where
  hab : 0<a ∧ a<b ∧ 2*b<n
  hc : 0<c ∧ 2*c<n ∧ (c=a+b ∨ c+a+b=n)
  hd : d=b-a
  hneq : a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d

theorem param_bounds {n a b c d : Nat} (P : Params n a b c d) :
    0<a ∧ 2*a<n ∧ 0<b ∧ 2*b<n ∧ 0<c ∧ 2*c<n ∧ 0<d ∧ 2*d<n ∧ a+b<n := by
  have := P.hab; have := P.hc; have := P.hd; omega

theorem diag1_forward {n a b c d t : Nat} (P : Params n a b c d) (ht : t<n) :
    forward n (a+b) t (addC n t (a+b)) := by
  have hb := param_bounds P
  have h := forward_add (i:=0) (j:=a+b) ht (by omega) (by omega)
  simpa [add_zero ht] using h

theorem diag2_forward {n a b c d t : Nat} (P : Params n a b c d) (ht : t<n) :
    forward n d (addC n t a) (addC n t b) := by
  have hb := param_bounds P; have h := P.hab
  simpa [P.hd] using forward_add (i:=a) (j:=b) ht (by omega) (by omega)

theorem diag1_class {n a b c d t x y : Nat} (P : Params n a b c d) (ht : t<n)
    (h : diag1 n a b t x y) : cls n c x y := by
  exact pair_class (forward_fold (diag1_forward P ht) (by have := P.hc; omega)) h

theorem diag2_class {n a b c d t x y : Nat} (P : Params n a b c d) (ht : t<n)
    (h : diag2 n a b t x y) : cls n d x y := by
  exact pair_class (Or.inl (diag2_forward P ht)) h

theorem diag1_distinct {n a b c d s t : Nat} (P : Params n a b c d) (hs : s<n) (ht : t<n)
    (h : diag1 n a b s t (addC n t (a+b))) : s=t := by
  have f1 := diag1_forward P hs; have f2 := diag1_forward P ht; have hc := P.hc
  unfold diag1 pair at h
  simp only [forward] at *; omega

theorem diag2_distinct {n a b c d s t : Nat} (P : Params n a b c d) (hs : s<n) (ht : t<n)
    (h : diag2 n a b s (addC n t a) (addC n t b)) : s=t := by
  have hb := param_bounds P
  have he := pair_forward_injective (r:=d) (by omega) (diag2_forward P hs) (diag2_forward P ht) h
  exact add_injective hs ht (by omega) he

theorem forward_as_add {n r x y : Nat} (h : forward n r x y) : addC n x r=y := by
  obtain ⟨hx,hy,h⟩ := h
  unfold addC
  split <;> omega

theorem complement_forward {n r s x y : Nat} (h : forward n r x y) (hs : r+s=n) :
    forward n s y x := by
  simp only [forward] at *; omega

/-- Every undirected edge in folded class c appears in the first diagonal
    sweep, including the wrapped sum case c+a+b=n. -/
theorem diag1_cover {n a b c d x y : Nat} (P : Params n a b c d) (h : cls n c x y) :
    ∃ t, t<n ∧ diag1 n a b t x y := by
  have hc := P.hc
  rcases h with h|h
  · rcases hc.2.2 with he|he
    · have h' : forward n (a+b) x y := by rwa [← he]
      exact ⟨x,h.1,Or.inl ⟨rfl,forward_as_add h'⟩⟩
    · have h' := complement_forward h (s:=a+b) (by omega)
      exact ⟨y,h.2.1,Or.inr ⟨rfl,forward_as_add h'⟩⟩
  · rcases hc.2.2 with he|he
    · have h' : forward n (a+b) y x := by rwa [← he]
      exact ⟨y,h.1,Or.inr ⟨rfl,forward_as_add h'⟩⟩
    · have h' := complement_forward h (s:=a+b) (by omega)
      exact ⟨x,h.2.1,Or.inl ⟨rfl,forward_as_add h'⟩⟩

theorem diag2_cover {n a b c d x y : Nat} (P : Params n a b c d) (h : cls n d x y) :
    ∃ t, t<n ∧ diag2 n a b t x y := by
  have hb := param_bounds P
  rcases h with h|h
  · obtain ⟨t,ht,he⟩ := add_surjective (n:=n) (r:=a) (y:=x) (by omega) h.1
    have f := diag2_forward P ht
    rw [he] at f
    have he2 := forward_unique (by omega) f h
    exact ⟨t,ht,Or.inl ⟨he,he2⟩⟩
  · obtain ⟨t,ht,he⟩ := add_surjective (n:=n) (r:=a) (y:=y) (by omega) h.1
    have f := diag2_forward P ht
    rw [he] at f
    have he2 := forward_unique (by omega) f h
    exact ⟨t,ht,Or.inr ⟨he,he2⟩⟩

/-- The state after exactly k translations, not after a finite-order test. -/
def phase (n : Nat) (S : State) (a b k : Nat) : Graph := fun x y =>
  graph n S x y ∧ ∀ t, t<k → ¬ diag1 n a b t x y ∧ ¬ diag2 n a b t x y

theorem phase_side {n a b c d k r x y : Nat} (P : Params n a b c d) (hk : k≤n)
    {S : State} (hr : r=a ∨ r=b) (hS : S r) (hxy : cls n r x y) :
    phase n S a b k x y := by
  have hb := param_bounds P; have hn := P.hneq
  have hrc : 0<r ∧ 2*r≤n := by omega
  refine ⟨⟨r,hrc.1,hrc.2,Or.inl hS,hxy⟩,?_⟩
  intro t ht; constructor
  · intro h; have he := cls_unique hrc (by omega) hxy (diag1_class P (by omega) h); omega
  · intro h; have he := cls_unique hrc (by omega) hxy (diag2_class P (by omega) h); omega

theorem phase_d1 {n a b c d k : Nat} (P : Params n a b c d) (hk : k<n)
    {S : State} (hS : S c) : phase n S a b k k (addC n k (a+b)) := by
  have hb := param_bounds P; have hn := P.hneq
  have hxy : cls n c k (addC n k (a+b)) := diag1_class P hk (Or.inl ⟨rfl,rfl⟩)
  refine ⟨⟨c,by omega,by omega,Or.inl hS,hxy⟩,?_⟩
  intro t ht; constructor
  · intro h; have he := diag1_distinct P (by omega) hk h; omega
  · intro h; have he := cls_unique (by omega) (by omega) hxy (diag2_class P (by omega) h); omega

theorem phase_d2 {n a b c d k : Nat} (P : Params n a b c d) (hk : k<n)
    {S : State} (hS : S d) : phase n S a b k (addC n k a) (addC n k b) := by
  have hb := param_bounds P; have hn := P.hneq
  have hxy : cls n d (addC n k a) (addC n k b) := diag2_class P hk (Or.inl ⟨rfl,rfl⟩)
  refine ⟨⟨d,by omega,by omega,Or.inl hS,hxy⟩,?_⟩
  intro t ht; constructor
  · intro h; have he := cls_unique (by omega) (by omega) hxy (diag1_class P (by omega) h); omega
  · intro h; have he := diag2_distinct P (by omega) hk h; omega

theorem phase_step {n a b c d k : Nat} (P : Params n a b c d) (hk : k<n)
    {S : State} (hS : S a ∧ S b ∧ S c ∧ S d) :
    Peel (phase n S a b k) (phase n S a b (k+1)) := by
  have hb := param_bounds P; have hab := P.hab
  let u := k; let v := addC n k a; let w := addC n k b; let z := addC n k (a+b)
  have huv : cls n a u v := by
    have h := forward_add (i:=0) (j:=a) hk (by omega) (by omega)
    exact Or.inl (by simpa [u,v,add_zero hk] using h)
  have huw : cls n b u w := by
    have h := forward_add (i:=0) (j:=b) hk (by omega) (by omega)
    exact Or.inl (by simpa [u,w,add_zero hk] using h)
  have hvz : cls n b v z := by
    have h := forward_add (i:=a) (j:=a+b) hk (by omega) (by omega)
    have he : a+b-a=b := by omega
    exact Or.inl (by simpa [v,z,he] using h)
  have hwz : cls n a w z := by
    have h := forward_add (i:=b) (j:=a+b) hk (by omega) (by omega)
    have he : a+b-b=a := by omega
    exact Or.inl (by simpa [w,z,he] using h)
  have huz : cls n c u z := diag1_class P hk (Or.inl ⟨rfl,rfl⟩)
  have hvw : cls n d v w := diag2_class P hk (Or.inl ⟨rfl,rfl⟩)
  have distinct : u≠v ∧ u≠w ∧ u≠z ∧ v≠w ∧ v≠z ∧ w≠z :=
    ⟨cls_not_loop (by omega) huv,cls_not_loop (by omega) huw,cls_not_loop (by omega) huz,
     cls_not_loop (by omega) hvw,cls_not_loop (by omega) hvz,cls_not_loop (by omega) hwz⟩
  have live : phase n S a b k u v ∧ phase n S a b k u w ∧ phase n S a b k u z ∧
      phase n S a b k v w ∧ phase n S a b k v z ∧ phase n S a b k w z :=
    ⟨phase_side P (by omega) (Or.inl rfl) hS.1 huv,
     phase_side P (by omega) (Or.inr rfl) hS.2.1 huw,
     phase_d1 P hk hS.2.2.1, phase_d2 P hk hS.2.2.2,
     phase_side P (by omega) (Or.inr rfl) hS.2.1 hvz,
     phase_side P (by omega) (Or.inl rfl) hS.1 hwz⟩
  have he : delete (phase n S a b k) u v w z = phase n S a b (k+1) := by
    funext x y; apply propext
    change (phase n S a b k x y ∧ ¬ diag1 n a b k x y ∧ ¬ diag2 n a b k x y) ↔ _
    constructor
    · rintro ⟨⟨hg,hprev⟩,h1,h2⟩
      refine ⟨hg,?_⟩; intro t ht
      by_cases h : t=k
      · subst t; exact ⟨h1,h2⟩
      · exact hprev t (by omega)
    · rintro ⟨hg,hprev⟩
      exact ⟨⟨hg,fun t ht => hprev t (by omega)⟩,(hprev k (by omega)).1,(hprev k (by omega)).2⟩
  rw [← he]
  exact Peel.mk _ _ _ _ _ distinct live

theorem phase_start (n : Nat) (S : State) (a b : Nat) : phase n S a b 0 = graph n S := by
  funext x y; apply propext; simp [phase]

theorem phase_finish {n a b c d : Nat} (P : Params n a b c d) {S : State} :
    phase n S a b n = graph n (erase S c d) := by
  funext x y; apply propext
  have hb := param_bounds P
  constructor
  · rintro ⟨⟨r,hr,h2,hS,hxy⟩,hprev⟩
    have hrc : r≠c := by
      intro he; subst r
      obtain ⟨t,ht,h⟩ := diag1_cover P hxy
      exact (hprev t ht).1 h
    have hrd : r≠d := by
      intro he; subst r
      obtain ⟨t,ht,h⟩ := diag2_cover P hxy
      exact (hprev t ht).2 h
    refine ⟨r,hr,h2,?_,hxy⟩
    exact hS.elim (fun h => Or.inl ⟨h,hrc,hrd⟩) Or.inr
  · rintro ⟨r,hr,h2,hS,hxy⟩
    have hrc : r≠c := by rcases hS with h|h; exact h.2.1; omega
    have hrd : r≠d := by rcases hS with h|h; exact h.2.2; omega
    refine ⟨⟨r,hr,h2,hS.elim (fun h => Or.inl h.1) Or.inr,hxy⟩,?_⟩
    intro t ht; constructor
    · intro h; exact hrc (cls_unique ⟨hr,h2⟩ (by omega) hxy (diag1_class P ht h))
    · intro h; exact hrd (cls_unique ⟨hr,h2⟩ (by omega) hxy (diag2_class P ht h))

theorem phase_reach {n a b c d : Nat} (P : Params n a b c d) {S : State}
    (hS : S a ∧ S b ∧ S c ∧ S d) {k : Nat} (hk : k≤n) :
    PeelReach (phase n S a b 0) (phase n S a b k) := by
  induction k with
  | zero => exact PeelReach.refl _
  | succ k ih =>
    exact (ih (by omega)).trans (PeelReach.cons (phase_step P (by omega) hS) (PeelReach.refl _))

theorem sweep_sound {n : Nat} {S T : State} (h : Sweep n S T) : PeelReach (graph n S) (graph n T) := by
  cases h with
  | mk a b c d hab hc hd hneq hlive =>
    let P : Params n a b c d := ⟨hab,hc,hd,hneq⟩
    have h := phase_reach P hlive (k:=n) (by omega)
    rwa [phase_start, phase_finish P] at h

theorem reach_sound {n : Nat} {S T : State} (h : Reach n S T) : PeelReach (graph n S) (graph n T) := by
  induction h with
  | refl => exact PeelReach.refl _
  | cons h _ ih => exact (sweep_sound h).trans ih

def complete (n : Nat) : Graph := fun x y => x<n ∧ y<n ∧ x≠y

theorem graph_full {n m : Nat} (hn : n=2*m+1 ∨ n=2*m+2) : graph n (full m) = complete n := by
  funext x y; apply propext
  constructor
  · rintro ⟨r,hr,h2,_,hxy⟩
    have hneq := cls_not_loop ⟨hr,h2⟩ hxy
    rcases hxy with h|h
    · exact ⟨h.1,h.2.1,hneq⟩
    · exact ⟨h.2.1,h.1,hneq⟩
  · rintro ⟨hx,hy,hneq⟩
    let d := if x<y then y-x else x-y
    have hd : 0<d ∧ d<n := by dsimp [d]; split <;> omega
    have hdir : cls n d x y := by simp only [d,cls,forward]; split <;> omega
    let r := if 2*d≤n then d else n-d
    have hr : 0<r ∧ 2*r≤n ∧ (r=d ∨ r+d=n) := by dsimp [r]; split <;> omega
    have hxy : cls n r x y := by
      rcases hdir with h|h
      · exact forward_fold h hr.2.2
      · exact cls_symm (forward_fold h hr.2.2)
    exact ⟨r,hr.1,hr.2.1,by simp [full]; omega,hxy⟩

/-- Actual K4 graph reachability for every order n>=5, not a scalar-only
    surrogate. The terminal graph contains at most three nonantipodal
    classes (two when m is even) plus the untouched antipodal class. -/
theorem graph_all_orders {n m : Nat} (hm : 2≤m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ T, PeelReach (complete n) (graph n T) ∧ Small (m-1) T := by
  obtain ⟨T,hreach,hsmall⟩ := all_orders hm hn
  have h := reach_sound hreach
  rw [graph_full hn] at h
  exact ⟨T,h,hsmall⟩

#print axioms phase_step
#print axioms phase_finish
#print axioms sweep_sound
#print axioms reach_sound
#print axioms graph_full
#print axioms graph_all_orders
end CyclicPeeling81

namespace CyclicPeeling81

/-- Canonical unoriented edge representation. -/
def edgeRep (n r t : Nat) : Nat × Nat :=
  (min t (addC n t r), max t (addC n t r))

def edgeList (n r len : Nat) : List (Nat × Nat) := (List.range len).map (edgeRep n r)

theorem edgeList_length (n r len : Nat) : (edgeList n r len).length = len := by
  simp [edgeList]

theorem edgeList_mem {n r x y : Nat} (hxy : x<y) (h : cls n r x y) :
    (x,y) ∈ edgeList n r n := by
  apply List.mem_map.mpr
  rcases h with h|h
  · refine ⟨x,List.mem_range.mpr h.1,?_⟩
    simp [edgeRep,forward_as_add h,Nat.min_eq_left (by omega : x≤y),Nat.max_eq_right (by omega : x≤y)]
  · refine ⟨y,List.mem_range.mpr h.1,?_⟩
    simp [edgeRep,forward_as_add h,Nat.min_eq_right (by omega : x≤y),Nat.max_eq_left (by omega : x≤y)]

theorem antipodal_list_mem {n r x y : Nat} (hr : 2*r=n) (hxy : x<y) (h : cls n r x y) :
    (x,y) ∈ edgeList n r r := by
  have he : x+r=y := by simp only [cls,forward] at h; omega
  have hx : x<r := by simp only [cls,forward] at h; omega
  have h' : forward n r x y := by simp only [cls,forward] at h; exact ⟨by omega,by omega,Or.inl he⟩
  refine List.mem_map.mpr ⟨x,List.mem_range.mpr hx,?_⟩
  simp [edgeRep,forward_as_add h',Nat.min_eq_left (by omega : x≤y),Nat.max_eq_right (by omega : x≤y)]

/-- Number of classes times n, plus the exact antipodal allowance. -/
def allowance (n m : Nat) : Nat := (if m%2=0 then 2 else 3)*n + (if n%2=0 then n/2 else 0)

def edgeCover (G : Graph) (E : List (Nat × Nat)) : Prop := ∀ x y, x<y → G x y → (x,y) ∈ E

theorem small_cover {n m : Nat} (hm : 2≤m) (_hn : n=2*m+1 ∨ n=2*m+2) {S : State}
    (hsmall : Small (m-1) S) : ∃ E, edgeCover (graph n S) E ∧ E.length ≤ allowance n m := by
  obtain ⟨a,b,c,hpar,he⟩ := hsmall
  let A := if n%2=0 then edgeList n (n/2) (n/2) else []
  have hAlen : A.length = (if n%2=0 then n/2 else 0) := by
    simp only [A]; split <;> simp [edgeList_length]
  have hAnti (r x y : Nat) (hr : 2*r=n) (hxy : x<y) (h : cls n r x y) : (x,y)∈A := by
    have hn' : n%2=0 := by omega
    have hr' : r=n/2 := by omega
    simpa [A,hn',← hr'] using antipodal_list_mem hr hxy h
  by_cases hm' : m%2=0
  · have hc : c=b := hpar (by omega)
    refine ⟨edgeList n a n ++ edgeList n b n ++ A,?_,?_⟩
    · intro x y hxy hG
      obtain ⟨r,_,_,hS,hcls⟩ := hG
      simp only [List.mem_append]
      rcases hS with hS|hS
      · have h' := (he r).mp hS
        rw [hc,or_self] at h'
        rcases h' with rfl|rfl
        · exact Or.inl (Or.inl (edgeList_mem hxy hcls))
        · exact Or.inl (Or.inr (edgeList_mem hxy hcls))
      · exact Or.inr (hAnti r x y hS hxy hcls)
    · simp [allowance,hm',edgeList_length,hAlen]; omega
  · refine ⟨edgeList n a n ++ edgeList n b n ++ edgeList n c n ++ A,?_,?_⟩
    · intro x y hxy hG
      obtain ⟨r,_,_,hS,hcls⟩ := hG
      simp only [List.mem_append]
      rcases hS with hS|hS
      · rcases (he r).mp hS with rfl|rfl|rfl
        · exact Or.inl (Or.inl (Or.inl (edgeList_mem hxy hcls)))
        · exact Or.inl (Or.inl (Or.inr (edgeList_mem hxy hcls)))
        · exact Or.inl (Or.inr (edgeList_mem hxy hcls))
      · exact Or.inr (hAnti r x y hS hxy hcls)
    · simp [allowance,hm',edgeList_length,hAlen]; omega

theorem cover_all_orders {n m : Nat} (hm : 2≤m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ G E, PeelReach (complete n) G ∧ edgeCover G E ∧ E.length ≤ allowance n m := by
  obtain ⟨T,hreach,hsmall⟩ := graph_all_orders hm hn
  obtain ⟨E,hE,hbound⟩ := small_cover hm hn hsmall
  exact ⟨_,E,hreach,hE,hbound⟩

theorem allowance_uniform (n m : Nat) : 2*allowance n m≤7*n := by
  unfold allowance; split <;> split <;> omega

theorem allowance_residues {n m : Nat} (hn : n=2*m+1 ∨ n=2*m+2) :
    (n%4=1 → allowance n m=2*n) ∧
    (n%4=3 → allowance n m=3*n) ∧
    (n%4=2 → 2*allowance n m=5*n) ∧
    (n%4=0 → 2*allowance n m=7*n) := by
  unfold allowance; split <;> split <;> omega

#print axioms edgeList_mem
#print axioms antipodal_list_mem
#print axioms small_cover
#print axioms cover_all_orders
#print axioms allowance_uniform
#print axioms allowance_residues
end CyclicPeeling81

namespace CyclicPeeling81

structure Quad where
  u : Nat
  v : Nat
  w : Nat
  z : Nat

def Quad.distinct (q : Quad) : Prop := q.u≠q.v ∧ q.u≠q.w ∧ q.u≠q.z ∧ q.v≠q.w ∧ q.v≠q.z ∧ q.w≠q.z

def Quad.cut (q : Quad) : Graph := fun x y => pair q.u q.z x y ∨ pair q.v q.w x y

def Quad.cross (q : Quad) : Graph := fun x y =>
  pair q.u q.v x y ∨ pair q.u q.w x y ∨ pair q.v q.z x y ∨ pair q.w q.z x y

def Quad.allEdges (q : Quad) : Graph := fun x y => q.cut x y ∨ q.cross x y

def Symm (G : Graph) : Prop := ∀ x y, G x y → G y x

def subsetG (G H : Graph) : Prop := ∀ x y, G x y → H x y

def disjointG (G H : Graph) : Prop := ∀ x y, G x y → H x y → False

def cutUnion (qs : List Quad) : Graph := fun x y => ∃ q, q∈qs ∧ q.cut x y

/-- The order here is the deletion order: earlier cuts avoid all edges of
    later K4s. In the reverse order each matching is induced in its suffix. -/
def ReverseOrdered : List Quad → Prop
  | [] => True
  | q::rest => q.distinct ∧ (∀ r, r∈rest → disjointG q.cut r.allEdges) ∧ ReverseOrdered rest

theorem pair_swap {u v x y : Nat} (h : pair u v x y) : pair u v y x := by
  exact h.elim Or.inr Or.inl

theorem pair_live {G : Graph} (hSym : Symm G) {u v x y : Nat} (h : G u v) (hp : pair u v x y) : G x y := by
  rcases hp with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact h
  · exact hSym _ _ h

theorem delete_symm {G : Graph} (hSym : Symm G) (q : Quad) : Symm (delete G q.u q.v q.w q.z) := by
  intro x y h
  exact ⟨hSym _ _ h.1,fun hp => h.2.1 (pair_swap hp),fun hp => h.2.2 (pair_swap hp)⟩

theorem quad_all_live {G : Graph} (hSym : Symm G) (q : Quad)
    (h : G q.u q.v ∧ G q.u q.w ∧ G q.u q.z ∧ G q.v q.w ∧ G q.v q.z ∧ G q.w q.z) :
    subsetG q.allEdges G := by
  intro x y hq
  rcases hq with hq|hq
  · rcases hq with hq|hq
    · exact pair_live hSym h.2.2.1 hq
    · exact pair_live hSym h.2.2.2.1 hq
  · rcases hq with hq|hq|hq|hq
    · exact pair_live hSym h.1 hq
    · exact pair_live hSym h.2.1 hq
    · exact pair_live hSym h.2.2.2.2.1 hq
    · exact pair_live hSym h.2.2.2.2.2 hq

theorem quad_cut_cross (q : Quad) (hd : q.distinct) : disjointG q.cut q.cross := by
  intro x y h1 h2
  simp only [Quad.cut,Quad.cross,pair,Quad.distinct] at *
  omega

theorem delete_disjoint (G : Graph) (q : Quad) : disjointG q.cut (delete G q.u q.v q.w q.z) := by
  intro x y hcut hdel
  exact hcut.elim hdel.2.1 hdel.2.2

/-- Reconstruct the ordered matchings from actual peel reachability. All
    removed matching edges are disjoint, no earlier cut is a later cross
    edge, and their union is exactly the original graph minus the remainder. -/
theorem trace_of_reach {G H : Graph} (h : PeelReach G H) (hSym : Symm G) :
    ∃ qs, ReverseOrdered qs ∧
      (∀ q, q∈qs → subsetG q.allEdges G) ∧
      disjointG (cutUnion qs) H ∧
      (∀ x y, G x y ↔ H x y ∨ cutUnion qs x y) := by
  induction h with
  | refl G =>
    refine ⟨[],trivial,?_,?_,?_⟩
    · simp
    · intro x y h; simp [cutUnion] at h
    · intro x y; simp [cutUnion]
  | @cons G J H hp _ ih =>
    cases hp with
    | mk u v w z hd hl =>
      let q : Quad := ⟨u,v,w,z⟩
      let J := delete G u v w z
      have hAll : subsetG q.allEdges G := quad_all_live hSym q hl
      obtain ⟨qs,hord,hlive,hdis,hu⟩ := ih (delete_symm hSym q)
      have hsub : subsetG H J := fun x y h => (hu x y).mpr (Or.inl h)
      refine ⟨q::qs,?_,?_,?_,?_⟩
      · refine ⟨hd,?_,hord⟩
        intro r hr x y hq hr'
        exact delete_disjoint G q x y hq (hlive r hr x y hr')
      · intro r hr x y hxy
        rcases List.mem_cons.mp hr with hr|hr
        · subst r; exact hAll x y hxy
        · exact (hlive r hr x y hxy).1
      · intro x y hcut hH
        obtain ⟨r,hr,hxy⟩ := hcut
        rcases List.mem_cons.mp hr with hr|hr
        · subst r; exact delete_disjoint G q x y hxy (hsub x y hH)
        · exact hdis x y ⟨r,hr,hxy⟩ hH
      · intro x y; constructor
        · intro hG
          by_cases hcut : q.cut x y
          · exact Or.inr ⟨q,List.mem_cons_self, hcut⟩
          · have hJ : J x y := ⟨hG,fun h => hcut (Or.inl h),fun h => hcut (Or.inr h)⟩
            rcases (hu x y).mp hJ with hH|hcut'
            · exact Or.inl hH
            · obtain ⟨r,hr,hr'⟩ := hcut'
              exact Or.inr ⟨r,List.mem_cons_of_mem q hr,hr'⟩
        · intro h
          rcases h with hH|hcut
          · exact (hsub x y hH).1
          · obtain ⟨r,hr,hr'⟩ := hcut
            rcases List.mem_cons.mp hr with hr|hr
            · subst r; exact hAll x y (Or.inl hr')
            · exact (hlive r hr x y (Or.inl hr')).1

/-- For all n >= 5 the original ordered decomposition exists. Its
    uncovered edges have a finite cover of at most the claimed bound.
    `ReverseOrdered` is exactly the suffix-induced matching condition
    read backwards; `quad_cut_cross` handles the two edges of the same
    matching. -/
theorem original_question {n m : Nat} (hm : 2≤m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ G E qs, ReverseOrdered qs ∧
      (∀ q, q∈qs → subsetG q.allEdges (complete n)) ∧
      disjointG (cutUnion qs) G ∧
      (∀ x y, complete n x y ↔ G x y ∨ cutUnion qs x y) ∧
      edgeCover G E ∧ 2*E.length≤7*n := by
  obtain ⟨G,E,hreach,hE,hbound⟩ := cover_all_orders hm hn
  have hsym : Symm (complete n) := by intro x y h; exact ⟨h.2.1,h.1,Ne.symm h.2.2⟩
  obtain ⟨qs,hord,hlive,hdis,hu⟩ := trace_of_reach hreach hsym
  have h := allowance_uniform n m
  exact ⟨G,E,qs,hord,hlive,hdis,hu,hE,by omega⟩

#print axioms quad_cut_cross
#print axioms trace_of_reach
#print axioms original_question
end CyclicPeeling81

namespace CyclicPeeling81

/-- The order in the paper: each two-edge matching is induced in the
    union of itself and all subsequent matchings, and the matchings
    are edge-disjoint. -/
def Ordered : List Quad → Prop
  | [] => True
  | q::rest => q.distinct ∧ (∀ r, r∈rest → disjointG r.cut q.allEdges) ∧ Ordered rest

theorem ordered_append_one {qs : List Quad} {q : Quad} (h : Ordered qs) (hd : q.distinct)
    (hdis : ∀ r, r∈qs → disjointG q.cut r.allEdges) : Ordered (qs++[q]) := by
  induction qs with
  | nil => exact ⟨hd,by simp,trivial⟩
  | cons r rs ih =>
    refine ⟨h.1,?_,ih h.2.2 (fun p hp => hdis p (List.mem_cons_of_mem r hp))⟩
    intro p hp
    rcases List.mem_append.mp hp with hp|hp
    · exact h.2.1 p hp
    · have he : p=q := by simpa using hp
      subst p
      exact hdis r List.mem_cons_self

theorem reverse_order {qs : List Quad} (h : ReverseOrdered qs) : Ordered qs.reverse := by
  induction qs with
  | nil => trivial
  | cons q qs ih =>
    rw [List.reverse_cons]
    exact ordered_append_one (ih h.2.2) h.1 (fun r hr => h.2.1 r (List.mem_reverse.mp hr))

/-- A direct source-level formulation, without graph-reachability or
    distance-class assumptions. The ordered matching list is on n
    vertices, and E covers every uncovered unordered edge. -/
def LinearOrderedDeficiency (n : Nat) : Prop :=
  ∃ (qs : List Quad) (E : List (Nat×Nat)), Ordered qs ∧
    (∀ q, q∈qs → subsetG q.allEdges (complete n)) ∧
    (∀ x y, x<y → complete n x y → ¬ cutUnion qs x y → (x,y)∈E) ∧
    2*E.length≤7*n

theorem literal_source_all_n (n : Nat) (hn : 1≤n) : LinearOrderedDeficiency n := by
  by_cases h : 5≤n
  · let m := (n-1)/2
    have hm : 2≤m := by dsimp [m]; omega
    have he : n=2*m+1 ∨ n=2*m+2 := by dsimp [m]; omega
    obtain ⟨G,E,qs,hord,hlive,_,hu,hcov,hbound⟩ := original_question hm he
    refine ⟨qs.reverse,E,reverse_order hord,?_,?_,hbound⟩
    · intro q hq; exact hlive q (List.mem_reverse.mp hq)
    · intro x y hxy hG hno
      rcases (hu x y).mp hG with hG|hcut
      · exact hcov x y hxy hG
      · obtain ⟨q,hq,hcut⟩ := hcut
        exact False.elim (hno ⟨q,List.mem_reverse.mpr hq,hcut⟩)
  · by_cases h1 : n=1
    · refine ⟨[],[],trivial,by simp,?_,by simp⟩
      intro x y hxy hG _; simp only [complete] at hG; omega
    · refine ⟨[],[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)],trivial,by simp,?_,?_⟩
      · intro x y hxy hG _; simp [complete] at hG; simp; omega
      · simp; omega

#print axioms ordered_append_one
#print axioms reverse_order
#print axioms literal_source_all_n
end CyclicPeeling81

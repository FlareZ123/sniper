import Std

namespace MarkerSubdivision32

abbrev C := Fin 3
abbrev Profile := C → Int

def one (c : C) : Profile := fun i => if i = c then 1 else 0
def pair (a b : C) : Profile := fun i => one a i + one b i

def unitSep (P Q : Profile) : Prop := ∃ i, P i - Q i = 1 ∨ P i - Q i = -1

def primitive (P Q : Profile) : Prop := ∀ n : Int, 2 ≤ n → ∃ i, ¬ n ∣ (P i - Q i)

theorem unit_primitive {P Q : Profile} (h : unitSep P Q) : primitive P Q := by
  obtain ⟨i,hi⟩ := h
  intro n hn
  refine ⟨i,?_⟩
  intro hd
  rcases hi with h | h
  · rw [h] at hd
    have hb := Int.le_of_dvd (by omega : (0:Int)<1) hd
    omega
  · rw [h] at hd
    have hd' : n ∣ (1:Int) := Int.dvd_neg.mp hd
    have hb := Int.le_of_dvd (by omega : (0:Int)<1) hd'
    omega

theorem marker_unit {P : Profile} {m a b : C} (h : P m = 1)
    (hc : (a = m ∧ b = m) ∨ (a ≠ m ∧ b ≠ m)) : unitSep P (pair a b) := by
  refine ⟨m,?_⟩
  rcases hc with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · subst a; subst b; simp [pair,one,h]
  · have hma : m ≠ a := Ne.symm ha
    have hmb : m ≠ b := Ne.symm hb
    simp [pair,one,h,hma,hmb]

theorem root_even_marker {P : Profile} {m a b : C} (h : P m = 0 ∨ P m = 2)
    (hc : (a = m ∧ b ≠ m) ∨ (a ≠ m ∧ b = m)) : unitSep P (pair a b) := by
  refine ⟨m,?_⟩
  rcases h with h | h <;> rcases hc with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · simp [pair,one,h,ha,Ne.symm hb]
  · simp [pair,one,h,hb,Ne.symm ha]
  · simp [pair,one,h,ha,Ne.symm hb]
  · simp [pair,one,h,hb,Ne.symm ha]

theorem internal_unit {a b c : C} (h : a ≠ c) : unitSep (pair a b) (pair b c) := by
  refine ⟨a,?_⟩
  simp [pair,one,h]

theorem leaf_unit (a b : C) : unitSep (pair a b) (one a) := by
  refine ⟨b,?_⟩
  by_cases hab : b=a <;> simp [pair,one,hab]

theorem marker_leaf {P : Profile} {m a : C} (h : P m = 1) (ha : a ≠ m) :
    unitSep P (one a) := by
  refine ⟨m,?_⟩
  simp [one,h,Ne.symm ha]

theorem double_marker_leaf {P : Profile} {m : C} (h : P m = 2) :
    unitSep P (one m) := by
  refine ⟨m,?_⟩; simp [one,h]

-- If a common divisor divides 2 and one odd coordinate it is impossible.
theorem two_and_odd {P Q : Profile} {m i : C}
    (h2 : P m - Q m = 2) (hodd : (P i - Q i) % 2 = 1) : primitive P Q := by
  intro n hn
  by_cases hd : n ∣ (P m - Q m)
  · have hle : n ≤ 2 := by
      rw [h2] at hd
      exact Int.le_of_dvd (by omega) hd
    have heq : n=2 := by omega
    subst n
    refine ⟨i,?_⟩
    intro hi
    have hz := Int.emod_eq_zero_of_dvd hi
    omega
  · exact ⟨m,hd⟩

-- Consecutive coordinates exclude every common divisor >=2.
theorem consecutive_primitive {P Q : Profile} {i j : C}
    (h : (P i - Q i) - (P j - Q j) = 1 ∨ (P i - Q i) - (P j - Q j) = -1) :
    primitive P Q := by
  intro n hn
  by_cases hi : n ∣ (P i - Q i)
  · refine ⟨j,?_⟩
    intro hj
    have hd := Int.dvd_sub hi hj
    rcases h with h | h
    · rw [h] at hd
      have hb := Int.le_of_dvd (by omega : (0:Int)<1) hd
      omega
    · rw [h] at hd
      have hd' : n ∣ (1:Int) := Int.dvd_neg.mp hd
      have hb := Int.le_of_dvd (by omega : (0:Int)<1) hd'
      omega
  · exact ⟨i,hi⟩

-- In a two-marker root (marker color 2), if the degree is even,
-- any nonmarker leaf has an odd coordinate other than marker 2.
theorem root_even_degree_leaf (x y : Int) (h : (x+y)%2=0) :
    primitive (fun i : C => if i=0 then x else if i=1 then y else 2) (one 0) := by
  by_cases hy : y%2=1
  · apply two_and_odd (m:=2) (i:=1) <;> simp [one,hy]
  · have hx : (x-1)%2=1 := by omega
    apply two_and_odd (m:=2) (i:=0) <;> simp [one,hx]

theorem root_odd_degree_leaf (x y : Int) (hy : y%2=1) :
    primitive (fun i : C => if i=0 then x else if i=1 then y else 2) (one 0) := by
  apply two_and_odd (m:=2) (i:=1) <;> simp [one,hy]

-- The exceptional triangle in an odd-pendant bouquet: the remaining
-- marker-once neighbor has profile e0+e2, and the two other differences
-- are consecutive, including q=1,p=1.
theorem odd_bouquet_exception (q k : Int) :
    primitive (fun i : C => if i=0 then q+k else if i=1 then q+k else 1) (pair 0 2) := by
  apply consecutive_primitive (i:=0) (j:=1)
  simp [pair,one]
  omega

-- A proper word requires distance-two positions to have different colors.
def good : List C → Prop
  | a::b::c::w => a ≠ c ∧ good (b::c::w)
  | _ => True

theorem avoid_two (a b : C) : ∃ c : C, c ≠ a ∧ c ≠ b := by decide +revert

theorem avoid_one_pair (a b : C) : ∃ c d : C, c ≠ a ∧ d ≠ b ∧ c ≠ d := by decide +revert

theorem avoid_two_sets (a b : C) : ∃ c d : C, c ≠ a ∧ d ≠ b ∧ c ≠ d := by
  exact avoid_one_pair a b

-- Inserting two edges after the first two positions preserves good words.
theorem insert_two {a b c d : C} {w : List C} (h : good (a::b::c::d::w)) :
    ∃ x y : C, good (a::b::x::y::c::d::w) := by
  obtain ⟨x,hxa,hxc⟩ := avoid_two a c
  obtain ⟨y,hyb,hyd⟩ := avoid_two b d
  refine ⟨x,y,?_⟩
  simp only [good] at h ⊢
  exact ⟨Ne.symm hxa,Ne.symm hyb,hxc,hyd,h.2.2⟩

-- Every length >=6 word with arbitrary repeated endpoint pairs exists.
-- We parameterize the arbitrary middle by its length >=2, and prove
-- both parity bases plus the two-edge insertion induction.
theorem long_pairs (n : Nat) (a b : C) (hn : 2 ≤ n) :
    ∃ mid : List C, mid.length = n ∧ good ([a,a] ++ mid ++ [b,b]) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h2 : n=2
    · subst n
      obtain ⟨x,hxa,hxb⟩ := avoid_two a b
      refine ⟨[x,x],rfl,?_⟩
      simp [good,Ne.symm hxa,hxb]
    · by_cases h3 : n=3
      · subst n
        obtain ⟨x,hxa,hxb⟩ := avoid_two a b
        obtain ⟨y,hya,hyb⟩ := avoid_two a b
        -- [a,a,x,y,z,b,b] requires x!=z, x!=a, z!=b,
        -- and y distinct from both a,b. Choose x,z accordingly.
        obtain ⟨u,v,hua,hvb,huv⟩ := avoid_one_pair a b
        refine ⟨[u,y,v],rfl,?_⟩
        simp [good,Ne.symm hua,Ne.symm hya,huv,hyb,hvb]
      · have hlt : n-2<n := by omega
        have hn' : 2≤n-2 := by omega
        obtain ⟨mid,hm,hgood⟩ := ih (n-2) hlt hn'
        cases mid with
        | nil => simp at hm; omega
        | cons c mid =>
          cases mid with
          | nil => simp at hm; omega
          | cons d w =>
            have h : good (a::a::c::d::(w++[b,b])) := hgood
            obtain ⟨x,y,hxy⟩ := insert_two h
            refine ⟨x::y::c::d::w,?_ ,hxy⟩
            simp at hm ⊢; omega

-- Local finite choices for the short words; constraints expressed literally.
def allowed (m : Option C) (s : Bool) (a : C) : Prop :=
  match m with
  | none => True
  | some c => if s then a=c else a≠c
instance (m : Option C) (s : Bool) (a : C) : Decidable (allowed m s a) := by
  cases m <;> cases s <;> simp [allowed] <;> infer_instance

def endOk (m : Option C) (s : Bool) (a b : C) : Prop := allowed m s a ∧ allowed m s b
instance (m : Option C) (s : Bool) (a b : C) : Decidable (endOk m s a b) := instDecidableAnd

def compatible2 (m n : Option C) (s t : Bool) : Prop :=
  match m,n with
  | some a,some b => if s=t then (if s then a=b else True) else a≠b
  | _,_ => True
instance (m n : Option C) (s t : Bool) : Decidable (compatible2 m n s t) := by
  cases m <;> cases n <;> cases s <;> cases t <;> simp [compatible2] <;> infer_instance

def compatible3 (m n : Option C) (s t : Bool) : Prop :=
  (s && t)=false ∧ (match m,n with | some a,some b => if s || t then a≠b else True | _,_ => True) ∧
  (s=true → m.isSome=true) ∧ (t=true → n.isSome=true)
instance (m n : Option C) (s t : Bool) : Decidable (compatible3 m n s t) := by
  cases m <;> cases n <;> cases s <;> cases t <;> simp [compatible3] <;> infer_instance

def compatible45 (m n : Option C) (s t : Bool) : Prop :=
  match m,n with
  | some a,some b => if s && t then a≠b else True
  | _,_ => True
instance (m n : Option C) (s t : Bool) : Decidable (compatible45 m n s t) := by
  cases m <;> cases n <;> cases s <;> cases t <;> simp [compatible45] <;> infer_instance

theorem length2_choice : ∀ (m n : Option C) (s t : Bool), compatible2 m n s t →
    ∃ a : C, endOk m s a a ∧ endOk n t a a := by
  intro m n; cases m <;> cases n <;> decide +revert

theorem length3_choice : ∀ (m n : Option C) (s t : Bool), compatible3 m n s t →
    ∃ a b c : C, endOk m s a b ∧ endOk n t c b ∧ a≠c := by
  intro m n s t
  cases m <;> cases n <;> cases s <;> cases t <;>
    simp [compatible3, endOk, allowed] <;> decide +revert

theorem length45_choice : ∀ (m n : Option C) (s t : Bool), compatible45 m n s t →
    ∃ a b : C, endOk m s a a ∧ endOk n t b b ∧ a≠b := by
  intro m n; cases m <;> cases n <;> decide +revert

theorem length6_endpoint_choice : ∀ (m n : Option C) (s t : Bool),
    ∃ a b : C, endOk m s a a ∧ endOk n t b b := by
  intro m n; cases m <;> cases n <;> decide +revert

-- All named audited results, no sorry or native_decide.
#print axioms unit_primitive
#print axioms marker_unit
#print axioms root_even_marker
#print axioms internal_unit
#print axioms leaf_unit
#print axioms marker_leaf
#print axioms double_marker_leaf
#print axioms two_and_odd
#print axioms consecutive_primitive
#print axioms root_even_degree_leaf
#print axioms root_odd_degree_leaf
#print axioms odd_bouquet_exception
#print axioms long_pairs
#print axioms length2_choice
#print axioms length3_choice
#print axioms length45_choice
#print axioms length6_endpoint_choice

end MarkerSubdivision32

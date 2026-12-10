import Std

/-! Kernel-checked mathematical bridge for the exact meet-in-the-middle
certificate. V is literally the additive group F5^4. The C++ search uses
bitsets for these list membership predicates. The finite 256-case search is
not claimed to be kernel-checked by this file. -/
namespace MeetPairs79
abbrev F := Fin 5
abbrev V := F × F × F × F

def zero : V := (0,0,0,0)
def add (a b : V) : V :=
  (a.1+b.1, a.2.1+b.2.1, a.2.2.1+b.2.2.1, a.2.2.2+b.2.2.2)
def neg (a : V) : V := (-a.1,-a.2.1,-a.2.2.1,-a.2.2.2)

theorem f_assoc : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
theorem f_comm : ∀ a b : F, a+b=b+a := by decide
theorem f_neg : ∀ a b : F, a+b=0 ↔ b = -a := by decide
theorem f_cancel : ∀ a b : F, a+b=a ↔ b=0 := by decide

theorem add_assoc (a b c : V) : add (add a b) c = add a (add b c) := by
  simp [add,f_assoc]
theorem add_comm (a b : V) : add a b = add b a := by
  simp [add,f_comm]
theorem zero_add (a : V) : add zero a=a := by
  simp [add,zero,Fin.zero_add]
theorem add_zero (a : V) : add a zero=a := by rw [add_comm,zero_add]
theorem add_eq_zero (a b : V) : add a b=zero ↔ b=neg a := by
  rcases a with ⟨a0,a1,a2,a3⟩
  rcases b with ⟨b0,b1,b2,b3⟩
  simp [add,neg,zero,Prod.mk.injEq,f_neg]
theorem add_eq_self (a b : V) : add a b=a ↔ b=zero := by
  rcases a with ⟨a0,a1,a2,a3⟩
  rcases b with ⟨b0,b1,b2,b3⟩
  simp [add,zero,Prod.mk.injEq,f_cancel]

def total : List V → V
  | [] => zero
  | a::l => add a (total l)

def sums : List V → List V
  | [] => [zero]
  | a::l => sums l ++ (sums l).map (add a)

def nonemptySums : List V → List V
  | [] => []
  | a::l => nonemptySums l ++ (sums l).map (add a)

theorem total_append (l r : List V) : total (l++r)=add (total l) (total r) := by
  induction l with
  | nil => simp [total,zero_add]
  | cons a l ih => simp [total,ih,add_assoc]

theorem mem_sums_iff (l : List V) (x : V) :
    x∈sums l ↔ x=zero ∨ x∈nonemptySums l := by
  induction l with
  | nil => simp [sums,nonemptySums]
  | cons a l ih =>
    simp only [sums,nonemptySums,List.mem_append,ih]
    exact or_assoc

theorem zero_mem_sums (l : List V) : zero ∈ sums l := (mem_sums_iff l zero).2 (Or.inl rfl)
theorem nonempty_mem_sums {l : List V} {x : V} (h : x∈nonemptySums l) : x∈sums l :=
  (mem_sums_iff l x).2 (Or.inr h)

theorem total_mem_sums (l : List V) : total l ∈ sums l := by
  induction l with
  | nil => simp [total,sums]
  | cons a l ih =>
    exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨total l,ih,rfl⟩))

theorem total_mem_nonempty {l : List V} (h : l≠[]) : total l ∈ nonemptySums l := by
  cases l with
  | nil => contradiction
  | cons a l => exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨total l,total_mem_sums l,rfl⟩))

theorem mem_sums_append (l r : List V) (z : V) :
    z∈sums (l++r) ↔ ∃ x y, x∈sums l ∧ y∈sums r ∧ add x y=z := by
  induction l generalizing z with
  | nil =>
    constructor
    · intro h
      exact ⟨zero,z,by simp [sums],h,zero_add z⟩
    · rintro ⟨x,y,hx,hy,hz⟩
      have hx0 : x=zero := by simpa [sums] using hx
      subst x
      rw [zero_add] at hz
      simpa [←hz] using hy
  | cons a l ih =>
    constructor
    · intro h
      simp only [List.cons_append,sums,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨w,hw,hwz⟩
      · obtain ⟨x,y,hx,hy,hxy⟩ := (ih z).1 h
        exact ⟨x,y,List.mem_append.mpr (Or.inl hx),hy,hxy⟩
      · obtain ⟨x,y,hx,hy,hxy⟩ := (ih w).1 hw
        exact ⟨add a x,y,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨x,hx,rfl⟩)),hy,
          by rw [add_assoc,hxy,hwz]⟩
    · rintro ⟨x,y,hx,hy,hxy⟩
      simp only [sums,List.mem_append,List.mem_map] at hx
      simp only [List.cons_append,sums,List.mem_append,List.mem_map]
      rcases hx with hx | ⟨w,hw,hwx⟩
      · exact Or.inl ((ih z).2 ⟨x,y,hx,hy,hxy⟩)
      · exact Or.inr ⟨add w y,(ih (add w y)).2 ⟨w,y,hw,hy,rfl⟩,
          by rw [←add_assoc,hwx,hxy]⟩

theorem mem_nonempty_append (l r : List V) (z : V) :
    z∈nonemptySums (l++r) ↔
    (∃ x y, x∈nonemptySums l ∧ y∈sums r ∧ add x y=z) ∨
    (∃ x y, x∈sums l ∧ y∈nonemptySums r ∧ add x y=z) := by
  induction l generalizing z with
  | nil =>
    constructor
    · intro h
      exact Or.inr ⟨zero,z,by simp [sums],h,zero_add z⟩
    · rintro (⟨x,y,hx,hy,hxy⟩ | ⟨x,y,hx,hy,hxy⟩)
      · simp [nonemptySums] at hx
      · have hx0 : x=zero := by simpa [sums] using hx
        subst x
        rw [zero_add] at hxy
        simpa [←hxy] using hy
  | cons a l ih =>
    constructor
    · intro h
      simp only [List.cons_append,nonemptySums,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨w,hw,hwz⟩
      · rcases (ih z).1 h with ⟨x,y,hx,hy,hxy⟩ | ⟨x,y,hx,hy,hxy⟩
        · exact Or.inl ⟨x,y,List.mem_append.mpr (Or.inl hx),hy,hxy⟩
        · exact Or.inr ⟨x,y,List.mem_append.mpr (Or.inl hx),hy,hxy⟩
      · obtain ⟨x,y,hx,hy,hxy⟩ := (mem_sums_append l r w).1 hw
        exact Or.inl ⟨add a x,y,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨x,hx,rfl⟩)),hy,
          by rw [add_assoc,hxy,hwz]⟩
    · intro h
      simp only [List.cons_append,nonemptySums,List.mem_append,List.mem_map]
      rcases h with ⟨x,y,hx,hy,hxy⟩ | ⟨x,y,hx,hy,hxy⟩
      · simp only [nonemptySums,List.mem_append,List.mem_map] at hx
        rcases hx with hx | ⟨w,hw,hwx⟩
        · exact Or.inl ((ih z).2 (Or.inl ⟨x,y,hx,hy,hxy⟩))
        · exact Or.inr ⟨add w y,(mem_sums_append l r (add w y)).2 ⟨w,y,hw,hy,rfl⟩,
            by rw [←add_assoc,hwx,hxy]⟩
      · simp only [sums,List.mem_append,List.mem_map] at hx
        rcases hx with hx | ⟨w,hw,hwx⟩
        · exact Or.inl ((ih z).2 (Or.inr ⟨x,y,hx,hy,hxy⟩))
        · exact Or.inr ⟨add w y,(mem_sums_append l r (add w y)).2 ⟨w,y,hw,nonempty_mem_sums hy,rfl⟩,
            by rw [←add_assoc,hwx,hxy]⟩

-- Complement of a selected subset sum, including repeated positions.
theorem subset_complement (l : List V) (x : V) (hx : x∈sums l) :
    ∃ y, y∈sums l ∧ add x y=total l := by
  induction l generalizing x with
  | nil =>
    have h : x=zero := by simpa [sums] using hx
    subst x
    exact ⟨zero,by simp [sums],by simp [total,zero_add]⟩
  | cons a l ih =>
    simp only [sums,List.mem_append,List.mem_map] at hx
    rcases hx with hx | ⟨w,hw,hwx⟩
    · obtain ⟨y,hy,hxy⟩ := ih x hx
      exact ⟨add a y,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨y,hy,rfl⟩)),
        by rw [←add_assoc,add_comm x a,add_assoc,hxy];rfl⟩
    · obtain ⟨y,hy,hwy⟩ := ih w hw
      exact ⟨y,List.mem_append.mpr (Or.inl hy),by rw [←hwx,add_assoc,hwy];rfl⟩

def Good (l : List V) (F : V → Prop) : Prop :=
  ∀ x, x∈nonemptySums l → x≠zero ∧ ¬F x

def HalfGood (l : List V) (F : V → Prop) (S : V) : Prop :=
  ∀ x, x∈nonemptySums l → x≠zero ∧ x≠S ∧ ¬F x

def CrossGood (l r : List V) (F : V → Prop) : Prop :=
  ∀ x y, x∈sums l → y∈sums r → ¬F (add x y) ∧ (x≠zero → add x y≠zero)

-- A genuine full sequence gives two valid proper halves and a compatible join.
theorem full_to_halves (l r : List V) (F : V → Prop) (S : V)
    (hl : l≠[]) (hr : r≠[]) (hS : total (l++r)=S)
    (hgood : Good (l++r) F) (hF0 : ¬F zero) :
    HalfGood l F S ∧ HalfGood r F S ∧ CrossGood l r F := by
  have ht := total_append l r
  rw [hS] at ht
  refine ⟨?_,?_,?_⟩
  · intro x hx
    have h := hgood x ((mem_nonempty_append l r x).2
      (Or.inl ⟨x,zero,hx,zero_mem_sums r,add_zero x⟩))
    refine ⟨h.1,?_,h.2⟩
    intro hxs
    obtain ⟨y,hy,hxy⟩ := subset_complement l x (nonempty_mem_sums hx)
    have hz : add x (add y (total r))=x := by rw [←add_assoc,hxy,←ht,←hxs]
    have hz0 := (add_eq_self x (add y (total r))).1 hz
    exact (hgood zero ((mem_nonempty_append l r zero).2
      (Or.inr ⟨y,total r,hy,total_mem_nonempty hr,hz0⟩))).1 rfl
  · intro x hx
    have h := hgood x ((mem_nonempty_append l r x).2
      (Or.inr ⟨zero,x,zero_mem_sums l,hx,zero_add x⟩))
    refine ⟨h.1,?_,h.2⟩
    intro hxs
    obtain ⟨y,hy,hxy⟩ := subset_complement r x (nonempty_mem_sums hx)
    have hz : add x (add (total l) y)=x := by
      rw [add_comm (total l) y,←add_assoc,hxy,add_comm (total r) (total l),←ht,←hxs]
    have hz0 := (add_eq_self x (add (total l) y)).1 hz
    exact (hgood zero ((mem_nonempty_append l r zero).2
      (Or.inl ⟨total l,y,total_mem_nonempty hl,hy,hz0⟩))).1 rfl
  · intro x y hx hy
    rcases (mem_sums_iff l x).1 hx with h0 | hn
    · subst x
      rw [zero_add]
      rcases (mem_sums_iff r y).1 hy with hy0 | hyn
      · subst y
        exact ⟨hF0,fun h => False.elim (h rfl)⟩
      · have h := hgood y ((mem_nonempty_append l r y).2
          (Or.inr ⟨zero,y,zero_mem_sums l,hyn,zero_add y⟩))
        exact ⟨h.2,fun h0 => False.elim (h0 rfl)⟩
    · have h := hgood (add x y) ((mem_nonempty_append l r (add x y)).2
        (Or.inl ⟨x,y,hn,hy,rfl⟩))
      exact ⟨h.2,fun _ => h.1⟩

-- Conversely the exact cross filter is sufficient; this proves the
-- algorithm's join predicate, not just its necessity.
theorem halves_to_full (l r : List V) (F : V → Prop) (S : V)
    (hl : HalfGood l F S) (hr : HalfGood r F S)
    (hc : CrossGood l r F) : Good (l++r) F := by
  intro z hz
  rcases (mem_nonempty_append l r z).1 hz with ⟨x,y,hx,hy,hxy⟩ | ⟨x,y,hx,hy,hxy⟩
  · have h := hc x y (nonempty_mem_sums hx) hy
    rw [←hxy]
    exact ⟨h.2 (hl x hx).1,h.1⟩
  · have h := hc x y hx (nonempty_mem_sums hy)
    rw [←hxy]
    refine ⟨?_,h.1⟩
    by_cases h0 : x=zero
    · rw [h0,zero_add]
      exact (hr y hy).1
    · exact h.2 h0

-- Actual 13-term split sizes, independent of coordinates.
theorem split_sizes (l : List V) (h : l.length=13) :
    (l.take 6).length=6 ∧ (l.drop 6).length=7 ∧ l.take 6 ++ l.drop 6=l := by
  simp [List.length_take,List.length_drop,h,List.take_append_drop]

#print axioms mem_sums_append
#print axioms mem_nonempty_append
#print axioms subset_complement
#print axioms full_to_halves
#print axioms halves_to_full
#print axioms split_sizes
end MeetPairs79

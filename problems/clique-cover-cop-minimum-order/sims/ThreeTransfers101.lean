import Std
/- Blocking by arbitrary assignments and consequences of the three transfers.
   Count is the obstruction to listing all possible points on a short list.
   No decidable equality on the two vertex types is required. -/
namespace ThreeTransfers101
variable {A B : Type}

def Many (n : Nat) (P : A → Prop) : Prop :=
  ∀ l : List A, l.length < n → ∃ a, P a ∧ a ∉ l

theorem mono {n : Nat} {P Q : A → Prop} (h : Many n P)
    (imp : ∀ a, P a → Q a) : Many n Q := by
  intro l hl
  obtain ⟨a,g,f⟩ := h l hl
  exact ⟨a,imp a g,f⟩

theorem blocked {I : Type} (q : Nat) (reply : I → A → Prop)
    (esc : ∀ i, ∃ a, reply i a)
    (cover : ∀ l : List A, l.length < q → ∃ i, ∀ a, reply i a → a ∉ l) :
    Many q (fun a => ∃ i, reply i a) := by
  intro l h
  obtain ⟨i,g⟩ := cover l h
  obtain ⟨a,f⟩ := esc i
  exact ⟨a,⟨i,f⟩,g a f⟩

def Qual (q : Nat) (D : B → A → Prop) (y a : B) :=
  (∃ r, D a r ∧ D y r) ∧ Many (q+1) (fun w => D a w ∧ ¬D y w)

def Fan (q : Nat) (D : B → A → Prop) (y : B) :=
  ∀ x, D y x →
    Many q (fun r => D y r ∧ r ≠ x ∧
      Many q (fun a => Qual q D y a ∧ D a r ∧ ¬D a x))

theorem compose (q : Nat) (D : B → A → Prop) (y : B)
    (first : A → A → Prop) (second : A → A → B → Prop)
    (one : ∀ x, D y x → Many q (first x))
    (safe : ∀ x r, first x r → D y r ∧ r ≠ x)
    (two : ∀ x r, first x r → Many q (second x r))
    (cross : ∀ x r a, second x r a → D a r ∧ ¬D a x)
    (three : ∀ x r a, second x r a → Many (q+1) (fun w => D a w ∧ ¬D y w)) :
    Fan q D y := by
  intro x hx
  apply mono (one x hx)
  intro r hr
  refine ⟨(safe x r hr).1,(safe x r hr).2,?_⟩
  apply mono (two x r hr)
  intro a ha
  exact ⟨⟨⟨r,(cross x r a ha).1,(safe x r hr).1⟩,three x r a ha⟩,cross x r a ha⟩

theorem add_one (q : Nat) (D P : A → Prop) (existsD : ∃ a, D a)
    (part : ∀ a, P a → D a)
    (minus : ∀ x, D x → Many q (fun r => P r ∧ r ≠ x)) (positive : 0<q) :
    Many (q+1) P := by
  obtain ⟨a,ha⟩ := existsD
  obtain ⟨b,⟨hb,_⟩,_⟩ := minus a ha [] (by simpa using positive)
  intro l hl
  by_cases h : b ∈ l
  · classical
    have e : (l.erase b).length < q := by rw [List.length_erase_of_mem h]; omega
    obtain ⟨r,⟨hr,ne⟩,nr⟩ := minus b (part b hb) (l.erase b) e
    exact ⟨r,hr,fun h' => nr ((List.mem_erase_of_ne ne).mpr h')⟩
  · exact ⟨b,hb,h⟩

def Useful (q : Nat) (D : B → A → Prop) (y : B) (r : A) :=
  D y r ∧ Many q (fun a => Qual q D y a ∧ D a r)

theorem useful_count (q : Nat) (D : B → A → Prop) (y : B)
    (fan : Fan q D y) (nonempty : ∃ x, D y x) (positive : 0<q) :
    Many (q+1) (Useful q D y) := by
  apply add_one q (D y) _ nonempty (fun _ h => h.1) _ positive
  intro x hx
  apply mono (fan x hx)
  intro r h
  exact ⟨⟨h.1,mono h.2.2 (fun _ t => ⟨t.1,t.2.1⟩)⟩,h.2.1⟩

theorem minimum_full (q : Nat) (D : B → A → Prop) (y : B)
    (l : List A) (len : l.length=q+1) (all : ∀ x, D y x ↔ x ∈ l)
    (enough : Many (q+1) (Useful q D y)) (r : A) (hr : D y r) :
    Useful q D y r := by
  classical
  have h := (all r).mp hr
  have e : (l.erase r).length < q+1 := by rw [List.length_erase_of_mem h]; omega
  obtain ⟨s,u,v⟩ := enough (l.erase r) e
  by_cases ne : s=r
  · exact ne ▸ u
  · exact False.elim (v ((List.mem_erase_of_ne ne).mpr ((all s).mp u.1)))

theorem excess (q m H e : Nat) (low : q*m ≤ (q+1)*H+e) (high : H ≤ e) :
    q*m ≤ (q+2)*e := by
  have t := Nat.mul_le_mul_left (q+1) high
  have a : (q+2)*e=(q+1)*e+e := by grind only
  omega

theorem expansion (q : Nat) :
    q*(1+(q+1)+(q+1)*q)=q*(1+(q+1)^2) := by grind only

#print axioms mono
#print axioms blocked
#print axioms compose
#print axioms add_one
#print axioms useful_count
#print axioms minimum_full
#print axioms excess
#print axioms expansion
end ThreeTransfers101

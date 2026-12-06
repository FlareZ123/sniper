import Std

namespace Trade59

universe u
variable {A : Type u} [DecidableEq A]

def sw (a b x : A) : A := if x = a then b else if x = b then a else x

theorem sw_left (a b : A) : sw a b a = b := by simp [sw]
theorem sw_right (a b : A) : sw a b b = a := by
  by_cases h : b = a
  · simp [sw, h]
  · simp [sw, h]
theorem sw_other {a b x : A} (ha : x ≠ a) (hb : x ≠ b) : sw a b x = x := by simp [sw, ha, hb]

theorem sw_invol (a b x : A) : sw a b (sw a b x) = x := by
  by_cases ha : x = a
  · subst x; rw [sw_left, sw_right]
  · by_cases hb : x = b
    · subst x; rw [sw_right, sw_left]
    · rw [sw_other ha hb, sw_other ha hb]

theorem sw_inj (a b : A) : Function.Injective (sw a b) := by
  intro x y h
  have h' := congrArg (sw a b) h
  simpa only [sw_invol] using h'

theorem sw_surj (a b : A) : Function.Surjective (sw a b) := by
  intro x
  exact ⟨sw a b x, sw_invol a b x⟩

-- A tuple update and the literal separately-bijective condition.
def put {n : Nat} (x : Fin n → A) (i : Fin n) (v : A) : Fin n → A :=
  fun j => if j = i then v else x j

theorem put_here {n : Nat} (x : Fin n → A) (i : Fin n) (v : A) : put x i v i = v := by simp [put]
theorem put_else {n : Nat} (x : Fin n → A) (i j : Fin n) (v : A) (h : j ≠ i) : put x i v j = x j := by simp [put,h]

def LocalPerm {n : Nat} (F : (Fin n → A) → A) : Prop :=
  ∀ (x : Fin n → A) (i : Fin n),
    Function.Injective (fun v => F (put x i v)) ∧
    Function.Surjective (fun v => F (put x i v))

def inCube {n : Nat} (a b x : Fin n → A) : Prop := ∀ j, x j = a j ∨ x j = b j

noncomputable def toggle {n : Nat} (F : (Fin n → A) → A) (a b : Fin n → A) (c d : A) (x : Fin n → A) : A := by
  classical
  exact if inCube a b x then sw c d (F x) else F x

-- The two-input line restriction uses only the actual output-pair condition,
-- not any assumed explicit parity formula.
theorem two_image_swap {f : A → A} {a b c d : A} (hinj : Function.Injective f)
    (hab : a ≠ b) (ha : f a = c ∨ f a = d) (hb : f b = c ∨ f b = d) :
    sw c d (f a) = f b ∧ sw c d (f b) = f a := by
  have hne : f a ≠ f b := fun h => hab (hinj h)
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact False.elim (hne (ha.trans hb.symm))
  · simp only [ha,hb,sw_left,sw_right, true_and]
  · simp only [ha,hb,sw_left,sw_right, true_and]
  · exact False.elim (hne (ha.trans hb.symm))

-- Along a line whose other coordinates belong to the cube, the switch
-- is exactly an input transposition; on any other line it is identity.
theorem toggle_line_inside {n : Nat} {F : (Fin n → A) → A} {a b : Fin n → A} {c d : A}
    (hF : LocalPerm F) (hab : ∀ i, a i ≠ b i)
    (hout : ∀ x, inCube a b x → F x = c ∨ F x = d)
    (x : Fin n → A) (i : Fin n)
    (hrest : ∀ j, j ≠ i → x j = a j ∨ x j = b j) (v : A) :
    toggle F a b c d (put x i v) = F (put x i (sw (a i) (b i) v)) := by
  classical
  have ha : inCube a b (put x i (a i)) := by
    intro j; by_cases h : j = i
    · subst j; exact Or.inl (put_here x i (a i))
    · simpa only [put_else x i j (a i) h] using hrest j h
  have hb : inCube a b (put x i (b i)) := by
    intro j; by_cases h : j = i
    · subst j; exact Or.inr (put_here x i (b i))
    · simpa only [put_else x i j (b i) h] using hrest j h
  have hp := two_image_swap (hF x i).1 (hab i) (hout _ ha) (hout _ hb)
  by_cases hva : v = a i
  · subst v; simpa only [toggle, if_pos ha, sw_left] using hp.1
  · by_cases hvb : v = b i
    · subst v; simpa only [toggle, if_pos hb, sw_right] using hp.2
    · have hnot : ¬ inCube a b (put x i v) := by
        intro h
        have hi := h i
        rw [put_here] at hi
        exact hi.elim hva hvb
      simp only [toggle, if_neg hnot, sw_other hva hvb]

theorem toggle_line_outside {n : Nat} {F : (Fin n → A) → A} {a b : Fin n → A} {c d : A}
    (x : Fin n → A) (i : Fin n)
    (hrest : ¬ (∀ j, j ≠ i → x j = a j ∨ x j = b j)) (v : A) :
    toggle F a b c d (put x i v) = F (put x i v) := by
  classical
  have hnot : ¬ inCube a b (put x i v) := by
    intro h; apply hrest; intro j hj
    simpa only [put_else x i j v hj] using h j
  simp only [toggle, if_neg hnot]

theorem cube_switch_local_perm {n : Nat} {F : (Fin n → A) → A} {a b : Fin n → A} {c d : A}
    (hF : LocalPerm F) (hab : ∀ i, a i ≠ b i)
    (hout : ∀ x, inCube a b x → F x = c ∨ F x = d) :
    LocalPerm (toggle F a b c d) := by
  classical
  intro x i
  by_cases hrest : ∀ j, j ≠ i → x j = a j ∨ x j = b j
  · have hline := toggle_line_inside hF hab hout x i hrest
    constructor
    · intro u v huv
      change toggle F a b c d (put x i u) = toggle F a b c d (put x i v) at huv
      rw [hline u, hline v] at huv
      exact sw_inj (a i) (b i) ((hF x i).1 huv)
    · intro y
      obtain ⟨v,hv⟩ := (hF x i).2 y
      refine ⟨sw (a i) (b i) v, ?_⟩
      change toggle F a b c d (put x i (sw (a i) (b i) v)) = y
      rw [hline,sw_invol]
      exact hv
  · have hline := toggle_line_outside (F:=F) (a:=a) (b:=b) (c:=c) (d:=d) x i hrest
    constructor
    · intro u v huv
      change toggle F a b c d (put x i u) = toggle F a b c d (put x i v) at huv
      rw [hline u,hline v] at huv
      exact (hF x i).1 huv
    · intro y
      obtain ⟨v,hv⟩ := (hF x i).2 y
      refine ⟨v, ?_⟩
      change toggle F a b c d (put x i v) = y
      rw [hline]
      exact hv

-- For pairwise-disjoint cubes, iterating the single switch is legitimate:
-- the values on every later cube are unchanged by any earlier switch.
theorem toggle_other_cube {n : Nat} {F : (Fin n → A) → A} {a b a' b' : Fin n → A} {c d : A}
    (hdis : ∀ x, inCube a' b' x → ¬ inCube a b x)
    (x : Fin n → A) (hx : inCube a' b' x) :
    toggle F a b c d x = F x := by
  classical
  simp only [toggle,if_neg (hdis x hx)]

-- Each coordinate line with a changed entry has another changed entry.
-- This is the inductive combinatorial input to the 2^n distance lower bound.
theorem another_disagreement {n : Nat} {F G : (Fin n → A) → A}
    (hF : LocalPerm F) (hG : LocalPerm G) (x : Fin n → A) (i : Fin n)
    (hne : F x ≠ G x) : ∃ v, v ≠ x i ∧ F (put x i v) ≠ G (put x i v) := by
  have hsame : put x i (x i) = x := by
    funext j; by_cases h : j = i
    · subst j; exact put_here x i (x i)
    · exact put_else x i j (x i) h
  obtain ⟨v,hv⟩ := (hG x i).2 (F x)
  have hvne : v ≠ x i := by
    intro he; subst v; change G (put x i (x i)) = F x at hv
    rw [hsame] at hv; exact hne hv.symm
  refine ⟨v,hvne,?_⟩
  intro he
  have h2 : F (put x i v) = F (put x i (x i)) := by
    rw [hsame,he]; exact hv
  exact hvne ((hF x i).1 h2)

-- F9's actual nine-symbol table, using a+3*b for a+b*w, w^2=-1.
def table9 : Fin 9 → Fin 9 → Fin 9 := fun i j =>
  (((#[#[0,1,2,3,4,5,6,7,8],
      #[1,2,0,4,5,3,7,8,6],
      #[2,0,1,5,3,4,8,6,7],
      #[3,6,4,8,2,7,1,5,0],
      #[4,5,3,6,7,8,0,1,2],
      #[5,4,8,7,0,6,2,3,1],
      #[6,3,7,1,8,0,5,2,4],
      #[7,8,6,0,1,2,3,4,5],
      #[8,7,5,2,6,1,4,0,3]] : Array (Array (Fin 9)))[i.val]!)[j.val]!)

def fr9 (i : Fin 9) : Fin 9 := Fin.ofNat 9 (i.val % 3 + 3 * ((2 * (i.val / 3)) % 3))

theorem table9_rows : ∀ a b c : Fin 9, table9 a b = table9 a c → b = c := by decide
theorem table9_cols : ∀ a b c : Fin 9, table9 b a = table9 c a → b = c := by decide
theorem table9_row_surj : ∀ a b : Fin 9, ∃ c : Fin 9, table9 a c = b := by decide
theorem table9_col_surj : ∀ a b : Fin 9, ∃ c : Fin 9, table9 c a = b := by decide
theorem table9_frob : ∀ a b : Fin 9, table9 (fr9 a) (fr9 b) = fr9 (table9 a b) := by decide

theorem table9_xor : table9 3 0 = 3 ∧ table9 3 1 = 6 ∧ table9 6 0 = 6 ∧ table9 6 1 = 3 := by decide

def plus9 (a b : Fin 9) : Fin 9 := Fin.ofNat 9 ((a.val % 3 + b.val % 3) % 3 + 3 * ((a.val / 3 + b.val / 3) % 3))
def mul9 (a b : Fin 9) : Fin 9 :=
  Fin.ofNat 9 (((a.val % 3)*(b.val % 3)+2*(a.val/3)*(b.val/3))%3 +
    3*(((a.val % 3)*(b.val/3)+(a.val/3)*(b.val % 3))%3))

theorem fr9_cube : ∀ a : Fin 9, fr9 a = mul9 a (mul9 a a) := by decide
theorem table9_top_delta : mul9 (plus9 6 (mul9 2 3)) (plus9 6 (mul9 2 3)) = 2 := by decide

-- Independent forward moment replay for the exact F7 source function.
def I7 (a : Fin 7) : Fin 7 := a*a*a*a*a
def t7 (a : Fin 7) : Fin 7 := a + (List.ofFn (fun k : Fin 6 => (List.replicate k.val a).prod)).sum

def sum7 (f : Fin 7 → Fin 7) : Fin 7 := (List.ofFn f).sum

def next7 (W : Fin 7 → Fin 7) (s : Fin 7) : Fin 7 :=
  sum7 (fun u => W u * I7 (t7 s + (7 - I7 u)))

-- The notation (7 - x) is Fin's modular subtraction with 7=0.
def iterate7 : Nat → (Fin 7 → Fin 7) → Fin 7 → Fin 7
  | 0,W => W
  | n+1,W => next7 (iterate7 n W)

def moment7 (n : Nat) (k : Nat) : Fin 7 :=
  sum7 (fun s => s * iterate7 (n-1) (fun u => (List.replicate k u).prod) s)

theorem literal_t7 : ∀ x : Fin 7, t7 x = sw 0 1 x := by decide
theorem literal_I7_invol : ∀ x : Fin 7, I7 (I7 x) = x := by decide
theorem independent_degree50_zero : moment7 10 1 = 0 := by decide
theorem independent_degree49_nonzero : moment7 10 2 = 3 := by decide

#print axioms cube_switch_local_perm
#print axioms toggle_other_cube
#print axioms another_disagreement
#print axioms table9_rows
#print axioms table9_cols
#print axioms table9_row_surj
#print axioms table9_col_surj
#print axioms table9_frob
#print axioms table9_xor
#print axioms fr9_cube
#print axioms table9_top_delta
#print axioms literal_t7
#print axioms literal_I7_invol
#print axioms independent_degree50_zero
#print axioms independent_degree49_nonzero

end Trade59

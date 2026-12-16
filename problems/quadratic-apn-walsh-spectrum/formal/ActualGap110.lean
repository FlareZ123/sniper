import Std
namespace ActualGap110

@[reducible] def V : Nat → Type
  | 0 => Unit
  | n+1 => Bool × V n

def z : (n : Nat) → V n
  | 0 => ()
  | n+1 => (false,z n)

def add : {n : Nat} → V n → V n → V n
  | 0,_,_ => ()
  | _+1,x,y => (x.1 ^^ y.1,add x.2 y.2)

def dot : {n : Nat} → V n → V n → Bool
  | 0,_,_ => false
  | _+1,x,y => (x.1 && y.1) ^^ dot x.2 y.2

instance (n : Nat) : DecidableEq (V n) := by
  induction n with
  | zero => exact inferInstanceAs (DecidableEq Unit)
  | succ n ih =>
    letI : DecidableEq (V n) := ih
    exact inferInstanceAs (DecidableEq (Bool × V n))

theorem add_zero {n} (x : V n) : add x (z n) = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
    change (x.1 ^^ false,add x.2 (z n)) = x
    rw [ih]; rcases x with ⟨b,v⟩; cases b <;> rfl

theorem dot_add {n} (a x y : V n) : dot a (add x y) = (dot a x ^^ dot a y) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ((a.1 && (x.1 ^^ y.1)) ^^ dot a.2 (add x.2 y.2)) =
      (((a.1 && x.1) ^^ dot a.2 x.2) ^^ ((a.1 && y.1) ^^ dot a.2 y.2))
    rw [ih]; cases a.1 <;> cases x.1 <;> cases y.1 <;> cases dot a.2 x.2 <;> cases dot a.2 y.2 <;> rfl

def en : (n : Nat) → List (V n)
  | 0 => [()]
  | n+1 => (en n).map (fun x => (false,x)) ++ (en n).map (fun x => (true,x))

def wt {n} (f : V n → Bool) : Nat := (en n).countP f

def lo {n} (f : V (n+1) → Bool) : V n → Bool := fun x => f (false,x)
def hi {n} (f : V (n+1) → Bool) : V n → Bool := fun x => f (true,x)

theorem en_mem {n} (x : V n) : x ∈ en n := by
  induction n with
  | zero => cases x; simp [en]
  | succ n ih =>
    change x ∈ (en n).map (fun v => (false,v)) ++ (en n).map (fun v => (true,v))
    rcases x with ⟨b,v⟩
    cases b <;> simp [ih]

-- The list is an exact enumeration, with no repeated labels.
theorem en_nodup (n : Nat) : (en n).Nodup := by
  induction n with
  | zero => simp [en]
  | succ n ih =>
    rw [en,List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · exact List.pairwise_map.mpr (ih.imp (by intro a b hab he; exact hab (congrArg Prod.snd he)))
    · exact List.pairwise_map.mpr (ih.imp (by intro a b hab he; exact hab (congrArg Prod.snd he)))
    · intro a ha b hb he
      obtain ⟨x,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨y,_,rfl⟩ := List.mem_map.mp hb
      cases he

theorem en_len (n) : (en n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [en,ih,Nat.pow_succ]; omega

theorem wt_split {n} (f : V (n+1) → Bool) : wt f = wt (lo f) + wt (hi f) := by
  simp [wt,en,List.countP_map,Function.comp_def]
  rfl

theorem wt_zero {n} (f : V n → Bool) : wt f = 0 ↔ ∀ x, f x = false := by
  simp [wt,List.countP_eq_zero,en_mem]

theorem wt_const {n} (c : Bool) : wt (fun _ : V n => c) = if c then 2^n else 0 := by
  cases c <;> simp [wt,en_len]

-- Algebraic degree via vanishing iterated additive differences.
def deg {n} : Nat → (V n → Bool) → Prop
  | 0,f => ∀ x y, f x = f y
  | r+1,f => ∀ a, deg r (fun x => f x ^^ f (add x a))

-- Pullback along any affine map, specified by its direction map.
theorem pull {m n} (r : Nat) (f : V n → Bool) (p : V m → V n) (d : V m → V n)
    (hp : ∀ x a, p (add x a) = add (p x) (d a)) (hf : deg r f) : deg r (fun x => f (p x)) := by
  induction r generalizing f with
  | zero => exact fun x y => hf (p x) (p y)
  | succ r ih =>
    intro a
    have h := ih (fun y => f y ^^ f (add y (d a))) (hf (d a))
    have he : (fun x => f (p x) ^^ f (p (add x a))) = (fun x => f (p x) ^^ f (add (p x) (d a))) := by
      funext x; rw [hp]
    rw [he]; exact h

def contained {n} (f : V n → Bool) : Prop :=
  ∃ a : V n, a ≠ z n ∧ ∃ c : Bool, ∀ x, f x = true → dot a x = c

def param : (n : Nat) → V (n+1) → Bool → V n → V (n+1)
  | 0,_,c,_ => (c,())
  | n+1,a,c,v => if a.1 then (c ^^ dot a.2 v,v) else (v.1,param n a.2 c v.2)

def unparam : (n : Nat) → V (n+1) → V (n+1) → V n
  | 0,_,_ => ()
  | n+1,a,x => if a.1 then x.2 else (x.1,unparam n a.2 x.2)

-- Additive direction of the affine parametrization does not depend on c.
theorem param_add (n) (a : V (n+1)) (c : Bool) (v w : V n) :
    param n a c (add v w) = add (param n a c v) (param n a false w) := by
  induction n generalizing c with
  | zero => cases c <;> rfl
  | succ n ih =>
    by_cases h : a.1 = true
    · rw [param, ite_eq_left h, param, ite_eq_left h, param, ite_eq_left h]
      change (c ^^ dot a.2 (add v w), add v w) = ((c ^^ dot a.2 v) ^^ (false ^^ dot a.2 w), add v w)
      rw [dot_add]
      cases c <;> cases dot a.2 v <;> cases dot a.2 w <;> rfl
    · have h' : a.1 = false := Bool.eq_false_iff.mpr h
      rw [param, ite_eq_right h, param, ite_eq_right h, param, ite_eq_right h]
      change (v.1 ^^ w.1, param n a.2 c (add v.2 w.2)) = (v.1 ^^ w.1, add (param n a.2 c v.2) (param n a.2 false w.2))
      rw [ih]

theorem param_dot (n) (a : V (n+1)) (ha : a ≠ z (n+1)) (c : Bool) (v : V n) :
    dot a (param n a c v) = c := by
  induction n with
  | zero =>
    rcases a with ⟨b,u⟩; cases u; cases b
    · exact False.elim (ha rfl)
    · cases c <;> rfl
  | succ n ih =>
    by_cases h : a.1 = true
    · simp [param,h,dot]
    · have h' : a.1 = false := Bool.eq_false_iff.mpr h
      have ht : a.2 ≠ z (n+1) := by intro hh; apply ha; exact Prod.ext h' hh
      rw [param,ite_eq_right h]
      change ((a.1 && v.1) ^^ dot a.2 (param n a.2 c v.2)) = c
      rw [h',ih a.2 ht]; simp

theorem unparam_param (n) (a : V (n+1)) (c : Bool) (v : V n) :
    unparam n a (param n a c v) = v := by
  induction n with
  | zero => cases v; rfl
  | succ n ih =>
    cases h : a.1 <;> simp [param,unparam,h,ih]

theorem param_unparam (n) (a x : V (n+1)) (ha : a ≠ z (n+1)) :
    param n a (dot a x) (unparam n a x) = x := by
  induction n with
  | zero =>
    rcases a with ⟨b,u⟩;cases u; cases b
    · exact False.elim (ha rfl)
    · rcases x with ⟨c,u⟩;cases u;cases c <;> rfl
  | succ n ih =>
    by_cases h : a.1 = true
    · simp [param,unparam,h,dot]
    · have h' : a.1 = false := Bool.eq_false_iff.mpr h
      have ht : a.2 ≠ z (n+1) := by intro hh; apply ha; exact Prod.ext h' hh
      rw [unparam,ite_eq_right h]
      rw [param,ite_eq_right h]
      change (x.1,param n a.2 ((a.1 && x.1) ^^ dot a.2 x.2) (unparam n a.2 x.2)) = x
      rw [h']
      simp only [Bool.false_and,Bool.false_xor]
      change (x.1,param n a.2 (dot a.2 x.2) (unparam n a.2 x.2)) = x
      rw [ih a.2 x.2 ht]

theorem zero_add {n} (x : V n) : add (z n) x = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
    change (false ^^ x.1,add (z n) x.2) = x
    rw [ih]; rcases x with ⟨b,v⟩; cases b <;> rfl

theorem add_comm {n} (x y : V n) : add x y = add y x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (x.1 ^^ y.1,add x.2 y.2) = (y.1 ^^ x.1,add y.2 x.2)
    rw [ih]; cases x.1 <;> cases y.1 <;> rfl

theorem dot_zero {n} (x : V n) : dot (z n) x = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ((false && x.1) ^^ dot (z n) x.2) = false
    rw [ih]; rfl

theorem param_flip (n) (a : V (n+1)) (v : V n) :
    param n a true v = add (param n a false v) (param n a true (z n)) := by
  have h := param_add n a true (z n) v
  rw [zero_add,add_comm] at h
  exact h

-- A pointwise exchange of two Boolean predicates preserves their total count.
theorem count_swap {α : Type} (l : List α) (f g p : α → Bool) :
    l.countP f + l.countP g =
      l.countP (fun x => if p x then g x else f x) + l.countP (fun x => if p x then f x else g x) := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [List.countP_cons]
    cases hp : p x <;> cases hf : f x <;> cases hg : g x <;> simp <;> omega

theorem wt_param_split (n) (a : V (n+1)) (ha : a ≠ z (n+1)) (f : V (n+1) → Bool) :
    wt f = wt (fun v => f (param n a false v)) + wt (fun v => f (param n a true v)) := by
  induction n with
  | zero =>
    rw [wt_split]
    rfl
  | succ n ih =>
    by_cases h : a.1 = true
    · rw [wt_split]
      have h0 : (fun v => f (param (n+1) a false v)) = (fun v => if dot a.2 v then hi f v else lo f v) := by
        funext v; rw [param,ite_eq_left h]; cases dot a.2 v <;> rfl
      have h1 : (fun v => f (param (n+1) a true v)) = (fun v => if dot a.2 v then lo f v else hi f v) := by
        funext v; rw [param,ite_eq_left h]; cases dot a.2 v <;> rfl
      rw [h0,h1]
      exact count_swap (en (n+1)) (lo f) (hi f) (dot a.2)
    · have h' : a.1 = false := Bool.eq_false_iff.mpr h
      have ht : a.2 ≠ z (n+1) := by intro hh; apply ha; exact Prod.ext h' hh
      rw [wt_split f,wt_split (fun v => f (param (n+1) a false v)),wt_split (fun v => f (param (n+1) a true v))]
      have hl := ih a.2 ht (lo f)
      have hh := ih a.2 ht (hi f)
      have he (c b : Bool) : (fun v : V n => f (param (n+1) a c (b,v))) = (fun v => f (b,param n a.2 c v)) := by
        funext v; rw [param,ite_eq_right h]
      change wt (lo f) + wt (hi f) = wt (fun v => f (param (n+1) a false (false,v))) + wt (fun v => f (param (n+1) a false (true,v))) + (wt (fun v => f (param (n+1) a true (false,v))) + wt (fun v => f (param (n+1) a true (true,v))))
      rw [he false false,he false true,he true false,he true true]
      change wt (lo f) + wt (hi f) = wt (fun v => lo f (param n a.2 false v)) + wt (fun v => hi f (param n a.2 false v)) + (wt (fun v => lo f (param n a.2 true v)) + wt (fun v => hi f (param n a.2 true v)))
      omega

def sl {n} (f : V (n+1) → Bool) (b : Bool) : V n → Bool := fun x => f (b,x)

theorem deg_slice {n r} (f : V (n+1) → Bool) (b : Bool) (hf : deg r f) : deg r (sl f b) := by
  apply pull r f (fun x => (b,x)) (fun x => (false,x)) _ hf
  intro x a; cases b <;> rfl

theorem degree_const {n} (f : V n → Bool) (hf : deg 0 f) : wt f = 0 ∨ wt f = 2^n := by
  have he : f = (fun _ => f (z n)) := funext (fun x => hf x (z n))
  rw [he,wt_const]; cases f (z n) <;> simp

theorem zeroSliceContained {n} (f : V (n+1) → Bool) (h : wt (lo f) = 0 ∨ wt (hi f) = 0) : contained f := by
  let a : V (n+1) := (true,z n)
  have ha : a ≠ z (n+1) := by intro h; have h' := congrArg Prod.fst h; cases h'
  have hdot (x : V (n+1)) : dot a x = x.1 := by
    change ((true && x.1) ^^ dot (z n) x.2) = x.1
    rw [dot_zero]; cases x.1 <;> rfl
  refine ⟨a,ha,?_⟩
  rcases h with h | h
  · refine ⟨true,?_⟩; intro x hx; rw [hdot]
    rcases x with ⟨b,v⟩; cases b
    · have hz := (wt_zero (lo f)).mp h v
      change f (false,v) = false at hz
      rw [hz] at hx
      contradiction
    · rfl
  · refine ⟨false,?_⟩; intro x hx; rw [hdot]
    rcases x with ⟨b,v⟩; cases b
    · rfl
    · have hz := (wt_zero (hi f)).mp h v
      change f (true,v) = false at hz
      rw [hz] at hx
      contradiction

theorem singleContained {n} (f : V (n+1) → Bool) (h : wt f = 1) : contained f := by
  apply zeroSliceContained f
  rw [wt_split] at h
  omega

theorem factor {n r} (f : V (n+1) → Bool) (hf : deg (r+1) f) (hc : contained f) :
    ∃ g : V n → Bool, deg r g ∧ wt g = wt f := by
  obtain ⟨a,ha,c,hc⟩ := hc
  let g : V n → Bool := fun v => f (param n a false v) ^^ f (param n a true v)
  refine ⟨g,?_,?_⟩
  · have h := pull r (fun x => f x ^^ f (add x (param n a true (z n)))) (param n a false) (param n a false) (param_add n a false) (hf (param n a true (z n)))
    have he : g = (fun v => f (param n a false v) ^^ f (add (param n a false v) (param n a true (z n)))) := by
      funext v; simp only [g,param_flip n a v]
    rw [he]; exact h
  · have h0 (b : Bool) (hb : b ≠ c) (v : V n) : f (param n a b v) = false := by
      cases hh : f (param n a b v)
      · rfl
      · have hh' := hc _ hh; rw [param_dot n a ha] at hh'; exact False.elim (hb hh')
    rw [wt_param_split n a ha f]
    cases c
    · have h1 := h0 true (by decide)
      have hz : (fun v => f (param n a true v)) = fun _ => false := funext h1
      rw [hz,wt_const]
      have he : g = (fun v => f (param n a false v)) := by funext v; simp [g,h1]
      rw [he]; simp
    · have h1 := h0 false (by decide)
      have hz : (fun v => f (param n a false v)) = fun _ => false := funext h1
      rw [hz,wt_const]
      have he : g = (fun v => f (param n a true v)) := by funext v; simp [g,h1]
      rw [he]; simp

def mask {n} (f : V n → Bool) (a : V n) (c : Bool) : V n → Bool :=
  fun x => f x && (dot a x == c)

theorem wt_mask_param {n} (a : V (n+1)) (ha : a ≠ z (n+1)) (c : Bool) (f : V (n+1) → Bool) :
    wt (mask f a c) = wt (fun v => f (param n a c v)) := by
  rw [wt_param_split n a ha (mask f a c)]
  have he (b : Bool) : (fun v => mask f a c (param n a b v)) = (fun v => f (param n a b v) && (b == c)) := by
    funext v; simp only [mask,param_dot n a ha]
  rw [he false,he true]
  cases c <;> simp [wt_const]

theorem mask_nonzero {n} (f : V n → Bool) (h : ¬ contained f) (a : V n) (ha : a ≠ z n) (c : Bool) :
    0 < wt (mask f a c) := by
  by_cases hn : 0 < wt (mask f a c)
  · exact hn
  · exfalso
    have hz : wt (mask f a c) = 0 := by omega
    apply h
    refine ⟨a,ha,!c,?_⟩
    intro x hx
    have hm := (wt_zero (mask f a c)).mp hz x
    simp [mask,hx] at hm
    cases c <;> simpa using hm

-- The two crossing hyperplanes partition the opposite slice's support.
theorem count_complement {α : Type} (l : List α) (f p : α → Bool) :
    l.countP (fun x => f x && p x) + l.countP (fun x => f x && !p x) = l.countP f := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [List.countP_cons]; cases f x <;> cases p x <;> simp <;> omega

theorem cross {n r} (f : V (n+1) → Bool) (hf : deg r f) (hn : ¬ contained f) (s : Bool)
    (hc : contained (sl f s)) : ∃ g h : V n → Bool,
      deg r g ∧ deg r h ∧ 0 < wt g ∧ 0 < wt h ∧ wt g + wt h = wt (sl f (!s)) := by
  obtain ⟨a,ha,c,hc⟩ := hc
  let A : V (n+1) := (false,a)
  let B : V (n+1) := (true,a)
  have hA : A ≠ z (n+1) := by intro hh; exact ha (congrArg Prod.snd hh)
  have hB : B ≠ z (n+1) := by intro hh; have h' := congrArg Prod.fst hh; cases h'
  let d := !c
  let e := !c ^^ s
  let g : V n → Bool := fun x => f (param n A d x)
  let h : V n → Bool := fun x => f (param n B e x)
  have dg : deg r g := pull r f (param n A d) (param n A false) (param_add n A d) hf
  have dh : deg r h := pull r f (param n B e) (param n B false) (param_add n B e) hf
  have wg : wt g = wt (mask f A d) := (wt_mask_param A hA d f).symm
  have wh : wt h = wt (mask f B e) := (wt_mask_param B hB e f).symm
  refine ⟨g,h,dg,dh,by rw [wg]; exact mask_nonzero f hn A hA d,by rw [wh]; exact mask_nonzero f hn B hB e,?_⟩
  have hdA (b : Bool) (x : V n) : dot A (b,x) = dot a x := by
    change ((false && b) ^^ dot a x) = dot a x
    simp
  have hdB (b : Bool) (x : V n) : dot B (b,x) = (b ^^ dot a x) := by
    change ((true && b) ^^ dot a x) = (b ^^ dot a x)
    simp
  have hzA : sl (mask f A d) s = fun _ => false := by
    funext x
    change (f (s,x) && (dot A (s,x) == d)) = false
    rw [hdA]
    cases hh : f (s,x)
    · rfl
    · have h' := hc x hh
      rw [h']; cases c <;> rfl
  have hzB : sl (mask f B e) s = fun _ => false := by
    funext x
    change (f (s,x) && (dot B (s,x) == e)) = false
    rw [hdB]
    cases hh : f (s,x)
    · rfl
    · have h' := hc x hh
      rw [h']; cases c <;> cases s <;> rfl
  have hOppA : sl (mask f A d) (!s) = fun x => sl f (!s) x && (dot a x == d) := by
    funext x; simp only [sl,mask,hdA]
  have hOppB : sl (mask f B e) (!s) = fun x => sl f (!s) x && !(dot a x == d) := by
    funext x; simp only [sl,mask,hdB]
    have he : ((!s ^^ dot a x) == e) = !(dot a x == d) := by
      dsimp [e,d]; cases s <;> cases c <;> cases dot a x <;> rfl
    rw [he]
  have hcnt := count_complement (en n) (sl f (!s)) (fun x => dot a x == d)
  change wt (fun x => sl f (!s) x && (dot a x == d)) + wt (fun x => sl f (!s) x && !(dot a x == d)) = wt (sl f (!s)) at hcnt
  have ws (v : V (n+1) → Bool) : wt v = wt (sl v s) + wt (sl v (!s)) := by
    cases s
    · exact wt_split v
    · calc
        wt v = wt (lo v) + wt (hi v) := wt_split v
        _ = wt (hi v) + wt (lo v) := Nat.add_comm _ _
  rw [wg,wh,ws (mask f A d),ws (mask f B e),hzA,hzB,hOppA,hOppB,wt_const]
  simp only [Bool.false_eq_true,ite_false,Nat.zero_add]
  exact hcnt

-- A concrete affine-slice proof of the binary Reed--Muller first weight gap.
theorem minWeight (n : Nat) : ∀ r (f : V n → Bool), r ≤ n → deg r f →
    0 < wt f → 2^(n-r) ≤ wt f := by
  induction n with
  | zero =>
    intro r f hr hf hp
    have : r = 0 := by omega
    subst r
    simp; omega
  | succ n ih =>
    intro r f hr hf hp
    cases r with
    | zero =>
      rcases degree_const f hf with h | h
      · omega
      · simp; omega
    | succ r =>
      by_cases hfull : r = n
      · subst r; simp; omega
      · have hr' : r+1 ≤ n := by omega
        by_cases hc : contained f
        · obtain ⟨g,hg,he⟩ := factor f hf hc
          have h := ih r g (by omega) hg (by omega)
          have hh : n+1-(r+1) = n-r := by omega
          rw [hh]; omega
        · have hl : 0 < wt (lo f) := by
            by_cases hz : wt (lo f) = 0
            · exact False.elim (hc (zeroSliceContained f (Or.inl hz)))
            · omega
          have hh : 0 < wt (hi f) := by
            by_cases hz : wt (hi f) = 0
            · exact False.elim (hc (zeroSliceContained f (Or.inr hz)))
            · omega
          have h1 := ih (r+1) (lo f) hr' (deg_slice f false hf) hl
          have h2 := ih (r+1) (hi f) hr' (deg_slice f true hf) hh
          have he := wt_split f
          have hpow : n+1-(r+1) = (n-(r+1))+1 := by omega
          rw [hpow,Nat.pow_succ]; omega

theorem smallWeight (n : Nat) : ∀ r (f : V n → Bool), r ≤ n → deg r f →
    0 < wt f → 2*wt f < 3*2^(n-r) →
    wt f = 2^(n-r) ∧ (0 < r → contained f) := by
  induction n with
  | zero =>
    intro r f hr hf hp hs
    have : r = 0 := by omega
    subst r
    rcases degree_const f hf with h | h
    · omega
    · exact ⟨by simpa using h, by omega⟩
  | succ n ih =>
    intro r f hr hf hp hs
    cases r with
    | zero =>
      rcases degree_const f hf with h | h
      · omega
      · exact ⟨by simpa using h, by omega⟩
    | succ r =>
      by_cases hfull : r = n
      · subst r
        have hs' : 2*wt f < 3 := by simpa using hs
        have he : wt f = 1 := by omega
        exact ⟨by simpa using he,fun _ => singleContained f he⟩
      · have hr' : r+1 ≤ n := by omega
        by_cases hc : contained f
        · obtain ⟨g,hg,he⟩ := factor f hf hc
          have hpow : n+1-(r+1) = n-r := by omega
          rw [hpow] at hs ⊢
          have h := ih r g (by omega) hg (by omega) (by omega)
          exact ⟨by omega,fun _ => hc⟩
        · exfalso
          have hl : 0 < wt (lo f) := by
            by_cases hz : wt (lo f) = 0
            · exact False.elim (hc (zeroSliceContained f (Or.inl hz)))
            · omega
          have hh : 0 < wt (hi f) := by
            by_cases hz : wt (hi f) = 0
            · exact False.elim (hc (zeroSliceContained f (Or.inr hz)))
            · omega
          have he := wt_split f
          have hpow : n+1-(r+1) = (n-(r+1))+1 := by omega
          rw [hpow,Nat.pow_succ] at hs
          by_cases hsmall : 2*wt (lo f) < 3*2^(n-(r+1))
          · obtain ⟨hw,hc'⟩ := ih (r+1) (lo f) hr' (deg_slice f false hf) hl hsmall
            obtain ⟨a,b,ha,hb,hap,hbp,hab⟩ := cross f hf hc false (hc' (by omega))
            change wt a + wt b = wt (hi f) at hab
            have h1 := minWeight n (r+1) a hr' ha hap
            have h2 := minWeight n (r+1) b hr' hb hbp
            omega
          · have hsmall' : 2*wt (hi f) < 3*2^(n-(r+1)) := by omega
            obtain ⟨hw,hc'⟩ := ih (r+1) (hi f) hr' (deg_slice f true hf) hh hsmall'
            obtain ⟨a,b,ha,hb,hap,hbp,hab⟩ := cross f hf hc true (hc' (by omega))
            change wt a + wt b = wt (lo f) at hab
            have h1 := minWeight n (r+1) a hr' ha hap
            have h2 := minWeight n (r+1) b hr' hb hbp
            omega

theorem noElevenEighths (n r : Nat) (f : V n → Bool) (hr : r ≤ n)
    (hf : deg r f) (hgap : 3 ≤ n-r)
    (hw : wt f = 2^(n-r)+2^(n-r-2)+2^(n-r-3)) : False := by
  have h2 : n-r = (n-r-3)+3 := by omega
  have h3 : n-r-2 = (n-r-3)+1 := by omega
  have he : 2^(n-r) = 8*2^(n-r-3) := by
    calc
      2^(n-r) = 2^((n-r-3)+3) := congrArg (fun z : Nat => 2^z) h2
      _ = 8*2^(n-r-3) := by rw [Nat.pow_add]; omega
  have he2 : 2^(n-r-2) = 2*2^(n-r-3) := by rw [h3,Nat.pow_succ]; omega
  have hw' : wt f = 11*2^(n-r-3) := by omega
  have hp : 0 < 2^(n-r-3) := Nat.two_pow_pos _
  have h := smallWeight n r f hr hf (by omega) (by omega)
  omega

-- Connect the derivative degree to literal products of linear functions.
theorem add_assoc {n} (x y v : V n) : add (add x y) v = add x (add y v) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ((x.1 ^^ y.1) ^^ v.1,add (add x.2 y.2) v.2) = (x.1 ^^ (y.1 ^^ v.1),add x.2 (add y.2 v.2))
    rw [ih]; cases x.1 <;> cases y.1 <;> cases v.1 <;> rfl

theorem deg_const {n} (r : Nat) (c : Bool) : deg r (fun _ : V n => c) := by
  induction r generalizing c with
  | zero => exact fun _ _ => rfl
  | succ r ih => intro a; cases c <;> exact ih false

theorem deg_raise {n} (r : Nat) (f : V n → Bool) (hf : deg r f) : deg (r+1) f := by
  induction r generalizing f with
  | zero =>
    intro a x y
    have hx := hf x (add x a); have hy := hf y (add y a)
    change (f x ^^ f (add x a)) = (f y ^^ f (add y a))
    rw [←hx,←hy]; cases f x <;> cases f y <;> rfl
  | succ r ih => intro a; exact ih _ (hf a)

theorem deg_mono {n r s} (f : V n → Bool) (h : r ≤ s) (hf : deg r f) : deg s f := by
  induction h with
  | refl => exact hf
  | step h ih => exact deg_raise _ f ih

theorem deg_xor {n} (r : Nat) (f g : V n → Bool) (hf : deg r f) (hg : deg r g) :
    deg r (fun x => f x ^^ g x) := by
  induction r generalizing f g with
  | zero =>
    intro x y
    change (f x ^^ g x) = (f y ^^ g y)
    rw [hf x y,hg x y]
  | succ r ih =>
    intro a
    have h := ih (fun x => f x ^^ f (add x a)) (fun x => g x ^^ g (add x a)) (hf a) (hg a)
    have he : (fun x => (f x ^^ g x) ^^ (f (add x a) ^^ g (add x a))) = (fun x => (f x ^^ f (add x a)) ^^ (g x ^^ g (add x a))) := by
      funext x; cases f x <;> cases g x <;> cases f (add x a) <;> cases g (add x a) <;> rfl
    rw [he]; exact h

theorem deg_shift {n} (r : Nat) (f : V n → Bool) (a : V n) (hf : deg r f) : deg r (fun x => f (add x a)) := by
  apply pull r f (fun x => add x a) (fun x => x) _ hf
  intro x b
  rw [add_assoc,add_assoc,add_comm b a]

theorem deg_mul {n} (r s : Nat) (f g : V n → Bool) (hf : deg r f) (hg : deg s g) :
    deg (r+s) (fun x => f x && g x) := by
  induction r generalizing s f g with
  | zero =>
    have he : f = fun _ => f (z n) := funext (fun x => hf x (z n))
    rw [he]; cases hc : f (z n)
    · have h' : (fun x => false && g x) = fun _ => false := by funext x; cases g x <;> rfl
      rw [h']; exact deg_const _ false
    · have h' : (fun x => true && g x) = g := by funext x; cases g x <;> rfl
      rw [h',Nat.zero_add]; exact hg
  | succ r ihr =>
    induction s generalizing f g with
    | zero =>
      have he : g = fun _ => g (z n) := funext (fun x => hg x (z n))
      rw [he]; cases hc : g (z n)
      · have h' : (fun x => f x && false) = fun _ => false := by funext x; cases f x <;> rfl
        rw [h']; exact deg_const _ false
      · have h' : (fun x => f x && true) = f := by funext x; cases f x <;> rfl
        rw [h',Nat.add_zero]; exact hf
    | succ s ihs =>
      have he : r+1+(s+1) = (r+1+s)+1 := by omega
      rw [he]; intro a
      have h1 := ihr (s+1) (fun x => f x ^^ f (add x a)) (fun x => g (add x a)) (hf a) (deg_shift (s+1) g a hg)
      have h2 := ihs f (fun x => g x ^^ g (add x a)) hf (hg a)
      have hEq : r+(s+1) = r+1+s := by omega
      rw [hEq] at h1
      have h := deg_xor (r+1+s) _ _ h1 h2
      have hid : (fun x => (f x && g x) ^^ (f (add x a) && g (add x a))) =
          (fun x => ((f x ^^ f (add x a)) && g (add x a)) ^^ (f x && (g x ^^ g (add x a)))) := by
        funext x; cases f x <;> cases g x <;> cases f (add x a) <;> cases g (add x a) <;> rfl
      rw [hid]; exact h

theorem deg_dot {n} (a : V n) : deg 1 (dot a) := by
  intro b x y
  change (dot a x ^^ dot a (add x b)) = (dot a y ^^ dot a (add y b))
  rw [dot_add,dot_add]
  cases dot a x <;> cases dot a y <;> cases dot a b <;> rfl

def prodEval {n} : List (V n) → V n → Bool
  | [],_ => true
  | a::as,x => dot a x && prodEval as x

def polyEval {n} : List (List (V n)) → V n → Bool
  | [],_ => false
  | p::ps,x => prodEval p x ^^ polyEval ps x

theorem prod_degree {n} (p : List (V n)) : deg p.length (prodEval p) := by
  induction p with
  | nil => exact deg_const 0 true
  | cons a as ih =>
    have h := deg_mul 1 as.length (dot a) (prodEval as) (deg_dot a) ih
    have he : 1+as.length = (a::as).length := by simp; omega
    rw [he] at h; exact h

theorem poly_degree {n} (r : Nat) (ps : List (List (V n)))
    (h : ∀ p ∈ ps, p.length ≤ r) : deg r (polyEval ps) := by
  induction ps with
  | nil => exact deg_const r false
  | cons p ps ih =>
    exact deg_xor r _ _ (deg_mono (prodEval p) (h p (by simp)) (prod_degree p)) (ih (fun q hq => h q (by simp [hq])))

theorem dot_right_zero {n} (a : V n) : dot a (z n) = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ((a.1 && false) ^^ dot a.2 (z n)) = false
    rw [ih]; cases a.1 <;> rfl

theorem prod_zero {n} (p : List (V n)) (h : 0 < p.length) : prodEval p (z n) = false := by
  cases p with
  | nil => simp at h
  | cons a as =>
    simp only [prodEval,dot_right_zero,Bool.false_and]

theorem poly_zero {n} (ps : List (List (V n))) (h : ∀ p ∈ ps, 0 < p.length) : polyEval ps (z n) = false := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [polyEval,prod_zero p (h p (by simp)),ih (fun q hq => h q (by simp [hq]))]
    rfl

-- Exact enumeration of the nonzero labels, not a count that silently includes zero.
def nzWeight {n} (f : V n → Bool) : Nat := wt (fun x => f x && !(decide (x = z n)))

theorem wt_single_zero (n : Nat) : wt (fun x : V n => decide (x = z n)) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [wt_split]
    have h0 : lo (fun x : V (n+1) => decide (x = z (n+1))) = (fun x => decide (x = z n)) := by
      funext x; change decide ((false,x) = (false,z n)) = decide (x = z n)
      simp
    have h1 : hi (fun x : V (n+1) => decide (x = z (n+1))) = (fun _ => false) := by
      funext x; change decide ((true,x) = (false,z n)) = false
      simp
    rw [h0,h1,ih,wt_const]; simp

theorem wt_nz {n} (f : V n → Bool) (h : f (z n) = true) : wt f = nzWeight f + 1 := by
  have he : (fun x => f x && decide (x = z n)) = (fun x => decide (x = z n)) := by
    funext x; by_cases hx : x = z n
    · subst x; simp [h]
    · simp [hx]
  have hs := count_complement (en n) f (fun x => decide (x = z n))
  change wt (fun x => f x && decide (x = z n)) + nzWeight f = wt f at hs
  rw [he,wt_single_zero] at hs; omega

-- Every perfect matching contributes a product of h linear entries.
def pairings : Nat → List Nat → List (List (Nat × Nat))
  | 0,xs => if xs.isEmpty then [[]] else []
  | _+1,[] => []
  | h+1,i::xs => xs.flatMap (fun j => (pairings h (xs.erase j)).map (fun p => (i,j)::p))

theorem pairings_length (h : Nat) (xs : List Nat) (p : List (Nat × Nat)) (hp : p ∈ pairings h xs) : p.length = h := by
  induction h generalizing xs p with
  | zero =>
    simp only [pairings] at hp
    split at hp <;> simp_all
  | succ h ih =>
    cases xs with
    | nil => simp [pairings] at hp
    | cons i xs =>
      simp only [pairings,List.mem_flatMap,List.mem_map] at hp
      obtain ⟨j,_,q,hq,rfl⟩ := hp
      simp [ih _ _ hq]

-- Every enumerated pairing uses every vertex exactly once (up to permutation).
def vertices (p : List (Nat × Nat)) : List Nat := p.flatMap (fun ij => [ij.1,ij.2])

theorem pairings_vertices (h : Nat) (xs : List Nat) (p : List (Nat × Nat))
    (hp : p ∈ pairings h xs) : xs.Perm (vertices p) := by
  induction h generalizing xs p with
  | zero =>
    cases xs <;> simp [pairings] at hp
    subst p; simp [vertices]
  | succ h ih =>
    cases xs with
    | nil => simp [pairings] at hp
    | cons i xs =>
      simp only [pairings,List.mem_flatMap,List.mem_map] at hp
      obtain ⟨j,hj,q,hq,rfl⟩ := hp
      have H := (List.perm_cons_erase hj).trans ((ih _ _ hq).cons j)
      simpa [vertices] using H.cons i

-- No matching is counted twice: the first edge is incident to the first
-- remaining vertex, and its other endpoint determines a unique branch.
theorem pairings_nodup (h : Nat) (xs : List Nat) (hx : xs.Nodup) : (pairings h xs).Nodup := by
  induction h generalizing xs with
  | zero => simp only [pairings]; split <;> simp
  | succ h ih =>
    cases xs with
    | nil => simp [pairings]
    | cons i xs =>
      rw [List.nodup_cons] at hx
      change List.Pairwise (· ≠ ·) (xs.flatMap (fun j => (pairings h (xs.erase j)).map (fun p => (i,j)::p)))
      rw [List.pairwise_flatMap]
      constructor
      · intro j hj
        exact List.pairwise_map.mpr ((ih _ (hx.2.erase j)).imp (by intro a b hab he; exact hab (List.cons.inj he).2))
      · apply hx.2.imp
        intro a b hab x hx y hy he
        obtain ⟨p,_,rfl⟩ := List.mem_map.mp hx
        obtain ⟨q,_,rfl⟩ := List.mem_map.mp hy
        exact hab (congrArg Prod.snd (List.cons.inj he).1)

def pfTerms {m} (h : Nat) (M : Nat → Nat → V m) : List (List (V m)) :=
    (pairings h (List.range (2*h))).map (fun p => p.map (fun ij => M ij.1 ij.2))

def pfWord {m} (h : Nat) (M : Nat → Nat → V m) : V m → Bool := polyEval (pfTerms h M)

theorem pfTerms_length {m} (h : Nat) (M : Nat → Nat → V m) (p : List (V m)) (hp : p ∈ pfTerms h M) : p.length = h := by
  simp only [pfTerms,List.mem_map] at hp
  obtain ⟨q,hq,rfl⟩ := hp
  rw [List.length_map]; exact pairings_length h _ q hq

theorem literalPfaffianGap (m h : Nat) (M : Nat → Nat → V m) (hh : 0 < h) (hm : h+3 ≤ m) :
    nzWeight (fun b => !(pfWord h M b)) ≠ 2^(m-h)+2^(m-h-2)+2^(m-h-3)-1 := by
  intro H
  have hD : deg h (pfWord h M) := poly_degree h _ (fun p hp => by rw [pfTerms_length h M p hp]; exact Nat.le_refl _)
  have hZ : pfWord h M (z m) = false := poly_zero _ (fun p hp => by rw [pfTerms_length h M p hp]; exact hh)
  let g : V m → Bool := fun b => !(pfWord h M b)
  have hg : deg h g := by
    have he : g = fun b => true ^^ pfWord h M b := by funext b; change (!pfWord h M b) = (true ^^ pfWord h M b); cases pfWord h M b <;> rfl
    rw [he]; exact deg_xor h _ _ (deg_const h true) hD
  have hz : g (z m) = true := by simp [g,hZ]
  have hw := wt_nz g hz
  have hp : 0 < 2^(m-h) := Nat.two_pow_pos _
  apply noElevenEighths m h g (by omega) hg (by omega)
  change nzWeight g = 2^(m-h)+2^(m-h-2)+2^(m-h-3)-1 at H
  rw [hw,H]
  exact Nat.sub_add_cancel (Nat.le_trans (Nat.le_trans hp (Nat.le_add_right _ _)) (Nat.le_add_right _ _))

end ActualGap110
#print axioms ActualGap110.minWeight
#print axioms ActualGap110.smallWeight
#print axioms ActualGap110.noElevenEighths
#print axioms ActualGap110.literalPfaffianGap
#print axioms ActualGap110.en_nodup
#print axioms ActualGap110.pairings_vertices
#print axioms ActualGap110.pairings_nodup

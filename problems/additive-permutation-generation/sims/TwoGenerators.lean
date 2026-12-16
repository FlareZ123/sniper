import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace AdditiveTwo
abbrev Map := Nat → Nat

def mul (f g : Map) : Map := fun x => f (g x)

def power (f : Map) : Nat → Map
  | 0 => id
  | k+1 => mul f (power f k)

/-- A composition-closed collection of total maps containing the identity. -/
structure Closed (S : Map → Prop) : Prop where
  one : S id
  mul : ∀ {f g}, S f → S g → S (mul f g)

theorem pow_mem {S : Map → Prop} (h : Closed S) {f : Map} (hf : S f) (k : Nat) : S (power f k) := by
  induction k with
  | zero => exact h.one
  | succ k ih => exact h.mul hf ih

theorem power_add (f : Map) (a b : Nat) (x : Nat) :
    power f (a+b) x = power f a (power f b x) := by
  induction a with
  | zero => simp [power]
  | succ a ih => rw [Nat.succ_add]; simp [power, mul, ih]

def swap (a b : Nat) : Map := fun x => if x=a then b else if x=b then a else x

theorem swap_invol (a b x : Nat) : swap a b (swap a b x) = x := by
  by_cases hab : a=b
  · subst b; simp [swap]; split <;> simp_all
  · by_cases hxa : x=a
    · subst x; simp [swap,hab,Ne.symm hab]
    · by_cases hxb : x=b
      · subst x; simp [swap,hab,Ne.symm hab]
      · simp [swap,hxa,hxb]

theorem swap_sym (a b : Nat) : swap a b = swap b a := by
  funext x
  by_cases h : a=b
  · simp [h]
  · by_cases ha:x=a <;> by_cases hb:x=b <;> simp_all [swap]

theorem swap_eq_id (a : Nat) : swap a a = id := by
  funext x; by_cases h:x=a <;> simp_all [swap]

theorem swap_bound {a b x n : Nat} (ha:a<n) (hb:b<n) (hx:x<n) : swap a b x<n := by
  unfold swap
  split
  · exact hb
  · split <;> omega

theorem swap_conjugate (a b c : Nat) (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
    mul (swap b c) (mul (swap a b) (swap b c)) = swap a c := by
  funext x
  by_cases hxa:x=a
  · subst x; simp [mul,swap,hab,hac,Ne.symm hab,Ne.symm hac,hbc,Ne.symm hbc]
  · by_cases hxb:x=b
    · subst x; simp [mul,swap,hab,hac,Ne.symm hab,Ne.symm hac,hbc,Ne.symm hbc]
    · by_cases hxc:x=c
      · subst x; simp [mul,swap,hab,hac,Ne.symm hab,Ne.symm hac,hbc,Ne.symm hbc]
      · simp [mul,swap,hxa,hxb,hxc]

theorem all_swaps {S : Map → Prop} (h : Closed S) (n : Nat)
    (adj : ∀ i, i+1<n → S (swap i (i+1))) :
    ∀ a b, a<n → b<n → S (swap a b) := by
  have inc : ∀ b, b<n → ∀ a, a≤b → S (swap a b) := by
    intro b
    induction b with
    | zero =>
      intro hb a ha
      have H : a=0 := by omega
      rw [H,swap_eq_id]
      exact h.one
    | succ b ih =>
      intro hb a ha
      by_cases he : a=b+1
      · rw [he,swap_eq_id]; exact h.one
      · by_cases he' : a=b
        · rw [he']
          exact adj b hb
        · have hb' : b<n := by omega
          have ha' : a≤b := by omega
          have H := h.mul (adj b hb) (h.mul (ih hb' a ha') (adj b hb))
          rw [swap_conjugate a b (b+1) (by omega) (by omega) (by omega)] at H
          exact H
  intro a b ha hb
  by_cases hle : a≤b
  · exact inc b hb a hle
  · rw [swap_sym]; exact inc a ha b (by omega)

/-- A literal finite permutation extended by the identity outside [0,n).
    Bounded injectivity is equivalent to bijectivity on this finite interval. -/
def PermOn (n : Nat) (f : Map) : Prop :=
  (∀ x, x<n → f x<n) ∧ (∀ x y, f x=f y → x=y) ∧ (∀ x, n≤x → f x=x)

theorem all_perms {S : Map → Prop} (h : Closed S) (n : Nat)
    (hs : ∀ a b, a<n → b<n → S (swap a b)) :
    ∀ f, PermOn n f → S f := by
  induction n with
  | zero =>
    intro f hf
    have H : f=id := by funext x; exact hf.2.2 x (by omega)
    rw [H]; exact h.one
  | succ n ih =>
    intro f hf
    let a := f n
    have ha : a<n+1 := hf.1 n (by omega)
    have ht : S (swap a n) := hs a n ha (by omega)
    let g := mul (swap a n) f
    have gn : g n=n := by simp [g,mul,swap,a]
    have ginj : ∀ x y, g x=g y → x=y := by
      intro x y he
      apply hf.2.1
      have H := congrArg (swap a n) he
      simpa [g,mul,swap_invol] using H
    have gout : ∀ x, n≤x → g x=x := by
      intro x hx
      by_cases he:x=n
      · simpa [he] using gn
      · have ho : n+1≤x := by omega
        have fx := hf.2.2 x ho
        simp [g,mul,fx,swap,show x≠a by omega,he]
    have gb : ∀ x, x<n → g x<n := by
      intro x hx
      have H : g x<n+1 := swap_bound ha (by omega) (hf.1 x (by omega))
      by_cases hn : g x<n
      · exact hn
      · have he : g x=n := by omega
        have := ginj x n (he.trans gn.symm)
        omega
    have hg : S g := ih (fun a b ha hb => hs a b (by omega) (by omega)) g ⟨gb,ginj,gout⟩
    have H : mul (swap a n) g=f := by funext x; simp [g,mul,swap_invol]
    rw [←H]; exact h.mul ht hg

/-- Cyclic rotation on [0,n), identity outside. -/
def rot (n d : Nat) : Map := fun x => if x<n then (x+d)%n else x

theorem rot_add (n a b : Nat) (hn:0<n) :
    mul (rot n a) (rot n b) = rot n (a+b) := by
  funext x
  by_cases hx:x<n
  · have hb : (x+b)%n<n := Nat.mod_lt _ hn
    simp [mul,rot,hx,hb]
    congr 1
    omega
  · simp [mul,rot,hx]

theorem rot_zero (n : Nat) : rot n 0 = id := by
  funext x
  by_cases hx:x<n
  · simp [rot,hx,Nat.mod_eq_of_lt hx]
  · simp [rot,hx]

theorem rot_self (n : Nat) : rot n n = id := by
  funext x; by_cases hx:x<n
  · simp [rot,hx,Nat.add_mod_right,Nat.mod_eq_of_lt hx]
  · simp [rot,hx]

theorem rot_power (n k : Nat) (hn:0<n) : power (rot n 1) k = rot n k := by
  induction k with
  | zero => rw [power,rot_zero]
  | succ k ih => rw [power,ih,rot_add n 1 k hn]; congr 1; omega

theorem rot_mem {S : Map → Prop} (h : Closed S) {n : Nat} (hn:0<n)
    (hc : S (rot n 1)) (d : Nat) : S (rot n d) := by
  rw [←rot_power n d hn]; exact pow_mem h hc d

theorem inverse_rot (n d : Nat) (hd:d≤n) (hn:0<n) :
    (∀ x, rot n d (rot n (n-d) x)=x) ∧
    (∀ x, rot n (n-d) (rot n d x)=x) := by
  constructor <;> intro x
  · have H := congrFun (rot_add n d (n-d) hn) x
    have e:d+(n-d)=n := by omega
    rw [e,rot_self] at H; exact H
  · have H := congrFun (rot_add n (n-d) d hn) x
    have e:n-d+d=n := by omega
    rw [e,rot_self] at H; exact H

theorem rot_period (n d : Nat) (hn:0<n) : rot n (n+d)=rot n d := by
  have H := rot_add n n d hn
  rw [rot_self] at H
  exact H.symm

theorem backward_power (n k : Nat) (hn:0<n) (hk:k≤n) :
    power (rot n (n-1)) k=rot n (n-k) := by
  induction k with
  | zero => rw [power,Nat.sub_zero,rot_self]
  | succ k ih =>
    rw [power,ih (by omega),rot_add n (n-1) (n-k) hn]
    have E:n-1+(n-k)=n+(n-(k+1)) := by omega
    rw [E,rot_period n _ hn]

theorem cycle_from_half {S : Map → Prop} (h : Closed S) (t : Nat) (ht:0<t)
    (hp : S (rot (2*t+1) t)) : S (rot (2*t+1) 1) := by
  have H := h.mul hp hp
  rw [rot_add (2*t+1) t t (by omega)] at H
  have e:t+t=2*t+1-1 := by omega
  rw [e] at H
  have G := pow_mem h H (2*t)
  rw [backward_power (2*t+1) (2*t) (by omega) (by omega)] at G
  have he:2*t+1-2*t=1 := by omega
  rwa [he] at G

/-- Conjugating a transposition by any map with a two-sided inverse. -/
theorem conj_swap (f g : Map) (a b : Nat)
    (hfg : ∀ x, f (g x)=x) (hgf : ∀ x, g (f x)=x) :
    mul f (mul (swap a b) g) = swap (f a) (f b) := by
  funext x
  by_cases ha:g x=a
  · have hx:f a=x := by rw [←ha,hfg]
    change f (swap a b (g x))=swap (f a) (f b) x
    rw [ha,←hx]
    simp [swap]
  · by_cases hb:g x=b
    · have hx:f b=x := by rw [←hb,hfg]
      have hn:x≠f a := by intro H; apply ha; rw [H,hgf]
      change f (swap a b (g x))=swap (f a) (f b) x
      have hba : b≠a := by intro H; exact ha (hb.trans H)
      rw [hb]
      simp [swap,hba,hx,hn]
    · have hna:x≠f a := by intro H; apply ha; rw [H,hgf]
      have hnb:x≠f b := by intro H; apply hb; rw [H,hgf]
      simp [mul,swap,ha,hb,hna,hnb,hfg]

theorem cycle_and_swap {S : Map → Prop} (h : Closed S) (n : Nat) (hn:2<n)
    (hc:S (rot n 1)) (hs:S (swap 1 2)) : ∀ f, PermOn n f → S f := by
  have H : ∀ i, i+1<n → S (swap i (i+1)) := by
    intro i hi
    let d := if i=0 then n-1 else i-1
    have hd:d≤n := by unfold d; split <;> omega
    have hr := rot_mem h (by omega : 0<n) hc d
    have hr' := rot_mem h (by omega : 0<n) hc (n-d)
    have inv := inverse_rot n d hd (by omega)
    have eq1 : rot n d 1=i := by
      unfold rot d
      simp only [show 1<n by omega,ite_true]
      by_cases he:i=0
      · subst i
        simp only [ite_true]
        have E:1+(n-1)=n := by omega
        rw [E,Nat.mod_self]
      · simp [he]; rw [Nat.mod_eq_of_lt (by omega : 1+(i-1)<n)]; omega
    have eq2 : rot n d 2=i+1 := by
      unfold rot d
      simp only [show 2<n by omega,ite_true]
      by_cases he:i=0
      · simp only [he,ite_true]
        have E:2+(n-1)=1+n := by omega
        rw [E,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega : 1<n)]
      · simp [he]; rw [Nat.mod_eq_of_lt (by omega : 2+(i-1)<n)]; omega
    have HH := h.mul hr (h.mul hs hr')
    rw [conj_swap (rot n d) (rot n (n-d)) 1 2 inv.1 inv.2,eq1,eq2] at HH
    exact HH
  exact all_perms h n (all_swaps h n H)

/-- A finite loc map, embedded in a consecutive block of the natural numbers. -/
def loc (d : Nat) (l : List Nat) : Map := fun x =>
  if d≤x ∧ x<d+l.length then d+(l[x-d]?.getD 0) else x

def GoodList (l : List Nat) : Prop := ∀ i : Fin l.length, l[i.val]?.getD 0 < l.length

def Fixes (n : Nat) (f : Map) : Prop := ∀ x, n≤x → f x=x

theorem local_fixed (n d : Nat) (l : List Nat) (h : d+l.length≤n) : Fixes n (loc d l) := by
  intro x hx
  simp [loc,show ¬x<d+l.length by omega]

theorem fixed_mul {n : Nat} {f g : Map} (hf:Fixes n f) (hg:Fixes n g) : Fixes n (mul f g) := by
  intro x hx; simp [mul,hf x hx,hg x hx]

theorem fixed_power {n : Nat} {f : Map} (hf:Fixes n f) (k : Nat) : Fixes n (power f k) := by
  induction k with
  | zero => intro x _; rfl
  | succ k ih => exact fixed_mul hf ih

theorem finite_eq (n : Nat) {f g : Map} (h : ∀ i:Fin n, f i=g i)
    (hf:Fixes n f) (hg:Fixes n g) : f=g := by
  funext x
  by_cases hx:x<n
  · exact h ⟨x,hx⟩
  · rw [hf x (by omega),hg x (by omega)]

theorem translate_local (n d : Nat) (l : List Nat) (hn:0<n)
    (hd:d+l.length≤n) (hl:GoodList l) :
    mul (rot n d) (mul (loc 0 l) (rot n (n-d))) = loc d l := by
  funext x
  by_cases hx:x<n
  · by_cases hxd:d≤x
    · have hmod : rot n (n-d) x=x-d := by
        simp only [rot,hx,ite_true]
        have e:x+(n-d)=(x-d)+n := by omega
        rw [e,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega : x-d<n)]
      by_cases hxl:x<d+l.length
      · have hb : l[x-d]?.getD 0<l.length := hl ⟨x-d,by omega⟩
        have hf : loc 0 l (x-d)=l[x-d]?.getD 0 := by
          simp [loc,show x-d<l.length by omega]
        change rot n d (loc 0 l (rot n (n-d) x))=loc d l x
        rw [hmod,hf]
        simp only [rot,show l[x-d]?.getD 0<n by omega,ite_true]
        rw [Nat.mod_eq_of_lt (by omega : l[x-d]?.getD 0+d<n)]
        simp [loc,hxd,hxl]
        omega
      · have hf : loc 0 l (x-d)=x-d := by
          simp [loc,show ¬x-d<l.length by omega]
        change rot n d (loc 0 l (rot n (n-d) x))=loc d l x
        rw [hmod,hf]
        simp only [rot,show x-d<n by omega,ite_true]
        rw [Nat.mod_eq_of_lt (by omega : x-d+d<n)]
        simp [loc,hxl]
        omega
    · have hm : rot n (n-d) x=x+(n-d) := by
        simp [rot,hx,Nat.mod_eq_of_lt (by omega : x+(n-d)<n)]
      have hf : loc 0 l (x+(n-d))=x+(n-d) := by
        simp [loc,show ¬x+(n-d)<l.length by omega]
      change rot n d (loc 0 l (rot n (n-d) x))=loc d l x
      rw [hm,hf]
      simp only [rot,show x+(n-d)<n by omega,ite_true]
      have e:x+(n-d)+d=x+n := by omega
      rw [e,Nat.add_mod_right,Nat.mod_eq_of_lt hx]
      simp [loc,hxd]
  · have H0 : loc 0 l x=x := local_fixed n 0 l (by omega) x (by omega)
    have Hd : loc d l x=x := local_fixed n d l hd x (by omega)
    simp [mul,rot,hx,H0,Hd]

theorem translate_mem {S : Map → Prop} (h:Closed S) (n d : Nat) (l : List Nat)
    (hn:0<n) (hd:d+l.length≤n) (hl:GoodList l) (hc:S (rot n 1))
    (hp:S (loc 0 l)) : S (loc d l) := by
  rw [←translate_local n d l hn hd hl]
  exact h.mul (rot_mem h hn hc d) (h.mul hp (rot_mem h hn hc (n-d)))

theorem untranslate_mem {S : Map → Prop} (h:Closed S) (n d : Nat) (l : List Nat)
    (hn:0<n) (hd:d+l.length≤n) (hl:GoodList l) (hc:S (rot n 1))
    (hp:S (loc d l)) : S (loc 0 l) := by
  have H := h.mul (rot_mem h hn hc (n-d)) (h.mul hp (rot_mem h hn hc d))
  have iv := inverse_rot n d (by omega) hn
  have eq : mul (rot n (n-d)) (mul (loc d l) (rot n d)) = loc 0 l := by
    rw [←translate_local n d l hn hd hl]
    funext x; simp [mul,iv.2]
  rw [eq] at H; exact H

def qList : List Nat := [2,4,1,3,0]
def aList : List Nat := [6,1,2,3,0,5,4]
def aiList : List Nat := [4,1,2,3,6,5,0]
def tiList : List Nat := [4,1,0,3,2]

theorem q_good : GoodList qList := by unfold GoodList; decide
theorem a_good : GoodList aList := by unfold GoodList; decide
theorem ai_good : GoodList aiList := by unfold GoodList; decide
theorem ti_good : GoodList tiList := by unfold GoodList; decide

def commWord (a b : Map) (ia ib : Map) : Map := mul a (mul b (mul ia ib))

theorem first_comm :
    commWord (loc 0 qList) (loc 4 qList) (power (loc 0 qList) 3)
      (power (loc 4 qList) 3) = loc 0 aList := by
  apply finite_eq 9
  · decide
  · exact fixed_mul (local_fixed 9 0 qList (by decide))
      (fixed_mul (local_fixed 9 4 qList (by decide))
        (fixed_mul (fixed_power (local_fixed 9 0 qList (by decide)) 3)
          (fixed_power (local_fixed 9 4 qList (by decide)) 3)))
  · exact local_fixed 9 0 aList (by decide)

theorem a_inverse : power (loc 0 aList) 2 = loc 0 aiList := by
  apply finite_eq 7
  · decide
  · exact fixed_power (local_fixed 7 0 aList (by decide)) 2
  · exact local_fixed 7 0 aiList (by decide)

theorem second_comm :
    commWord (loc 0 aList) (loc 2 aiList) (power (loc 0 aList) 2)
      (power (loc 2 aiList) 2) = loc 4 tiList := by
  apply finite_eq 9
  · decide
  · exact fixed_mul (local_fixed 9 0 aList (by decide))
      (fixed_mul (local_fixed 9 2 aiList (by decide))
        (fixed_mul (fixed_power (local_fixed 9 0 aList (by decide)) 2)
          (fixed_power (local_fixed 9 2 aiList (by decide)) 2)))
  · exact local_fixed 9 4 tiList (by decide)

theorem final_swap : mul (loc 0 tiList) (loc 0 qList) = swap 1 2 := by
  apply finite_eq 5
  · decide
  · exact fixed_mul (local_fixed 5 0 tiList (by decide)) (local_fixed 5 0 qList (by decide))
  · intro x hx; simp [swap,show x≠1 by omega,show x≠2 by omega]

theorem local_q_generates {S : Map → Prop} (h:Closed S) (n : Nat) (hn:9≤n)
    (hc:S (rot n 1)) (hq:S (loc 0 qList)) : ∀ f, PermOn n f → S f := by
  have hq4 : S (loc 4 qList) := translate_mem h n 4 qList (by omega) (by simp [qList]; omega) q_good hc hq
  have ha := h.mul hq (h.mul hq4 (h.mul (pow_mem h hq 3) (pow_mem h hq4 3)))
  change S (commWord (loc 0 qList) (loc 4 qList) (power (loc 0 qList) 3) (power (loc 4 qList) 3)) at ha
  rw [first_comm] at ha
  have hai := pow_mem h ha 2
  rw [a_inverse] at hai
  have hb : S (loc 2 aiList) := translate_mem h n 2 aiList (by omega) (by simp [aiList]; omega) ai_good hc hai
  have hd := h.mul ha (h.mul hb (h.mul (pow_mem h ha 2) (pow_mem h hb 2)))
  change S (commWord (loc 0 aList) (loc 2 aiList) (power (loc 0 aList) 2) (power (loc 2 aiList) 2)) at hd
  rw [second_comm] at hd
  have ht := untranslate_mem h n 4 tiList (by omega) (by simp [tiList]; omega) ti_good hc hd
  have hs := h.mul ht hq
  rw [final_swap] at hs
  exact cycle_and_swap h n (by omega) hc hs

/-- The nonmodular sum condition on ordinary indices. -/
def Additive (n t : Nat) (f : Map) : Prop :=
  PermOn n f ∧
  (∀ i, i<n → t≤i+f i ∧ i+f i<n+t) ∧
  (∀ i j, i<n → j<n → i+f i=j+f j → i=j)

theorem bounded_perm {n : Nat} {f : Map}
    (hb : ∀ i, i<n → f i<n) (hi : ∀ i j, i<n → j<n → f i=f j → i=j)
    (hf : Fixes n f) : PermOn n f := by
  refine ⟨hb,?_,hf⟩
  intro x y he
  by_cases hx:x<n <;> by_cases hy:y<n
  · exact hi x y hx hy he
  · have H := hb x hx
    rw [hf y (by omega)] at he
    omega
  · have H := hb y hy
    rw [hf x (by omega)] at he
    omega
  · rw [hf x (by omega),hf y (by omega)] at he; exact he

theorem rot_perm (n d : Nat) (hn:0<n) (hd:d≤n) : PermOn n (rot n d) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx; simp [rot,hx,Nat.mod_lt _ hn]
  · intro x y he
    have H := congrArg (rot n (n-d)) he
    simpa [(inverse_rot n d hd hn).2] using H
  · intro x hx; simp [rot,show ¬x<n by omega]

theorem perm_mul {n : Nat} {f g : Map} (hf:PermOn n f) (hg:PermOn n g) : PermOn n (mul f g) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx; exact hf.1 _ (hg.1 x hx)
  · intro x y he; exact hg.2.1 x y (hf.2.1 _ _ he)
  · intro x hx; simp [mul,hf.2.2 x hx,hg.2.2 x hx]

theorem half_additive (t : Nat) : Additive (2*t+1) t (rot (2*t+1) t) := by
  let n:=2*t+1
  have hp := rot_perm n t (by omega) (by omega)
  have lo (i : Nat) (h:i≤t) : rot n t i=i+t := by
    simp [rot,show i<n by omega,Nat.mod_eq_of_lt (by omega : i+t<n)]
  have hi (i : Nat) (h:t<i) (hb:i<n) : rot n t i=i+t-n := by
    have E : i+t=(i+t-n)+n := by omega
    simp only [rot,hb,ite_true]
    calc
      (i+t)%n = ((i+t-n)+n)%n := congrArg (fun z => z%n) E
      _ = i+t-n := by rw [Nat.add_mod_right,Nat.mod_eq_of_lt (by omega : i+t-n<n)]
  refine ⟨hp,?_,?_⟩
  · intro i hb
    by_cases h:i≤t
    · rw [lo i h]; omega
    · rw [hi i (by omega) hb]; omega
  · intro i j hbi hbj he
    by_cases h:i≤t <;> by_cases h':j≤t
    · rw [lo i h,lo j h'] at he; omega
    · rw [lo i h,hi j (by omega) hbj] at he; omega
    · rw [hi i (by omega) hbi,lo j h'] at he; omega
    · rw [hi i (by omega) hbi,hi j (by omega) hbj] at he; omega

-- All tables are literal finite permutations.  The last two tail tables differ
-- from the three-generator construction in order to have odd order.
def p5 (x : Nat) : Nat := (x+2)%5
def q5 (x : Nat) : Nat := (2*x+2)%5
def tail (s x : Nat) : Nat :=
  match s with
  | 0 => ([2,3,4,0,1] : List Nat)[x]?.getD 0
  | 1 => ([2,3,5,0,4,1] : List Nat)[x]?.getD 0
  | 2 => ([2,3,1,6,4,5,0] : List Nat)[x]?.getD 0
  | 3 => ([2,7,1,3,0,5,6,4] : List Nat)[x]?.getD 0
  | _ => ([2,7,1,3,0,5,8,6,4] : List Nat)[x]?.getD 0

def BlockOK (b : Nat) (f : Map) : Prop :=
  (∀ i:Fin b, f i<b) ∧ (∀ i:Fin b, power f 35 i=i)

theorem p_ok : BlockOK 5 p5 := by unfold BlockOK; decide
theorem tail_ok (s : Nat) (hs:s<5) : BlockOK (5+s) (tail s) := by
  have H:s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  rcases H with H|H|H|H|H <;> subst s <;> unfold BlockOK <;> decide

theorem q_bound : ∀ i:Fin 5, q5 i<5 := by decide
theorem q_power : ∀ i:Fin 5, power q5 35 i=power q5 3 i := by decide

def LocalSumOK (f : Map) : Prop :=
  (∀ i:Fin 5, 2≤i.val+f i ∧ i.val+f i<7) ∧
  (∀ i j:Fin 5, i.val+f i=j.val+f j → i=j)

theorem p_sum : LocalSumOK p5 := by unfold LocalSumOK; decide
theorem q_sum : LocalSumOK q5 := by unfold LocalSumOK; decide

/-- Compressed sum on the residual R,S rows; raw sum shifted by t+2L. -/
def resSum (s x : Nat) : Nat :=
  if x<5+s then x+tail s x-2 else 2*(x-(5+s))+3

def ResOK (s : Nat) : Prop :=
  (∀ i:Fin (5+s), 2≤i.val+tail s i) ∧
  (∀ i:Fin (5+2*s), resSum s i<5+2*s) ∧
  (∀ i j:Fin (5+2*s), resSum s i=resSum s j → i=j)

theorem residual_ok (s : Nat) (hs:s<5) : ResOK s := by
  have H:s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  rcases H with H|H|H|H|H <;> subst s <;> unfold ResOK <;> decide

/-- Block-preserving map obtained by undoing the global output rotation. -/
def flat (L s : Nat) : Map := fun x =>
  if x<5 then q5 x
  else if x<L then 5*(x/5)+p5 (x%5)
  else if x<L+5+s then L+tail s (x-L)
  else if x<2*L+5+s then
    let y:=x-(L+5+s)
    L+5+s+5*(y/5)+p5 (y%5)
  else x

def constructed (L s : Nat) : Map := mul (rot (2*L+5+2*s) (L+s)) (flat L s)

theorem first_flat (L s x : Nat) (hx:x<5) : flat L s x=q5 x := by simp [flat,hx]

theorem d_flat (L s u i : Nat) (hu:5≤u) (hm:u%5=0) (hL:u+5≤L) (hi:i<5) :
    flat L s (u+i)=u+p5 i := by
  have e1:(u+i)/5=u/5 := by omega
  have e2:(u+i)%5=i := by omega
  have e3:5*(u/5)=u := by omega
  simp [flat,show ¬u+i<5 by omega,show u+i<L by omega,e1,e2,e3]

theorem r_flat (L s i : Nat) (hL:5≤L) (hi:i<5+s) : flat L s (L+i)=L+tail s i := by
  simp [flat,show ¬L+i<5 by omega,show ¬L+i<L by omega,show L+i<L+5+s by omega]

theorem e_flat (L s u i : Nat) (hL:5≤L) (hm:u%5=0) (hu:u+5≤L) (hi:i<5) :
    flat L s (L+5+s+u+i)=L+5+s+u+p5 i := by
  have e0:L+5+s+u+i-(L+5+s)=u+i := by omega
  have e1:(u+i)/5=u/5 := by omega
  have e2:(u+i)%5=i := by omega
  have e3:5*(u/5)=u := by omega
  simp [flat,show ¬L+5+s+u+i<5 by omega,show ¬L+5+s+u+i<L by omega,
    show ¬L+5+s+u+i<L+5+s by omega,show L+5+s+u+i<2*L+5+s by omega,e0,e1,e2,e3]

theorem z_flat (L s x : Nat) (hL:5≤L) (hx:2*L+5+s≤x) : flat L s x=x := by
  simp [flat,show ¬x<5 by omega,show ¬x<L by omega,show ¬x<L+5+s by omega,show ¬x<2*L+5+s by omega]

/-- Transport an iterated local map through an invariant block. -/
theorem power_transport (f g : Map) (d b : Nat)
    (hg : ∀ x:Fin b, g x<b) (hf:∀ i, i<b → f (d+i)=d+g i)
    (k i : Nat) (hi:i<b) : power g k i<b ∧ power f k (d+i)=d+power g k i := by
  induction k with
  | zero => exact ⟨hi,rfl⟩
  | succ k ih =>
    constructor
    · exact hg ⟨power g k i,ih.1⟩
    · change f (power f k (d+i))=d+g (power g k i)
      rw [ih.2,hf _ ih.1]

theorem fixed_iter (f : Map) (x : Nat) (hx:f x=x) (k : Nat) : power f k x=x := by
  induction k with
  | zero => rfl
  | succ k ih => simp [power,mul,ih,hx]

section
attribute [local irreducible] power

theorem flat_power (L s : Nat) (hL:5≤L) (hm:L%5=0) (hs:s<5) :
    power (flat L s) 35 = power (loc 0 qList) 3 := by
  funext x
  by_cases hq:x<5
  · have hF := power_transport (flat L s) q5 0 5 q_bound (by intro i hi; simpa using first_flat L s i hi) 35 x hq
    have hQ : ∀ i, i<5 → loc 0 qList (0+i)=0+q5 i := by
      intro i hi
      have H : ∀ j:Fin 5, loc 0 qList j=q5 j := by decide
      simpa using H ⟨i,hi⟩
    have hq3 := power_transport (loc 0 qList) q5 0 5 q_bound hQ 3 x hq
    have hf : power (flat L s) 35 x=power q5 35 x := by simpa only [Nat.zero_add] using hF.2
    have hp : power q5 35 x=power q5 3 x := q_power ⟨x,hq⟩
    have hqv : power (loc 0 qList) 3 x=power q5 3 x := by simpa only [Nat.zero_add] using hq3.2
    exact hf.trans (hp.trans hqv.symm)
  · have hQ : power (loc 0 qList) 3 x=x := fixed_power (local_fixed 5 0 qList (by decide)) 3 x (by omega)
    rw [hQ]
    by_cases hd:x<L
    · let u:=5*(x/5)
      let i:=x%5
      have hu:5≤u := by dsimp [u]; omega
      have huM:u%5=0 := by dsimp [u]; omega
      have huL:u+5≤L := by dsimp [u]; omega
      have hi:i<5 := by dsimp [i]; omega
      have H := power_transport (flat L s) p5 u 5 p_ok.1 (fun j hj => d_flat L s u j hu huM huL hj) 35 i hi
      have E:x=u+i := by dsimp [u,i]; omega
      have P := p_ok.2 ⟨i,hi⟩
      change power p5 35 i=i at P
      calc
        power (flat L s) 35 x = power (flat L s) 35 (u+i) := congrArg (power (flat L s) 35) E
        _ = u+power p5 35 i := H.2
        _ = x := by rw [P]; exact E.symm
    · by_cases hr:x<L+5+s
      · let i:=x-L
        have hi:i<5+s := by dsimp [i]; omega
        have H := power_transport (flat L s) (tail s) L (5+s) (tail_ok s hs).1 (r_flat L s · hL ·) 35 i hi
        have E:x=L+i := by dsimp [i]; omega
        have P := (tail_ok s hs).2 ⟨i,hi⟩
        change power (tail s) 35 i=i at P
        calc
          power (flat L s) 35 x = power (flat L s) 35 (L+i) := congrArg (power (flat L s) 35) E
          _ = L+power (tail s) 35 i := H.2
          _ = x := by rw [P]; exact E.symm
      · by_cases he:x<2*L+5+s
        · let y:=x-(L+5+s)
          let u:=5*(y/5)
          let i:=y%5
          have huM:u%5=0 := by dsimp [u]; omega
          have huL:u+5≤L := by dsimp [u,y]; omega
          have hi:i<5 := by dsimp [i]; omega
          have H := power_transport (flat L s) p5 (L+5+s+u) 5 p_ok.1 (fun j hj => e_flat L s u j hL huM huL hj) 35 i hi
          have E:x=L+5+s+u+i := by dsimp [u,i,y]; omega
          have P := p_ok.2 ⟨i,hi⟩
          change power p5 35 i=i at P
          calc
            power (flat L s) 35 x = power (flat L s) 35 (L+5+s+u+i) := congrArg (power (flat L s) 35) E
            _ = L+5+s+u+power p5 35 i := H.2
            _ = x := by rw [P]; exact E.symm
        · exact fixed_iter (flat L s) x (z_flat L s x hL (by omega)) 35

end

theorem loc_q_leftinv : ∀ x, loc 0 qList (power (loc 0 qList) 3 x)=x := by
  have H : mul (loc 0 qList) (power (loc 0 qList) 3)=id := by
    apply finite_eq 5
    · decide
    · exact fixed_mul (local_fixed 5 0 qList (by decide)) (fixed_power (local_fixed 5 0 qList (by decide)) 3)
    · intro x _; rfl
  exact congrFun H

theorem flat_inj (L s : Nat) (hL:5≤L) (hm:L%5=0) (hs:s<5) :
    ∀ x y, flat L s x=flat L s y → x=y := by
  intro x y he
  have H := congrArg (power (flat L s) 34) he
  have Hx := power_add (flat L s) 34 1 x
  have Hy := power_add (flat L s) 34 1 y
  change power (flat L s) 35 x=power (flat L s) 34 (flat L s x) at Hx
  change power (flat L s) 35 y=power (flat L s) 34 (flat L s y) at Hy
  have H' := Hx.trans (H.trans Hy.symm)
  rw [flat_power L s hL hm hs] at H'
  have H'' := congrArg (loc 0 qList) H'
  rwa [loc_q_leftinv,loc_q_leftinv] at H''

-- A single row description for the first two kinds of blocks.
def dVal (x : Nat) : Nat := if x<5 then q5 (x%5) else p5 (x%5)

theorem dVal_bounds (x : Nat) : dVal x<5 ∧ 2≤x%5+dVal x ∧ x%5+dVal x<7 := by
  have hm:x%5<5 := by omega
  by_cases hx:x<5
  · have H:=q_sum.1 ⟨x%5,hm⟩
    exact ⟨by simpa [dVal,hx] using q_bound ⟨x%5,hm⟩,by simpa [dVal,hx] using H⟩
  · have H:=p_sum.1 ⟨x%5,hm⟩
    exact ⟨by simpa [dVal,hx] using p_ok.1 ⟨x%5,hm⟩,by simpa [dVal,hx] using H⟩

theorem dVal_inj_sum (x y : Nat) (h:x/5=y/5) (he:x%5+dVal x=y%5+dVal y) : x=y := by
  have hh : x<5 ↔ y<5 := by omega
  by_cases hx:x<5
  · have hy:=hh.mp hx
    have H := q_sum.2 ⟨x%5,by omega⟩ ⟨y%5,by omega⟩ (by simpa [dVal,hx,hy] using he)
    have H' := congrArg Fin.val H
    change x%5=y%5 at H'; omega
  · have hy : ¬y<5 := fun hy => hx (hh.mpr hy)
    have H := p_sum.2 ⟨x%5,by omega⟩ ⟨y%5,by omega⟩ (by simpa [dVal,hx,hy] using he)
    have H' := congrArg Fin.val H
    change x%5=y%5 at H'; omega

theorem flat_d_desc (L s x : Nat) (hL:5≤L) (hx:x<L) : flat L s x=5*(x/5)+dVal x := by
  by_cases h:x<5
  · simp [flat,dVal,h,show x/5=0 by omega,show x%5=x by omega]
  · simp [flat,dVal,h,hx]

theorem flat_perm (L s : Nat) (hL:5≤L) (hm:L%5=0) (hs:s<5) :
    PermOn (2*L+5+2*s) (flat L s) := by
  refine ⟨?_,flat_inj L s hL hm hs,?_⟩
  · intro x hx
    by_cases hd:x<L
    · rw [flat_d_desc L s x hL hd]
      have H: dVal x<5 := (dVal_bounds x).1
      omega
    · by_cases hr:x<L+5+s
      · have E : x=L+(x-L) := by omega
        have H := r_flat L s (x-L) hL (by omega)
        have T := (tail_ok s hs).1 ⟨x-L,by omega⟩
        change tail s (x-L)<5+s at T
        calc
          flat L s x = flat L s (L+(x-L)) := congrArg (flat L s) E
          _ = L+tail s (x-L) := H
          _ < 2*L+5+2*s := by omega
      · by_cases he:x<2*L+5+s
        · let y:=x-(L+5+s)
          have H:p5 (y%5)<5 := p_ok.1 ⟨y%5,by omega⟩
          have E: flat L s x=L+5+s+5*(y/5)+p5 (y%5) := by
            simp [flat,show ¬x<5 by omega,hd,hr,he,y]
          rw [E]; dsimp [y] at H ⊢; omega
        · rw [z_flat L s x hL (by omega)]; exact hx
  · intro x hx; exact z_flat L s x hL (by omega)

theorem constructed_perm (L s : Nat) (hL:5≤L) (hm:L%5=0) (hs:s<5) :
    PermOn (2*L+5+2*s) (constructed L s) :=
  perm_mul (rot_perm _ _ (by omega) (by omega)) (flat_perm L s hL hm hs)

/-- The four raw-sum formulas, with compressed residual coordinates. -/
theorem sum_d (L s x : Nat) (hL:5≤L) (hm:L%5=0) (hx:x<L) :
    x+constructed L s x=L+s+10*(x/5)+(x%5+dVal x) := by
  have H:=dVal_bounds x
  have F:=flat_d_desc L s x hL hx
  change x+rot (2*L+5+2*s) (L+s) (flat L s x)=_
  rw [F]
  have hb:5*(x/5)+dVal x<2*L+5+2*s := by omega
  have hb':5*(x/5)+dVal x+(L+s)<2*L+5+2*s := by omega
  simp [rot,hb,Nat.mod_eq_of_lt hb']; omega

theorem sum_e (L s x : Nat) (hL:5≤L) (hm:L%5=0)
    (h1:L+5+s≤x) (h2:x<2*L+5+s) :
    let y:=x-(L+5+s)
    x+constructed L s x=L+s+5+10*(y/5)+(y%5+p5 (y%5)) := by
  dsimp
  let y:=x-(L+5+s)
  have H:p5 (y%5)<5 := p_ok.1 ⟨y%5,by omega⟩
  have F:flat L s x=L+5+s+5*(y/5)+p5 (y%5) := by
    simp [flat,show ¬x<5 by omega,show ¬x<L by omega,show ¬x<L+5+s by omega,h2,y]
  change x+rot (2*L+5+2*s) (L+s) (flat L s x)=L+s+5+10*(y/5)+(y%5+p5 (y%5))
  rw [F]
  have hb:L+5+s+5*(y/5)+p5 (y%5)<2*L+5+2*s := by dsimp [y] at H ⊢; omega
  have E:L+5+s+5*(y/5)+p5 (y%5)+(L+s)=(5*(y/5)+p5 (y%5))+(2*L+5+2*s) := by omega
  have hb':5*(y/5)+p5 (y%5)<2*L+5+2*s := by dsimp [y] at H ⊢; omega
  simp only [rot,hb,ite_true,E,Nat.add_mod_right,Nat.mod_eq_of_lt hb']
  dsimp [y]; omega

def resIndex (L s x : Nat) : Nat := if x<L+5+s then x-L else x-2*L

theorem res_index_bound (L s x : Nat) (hx:x<2*L+5+2*s)
    (hr:(L≤x ∧ x<L+5+s) ∨ 2*L+5+s≤x) : resIndex L s x<5+2*s := by
  rcases hr with h|h
  · simp [resIndex,h.2]; omega
  · simp [resIndex,show ¬x<L+5+s by omega]; omega

theorem res_index_inj (L s x y : Nat)
    (hx:(L≤x ∧ x<L+5+s) ∨ 2*L+5+s≤x)
    (hy:(L≤y ∧ y<L+5+s) ∨ 2*L+5+s≤y)
    (he:resIndex L s x=resIndex L s y) : x=y := by
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · simp [resIndex,hx.2,hy.2] at he; omega
  · simp [resIndex,hx.2,show ¬y<L+5+s by omega] at he; omega
  · simp [resIndex,show ¬x<L+5+s by omega,hy.2] at he; omega
  · simp [resIndex,show ¬x<L+5+s by omega,show ¬y<L+5+s by omega] at he; omega

theorem sum_res (L s x : Nat) (hL:5≤L) (hs:s<5) (hx:x<2*L+5+2*s)
    (hr:(L≤x ∧ x<L+5+s) ∨ 2*L+5+s≤x) :
    x+constructed L s x=L+s+2+2*L+resSum s (resIndex L s x) := by
  rcases hr with h|h
  · let i:=x-L
    have hi:i<5+s := by dsimp [i]; omega
    have E:x=L+i := by dsimp [i]; omega
    have F:flat L s x=L+tail s i := (congrArg (flat L s) E).trans (r_flat L s i hL hi)
    have B:tail s i<5+s := (tail_ok s hs).1 ⟨i,hi⟩
    have B':2≤i+tail s i := (residual_ok s hs).1 ⟨i,hi⟩
    change x+rot (2*L+5+2*s) (L+s) (flat L s x)=_
    rw [F]
    have h1:L+tail s i<2*L+5+2*s := by omega
    have h2:L+tail s i+(L+s)<2*L+5+2*s := by omega
    simp only [rot,h1,ite_true,Nat.mod_eq_of_lt h2,resIndex,h.2,resSum]
    change x+(L+tail s i+(L+s))=L+s+2+2*L+(if i<5+s then i+tail s i-2 else 2*(i-(5+s))+3)
    simp [hi]; omega
  · have F:=z_flat L s x hL h
    change x+rot (2*L+5+2*s) (L+s) (flat L s x)=_
    rw [F]
    have E:x+(L+s)=(x-(2*L+5+s)+L)+(2*L+5+2*s) := by omega
    have B:x-(2*L+5+s)+L<2*L+5+2*s := by omega
    simp only [rot,hx,ite_true,E,Nat.add_mod_right,Nat.mod_eq_of_lt B,resIndex,show ¬x<L+5+s by omega,ite_false,resSum,show ¬x-2*L<5+s by omega]
    omega

theorem constructed_additive (L s : Nat) (hL:5≤L) (hm:L%5=0) (hs:s<5) :
    Additive (2*L+5+2*s) (L+s+2) (constructed L s) := by
  let n:=2*L+5+2*s
  let t:=L+s+2
  let f:=constructed L s
  -- A disjoint partition of the row/sum relation into D, E, and R/S.
  have desc (x : Nat) (hx:x<n) :
      (x<L ∧ x+f x=L+s+10*(x/5)+(x%5+dVal x) ∧
        2≤x%5+dVal x ∧ x%5+dVal x<7) ∨
      (L+5+s≤x ∧ x<2*L+5+s ∧
        x+f x=L+s+5+10*((x-(L+5+s))/5)+((x-(L+5+s))%5+p5 ((x-(L+5+s))%5)) ∧
        2≤(x-(L+5+s))%5+p5 ((x-(L+5+s))%5) ∧ (x-(L+5+s))%5+p5 ((x-(L+5+s))%5)<7) ∨
      (((L≤x ∧ x<L+5+s) ∨ 2*L+5+s≤x) ∧
        x+f x=t+2*L+resSum s (resIndex L s x) ∧ resIndex L s x<5+2*s ∧ resSum s (resIndex L s x)<5+2*s) := by
    by_cases hd:x<L
    · exact Or.inl ⟨hd,sum_d L s x hL hm hd,(dVal_bounds x).2⟩
    · by_cases he:L+5+s≤x ∧ x<2*L+5+s
      · have H:=p_sum.1 ⟨(x-(L+5+s))%5,by omega⟩
        exact Or.inr (Or.inl ⟨he.1,he.2,sum_e L s x hL hm he.1 he.2,H⟩)
      · have hr:(L≤x ∧ x<L+5+s) ∨ 2*L+5+s≤x := by omega
        have hi:=res_index_bound L s x hx hr
        have hb:resSum s (resIndex L s x)<5+2*s := (residual_ok s hs).2.1 ⟨resIndex L s x,hi⟩
        exact Or.inr (Or.inr ⟨hr,sum_res L s x hL hs hx hr,hi,hb⟩)
  refine ⟨constructed_perm L s hL hm hs,?_,?_⟩
  · intro x hx
    rcases desc x hx with ⟨h1,h2,h3,h4⟩|⟨h1,h2,h3,h4,h5⟩|⟨h1,h2,h3,h4⟩
    all_goals dsimp [n,t,f] at *; omega
  · intro x y hx hy eq
    rcases desc x hx with ⟨x1,x2,x3,x4⟩|⟨x1,x2,x3,x4,x5⟩|⟨x1,x2,x3,x4⟩
    all_goals rcases desc y hy with ⟨y1,y2,y3,y4⟩|⟨y1,y2,y3,y4,y5⟩|⟨y1,y2,y3,y4⟩
    all_goals dsimp [n,t,f] at *
    all_goals try omega
    · apply dVal_inj_sum x y (by omega) (by omega)
    · let u:=x-(L+5+s)
      let v:=y-(L+5+s)
      have H:u%5+p5 (u%5)=v%5+p5 (v%5) := by dsimp [u,v]; omega
      have Hq:u/5=v/5 := by dsimp [u,v]; omega
      have H' := p_sum.2 ⟨u%5,by omega⟩ ⟨v%5,by omega⟩ H
      have H'' := congrArg Fin.val H'
      change u%5=v%5 at H''
      dsimp [u,v] at *; omega
    · have H:resSum s (resIndex L s x)=resSum s (resIndex L s y) := by omega
      have H' := (residual_ok s hs).2.2 ⟨resIndex L s x,x3⟩ ⟨resIndex L s y,y3⟩ H
      have H'' := congrArg Fin.val H'
      exact res_index_inj L s x y x1 y1 H''

theorem q_cube_cube : power (power (loc 0 qList) 3) 3=loc 0 qList := by
  apply finite_eq 5
  · decide
  · exact fixed_power (fixed_power (local_fixed 5 0 qList (by decide)) 3) 3
  · exact local_fixed 5 0 qList (by decide)

theorem constructed_generates (L s : Nat) (hL:5≤L) (hm:L%5=0) (hs:s<5)
    {S : Map → Prop} (h:Closed S)
    (hc:S (rot (2*L+5+2*s) 1)) (hp:S (constructed L s)) :
    ∀ f, PermOn (2*L+5+2*s) f → S f := by
  let n:=2*L+5+2*s
  let d:=L+s
  have H := h.mul (rot_mem h (by omega : 0<n) hc (n-d)) hp
  have E:mul (rot n (n-d)) (constructed L s)=flat L s := by
    funext x
    change rot n (n-d) (rot n d (flat L s x))=flat L s x
    exact (inverse_rot n d (by omega) (by omega)).2 _
  rw [E] at H
  have H' := pow_mem h H 35
  rw [flat_power L s hL hm hs] at H'
  have H'' := pow_mem h H' 3
  rw [q_cube_cube] at H''
  exact local_q_generates h n (by omega) hc H''

/-- The actual existence theorem for every odd order at least 15.
    Membership is in any composition-closed collection, not merely a group. -/
theorem two_large (t : Nat) (ht:7≤t) :
    ∃ p q : Map, Additive (2*t+1) t p ∧ Additive (2*t+1) t q ∧
      ∀ S : Map → Prop, Closed S → S p → S q → ∀ f, PermOn (2*t+1) f → S f := by
  let L:=5*((t-2)/5)
  let s:=(t-2)%5
  have hL:5≤L := by dsimp [L]; omega
  have hm:L%5=0 := by dsimp [L]; omega
  have hs:s<5 := by dsimp [s]; omega
  have hn:2*L+5+2*s=2*t+1 := by dsimp [L,s]; omega
  have hT:L+s+2=t := by dsimp [L,s]; omega
  refine ⟨rot (2*t+1) t,constructed L s,half_additive t,?_,?_⟩
  · have H:=constructed_additive L s hL hm hs
    rwa [hn,hT] at H
  · intro S h hp hq f hf
    have hc:=cycle_from_half h t (by omega) hp
    have H:=constructed_generates L s hL hm hs h (by rwa [hn]) hq
    rw [hn] at H
    exact H f hf

#print axioms two_large


/-- Finite injectivity, without assuming any group-theoretic library. -/
theorem perm_surj {n : Nat} {f : Map} (hf : PermOn n f) :
    ∀ y, y<n → ∃ x, x<n ∧ f x=y := by
  let S : Map → Prop := fun g => ∀ y, ∃ x, g x=y
  have h : Closed S := by
    constructor
    · intro y; exact ⟨y,rfl⟩
    · intro a b ha hb y
      obtain ⟨z,hz⟩ := ha y
      obtain ⟨x,hx⟩ := hb z
      exact ⟨x,by simp [mul,hx,hz]⟩
  have hs : ∀ a b, a<n → b<n → S (swap a b) := by
    intro a b _ _ y
    exact ⟨swap a b y,swap_invol a b y⟩
  have hs' := all_perms h n hs f hf
  intro y hy
  obtain ⟨x,hx⟩ := hs' y
  have hxn : x<n := by
    by_cases hc : x<n
    · exact hc
    · have H := hf.2.2 x (by omega)
      omega
  exact ⟨x,hxn,hx⟩

def shiftedSum (n t : Nat) (f : Map) : Map := fun i =>
  if i<n then i+f i-t else i

theorem additive_sum_perm {n t : Nat} {f : Map} (h : Additive n t f) :
    PermOn n (shiftedSum n t f) := by
  apply bounded_perm
  · intro i hi
    have H := h.2.1 i hi
    simp [shiftedSum,hi]; omega
  · intro i j hi hj he
    apply h.2.2 i j hi hj
    have I := h.2.1 i hi
    have J := h.2.1 j hj
    simp [shiftedSum,hi,hj] at he
    omega
  · intro i hi; simp [shiftedSum,show ¬i<n by omega]

/-- Exact ordinary-interval formulation: both f and i+f(i)-t are bijections,
    with no reduction modulo n of the second map. -/
theorem additive_literal {n t : Nat} {f : Map} (h : Additive n t f) :
    (∀ y, y<n → ∃ x, (x<n ∧ f x=y) ∧ ∀ z, (z<n ∧ f z=y) → z=x) ∧
    (∀ y, y<n → ∃ x, (x<n ∧ x+f x-t=y) ∧ ∀ z, (z<n ∧ z+f z-t=y) → z=x) := by
  constructor
  · intro y hy
    obtain ⟨x,hx,he⟩ := perm_surj h.1 y hy
    refine ⟨x,⟨hx,he⟩,?_⟩
    intro z hz
    exact h.1.2.1 z x (hz.2.trans he.symm)
  · intro y hy
    obtain ⟨x,hx,he⟩ := perm_surj (additive_sum_perm h) y hy
    have H : x+f x-t=y := by simpa [shiftedSum,hx] using he
    refine ⟨x,⟨hx,H⟩,?_⟩
    intro z hz
    apply (additive_sum_perm h).2.1 z x
    simp [shiftedSum,hz.1,hx,hz.2,H]

-- Local finite arithmetic certificates for the four exceptional orders.
def LocalAddOK (t:Nat) (l:List Nat) : Prop :=
    (∀ i:Fin l.length, loc 0 l i<l.length ∧ t≤i.val+loc 0 l i ∧ i.val+loc 0 l i<l.length+t) ∧
    (∀ i j:Fin l.length, loc 0 l i=loc 0 l j → i=j) ∧
    (∀ i j:Fin l.length, i.val+loc 0 l i=j.val+loc 0 l j → i=j)

theorem local_additive {t:Nat} {l:List Nat} (h:LocalAddOK t l) :
    Additive l.length t (loc 0 l) := by
  refine ⟨bounded_perm (fun x hx=>(h.1 ⟨x,hx⟩).1) ?_ (local_fixed l.length 0 l (by omega)),?_,?_⟩
  · intro x y hx hy he
    exact congrArg Fin.val (h.2.1 ⟨x,hx⟩ ⟨y,hy⟩ he)
  · intro x hx
    exact (h.1 ⟨x,hx⟩).2
  · intro x y hx hy he
    exact congrArg Fin.val (h.2.2 ⟨x,hx⟩ ⟨y,hy⟩ he)

def evalWord (g : Nat → Map) : List Nat → Map
  | [] => id
  | a::as => mul (evalWord g as) (g a)

theorem word_mem {S : Map → Prop} (h:Closed S) (g:Nat→Map)
    (hg:∀ a,S (g a)) (w:List Nat) : S (evalWord g w) := by
  induction w with
  | nil => exact h.one
  | cons a as ih => exact h.mul ih (hg a)

theorem fixed_word (n:Nat) (g:Nat→Map) (hg:∀ a,Fixes n (g a)) (w:List Nat) :
    Fixes n (evalWord g w) := by
  induction w with
  | nil => intro x _; rfl
  | cons a as ih => exact fixed_mul ih (hg a)

def letters (a b ia ib : Map) (x:Nat) : Map :=
  if x=0 then a else if x=1 then b else if x=2 then ia else ib

theorem letters_mem {S : Map → Prop} {a b ia ib : Map}
    (ha:S a) (hb:S b) (hi:S ia) (hj:S ib) : ∀ x,S (letters a b ia ib x) := by
  intro x; unfold letters; split; exact ha; split; exact hb; split; exact hi; exact hj

theorem letters_fixed {n:Nat} {a b ia ib:Map}
    (ha:Fixes n a) (hb:Fixes n b) (hi:Fixes n ia) (hj:Fixes n ib) : ∀ x,Fixes n (letters a b ia ib x) :=
  letters_mem (S:=Fixes n) ha hb hi hj

def p7 : List Nat := [3,6,2,5,1,4,0]
def q7 : List Nat := [3,4,6,1,5,2,0]
def p9 : List Nat := [4,5,6,8,1,7,3,0,2]
def p11 : List Nat := [5,6,4,9,10,3,7,8,1,2,0]
def p13 : List Nat := [6,7,10,11,3,4,12,8,9,2,0,5,1]

def l7 : Nat → Map := letters (loc 0 p7) (loc 0 q7) (power (loc 0 p7) 5) (power (loc 0 q7) 6)

def lsmall (n:Nat) (p:List Nat) (o:Nat) : Nat → Map :=
    letters (rot n 1) (loc 0 p) (rot n (n-1)) (power (loc 0 p) (o-1))

theorem fixed_rot (n d:Nat) : Fixes n (rot n d) := by
  intro x hx; simp [rot,show ¬x<n by omega]

theorem lsmall_fixed (n:Nat) (p:List Nat) (o:Nat) (hp:p.length≤n) :
    ∀ x,Fixes n (lsmall n p o x) :=
  letters_fixed (fixed_rot n 1) (local_fixed n 0 p (by omega)) (fixed_rot n (n-1))
    (fixed_power (local_fixed n 0 p (by omega)) (o-1))

theorem fixed_swap12 (n:Nat) (hn:2<n) : Fixes n (swap 1 2) := by
  intro x hx; simp [swap,show x≠1 by omega,show x≠2 by omega]

theorem fixed_l7 : ∀ x,Fixes 7 (l7 x) :=
  letters_fixed (local_fixed 7 0 p7 (by decide)) (local_fixed 7 0 q7 (by decide))
    (fixed_power (local_fixed 7 0 p7 (by decide)) 5) (fixed_power (local_fixed 7 0 q7 (by decide)) 6)

theorem small7_cycle : evalWord l7 [3,2,1,1,0,3] = rot 7 1 := by
  apply finite_eq 7
  · decide
  · exact fixed_word 7 l7 fixed_l7 _
  · exact fixed_rot 7 1

theorem small7_swap : evalWord l7 [0,0,1,0,1,1,0,1,0,1] = swap 1 2 := by
  apply finite_eq 7
  · decide
  · exact fixed_word 7 l7 fixed_l7 _
  · exact fixed_swap12 7 (by decide)

theorem small9_swap : evalWord (lsmall 9 p9 20) [0,1,1,1,2,3,0,0,1,0,0] = swap 1 2 := by
  apply finite_eq 9
  · decide
  · exact fixed_word 9 _ (lsmall_fixed 9 p9 20 (by decide)) _
  · exact fixed_swap12 9 (by decide)

theorem small11_swap : evalWord (lsmall 11 p11 28) [1,1,1,2,3,0,3,0,1,1,1,2,2,3] = swap 1 2 := by
  apply finite_eq 11
  · decide
  · exact fixed_word 11 _ (lsmall_fixed 11 p11 28 (by decide)) _
  · exact fixed_swap12 11 (by decide)

theorem small13_swap : evalWord (lsmall 13 p13 36) [3,0,1,2,3,2,3,3,2,2,1,2,3,0] = swap 1 2 := by
  apply finite_eq 13
  · decide
  · exact fixed_word 13 _ (lsmall_fixed 13 p13 36 (by decide)) _
  · exact fixed_swap12 13 (by decide)

/-- The generating condition is quantified over all composition-closed sets,
    so the construction generates the whole group even as a monoid. -/
def Two (t:Nat) : Prop :=
  ∃ p q:Map, Additive (2*t+1) t p ∧ Additive (2*t+1) t q ∧
  ∀ S:Map→Prop, Closed S → S p → S q → ∀ f,PermOn (2*t+1) f → S f

theorem two7 : Two 3 := by
  refine ⟨loc 0 p7,loc 0 q7,local_additive (by unfold LocalAddOK; decide : LocalAddOK 3 p7),local_additive (by unfold LocalAddOK; decide : LocalAddOK 3 q7),?_⟩
  intro S h hp hq
  have hg : ∀ x,S (l7 x) := letters_mem hp hq (pow_mem h hp 5) (pow_mem h hq 6)
  have hc := word_mem h l7 hg [3,2,1,1,0,3]
  have hs := word_mem h l7 hg [0,0,1,0,1,1,0,1,0,1]
  rw [small7_cycle] at hc
  rw [small7_swap] at hs
  exact cycle_and_swap h 7 (by decide) hc hs

theorem small_generates (t:Nat) (p:List Nat) (o:Nat) (w:List Nat)
    (ht:2≤t) (hp:p.length=2*t+1) (ha:LocalAddOK t p)
    (hw:evalWord (lsmall (2*t+1) p o) w=swap 1 2) : Two t := by
  refine ⟨rot (2*t+1) t,loc 0 p,half_additive t,?_ ,?_⟩
  · rw [←hp]; exact local_additive ha
  · intro S h hc hp
    have hc' := cycle_from_half h t (by omega) hc
    have hg : ∀ x,S (lsmall (2*t+1) p o x) :=
      letters_mem hc' hp (rot_mem h (by omega) hc' (2*t+1-1)) (pow_mem h hp (o-1))
    have hs := word_mem h _ hg w
    rw [hw] at hs
    exact cycle_and_swap h (2*t+1) (by omega) hc' hs

theorem two9 : Two 4 := small_generates 4 p9 20 _ (by decide) (by decide) (by unfold LocalAddOK; decide) small9_swap
theorem two11 : Two 5 := small_generates 5 p11 28 _ (by decide) (by decide) (by unfold LocalAddOK; decide) small11_swap
theorem two13 : Two 6 := small_generates 6 p13 36 _ (by decide) (by decide) (by unfold LocalAddOK; decide) small13_swap

theorem two_all (t:Nat) (ht:3≤t) : Two t := by
  by_cases h:7≤t
  · exact two_large t h
  · have H : t=3 ∨ t=4 ∨ t=5 ∨ t=6 := by omega
    rcases H with h|h|h|h
    · simpa [h] using two7
    · simpa [h] using two9
    · simpa [h] using two11
    · simpa [h] using two13

#print axioms perm_surj
#print axioms additive_literal
#print axioms two7
#print axioms two9
#print axioms two11
#print axioms two13
#print axioms two_all


/-- The original centered integer interval, rather than a residue ring. -/
def InInterval (t:Nat) (z:Int) : Prop := -(t:Int)≤z ∧ z≤(t:Int)

def Centered (t:Nat) (f:Map) (z:Int) : Int := (f (z+(t:Int)).toNat : Int)-(t:Int)

def IntervalBijective (t:Nat) (g:Int→Int) : Prop :=
  (∀ z,InInterval t z → InInterval t (g z)) ∧
  (∀ y,InInterval t y → ∃ z, (InInterval t z ∧ g z=y) ∧
    ∀ w, (InInterval t w ∧ g w=y) → w=z)

theorem centered_bijective {t:Nat} {f:Map} (h:PermOn (2*t+1) f) :
    IntervalBijective t (Centered t f) := by
  constructor
  · intro z hz
    unfold InInterval at hz ⊢
    have hb : (z+(t:Int)).toNat<2*t+1 := by omega
    have H := h.1 _ hb
    unfold Centered
    omega
  · intro y hy
    unfold InInterval at hy
    let j:Nat := (y+(t:Int)).toNat
    have hj : j<2*t+1 := by dsimp [j]; omega
    obtain ⟨i,hi,he⟩ := perm_surj h j hj
    let z:Int := (i:Int)-(t:Int)
    have hz : InInterval t z := by unfold InInterval z; omega
    have hz' : (z+(t:Int)).toNat=i := by dsimp [z]; omega
    have H : Centered t f z=y := by unfold Centered; rw [hz',he]; dsimp [j]; omega
    refine ⟨z,⟨hz,H⟩,?_⟩
    intro w hw
    have H1 := hw.2
    unfold Centered at H1
    have h1 : f (w+(t:Int)).toNat=j := by dsimp [j]; omega
    have h2 := h.2.1 (w+(t:Int)).toNat i (h1.trans he.symm)
    have hw' := hw.1
    unfold InInterval at hw'
    dsimp [z]; omega

theorem centered_additive {t:Nat} {f:Map} (h:Additive (2*t+1) t f) :
    IntervalBijective t (Centered t f) ∧
    IntervalBijective t (fun z=>z+Centered t f z) := by
  refine ⟨centered_bijective h.1,?_⟩
  have H := centered_bijective (additive_sum_perm h)
  have eq (z:Int) (hz:InInterval t z) : Centered t (shiftedSum (2*t+1) t f) z=z+Centered t f z := by
    unfold InInterval at hz
    have hi : (z+(t:Int)).toNat<2*t+1 := by omega
    have hr := h.2.1 (z+(t:Int)).toNat hi
    unfold Centered shiftedSum
    simp only [hi,ite_true]
    omega
  constructor
  · intro z hz; change InInterval t (z+Centered t f z); rw [←eq z hz]; exact H.1 z hz
  · intro y hy
    obtain ⟨z,⟨hz,he⟩,hu⟩ := H.2 y hy
    refine ⟨z,⟨hz,(eq z hz).symm.trans he⟩,?_⟩
    intro w hw
    exact hu w ⟨hw.1,(eq w hw.1).trans hw.2⟩

theorem swap_perm (n a b:Nat) (ha:a<n) (hb:b<n) : PermOn n (swap a b) := by
  refine ⟨fun x hx=>swap_bound ha hb hx,?_,?_⟩
  · intro x y he
    have H := congrArg (swap a b) he
    simpa [swap_invol] using H
  · intro x hx; simp [swap,show x≠a by omega,show x≠b by omega]

/-- Even arbitrary permutations cannot generate S_n by one element for n>=3. -/
theorem no_single_generator (n:Nat) (hn:2<n) (p:Map) :
    ¬ (∀ S:Map→Prop, Closed S → S p → ∀ f,PermOn n f → S f) := by
  intro h
  let S:Map→Prop := fun f => ∃ k,f=power p k
  have hs : Closed S := by
    constructor
    · exact ⟨0,rfl⟩
    · intro a b ha hb
      obtain ⟨i,hi⟩ := ha
      obtain ⟨j,hj⟩ := hb
      refine ⟨i+j,?_⟩
      rw [hi,hj]
      funext x; exact (power_add p i j x).symm
  have hp : S p := ⟨1,rfl⟩
  obtain ⟨i,hi⟩ := h S hs hp (swap 0 1) (swap_perm n 0 1 (by omega) (by omega))
  obtain ⟨j,hj⟩ := h S hs hp (swap 1 2) (swap_perm n 1 2 (by omega) (by omega))
  have H : mul (swap 0 1) (swap 1 2) = mul (swap 1 2) (swap 0 1) := by
    rw [hi,hj]
    funext x
    change power p i (power p j x)=power p j (power p i x)
    rw [←power_add,←power_add,Nat.add_comm i j]
  have he := congrFun H 0
  simp [mul,swap] at he

#print axioms centered_additive
#print axioms no_single_generator


/-- Universal property of the group generated by every additive permutation.
    Because these are finite permutations, monoid and group generation agree. -/
def Generated (t:Nat) (f:Map) : Prop :=
    ∀ S:Map→Prop, Closed S → (∀ g,Additive (2*t+1) t g → S g) → S f

theorem generated_large (t:Nat) (ht:3≤t) (f:Map) :
    Generated t f ↔ PermOn (2*t+1) f := by
  constructor
  · intro H
    exact H (PermOn (2*t+1)) ⟨⟨fun _ h=>h,fun _ _ h=>h,fun _ _=>rfl⟩,perm_mul⟩ (fun _ hg=>hg.1)
  · intro hf S h ha
    obtain ⟨p,q,hp,hq,hgen⟩ := two_all t ht
    exact hgen S h (ha p hp) (ha q hq) f hf

theorem local_ok_of_additive {t:Nat} {l:List Nat} (h:Additive l.length t (loc 0 l)) : LocalAddOK t l := by
  constructor
  · intro i; exact ⟨h.1.1 i i.isLt,h.2.1 i i.isLt⟩
  · constructor
    · intro i j he; exact Fin.ext (h.1.2.1 i j he)
    · intro i j he; exact Fin.ext (h.2.2 i j i.isLt j.isLt he)

def finValues3 (a b c:Fin 3) : List Nat := [a,b,c]
def finValues5 (a b c d e:Fin 5) : List Nat := [a,b,c,d,e]

def allowed3 : List (List Nat) := [[1,2,0],[2,0,1]]
def allowed5 : List (List Nat) := [[2,3,4,0,1],[2,4,1,3,0],[3,1,4,2,0],[3,4,0,1,2],[4,1,3,0,2],[4,2,0,3,1]]

theorem all_additive3_table : ∀ a b c:Fin 3,
    LocalAddOK 1 (finValues3 a b c) ↔ finValues3 a b c ∈ allowed3 := by
  unfold LocalAddOK
  decide

theorem all_additive5_table : ∀ a b c d e:Fin 5,
    LocalAddOK 2 (finValues5 a b c d e) ↔ finValues5 a b c d e ∈ allowed5 := by
  unfold LocalAddOK
  decide

theorem f3_values (f:Map) (h:PermOn 3 f) :
    f=loc 0 (finValues3 ⟨f 0,h.1 0 (by decide)⟩ ⟨f 1,h.1 1 (by decide)⟩ ⟨f 2,h.1 2 (by decide)⟩) := by
  apply finite_eq 3
  · intro i
    have H:i.val=0 ∨ i.val=1 ∨ i.val=2 := by omega
    rcases H with E|E|E <;> simp [E,loc,finValues3]
  · exact h.2.2
  · exact local_fixed 3 0 _ (by simp [finValues3])

theorem f5_values (f:Map) (h:PermOn 5 f) :
    f=loc 0 (finValues5 ⟨f 0,h.1 0 (by decide)⟩ ⟨f 1,h.1 1 (by decide)⟩ ⟨f 2,h.1 2 (by decide)⟩
      ⟨f 3,h.1 3 (by decide)⟩ ⟨f 4,h.1 4 (by decide)⟩) := by
  apply finite_eq 5
  · intro i
    have H:i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 := by omega
    rcases H with E|E|E|E|E <;> simp [E,loc,finValues5]
  · exact h.2.2
  · exact local_fixed 5 0 _ (by simp [finValues5])

theorem additive3_only (f:Map) (h:Additive 3 1 f) : ∃ l,l∈allowed3 ∧ f=loc 0 l := by
  let a:Fin 3 := ⟨f 0,h.1.1 0 (by decide)⟩
  let b:Fin 3 := ⟨f 1,h.1.1 1 (by decide)⟩
  let c:Fin 3 := ⟨f 2,h.1.1 2 (by decide)⟩
  have he:f=loc 0 (finValues3 a b c) := f3_values f h.1
  refine ⟨finValues3 a b c,?_,he⟩
  have H := h
  rw [he] at H
  exact (all_additive3_table a b c).mp (local_ok_of_additive H)

theorem additive5_only (f:Map) (h:Additive 5 2 f) : ∃ l,l∈allowed5 ∧ f=loc 0 l := by
  let a:Fin 5 := ⟨f 0,h.1.1 0 (by decide)⟩
  let b:Fin 5 := ⟨f 1,h.1.1 1 (by decide)⟩
  let c:Fin 5 := ⟨f 2,h.1.1 2 (by decide)⟩
  let d:Fin 5 := ⟨f 3,h.1.1 3 (by decide)⟩
  let e:Fin 5 := ⟨f 4,h.1.1 4 (by decide)⟩
  have he:f=loc 0 (finValues5 a b c d e) := f5_values f h.1
  refine ⟨finValues5 a b c d e,?_,he⟩
  have H := h
  rw [he] at H
  exact (all_additive5_table a b c d e).mp (local_ok_of_additive H)

/-- At size 3, precisely the three cyclic shifts are generated. -/
theorem generated3 (f:Map) : Generated 1 f ↔ ∃ k,f=rot 3 k := by
  constructor
  · intro H
    apply H (fun g=>∃ k,g=rot 3 k)
    · constructor
      · exact ⟨0,(rot_zero 3).symm⟩
      · intro a b ha hb
        obtain ⟨i,rfl⟩ := ha
        obtain ⟨j,rfl⟩ := hb
        exact ⟨i+j,rot_add 3 i j (by decide)⟩
    · intro g hg
      obtain ⟨l,hl,rfl⟩ := additive3_only g hg
      simp [allowed3] at hl
      rcases hl with rfl|rfl
      · refine ⟨1,?_⟩
        apply finite_eq 3
        · decide
        · exact local_fixed 3 0 _ (by simp [finValues3])
        · exact fixed_rot 3 1
      · refine ⟨2,?_⟩
        apply finite_eq 3
        · decide
        · exact local_fixed 3 0 _ (by simp [finValues3])
        · exact fixed_rot 3 2
  · intro hf S h ha
    obtain ⟨k,rfl⟩ := hf
    exact rot_mem h (by decide) (ha _ (half_additive 1)) k

/-- The order-five affine group, extended by identity outside the interval. -/
def affine5 (a b:Fin 5) : Map := fun x => if x<5 then (a.val*x+b.val)%5 else x

def Affine5 (f:Map) : Prop := ∃ a b:Fin 5,a.val≠0 ∧ f=affine5 a b

theorem affine_fixed (a b:Fin 5) : Fixes 5 (affine5 a b) := by
  intro x hx; simp [affine5,show ¬x<5 by omega]

theorem affine_table_closed : ∀ a b c d:Fin 5,a.val≠0 → c.val≠0 →
    ∃ e h:Fin 5,e.val≠0 ∧ ∀ x:Fin 5,mul (affine5 a b) (affine5 c d) x=affine5 e h x := by decide

theorem affine_closed : Closed Affine5 := by
  constructor
  · refine ⟨⟨1,by decide⟩,⟨0,by decide⟩,by decide,?_⟩
    apply finite_eq 5
    · decide
    · intro x _; rfl
    · exact affine_fixed _ _
  · intro f g hf hg
    obtain ⟨a,b,ha,rfl⟩ := hf
    obtain ⟨c,d,hc,rfl⟩ := hg
    obtain ⟨e,j,he,ht⟩ := affine_table_closed a b c d ha hc
    refine ⟨e,j,he,?_⟩
    exact finite_eq 5 ht (fixed_mul (affine_fixed a b) (affine_fixed c d)) (affine_fixed e j)

theorem all_allowed5_affine_table : ∀ l ∈ allowed5,
    ∃ a b:Fin 5,a.val≠0 ∧ ∀ x:Fin 5,loc 0 l x=affine5 a b x := by decide

theorem additive5_affine (f:Map) (h:Additive 5 2 f) : Affine5 f := by
  obtain ⟨l,hl,rfl⟩ := additive5_only f h
  obtain ⟨a,b,ha,he⟩ := all_allowed5_affine_table l hl
  have hlen:l.length=5 := by
    simp [allowed5] at hl
    rcases hl with rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  exact ⟨a,b,ha,finite_eq 5 he (local_fixed 5 0 l (by omega)) (affine_fixed a b)⟩

theorem affine_q : mul (rot 5 3) (loc 0 qList) = affine5 ⟨2,by decide⟩ ⟨0,by decide⟩ := by
  apply finite_eq 5
  · decide
  · exact fixed_mul (fixed_rot 5 3) (local_fixed 5 0 qList (by decide))
  · exact affine_fixed _ _

theorem affine_gen_table : ∀ a b:Fin 5,a.val≠0 →
    ∃ k:Fin 4, ∀ x:Fin 5, mul (rot 5 b.val) (power (affine5 ⟨2,by decide⟩ ⟨0,by decide⟩) k.val) x=affine5 a b x := by decide

/-- Exactly AGL(1,5), not just an upper bound on the generated group. -/
theorem generated5 (f:Map) : Generated 2 f ↔ Affine5 f := by
  constructor
  · intro h; exact h Affine5 affine_closed additive5_affine
  · intro H S h ha
    obtain ⟨a,b,hn,rfl⟩ := H
    have hc:=cycle_from_half h 2 (by decide) (ha _ (half_additive 2))
    have hq := ha _ (local_additive (by unfold LocalAddOK; decide : LocalAddOK 2 qList))
    have hm := h.mul (rot_mem h (by decide) hc 3) hq
    rw [affine_q] at hm
    obtain ⟨k,hk⟩ := affine_gen_table a b hn
    have he := finite_eq 5 hk (fixed_mul (fixed_rot 5 b.val) (fixed_power (affine_fixed ⟨2,by decide⟩ ⟨0,by decide⟩) k.val)) (affine_fixed a b)
    rw [←he]
    exact h.mul (rot_mem h (by decide) hc b.val) (pow_mem h hm k.val)

theorem generated1 (f:Map) : Generated 0 f ↔ f=id := by
  constructor
  · intro H
    have hp := H (PermOn 1) ⟨⟨fun _ h=>h,fun _ _ h=>h,fun _ _=>rfl⟩,perm_mul⟩ (fun _ hg=>hg.1)
    funext x
    by_cases h:x<1
    · have h' := hp.1 x h
      change f x=x; omega
    · exact hp.2.2 x (by omega)
  · intro H S h _; rw [H]; exact h.one

#print axioms all_additive3_table
#print axioms all_additive5_table
#print axioms generated1
#print axioms generated3
#print axioms generated5
#print axioms generated_large

end AdditiveTwo

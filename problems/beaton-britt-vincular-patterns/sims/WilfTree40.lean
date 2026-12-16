import Std

/-! Independent all-level proof for the two abstract generating trees.
Composition entries are encoded one less than their positive lengths, and
both semi-Baxter label coordinates are encoded one less than the actual values.
The literal permutation-to-tree bridges are proved in the accompanying note. -/
namespace WilfTree40

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def X (a b : Int) : Nat → Int
  | 0 => a*b
  | n+1 => a * X a b n + a*b*(b-1)*b^n

def P (a b : Int) : Nat → Int
  | 0 => 0
  | n+1 => P a b n + X a b n

theorem Xclear (a b : Int) (n : Nat) :
    (a-b)*X a b n = a*b*((a-1)*a^n-(b-1)*b^n) := by
  induction n with
  | zero => simp [X]; grind
  | succ n ih =>
    simp only [X, Int.pow_succ]
    calc
      (a-b)*(a*X a b n+a*b*(b-1)*b^n) = a*((a-b)*X a b n)+(a-b)*(a*b*(b-1)*b^n) := by grind
      _ = _ := by rw [ih]; grind

theorem Pclear (a b : Int) (n : Nat) :
    (a-b)*P a b n = a*b*(a^n-b^n) := by
  induction n with
  | zero => simp [P]
  | succ n ih => simp only [P,Int.pow_succ,Int.mul_add,ih,Xclear]; grind

theorem cancel_mul (d x y : Int) (hd : d ≠ 0) (h : d*x=d*y) : x=y := by
  have hz : d*(x-y)=0 := by rw [Int.mul_sub,h]; omega
  rcases Int.mul_eq_zero.mp hz with h0 | h0
  · exact False.elim (hd h0)
  · omega

theorem relA (a b : Int) (n : Nat) (hab : a≠b) : b*(a^(n+1)-X a b n) = -(b-1)*P a b (n+1) := by
  apply cancel_mul (a-b) _ _ (by omega)
  calc
    (a-b)*(b*(a^(n+1)-X a b n)) = b*((a-b)*a^(n+1)-(a-b)*X a b n) := by grind
    _ = -(b-1)*((a-b)*P a b (n+1)) := by rw [Xclear,Pclear]; simp only [Int.pow_succ]; grind
    _ = _ := by grind

theorem relB (a b : Int) (n : Nat) (hab : a≠b) : a*(b^(n+1)-X a b n) = -(a-1)*P a b (n+1) := by
  apply cancel_mul (a-b) _ _ (by omega)
  calc
    (a-b)*(a*(b^(n+1)-X a b n)) = a*((a-b)*b^(n+1)-(a-b)*X a b n) := by grind
    _ = -(a-1)*((a-b)*P a b (n+1)) := by rw [Xclear,Pclear]; simp only [Int.pow_succ]; grind
    _ = _ := by grind

-- All-level proof uses only a cleared recurrence away from exceptional points.
def D (a b : Int) := (a-1)*(b-1)*(a-b)
def C (a b : Int) (p : Nat) := a*b*(b*(a-1)^2*a^p-a*(b-1)^2*b^p)
def E (a b : Int) (p : Nat) := a*b*((b-1)^2*b^p-(a-1)^2*a^p)

def mass : List Nat → Nat
  | [] => 0
  | m::c => m+1+mass c

def weight (a b : Int) : List Nat → Int
  | [] => 1
  | m::c => X a b m * weight a b c

def kidsAux (p : Nat) : List Nat → List (List Nat)
  | [] => [[p]]
  | m::c => ((List.range (m+1)).map fun t => p::t::c) ++ kidsAux (p+m+1) c

def kids := kidsAux 0

def sumW (a b : Int) (cs : List (List Nat)) : Int := (cs.map (weight a b)).sum

def sumM (a : Int) (cs : List (List Nat)) : Int := (cs.map fun c => a^(mass c)).sum

theorem sum_mul (f : α → Int) (l : List α) (a : Int) :
    (l.map (fun x => a*f x)).sum = a*(l.map f).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons,ih,Int.mul_add]

theorem sum_mulR (f : α → Int) (l : List α) (a : Int) :
    (l.map (fun x => f x*a)).sum = (l.map f).sum*a := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons,ih,Int.add_mul]

theorem sum_add (f g : α → Int) (l : List α) :
    (l.map (fun x => f x+g x)).sum = (l.map f).sum+(l.map g).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_X (a b : Int) (n : Nat) : ((List.range n).map (X a b)).sum = P a b n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.range_succ, List.map_append,List.sum_append,ih,P]

theorem sumW_append (a b : Int) (cs ds : List (List Nat)) :
    sumW a b (cs++ds)=sumW a b cs+sumW a b ds := by simp [sumW,List.map_append,List.sum_append]

theorem sumW_cons (a b : Int) (c : List Nat) (cs : List (List Nat)) :
    sumW a b (c::cs)=weight a b c+sumW a b cs := rfl

theorem sumKids (a b : Int) (p m : Nat) (c : List Nat) :
    sumW a b (kidsAux p (m::c)) = X a b p * P a b (m+1)*weight a b c + sumW a b (kidsAux (p+m+1) c) := by
  simp only [kidsAux, sumW, List.map_append, List.sum_append, List.map_map, Function.comp_def, weight]
  rw [sum_mul, sum_mulR, sum_X]; grind

-- Simplify the one-block contribution by multiplying the two block identities.
theorem blockStep (a b : Int) (p m : Nat) (hab : a≠b) :
    D a b * X a b p * P a b (m+1) + C a b (p+m+1) = C a b p * X a b m := by
  unfold D C
  rw [show p+m+1=p+(m+1) by omega, Int.pow_add a p (m+1),Int.pow_add b p (m+1)]
  have hx := Xclear a b p
  have ha := relA a b m hab
  have hb := relB a b m hab
  calc
    (a-1)*(b-1)*(a-b)*X a b p*P a b (m+1) +
      a*b*(b*(a-1)^2*(a^p*a^(m+1))-a*(b-1)^2*(b^p*b^(m+1))) =
      (a-1)*(b-1)*((a-b)*X a b p)*P a b (m+1) +
      a*b*(b*(a-1)^2*(a^p*a^(m+1))-a*(b-1)^2*(b^p*b^(m+1))) := by grind
    _ = a*b*((a-1)^2*a^p*((b-1)*P a b (m+1)+b*a^(m+1))-
                 (b-1)^2*b^p*((a-1)*P a b (m+1)+a*b^(m+1))) := by rw [hx]; grind only
    _ = _ := by
      have ha' : (b-1)*P a b (m+1)+b*a^(m+1)=b*X a b m := by grind only
      have hb' : (a-1)*P a b (m+1)+a*b^(m+1)=a*X a b m := by grind only
      rw [ha',hb']; grind only

theorem cleared (a b : Int) (p : Nat) (c : List Nat) (hab : a≠b) :
    D a b * sumW a b (kidsAux p c) = C a b p * weight a b c + E a b (p+mass c) := by
  induction c generalizing p with
  | nil =>
    simp only [kidsAux,sumW, List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Int.add_zero,weight,mass,Int.mul_one,D,C,E]
    calc
      (a-1)*(b-1)*(a-b)*X a b p = (a-1)*(b-1)*((a-b)*X a b p) := by grind
      _ = _ := by rw [Xclear]; grind
  | cons m c ih =>
    rw [sumKids,Int.mul_add,ih]
    simp only [weight,mass]
    rw [show p+(m+1+mass c)=p+m+1+mass c by omega]
    have h := blockStep a b p m hab
    calc
      D a b * (X a b p * P a b (m+1) * weight a b c) +
          (C a b (p+m+1)*weight a b c+E a b (p+m+1+mass c)) =
          (D a b * X a b p * P a b (m+1)+C a b (p+m+1))*weight a b c+E a b (p+m+1+mass c) := by grind
      _ = _ := by rw [h]; grind

theorem X_a1 (a : Int) (n : Nat) : X a 1 n = a^(n+1) := by
  induction n with
  | zero => simp [X,Int.pow_succ]
  | succ n ih => simp only [X, ih, Int.sub_self, Int.mul_zero, Int.zero_mul, Int.add_zero,Int.pow_succ]; grind only

theorem X_1b (b : Int) (n : Nat) : X 1 b n = b^(n+1) := by
  induction n with
  | zero => simp [X,Int.pow_succ]
  | succ n ih => simp only [X,ih,Int.one_mul,Int.pow_succ]; grind only

theorem weight_a1 (a : Int) (c : List Nat) : weight a 1 c = a^(mass c) := by
  induction c with
  | nil => simp [weight,mass]
  | cons m c ih => simp only [weight,X_a1,ih,mass,Int.pow_add]

theorem weight_1b (b : Int) (c : List Nat) : weight 1 b c = b^(mass c) := by
  induction c with
  | nil => simp [weight,mass]
  | cons m c ih => simp only [weight,X_1b,ih,mass,Int.pow_add]

theorem levelStep (a b : Int) (cs : List (List Nat)) (hab : a≠b) :
    D a b * sumW a b (cs.flatMap kids) = C a b 0*sumW a b cs +
       a*b*((b-1)^2*sumW 1 b cs-(a-1)^2*sumW a 1 cs) := by
  induction cs with
  | nil => simp [sumW]
  | cons c cs ih =>
    rw [List.flatMap_cons,sumW_append,Int.mul_add,show kids c=kidsAux 0 c by rfl,cleared a b 0 c hab,ih]
    simp only [sumW_cons,weight_a1,weight_1b,E,Nat.zero_add]
    grind only

-- Hook encoding. Semi-Baxter labels (h+1,k+1) go to (h+1,1,...,1).
def hook (h k : Nat) : List Nat := h::List.replicate k 0

def diag (p : Nat) : Nat → List (Nat×Nat)
  | 0 => [(p,0)]
  | k+1 => (p,k+1)::diag (p+1) k

def semiKids (hk : Nat×Nat) : List (Nat×Nat) :=
  ((List.range (hk.1+1)).map fun i => (i,hk.2+1)) ++ diag (hk.1+1) hk.2

def hooks (xs : List (Nat×Nat)) : List (List Nat) := xs.map fun hk => hook hk.1 hk.2

theorem diag_formula (p k : Nat) : diag p k = (List.range (k+1)).map (fun j => (p+j,k-j)) := by
  induction k generalizing p with
  | zero => simp [diag]
  | succ k ih =>
    rw [diag, List.range_succ_eq_map, List.map_cons, List.map_map, ih]
    congr 1
    apply List.map_congr_left
    intro j hj
    simp only [Function.comp_def, Nat.succ_eq_add_one]
    congr 1 <;> omega

theorem hook_tail_kids (p k : Nat) : kidsAux p (List.replicate k 0)=hooks (diag p k) := by
  induction k generalizing p with
  | zero => simp [kidsAux,hooks,diag,hook]
  | succ k ih =>
    simp [List.replicate_succ,kidsAux,diag,hooks,hook,ih]

theorem hook_step (a b : Int) (h k : Nat) : sumW a b (kids (hook h k)) = sumW a b (hooks (semiKids (h,k))) := by
  simp only [kids,hook,kidsAux,semiKids,hooks,List.map_append,sumW_append,Nat.zero_add]
  rw [hook_tail_kids]
  change sumW a b ((List.range (h+1)).map fun t => 0::t::List.replicate k 0) + sumW a b (hooks (diag (h+1) k)) = sumW a b ((List.map (fun hk => hook hk.1 hk.2) ((List.range (h+1)).map fun i => (i,k+1)))) + sumW a b (hooks (diag (h+1) k))
  congr 1
  simp only [sumW,List.map_map,Function.comp_def,hook,List.replicate_succ,weight]
  apply congrArg List.sum
  apply List.map_congr_left
  intro i hi
  grind only

theorem hooks_step (a b : Int) (xs : List (Nat×Nat)) :
    sumW a b ((hooks xs).flatMap kids)=sumW a b (hooks (xs.flatMap semiKids)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨h,k⟩
    simp only [hooks,List.map_cons,List.flatMap_cons,List.map_append,sumW_append]
    change sumW a b (kids (hook h k)) + sumW a b ((hooks xs).flatMap kids) =
      sumW a b (hooks (semiKids (h,k))) + sumW a b (hooks (xs.flatMap semiKids))
    rw [hook_step,ih]

def compLevel : Nat → List (List Nat)
  | 0 => [[0]]
  | n+1 => (compLevel n).flatMap kids

def semiLevel : Nat → List (Nat×Nat)
  | 0 => [(0,0)]
  | n+1 => (semiLevel n).flatMap semiKids

-- Polynomial evaluations preserve congruence modulo every integer.
def Cong (d x y : Int) : Prop := x%d=y%d

theorem cong_refl (d x : Int) : Cong d x x := rfl

theorem cong_add {d x y u v : Int} (h : Cong d x y) (h' : Cong d u v) : Cong d (x+u) (y+v) := by
  unfold Cong at *; rw [Int.add_emod x u d,Int.add_emod y v d,h,h']

theorem cong_sub {d x y u v : Int} (h : Cong d x y) (h' : Cong d u v) : Cong d (x-u) (y-v) := by
  unfold Cong at *; rw [Int.sub_emod x u d,Int.sub_emod y v d,h,h']

theorem cong_mul {d x y u v : Int} (h : Cong d x y) (h' : Cong d u v) : Cong d (x*u) (y*v) := by
  unfold Cong at *; rw [Int.mul_emod x u d,Int.mul_emod y v d,h,h']

theorem cong_pow {d x y : Int} (h : Cong d x y) (n : Nat) : Cong d (x^n) (y^n) := by
  induction n with
  | zero => simp [Cong]
  | succ n ih => simp only [Int.pow_succ]; exact cong_mul ih h

theorem X_cong {d a b c e : Int} (ha : Cong d a c) (hb : Cong d b e) (n : Nat) : Cong d (X a b n) (X c e n) := by
  induction n with
  | zero => exact cong_mul ha hb
  | succ n ih =>
    exact cong_add (cong_mul ha ih) (cong_mul (cong_mul (cong_mul ha hb) (cong_sub hb (cong_refl d 1))) (cong_pow hb n))

theorem weight_cong {d a b c e : Int} (ha : Cong d a c) (hb : Cong d b e) (xs : List Nat) : Cong d (weight a b xs) (weight c e xs) := by
  induction xs with
  | nil => rfl
  | cons m xs ih => exact cong_mul (X_cong ha hb m) ih

theorem sumW_cong {d a b c e : Int} (ha : Cong d a c) (hb : Cong d b e) (xs : List (List Nat)) : Cong d (sumW a b xs) (sumW c e xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact cong_add (weight_cong ha hb x) ih

theorem congruence_extension (f g : Int→Int→Int)
    (hf : ∀ (d a b c e : Int), Cong d a c → Cong d b e → Cong d (f a b) (f c e))
    (hg : ∀ (d a b c e : Int), Cong d a c → Cong d b e → Cong d (g a b) (g c e))
    (h : ∀ a b, a≠1 → b≠1 → a≠b → f a b=g a b) (a b : Int) : f a b=g a b := by
  let d : Int := (a.natAbs+b.natAbs+(f a b-g a b).natAbs+2 : Nat)
  have hd : 1<d := by dsimp [d]; omega
  have ha : a+d ≠ 1 := by dsimp [d]; omega
  have hb : b+3*d ≠ 1 := by dsimp [d]; omega
  have hab : a+d ≠ b+3*d := by dsimp [d]; omega
  have ca : Cong d (a+d) a := by unfold Cong; rw [Int.add_emod]; simp
  have cb : Cong d (b+3*d) b := by unfold Cong; rw [Int.add_emod,Int.mul_emod]; simp
  have hc := h (a+d) (b+3*d) ha hb hab
  have hfc := hf d (a+d) (b+3*d) a b ca cb
  have hgc := hg d (a+d) (b+3*d) a b ca cb
  unfold Cong at hfc hgc
  rw [hc,hgc] at hfc
  have hz : d ∣ f a b-g a b := Int.dvd_iff_emod_eq_zero.mpr (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hfc.symm)
  have hl : (f a b-g a b).natAbs < d.natAbs := by dsimp [d]; omega
  have he := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hz hl
  omega

theorem level_identity (n : Nat) (a b : Int) : sumW a b (compLevel n)=sumW a b (hooks (semiLevel n)) := by
  induction n generalizing a b with
  | zero => rfl
  | succ n ih =>
    apply congruence_extension (fun a b => sumW a b (compLevel (n+1))) (fun a b => sumW a b (hooks (semiLevel (n+1))))
    · intro d a b c e ha hb; exact sumW_cong ha hb _
    · intro d a b c e ha hb; exact sumW_cong ha hb _
    · intro a b ha hb hab
      apply cancel_mul (D a b) _ _
      · change (a-1)*(b-1)*(a-b) ≠ 0
        intro hz
        rcases Int.mul_eq_zero.mp hz with hz | hz
        · rcases Int.mul_eq_zero.mp hz with hz | hz <;> omega
        · omega
      · simp only [compLevel,semiLevel]
        rw [←hooks_step,levelStep a b (compLevel n) hab, levelStep a b (hooks (semiLevel n)) hab,ih a b,ih 1 b,ih a 1]

theorem weight_ones (xs : List Nat) : weight 1 1 xs=1 := by rw [weight_a1]; exact Int.one_pow

theorem sumW_ones (xs : List (List Nat)) : sumW 1 1 xs=(xs.length:Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [sumW_cons,weight_ones,ih]; simp; omega

/-- The generating trees have equal size at every level, with no bound. -/
theorem all_level_counts (n : Nat) : (compLevel n).length=(semiLevel n).length := by
  have h := level_identity n 1 1
  rw [sumW_ones,sumW_ones] at h
  simp [hooks] at h
  omega

#print axioms cleared
#print axioms diag_formula
#print axioms hook_step
#print axioms congruence_extension
#print axioms level_identity
#print axioms all_level_counts
end WilfTree40

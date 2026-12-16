import Std

namespace OverlapForest58

structure Four where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving Repr

def Four.sum (v : Four) : Nat := v.a + v.b + v.c + v.d

def Four.quot (v : Four) (q : Nat) : Four :=
  ⟨v.a/q, v.b/q, v.c/q, v.d/q⟩

def Four.rem (v : Four) (q : Nat) : Four :=
  ⟨v.a%q, v.b%q, v.c%q, v.d%q⟩

def Four.add (v w : Four) : Four :=
  ⟨v.a+w.a, v.b+w.b, v.c+w.c, v.d+w.d⟩

-- The constraint graph is K4 minus the edge cd.
def Rounding (q : Nat) (r e : Four) : Prop :=
  e.a ≤ 1 ∧ e.b ≤ 1 ∧ e.c ≤ 1 ∧ e.d ≤ 1 ∧
  (e.a = 1 → 0 < r.a) ∧ (e.b = 1 → 0 < r.b) ∧
  (e.c = 1 → 0 < r.c) ∧ (e.d = 1 → 0 < r.d) ∧
  (e.a + e.b = 2 → q < r.a + r.b) ∧
  (e.a + e.c = 2 → q < r.a + r.c) ∧
  (e.a + e.d = 2 → q < r.a + r.d) ∧
  (e.b + e.c = 2 → q < r.b + r.c) ∧
  (e.b + e.d = 2 → q < r.b + r.d)

-- Any scaled packing with total q*k admits a simultaneous rounding of all five
-- pair constraints and any single-coordinate constraints.
theorem choose_rounding (q l : Nat) (r : Four)
    (_hq : 0 < q) (hl : l ≤ 3)
    (ha : r.a < q) (hb : r.b < q) (hc : r.c < q) (hd : r.d < q)
    (hs : r.sum = q*l) :
    ∃ e : Four, e.sum = l ∧ Rounding q r e := by
  have hsum : r.a+r.b+r.c+r.d = q*l := hs
  by_cases h0 : l=0
  · subst l
    exact ⟨⟨0,0,0,0⟩, by simp [Four.sum], by simp [Rounding]⟩
  by_cases h1 : l=1
  · subst l
    simp at hsum
    by_cases hA : 0<r.a
    · exact ⟨⟨1,0,0,0⟩, by decide, by simp [Rounding,hA]⟩
    by_cases hB : 0<r.b
    · exact ⟨⟨0,1,0,0⟩, by decide, by simp [Rounding,hB]⟩
    by_cases hC : 0<r.c
    · exact ⟨⟨0,0,1,0⟩, by decide, by simp [Rounding,hC]⟩
    have hD : 0<r.d := by omega
    exact ⟨⟨0,0,0,1⟩, by decide, by simp [Rounding,hD]⟩
  by_cases h2 : l=2
  · subst l
    rw [Nat.mul_succ, Nat.mul_one] at hsum
    by_cases hCD : 0<r.c ∧ 0<r.d
    · exact ⟨⟨0,0,1,1⟩, by decide, by simp [Rounding,hCD.1,hCD.2]⟩
    have hA : 0<r.a := by omega
    have hB : 0<r.b := by omega
    have hAB : q<r.a+r.b := by omega
    exact ⟨⟨1,1,0,0⟩, by decide, by simp [Rounding,hA,hB,hAB]⟩
  have h3 : l=3 := by omega
  subst l
  rw [Nat.mul_succ, Nat.mul_succ, Nat.mul_one] at hsum
  have hA : 0<r.a := by omega
  have hB : 0<r.b := by omega
  have hC : 0<r.c := by omega
  have hAB : q<r.a+r.b := by omega
  have hAC : q<r.a+r.c := by omega
  have hBC : q<r.b+r.c := by omega
  exact ⟨⟨1,1,1,0⟩, by decide, by simp [Rounding,hA,hB,hC,hAB,hAC,hBC]⟩

-- Quotient/remainder rounding of one pair constraint.
theorem pair_round (q a b u v A e f : Nat)
    (hq : 0<q) (he : e≤1) (hf : f≤1)
    (heu : e=1 → 0<u) (hfv : f=1 → 0<v)
    (hef : e+f=2 → q<u+v)
    (h : q*(a+b)+u+v ≤ q*A) : a+b+e+f ≤ A := by
  by_cases hgood : a+b+e+f ≤ A
  · exact hgood
  have hn' : A < a+b+e+f := by omega
  by_cases h0 : e+f=0
  · have hh : A < a+b := by omega
    have hh' := Nat.mul_lt_mul_of_pos_left hh hq
    omega
  by_cases h1 : e+f=1
  · have hh : A≤a+b := by omega
    have hh' := Nat.mul_le_mul_left q hh
    have hp : 0<u+v := by omega
    omega
  have h2 : e+f=2 := by omega
  have hh : A≤a+b+1 := by omega
  have hh' := Nat.mul_le_mul_left q hh
  rw [Nat.mul_add, Nat.mul_one] at hh'
  have hp := hef h2
  omega

theorem single_round (q a u A e : Nat) (hq : 0<q) (he : e≤1)
    (heu : e=1 → 0<u) (h : q*a+u≤q*A) : a+e≤A := by
  have hp := pair_round q a 0 u 0 A e 0 hq he (by omega) heu (by omega)
    (by omega) (by simpa using h)
  simpa using hp

structure Caps where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  ab : Nat
  ac : Nat
  ad : Nat
  bc : Nat
  bd : Nat

def Caps.scale (C : Caps) (q : Nat) : Caps :=
  ⟨q*C.a,q*C.b,q*C.c,q*C.d,q*C.ab,q*C.ac,q*C.ad,q*C.bc,q*C.bd⟩

def Fits (C : Caps) (x : Four) : Prop :=
  x.a ≤ C.a ∧ x.b ≤ C.b ∧ x.c ≤ C.c ∧ x.d ≤ C.d ∧
  x.a+x.b ≤ C.ab ∧ x.a+x.c ≤ C.ac ∧ x.a+x.d ≤ C.ad ∧
  x.b+x.c ≤ C.bc ∧ x.b+x.d ≤ C.bd

theorem four_quot_rem (q : Nat) (x : Four) :
    x.sum = q*(x.quot q).sum + (x.rem q).sum := by
  have ha := Nat.mod_add_div x.a q
  have hb := Nat.mod_add_div x.b q
  have hc := Nat.mod_add_div x.c q
  have hd := Nat.mod_add_div x.d q
  simp [Four.sum, Four.quot, Four.rem, Nat.mul_add]
  omega

theorem four_add_sum (a b : Four) : (a.add b).sum = a.sum+b.sum := by
  simp [Four.add, Four.sum]
  omega

theorem diamond_root_normal (q k : Nat) (C : Caps) (x : Four)
    (hq : 0<q) (hs : x.sum=q*k) (hfit : Fits (C.scale q) x) :
    ∃ y : Four, y.sum=k ∧ Fits C y := by
  let b := x.quot q
  let r := x.rem q
  have hdecomp : x.sum = q*b.sum+r.sum := four_quot_rem q x
  have hbase : b.sum≤k := by
    by_cases hh : b.sum≤k
    · exact hh
    have hlt : k<b.sum := by omega
    have hmul := Nat.mul_lt_mul_of_pos_left hlt hq
    omega
  let l := k-b.sum
  have hl : b.sum+l=k := by omega
  have hr : r.sum=q*l := by
    have hmul : q*k=q*(b.sum+l) := by rw [hl]
    rw [Nat.mul_add] at hmul
    omega
  have ha : r.a<q := Nat.mod_lt _ hq
  have hb : r.b<q := Nat.mod_lt _ hq
  have hc : r.c<q := Nat.mod_lt _ hq
  have hd : r.d<q := Nat.mod_lt _ hq
  have hl3 : l≤3 := by
    by_cases h : l≤3
    · exact h
    have h4 : 4≤l := by omega
    have hm := Nat.mul_le_mul_left q h4
    rw [Nat.mul_succ, Nat.mul_succ, Nat.mul_succ, Nat.mul_one] at hm
    have hrs : r.sum=r.a+r.b+r.c+r.d := rfl
    omega
  obtain ⟨e,he,her⟩ := choose_rounding q l r hq hl3 ha hb hc hd hr
  refine ⟨b.add e, ?_, ?_⟩
  · rw [four_add_sum,he,hl]
  rcases her with ⟨ea,eb,ec,ed,eau,ebv,ecw,edz,eab,eac,ead,ebc,ebd⟩
  rcases hfit with ⟨fa,fb,fc,fd,fab,fac,fad,fbc,fbd⟩
  have da : q*b.a+r.a=x.a := by
    simp [b,r,Four.quot,Four.rem,Nat.add_comm,Nat.mod_add_div]
  have db : q*b.b+r.b=x.b := by
    simp [b,r,Four.quot,Four.rem,Nat.add_comm,Nat.mod_add_div]
  have dc : q*b.c+r.c=x.c := by
    simp [b,r,Four.quot,Four.rem,Nat.add_comm,Nat.mod_add_div]
  have dd : q*b.d+r.d=x.d := by
    simp [b,r,Four.quot,Four.rem,Nat.add_comm,Nat.mod_add_div]
  change x.a≤q*C.a at fa
  change x.b≤q*C.b at fb
  change x.c≤q*C.c at fc
  change x.d≤q*C.d at fd
  change x.a+x.b≤q*C.ab at fab
  change x.a+x.c≤q*C.ac at fac
  change x.a+x.d≤q*C.ad at fad
  change x.b+x.c≤q*C.bc at fbc
  change x.b+x.d≤q*C.bd at fbd
  refine ⟨single_round q b.a r.a C.a e.a hq ea eau (by omega),
    single_round q b.b r.b C.b e.b hq eb ebv (by omega),
    single_round q b.c r.c C.c e.c hq ec ecw (by omega),
    single_round q b.d r.d C.d e.d hq ed edz (by omega), ?_, ?_, ?_, ?_, ?_⟩
  · have h := pair_round q b.a b.b r.a r.b C.ab e.a e.b hq ea eb eau ebv eab
        (by rw [Nat.mul_add]; omega)
    change b.a+e.a+(b.b+e.b)≤C.ab
    omega
  · have h := pair_round q b.a b.c r.a r.c C.ac e.a e.c hq ea ec eau ecw eac
        (by rw [Nat.mul_add]; omega)
    change b.a+e.a+(b.c+e.c)≤C.ac
    omega
  · have h := pair_round q b.a b.d r.a r.d C.ad e.a e.d hq ea ed eau edz ead
        (by rw [Nat.mul_add]; omega)
    change b.a+e.a+(b.d+e.d)≤C.ad
    omega
  · have h := pair_round q b.b b.c r.b r.c C.bc e.b e.c hq eb ec ebv ecw ebc
        (by rw [Nat.mul_add]; omega)
    change b.b+e.b+(b.c+e.c)≤C.bc
    omega
  · have h := pair_round q b.b b.d r.b r.d C.bd e.b e.d hq eb ed ebv edz ebd
        (by rw [Nat.mul_add]; omega)
    change b.b+e.b+(b.d+e.d)≤C.bd
    omega

#print axioms choose_rounding
#print axioms pair_round
#print axioms diamond_root_normal


structure Six where
  x : Nat
  y : Nat
  p : Nat
  q : Nat
  r : Nat
  t : Nat
  deriving DecidableEq, Repr

def Six.add (u v : Six) : Six :=
  ⟨u.x+v.x,u.y+v.y,u.p+v.p,u.q+v.q,u.r+v.r,u.t+v.t⟩

def Six.scale (u : Six) (k : Nat) : Six :=
  ⟨k*u.x,k*u.y,k*u.p,k*u.q,k*u.r,k*u.t⟩

def Six.le (u v : Six) : Prop :=
  u.x≤v.x ∧ u.y≤v.y ∧ u.p≤v.p ∧ u.q≤v.q ∧ u.r≤v.r ∧ u.t≤v.t

instance (u v : Six) : Decidable (u.le v) := by unfold Six.le; infer_instance

def Four.zero : Four := ⟨0,0,0,0⟩
def Four.scale (u : Four) (n : Nat) : Four := ⟨n*u.a,n*u.b,n*u.c,n*u.d⟩
def Six.zero : Six := ⟨0,0,0,0,0,0⟩

-- true is the opposite gadget O=(pqr,xp,yq,xyr), ordered 00,11,10,01.
-- false is the same gadget S=(pq,xpr,yqr,xyt), ordered 10,01,00,11.
def exps (op : Bool) (v : Four) : Six :=
  if op then ⟨v.b+v.c,v.b+v.d,v.a+v.c,v.a+v.d,v.a+v.b,0⟩
  else ⟨v.a+v.d,v.b+v.d,v.a+v.c,v.b+v.c,v.a+v.b,v.d⟩

def CountPower (op : Bool) (k : Nat) (m : Six) : Prop :=
  ∃ v : Four, v.sum=k ∧ (exps op v).le m

theorem opposite_root (k q : Nat) (m : Six) (hq : 0<q)
    (h : CountPower true (q*k) (m.scale q)) : CountPower true k m := by
  obtain ⟨v,hs,hv⟩ := h
  let C : Caps := ⟨k,k,k,k,m.r,m.p,m.q,m.x,m.y⟩
  have hfit : Fits (C.scale q) v := by
    simp [C,Fits,Caps.scale]
    have hh : v.a+v.b+v.c+v.d=q*k := hs
    simp [exps,Six.le,Six.scale] at hv
    omega
  obtain ⟨w,hw,hf⟩ := diamond_root_normal q k C v hq hs hfit
  refine ⟨w,hw,?_⟩
  simp [C,Fits] at hf
  simp [exps,Six.le]
  omega

theorem same_root (k q : Nat) (m : Six) (hq : 0<q)
    (h : CountPower false (q*k) (m.scale q)) : CountPower false k m := by
  obtain ⟨v,hs,hv⟩ := h
  let C : Caps := ⟨k,k,k,m.t,m.r,m.p,m.x,m.q,m.y⟩
  have hfit : Fits (C.scale q) v := by
    simp [C,Fits,Caps.scale]
    have hh : v.a+v.b+v.c+v.d=q*k := hs
    simp [exps,Six.le,Six.scale] at hv
    omega
  obtain ⟨w,hw,hf⟩ := diamond_root_normal q k C v hq hs hfit
  refine ⟨w,hw,?_⟩
  simp [C,Fits] at hf
  simp [exps,Six.le]
  omega

inductive Pat where
  | zz | oz | zo | oo
  deriving DecidableEq, Repr

def Pat.left : Pat → Bool
  | .zz | .zo => false
  | .oz | .oo => true

def Pat.right : Pat → Bool
  | .zz | .oz => false
  | .zo | .oo => true

def Pat.fromBits (x y : Bool) : Pat :=
  if x then (if y then .oo else .oz) else (if y then .zo else .zz)

def aLabel (o : Bool) : Pat := if o then .zz else .oz
def bLabel (o : Bool) : Pat := if o then .oo else .zo
def cLabel (o : Bool) : Pat := if o then .oz else .zz
def dLabel (o : Bool) : Pat := if o then .zo else .oo

def unitCount (o : Bool) (p : Pat) : Four :=
  if p=aLabel o then ⟨1,0,0,0⟩ else
  if p=bLabel o then ⟨0,1,0,0⟩ else
  if p=cLabel o then ⟨0,0,1,0⟩ else ⟨0,0,0,1⟩

def gen (o : Bool) (p : Pat) : Six := exps o (unitCount o p)

def counts (o : Bool) : List Pat → Four
  | [] => Four.zero
  | p::ps => (unitCount o p).add (counts o ps)

def literalProd (o : Bool) : List Pat → Six
  | [] => Six.zero
  | p::ps => (gen o p).add (literalProd o ps)

def LiteralPower (o : Bool) (k : Nat) (m : Six) : Prop :=
  ∃ l : List Pat, l.length=k ∧ (literalProd o l).le m

theorem count_unit_sum (o : Bool) (p : Pat) : (unitCount o p).sum=1 := by
  cases o <;> cases p <;> decide

theorem counts_length (o : Bool) (l : List Pat) : (counts o l).sum=l.length := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
    simp [counts, four_add_sum, count_unit_sum, ih, Nat.add_comm]

theorem exps_add (o : Bool) (u v : Four) :
    exps o (u.add v) = (exps o u).add (exps o v) := by
  cases o <;> cases u <;> cases v <;>
    simp [exps, Four.add, Six.add] <;> congr 1 <;> omega

theorem literal_prod_counts (o : Bool) (l : List Pat) :
    literalProd o l=exps o (counts o l) := by
  induction l with
  | nil => cases o <;> rfl
  | cons p ps ih =>
    simp [literalProd,counts,exps_add,gen,ih]

theorem four_add_assoc (u v w : Four) : (u.add v).add w=u.add (v.add w) := by
  cases u; cases v; cases w
  simp [Four.add,Nat.add_assoc]

theorem four_zero_add (v : Four) : Four.zero.add v=v := by
  cases v; simp [Four.zero,Four.add]

theorem four_add_zero (v : Four) : v.add Four.zero=v := by
  cases v; simp [Four.zero,Four.add]

theorem counts_append (o : Bool) (l r : List Pat) :
    counts o (l++r)=(counts o l).add (counts o r) := by
  induction l with
  | nil => simp [counts,four_zero_add]
  | cons p ps ih => simp [counts,ih,four_add_assoc]

theorem count_replicate (o : Bool) (n : Nat) (p : Pat) :
    counts o (List.replicate n p)=(unitCount o p).scale n := by
  induction n with
  | zero => cases o <;> cases p <;> rfl
  | succ n ih =>
    rw [List.replicate_succ,counts,ih]
    cases o <;> cases p <;>
      simp [unitCount,aLabel,bLabel,cLabel,Four.add,Four.scale,Nat.add_comm]

def listOfCounts (o : Bool) (v : Four) : List Pat :=
  List.replicate v.a (aLabel o) ++ List.replicate v.b (bLabel o) ++
  List.replicate v.c (cLabel o) ++ List.replicate v.d (dLabel o)

theorem counts_listOfCounts (o : Bool) (v : Four) :
    counts o (listOfCounts o v)=v := by
  cases o <;> cases v <;> simp [listOfCounts,counts_append,count_replicate,
    unitCount,aLabel,bLabel,cLabel,dLabel,Four.scale,Four.add]

theorem literal_power_iff (o : Bool) (k : Nat) (m : Six) :
    LiteralPower o k m ↔ CountPower o k m := by
  constructor
  · intro ⟨l,hl,hf⟩
    exact ⟨counts o l,(counts_length o l).trans hl,by rwa [←literal_prod_counts]⟩
  · intro ⟨v,hv,hf⟩
    let l := listOfCounts o v
    have hc : counts o l=v := counts_listOfCounts o v
    refine ⟨l,?_,?_⟩
    · rw [←counts_length o l,hc,hv]
    · rwa [literal_prod_counts,hc]

-- Actual four-generator exponent-vector root-saturation, all powers.
theorem literal_local_normal (o : Bool) (k q : Nat) (m : Six) (hq : 0<q)
    (h : LiteralPower o (q*k) (m.scale q)) : LiteralPower o k m := by
  apply (literal_power_iff o k m).mpr
  have h' := (literal_power_iff o (q*k) (m.scale q)).mp h
  cases o
  · exact same_root k q m hq h'
  · exact opposite_root k q m hq h'

def ones : Six := ⟨1,1,1,1,1,1⟩
def twos : Six := ⟨2,2,2,2,2,2⟩

-- At the all-ones budget, the only feasible pairs in each gadget.
theorem opposite_pair (p q : Pat) (h : ((gen true p).add (gen true q)).le ones) :
    (p=.oz ∧ q=.zo) ∨ (p=.zo ∧ q=.oz) := by
  cases p <;> cases q <;> simp [gen,exps,unitCount,aLabel,bLabel,cLabel,Six.add,Six.le,ones] at *

theorem same_pair (p q : Pat) (h : ((gen false p).add (gen false q)).le ones) :
    (p=.zz ∧ q=.oo) ∨ (p=.oo ∧ q=.zz) := by
  cases p <;> cases q <;> simp [gen,exps,unitCount,aLabel,bLabel,cLabel,Six.add,Six.le,ones] at *

theorem gen_bits (o : Bool) (p : Pat) :
    (gen o p).x=p.left.toNat ∧ (gen o p).y=p.right.toNat := by
  cases o <;> cases p <;> decide

-- All four local patterns fit in the twice-all-ones budget, as literal products.
theorem four_patterns (o : Bool) :
    (literalProd o [.zz,.oz,.zo,.oo]).le twos := by
  cases o <;> decide

-- Three orthogonal balanced columns; distinct columns exhibit all four patterns.
def col (c : Fin 3) (j : Fin 4) : Bool :=
  if c.val=0 then decide (2≤j.val) else
  if c.val=1 then decide (j.val%2=1) else
  xor (decide (2≤j.val)) (decide (j.val%2=1))

def patList (c d : Fin 3) : List Pat :=
  [0,1,2,3].map (fun j : Fin 4 => Pat.fromBits (col c j) (col d j))

theorem column_balanced : ∀ c : Fin 3,
    (col c 0).toNat+(col c 1).toNat+(col c 2).toNat+(col c 3).toNat=2 := by decide

theorem orthogonal_gadget_budget : ∀ (o : Bool) (c d : Fin 3), c≠d →
    (literalProd o (patList c d)).le twos := by decide

-- A proper three-coloring of a cyclic list of arbitrary length n>=2.
def cycleColor (n i : Nat) : Nat :=
  if i+1=n ∧ n%2=1 then 2 else i%2

theorem color_lt (n i : Nat) : cycleColor n i<3 := by
  unfold cycleColor
  split <;> omega

theorem color_neighbors (n i : Nat) (h : i+1<n) :
    cycleColor n i≠cycleColor n (i+1) := by
  unfold cycleColor
  split <;> split <;> omega

theorem color_wrap (n : Nat) (h : 2≤n) :
    cycleColor n (n-1)≠cycleColor n 0 := by
  unfold cycleColor
  split <;> split <;> omega

theorem equality_chain (b : Nat → Bool) (n : Nat)
    (h : ∀ i, i<n → b i=b (i+1)) : b 0=b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn : ∀ i, i<n → b i=b (i+1) := by intro i hi; exact h i (by omega)
    exact (ih hn).trans (h n (by omega))

theorem cycle_parity_impossible (b : Nat → Bool) (n : Nat) (hn : 2≤n)
    (h : ∀ i, i+1<n → b i=b (i+1)) (hwrap : b (n-1)≠b 0) : False := by
  have he := equality_chain b (n-1) (by intro i hi; apply h; omega)
  exact hwrap he.symm

#print axioms literal_power_iff
#print axioms literal_local_normal
#print axioms opposite_pair
#print axioms same_pair
#print axioms four_patterns
#print axioms gen_bits
#print axioms column_balanced
#print axioms orthogonal_gadget_budget
#print axioms color_neighbors
#print axioms color_wrap
#print axioms cycle_parity_impossible


-- A finite cycle is represented by coordinates i<n; unused function values
-- outside this range are irrelevant.  Each local private coordinate is unique.
structure CycleMono where
  shared : Nat → Nat
  privateExps : Nat → Four

def CycleMono.zero : CycleMono := ⟨fun _ => 0, fun _ => Four.zero⟩
def CycleMono.ones : CycleMono := ⟨fun _ => 1, fun _ => ⟨1,1,1,1⟩⟩
def CycleMono.add (u v : CycleMono) : CycleMono :=
  ⟨fun i => u.shared i+v.shared i, fun i => (u.privateExps i).add (v.privateExps i)⟩
def CycleMono.scale (u : CycleMono) (q : Nat) : CycleMono :=
  ⟨fun i => q*u.shared i, fun i => (u.privateExps i).scale q⟩

def next (n i : Nat) : Nat := if i+1=n then 0 else i+1
def isOpp (n i : Nat) : Bool := decide (i+1=n)
def restrict (n : Nat) (u : CycleMono) (i : Nat) : Six :=
  ⟨u.shared i,u.shared (next n i),(u.privateExps i).a,(u.privateExps i).b,
    (u.privateExps i).c,(u.privateExps i).d⟩

def InCycle (n : Nat) (u : CycleMono) : Prop :=
  ∀ i, i<n → ∃ p : Pat, (gen (isOpp n i) p).le (restrict n u i)

def cycleLe (n : Nat) (u v : CycleMono) : Prop :=
  ∀ i, i<n → (restrict n u i).le (restrict n v i)

def cycleSum : List CycleMono → CycleMono
  | [] => CycleMono.zero
  | u::us => u.add (cycleSum us)

def CyclePower (n k : Nat) (m : CycleMono) : Prop :=
  ∃ l : List CycleMono, l.length=k ∧ (∀ u ∈ l, InCycle n u) ∧ cycleLe n (cycleSum l) m

theorem restrict_add (n i : Nat) (u v : CycleMono) :
    restrict n (u.add v) i=(restrict n u i).add (restrict n v i) := rfl

theorem restrict_zero (n i : Nat) : restrict n CycleMono.zero i=Six.zero := rfl

theorem restrict_ones (n i : Nat) : restrict n CycleMono.ones i=ones := rfl

theorem restrict_twos (n i : Nat) : restrict n (CycleMono.ones.scale 2) i=twos := rfl

theorem six_add_zero (u : Six) : u.add Six.zero=u := by cases u; simp [Six.add,Six.zero]

theorem six_le_refl (u : Six) : u.le u := by simp [Six.le]

theorem six_add_le (u v x y : Six) (hu : u.le x) (hv : v.le y) :
    (u.add v).le (x.add y) := by
  simp [Six.le,Six.add] at *
  omega

theorem six_le_trans (u v w : Six) (hu : u.le v) (hv : v.le w) : u.le w := by
  simp [Six.le] at *
  omega

theorem local_relation (o : Bool) (p q : Pat) (u v : Six)
    (hp : (gen o p).le u) (hq : (gen o q).le v)
    (hb : (u.add v).le ones) :
    if o then u.x≠u.y else u.x=u.y := by
  have hpair := six_le_trans _ _ _ (six_add_le _ _ _ _ hp hq) hb
  cases o
  · have hh := same_pair p q hpair
    rcases hh with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
      simp [gen,exps,unitCount,aLabel,bLabel,cLabel,Six.le,Six.add,ones] at hp hq hb ⊢ <;> omega
  · have hh := opposite_pair p q hpair
    rcases hh with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
      simp [gen,exps,unitCount,aLabel,bLabel,cLabel,Six.le,Six.add,ones] at hp hq hb ⊢ <;> omega

theorem equality_chain_any {α : Type} (b : Nat → α) (n : Nat)
    (h : ∀ i, i<n → b i=b (i+1)) : b 0=b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn : ∀ i, i<n → b i=b (i+1) := by intro i hi; exact h i (by omega)
    exact (ih hn).trans (h n (by omega))

-- This is the actual intersection of the explicitly described local ideals,
-- not merely a necessary parity condition on its exponent vectors.
theorem cycle_not_two (n : Nat) (hn : 2≤n) :
    ¬ CyclePower n 2 CycleMono.ones := by
  intro ⟨l,hl,hm,hb⟩
  cases l with
  | nil => simp at hl
  | cons u us =>
    cases us with
    | nil => simp at hl
    | cons v vs =>
      have hnil : vs=[] := by simpa using hl
      subst vs
      have hu : InCycle n u := hm u (by simp)
      have hv : InCycle n v := hm v (by simp)
      have hr : ∀ i, i<n →
          if isOpp n i then u.shared i≠u.shared (next n i)
          else u.shared i=u.shared (next n i) := by
        intro i hi
        obtain ⟨p,hp⟩ := hu i hi
        obtain ⟨q,hq⟩ := hv i hi
        have hf := hb i hi
        simp [cycleSum,restrict_add,restrict_zero,restrict_ones,six_add_zero] at hf
        exact local_relation (isOpp n i) p q (restrict n u i) (restrict n v i) hp hq hf
      have he : u.shared 0=u.shared (n-1) := by
        apply equality_chain_any
        intro i hi
        have hh := hr i (by omega)
        have hne : i+1≠n := by omega
        simpa [isOpp,next,hne] using hh
      have hwrap := hr (n-1) (by omega)
      have hlast : n-1+1=n := by omega
      have hneq : u.shared (n-1)≠u.shared 0 := by simpa [isOpp,next,hlast] using hwrap
      exact hneq he.symm

def colorFin (n i : Nat) : Fin 3 := ⟨cycleColor n i,color_lt n i⟩

def localPat (n i : Nat) (j : Fin 4) : Pat :=
  Pat.fromBits (col (colorFin n i) j) (col (colorFin n (next n i)) j)

def witness (n : Nat) (j : Fin 4) : CycleMono :=
  ⟨fun i => (col (colorFin n i) j).toNat,
    fun i => let g := gen (isOpp n i) (localPat n i j); ⟨g.p,g.q,g.r,g.t⟩⟩

theorem fromBits_left (x y : Bool) : (Pat.fromBits x y).left=x := by cases x <;> cases y <;> rfl
theorem fromBits_right (x y : Bool) : (Pat.fromBits x y).right=y := by cases x <;> cases y <;> rfl

theorem restrict_witness (n i : Nat) (j : Fin 4) :
    restrict n (witness n j) i=gen (isOpp n i) (localPat n i j) := by
  have h := gen_bits (isOpp n i) (localPat n i j)
  unfold restrict witness
  generalize he : gen (isOpp n i) (localPat n i j)=g at *
  cases g
  simp [localPat,fromBits_left,fromBits_right] at h
  simp
  refine ⟨h.1.symm,h.2.symm,?_,?_,?_,?_⟩ <;> rw [he]

theorem witness_in (n : Nat) (j : Fin 4) : InCycle n (witness n j) := by
  intro i hi
  exact ⟨localPat n i j,by rw [restrict_witness]; exact six_le_refl _⟩

theorem colorFin_next (n i : Nat) (hn : 2≤n) (hi : i<n) :
    colorFin n i≠colorFin n (next n i) := by
  intro he
  have hv := congrArg Fin.val he
  change cycleColor n i=cycleColor n (next n i) at hv
  by_cases hh : i+1=n
  · have hi' : i=n-1 := by omega
    rw [next,ite_eq_left hh,hi'] at hv
    exact color_wrap n hn hv
  · rw [next,ite_eq_right hh] at hv
    exact color_neighbors n i (by omega) hv

theorem cycle_four (n : Nat) (hn : 2≤n) :
    CyclePower n 4 (CycleMono.ones.scale 2) := by
  refine ⟨[witness n 0,witness n 1,witness n 2,witness n 3],rfl,?_,?_⟩
  · intro u hu
    simp at hu
    rcases hu with rfl | rfl | rfl | rfl <;> exact witness_in _ _
  · intro i hi
    have hc := colorFin_next n i hn hi
    have hh := orthogonal_gadget_budget (isOpp n i) (colorFin n i) (colorFin n (next n i)) hc
    simp [cycleSum,restrict_add,restrict_zero,restrict_twos,restrict_witness]
    simpa [patList,literalProd,localPat] using hh

theorem literal_cycle_counterexample (n : Nat) (hn : 2≤n) :
    CyclePower n (2*2) (CycleMono.ones.scale 2) ∧ ¬ CyclePower n 2 CycleMono.ones :=
  ⟨cycle_four n hn,cycle_not_two n hn⟩

#print axioms local_relation
#print axioms cycle_not_two
#print axioms restrict_witness
#print axioms cycle_four
#print axioms literal_cycle_counterexample

end OverlapForest58

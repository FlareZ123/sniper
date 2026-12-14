import Std

set_option warningAsError true

namespace TrackTrie1

/-- Integer-scaled excess over the unordered-pair baseline. -/
def excess (m a : Int) : Int :=
  if a <= m then a*(a-1) else (3*m-1)*a-2*m*m

/-- Node contribution: each visit can target at most m later visits in
    the opposite branch at its unique run endpoint. -/
def node (m b c : Int) : Int := b*min c m + c*min b m

/-- A binary split preserves the piecewise potential. -/
theorem excessSplit (m b c : Int) (_hm : 1<=m) (hb : 0<=b) (hc : 0<=c) :
    excess m b + excess m c + 2*(node m b c-b*c) <= excess m (b+c) := by
  by_cases hbc : b+c<=m
  · have hb' : b<=m := by omega
    have hc' : c<=m := by omega
    simp only [excess, ite_eq_left hbc, ite_eq_left hb', ite_eq_left hc', node, Int.min_eq_left hb', Int.min_eq_left hc']
    grind
  · by_cases hb' : b<=m
    · by_cases hc' : c<=m
      · simp only [excess, ite_eq_right hbc, ite_eq_left hb', ite_eq_left hc', node, Int.min_eq_left hb', Int.min_eq_left hc']
        have h := Int.mul_nonneg (show b+c-m>=0 by omega) (show 2*m-(b+c)>=0 by omega)
        have he : (3*m-1)*(b+c)-2*m*m-(b*(b-1)+c*(c-1)+2*(b*c+c*b-b*c)) = (b+c-m)*(2*m-(b+c)) := by grind
        omega
      · have hm' : m<=c := by omega
        simp only [excess, ite_eq_right hbc, ite_eq_left hb', ite_eq_right hc', node, Int.min_eq_left hb', Int.min_eq_right hm']
        have h := Int.mul_nonneg hb (show m-b>=0 by omega)
        have he : (3*m-1)*(b+c)-2*m*m-(b*(b-1)+((3*m-1)*c-2*m*m)+2*(b*m+c*b-b*c)) = b*(m-b) := by grind
        omega
    · by_cases hc' : c<=m
      · have hm' : m<=b := by omega
        simp only [excess, ite_eq_right hbc, ite_eq_right hb', ite_eq_left hc', node, Int.min_eq_left hc', Int.min_eq_right hm']
        have h := Int.mul_nonneg hc (show m-c>=0 by omega)
        have he : (3*m-1)*(b+c)-2*m*m-(((3*m-1)*b-2*m*m)+c*(c-1)+2*(b*c+c*m-b*c)) = c*(m-c) := by grind
        omega
      · have hmb : m<=b := by omega
        have hmc : m<=c := by omega
        simp only [excess, ite_eq_right hbc, ite_eq_right hb', ite_eq_right hc', node, Int.min_eq_right hmb, Int.min_eq_right hmc]
        have h := Int.mul_nonneg (show b-m>=0 by omega) (show c-m>=0 by omega)
        have he : (3*m-1)*(b+c)-2*m*m-(((3*m-1)*b-2*m*m)+((3*m-1)*c-2*m*m)+2*(b*m+c*m-b*c)) = 2*((b-m)*(c-m)) := by grind
        omega

inductive Trie where
  | leaf (a : Nat)
  | fork (left right : Trie)

def mass : Trie -> Int
  | .leaf a => a
  | .fork l r => mass l+mass r

def capacity (m : Int) : Trie -> Int
  | .leaf _ => 0
  | .fork l r => capacity m l+capacity m r+node m (mass l) (mass r)

theorem massNonneg (t : Trie) : 0<=mass t := by
  induction t with
  | leaf a => simp [mass]
  | fork l r hl hr => simp only [mass]; omega

/-- Potential theorem for every finite weighted binary trie. -/
theorem triePotential (m : Int) (hm : 1<=m) (t : Trie) :
    2*capacity m t-mass t*(mass t-1)<=excess m (mass t) := by
  induction t with
  | leaf a =>
    simp only [capacity, mass]
    have ha : 0<=(a:Int) := by omega
    by_cases h : (a:Int)<=m
    · simp only [excess, ite_eq_left h]
      have hn : 0<=(a:Int)*((a:Int)-1) := by
        by_cases hz : a=0
        · subst a; decide
        · exact Int.mul_nonneg ha (by omega)
      omega
    · simp only [excess, ite_eq_right h]
      have h1 := Int.mul_nonneg (show (a:Int)-m>=0 by omega) (show (a:Int)+4*m-2>=0 by omega)
      have h2 := Int.mul_nonneg (show m>=0 by omega) (show 2*m-2>=0 by omega)
      have he : (3*m-1)*(a:Int)-2*m*m+(a:Int)*((a:Int)-1) = ((a:Int)-m)*((a:Int)+4*m-2)+m*(2*m-2) := by grind
      omega
  | fork l r hl hr =>
    simp only [capacity, mass]
    have h := excessSplit m (mass l) (mass r) hm (massNonneg l) (massNonneg r)
    have he : 2*(capacity m l+capacity m r+node m (mass l) (mass r))-
        (mass l+mass r)*(mass l+mass r-1) =
        (2*capacity m l-mass l*(mass l-1))+(2*capacity m r-mass r*(mass r-1))+
        2*(node m (mass l) (mass r)-mass l*mass r) := by grind
    omega

theorem excessLinear (m a : Int) (hm : 1<=m) (ha : 0<=a) : excess m a <= (3*m-1)*a := by
  by_cases h : a<=m
  · simp only [excess, ite_eq_left h]
    have hp := Int.mul_nonneg ha (show 3*m-a>=0 by omega)
    have he : (3*m-1)*a-a*(a-1)=a*(3*m-a) := by grind
    omega
  · simp only [excess, ite_eq_right h]
    have h2 := Int.mul_nonneg (show 0<=2*m by omega) (show 0<=m by omega)
    omega

/-- Uniform per-angle cap, without needing bounded trie depth. -/
theorem trieLinear (m : Int) (hm : 1<=m) (t : Trie) :
    2*capacity m t <= mass t*(mass t-1)+(3*m-1)*mass t := by
  have h := triePotential m hm t
  have h2 := excessLinear m (mass t) hm (massNonneg t)
  omega

/-- Aggregate pair bound: lower second moment and trie capacity, after
    clearing denominators and cancelling the positive total visit count. -/
theorem quadratic (r k m U P : Int) (hu : U>0)
    (hl : (r*r-5*r+6)*U <= 14*P)
    (hh : 2*P <= (k+3*m-2)*U) :
    7*k >= r*r-5*r+20-21*m := by
  by_cases hg : 7*k >= r*r-5*r+20-21*m
  · exact hg
  · have h := Int.mul_neg_of_neg_of_pos (show 7*k-(r*r-5*r+20-21*m)<0 by omega) hu
    have he : (7*k-(r*r-5*r+20-21*m))*U = 7*((k+3*m-2)*U)-(r*r-5*r+6)*U := by grind
    have h7 : 14*P<=7*((k+3*m-2)*U) := by omega
    omega

/-- Closed uniform bound using m <= (r-1)/5. -/
theorem quadraticUniform (r k m : Int) (h : 7*k>=r*r-5*r+20-21*m) (hm : 5*m<=r-1) :
    35*k>=5*r*r-46*r+121 := by
  have he : 5*r*r=5*(r*r) := by grind
  omega

/-- Exact cap table for m=1, masses 0..15, depth 0..4.
    Recurrence proof below checks every bounded binary split, including unary. -/
def table : Nat -> Nat -> Nat
  | 0, _ => 0
  | 1, a => if a<=1 then 0 else a
  | 2, a => ([0,0,2,5,8,10,12,14,16,18,20,22,24,26,28,30] : List Nat)[a]!
  | 3, a => ([0,0,2,5,9,13,16,20,24,27,30,33,36,39,42,45] : List Nat)[a]!
  | 4, a => ([0,0,2,5,9,14,19,23,28,33,37,41,45,50,54,59] : List Nat)[a]!
  | _, _ => 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem tableStep : ∀ a b : Fin 16, ∀ d : Fin 4, a.val+b.val<=15 ->
    table d.val a.val+table d.val b.val+
      (if a.val=0 ∨ b.val=0 then 0 else a.val+b.val) <= table (d.val+1) (a.val+b.val) := by decide

/-- Height-bounded trie table applies even when leaves have multiplicity. -/
def massNat : Trie -> Nat
  | .leaf a => a
  | .fork l r => massNat l+massNat r

def height : Trie -> Nat
  | .leaf _ => 0
  | .fork l r => max (height l) (height r)+1

theorem massCast (t : Trie) : mass t=(massNat t : Int) := by
  induction t with
  | leaf a => rfl
  | fork l r hl hr => simp [mass,massNat,hl,hr]

theorem nodeOne (b c : Nat) : node 1 (b:Int) (c:Int) =
    ((if b=0 ∨ c=0 then 0 else b+c : Nat) : Int) := by
  unfold node
  by_cases hb : b=0
  · subst b; simp [Int.min_eq_left (show (0:Int)<=1 by decide)]
  · by_cases hc : c=0
    · subst c; simp [Int.min_eq_left (show (0:Int)<=1 by decide)]
    · have h1 : (1:Int)<=b := by omega
      have h2 : (1:Int)<=c := by omega
      simp [Int.min_eq_right h1,Int.min_eq_right h2,hb,hc]

theorem trieTable (t : Trie) (d : Nat) (hd : d<=4) (ht : height t<=d) (ha : massNat t<=15) :
    capacity 1 t <= (table d (massNat t) : Int) := by
  induction t generalizing d with
  | leaf a => simp [capacity]
  | fork l r hl hr =>
    simp only [height,massNat] at ht ha
    have hlh : height l<=d-1 := by omega
    have hrh : height r<=d-1 := by omega
    have hld := hl (d-1) (by omega) hlh (by omega)
    have hrd := hr (d-1) (by omega) hrh (by omega)
    have hs := tableStep ⟨massNat l,by omega⟩ ⟨massNat r,by omega⟩ ⟨d-1,by omega⟩ ha
    simp only at hs
    simp only [capacity,massNat,massCast,nodeOne]
    have he : d-1+1=d := by omega
    rw [he] at hs
    omega

/-- Necessary lower bound for T_i from W<=C+paircap and W<=2C.
    Setting b_i=a is favorable for both inequalities. -/
def need (r q a : Nat) : Nat :=
  max ((r-1)*a-q-table (r-5) a) (((r+1)*a+1)/2-q-2*a)

def commonParity (a b c : Nat) : Prop := a%2=b%2 ∧ b%2=c%2

instance (a b c : Nat) : Decidable (commonParity a b c) := inferInstanceAs (Decidable (_ ∧ _))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r8k8 : ∀ a b c : Fin 9, commonParity a.val b.val c.val ->
    let q := a.val+b.val+c.val
    8<=q -> need 8 q a.val+need 8 q b.val+need 8 q c.val<=16 -> False := by decide

/-- At L=21 all run counts are three. Hence C_i<=W and T_i<=8a-q.
    These conditions, the depth-4 table and parity exclude any q>=k. -/
def admissible9 (k a b c : Nat) : Prop :=
  let q := a+b+c
  1<=a ∧ 1<=b ∧ 1<=c ∧ a<=k ∧ b<=k ∧ c<=k ∧ commonParity a b c ∧ k<=q ∧
  q<=8*a ∧ q<=8*b ∧ q<=8*c ∧
  need 9 q a<=min (8*a-q) (2*k-2) ∧
  need 9 q b<=min (8*b-q) (2*k-2) ∧
  need 9 q c<=min (8*c-q) (2*k-2) ∧
  need 9 q a+need 9 q b+need 9 q c<=2*k ∧
  2*k<=min (8*a-q) (2*k-2)+min (8*b-q) (2*k-2)+min (8*c-q) (2*k-2)

instance (k a b c : Nat) : Decidable (admissible9 k a b c) := by unfold admissible9; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r9k9 : ∀ a b c : Fin 10, ¬admissible9 9 a.val b.val c.val := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r9k12 : ∀ a b c : Fin 13, ¬admissible9 12 a.val b.val c.val := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r9k13 : ∀ a b c : Fin 14, ¬admissible9 13 a.val b.val c.val := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r9k15 : ∀ a b c : Fin 16, ¬admissible9 15 a.val b.val c.val := by decide

/-- The pair formula for an F2 cycle: exactly 4u of the L positions
    have coverage w-1 and the other positions have coverage w. -/
theorem pairMoment (L u w : Int) (hw : 2*w=u+1) :
    4*((L-4*u)*w*(w-1)+4*u*(w-1)*(w-2)) = (L-16)*u*u+16*u-L := by
  have hu : u=2*w-1 := by omega
  subst u
  grind

/-- The lower bound from both local capacity inequalities. -/
theorem needBound (r q a b T C W : Nat) (hr : r=8 ∨ r=9)
    (hb : b<=a) (hC : C=q+2*b+T) (hW : W=r*a+b)
    (hp : W<=C+table (r-5) a) (h2 : W<=2*C) : need r q a<=T := by
  unfold need
  apply Nat.max_le.mpr
  constructor
  · rcases hr with h|h <;> subst r <;> omega
  · rcases hr with h|h <;> subst r <;> omega

/-- A115's necessary scalar conditions, using natural arithmetic. -/
def scalar (r k d : Nat) : Prop :=
  let S := 3*2^(r-1)
  let n := 4*S-2-2*(d+k)
  let g := 2*r+1
  let L := g+2
  let E := g+3
  1<=k ∧ k<=S/8 ∧ k+1<=d ∧ (d+2*k)%3=0 ∧
  2*d+4*k+max (2*k) E<=S ∧
  (n*(S/2-k))%g=0 ∧ (n*(d-k))%g=0 ∧
  (7*n*k)%L=0 ∧ (n*(d+5*k))%L=0 ∧ (n*(3*S/2+4*(d+k)))%E=0

instance (r k d : Nat) : Decidable (scalar r k d) := by unfold scalar; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem r8small : ∀ d : Fin 193, ∀ k : Fin 11, 9<=k.val -> ¬scalar 8 k.val d.val := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem r9small : ∀ d : Fin 385, ¬scalar 9 8 d.val ∧ ¬scalar 9 10 d.val := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem r11small : ∀ d : Fin 1537, ¬scalar 11 10 d.val := by decide

/-- Exact enumeration of the bounded scalar candidates for r=9. -/
def r9pairs : List (Nat×Nat) := (List.range 97).flatMap (fun k =>
  (List.range 385).filterMap (fun d =>
    if 8<=k ∧ 2*k<=d ∧ scalar 9 k d then some (k,d) else none))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem r9scalar : r9pairs = [(9,63),(12,60),(13,40),(15,57),(18,54),(19,262),(21,51),(24,48),(40,241)] := by decide

#print axioms excessSplit
#print axioms triePotential
#print axioms trieLinear
#print axioms quadratic
#print axioms quadraticUniform
#print axioms tableStep
#print axioms trieTable
#print axioms r8k8
#print axioms r9k9
#print axioms r9k12
#print axioms r9k13
#print axioms r9k15
#print axioms pairMoment
#print axioms needBound
#print axioms r8small
#print axioms r9small
#print axioms r11small
#print axioms r9scalar

end TrackTrie1

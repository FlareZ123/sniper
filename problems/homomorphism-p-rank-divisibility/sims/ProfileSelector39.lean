import Std
set_option warningAsError true
namespace Profile39

-- All ratio algebra is over the actual rational numbers, not a formal field
-- supplied by the user. Group/cardinality bridges are in the manuscript.
theorem ratio_product (a b c d : Rat) (hb : b ≠ 0) (hd : d ≠ 0) :
    (a*c)/(b*d) = (a/b)*(c/d) := by
  grind

theorem ratio_selector (a b c d x y : Rat) (hb : b ≠ 0) (hd : d ≠ 0)
    (hy : y ≠ 0) :
    (x*(a*d+b*c))/(y*b*d) = (x/y)*(a/b+c/d) := by
  grind

def linearProduct (cs : List Int) (x : Rat) : Rat :=
  (cs.map (fun (c : Int) => 1-(c : Rat)*x)).prod

-- Positive-coefficient polynomial after removing the common zero state:
-- expanded m (u::us) = u + expanded + m*u*expanded.
def expanded (m : Rat) : List Rat → Rat
  | [] => 0
  | u::us => u + expanded m us + m*u*expanded m us

theorem positive_expansion (m : Rat) (us : List Rat) :
    1+m*expanded m us = (us.map (fun u => 1+m*u)).prod := by
  induction us with
  | nil => simp [expanded] <;> grind
  | cons u us ih =>
    simp only [expanded, List.map_cons, List.prod_cons]
    rw [← ih]
    grind

theorem negative_limit_algebra (m z E : Rat)
    (h : 1+m*z=E) :
    m*z = E-1 := by grind

def reciprocalExpr (cs : List Int) (x : Rat) : Rat :=
  match cs with
  | [] => 0
  | c::cs => (c : Rat)+(1-(c : Rat)*x)*reciprocalExpr cs x

theorem reciprocal_identity (cs : List Int) (x : Rat) :
    x*reciprocalExpr cs x = 1-linearProduct cs x := by
  induction cs with
  | nil => simp [reciprocalExpr, linearProduct] <;> grind
  | cons c cs ih =>
    simp only [reciprocalExpr, linearProduct, List.map_cons, List.prod_cons] at ih ⊢
    grind

theorem product_root (cs : List Int) (x : Rat) (c : Int)
    (hc : c ∈ cs) (hx : (c : Rat)*x=1) :
    linearProduct cs x=0 := by
  induction cs with
  | nil => simp at hc
  | cons b bs ih =>
    rcases List.mem_cons.mp hc with he | hm
    · subst b
      simp [linearProduct, hx] <;> grind
    · have h := ih hm
      simp [linearProduct] at h ⊢
      rw [h] <;> grind

theorem reciprocal_at_root (cs : List Int) (x : Rat) (c : Int)
    (hc : c ∈ cs) (hx : (c : Rat)*x=1) :
    x*reciprocalExpr cs x=1 := by
  rw [reciprocal_identity, product_root cs x c hc hx]
  grind

abbrev Poly := List (Int × Nat)
def evalPoly (P : Poly) (x : Rat) : Rat :=
  (P.map (fun m => (m.1 : Rat)*x^m.2)).sum

theorem eval_append (P Q : Poly) (x : Rat) :
    evalPoly (P++Q) x = evalPoly P x+evalPoly Q x := by
  simp [evalPoly, List.map_append, List.sum_append]

def negShift (c : Int) (P : Poly) : Poly :=
  P.map (fun m => (-c*m.1,m.2+1))

theorem eval_negShift (c : Int) (P : Poly) (x : Rat) :
    evalPoly (negShift c P) x = -(c : Rat)*x*evalPoly P x := by
  induction P with
  | nil => simp [negShift, evalPoly]
  | cons m ms ih =>
    rcases m with ⟨b,k⟩
    simp [negShift, evalPoly, List.map_cons, List.sum_cons, Rat.pow_succ] at ih ⊢
    grind

def reciprocalPoly (cs : List Int) : Poly :=
  match cs with
  | [] => []
  | c::cs => [(c,0)] ++ reciprocalPoly cs ++ negShift c (reciprocalPoly cs)

theorem eval_reciprocalPoly (cs : List Int) (x : Rat) :
    evalPoly (reciprocalPoly cs) x = reciprocalExpr cs x := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [reciprocalPoly, eval_append, eval_negShift, ih, reciprocalExpr]
    have h : evalPoly [(c,0)] x = (c : Rat)  := by simp [evalPoly] <;> grind
    rw [h]
    grind

theorem rat_pow_add (x : Rat) (a b : Nat) :
    x^(a+b)=x^a*x^b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [show a+(b+1)=a+b+1 by omega, Rat.pow_succ, Rat.pow_succ, ih]
    grind

def monMul (m : Int × Nat) (P : Poly) : Poly :=
  P.map (fun n => (m.1*n.1,m.2+n.2))

theorem eval_monMul (m : Int × Nat) (P : Poly) (x : Rat) :
    evalPoly (monMul m P) x = ((m.1 : Rat)*x^m.2)*evalPoly P x := by
  induction P with
  | nil => simp [monMul, evalPoly]
  | cons n ns ih =>
    simp [monMul, evalPoly, List.map_cons, List.sum_cons, rat_pow_add] at ih ⊢
    grind

def mulPoly (P Q : Poly) : Poly :=
  match P with
  | [] => []
  | m::ms => monMul m Q ++ mulPoly ms Q

theorem eval_mulPoly (P Q : Poly) (x : Rat) :
    evalPoly (mulPoly P Q) x = evalPoly P x*evalPoly Q x := by
  induction P with
  | nil => simp [mulPoly, evalPoly]
  | cons m ms ih =>
    simp only [mulPoly, eval_append, eval_monMul, ih]
    have h : evalPoly (m::ms) x = (m.1 : Rat)*x^m.2+evalPoly ms x := by
      simp [evalPoly]
    rw [h]
    grind

def powPoly (P : Poly) : Nat → Poly
  | 0 => [(1,0)]
  | t+1 => mulPoly (powPoly P t) P

theorem eval_powPoly (P : Poly) (t : Nat) (x : Rat) :
    evalPoly (powPoly P t) x = (evalPoly P x)^t := by
  induction t with
  | zero => simp [powPoly, evalPoly] <;> grind
  | succ t ih => rw [powPoly, eval_mulPoly, ih, Rat.pow_succ]

theorem inverse_power (x y : Rat) (h : x*y=1) (t : Nat) :
    x*(x^t*y^(t+1))=1 := by
  induction t with
  | zero => simpa using h
  | succ t ih =>
    rw [Rat.pow_succ x, Rat.pow_succ y (t+1)]
    grind

-- Expanded integer-coefficient polynomial giving the reciprocal at every
-- specified root, with an arbitrary forced positive power of x.
theorem padded_reciprocal_poly (cs : List Int) (t : Nat) (x : Rat) (c : Int)
    (hc : c ∈ cs) (hx : (c : Rat)*x=1) :
    x*(x^t*evalPoly (powPoly (reciprocalPoly cs) (t+1)) x)=1 := by
  rw [eval_powPoly, eval_reciprocalPoly]
  exact inverse_power x _ (reciprocal_at_root cs x c hc hx) t

inductive SumTree where
  | leaf : Rat → SumTree
  | node : SumTree → SumTree → SumTree

def height : SumTree → Nat
  | .leaf _ => 0
  | .node a b => max (height a) (height b)+1

def sumLeaves : SumTree → Rat
  | .leaf y => y
  | .node a b => sumLeaves a+sumLeaves b

def evalPadded (x : Rat) (D : Nat) : SumTree → Rat
  | .leaf y => x^D*y
  | .node a b => x*(evalPadded x (D-1) a+evalPadded x (D-1) b)

theorem selector_tree (x : Rat) (D : Nat) (tree : SumTree)
    (h : height tree ≤ D) :
    evalPadded x D tree = x^D*sumLeaves tree := by
  induction tree generalizing D with
  | leaf y => rfl
  | node a b ia ib =>
    have hh : max (height a) (height b)+1 ≤ D := h
    have ha : height a ≤ D-1 := by omega
    have hb : height b ≤ D-1 := by omega
    have he : D = D-1+1 := by omega
    simp only [evalPadded, sumLeaves, ia _ ha, ib _ hb]
    have hp : x^D=x^(D-1)*x := by
      calc
        x^D = x^(D-1+1) := congrArg (fun n : Nat => x^n) he
        _ = x^(D-1)*x := Rat.pow_succ _ _
    rw [hp]
    grind

def chartProd (q : Rat) : Nat → Rat
  | 0 => 1
  | d+1 => chartProd q d*(1+q^(2^d))

theorem chart_carry (q : Rat) (d : Nat) :
    1+(q-1)*chartProd q d = q^(2^d) := by
  induction d with
  | zero => simp [chartProd]; grind
  | succ d ih =>
    simp only [chartProd, Nat.pow_succ 2, Nat.mul_two, rat_pow_add]
    grind

theorem final_cancellation (m : Rat) (R E : Rat)
    (h : R+1/m=E) (hm : m ≠ 0) :
    1+m*R=m*E := by
  have hh : 1/m*m=1 := by rw [Rat.div_mul_cancel hm]
  grind


theorem power_mul_one (x y : Rat) (h : x*y=1) (n : Nat) :
    x^n*y^n=1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    grind

theorem general_padded_reciprocal_poly (cs : List Int) (t D : Nat)
    (x : Rat) (c : Int) (hc : c ∈ cs) (hx : (c : Rat)*x=1) :
    x^D*(x^t*evalPoly (powPoly (reciprocalPoly cs) (t+D)) x)=1 := by
  rw [eval_powPoly, eval_reciprocalPoly]
  have h := power_mul_one x (reciprocalExpr cs x)
    (reciprocal_at_root cs x c hc hx) (t+D)
  rw [rat_pow_add] at h
  grind

theorem signed_circuit (x Ppos Pneg N : Rat) (t D : Nat)
    (ht : D ≤ t) :
    x^(t-D)*(x^D*Ppos+N*Pneg) =
      x^t*(Ppos-Pneg)+x^(t-D)*(N+x^D)*Pneg := by
  have he : t-D+D=t := by omega
  have hp : x^(t-D)*x^D=x^t := by rw [← rat_pow_add, he]
  grind

theorem final_error (G R X E F : Rat) (D : Nat) (m : Rat)
    (_hm : m ≠ 0) (hG : G + X^D/m=E) (hR : X^D*R=1+F) :
    G*R+1/m=E*R-F/m := by
  grind
#print axioms ratio_product
#print axioms ratio_selector
#print axioms positive_expansion
#print axioms negative_limit_algebra
#print axioms reciprocal_identity
#print axioms product_root
#print axioms reciprocal_at_root
#print axioms eval_append
#print axioms eval_negShift
#print axioms eval_reciprocalPoly
#print axioms rat_pow_add
#print axioms eval_monMul
#print axioms eval_mulPoly
#print axioms eval_powPoly
#print axioms inverse_power
#print axioms padded_reciprocal_poly
#print axioms selector_tree
#print axioms chart_carry
#print axioms final_cancellation
#print axioms power_mul_one
#print axioms general_padded_reciprocal_poly
#print axioms signed_circuit
#print axioms final_error
end Profile39

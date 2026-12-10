import Std
set_option autoImplicit false
set_option linter.unusedVariables false
namespace Q1A8
def sumR {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

theorem sumR_add {α : Type} (l : List α) (f g : α → Rat) :
    sumR l (fun x => f x + g x) = sumR l f + sumR l g := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons] at *
    grind

theorem sumR_sub {α : Type} (l : List α) (f g : α → Rat) :
    sumR l (fun x => f x - g x) = sumR l f - sumR l g := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons] at *
    grind

theorem sumR_mul {α : Type} (l : List α) (c : Rat) (f : α → Rat) :
    sumR l (fun x => c * f x) = c * sumR l f := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons] at *
    grind

theorem sumR_const {α : Type} (l : List α) (c : Rat) :
    sumR l (fun _ => c) = (l.length : Rat) * c := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons, List.length_cons] at *
    grind

def delta {α : Type} [DecidableEq α] (a b : α) : Rat := if a = b then 1 else 0

theorem sumR_delta {α : Type} [DecidableEq α] (l : List α) (a : α)
    (h : l.Nodup) : sumR l (delta a) = if a ∈ l then 1 else 0 := by
  induction l with
  | nil => simp [sumR]
  | cons b l ih =>
    have hh := List.nodup_cons.mp h
    simp only [sumR, List.map_cons, List.sum_cons] at *
    rw [ih hh.2]
    by_cases hab : a = b
    · subst b
      simp [delta, hh.1] <;> grind
    · simp [delta, hab, List.mem_cons] <;> grind

theorem sumR_fin_delta {t : Nat} (a : Fin t) :
    sumR (List.finRange t) (delta a) = 1 := by
  rw [sumR_delta _ _ (List.nodup_finRange t)]
  simp [List.mem_finRange]

theorem sumR_fin_const (t : Nat) (c : Rat) :
    sumR (List.finRange t) (fun _ => c) = (t : Rat)*c := by
  rw [sumR_const, List.length_finRange]


def lap {α : Type} (nbr : α → List α) (P : α → Rat) (v : α) : Rat :=
    sumR (nbr v) (fun u => P v - P u)

def cloneLap {α : Type} {t : Nat} (nbr : α → List α) (Q : α → Fin t → Rat)
    (v : α) (k : Fin t) : Rat :=
    sumR (nbr v) (fun u => sumR (List.finRange t) (fun l => Q v k - Q u l))

def clonePotential {α : Type} [DecidableEq α] {t : Nat}
    (d : Nat) (P : α → Rat) (i j : α) (a b : Fin t)
    (v : α) (k : Fin t) : Rat :=
    P v / ((t : Rat) * (t : Rat)) +
      (delta i v * (delta a k - 1/(t : Rat)) -
       delta j v * (delta b k - 1/(t : Rat))) / ((t : Rat)*(d : Rat))

theorem clonePotential_sum {α : Type} [DecidableEq α] {t : Nat}
    (d : Nat) (P : α → Rat) (i j : α) (a b : Fin t) (v : α)
    (ht : (t : Rat) ≠ 0) :
    sumR (List.finRange t) (clonePotential d P i j a b v) = P v / (t : Rat) := by
  unfold clonePotential
  have hsplit : (fun k : Fin t =>
    P v / ((t : Rat)*(t : Rat)) +
      (delta i v * (delta a k - 1/(t : Rat)) -
       delta j v * (delta b k - 1/(t : Rat))) / ((t : Rat)*(d : Rat))) =
    (fun k : Fin t => P v / ((t : Rat)*(t : Rat)) +
      (1/((t : Rat)*(d : Rat))) *
       (delta i v * (delta a k - 1/(t : Rat)) -
        delta j v * (delta b k - 1/(t : Rat)))) := by
    funext k
    grind
  rw [hsplit, sumR_add, sumR_fin_const, sumR_mul, sumR_sub, sumR_mul, sumR_mul,
    sumR_sub, sumR_sub, sumR_fin_delta, sumR_fin_delta, sumR_fin_const]
  grind

theorem cloneLap_formula {α : Type} {t : Nat} (nbr : α → List α)
    (Q : α → Fin t → Rat) (v : α) (k : Fin t) :
    cloneLap nbr Q v k =
      ((nbr v).length : Rat) * ((t : Rat) * Q v k) -
       sumR (nbr v) (fun u => sumR (List.finRange t) (Q u)) := by
  unfold cloneLap
  have e : (fun u => sumR (List.finRange t) (fun l => Q v k - Q u l)) =
      (fun u => (t : Rat) * Q v k - sumR (List.finRange t) (Q u)) := by
    funext u
    rw [sumR_sub, sumR_fin_const]
  rw [e, sumR_sub, sumR_const]


theorem cloneLap_scalar (t d p s a b c e : Rat)
    (ht : t ≠ 0) (hd : d ≠ 0) (h : d*p-s = a-b) :
    d * (t * (p/(t*t)+(a*(c-1/t)-b*(e-1/t))/(t*d))) - (1/t)*s =
      a*c-b*e := by
  have hs : s = d*p-a+b := by grind
  rw [hs]
  grind

theorem transfer_scalar (t d m ell : Rat)
    (ht : t ≠ 0) (hd : d ≠ 0) (hm : m ≠ 0) :
    (2/d-ell/m+(t-1)*(2/d))/(t*t) =
      2/(t*d)-ell/(t*t*m) := by grind

theorem clonePotential_solves {α : Type} [DecidableEq α] {t : Nat}
    (nbr : α → List α) (d : Nat) (P : α → Rat) (i j : α) (a b : Fin t)
    (hdreg : ∀ v, (nbr v).length = d)
    (hP : ∀ v, lap nbr P v = delta i v - delta j v)
    (ht : (t : Rat) ≠ 0) (hd : (d : Rat) ≠ 0)
    (v : α) (k : Fin t) :
    cloneLap nbr (clonePotential d P i j a b) v k =
      delta i v * delta a k - delta j v * delta b k := by
  rw [cloneLap_formula, hdreg]
  have e : (fun u => sumR (List.finRange t) (clonePotential d P i j a b u)) =
      (fun u => (1/(t : Rat)) * P u) := by
    funext u
    rw [clonePotential_sum d P i j a b u ht]
    grind
  rw [e, sumR_mul]
  have hv := hP v
  unfold lap at hv
  rw [sumR_sub, sumR_const, hdreg] at hv
  unfold clonePotential
  exact cloneLap_scalar (t : Rat) (d : Rat) (P v) (sumR (nbr v) P) (delta i v) (delta j v) (delta a k) (delta b k) ht hd hv

theorem clonePotential_drop {α : Type} [DecidableEq α] {t : Nat}
    (d : Nat) (P : α → Rat) (i j : α) (a b : Fin t)
    (hij : i ≠ j) (ht : (t : Rat) ≠ 0) (hd : (d : Rat) ≠ 0) :
    clonePotential d P i j a b i a - clonePotential d P i j a b j b =
      ((P i-P j) + ((t : Rat)-1)*(2/(d : Rat)))/((t : Rat)*(t : Rat)) := by
  simp [clonePotential, delta, hij, Ne.symm hij]
  grind

theorem subdivision_blowup_transfer {α : Type} [DecidableEq α] {t : Nat}
    (d : Nat) (P : α → Rat) (i j : α) (a b : Fin t) (m ell : Rat)
    (hij : i ≠ j) (ht : (t : Rat) ≠ 0) (hd : (d : Rat) ≠ 0)
    (hm : m ≠ 0) (h : P i-P j = 2/(d : Rat)-ell/m) :
    clonePotential d P i j a b i a - clonePotential d P i j a b j b =
      2/((t : Rat)*(d : Rat))-ell/((t : Rat)*(t : Rat)*m) := by
  rw [clonePotential_drop d P i j a b hij ht hd, h]
  exact transfer_scalar (t : Rat) (d : Rat) m ell ht hd hm


def prismNbr (v : Fin 6) : List (Fin 6) :=
  (List.finRange 6).filter (fun u =>
    u != v && (u.val / 3 == v.val / 3 || u.val % 3 == v.val % 3))

def prismGreen (u v : Fin 6) : Rat :=
  if u = v then 47/180 else
  if u.val / 3 = v.val / 3 then -1/180 else
  if u.val % 3 = v.val % 3 then -7/180 else -19/180

def prismPotential (i j v : Fin 6) : Rat := prismGreen v i - prismGreen v j

def prismLength (i j : Fin 6) : Rat := if i.val / 3 = j.val / 3 then 2 else 1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prism_reg : ∀ v : Fin 6, (prismNbr v).length = 3 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prism_solve : ∀ i j v : Fin 6, lap prismNbr (prismPotential i j) v =
    delta i v - delta j v := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prism_edge_drop : ∀ i j : Fin 6, j ∈ prismNbr i →
    prismPotential i j i - prismPotential i j j = 2/3-prismLength i j/15 := by decide +kernel

theorem prism_no_self : ∀ i j : Fin 6, j ∈ prismNbr i → i ≠ j := by decide

theorem prism_blowup_solve {t : Nat} (i j : Fin 6) (a b : Fin t)
    (ht : (t : Rat) ≠ 0) (v : Fin 6) (k : Fin t) :
    cloneLap prismNbr (clonePotential 3 (prismPotential i j) i j a b) v k =
      delta i v * delta a k - delta j v * delta b k := by
  apply clonePotential_solves prismNbr 3 (prismPotential i j) i j a b prism_reg (prism_solve i j) ht
  decide

theorem prism_blowup_edge_drop {t : Nat} (i j : Fin 6) (a b : Fin t)
    (ht : (t : Rat) ≠ 0) (he : j ∈ prismNbr i) :
    clonePotential 3 (prismPotential i j) i j a b i a -
      clonePotential 3 (prismPotential i j) i j a b j b =
      2/((t : Rat)*3)-prismLength i j/((t : Rat)*(t : Rat)*15) := by
  apply subdivision_blowup_transfer 3 (prismPotential i j) i j a b 15 (prismLength i j)
    (prism_no_self i j he) ht
  · decide
  · decide
  · exact prism_edge_drop i j he

theorem resistance_gradient (a b : Rat) :
    (1-a-b)*(a-b) = (a-a*a)-(b-b*b) := by grind

theorem series_equal_resistance (r s m p : Rat)
    (hr : r ≠ 0) (hs : s ≠ 0) (hm : m ≠ 0)
    (h1 : p*r = r+1/m) (h2 : p*s = s+1/m) : r = s := by grind

theorem half_series_transfer (d m p : Rat)
    (hd : d ≠ 0) (hm : m ≠ 0) (h : p = 2/d-2/m) :
    (1+p)/2 = 1/2+1/d-1/m := by grind

theorem direct_series_transfer (x y m p : Rat)
    (h : 1-p = 1-x-y+1/m) : p=x+y-1/m := by grind

theorem weighted_series_bridge (r s m p : Rat)
    (hr : r ≠ 0) (hs : s ≠ 0) (hm : m ≠ 0) (hrs : r+s ≠ 0)
    (h1 : (r/(r+s))*(1-p)=r+1/m)
    (h2 : (s/(r+s))*(1-p)=s+1/m) :
    r=s ∧ 1-p=(r+s)+2/m := by
  constructor
  · exact series_equal_resistance r s m ((1-p)/(r+s)) hr hs hm (by grind) (by grind)
  · grind

#print axioms clonePotential_solves
#print axioms clonePotential_drop
#print axioms subdivision_blowup_transfer
#print axioms prism_reg
#print axioms prism_solve
#print axioms prism_edge_drop
#print axioms prism_blowup_solve
#print axioms prism_blowup_edge_drop
#print axioms resistance_gradient
#print axioms series_equal_resistance
#print axioms half_series_transfer
#print axioms direct_series_transfer
#print axioms weighted_series_bridge

end Q1A8

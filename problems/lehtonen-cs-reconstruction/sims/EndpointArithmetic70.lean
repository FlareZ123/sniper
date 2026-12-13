import Std

/-! Arithmetic core of the two frozen A70 binary unequal-block proofs.
This does not formalize the finite-set selection or card-to-overlap semantics.
All interval arithmetic is on Int so the complementary shifts are literal. -/
namespace EndpointArithmetic70

universe u
variable {B : Type u}

def Partial (F : Int -> B) (v w s : Int) : Prop :=
  (forall t : Int, 1 <= t -> t <= s-1 -> F t = F (t+v-1)) /\
  (forall t : Int, w+2 <= t -> t <= w+s -> F t = F (t+v-1))

def Full (F : Int -> B) (v w s : Int) : Prop :=
  (forall t : Int, 1 <= t -> t <= s -> F t = F (t+v-1)) /\
  (forall t : Int, w+1 <= t -> t <= w+s -> F t = F (t+v-1))

def Swap (F : Int -> B) (a b s : Int) : Prop :=
  forall t : Int, b <= t -> t <= b+s -> F t = F (t+a-b)

def flip (F : Int -> B) (n : Int) : Int -> B := fun t => F (n-t)

theorem partial_flip {F : Int -> B} {v w s : Int} (h : Partial F v w s) :
    Partial (flip F (v+w+s)) v w s := by
  constructor
  · intro t ht1 ht2
    have H := h.2 (w+s+1-t) (by omega) (by omega)
    unfold flip
    rw [show v+w+s-(t+v-1) = w+s+1-t by omega]
    rw [show v+w+s-t = (w+s+1-t)+v-1 by omega]
    exact H.symm
  · intro t ht1 ht2
    have H := h.1 (w+s+1-t) (by omega) (by omega)
    unfold flip
    rw [show v+w+s-(t+v-1) = w+s+1-t by omega]
    rw [show v+w+s-t = (w+s+1-t)+v-1 by omega]
    exact H.symm

theorem partial_flip_ab {F : Int -> B} {a b s : Int} (h : Partial F b a s) :
    Partial (flip F (a+b+s)) b a s := by
  have H := partial_flip h
  rw [show b+a+s = a+b+s by omega] at H
  exact H

theorem both_partial_low {F : Int -> B} {a b s : Int}
    (ha : Partial F a b s) (hb : Partial F b a s)
    (t : Int) (ht1 : b <= t) (ht2 : t <= b+s-2) : F t = F (t+a-b) := by
  let x := t-b+1
  have hx1 : 1 <= x := by dsimp [x]; omega
  have hx2 : x <= s-1 := by dsimp [x]; omega
  have ha' := ha.1 x hx1 hx2
  have hb' := hb.1 x hx1 hx2
  rw [show x+b-1=t by dsimp [x]; omega] at hb'
  rw [show x+a-1=t+a-b by dsimp [x]; omega] at ha'
  exact hb'.symm.trans ha'

theorem both_partial_swap {F : Int -> B} {a b s : Int} (hs : 3 <= s)
    (ha : Partial F a b s) (hb : Partial F b a s) : Swap F a b s := by
  intro t ht1 ht2
  by_cases h : t <= b+s-2
  · exact both_partial_low ha hb t ht1 h
  · have H := both_partial_low (partial_flip ha) (partial_flip_ab hb)
       (2*b+s-t) (by omega) (by omega)
    unfold flip at H
    rw [show a+b+s-(2*b+s-t) = t+a-b by omega] at H
    rw [show a+b+s-(2*b+s-t+a-b) = t by omega] at H
    exact H.symm

theorem swap_flip {F : Int -> B} {a b s : Int} (h : Swap F a b s) :
    Swap (flip F (a+b+s)) a b s := by
  intro t ht1 ht2
  have H := h (2*b+s-t) (by omega) (by omega)
  unfold flip
  rw [show a+b+s-t = (2*b+s-t)+a-b by omega]
  rw [show a+b+s-(t+a-b) = 2*b+s-t by omega]
  exact H.symm

theorem partial_complete {F : Int -> B} {v w s : Int}
    (h : Partial F v w s)
    (hlo : F s = F (s+v-1)) (hhi : F (w+1) = F (w+v)) : Full F v w s := by
  constructor
  · intro t ht1 ht2
    by_cases H : t=s
    · subst t; exact hlo
    · exact h.1 t ht1 (by omega)
  · intro t ht1 ht2
    by_cases H : t=w+1
    · subst t
      rw [show w+1+v-1=w+v by omega]
      exact hhi
    · exact h.2 t (by omega) ht2

theorem partial_complete_overlap {F : Int -> B} {v w s : Int}
    (h : Partial F v w s) (hw : 0 <= w) (hs : w+2 <= s) : Full F v w s := by
  apply partial_complete h
  · exact h.2 s hs (by omega)
  · have H := h.1 (w+1) (by omega) (by omega)
    rw [show w+1+v-1=w+v by omega] at H
    exact H

/- The exact exceptional edges at s=b and s=b+1. -/
theorem boundary_large_repair {F : Int -> B} {a b s : Int}
    (_hb : 1 <= b) (hs : s=b \/ s=b+1) (h : Partial F a b s)
    (hmain : F (b+1) = F (a+b))
    (hcomp : F (a+b+s-(b+1)) = F (a+b+s-(a+b))) : Full F a b s := by
  apply partial_complete h
  · rcases hs with H | H
    · subst s
      rw [show a+b+b-(b+1)=a+b-1 by omega] at hcomp
      rw [show a+b+b-(a+b)=b by omega] at hcomp
      rw [show b+a-1=a+b-1 by omega]
      exact hcomp.symm
    · subst s
      rw [show b+1+a-1=a+b by omega]
      exact hmain
  · rw [show b+a=a+b by omega]
    exact hmain

theorem boundary_small_repair {F : Int -> B} {a b s : Int}
    (h : Partial F b a s)
    (hmain : F (a+1) = F (a+b))
    (hcomp : F (a+b+s-(a+1)) = F (a+b+s-(a+b))) : Full F b a s := by
  apply partial_complete h
  · rw [show a+b+s-(a+1)=s+b-1 by omega] at hcomp
    rw [show a+b+s-(a+b)=s by omega] at hcomp
    exact hcomp.symm
  · exact hmain

/- The s=b+1 bad-free-set propagation needs exactly these count evaluations. -/
theorem boundary_value_table {F : Int -> B} {a b : Int} (hb : 2 <= b)
    (_ha : b < a)
    (pa : Partial F a b (b+1)) (pb : Partial F b a (b+1))
    (sw : Swap F a b (b+1)) :
    F 2 = F (a+1) /\
    F (b+1) = F (a+1) /\
    F (2*b) = F (a+b) /\
    F (a+2*b-1) = F (a+b) := by
  have H2 := pa.1 2 (by omega) (by omega)
  have H1 := sw (b+1) (by omega) (by omega)
  have H3 := sw (2*b) (by omega) (by omega)
  have H4 := pb.2 (a+b) (by omega) (by omega)
  rw [show (2:Int)+a-1=a+1 by omega] at H2
  rw [show b+1+a-b=a+1 by omega] at H1
  rw [show 2*b+a-b=a+b by omega] at H3
  rw [show a+b+b-1=a+2*b-1 by omega] at H4
  exact And.intro H2 (And.intro H1 (And.intro H3 H4.symm))

/- A constant-on-step-chain lemma, with the number of steps explicit. -/
theorem step_chain {F : Int -> B} {lo hi delta x : Int}
    (hd : 0 < delta) (hx : lo <= x)
    (h : forall t : Int, lo <= t -> t <= hi -> F t = F (t+delta))
    (k : Nat) (he : x+(Int.ofNat k)*delta <= hi+delta) :
    F x = F (x+(Int.ofNat k)*delta) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hcast : Int.ofNat (k+1) = Int.ofNat k+1 := rfl
    rw [hcast, Int.add_mul, Int.one_mul] at he
    rw [hcast, Int.add_mul, Int.one_mul]
    have hp : x+(Int.ofNat k)*delta <= hi := by omega
    have hk : 0 <= (Int.ofNat k)*delta := Int.mul_nonneg (Int.natCast_nonneg k) (by omega)
    have hl : lo <= x+(Int.ofNat k)*delta := by omega
    have heq := h (x+(Int.ofNat k)*delta) hl hp
    rw [show x+((Int.ofNat k)*delta+delta)=x+(Int.ofNat k)*delta+delta by omega]
    exact (ih (by omega)).trans heq

theorem boundary_zero_main_e_div_d {F : Int -> B} {a b : Int}
    (_hb : 2 <= b) (ha : b < a) (sw : Swap F a b b)
    (k : Nat) (hdiv : b-1=(Int.ofNat k)*(a-b)) : F (a+1) = F (a+b) := by
  have H := step_chain (F:=F) (lo:=b) (hi:=2*b) (delta:=a-b) (x:=a+1)
    (by omega) (by omega) (by intro t h1 h2; simpa [show t+a-b=t+(a-b) by omega] using sw t h1 (by omega)) k (by rw [<- hdiv]; omega)
  rw [<- hdiv] at H
  rw [show a+1+(b-1)=a+b by omega] at H
  exact H

theorem boundary_zero_repair {F : Int -> B} {a b : Int}
    (hb : 3 <= b) (ha : b < a)
    (pa : Partial F a b b) (pb : Partial F b a b)
    (k : Nat) (hdiv : b-1=(Int.ofNat k)*(a-b)) : Full F a b b /\ Full F b a b := by
  have sw := both_partial_swap (F:=F) (by omega : 3 <= b) pa pb
  have hmain := boundary_zero_main_e_div_d (by omega) ha sw k hdiv
  have hmainFlip := boundary_zero_main_e_div_d (F:=flip F (a+b+b)) (by omega) ha (swap_flip sw) k hdiv
  have hshift := sw (b+1) (by omega) (by omega)
  rw [show b+1+a-b=a+1 by omega] at hshift
  have hshiftFlip := (swap_flip sw) (b+1) (by omega) (by omega)
  rw [show b+1+a-b=a+1 by omega] at hshiftFlip
  exact And.intro
    (boundary_large_repair (by omega) (Or.inl rfl) pa (hshift.trans hmain) (hshiftFlip.trans hmainFlip))
    (boundary_small_repair pb hmain hmainFlip)

/- Abstract reachability transfer used by the free-set propagation proof.
Connectivity itself is the elementary one-point-intersection graph argument in the manuscript. -/
inductive Reach {X : Type u} (adj : X -> X -> Prop) : X -> X -> Prop where
  | refl (x : X) : Reach adj x x
  | step {x y z : X} : Reach adj x y -> adj y z -> Reach adj x z

theorem closed_all_of_seed {X : Type u} {adj : X -> X -> Prop}
    {bad : X -> Prop} (hconn : forall x y, Reach adj x y)
    (hclosed : forall x y, bad x -> adj x y -> bad y)
    {x : X} (hx : bad x) : forall y, bad y := by
  intro y
  have H := hconn x y
  induction H with
  | refl => exact hx
  | step _ hed ih => exact hclosed _ _ ih hed

/- A bad-set model forces distinct free positions to be the same selected position. -/
theorem bad_free_contradiction {X V : Type u} {adj : X -> X -> Prop}
    {bad : X -> Prop} (hconn : forall x y, Reach adj x y)
    (hclosed : forall x y, bad x -> adj x y -> bad y)
    (mk : V -> X) (sel : V) (hsel : forall v, bad (mk v) -> sel=v)
    (v0 v1 : V) (hne : v0=v1 -> False) : forall x, bad x -> False := by
  intro x hx
  have H := closed_all_of_seed hconn hclosed hx
  have h0 := hsel v0 (H (mk v0))
  have h1 := hsel v1 (H (mk v1))
  exact hne (h0.symm.trans h1)

#print axioms partial_flip
#print axioms both_partial_swap
#print axioms partial_complete_overlap
#print axioms boundary_large_repair
#print axioms boundary_small_repair
#print axioms boundary_value_table
#print axioms step_chain
#print axioms boundary_zero_main_e_div_d
#print axioms boundary_zero_repair
#print axioms bad_free_contradiction
end EndpointArithmetic70

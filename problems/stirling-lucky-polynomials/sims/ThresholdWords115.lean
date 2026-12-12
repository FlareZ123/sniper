import Std

namespace ThresholdWords115

-- A nonempty compact slot is determined by the adjusted carry and the
-- indicator that this slot was an inherited singleton.
def shifted (q a : Nat) : Nat :=
  if a = 2 then q else if a = 1 then q-q%2 else q-1

theorem shifted_step_unique (q a b : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2) (hoa : 0 < q+a) (hob : 0 < q+b)
    (h1 : a=1 ↔ b=1) (he : shifted q a = shifted q b) : a=b := by
  have A : a=0 ∨ a=1 ∨ a=2 := by omega
  have B : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases A with rfl|rfl|rfl <;> rcases B with rfl|rfl|rfl <;>
    simp [shifted] at * <;> omega

def carriesTo (q : Nat) (c : List Nat) : List Nat :=
  match c with
  | [] => []
  | a::xs => shifted q a :: carriesTo (q+a-1) xs

def fullFrom (q : Nat) (c : List Nat) : Prop :=
  match c with
  | [] => True
  | a::xs => a≤2 ∧ 0<q+a ∧ fullFrom (q+a-1) xs

def oneMask (c : List Nat) : List Bool := c.map (fun a => a==1)

theorem reconstruct_unique (q : Nat) (a b : List Nat)
    (ha : fullFrom q a) (hb : fullFrom q b)
    (hm : oneMask a = oneMask b) (he : carriesTo q a = carriesTo q b) : a=b := by
  induction a generalizing q b with
  | nil => cases b <;> simp [carriesTo] at he ⊢
  | cons x xs ih =>
    cases b with
    | nil => simp [carriesTo] at he
    | cons y ys =>
      simp only [oneMask,List.map_cons,List.cons.injEq] at hm
      simp only [carriesTo,List.cons.injEq] at he
      simp only [fullFrom] at ha hb
      have hxy := shifted_step_unique q x y ha.1 hb.1 ha.2.1 hb.2.1 (by
        constructor <;> intro h
        · rw [h] at hm; simpa using hm.1.symm
        · rw [h] at hm; simpa using hm.1) he.1
      subst y
      exact congrArg (List.cons x) (ih _ _ ha.2.2 hb.2.2 hm.2 he.2)

-- Edge counts including a preceding sentinel.
def hits (d : Nat) (w : List Nat) : Nat :=
  match w with
  | [] => 0
  | a::xs => (if a=d then 1 else 0) + hits d xs

def large (w : List Nat) : Nat :=
  match w with
  | [] => 0
  | a::xs => (if 2≤a then 1 else 0) + large xs

def edges (a b p : Nat) (w : List Nat) : Nat :=
  match w with
  | [] => 0
  | x::xs => (if p=a ∧ x=b then 1 else 0) + edges a b x xs

theorem small_incoming_bound (a b p : Nat) (w : List Nat)
    (ha : a≤1) (hb : b≤1) (hab : a≠b) :
    hits b w ≤ edges a b p w + edges b b p w + large w + (if 2≤p then 1 else 0) := by
  induction w generalizing p with
  | nil => simp [hits,edges,large]
  | cons x xs ih =>
    have h := ih x
    have localBound : (if x=b then 1 else 0) ≤
        (if p=a ∧ x=b then 1 else 0) + (if p=b ∧ x=b then 1 else 0) +
        (if 2≤p then 1 else 0) := by
      by_cases hxb : x=b
      · have hp : p=a ∨ p=b ∨ 2≤p := by omega
        rcases hp with hpa | hpb | hp
        · simp [hxb,hpa] <;> omega
        · simp [hxb,hpb] <;> omega
        · simp [hxb,hp]
      · simp [hxb]
    simp only [hits,edges,large]
    omega

-- A run of units is a descending block of known closures followed by an
-- ascending block of binary openings. The class bit true means closure.
def unitOrder (isClose : Nat → Bool) (x y : Nat) : Prop :=
  (isClose x=true ∧ isClose y=false) ∨
  (isClose x=true ∧ isClose y=true ∧ y≤x) ∨
  (isClose x=false ∧ isClose y=false ∧ x≤y)

theorem unit_order_antisymm (C : Nat → Bool) (x y : Nat)
    (hxy : unitOrder C x y) (hyx : unitOrder C y x) : x=y := by
  cases hx : C x <;> cases hy : C y <;>
    simp [unitOrder,hx,hy] at hxy hyx <;> omega

theorem unit_run_unique (C : Nat → Bool) (a b : List Nat)
    (ha : a.Pairwise (unitOrder C)) (hb : b.Pairwise (unitOrder C))
    (hp : a.Perm b) : a=b :=
  hp.eq_of_pairwise (fun x y _ _ hxy hyx => unit_order_antisymm C x y hxy hyx) ha hb

theorem zero_run_unique (a b : List Nat)
    (ha : a.Pairwise (· ≥ ·)) (hb : b.Pairwise (· ≥ ·))
    (hp : a.Perm b) : a=b :=
  hp.eq_of_pairwise (fun _ _ _ _ hxy hyx => Nat.le_antisymm hyx hxy) ha hb

def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*fac k

theorem run_factorial (n : Nat) : 2^(n-1) ≤ fac n := by
  cases n with
  | zero => decide
  | succ k =>
    induction k with
    | zero => decide
    | succ k ih =>
      have hi : 2^k ≤ fac (k+1) := by simpa using ih
      simp only [Nat.succ_sub_one,fac]
      rw [Nat.pow_succ]
      calc
        2^k*2 ≤ fac (k+1)*(k+2) := Nat.mul_le_mul hi (by omega)
        _ = (k+2)*fac (k+1) := Nat.mul_comm _ _

theorem small_min (p e L z o h : Nat) (hs : z+o+L=p+e)
    (he : e≤L+1) (hh : h=(p+1)/2) : z≤h ∨ o≤h := by omega

-- Either a zero or a one run bound pays for the same adjacent-10 token
-- encoding. P is the number of literal adjacent 10 pairs.
theorem unmatched_bound (z o P L r C s0 s1 : Nat)
    (hpz : P≤z) (hpo : P≤o) (hbal0 : z≤o+L+r) (hbal1 : o≤z+L+r)
    (hz : z≤P+s0+L+1) (ho : o≤P+s1+L+1)
    (h : s0≤C ∨ s1≤C) :
    z+o-2*P ≤ 2*C+3*L+r+2 := by
  rcases h with h | h <;> omega

#print axioms shifted_step_unique
#print axioms reconstruct_unique
#print axioms small_incoming_bound
#print axioms unit_order_antisymm
#print axioms unit_run_unique
#print axioms zero_run_unique
#print axioms run_factorial
#print axioms small_min
#print axioms unmatched_bound
end ThresholdWords115

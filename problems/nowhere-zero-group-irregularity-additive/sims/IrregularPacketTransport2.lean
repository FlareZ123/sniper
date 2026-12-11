import Std

namespace IrregularPacketTransport2

abbrev Atom := Int × Int × Int

def zero : Atom := (0,0,0)
def add (u v : Atom) : Atom := (u.1+v.1,u.2.1+v.2.1,(u.2.2+v.2.2)%3)
def neg (u : Atom) : Atom := (-u.1,-u.2.1,(-u.2.2)%3)
def diff (u v : Atom) : Atom := add u (neg v)
def sumAtoms : List Atom → Atom
  | [] => zero
  | x::xs => add x (sumAtoms xs)

def safe (refs : List Atom) (d : Atom) : Bool :=
  refs.any fun u => refs.any fun v => u != v && (d == diff u v || d == add (diff u v) (diff u v))

def safeTriple (refs : List Atom) (xs : List Atom) : Bool :=
  match xs with
  | [x,y,z] => safe refs (diff x (add y z)) && safe refs (diff y (add x z)) && safe refs (diff z (add x y))
  | _ => false

section Transport
variable {A : Type} [Add A] [OfNat A 0]

-- phi is the evaluation of Z^2 × Z/3 into an odd-order Abelian group.
-- hdiff and hdouble are exactly subtraction cancellation and injective doubling.
theorem safe_sound (phi : Atom → A) (refs : List Atom)
    (hinj : ∀ u ∈ refs, ∀ v ∈ refs, phi u = phi v → u = v)
    (hdiff : ∀ u v, phi (diff u v) = 0 ↔ phi u = phi v)
    (hdouble : ∀ u, phi (add u u) = 0 → phi u = 0)
    (d : Atom) (h : safe refs d = true) : phi d ≠ 0 := by
  simp only [safe, List.any_eq_true, Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at h
  obtain ⟨u,hu,v,hv,hn,he⟩ := h
  intro hzero
  cases he with
  | inl h => exact hn (hinj u hu v hv ((hdiff u v).mp (h ▸ hzero)))
  | inr h => exact hn (hinj u hu v hv ((hdiff u v).mp (hdouble _ (h ▸ hzero))))

theorem safeTriple_sound (phi : Atom → A) (refs : List Atom)
    (hinj : ∀ u ∈ refs, ∀ v ∈ refs, phi u = phi v → u = v)
    (hadd : ∀ u v, phi (add u v) = phi u + phi v)
    (hdiff : ∀ u v, phi (diff u v) = 0 ↔ phi u = phi v)
    (hdouble : ∀ u, phi (add u u) = 0 → phi u = 0)
    (x y z : Atom) (h : safeTriple refs [x,y,z] = true) :
    phi x ≠ phi y + phi z ∧ phi y ≠ phi x + phi z ∧ phi z ≠ phi x + phi y := by
  simp only [safeTriple, Bool.and_eq_true] at h
  have one := safe_sound phi refs hinj hdiff hdouble _ h.1.1
  have two := safe_sound phi refs hinj hdiff hdouble _ h.1.2
  have three := safe_sound phi refs hinj hdiff hdouble _ h.2
  refine ⟨?_,?_,?_⟩
  · intro he; apply one; apply (hdiff _ _).mpr; rw [hadd]; exact he
  · intro he; apply two; apply (hdiff _ _).mpr; rw [hadd]; exact he
  · intro he; apply three; apply (hdiff _ _).mpr; rw [hadd]; exact he

def sumG : List A → A
  | [] => 0
  | x::xs => x + sumG xs

theorem map_sum (phi : Atom → A) (h0 : phi zero = 0)
    (hadd : ∀ u v, phi (add u v) = phi u + phi v) (l : List Atom) :
    phi (sumAtoms l) = sumG (l.map phi) := by
  induction l with
  | nil => exact h0
  | cons u us ih => simp only [sumAtoms, hadd, List.map_cons, sumG, ih]

theorem map_nodup_on {X Y : Type} (f : X → Y) (l : List X) (hn : l.Nodup)
    (hi : ∀ i ∈ l, ∀ j ∈ l, f i = f j → i = j) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    refine ⟨?_, ?_⟩
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      have hh := hi y (by simp [hy]) x (by simp) he
      exact hx (hh ▸ hy)
    · apply ih ht
      intro i hi' j hj' hEq
      exact hi i (by simp [hi']) j (by simp [hj']) hEq

theorem nonzero_sound (phi : Atom → A) (refs : List Atom)
    (hinj : ∀ u ∈ refs, ∀ v ∈ refs, phi u = phi v → u = v)
    (h0 : phi zero = 0) (hz : zero ∈ refs) (u : Atom) (hu : u ∈ refs) (hn : u ≠ zero) :
    phi u ≠ 0 := by
  intro he
  apply hn
  exact hinj u hu zero hz (he.trans h0.symm)
end Transport

-- A positive star residue is kept (18 instead of 0), so the e=0 exceptional
-- recipes are applicable only when the original graph has no even star.
def resE (e : Nat) : Nat := if e=0 then 0 else (e-1)%18+1
def usedBlocks (e a z : Nat) : Nat := 4*((e-1)/18)+a/6+z/6
def msize (k b : Nat) : Nat := 18*k+6*b+3
def kmin (e a z b : Nat) : Nat := (4*e+3*(a+z)+19-(6*b+3))/18

theorem resE_lt (e : Nat) : resE e < 19 := by
  unfold resE; split <;> omega

theorem zero_residue (e : Nat) : resE e = 0 ↔ e = 0 := by
  unfold resE; split <;> omega

theorem used_eq (e a z : Nat) :
    18*usedBlocks e a z + 4*resE e + 3*(a%6+z%6) = 4*e+3*(a+z) := by
  unfold usedBlocks resE; split <;> omega

theorem enough_blocks (e a z p k b : Nat) (hb : b ≤ 2)
    (h : 4*e+3*(a+z)+2*p+2 ≤ msize k b) : usedBlocks e a z ≤ k := by
  have hh := used_eq e a z
  unfold msize at h
  omega

theorem kmin_le (e a z k b : Nat) (h : 4*e+3*(a+z)+2 ≤ msize k b) : kmin e a z b ≤ k := by
  unfold kmin msize at *
  omega

theorem kmin_enough (e a z b : Nat) : 4*e+3*(a+z)+2 ≤ msize (kmin e a z b) b := by
  unfold kmin msize
  omega

theorem residual_capacity (e a z p k b : Nat)
    (hb : b ≤ 2) (h : 4*e+3*(a+z)+2*p+2 ≤ msize k b) :
    let e' := resE e
    let a' := a%6
    let z' := z%6
    let k' := k-usedBlocks e a z
    let k₀ := kmin e' a' z' b
    k₀ ≤ k' ∧ p ≤ (msize k₀ b - (4*e'+3*(a'+z')) - 2)/2 + 9*(k'-k₀) := by
  dsimp
  have hh := used_eq e a z
  have hu := enough_blocks e a z p k b hb h
  have hr : 4*resE e+3*(a%6+z%6)+2*p+2 ≤ msize (k-usedBlocks e a z) b := by
    unfold msize at *
    omega
  have hk := kmin_le (resE e) (a%6) (z%6) (k-usedBlocks e a z) b (by omega : _)
  have hm := kmin_enough (resE e) (a%6) (z%6) b
  constructor
  · exact hk
  · unfold msize at *
    omega

-- The two exceptional parity cases are solved with Skolem sextuples in A itself.
theorem exception_capacity (a z p k : Nat) (ha : a%2=z%2)
    (h : 3*(a+z)+2*p+2 ≤ 6*k+3) :
    (a+z)/2 ≤ k ∧ p ≤ 3*(k-(a+z)/2) := by omega

theorem choose_order (n : Nat) : ∃ m : Nat, m%6=3 ∧ n+2 ≤ m ∧ m ≤ n+7 := by
  let m := n+2 + (3+6-(n+2)%6)%6
  refine ⟨m,?_,?_,?_⟩ <;> dsimp [m] <;> omega

#print axioms safe_sound
#print axioms safeTriple_sound
#print axioms map_sum
#print axioms map_nodup_on
#print axioms nonzero_sound
#print axioms resE_lt
#print axioms zero_residue
#print axioms used_eq
#print axioms residual_capacity
#print axioms exception_capacity
#print axioms choose_order

end IrregularPacketTransport2

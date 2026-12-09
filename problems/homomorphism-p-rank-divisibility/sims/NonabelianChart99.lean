import Std

set_option warningAsError true

namespace NonabelianChart99

-- The coefficient order is reversed: coordinate zero is the highest
-- coefficient of the cyclic nilpotent module.
def iterateMap (N : A → A) : Nat → A → A
  | 0, u => u
  | j+1, u => iterateMap N j (N u)

def shift [Zero B] (l : Nat) (v : Fin (l+1) → B) : Fin (l+1) → B :=
  fun i => if h : i.val + 1 < l+1 then v ⟨i.val+1,h⟩ else 0

def jet (N : A → A) (f : A → B) (l : Nat) (u : A) : Fin (l+1) → B :=
  fun i => f (iterateMap N i.val u)

theorem iterate_add [Add A] (N : A → A)
    (hN : ∀ u v, N (u+v) = N u + N v) (j : Nat) (u v : A) :
    iterateMap N j (u+v) = iterateMap N j u + iterateMap N j v := by
  induction j generalizing u v with
  | zero => rfl
  | succ j ih => simp only [iterateMap, hN, ih]

theorem iterate_zero [Zero A] (N : A → A) (hN : N 0 = 0) (j : Nat) :
    iterateMap N j 0 = 0 := by
  induction j with
  | zero => rfl
  | succ j ih => simpa only [iterateMap, hN] using ih

theorem jet_zero [Zero A] [Zero B] (N : A → A) (f : A → B)
    (hN : N 0 = 0) (hf : f 0 = 0) (l : Nat) (i : Fin (l+1)) :
    jet N f l 0 i = 0 := by
  simp [jet, iterate_zero N hN, hf]

theorem jet_add [Add A] [Add B] (N : A → A) (f : A → B)
    (hN : ∀ u v, N (u+v) = N u + N v)
    (hf : ∀ u v, f (u+v) = f u + f v) (l : Nat) (u v : A) (i : Fin (l+1)) :
    jet N f l (u+v) i = jet N f l u i + jet N f l v i := by
  simp [jet, iterate_add N hN, hf]

theorem jet_intertwines [Zero A] [Zero B] (N : A → A) (f : A → B)
    (l : Nat) (hnil : ∀ u, iterateMap N (l+1) u = 0) (hf : f 0 = 0)
    (u : A) (i : Fin (l+1)) :
    jet N f l (N u) i = shift l (jet N f l u) i := by
  unfold shift
  split
  next h => rfl
  next h =>
    have he : i.val + 1 = l+1 := by omega
    change f (iterateMap N (i.val+1) u) = 0
    rw [he, hnil, hf]

theorem reconstruct [Zero B] (N : A → A) (l : Nat)
    (phi : A → Fin (l+1) → B)
    (hphi : ∀ u i, phi (N u) i = shift l (phi u) i)
    (j : Nat) (hj : j < l+1) (u : A) :
    phi u ⟨j,hj⟩ = phi (iterateMap N j u) ⟨0,by omega⟩ := by
  induction j generalizing u with
  | zero => rfl
  | succ j ih =>
    have hsmall : j < l+1 := by omega
    have hs := hphi u ⟨j,hsmall⟩
    simp only [shift, hj, dite_eq_left] at hs
    calc
      phi u ⟨j+1,hj⟩ = phi (N u) ⟨j,hsmall⟩ := hs.symm
      _ = phi (iterateMap N j (N u)) ⟨0,by omega⟩ := ih hsmall (N u)
      _ = phi (iterateMap N (j+1) u) ⟨0,by omega⟩ := rfl

-- The actual maps in the two directions are inverse. These theorems do not
-- assume any counting result or a basis of the source vector space.
theorem jet_extract (N : A → A) (f : A → B) (l : Nat) :
    (fun u => jet N f l u ⟨0,by omega⟩) = f := by rfl

theorem extract_jet [Zero B] (N : A → A) (l : Nat)
    (phi : A → Fin (l+1) → B)
    (hphi : ∀ u i, phi (N u) i = shift l (phi u) i) :
    jet N (fun u => phi u ⟨0,by omega⟩) l = phi := by
  funext u i
  exact (reconstruct N l phi hphi i.val i.isLt u).symm

theorem extract_add [Add A] [Add B] (l : Nat)
    (phi : A → Fin (l+1) → B)
    (hphi : ∀ u v i, phi (u+v) i = phi u i + phi v i) (u v : A) :
    phi (u+v) ⟨0,by omega⟩ = phi u ⟨0,by omega⟩ + phi v ⟨0,by omega⟩ :=
  hphi u v _

-- The local length is always legal, by the sharp exponent-p Schreier bound.
theorem legal_length (p a k i : Nat) (hp : 2 ≤ p) (ha : 1 ≤ a)
    (hk : k ≤ (p-1)*(a-1)) :
    p ≤ (p-1)*a-k+a*2^i ∧
    ((p-1)*a-k+a*2^i)+k = (p-1)*a+a*2^i := by
  have ha' : a-1+1 = a := by omega
  have hb : (p-1)*a = (p-1)*(a-1)+(p-1) := by
    calc
      (p-1)*a = (p-1)*(a-1+1) := by rw [ha']
      _ = _ := by simp [Nat.mul_add]
  have hpos : 1 ≤ 2^i := Nat.pow_pos (by decide)
  have hm : a ≤ a*2^i := by
    simpa using Nat.mul_le_mul_left a hpos
  omega

def chartProduct (q : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => chartProduct q d * (1 + q^(2^d))

theorem square_carry (x : Nat) (hx : 1 ≤ x) :
    1+(x-1)*(1+x) = x*x := by
  have he : 1+(x-1)=x := by omega
  calc
    1+(x-1)*(1+x) = 1+(x-1)+(x-1)*x := by simp [Nat.mul_add, Nat.add_assoc]
    _ = x+(x-1)*x := by rw [he]
    _ = (1+(x-1))*x := by simp [Nat.add_mul]
    _ = x*x := by rw [he]

theorem chart_carry (q : Nat) (hq : 1 ≤ q) (d : Nat) :
    1+(q-1)*chartProduct q d = q^(2^d) := by
  induction d with
  | zero => simp [chartProduct]; omega
  | succ d ih =>
    have hpos : 1 ≤ q^(2^d) := Nat.pow_pos (by omega)
    have he : (q-1)*chartProduct q d = q^(2^d)-1 := by omega
    calc
      1+(q-1)*chartProduct q (d+1) = 1+((q-1)*chartProduct q d)*(1+q^(2^d)) := by
        simp [chartProduct, Nat.mul_assoc]
      _ = 1+(q^(2^d)-1)*(1+q^(2^d)) := by rw [he]
      _ = q^(2^d)*q^(2^d) := square_carry _ hpos
      _ = q^(2^(d+1)) := by rw [Nat.pow_succ 2, Nat.mul_two, Nat.pow_add]

theorem exact_uniform_count (p a b d : Nat) (hp : 1 ≤ p) :
    p^(b*d) * (1+(p^a-1)*chartProduct (p^a) d) = p^(b*d+a*2^d) := by
  rw [chart_carry (p^a) (Nat.pow_pos (by omega)), Nat.pow_add, Nat.pow_mul p a (2^d)]

theorem padding_exponent (p a d t : Nat) :
    ((p-1)*a)*d+a*2^d+a*t = a*((p-1)*d+t+2^d) := by
  rw [Nat.mul_comm (p-1) a, Nat.mul_assoc]
  simp only [Nat.mul_add]
  omega

#print axioms iterate_add
#print axioms iterate_zero
#print axioms jet_zero
#print axioms jet_add
#print axioms jet_intertwines
#print axioms reconstruct
#print axioms jet_extract
#print axioms extract_jet
#print axioms extract_add
#print axioms legal_length
#print axioms square_carry
#print axioms chart_carry
#print axioms exact_uniform_count
#print axioms padding_exponent

end NonabelianChart99

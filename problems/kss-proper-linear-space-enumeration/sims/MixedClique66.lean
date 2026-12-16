import Std

namespace MixedClique66

def isum {n : Nat} (f : Fin n -> Int) : Int := (List.ofFn f).sum

@[simp] theorem isum_empty (f : Fin 0 -> Int) : isum f = 0 := by
  simp [isum]

theorem isum_succ {n : Nat} (f : Fin (n+1) -> Int) :
    isum f = f 0 + isum (fun i => f i.succ) := by
  simp [isum, List.ofFn_succ]

theorem isum_congr {n : Nat} {f g : Fin n -> Int} (h : forall i, f i = g i) :
    isum f = isum g := congrArg isum (funext h)

@[simp] theorem isum_zero (n : Nat) : isum (fun _ : Fin n => (0 : Int)) = 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [isum_succ]; simp [ih]

theorem isum_add {n : Nat} (f g : Fin n -> Int) :
    isum (fun i => f i + g i) = isum f + isum g := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [isum_succ, isum_succ f, isum_succ g, ih]
    omega

theorem isum_neg {n : Nat} (f : Fin n -> Int) :
    isum (fun i => -f i) = -isum f := by
  induction n with
  | zero => simp
  | succ n ih => rw [isum_succ, isum_succ f, ih]; omega

theorem isum_sub {n : Nat} (f g : Fin n -> Int) :
    isum (fun i => f i - g i) = isum f - isum g := by
  simp only [Int.sub_eq_add_neg, isum_add, isum_neg]

theorem isum_mul {n : Nat} (x : Int) (f : Fin n -> Int) :
    isum (fun i => x * f i) = x * isum f := by
  induction n with
  | zero => simp
  | succ n ih => rw [isum_succ, isum_succ f, ih, Int.mul_add]

theorem isum_swap {n c : Nat} (f : Fin n -> Fin c -> Int) :
    isum (fun i => isum (f i)) = isum (fun j => isum (fun i => f i j)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [isum_succ, ih]
    rw [<- isum_add]
    apply isum_congr
    intro j
    exact (isum_succ (fun i => f i j)).symm

theorem isum_dvd {n : Nat} (a : Int) (f : Fin n -> Int) (h : forall i, a ∣ f i) :
    a ∣ isum f := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [isum_succ]
    exact Int.dvd_add (h 0) (ih _ (fun i => h i.succ))

theorem isum_first {n : Nat} (x : Int) :
    isum (fun i : Fin (n+1) => if i = 0 then x else 0) = x := by
  rw [isum_succ]
  simp [Fin.succ_ne_zero]

-- The integer row/column residue compatibility lemma. Negative entries
-- are permitted because these are residue prescriptions, not edge counts.
theorem rowCorrection {n c : Nat} (a : Fin c -> Int) (d : Fin (n+1) -> Int)
    (e : Fin c -> Int) (base : Fin (n+1) -> Fin c -> Int)
    (hrows : forall i, isum (base i) = d i)
    (hmult : forall i j, a j ∣ base i j)
    (hcols : forall j, a j ∣ 2 * e j)
    (hsum : isum d = 2 * isum e) :
    Exists fun r : Fin (n+1) -> Fin c -> Int =>
      (forall i, isum (r i) = d i) /\
      (forall j, isum (fun i => r i j) = 2 * e j) /\
      (forall i j, a j ∣ r i j) := by
  let delta := fun j => 2 * e j - isum (fun i => base i j)
  have hdvd : forall j, a j ∣ delta j := by
    intro j
    exact Int.dvd_sub (hcols j) (isum_dvd _ _ (fun i => hmult i j))
  have hdelta : isum delta = 0 := by
    dsimp [delta]
    rw [isum_sub, isum_mul, <- isum_swap]
    rw [isum_congr hrows, hsum]
    omega
  let r := fun (i : Fin (n+1)) j => base i j + if i = 0 then delta j else 0
  refine ⟨r, ?_, ?_, ?_⟩
  · intro i
    by_cases h : i = 0
    · simp [r, h, isum_add, hrows, hdelta]
    · simp [r, h, hrows]
  · intro j
    simp only [r, isum_add, isum_first, delta]
    omega
  · intro i j
    apply Int.dvd_add (hmult i j)
    split
    · exact hdvd j
    · simp

-- A supplied Bezout relation generates the initial divisible rows.
theorem compatibleResidues {n c : Nat} (a : Fin c -> Int) (d : Fin (n+1) -> Int)
    (e : Fin c -> Int) (g : Int) (u : Fin c -> Int)
    (hbez : isum (fun j => a j * u j) = g)
    (hdeg : forall i, g ∣ d i) (hcols : forall j, a j ∣ 2 * e j)
    (hsum : isum d = 2 * isum e) :
    Exists fun r : Fin (n+1) -> Fin c -> Int =>
      (forall i, isum (r i) = d i) /\
      (forall j, isum (fun i => r i j) = 2 * e j) /\
      (forall i j, a j ∣ r i j) := by
  let w := fun i => Classical.choose (hdeg i)
  have hw : forall i, d i = g * w i := fun i => Classical.choose_spec (hdeg i)
  let base := fun i j => w i * (a j * u j)
  apply rowCorrection a d e base _ _ hcols hsum
  · intro i
    change isum (fun j => w i * (a j * u j)) = d i
    rw [isum_mul, hbez, hw, Int.mul_comm]
  · intro i j
    refine ⟨w i * u j, ?_⟩
    change w i * (a j * u j) = a j * (w i * u j)
    rw [<- Int.mul_assoc, Int.mul_comm (w i) (a j), Int.mul_assoc]

-- Nonzero cross coefficient whenever a majority coefficient vanishes.
theorem char_cross {m u v t : Int} (h : m ∣ 2*u+t) (hv : ¬ m ∣ v-u) :
    ¬ m ∣ u+v+t := by
  intro hx
  apply hv
  have hh := Int.dvd_sub hx h
  have he : u+v+t-(2*u+t)=v-u := by omega
  rwa [he] at hh

-- The two regular gadget edge counts differ by one modulus.
theorem gadget_difference (m : Int) : m*(m+1)-m*m=m := by
  rw [Int.mul_add, Int.mul_one]
  omega

theorem gadget_transfer (m z : Int) : z*(m*(m+1))-z*(m*m)=z*m := by
  rw [<- Int.mul_sub, gadget_difference]

theorem gadget_degree (m : Nat) (i : Fin (m+1)) :
    ((List.finRange (m+1)).filter (fun j => j != i)).length = m := by
  rw [← (List.nodup_finRange (m+1)).erase_eq_filter]
  rw [List.length_erase_of_mem (List.mem_finRange i)]
  simp

-- Necessity: summing degrees divisible by a common divisor.
theorem commonDivisorNecessary {c : Nat} (a r : Fin c -> Int) (g d : Int)
    (ha : forall j, g ∣ a j) (hr : forall j, a j ∣ r j)
    (hs : isum r = d) : g ∣ d := by
  rw [← hs]
  exact isum_dvd _ _ (fun j => Int.dvd_trans (ha j) (hr j))

-- Color b is determined by the host and the other colors, both in
-- each vertex degree and in the total edge count.
theorem final_color_residue {c : Nat} (m host a b : Int)
    (r s : Fin c -> Int) (hr : forall j, m ∣ r j - s j)
    (h1 : isum r + a = host) (h2 : isum s + b = host) : m ∣ a-b := by
  have h := isum_dvd m (fun j => r j - s j) hr
  rw [isum_sub] at h
  have he : a-b = -(isum r-isum s) := by omega
  rw [he]
  exact Int.dvd_neg.mpr h

-- The degree divisor for a clique follows from its handshake identity.
theorem clique_handshake (q a k t : Int) (_ha : a=q-1) (hk : 2*k=q*a) :
    a ∣ 2*(k*t) := by
  refine ⟨q*t, ?_⟩
  rw [← Int.mul_assoc, hk, Int.mul_comm q a, Int.mul_assoc]

-- Exact total transfer by signed multiples; the negative case amounts
-- to reversing both gadget directions.
theorem transfer_conservation (m z x y : Int) :
    (x+z*(m*(m+1))-z*(m*m))+(y-z*(m*(m+1))+z*(m*m))=x+y ∧
    x+z*(m*(m+1))-z*(m*m)=x+z*m := by
  constructor
  · omega
  · have h := gadget_transfer m z
    omega

end MixedClique66
#print axioms MixedClique66.compatibleResidues
#print axioms MixedClique66.char_cross
#print axioms MixedClique66.gadget_transfer

#print axioms MixedClique66.gadget_degree

#print axioms MixedClique66.commonDivisorNecessary
#print axioms MixedClique66.final_color_residue
#print axioms MixedClique66.clique_handshake
#print axioms MixedClique66.transfer_conservation

import Std

namespace PowerFiltration4

-- Integer sums avoid truncation in the kernel-size telescoping identity.
def isum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => isum f n + f n

theorem isum_add (f g : Nat → Int) (n : Nat) :
    isum (fun i => f i + g i) n = isum f n + isum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [isum, ih]; omega

theorem isum_sub (f g : Nat → Int) (n : Nat) :
    isum (fun i => f i - g i) n = isum f n - isum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [isum, ih]; omega

theorem isum_mono (f g : Nat → Int) (n : Nat) (h : ∀ i, i<n → f i≤g i) :
    isum f n ≤ isum g n := by
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    have ht := ih (fun i hi => h i (by omega))
    have hh := h n (by omega)
    simp only [isum]
    omega

theorem isum_const (D : Int) (n : Nat) : isum (fun _ => D) n = (n:Int)*D := by
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    rw [isum, ih, Int.natCast_succ, Int.add_mul, Int.one_mul]

theorem isum_shift (f : Nat → Int) (n k : Nat) :
    isum (fun i => f (i+k)) n = isum f (n+k) - isum f k := by
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    rw [isum, ih, Nat.succ_add, isum]
    omega

-- Difference over two windows is an endpoint difference of length k.
theorem window_telescopes (f : Nat → Int) (n k : Nat) :
    isum (fun i => f i - f (i+k)) n = isum (fun i => f i - f (i+n)) k := by
  rw [isum_sub, isum_sub, isum_shift, isum_shift]
  rw [Nat.add_comm k n]
  omega

theorem window_bound (f : Nat → Int) (n k : Nat) (D : Int)
    (h : ∀ i, 0 ≤ f i ∧ f i ≤ D) :
    isum (fun i => f i - f (i+k)) n ≤ (k:Int)*D := by
  rw [window_telescopes, ← isum_const D]
  apply isum_mono
  intro i hi
  have h1 := (h i).2
  have h2 := (h (i+n)).1
  omega

theorem isum_swap (f : Nat → Nat → Int) (n m : Nat) :
    isum (fun i => isum (fun j => f i j) m) n =
      isum (fun j => isum (fun i => f i j) n) m := by
  induction n with
  | zero =>
    change 0 = isum (fun _ => 0) m
    rw [isum_const]; simp
  | succ n ih =>
    rw [isum, ih]
    change isum (fun j => isum (fun i => f i j) n) m + isum (fun j => f n j) m =
      isum (fun j => isum (fun i => f i j) n + f n j) m
    exact (isum_add _ _ _).symm

-- The rank drops telescope: the total log of all branching kernels is ≤ e(e+1)d.
theorem kernel_sum_bound (d : Nat → Int) (n b e : Nat) (D : Int)
    (hb : e≤b) (hd : ∀ i, 0≤d i ∧ d i≤D) :
    isum (fun s => isum (fun i => d (b+s-(i+1)) - d (b+s+(i+1))) e) n ≤
      (e:Int)*((e:Int)+1)*D := by
  rw [isum_swap]
  have hsingle : ∀ i, i<e →
      isum (fun s => d (b+s-(i+1)) - d (b+s+(i+1))) n ≤ 2*((i:Int)+1)*D := by
    intro i hi
    let f : Nat → Int := fun s => d (b-(i+1)+s)
    have h1 : (fun s => d (b+s-(i+1)) - d (b+s+(i+1))) =
        (fun s => f s - f (s+2*(i+1))) := by
      funext s
      dsimp [f]
      have ha : b+s-(i+1)=b-(i+1)+s := by omega
      have hc : b+s+(i+1)=b-(i+1)+(s+2*(i+1)) := by omega
      rw [ha,hc]
    rw [h1]
    have h2 := window_bound f n (2*(i+1)) D (fun s => hd _)
    simpa [Int.natCast_mul, Int.natCast_add] using h2
  have hsum := isum_mono _ _ e hsingle
  have hclosed : ∀ m : Nat, isum (fun i => 2*((i:Int)+1)*D) m =
      (m:Int)*((m:Int)+1)*D := by
    intro m
    induction m with
    | zero => simp [isum]
    | succ m ih =>
      rw [isum, ih, Int.natCast_succ]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [Int.mul_assoc 2 (m:Int) D]
      omega
  rw [hclosed] at hsum
  exact hsum

-- A bounded number of starting classes and the summed log branching cost
-- give a bound for the final class count, independent of the filtration length.
theorem branch_exponent (b e d q : Nat) (hb : b=3*e)
    (h : q≤b*d+e*(e+1)*d) : q≤(e*e+4*e)*d := by
  rw [hb] at h
  have he : 3*e*d+e*(e+1)*d=(e*e+4*e)*d := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one]
    have h1 : 4*e*d = 3*e*d+e*d := by
      rw [show 4*e=3*e+e by omega, Nat.add_mul]
    omega
  omega

-- Exact scalar verification of the averaging identity in an additive quotient.
-- The algebraic cocycle summation supplies n*delta = w - acted_w.
theorem averaging_cancellation (n delta a acted_a w acted_w : Int)
    (h1 : n*delta = w-acted_w) (h2 : n*a=w) (h3 : n*acted_a=acted_w) :
    n*(delta-a+acted_a)=0 := by
  rw [Int.mul_add, Int.mul_sub, h1, h2, h3]
  omega

-- A list of orbit sizes p^k is represented by its list of exponents.
def orbitWeight (p : Nat) : List Nat → Nat
  | [] => 0
  | k::ks => p^k + orbitWeight p ks

def zeroCount : List Nat → Nat
  | [] => 0
  | 0::ks => 1 + zeroCount ks
  | (_+1)::ks => zeroCount ks

def lowerPositive : List Nat → List Nat
  | [] => []
  | 0::ks => lowerPositive ks
  | (k+1)::ks => k::lowerPositive ks

theorem weight_split (p : Nat) (ks : List Nat) :
    orbitWeight p ks = zeroCount ks + p*orbitWeight p (lowerPositive ks) := by
  induction ks with
  | nil => simp [orbitWeight,zeroCount,lowerPositive]
  | cons k ks ih =>
    cases k with
    | zero => simp [orbitWeight,zeroCount,lowerPositive,ih,Nat.add_assoc]
    | succ k =>
      simp only [orbitWeight,zeroCount,lowerPositive,ih,Nat.pow_succ',Nat.mul_add]
      omega

theorem length_split (ks : List Nat) : ks.length=zeroCount ks+(lowerPositive ks).length := by
  induction ks with
  | nil => simp [zeroCount,lowerPositive]
  | cons k ks ih =>
    cases k <;> simp only [List.length_cons,zeroCount,lowerPositive,ih] <;> omega

theorem weight_append (p : Nat) (xs ys : List Nat) :
    orbitWeight p (xs++ys)=orbitWeight p xs+orbitWeight p ys := by
  induction xs with
  | nil => simp [orbitWeight]
  | cons x xs ih => simp [orbitWeight,ih,Nat.add_assoc]

theorem weight_zeros (p m : Nat) : orbitWeight p (List.replicate m 0)=m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [List.replicate_succ,orbitWeight,Nat.pow_zero,ih]; omega

theorem zeroCount_append (xs ys : List Nat) :
    zeroCount (xs++ys)=zeroCount xs+zeroCount ys := by
  induction xs with
  | nil => simp [zeroCount]
  | cons x xs ih => cases x <;> simp [zeroCount,ih,Nat.add_assoc]

theorem zeroCount_zeros (m : Nat) : zeroCount (List.replicate m 0)=m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [List.replicate_succ,zeroCount,ih]; omega

-- Carrying all size-one orbits and dividing by p preserves a nonempty
-- size-one class and decreases the number of terms by at least p-1.
theorem carry_step (p : Nat) (hp : 2≤p) (ks : List Nat)
    (hz : 1≤zeroCount ks) (hdvd : p ∣ orbitWeight p ks) :
    ∃ ys : List Nat, 1≤zeroCount ys ∧
      orbitWeight p ks=p*orbitWeight p ys ∧ ys.length+(p-1)≤ks.length := by
  have hzdiv : p ∣ zeroCount ks := by
    rw [weight_split] at hdvd
    exact (Nat.dvd_add_iff_left (Nat.dvd_mul_right _ _)).mpr hdvd
  obtain ⟨m, hm⟩ := hzdiv
  have hmpos : 1≤m := by
    cases m with
    | zero => simp at hm; omega
    | succ m => omega
  let ys := List.replicate m 0 ++ lowerPositive ks
  have hcount : 1≤zeroCount ys := by
    dsimp [ys]; rw [zeroCount_append,zeroCount_zeros]; omega
  have hweight : orbitWeight p ks=p*orbitWeight p ys := by
    dsimp [ys]; rw [weight_split, hm,weight_append,weight_zeros,Nat.mul_add]
  have hlen : ys.length+(p-1)≤ks.length := by
    dsimp [ys]
    rw [List.length_append,List.length_replicate,length_split ks,hm]
    have he : p*m = m+(p-1)*m := by
      have h := Nat.add_mul 1 (p-1) m
      rw [show 1+(p-1)=p by omega, Nat.one_mul] at h
      exact h
    have hmul := Nat.mul_le_mul_left (p-1) hmpos
    rw [Nat.mul_one] at hmul
    omega
  exact ⟨ys,hcount,hweight,hlen⟩

-- If a sum of N positive p-powers includes 1 and p^v divides the sum,
-- at least (p-1)*v+1 terms are necessary.
theorem carry_valuation_bound (p v : Nat) (hp : 2≤p) (ks : List Nat)
    (hz : 1≤zeroCount ks) (hdiv : p^v ∣ orbitWeight p ks) :
    (p-1)*v+1≤ks.length := by
  induction v generalizing ks with
  | zero =>
    have hh := length_split ks
    simp
    omega
  | succ v ih =>
    have hdvd : p ∣ orbitWeight p ks := by
      exact Nat.dvd_trans (by rw [Nat.pow_succ']; exact Nat.dvd_mul_right _ _) hdiv
    obtain ⟨ys,hy,hw,hl⟩ := carry_step p hp ks hz hdvd
    have hydvd : p^v ∣ orbitWeight p ys := by
      rw [Nat.pow_succ',hw] at hdiv
      exact Nat.dvd_of_mul_dvd_mul_left (by omega) hdiv
    have hb := ih ys hy hydvd
    rw [Nat.mul_succ]
    omega

#print axioms window_telescopes
#print axioms window_bound
#print axioms kernel_sum_bound
#print axioms branch_exponent
#print axioms averaging_cancellation
#print axioms carry_step
#print axioms carry_valuation_bound

end PowerFiltration4

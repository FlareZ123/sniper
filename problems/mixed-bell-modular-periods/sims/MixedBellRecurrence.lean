import Std

/-! Core-only formal proof of the all-modulus mixed Bell recurrences.
    Integer sequences and forward differences encode the EGF derivatives.
    The companion manuscript proves their equality to the Stirling-sum definitions. -/
namespace MixedBell
abbrev Seq := Nat → Int

def diff (j : Int) (s : Seq) : Seq := fun n => s (n+1) - j * s n

def prodDiff (j : Int) : Nat → Seq → Seq
  | 0, s => s
  | d+1, s => prodDiff (j+1) d (diff j s)

def sameMod (q : Int) (s t : Seq) : Prop := ∀ n, s n % q = t n % q

def subSeq (s t : Seq) : Seq := fun n => s n - t n

theorem diff_comm (a b : Int) (s : Seq) : diff a (diff b s) = diff b (diff a s) := by
  funext n
  simp only [diff, Int.mul_sub, ← Int.mul_assoc]
  rw [Int.mul_comm b a]
  omega

theorem prodDiff_comm (a j : Int) (d : Nat) (s : Seq) :
    prodDiff j d (diff a s) = diff a (prodDiff j d s) := by
  induction d generalizing j s with
  | zero => rfl
  | succ d ih =>
    simp only [prodDiff]
    rw [diff_comm j a, ih]

theorem diff_sub (j : Int) (s t : Seq) :
    diff j (subSeq s t) = subSeq (diff j s) (diff j t) := by
  funext n
  simp only [diff, subSeq, Int.mul_sub]
  omega

theorem prodDiff_sub (j : Int) (d : Nat) (s t : Seq) :
    prodDiff j d (subSeq s t) = subSeq (prodDiff j d s) (prodDiff j d t) := by
  induction d generalizing j s t with
  | zero => rfl
  | succ d ih => simp only [prodDiff, diff_sub, ih]

theorem mod_sub {q a b c d : Int} (h : a % q = b % q) (h' : c % q = d % q) :
    (a-c) % q = (b-d) % q := by
  calc
    _ = (a % q - c % q) % q := Int.sub_emod ..
    _ = (b % q - d % q) % q := by rw [h, h']
    _ = _ := (Int.sub_emod ..).symm

theorem mod_add {q a b c d : Int} (h : a % q = b % q) (h' : c % q = d % q) :
    (a+c) % q = (b+d) % q := by
  calc
    _ = (a % q + c % q) % q := Int.add_emod ..
    _ = (b % q + d % q) % q := by rw [h, h']
    _ = _ := (Int.add_emod ..).symm

theorem mod_mul {q a b c d : Int} (h : a % q = b % q) (h' : c % q = d % q) :
    (a*c) % q = (b*d) % q := by
  calc
    _ = (a % q * (c % q)) % q := Int.mul_emod ..
    _ = (b % q * (d % q)) % q := by rw [h, h']
    _ = _ := (Int.mul_emod ..).symm

theorem diff_mod {q : Int} {s t : Seq} (h : sameMod q s t) (j : Int) :
    sameMod q (diff j s) (diff j t) := by
  intro n
  exact mod_sub (h (n+1)) (mod_mul rfl (h n))

theorem sub_mod {q : Int} {s t u v : Seq}
    (h : sameMod q s t) (h' : sameMod q u v) :
    sameMod q (subSeq s u) (subSeq t v) := by
  intro n
  exact mod_sub (h n) (h' n)

theorem prodDiff_mod {q : Int} {s t : Seq} (h : sameMod q s t)
    (j : Int) (d : Nat) : sameMod q (prodDiff j d s) (prodDiff j d t) := by
  induction d generalizing j s t with
  | zero => exact h
  | succ d ih => exact ih (diff_mod h j) (j+1)

def rBell : Nat → Int → Int
  | 0, _ => 1
  | n+1, j => j * rBell n j + rBell n (j+1)

theorem rBell_diff (j : Int) : diff j (fun n => rBell n j) = fun n => rBell n (j+1) := by
  funext n
  simp only [diff, rBell]
  omega

theorem rBell_chain (j : Int) (d : Nat) :
    prodDiff j d (fun n => rBell n j) = fun n => rBell n (j + (d : Int)) := by
  induction d generalizing j with
  | zero => simp [prodDiff]
  | succ d ih =>
    simp only [prodDiff, rBell_diff, ih]
    congr 1
    funext n
    congr 1
    omega

theorem rBell_mod (q j : Int) (n : Nat) : rBell n (j+q) % q = rBell n j % q := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih =>
    have he : j+q+1 = j+1+q := by omega
    simp only [rBell, he]
    have hj : (j+q) % q = j % q := by
      rw [Int.add_emod]
      simp
    exact mod_add (mod_mul hj (ih j)) (ih (j+1))

def cyclicOp (q : Nat) (s : Seq) : Seq := prodDiff 0 q s

def isPlus (q : Nat) (s : Seq) : Prop := sameMod (q : Int) (cyclicOp q s) s

def isZero (q : Nat) (s : Seq) : Prop := sameMod (q : Int) (cyclicOp q s) (fun _ => 0)

theorem rBell_plus (q j : Nat) : isPlus q (fun n => rBell n (j : Int)) := by
  induction j with
  | zero =>
    unfold isPlus cyclicOp
    change sameMod (q : Int) (prodDiff 0 q (fun n => rBell n 0)) (fun n => rBell n 0)
    rw [rBell_chain]
    intro n
    simp only [Int.zero_add]
    simpa using rBell_mod (q : Int) 0 n
  | succ j ih =>
    have he : (fun n => rBell n ((j+1 : Nat) : Int)) = diff (j : Int) (fun n => rBell n (j : Int)) := by
      rw [rBell_diff]
      simp
    rw [he]
    unfold isPlus cyclicOp at *
    rw [prodDiff_comm]
    exact diff_mod ih _

def powSeq (j : Int) : Seq := fun n => j^n

theorem pow_diff (a j : Int) : diff a (powSeq j) = fun n => (j-a)*powSeq j n := by
  funext n
  simp only [diff, powSeq, Int.pow_succ, Int.sub_mul]
  rw [Int.mul_comm (j^n) j]

def scale (a : Int) (s : Seq) : Seq := fun n => a * s n

theorem diff_scale (j a : Int) (s : Seq) : diff j (scale a s) = scale a (diff j s) := by
  funext n
  simp only [diff, scale, Int.mul_sub, ← Int.mul_assoc]
  rw [Int.mul_comm j a]

theorem prodDiff_scale (j a : Int) (d : Nat) (s : Seq) :
    prodDiff j d (scale a s) = scale a (prodDiff j d s) := by
  induction d generalizing j s with
  | zero => rfl
  | succ d ih => simp only [prodDiff, diff_scale, ih]

theorem prodDiff_zero (j : Int) (d : Nat) : prodDiff j d (fun _ => 0) = fun _ => 0 := by
  induction d generalizing j with
  | zero => rfl
  | succ d ih =>
    simp only [prodDiff]
    have hz : diff j (fun _ => 0) = fun _ => 0 := by
      funext n
      simp [diff]
    rw [hz, ih]

theorem prodDiff_splits (j : Int) (a b : Nat) (s : Seq) :
    prodDiff j (a+b) s = prodDiff (j+(a:Int)) b (prodDiff j a s) := by
  induction a generalizing j s with
  | zero => simp [prodDiff]
  | succ a ih =>
    rw [show a+1+b = (a+b)+1 by omega]
    simp only [prodDiff]
    rw [ih]
    congr 1
    omega

theorem pow_zero_mod (q : Nat) (hq : 0 < q) (j : Nat) : isZero q (powSeq (j : Int)) := by
  let r := j % q
  have hr : r < q := Nat.mod_lt j hq
  have hsplit : q = r + 1 + (q-r-1) := by omega
  have hz : sameMod (q : Int) (diff (r : Int) (powSeq (j : Int))) (fun _ => 0) := by
    intro n
    rw [pow_diff]
    have hm : ((j : Int)-(r : Int)) % (q : Int) = 0 := by
      rw [Int.sub_emod, ← Int.natCast_emod]
      simp [r]
    have h := mod_mul (c := powSeq (j:Int) n) (d := powSeq (j:Int) n) (b := 0) (by simpa using hm) rfl
    simpa using h
  have he : cyclicOp q (powSeq (j:Int)) =
      prodDiff ((r:Int)+1) (q-r-1) (prodDiff 0 r (diff (r:Int) (powSeq (j:Int)))) := by
    unfold cyclicOp
    calc
      _ = prodDiff 0 (r+1+(q-r-1)) (powSeq (j:Int)) := congrArg (fun d => prodDiff 0 d (powSeq (j:Int))) hsplit
      _ = _ := by
        have hf : prodDiff 0 (r+1) (powSeq (j:Int)) =
            prodDiff 0 r (diff (r:Int) (powSeq (j:Int))) := by
          calc
            _ = prodDiff (0+(r:Int)) 1 (prodDiff 0 r (powSeq (j:Int))) := prodDiff_splits 0 r 1 _
            _ = diff (r:Int) (prodDiff 0 r (powSeq (j:Int))) := by simp [prodDiff]
            _ = _ := (prodDiff_comm (r:Int) 0 r _).symm
        rw [prodDiff_splits 0 (r+1) (q-r-1), hf]
        simp
  unfold isZero
  rw [he]
  have h := prodDiff_mod (prodDiff_mod hz 0 r) ((r:Int)+1) (q-r-1)
  simpa only [prodDiff_zero] using h

-- Forward differences in the auxiliary parameter encode multiplication by (e^x-1)^k.
def forward (base : Nat → Seq) : Nat → Nat → Seq
  | 0, j => base j
  | k+1, j => subSeq (forward base k (j+1)) (forward base k j)

def inclusive (k : Nat) : Seq := forward (fun j n => rBell n (j:Int)) k 0

def ordered (k : Nat) : Seq := forward (fun j => powSeq (j:Int)) k 0

def strict (k : Nat) : Seq := subSeq (inclusive k) (ordered k)

theorem forward_plus (q : Nat) (base : Nat → Seq) (h : ∀ j, isPlus q (base j))
    (k j : Nat) : isPlus q (forward base k j) := by
  induction k generalizing j with
  | zero => exact h j
  | succ k ih =>
    unfold isPlus cyclicOp at *
    rw [forward, prodDiff_sub]
    exact sub_mod (ih (j+1)) (ih j)

theorem forward_zero (q : Nat) (base : Nat → Seq) (h : ∀ j, isZero q (base j))
    (k j : Nat) : isZero q (forward base k j) := by
  induction k generalizing j with
  | zero => exact h j
  | succ k ih =>
    unfold isZero cyclicOp at *
    rw [forward, prodDiff_sub]
    have h' := sub_mod (ih (j+1)) (ih j)
    intro n
    simpa [subSeq] using h' n

theorem inclusive_congruence (q k : Nat) : isPlus q (inclusive k) :=
  forward_plus q _ (rBell_plus q) k 0

theorem ordered_congruence (q k : Nat) (hq : 0 < q) : isZero q (ordered k) :=
  forward_zero q _ (pow_zero_mod q hq) k 0

theorem strict_projection (q k : Nat) (hq : 0 < q) :
    sameMod (q : Int) (cyclicOp q (strict k)) (inclusive k) := by
  unfold strict cyclicOp
  rw [prodDiff_sub]
  have h := sub_mod (inclusive_congruence q k) (ordered_congruence q k hq)
  intro n
  simpa only [cyclicOp, subSeq, Int.sub_zero] using h n

theorem strict_congruence (q k : Nat) (hq : 0 < q) :
    sameMod (q : Int) (subSeq (cyclicOp q (strict k)) (strict k)) (ordered k) := by
  have h := sub_mod (strict_projection q k hq) (show sameMod (q:Int) (strict k) (strict k) from fun _ => rfl)
  have he : subSeq (inclusive k) (strict k) = ordered k := by
    funext n
    simp only [strict, subSeq]
    omega
  rw [he] at h
  exact h

-- A source bridge: literal weighted Stirling sums, not merely an abstract recurrence.
def deltaVal : Nat → (Nat → Int) → Nat → Int
  | 0, f, j => f j
  | k+1, f, j => deltaVal k f (j+1) - deltaVal k f j

theorem forward_val (base : Nat → Seq) (k j n : Nat) :
    forward base k j n = deltaVal k (fun i => base i n) j := by
  induction k generalizing j with
  | zero => rfl
  | succ k ih => simp only [forward, subSeq, deltaVal, ih]

theorem delta_add (k j : Nat) (f g : Nat → Int) :
    deltaVal k (fun x => f x + g x) j = deltaVal k f j + deltaVal k g j := by
  induction k generalizing j with
  | zero => rfl
  | succ k ih => simp only [deltaVal, ih]; omega

theorem delta_shift (k j : Nat) (f : Nat → Int) :
    deltaVal k (fun x => f (x+1)) j = deltaVal k f (j+1) := by
  induction k generalizing j with
  | zero => rfl
  | succ k ih => simp only [deltaVal, ih]

theorem delta_mul (k j : Nat) (f : Nat → Int) :
    deltaVal (k+1) (fun x => (x:Int) * f x) j =
      (j:Int)*deltaVal (k+1) f j + ((k:Int)+1)*deltaVal k f (j+1) := by
  induction k generalizing j with
  | zero =>
    simp only [deltaVal, Int.natCast_succ, Int.natCast_zero, Int.zero_add, Int.one_mul,
      Int.add_mul, Int.mul_sub]
    omega
  | succ k ih =>
    calc
      _ = deltaVal (k+1) (fun x => (x:Int)*f x) (j+1) -
          deltaVal (k+1) (fun x => (x:Int)*f x) j := rfl
      _ = _ := by
        rw [ih, ih]
        rw [show ((k+1:Nat):Int) = (k:Int)+1 by simp]
        rw [show ((j+1:Nat):Int) = (j:Int)+1 by simp]
        -- Express only the outer forward differences.
        rw [show deltaVal (k+1+1) f j = deltaVal (k+1) f (j+1) - deltaVal (k+1) f j by rfl]
        rw [show deltaVal k f (j+1+1) = deltaVal (k+1) f (j+1) + deltaVal k f (j+1) by
          simp only [deltaVal]; omega]
        simp only [Int.add_mul, Int.mul_add, Int.mul_sub, Int.one_mul]
        omega

theorem delta_const_succ (k j : Nat) (a : Int) : deltaVal (k+1) (fun _ => a) j = 0 := by
  induction k generalizing j with
  | zero => simp [deltaVal]
  | succ k ih =>
    change deltaVal (k+1) (fun _ => a) (j+1) - deltaVal (k+1) (fun _ => a) j = 0
    rw [ih, ih, Int.sub_self]

theorem inclusive_initial (k : Nat) : inclusive k 0 = if k=0 then 1 else 0 := by
  unfold inclusive
  rw [forward_val]
  cases k with
  | zero => rfl
  | succ k => simp only [rBell, Nat.succ_ne_zero, ite_false]; exact delta_const_succ k 0 1

theorem inclusive_recur_zero (n : Nat) : inclusive 0 (n+1) = inclusive 0 n + inclusive 1 n := by
  unfold inclusive
  simp only [forward, subSeq, rBell]
  simp
  omega

theorem inclusive_recur_succ (n k : Nat) :
    inclusive (k+1) (n+1) = inclusive (k+2) n + ((k:Int)+2)*inclusive (k+1) n +
      ((k:Int)+1)*inclusive k n := by
  unfold inclusive
  simp only [forward_val]
  simp only [rBell, delta_add]
  rw [delta_mul]
  rw [show (fun x : Nat => rBell n ((x:Int)+1)) = (fun x : Nat => rBell n ((x+1:Nat):Int)) by funext x; simp]
  rw [delta_shift (k+1) 0 (fun x => rBell n (x:Int))]
  have he (d : Nat) : deltaVal d (fun x => rBell n (x:Int)) 1 =
      deltaVal (d+1) (fun x => rBell n (x:Int)) 0 + deltaVal d (fun x => rBell n (x:Int)) 0 := by
    change deltaVal d (fun x => rBell n (x:Int)) 1 =
      (deltaVal d (fun x => rBell n (x:Int)) 1 - deltaVal d (fun x => rBell n (x:Int)) 0) + deltaVal d (fun x => rBell n (x:Int)) 0
    omega
  rw [show 0+1=1 by rfl, he k, he (k+1)]
  rw [show k+1+1=k+2 by omega]
  simp only [Int.natCast_zero, Int.zero_mul, Int.zero_add, Int.mul_add, Int.add_mul, Int.one_mul]
  omega

theorem ordered_initial (k : Nat) : ordered k 0 = if k=0 then 1 else 0 := by
  unfold ordered
  rw [forward_val]
  cases k with
  | zero => rfl
  | succ k => simp only [powSeq, Int.pow_zero, Nat.succ_ne_zero, ite_false]; exact delta_const_succ k 0 1

theorem ordered_recur_zero (n : Nat) : ordered 0 (n+1) = 0 := by
  simp [ordered, forward, powSeq, Int.pow_succ]

theorem ordered_recur_succ (n k : Nat) :
    ordered (k+1) (n+1) = ((k:Int)+1)*(ordered (k+1) n + ordered k n) := by
  unfold ordered
  simp only [forward_val, powSeq, Int.pow_succ]
  rw [show (fun x : Nat => (x:Int)^n * (x:Int)) = (fun x : Nat => (x:Int)*(x:Int)^n) by
    funext x; exact Int.mul_comm ..]
  rw [delta_mul]
  simp only [Int.natCast_zero, Int.zero_mul, Int.zero_add]
  congr 1
  simp only [deltaVal]
  omega

-- Standard recurrence defining Stirling numbers of the second kind.
def stirling : Nat → Nat → Int
  | 0, b => if b=0 then 1 else 0
  | n+1, 0 => 0
  | n+1, b+1 => ((b:Int)+1)*stirling n (b+1)+stirling n b

def factorial : Nat → Int
  | 0 => 1
  | k+1 => ((k:Int)+1)*factorial k

theorem stirling_high (n b : Nat) (h : n < b) : stirling n b = 0 := by
  induction n generalizing b with
  | zero => simp [stirling, show b≠0 by omega]
  | succ n ih =>
    cases b with
    | zero => omega
    | succ b => simp only [stirling, ih b (by omega), ih (b+1) (by omega), Int.mul_zero, Int.add_zero]

theorem ordered_stirling (n k : Nat) : ordered k n = factorial k * stirling n k := by
  induction n generalizing k with
  | zero => simp only [ordered_initial, stirling]; split <;> simp_all [factorial]
  | succ n ih =>
    cases k with
    | zero => simp [ordered_recur_zero, stirling]
    | succ k =>
      rw [ordered_recur_succ, ih, ih, stirling, factorial]
      simp only [Int.mul_add, Int.mul_assoc]
      ac_rfl

-- Falling factorial is a polynomial over the integers (zero for natural b<k).
def falling (b : Int) : Nat → Int
  | 0 => 1
  | k+1 => (b-(k:Int))*falling b k

theorem falling_shift (b : Int) (k : Nat) :
    falling (b+1) (k+1) = (b+1)*falling b k := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    change (b+1-((k+1:Nat):Int))*falling (b+1) (k+1) = (b+1)*((b-(k:Int))*falling b k)
    rw [ih, Int.natCast_succ, show b+1-((k:Int)+1) = b-(k:Int) by omega]
    ac_rfl

theorem falling_diff (b : Int) (k : Nat) :
    falling (b+1) (k+1) = falling b (k+1) + ((k:Int)+1)*falling b k := by
  rw [falling_shift, falling]
  simp only [Int.add_mul, Int.sub_mul, Int.one_mul]
  omega

theorem falling_times (b : Int) (k : Nat) :
    b*falling b k = falling b (k+1) + (k:Int)*falling b k := by
  simp only [falling, Int.sub_mul]
  omega

theorem falling_high (b k : Nat) (h : b < k) : falling (b:Int) k = 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [falling]
    by_cases h' : b < k
    · rw [ih h']; simp
    · have he : b=k := by omega
      rw [he]; simp

theorem falling_zero_succ (k : Nat) : falling 0 (k+1) = 0 := by
  exact falling_high 0 (k+1) (by omega)

def sumRange (f : Nat → Int) : Nat → Int
  | 0 => 0
  | b+1 => sumRange f b + f b

theorem sumRange_congr (f g : Nat → Int) (m : Nat) (h : ∀ b, b < m → f b = g b) :
    sumRange f m = sumRange g m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [sumRange]
    rw [ih (fun b hb => h b (by omega)), h m (by omega)]

theorem sumRange_add (f g : Nat → Int) (m : Nat) :
    sumRange (fun b => f b + g b) m = sumRange f m + sumRange g m := by
  induction m with
  | zero => simp [sumRange]
  | succ m ih => simp only [sumRange, ih]; omega

theorem sumRange_mul (c : Int) (f : Nat → Int) (m : Nat) :
    sumRange (fun b => c*f b) m = c*sumRange f m := by
  induction m with
  | zero => simp [sumRange]
  | succ m ih => simp only [sumRange, ih, Int.mul_add]

theorem sumRange_shift (f : Nat → Int) (m : Nat) :
    sumRange f (m+1) = f 0 + sumRange (fun b => f (b+1)) m := by
  induction m with
  | zero => simp [sumRange]
  | succ m ih =>
    change sumRange f (m+1) + f (m+1) = f 0 + (sumRange (fun b => f (b+1)) m + f (m+1))
    rw [ih, Int.add_assoc]

def moment (n : Nat) (f : Nat → Int) : Int := sumRange (fun b => stirling n b * f b) (n+1)

theorem moment_recur (n : Nat) (f : Nat → Int) :
    moment (n+1) f = moment n (fun b => (b:Int)*f b + f (b+1)) := by
  unfold moment
  rw [sumRange_shift (fun b => stirling (n+1) b*f b) (n+1)]
  simp only [stirling, Int.zero_mul, Int.zero_add]
  have h : sumRange (fun b => (((b:Int)+1)*stirling n (b+1) + stirling n b)*f (b+1)) (n+1) =
      sumRange (fun b => ((b:Int)+1)*stirling n (b+1)*f (b+1) + stirling n b*f (b+1)) (n+1) := by
    apply sumRange_congr
    intro b hb
    rw [Int.add_mul]
  rw [h, sumRange_add]
  have h0 : sumRange (fun b => ((b:Int)+1)*stirling n (b+1)*f (b+1)) (n+1) =
      sumRange (fun b => (b:Int)*stirling n b*f b) (n+1) := by
    let g : Nat → Int := fun b => (b:Int)*stirling n b*f b
    have he := sumRange_shift g (n+1)
    have hz : g 0 = 0 := by simp [g]
    have hn : g (n+1) = 0 := by simp [g, stirling_high n (n+1) (by omega)]
    have he2 : sumRange g (n+1+1) = sumRange g (n+1) := by
      change sumRange g (n+1) + g (n+1) = sumRange g (n+1)
      rw [hn, Int.add_zero]
    rw [he2,hz,Int.zero_add] at he
    have hg : (fun b => g (b+1)) = (fun b : Nat => ((b:Int)+1)*stirling n (b+1)*f (b+1)) := by
      funext b
      simp [g]
    rw [hg] at he
    exact he.symm
  rw [h0]
  rw [← sumRange_add]
  apply sumRange_congr
  intro b hb
  rw [Int.mul_add]
  ac_rfl

def literalInclusive (n k : Nat) : Int := moment n (fun b => falling (b:Int) k)

theorem literal_recur_zero (n : Nat) : literalInclusive (n+1) 0 = literalInclusive n 0 + literalInclusive n 1 := by
  unfold literalInclusive
  rw [moment_recur]
  simp only [falling, Int.natCast_zero, Int.sub_zero, Int.mul_one]
  unfold moment
  rw [← sumRange_add]
  apply sumRange_congr
  intro b hb
  rw [Int.mul_add]
  simp
  omega

theorem literal_recur_succ (n k : Nat) :
    literalInclusive (n+1) (k+1) = literalInclusive n (k+2) +
      ((k:Int)+2)*literalInclusive n (k+1) + ((k:Int)+1)*literalInclusive n k := by
  unfold literalInclusive
  rw [moment_recur]
  have h : (fun b : Nat => (b:Int)*falling (b:Int) (k+1) + falling ((b+1:Nat):Int) (k+1)) =
      (fun b : Nat => falling (b:Int) (k+2) + ((k:Int)+2)*falling (b:Int) (k+1) +
        ((k:Int)+1)*falling (b:Int) k) := by
    funext b
    rw [Int.natCast_succ, falling_times, falling_diff]
    simp only [Int.natCast_succ, Int.add_mul, Int.one_mul]
    rw [show k+1+1=k+2 by omega]
    omega
  rw [h]
  unfold moment
  rw [← sumRange_mul, ← sumRange_add, ← sumRange_mul, ← sumRange_add]
  apply sumRange_congr
  intro b hb
  change stirling n b * (falling (b:Int) (k+2) + ((k:Int)+2)*falling (b:Int) (k+1) + ((k:Int)+1)*falling (b:Int) k) =
    stirling n b * falling (b:Int) (k+2) + ((k:Int)+2)*(stirling n b*falling (b:Int) (k+1)) + ((k:Int)+1)*(stirling n b*falling (b:Int) k)
  rw [Int.mul_add, Int.mul_add]
  ac_rfl

theorem literal_initial (k : Nat) : literalInclusive 0 k = if k=0 then 1 else 0 := by
  unfold literalInclusive moment
  cases k with
  | zero => simp [sumRange, stirling, falling]
  | succ k => simp [sumRange, stirling, falling_zero_succ]

theorem inclusive_stirling (n k : Nat) : inclusive k n = literalInclusive n k := by
  induction n generalizing k with
  | zero => rw [inclusive_initial, literal_initial]
  | succ n ih =>
    cases k with
    | zero => rw [inclusive_recur_zero, literal_recur_zero, ih, ih]
    | succ k => rw [inclusive_recur_succ, literal_recur_succ, ih, ih, ih]

-- This definition is exactly the restricted m>=1 weighted Stirling sum: the m=0
-- term is factorial k * stirling n k, and falling factors vanish for b<k.
def literalStrict (k : Nat) : Seq := fun n => literalInclusive n k - factorial k*stirling n k

theorem strict_literal (k : Nat) : strict k = literalStrict k := by
  funext n
  simp only [strict, subSeq, literalStrict, inclusive_stirling, ordered_stirling]

theorem literal_strict_congruence (q k : Nat) (hq : 0 < q) :
    sameMod (q : Int) (subSeq (cyclicOp q (literalStrict k)) (literalStrict k))
      (fun n => factorial k * stirling n k) := by
  rw [← strict_literal]
  have h := strict_congruence q k hq
  intro n
  simpa only [ordered_stirling] using h n

-- Factorial divisibility, needed to formalize the total sum over k>=1.
def choose : Nat → Nat → Int
  | 0, k => if k=0 then 1 else 0
  | b+1, 0 => 1
  | b+1, k+1 => choose b (k+1) + choose b k

theorem falling_choose (b k : Nat) : falling (b:Int) k = factorial k * choose b k := by
  induction b generalizing k with
  | zero =>
    cases k with
    | zero => rfl
    | succ k => simp [choose, falling_zero_succ]
  | succ b ih =>
    cases k with
    | zero => simp [falling, factorial, choose]
    | succ k =>
      rw [Int.natCast_succ, falling_diff, ih, ih, choose]
      rw [Int.mul_add]
      rw [show factorial (k+1) = ((k:Int)+1)*factorial k by rfl]
      simp only [Int.mul_assoc]

theorem inclusive_factor (n k : Nat) : literalInclusive n k = factorial k * moment n (fun b => choose b k) := by
  unfold literalInclusive moment
  rw [← sumRange_mul]
  apply sumRange_congr
  intro b hb
  simp only [falling_choose]
  ac_rfl

theorem factorial_zero (q k : Nat) (hq : 0<q) (hk : q≤k) : factorial k % (q:Int) = 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [factorial]
    by_cases h : q≤k
    · have h' := ih h
      rw [Int.mul_emod, h', Int.mul_zero, Int.zero_emod]
    · have he : k+1=q := by omega
      have he' : (k:Int)+1 = (q:Int) := by omega
      rw [he', Int.mul_emod_right]

theorem literal_strict_zero (q n k : Nat) (hq : 0<q) (hk : q≤k) : literalStrict k n % (q:Int) = 0 := by
  unfold literalStrict
  rw [inclusive_factor, ← Int.mul_sub, Int.mul_emod, factorial_zero q k hq hk, Int.zero_mul, Int.zero_emod]

theorem ordered_zero (q n k : Nat) (hq : 0<q) (hk : q≤k) : ordered k n % (q:Int) = 0 := by
  rw [ordered_stirling, Int.mul_emod, factorial_zero q k hq hk, Int.zero_mul, Int.zero_emod]

theorem literal_strict_high (n k : Nat) (h : n<k) : literalStrict k n = 0 := by
  unfold literalStrict literalInclusive moment
  rw [stirling_high n k h, Int.mul_zero, Int.sub_zero]
  have he : sumRange (fun b => stirling n b*falling (b:Int) k) (n+1) = sumRange (fun _ => 0) (n+1) := by
    apply sumRange_congr
    intro b hb
    rw [falling_high b k (by omega), Int.mul_zero]
  rw [he]
  have hz (m : Nat) : sumRange (fun _ => 0) m = 0 := by
    induction m with
    | zero => rfl
    | succ m ih => rw [sumRange, ih, Int.add_zero]
  exact hz _

theorem sumRange_mod_tail (q : Int) (f : Nat→Int) (a b : Nat)
    (h : ∀ i, a≤i → f i % q = 0) : sumRange f (a+b) % q = sumRange f a % q := by
  induction b with
  | zero => rfl
  | succ b ih =>
    rw [show a+(b+1)=a+b+1 by omega, sumRange, Int.add_emod, ih, h (a+b) (by omega), Int.add_zero, Int.emod_emod]

def addSeq (s t : Seq) : Seq := fun n => s n + t n

theorem diff_add (j : Int) (s t : Seq) : diff j (addSeq s t) = addSeq (diff j s) (diff j t) := by
  funext n
  simp only [diff, addSeq, Int.mul_add]
  omega

theorem prodDiff_add (j : Int) (d : Nat) (s t : Seq) :
    prodDiff j d (addSeq s t) = addSeq (prodDiff j d s) (prodDiff j d t) := by
  induction d generalizing j s t with
  | zero => rfl
  | succ d ih => simp only [prodDiff, diff_add, ih]

def sumSeq (s : Nat→Seq) (m : Nat) : Seq := fun n => sumRange (fun i => s i n) m

theorem sumSeq_succ (s : Nat→Seq) (m : Nat) : sumSeq s (m+1) = addSeq (sumSeq s m) (s m) := rfl

theorem prodDiff_sum (j : Int) (d : Nat) (s : Nat→Seq) (m : Nat) :
    prodDiff j d (sumSeq s m) = sumSeq (fun i => prodDiff j d (s i)) m := by
  induction m with
  | zero => exact prodDiff_zero j d
  | succ m ih => rw [sumSeq_succ, prodDiff_add, ih, sumSeq_succ]

theorem sumSeq_mod (q : Int) (s t : Nat→Seq) (h : ∀ i, sameMod q (s i) (t i)) (m : Nat) :
    sameMod q (sumSeq s m) (sumSeq t m) := by
  induction m with
  | zero => intro n; rfl
  | succ m ih =>
    intro n
    exact mod_add (ih n) (h m n)

def literalTotal : Seq := fun n => sumRange (fun i => literalStrict (i+1) n) n

def orderedTotal : Seq := fun n => sumRange (fun i => ordered (i+1) n) n

theorem total_truncate (q : Nat) (hq : 0<q) : sameMod (q:Int) literalTotal (sumSeq (fun i => literalStrict (i+1)) q) := by
  intro n
  unfold literalTotal sumSeq
  by_cases h : q≤n
  · have he : n=q+(n-q) := by omega
    calc
      _ = sumRange (fun i => literalStrict (i+1) n) (q+(n-q)) % (q:Int) := congrArg (fun m => sumRange (fun i => literalStrict (i+1) n) m % (q:Int)) he
      _ = _ := sumRange_mod_tail _ _ q (n-q) (fun i hi => literal_strict_zero q n (i+1) hq (by omega))
  · have he : q=n+(q-n) := by omega
    symm
    calc
      _ = sumRange (fun i => literalStrict (i+1) n) (n+(q-n)) % (q:Int) := congrArg (fun m => sumRange (fun i => literalStrict (i+1) n) m % (q:Int)) he
      _ = _ := sumRange_mod_tail _ _ n (q-n) (fun i hi => by rw [literal_strict_high n (i+1) (by omega), Int.zero_emod])

theorem orderedTotal_truncate (q : Nat) (hq : 0<q) : sameMod (q:Int) orderedTotal (sumSeq (fun i => ordered (i+1)) q) := by
  intro n
  unfold orderedTotal sumSeq
  by_cases h : q≤n
  · have he : n=q+(n-q) := by omega
    calc
      _ = sumRange (fun i => ordered (i+1) n) (q+(n-q)) % (q:Int) := congrArg (fun m => sumRange (fun i => ordered (i+1) n) m % (q:Int)) he
      _ = _ := sumRange_mod_tail _ _ q (n-q) (fun i hi => ordered_zero q n (i+1) hq (by omega))
  · have he : q=n+(q-n) := by omega
    symm
    calc
      _ = sumRange (fun i => ordered (i+1) n) (n+(q-n)) % (q:Int) := congrArg (fun m => sumRange (fun i => ordered (i+1) n) m % (q:Int)) he
      _ = _ := sumRange_mod_tail _ _ n (q-n) (fun i hi => by rw [ordered_stirling, stirling_high n (i+1) (by omega), Int.mul_zero, Int.zero_emod])

theorem sumSeq_sub (s t : Nat→Seq) (m : Nat) : subSeq (sumSeq s m) (sumSeq t m) = sumSeq (fun i => subSeq (s i) (t i)) m := by
  induction m with
  | zero => funext n; rfl
  | succ m ih =>
    rw [sumSeq_succ, sumSeq_succ, sumSeq_succ, ← ih]
    funext n
    simp only [addSeq, subSeq]
    omega

theorem literal_total_congruence (q : Nat) (hq : 0<q) :
    sameMod (q:Int) (subSeq (cyclicOp q literalTotal) literalTotal) orderedTotal := by
  have ht := total_truncate q hq
  have ho := orderedTotal_truncate q hq
  have h := sub_mod (prodDiff_mod ht 0 q) ht
  unfold cyclicOp
  intro n
  calc
    _ = subSeq (prodDiff 0 q (sumSeq (fun i => literalStrict (i+1)) q)) (sumSeq (fun i => literalStrict (i+1)) q) n % (q:Int) := h n
    _ = sumSeq (fun i => subSeq (cyclicOp q (literalStrict (i+1))) (literalStrict (i+1))) q n % (q:Int) := by
      rw [prodDiff_sum, sumSeq_sub]
      rfl
    _ = sumSeq (fun i => ordered (i+1)) q n % (q:Int) := by
      apply sumSeq_mod (q:Int) _ _ _ q n
      intro i m
      have h' := literal_strict_congruence q (i+1) hq m
      simpa only [ordered_stirling] using h'
    _ = _ := (ho n).symm

#print axioms literal_strict_congruence
#print axioms literal_total_congruence
end MixedBell

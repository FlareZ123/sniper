import Std
namespace MollerReview21

-- A composition is formed by either cutting or extending its first run.
def extend : List Nat → List (List Nat)
  | [] => [[1]]
  | a :: as => [1 :: a :: as, (a+1) :: as]

def compositions : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (compositions n).flatMap extend

def PositiveParts (b : List Nat) : Prop := ∀ x ∈ b, 0 < x

def predecessor : List Nat → List Nat
  | [] => []
  | 0 :: as => as
  | 1 :: as => as
  | (a+2) :: as => (a+1) :: as

theorem extend_properties (a b : List Nat) (ha : PositiveParts a)
    (hb : b ∈ extend a) :
    b.sum = a.sum+1 ∧ PositiveParts b ∧ predecessor b=a := by
  cases a with
  | nil =>
    simp [extend] at hb
    subst b
    simp [PositiveParts, predecessor]
  | cons x xs =>
    simp only [extend, List.mem_cons, List.not_mem_nil, or_false] at hb
    have hx : 0 < x := ha x (by simp)
    rcases hb with rfl | rfl
    · refine ⟨?_, ?_, rfl⟩
      · simp only [List.sum_cons]
        omega
      · intro t ht
        rcases List.mem_cons.mp ht with rfl | h
        · decide
        · exact ha t h
    · refine ⟨?_, ?_, ?_⟩
      · simp only [List.sum_cons]
        omega
      · intro t ht
        rcases List.mem_cons.mp ht with rfl | h
        · omega
        · exact ha t (List.mem_cons.mpr (Or.inr h))
      · cases x with
        | zero => omega
        | succ x => rfl

theorem extend_inverse (b : List Nat) (hb : PositiveParts b) (hn : b ≠ []) :
    b ∈ extend (predecessor b) ∧ PositiveParts (predecessor b) ∧
    b.sum = (predecessor b).sum+1 := by
  cases b with
  | nil => contradiction
  | cons x xs =>
    have hx := hb x (by simp)
    cases x with
    | zero => omega
    | succ x =>
      cases x with
      | zero =>
        change (1::xs) ∈ extend xs ∧ PositiveParts xs ∧ (1::xs).sum=xs.sum+1
        refine ⟨?_, ?_, ?_⟩
        · cases xs <;> simp [extend]
        · intro t ht
          exact hb t (List.mem_cons.mpr (Or.inr ht))
        · simp only [List.sum_cons]; omega
      | succ x =>
        change ((x+2)::xs) ∈ extend ((x+1)::xs) ∧ PositiveParts ((x+1)::xs) ∧
          ((x+2)::xs).sum=((x+1)::xs).sum+1
        refine ⟨?_, ?_, ?_⟩
        · simp [extend]
        · intro t ht
          rcases List.mem_cons.mp ht with rfl | h
          · omega
          · exact hb t (List.mem_cons.mpr (Or.inr h))
        · simp only [List.sum_cons]; omega

theorem compositions_exact (n : Nat) (b : List Nat) :
    b ∈ compositions n ↔ b.sum=n ∧ PositiveParts b := by
  induction n generalizing b with
  | zero =>
    constructor
    · intro h
      simp [compositions] at h
      subst b
      simp [PositiveParts]
    · intro h
      cases b with
      | nil => simp [compositions]
      | cons x xs =>
        have hx := h.2 x (by simp)
        simp only [List.sum_cons] at h
        omega
  | succ n ih =>
    rw [compositions, List.mem_flatMap]
    constructor
    · rintro ⟨a, ha, hb⟩
      have ha' := (ih a).mp ha
      have hp := extend_properties a b ha'.2 hb
      exact ⟨by omega, hp.2.1⟩
    · rintro ⟨hs,hp⟩
      have hn : b ≠ [] := by
        intro e
        subst b
        simp at hs
      have h := extend_inverse b hp hn
      refine ⟨predecessor b, (ih _).mpr ⟨?_,h.2.1⟩,h.1⟩
      omega

theorem extend_nodup (b : List Nat) : (extend b).Nodup := by
  cases b with
  | nil => simp [extend]
  | cons x xs =>
    simp [extend, List.nodup_cons]

theorem flatMap_nodup_of_parent (l : List (List Nat)) (hl : l.Nodup)
    (hp : ∀ a ∈ l, PositiveParts a) : (l.flatMap extend).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h := List.nodup_cons.mp hl
    have ha := hp a (by simp)
    have htail : ∀ b ∈ l, PositiveParts b := fun b hb => hp b (List.mem_cons.mpr (Or.inr hb))
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨extend_nodup a, ih h.2 htail, ?_⟩
    intro x hx y hy he
    subst y
    obtain ⟨b,hb,hbx⟩ := List.mem_flatMap.mp hy
    have h1 := (extend_properties a x ha hx).2.2
    have h2 := (extend_properties b x (htail b hb) hbx).2.2
    have e : a=b := h1.symm.trans h2
    exact h.1 (e.symm ▸ hb)

theorem compositions_nodup (n : Nat) : (compositions n).Nodup := by
  induction n with
  | zero => simp [compositions]
  | succ n ih =>
    rw [compositions]
    exact flatMap_nodup_of_parent _ ih (fun a ha => ((compositions_exact n a).mp ha).2)

def qfactorial (q : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => qfactorial q n * ((q^(n+1)-1)/(q-1))

def halfSquare (n : Nat) : Nat := n*(n-1)/2

def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => choose n d * (n-d)/(d+1)

-- Literal integer alternating composition sum from MO463166.
-- In the intended domain q is a prime power >= 2. The q-multinomial
-- denominator divides the numerator by the finite-field flag count.
def term (m q d : Nat) (b : List Nat) : Int :=
  let B := (b.map halfSquare).sum
  let A := qfactorial q m
  let den := (b.map (qfactorial q)).foldl (· * ·) 1
  let coefficient := A / den * q^B * choose (q^(halfSquare m - B)) d
  if (m-b.length)%2 = 0 then coefficient else -(coefficient : Int)

def S (m q d : Nat) : Int := ((compositions m).map (term m q d)).sum

-- These values are evaluated from the source formula, not a pre-collected
-- three- or five-monomial specialization.
theorem exact_source_32 :
    S 3 2 0 = 1 ∧ S 3 2 1 = 64 ∧ S 3 2 2 = 420 ∧
    S 3 2 3 = 1064 ∧ S 3 2 4 = 1442 ∧ S 3 2 5 = 1176 ∧
    S 3 2 6 = 588 ∧ S 3 2 7 = 168 ∧ S 3 2 8 = 21 ∧ S 3 2 9 = 0 := by decide

theorem exact_source_exception_32 :
    S 3 2 3 * S 3 2 3 - S 3 2 2 * S 3 2 4 = 526456 ∧
    S 3 2 4 * S 3 2 4 - S 3 2 3 * S 3 2 5 = 828100 := by decide

theorem exact_source_exception_42 :
    S 4 2 5 * S 4 2 5 - S 4 2 4 * S 4 2 6 = 1080938904741337600 := by decide

-- A rounded componentwise midpoint remains inside the actual constraint set.
def E (m : Nat) (r : Int) (x : Fin m → Int) : Prop :=
  (∀ i, 0 ≤ x i) ∧ (∀ (i j : Fin m), j.val = i.val+1 → x j - x i < r)

def midLo {m : Nat} (x y : Fin m → Int) (i : Fin m) : Int := (x i+y i)/2
def midHi {m : Nat} (x y : Fin m → Int) (i : Fin m) : Int := (x i+y i+1)/2

theorem midpoint_constraint {m : Nat} {r : Int} {x y : Fin m → Int}
    (hx : E m (r-1) x) (hy : E m (r+1) y) :
    E m r (midLo x y) ∧ E m r (midHi x y) ∧
    ∀ i, midLo x y i + midHi x y i = x i + y i := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · intro i
    have a := hx.1 i
    have b := hy.1 i
    unfold midLo
    omega
  · intro i j hij
    have a := hx.2 i j hij
    have b := hy.2 i j hij
    unfold midLo
    omega
  · intro i
    have a := hx.1 i
    have b := hy.1 i
    unfold midHi
    omega
  · intro i j hij
    have a := hx.2 i j hij
    have b := hy.2 i j hij
    unfold midHi
    omega
  · intro i
    unfold midLo midHi
    omega

-- Exact strict scalar margin, after clearing 2(d+1).
theorem strict_scalar (d : Nat) :
    (2*d+1)*(2*d+1)*(d+1) = (2*(d+1))*(2*(d+1))*d+(d+1) := by
  grind


-- The lower estimate is obtained without real-number division.
-- T ≤ I + C*Tprev, N*Tprev ≤ T, and 2C(d+1) ≤ N.
theorem collision_lower (d N C T I Tprev : Nat)
    (hcoll : T ≤ I + C*Tprev)
    (hdup : N*Tprev ≤ T)
    (hsmall : d*(d-1)*(d+1) ≤ N)
    (hC : 2*C = d*(d-1)) :
    (2*d+1)*T ≤ (2*(d+1))*I := by
  have hc : (2*(d+1))*C ≤ N := by
    calc
      (2*(d+1))*C = (2*C)*(d+1) := by ac_rfl
      _ = d*(d-1)*(d+1) := by rw [hC]
      _ ≤ N := hsmall
  have h1 : (2*(d+1))*T ≤ (2*(d+1))*I + (2*(d+1))*(C*Tprev) := by
    rw [← Nat.mul_add]
    exact Nat.mul_le_mul_left _ hcoll
  have h2 : (2*(d+1))*(C*Tprev) ≤ T := by
    calc
      (2*(d+1))*(C*Tprev) = ((2*(d+1))*C)*Tprev := by ac_rfl
      _ ≤ N*Tprev := Nat.mul_le_mul_right Tprev hc
      _ ≤ T := hdup
  have he : (2*(d+1))*T = (2*d+1)*T+T := by grind
  rw [he] at h1
  exact Nat.le_of_add_le_add_right (Nat.le_trans h1 (Nat.add_le_add_left h2 _))

-- Low-d strict log-concavity from the exact integer tuple-count hypotheses.
-- f=(d-1)!, I=f*d*Y, and Tm,T,Tp are the admissible tuple counts.
theorem low_transfer (d f X Y Z Tm T Tp : Nat)
    (hd : 0 < d) (hf : 0 < f) (hX : 0 < X) (hZ : 0 < Z)
    (hLow : (2*d+1)*T ≤ (2*(d+1))*f*d*Y)
    (hTm : f*X ≤ Tm)
    (hTp : f*d*(d+1)*Z ≤ Tp)
    (hLog : Tm*Tp ≤ T*T) :
    X*Z < Y*Y := by
  let K := 2*d+1
  let L := 2*(d+1)
  have scalar : L*L*d < K*K*(d+1) := by
    dsimp [K,L]
    rw [strict_scalar]
    omega
  have h1 : (K*T)*(K*T) ≤ (L*f*d*Y)*(L*f*d*Y) :=
    Nat.mul_le_mul hLow hLow
  have h2 : (f*X)*(f*d*(d+1)*Z) ≤ T*T :=
    Nat.le_trans (Nat.mul_le_mul hTm hTp) hLog
  have h3 := Nat.mul_le_mul_left (K*K) h2
  have hp : 0 < f*f*d*X*Z :=
    Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hf hf) hd) hX) hZ
  have h4 := Nat.mul_lt_mul_of_pos_right scalar hp
  have hfinal : (L*f*d)*(L*f*d)*(X*Z) <
      (L*f*d)*(L*f*d)*(Y*Y) := by
    calc
      (L*f*d)*(L*f*d)*(X*Z) = (L*L*d)*(f*f*d*X*Z) := by ac_rfl
      _ < (K*K*(d+1))*(f*f*d*X*Z) := h4
      _ = (K*K)*((f*X)*(f*d*(d+1)*Z)) := by ac_rfl
      _ ≤ (K*K)*(T*T) := h3
      _ = (K*T)*(K*T) := by ac_rfl
      _ ≤ (L*f*d*Y)*(L*f*d*Y) := h1
      _ = (L*f*d)*(L*f*d)*(Y*Y) := by ac_rfl
  exact Nat.lt_of_mul_lt_mul_left hfinal

-- High-d lower estimate from the integer union bound for nonunique flags.
theorem unique_flag_lower (d B Y bad : Nat)
    (hcount : B ≤ Y+bad) (hbad : (2*(d+1))*bad ≤ B) :
    (2*d+1)*B ≤ (2*(d+1))*Y := by
  have h : (2*(d+1))*B ≤ (2*(d+1))*Y + (2*(d+1))*bad := by
    rw [← Nat.mul_add]
    exact Nat.mul_le_mul_left _ hcount
  have he : (2*(d+1))*B = (2*d+1)*B+B := by grind
  rw [he] at h
  exact Nat.le_of_add_le_add_right (Nat.le_trans h (Nat.add_le_add_left hbad _))

-- High-d strictness uses only (d+1)*Bm*Bp ≤ d*B².
theorem high_transfer (d X Y Z B Bm Bp : Nat)
    (hX : 0 < X) (hZ : 0 < Z)
    (hLow : (2*d+1)*B ≤ (2*(d+1))*Y)
    (hXm : X ≤ Bm) (hZp : Z ≤ Bp)
    (hLog : (d+1)*(Bm*Bp) ≤ d*(B*B)) :
    X*Z < Y*Y := by
  let K := 2*d+1
  let L := 2*(d+1)
  have scalar : L*L*d < K*K*(d+1) := by
    dsimp [K,L]
    rw [strict_scalar]
    omega
  have h1 : (K*B)*(K*B) ≤ (L*Y)*(L*Y) :=
    Nat.mul_le_mul hLow hLow
  have h2 : (d+1)*(X*Z) ≤ d*(B*B) :=
    Nat.le_trans (Nat.mul_le_mul_left (d+1) (Nat.mul_le_mul hXm hZp)) hLog
  have h3 := Nat.mul_le_mul_left (K*K) h2
  have h4 := Nat.mul_lt_mul_of_pos_right scalar (Nat.mul_pos hX hZ)
  have hfinal : (L*L*d)*(X*Z) < (L*L*d)*(Y*Y) := by
    calc
      (L*L*d)*(X*Z) < (K*K*(d+1))*(X*Z) := h4
      _ = (K*K)*((d+1)*(X*Z)) := by ac_rfl
      _ ≤ (K*K)*(d*(B*B)) := h3
      _ = d*((K*B)*(K*B)) := by ac_rfl
      _ ≤ d*((L*Y)*(L*Y)) := Nat.mul_le_mul_left d h1
      _ = (L*L*d)*(Y*Y) := by ac_rfl
  exact Nat.lt_of_mul_lt_mul_left hfinal

-- Bind the lower estimate to the transfer: only counting and midpoint
-- log-concavity hypotheses remain, rather than scalar strictness assumptions.
theorem collision_logconcave (d N C f X Y Z Tm T Tp : Nat)
    (hd : 0 < d) (hf : 0 < f) (hX : 0 < X) (hZ : 0 < Z)
    (hcoll : T ≤ f*d*Y+C*Tm) (hdup : N*Tm ≤ T)
    (hsmall : d*(d-1)*(d+1) ≤ N) (hC : 2*C = d*(d-1))
    (hTm : f*X ≤ Tm) (hTp : f*d*(d+1)*Z ≤ Tp)
    (hLog : Tm*Tp ≤ T*T) :
    X*Z < Y*Y := by
  apply low_transfer d f X Y Z Tm T Tp hd hf hX hZ _ hTm hTp hLog
  have h := collision_lower d N C T (f*d*Y) Tm hcoll hdup hsmall hC
  simpa only [Nat.mul_assoc] using h

theorem flag_logconcave (d X Y Z B Bm Bp bad : Nat)
    (hX : 0 < X) (hZ : 0 < Z)
    (hcount : B ≤ Y+bad) (hbad : (2*(d+1))*bad ≤ B)
    (hXm : X ≤ Bm) (hZp : Z ≤ Bp)
    (hLog : (d+1)*(Bm*Bp) ≤ d*(B*B)) :
    X*Z < Y*Y :=
  high_transfer d X Y Z B Bm Bp hX hZ
    (unique_flag_lower d B Y bad hcount hbad) hXm hZp hLog


-- Pascal coefficients and their exact ratio, independent of the multiplicative
-- evaluator used for the literal source statement above.
def pascal : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => pascal n k + pascal n (k+1)

theorem pascal_zero (n k : Nat) (h : n < k) : pascal n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [pascal]
      rw [ih k (by omega), ih (k+1) (by omega)]

theorem pascal_at_zero (n : Nat) : pascal n 0 = 1 := by cases n <;> rfl

theorem adjacent_pascal (n k : Nat) :
    (k+1)*pascal n (k+1) = (n-k)*pascal n k := by
  induction n generalizing k with
  | zero =>
    simp [pascal]
  | succ n ih =>
    cases k with
    | zero =>
      have old := ih 0
      rw [pascal_at_zero] at old
      simp only [Nat.zero_add, Nat.one_mul, Nat.sub_zero, Nat.mul_one] at old
      change 1 * pascal (n+1) 1 = (n+1)*1
      rw [pascal, pascal_at_zero, old]
      omega
    | succ k =>
      rw [pascal, pascal]
      have hsub : n+1-(k+1) = n-k := by omega
      rw [hsub]
      by_cases h : k < n
      · have a := ih k
        have b := ih (k+1)
        have c : n-k = n-(k+1)+1 := by omega
        calc
          (k+1+1)*(pascal n (k+1)+pascal n (k+1+1))
              = (k+1)*pascal n (k+1) + pascal n (k+1) +
                (k+1+1)*pascal n (k+1+1) := by grind
          _ = (n-k)*pascal n k + pascal n (k+1) +
                (n-(k+1))*pascal n (k+1) := by rw [a,b]
          _ = (n-k)*(pascal n k+pascal n (k+1)) := by
            rw [Nat.mul_add, c]
            grind
      · have a : pascal n (k+1) = 0 := pascal_zero n _ (by omega)
        have b : pascal n (k+1+1) = 0 := pascal_zero n _ (by omega)
        rw [a,b]
        have c : n-k=0 := by omega
        simp [c]

theorem choose_eq_pascal (n d : Nat) : choose n d = pascal n d := by
  induction d with
  | zero => rw [choose, pascal_at_zero]
  | succ d ih =>
    rw [choose, ih]
    have h := adjacent_pascal n d
    rw [Nat.mul_comm (pascal n d) (n-d), ← h, Nat.mul_div_cancel_left _ (by omega)]

theorem adjacent_choose (n d : Nat) :
    (d+1)*choose n (d+1) = (n-d)*choose n d := by
  simp only [choose_eq_pascal]
  exact adjacent_pascal n d

-- The exact ordinary-binomial quotient inequality needed by the high transfer.
theorem binomial_margin (n d : Nat) (hd : 1 ≤ d) (hn : d ≤ n) :
    (d+1)*(choose n (d-1)*choose n (d+1)) ≤ d*(choose n d*choose n d) := by
  have a := adjacent_choose n (d-1)
  have e : d-1+1=d := by omega
  rw [e] at a
  have b := adjacent_choose n d
  calc
    (d+1)*(choose n (d-1)*choose n (d+1))
        = choose n (d-1)*((d+1)*choose n (d+1)) := by ac_rfl
    _ = choose n (d-1)*((n-d)*choose n d) := by rw [b]
    _ = (n-d)*choose n (d-1)*choose n d := by ac_rfl
    _ ≤ (n-(d-1))*choose n (d-1)*choose n d :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega))
    _ = d*(choose n d*choose n d) := by
      rw [← a]
      ac_rfl

-- q^d times the number of d-subsets of an L-set is at most the number
-- of d-subsets of a qL-set. This establishes the flag-defect bound
-- even when d>L, without dividing by binomial coefficients.
theorem block_binomial (q L d : Nat) (hq : 1 ≤ q) :
    q^d*choose L d ≤ choose (q*L) d := by
  induction d with
  | zero => simp [choose]
  | succ d ih =>
    have hh : q*(L-d) ≤ q*L-d := by
      by_cases h : d ≤ L
      · have a : d ≤ q*d := by
          calc
            d = 1*d := by omega
            _ ≤ q*d := Nat.mul_le_mul_right _ hq
        rw [Nat.mul_sub]
        omega
      · have a : L-d=0 := by omega
        simp [a]
    have h1 := adjacent_choose L d
    have h2 := adjacent_choose (q*L) d
    apply Nat.le_of_mul_le_mul_left (c:=d+1) _ (by omega)
    calc
      (d+1)*(q^(d+1)*choose L (d+1))
          = q^d*q*((d+1)*choose L (d+1)) := by rw [Nat.pow_succ]; ac_rfl
      _ = q^d*q*((L-d)*choose L d) := by rw [h1]
      _ = (q*(L-d))*(q^d*choose L d) := by ac_rfl
      _ ≤ (q*L-d)*choose (q*L) d := Nat.mul_le_mul hh ih
      _ = (d+1)*choose (q*L) (d+1) := h2.symm

-- A complete checked high-d transfer from unique-flag counting inequalities.
-- X,Y,Z are consecutive admissible subset counts; A is # complete flags,
-- qL=N and L=N/q are the full and single-zero-position group sizes.
theorem high_from_flags (m q L d A X Y Z : Nat)
    (hq : 1 ≤ q) (hd : 1 ≤ d) (hn : d ≤ q*L)
    (hX : 0 < X) (hZ : 0 < Z)
    (hcount : A*choose (q*L) d ≤ Y + A*(m-1)*choose L d)
    (hXm : X ≤ A*choose (q*L) (d-1))
    (hZp : Z ≤ A*choose (q*L) (d+1))
    (hhigh : 2*(m-1)*(d+1) ≤ q^d) :
    X*Z < Y*Y := by
  have hb : (2*(d+1))*(A*(m-1)*choose L d) ≤ A*choose (q*L) d := by
    calc
      (2*(d+1))*(A*(m-1)*choose L d) = A*((2*(m-1)*(d+1))*choose L d) := by ac_rfl
      _ ≤ A*(q^d*choose L d) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hhigh)
      _ ≤ A*choose (q*L) d := Nat.mul_le_mul_left _ (block_binomial q L d hq)
  have hb2 := binomial_margin (q*L) d hd hn
  have hlog : (d+1)*((A*choose (q*L) (d-1))*(A*choose (q*L) (d+1)))
          ≤ d*((A*choose (q*L) d)*(A*choose (q*L) d)) := by
    calc
      _ = (A*A)*((d+1)*(choose (q*L) (d-1)*choose (q*L) (d+1))) := by ac_rfl
      _ ≤ (A*A)*(d*(choose (q*L) d*choose (q*L) d)) := Nat.mul_le_mul_left _ hb2
      _ = _ := by ac_rfl
  exact flag_logconcave d X Y Z _ _ _ _ hX hZ hcount hb hXm hZp hlog


-- The two sufficient regimes of the analytic proof.
def Low (m q d : Nat) : Prop := d*(d-1)*(d+1) ≤ q^(halfSquare m)
def High (m q d : Nat) : Prop := 2*(m-1)*(d+1) ≤ q^d

theorem low_mono (m q d e : Nat) (h : d ≤ e) (he : Low m q e) : Low m q d :=
  Nat.le_trans (Nat.mul_le_mul (Nat.mul_le_mul h (Nat.sub_le_sub_right h 1))
    (Nat.add_le_add_right h 1)) he

theorem high_step (m q d : Nat) (hq : 2 ≤ q) (h : High m q d) : High m q (d+1) := by
  unfold High at *
  rw [Nat.pow_succ]
  calc
    2*(m-1)*(d+1+1) ≤ 2*(m-1)*((d+1)*2) := Nat.mul_le_mul_left _ (by omega)
    _ = (2*(m-1)*(d+1))*2 := by ac_rfl
    _ ≤ q^d*2 := Nat.mul_le_mul_right _ h
    _ ≤ q^d*q := Nat.mul_le_mul_left _ hq

theorem high_mono (m q d e : Nat) (hq : 2 ≤ q) (hde : d ≤ e)
    (hd : High m q d) : High m q e := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hde
  clear hde
  induction k with
  | zero => simpa only [Nat.add_zero] using hd
  | succ k ih =>
    exact high_step m q (d+k) hq ih

theorem halfSquare_succ (m : Nat) : halfSquare (m+1) = halfSquare m + m := by
  unfold halfSquare
  have h : (m+1)*(m+1-1) = m*(m-1)+2*m := by
    cases m with
    | zero => decide
    | succ k =>
      rw [show k+1+1-1=k+1 by omega, show k+1-1=k by omega]
      grind
  rw [h, Nat.add_mul_div_left _ _ (by decide : 0 < 2)]

theorem halfSquare_large (m : Nat) (hm : 5 ≤ m) : 2*m ≤ halfSquare m := by
  induction m with
  | zero => omega
  | succ n ih =>
    rw [halfSquare_succ]
    by_cases h : 5 ≤ n
    · have a := ih h
      omega
    · have e : n=4 := by omega
      subst n
      decide

theorem cubic_four (m : Nat) (hm : 5 ≤ m) : m*(m-1)*(m+1) ≤ 4^m := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases h : 5 ≤ n
    · have old := ih h
      have h' : n+2 ≤ (n-1)*4 := by omega
      rw [Nat.pow_succ]
      calc
        (n+1)*(n+1-1)*(n+1+1) = (n*(n+1))*(n+2) := by
          rw [show n+1-1=n by omega]; ac_rfl
        _ ≤ (n*(n+1))*((n-1)*4) := Nat.mul_le_mul_left _ h'
        _ = (n*(n-1)*(n+1))*4 := by ac_rfl
        _ ≤ 4^n*4 := Nat.mul_le_mul_right _ old
    · have e : n=4 := by omega
      subst n
      decide

theorem high_two (m : Nat) (hm : 5 ≤ m) : 2*(m-1)*(m+2) ≤ 2^(m+1) := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases h : 5 ≤ n
    · have old := ih h
      have a : n*(n+3) ≤ (n+1)*(n+2) := by grind
      have b : n+1 ≤ 2*(n-1) := by omega
      rw [Nat.pow_succ]
      calc
        2*(n+1-1)*(n+1+2) = 2*(n*(n+3)) := by
          rw [show n+1-1=n by omega]; grind
        _ ≤ 2*((n+1)*(n+2)) := Nat.mul_le_mul_left _ a
        _ ≤ 2*((2*(n-1))*(n+2)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ b)
        _ = (2*(n-1)*(n+2))*2 := by ac_rfl
        _ ≤ 2^(n+1)*2 := Nat.mul_le_mul_right _ old
    · have e : n=4 := by omega
      subst n
      decide

theorem low_at_large (m q : Nat) (hm : 5 ≤ m) (hq : 2 ≤ q) : Low m q m := by
  unfold Low
  calc
    m*(m-1)*(m+1) ≤ 4^m := cubic_four m hm
    _ = 2^(2*m) := by rw [Nat.pow_mul]
    _ ≤ 2^(halfSquare m) := Nat.pow_le_pow_right (by decide) (halfSquare_large m hm)
    _ ≤ q^(halfSquare m) := Nat.pow_le_pow_left hq _

theorem high_at_large (m q : Nat) (hm : 5 ≤ m) (hq : 2 ≤ q) : High m q (m+1) := by
  unfold High
  exact Nat.le_trans (high_two m hm) (Nat.pow_le_pow_left hq _)

theorem low_q_mono (m q q' d : Nat) (h : q ≤ q') (hl : Low m q d) :
    Low m q' d := Nat.le_trans hl (Nat.pow_le_pow_left h _)

theorem high_q_mono (m q q' d : Nat) (h : q ≤ q') (hh : High m q d) :
    High m q' d := Nat.le_trans hh (Nat.pow_le_pow_left h _)

-- Exact exhaustive cover for all m>=3, q>=2 and d>=1.  The three exceptions
-- are checked directly by exact_source_exception_32 and _42.
theorem parameter_cover (m q d : Nat) (hm : 3 ≤ m) (hq : 2 ≤ q) (_hd : 1 ≤ d) :
    Low m q d ∨ High m q d ∨
    (m=3 ∧ q=2 ∧ (d=3 ∨ d=4)) ∨
    (m=4 ∧ q=2 ∧ d=5) := by
  by_cases h5 : 5 ≤ m
  · by_cases hdm : d ≤ m
    · exact Or.inl (low_mono m q d m hdm (low_at_large m q h5 hq))
    · exact Or.inr (Or.inl (high_mono m q (m+1) d hq (by omega) (high_at_large m q h5 hq)))
  · by_cases h3 : m=3
    · subst m
      by_cases hq3 : 3 ≤ q
      · by_cases hd3 : d≤3
        · exact Or.inl (low_mono 3 q d 3 hd3 (low_q_mono 3 3 q 3 hq3 (by unfold Low; decide)))
        · exact Or.inr (Or.inl (high_mono 3 q 4 d hq (by omega)
            (high_q_mono 3 3 q 4 hq3 (by unfold High; decide))))
      · have eq : q=2 := by omega
        subst q
        by_cases hd2 : d≤2
        · exact Or.inl (low_mono 3 2 d 2 hd2 (by unfold Low; decide))
        · by_cases hd5 : 5≤d
          · exact Or.inr (Or.inl (high_mono 3 2 5 d (by decide) hd5 (by unfold High; decide)))
          · exact Or.inr (Or.inr (Or.inl ⟨rfl,rfl,by omega⟩))
    · have e : m=4 := by omega
      subst m
      by_cases hq3 : 3≤q
      · by_cases hd4 : d≤4
        · exact Or.inl (low_mono 4 q d 4 hd4 (low_q_mono 4 3 q 4 hq3 (by unfold Low; decide)))
        · exact Or.inr (Or.inl (high_mono 4 q 5 d hq (by omega)
            (high_q_mono 4 3 q 5 hq3 (by unfold High; decide))))
      · have eq : q=2 := by omega
        subst q
        by_cases hd4 : d≤4
        · exact Or.inl (low_mono 4 2 d 4 hd4 (by unfold Low; decide))
        · by_cases hd6 : 6≤d
          · exact Or.inr (Or.inl (high_mono 4 2 6 d (by decide) hd6 (by unfold High; decide)))
          · exact Or.inr (Or.inr (Or.inr ⟨rfl,rfl,by omega⟩))


-- The literal source sum and the high/low transfer are now joined in a
-- single all-index theorem for m>=3, conditional only on the indicated
-- counting/midpoint hypotheses (not on any log-concavity of S).
theorem strict_source_from_counts (m q d L A C f X Y Z Tm T Tp : Nat)
    (hm : 3 ≤ m) (hq : 2 ≤ q) (hd : 1 ≤ d)
    (hdN : d < q^(halfSquare m)) (hN : q*L=q^(halfSquare m))
    (hf : 0 < f) (hX : 0 < X) (hZ : 0 < Z)
    (srcX : S m q (d-1) = (X : Int))
    (srcY : S m q d = (Y : Int))
    (srcZ : S m q (d+1) = (Z : Int))
    (hcoll : T ≤ f*d*Y+C*Tm) (hdup : (q*L)*Tm ≤ T)
    (hC : 2*C=d*(d-1))
    (hTm : f*X ≤ Tm) (hTp : f*d*(d+1)*Z ≤ Tp)
    (hLog : Tm*Tp ≤ T*T)
    (hflag : A*choose (q*L) d ≤ Y+A*(m-1)*choose L d)
    (hXm : X ≤ A*choose (q*L) (d-1))
    (hZp : Z ≤ A*choose (q*L) (d+1)) :
    S m q (d-1)*S m q (d+1) < S m q d*S m q d := by
  rcases parameter_cover m q d hm hq hd with hlow | hhigh | ex3 | ex4
  · have hs : d*(d-1)*(d+1) ≤ q*L := by
      rw [hN]
      exact hlow
    have h := collision_logconcave d (q*L) C f X Y Z Tm T Tp
      hd hf hX hZ hcoll hdup hs hC hTm hTp hLog
    rw [srcX,srcY,srcZ]
    exact_mod_cast h
  · have hn : d≤q*L := by omega
    have h := high_from_flags m q L d A X Y Z (by omega) hd hn
      hX hZ hflag hXm hZp hhigh
    rw [srcX,srcY,srcZ]
    exact_mod_cast h
  · obtain ⟨rfl,rfl,e⟩ := ex3
    rcases e with rfl | rfl <;> decide
  · obtain ⟨rfl,rfl,rfl⟩ := ex4
    decide

theorem choose_zero_above (n d : Nat) (h : n<d) : choose n d=0 := by
  rw [choose_eq_pascal]
  exact pascal_zero n d h

theorem source_zero_above (m q d : Nat) (hq : 1 ≤ q)
    (hd : q^(halfSquare m)<d) : S m q d=0 := by
  have ht (b : List Nat) : term m q d b=0 := by
    unfold term
    dsimp
    have he : halfSquare m-(List.map halfSquare b).sum ≤ halfSquare m :=
      Nat.sub_le _ _
    have hb : q^(halfSquare m-(List.map halfSquare b).sum)<d :=
      Nat.lt_of_le_of_lt (Nat.pow_le_pow_right (by omega) he) hd
    rw [choose_zero_above _ _ hb]
    simp
  unfold S
  induction compositions m with
  | nil => rfl
  | cons a l ih => simp [ht, ih]

theorem qfactorial_one (q : Nat) (hq : 2 ≤ q) : qfactorial q 1=1 := by
  simp [qfactorial, Nat.div_self (by omega : 0 < q-1)]

theorem qfactorial_two (q : Nat) (hq : 2 ≤ q) : qfactorial q 2=q+1 := by
  rw [qfactorial, qfactorial_one q hq, Nat.one_mul]
  have h : q^(1+1)-1=(q-1)*(q+1) := by
    have e : q-1+1=q := by omega
    have a : (q-1+1)*(q+1)=q*q+q := by rw [e]; grind
    rw [Nat.add_mul, Nat.one_mul] at a
    have b : q^(1+1)=q*q := by grind
    omega
  rw [h, Nat.mul_div_cancel_left _ (by omega : 0<q-1)]

theorem source_m1 (q d : Nat) (hq : 2 ≤ q) : S 1 q d = (choose 1 d : Int) := by
  simp [S, compositions, extend, term, halfSquare, qfactorial_one q hq]

theorem source_m2 (q d : Nat) (hq : 2 ≤ q) :
    S 2 q d = ((q+1)*choose q d : Nat) - (q*choose 1 d : Nat) := by
  simp [S, compositions, extend, term, halfSquare,
    qfactorial_one q hq, qfactorial_two q hq, Nat.div_self (by omega : 0<q+1)]
  <;> grind


theorem pascal_pos (n d : Nat) (hd : d≤n) : 0<pascal n d := by
  induction n generalizing d with
  | zero =>
    have e : d=0 := by omega
    subst d
    decide
  | succ n ih =>
    cases d with
    | zero => simp [pascal]
    | succ d =>
      rw [pascal]
      have h := ih d (by omega)
      omega

theorem choose_pos (n d : Nat) (hd : d≤n) : 0<choose n d := by
  rw [choose_eq_pascal]
  exact pascal_pos n d hd

theorem choose_one (n : Nat) : choose n 1=n := by simp [choose]

theorem source_m2_at_zero (q : Nat) (hq : 2≤q) : S 2 q 0=1 := by
  rw [source_m2 q 0 hq]
  simp [choose]
  omega

theorem source_m2_at_one (q : Nat) (hq : 2≤q) : S 2 q 1=(q*q : Nat) := by
  rw [source_m2 q 1 hq, choose_one, choose_one]
  grind

theorem source_m2_above_one (q d : Nat) (hq : 2≤q) (hd : 2≤d) :
    S 2 q d=((q+1)*choose q d : Nat) := by
  rw [source_m2 q d hq, choose_zero_above 1 d (by omega)]
  simp

theorem m2_strict (q d : Nat) (hq : 2≤q) (hd : 1≤d) (hn : d<q) :
    S 2 q (d-1)*S 2 q (d+1) < S 2 q d*S 2 q d := by
  by_cases he : d=1
  · subst d
    rw [source_m2_at_zero q hq, source_m2_at_one q hq,
      source_m2_above_one q 2 hq (by decide)]
    have hchoose : choose q 2 ≤ q*q := by
      have h1 := adjacent_choose q 1
      rw [choose_one] at h1
      change 2*choose q 2=(q-1)*q at h1
      have h2 := Nat.mul_le_mul_right q (Nat.sub_le q 1)
      omega
    have hq2 : q+1 < q*q := by
      have h := Nat.mul_le_mul_right q hq
      omega
    have hp : 0<q*q := Nat.mul_pos (by omega) (by omega)
    have h : (q+1)*choose q 2 < (q*q)*(q*q) :=
      Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ hchoose) (Nat.mul_lt_mul_of_pos_right hq2 hp)
    simp only [Int.one_mul]
    exact_mod_cast h
  · have hd2 : 2≤d := by omega
    have hz : S 2 q (d+1)=((q+1)*choose q (d+1) : Nat) :=
      source_m2_above_one q _ hq (by omega)
    have hy : S 2 q d=((q+1)*choose q d : Nat) :=
      source_m2_above_one q _ hq hd2
    have hx : S 2 q (d-1) ≤ ((q+1)*choose q (d-1) : Nat) := by
      rw [source_m2 q _ hq]
      omega
    rw [hz,hy]
    have hn' : d≤q := by omega
    have hb := binomial_margin q d hd hn'
    have hB : 0<(q+1)*choose q d := Nat.mul_pos (by omega) (choose_pos q d hn')
    have hN : ((q+1)*choose q (d-1))*((q+1)*choose q (d+1)) <
        ((q+1)*choose q d)*((q+1)*choose q d) := by
      apply Nat.lt_of_mul_lt_mul_left (a:=d+1)
      calc
        (d+1)*(((q+1)*choose q (d-1))*((q+1)*choose q (d+1))) =
            ((q+1)*(q+1))*((d+1)*(choose q (d-1)*choose q (d+1))) := by ac_rfl
        _ ≤ ((q+1)*(q+1))*(d*(choose q d*choose q d)) := Nat.mul_le_mul_left _ hb
        _ = d*(((q+1)*choose q d)*((q+1)*choose q d)) := by ac_rfl
        _ < (d+1)*(((q+1)*choose q d)*((q+1)*choose q d)) :=
            Nat.mul_lt_mul_of_pos_right (by omega) (Nat.mul_pos hB hB)
    have hh : ((q+1)*choose q (d-1) : Int)*((q+1)*choose q (d+1) : Int) <
        ((q+1)*choose q d : Int)*((q+1)*choose q d : Int) := by exact_mod_cast hN
    exact Int.lt_of_le_of_lt (Int.mul_le_mul_of_nonneg_right hx (by omega)) hh

theorem source_endpoint_strict (m q : Nat) (hq : 2≤q)
    (hpos : 0<S m q (q^(halfSquare m))) :
    S m q (q^(halfSquare m)-1)*S m q (q^(halfSquare m)+1) <
      S m q (q^(halfSquare m))*S m q (q^(halfSquare m)) := by
  rw [source_zero_above m q (q^(halfSquare m)+1) (by omega) (by omega)]
  simp only [Int.mul_zero]
  exact Int.mul_pos hpos hpos

theorem source_tail (m q d : Nat) (hq : 2≤q) (hd : q^(halfSquare m)<d) :
    S m q (d-1)*S m q (d+1)=S m q d*S m q d := by
  rw [source_zero_above m q d (by omega) hd,
      source_zero_above m q (d+1) (by omega) (by omega)]
  simp

#print axioms compositions_exact
#print axioms compositions_nodup
#print axioms exact_source_32
#print axioms exact_source_exception_32
#print axioms exact_source_exception_42
#print axioms midpoint_constraint
#print axioms strict_scalar
#print axioms collision_logconcave
#print axioms flag_logconcave
#print axioms adjacent_pascal
#print axioms choose_eq_pascal
#print axioms block_binomial
#print axioms high_from_flags
#print axioms parameter_cover
#print axioms strict_source_from_counts
#print axioms source_zero_above
#print axioms source_m1
#print axioms source_m2
#print axioms m2_strict
#print axioms source_endpoint_strict
#print axioms source_tail
end MollerReview21

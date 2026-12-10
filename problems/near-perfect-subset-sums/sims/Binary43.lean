import Augmentation43
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Q12Binary43

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)

theorem choose_zero (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

theorem choose_gt (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose] at *
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [choose, ih k (by omega), ih (k+1) (by omega)]

theorem choose_diag (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose,ih,choose_gt n (n+1) (by omega)]

-- The binary Lucas recurrence follows directly from two Pascal steps.
theorem lucas_pair (n : Nat) :
  (∀ k, choose (2*n) (2*k) % 2 = choose n k % 2) ∧
  (∀ k, choose (2*n) (2*k+1) % 2 = 0) := by
  induction n with
  | zero =>
    constructor
    · intro k; cases k with
      | zero => decide
      | succ k => rw [choose_gt 0 (2*(k+1)) (by omega), choose_gt 0 (k+1) (by omega)]
    · intro k; simp [choose]
  | succ n ih =>
    have oddEven : ∀ k, choose (2*n+1) (2*k)%2=choose n k%2 := by
      intro k; cases k with
      | zero => simp [choose_zero]
      | succ k =>
        have h1 := ih.1 (k+1)
        have h2 := ih.2 k
        have he : choose (2*n+1) (2*(k+1)) = choose (2*n) (2*k+1)+choose (2*n) (2*(k+1)) := by
          rw [show 2*(k+1)=(2*k+1)+1 by omega]; rfl
        rw [he]; omega
    have oddOdd : ∀ k, choose (2*n+1) (2*k+1)%2=choose n k%2 := by
      intro k
      have he : choose (2*n+1) (2*k+1)=choose (2*n) (2*k)+choose (2*n) (2*k+1) := by rfl
      rw [he]; have := ih.1 k; have := ih.2 k; omega
    constructor
    · intro k; cases k with
      | zero => simp [choose_zero]
      | succ k =>
        have he : choose (2*(n+1)) (2*(k+1))=choose (2*n+1) (2*k+1)+choose (2*n+1) (2*(k+1)) := by
          rw [show 2*(n+1)=(2*n+1)+1 by omega,show 2*(k+1)=(2*k+1)+1 by omega]; rfl
        rw [he]; have := oddEven (k+1); have := oddOdd k
        have hh : choose (n+1) (k+1)=choose n k+choose n (k+1) := rfl
        rw [hh]; omega
    · intro k
      have he : choose (2*(n+1)) (2*k+1)=choose (2*n+1) (2*k)+choose (2*n+1) (2*k+1) := by
        rw [show 2*(n+1)=(2*n+1)+1 by omega]; rfl
      rw [he]; have := oddEven k; have := oddOdd k; omega

theorem lucas_odd_even (n k : Nat) : choose (2*n+1) (2*k)%2=choose n k%2 := by
  cases k with
  | zero => simp [choose_zero]
  | succ k =>
    have he : choose (2*n+1) (2*(k+1)) = choose (2*n) (2*k+1)+choose (2*n) (2*(k+1)) := by
      rw [show 2*(k+1)=(2*k+1)+1 by omega]; rfl
    rw [he]; have := (lucas_pair n).1 (k+1); have := (lucas_pair n).2 k; omega

theorem lucas_odd_odd (n k : Nat) : choose (2*n+1) (2*k+1)%2=choose n k%2 := by
  change (choose (2*n) (2*k)+choose (2*n) (2*k+1))%2=choose n k%2
  have := (lucas_pair n).1 k; have := (lucas_pair n).2 k; omega

theorem choose_all_ones (L k : Nat) (hk : k<2^L) : choose (2^L-1) k %2=1 := by
  induction L generalizing k with
  | zero => have : k=0 := by simp at hk; omega
            subst k; decide
  | succ L ih =>
    have hp : 0<2^L := Nat.pow_pos (by decide)
    have hn : 2^(L+1)-1=2*(2^L-1)+1 := by rw [Nat.pow_succ]; omega
    rw [hn]
    have hq : k/2<2^L := by rw [Nat.pow_succ] at hk; omega
    by_cases h : k%2=0
    · have hh := lucas_odd_even (2^L-1) (k/2)
      rw [← show k=2*(k/2) by omega] at hh
      exact hh.trans (ih _ hq)
    · have hh := lucas_odd_odd (2^L-1) (k/2)
      rw [← show k=2*(k/2)+1 by omega] at hh
      exact hh.trans (ih _ hq)

-- A carry across the top of a common binary range forces an even binomial.
theorem choose_carry_out (L a b : Nat) (ha : a<2^L) (hb : b<2^L) (hc : 2^L≤a+b) :
    choose (a+b) b % 2=0 := by
  induction L generalizing a b with
  | zero => simp at ha hb hc; omega
  | succ L ih =>
    have ha' : a/2<2^L := by rw [Nat.pow_succ] at ha; omega
    have hb' : b/2<2^L := by rw [Nat.pow_succ] at hb; omega
    by_cases h1 : a%2=0
    · by_cases h2 : b%2=0
      · have hn : a+b=2*(a/2+b/2) := by omega
        have hk : b=2*(b/2) := by omega
        have hc' : 2^L≤a/2+b/2 := by rw [Nat.pow_succ] at hc; omega
        have hh := (lucas_pair (a/2+b/2)).1 (b/2)
        rw [← hn,← hk] at hh
        exact hh.trans (ih _ _ ha' hb' hc')
      · have hn : a+b=2*(a/2+b/2)+1 := by omega
        have hk : b=2*(b/2)+1 := by omega
        have hc' : 2^L≤a/2+b/2 := by rw [Nat.pow_succ] at hc; omega
        have hh := lucas_odd_odd (a/2+b/2) (b/2)
        rw [← hn,← hk] at hh
        exact hh.trans (ih _ _ ha' hb' hc')
    · by_cases h2 : b%2=0
      · have hn : a+b=2*(a/2+b/2)+1 := by omega
        have hk : b=2*(b/2) := by omega
        have hc' : 2^L≤a/2+b/2 := by rw [Nat.pow_succ] at hc; omega
        have hh := lucas_odd_even (a/2+b/2) (b/2)
        rw [← hn,← hk] at hh
        exact hh.trans (ih _ _ ha' hb' hc')
      · have hn : a+b=2*(a/2+b/2+1) := by omega
        have hk : b=2*(b/2)+1 := by omega
        have hh := (lucas_pair (a/2+b/2+1)).2 (b/2)
        rwa [← hn,← hk] at hh

-- Exact first odd coefficient for the central binomial row.
theorem first_odd_central (L s : Nat) (hs : s<2^L) :
    let r := 2^L+s
    let J := 2*s+1
    J≤r ∧ choose (2*r-J) (r-J)%2=1 ∧
    ∀ j<J, choose (2*r-j) (r-j)%2=0 := by
  dsimp
  have hp : 0<2^L := Nat.pow_pos (by decide)
  have he : 2*(2^L+s)-(2*s+1)=2^(L+1)-1 := by rw [Nat.pow_succ]; omega
  have hk : 2^L+s-(2*s+1)<2^(L+1) := by rw [Nat.pow_succ]; omega
  refine ⟨by omega,?_,?_⟩
  · rw [he]; exact choose_all_ones _ _ hk
  · intro j hj
    have ha : 2^L+s<2^(L+1) := by rw [Nat.pow_succ]; omega
    have hb : 2^L+s-j<2^(L+1) := by omega
    have hc : 2^(L+1)≤(2^L+s)+(2^L+s-j) := by rw [Nat.pow_succ]; omega
    have h := choose_carry_out (L+1) (2^L+s) (2^L+s-j) ha hb hc
    rwa [show (2^L+s)+(2^L+s-j)=2*(2^L+s)-j by omega] at h


theorem choose_times (n k : Nat) : (k+1)*choose (n+1) (k+1) = (n+1)*choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [choose_zero] at h
      simp [choose,choose_zero] at *
      omega
    | succ k =>
      have h1 := ih k
      have h2 := ih (k+1)
      have h3 : choose (n+1) (k+1)=choose n k+choose n (k+1) := rfl
      change (k+2)*(choose (n+1) (k+1)+choose (n+1) (k+2)) = (n+2)*choose (n+1) (k+1)
      have he : (k+2)*choose (n+1) (k+1) = (k+1)*choose (n+1) (k+1)+choose (n+1) (k+1) := by grind
      rw [Nat.mul_add,he,h1,h2]
      have he2 : (n+1)*choose n k+(n+1)*choose n (k+1)=(n+1)*choose (n+1) (k+1) := by rw [← Nat.mul_add, ← h3]
      have he3 : (n+2)*choose (n+1) (k+1)=(n+1)*choose (n+1) (k+1)+choose (n+1) (k+1) := by grind
      omega


def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_pos (n : Nat) : 0<fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (by omega) ih

theorem choose_fact (a b : Nat) : choose (a+b) b * fact b * fact a = fact (a+b) := by
  induction b with
  | zero => simp [choose_zero,fact]
  | succ b ih =>
    have he : a+(b+1)=(a+b)+1 := by omega
    rw [he]
    have h := choose_times (a+b) b
    change choose ((a+b)+1) (b+1) * ((b+1)*fact b) * fact a = ((a+b)+1)*fact (a+b)
    calc
      _ = ((b+1)*choose (a+b+1) (b+1))*fact b*fact a := by grind
      _ = ((a+b+1)*choose (a+b) b)*fact b*fact a := by rw [h]
      _ = (a+b+1)*(choose (a+b) b*fact b*fact a) := by grind
      _ = _ := by rw [ih]

-- Exact power-of-two factorization, including an odd remaining factor.
def Val (n v : Nat) : Prop := ∃ u, u%2=1 ∧ n=2^v*u

theorem val_pos {n v : Nat} (h : Val n v) : 0<n := by
  obtain ⟨u,hu,he⟩ := h
  rw [he]; exact Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)

theorem val_exists (n : Nat) (hn : 0<n) : ∃ v, Val n v := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n%2=1
    · exact ⟨0,n,h,by simp⟩
    · have hq : 0<n/2 := by omega
      obtain ⟨v,u,hu,he⟩ := ih (n/2) (by omega) hq
      refine ⟨v+1,u,hu,?_⟩
      rw [Nat.pow_succ]
      have hn' : n=2*(n/2) := by omega
      calc n = 2*(n/2) := hn'
           _ = 2*(2^v*u) := by rw [he]
           _ = _ := by grind

theorem val_mul {a b v w : Nat} (ha : Val a v) (hb : Val b w) : Val (a*b) (v+w) := by
  obtain ⟨x,hx,he⟩ := ha; obtain ⟨y,hy,hf⟩ := hb
  refine ⟨x*y,?_,?_⟩
  · rw [Nat.mul_mod,hx,hy]
  · rw [he,hf,Nat.pow_add]; grind

theorem val_unique {n v w : Nat} (ha : Val n v) (hb : Val n w) : v=w := by
  obtain ⟨x,hx,he⟩ := ha; obtain ⟨y,hy,hf⟩ := hb
  have aux : ∀ a b x y : Nat, a<b → x%2=1 → 2^a*x=2^b*y → False := by
    intro a b x y hab hx h
    let c:=b-a-1
    have hb' : b=a+(c+1) := by dsimp [c]; omega
    rw [hb',Nat.pow_add,Nat.mul_assoc] at h
    have hh := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (a:=2) (n:=a) (by decide)) h
    rw [Nat.pow_succ] at hh
    have heven : 2^c*2*y=2*(2^c*y) := by grind
    rw [heven] at hh
    omega
  by_cases h : v<w
  · exact False.elim (aux v w x y h hx (he.symm.trans hf))
  · by_cases h' : w<v
    · exact False.elim (aux w v y x h' hy (hf.symm.trans he))
    · omega

-- Products of odd factors have odd parity, and split the factorial at 2n.
def oddFact : Nat → Nat
  | 0 => 1
  | n+1 => (2*n+1)*oddFact n

theorem oddFact_odd (n : Nat) : oddFact n%2=1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change ((2*n+1)*oddFact n)%2=1
    rw [Nat.mul_mod,ih,show (2*n+1)%2=1 by omega]

theorem fact_double (n : Nat) : fact (2*n)=2^n*fact n*oddFact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show 2*(n+1)=(2*n+1)+1 by omega]
    change (2*n+2)*((2*n+1)*fact (2*n))=2^(n+1)*((n+1)*fact n)*((2*n+1)*oddFact n)
    rw [ih,Nat.pow_succ]; grind

theorem fact_split (n : Nat) : fact n = 2^(n/2)*fact (n/2)*oddFact (n/2)*(if n%2=0 then 1 else n) := by
  by_cases h : n%2=0
  · have hh:=fact_double (n/2)
    rw [← show n=2*(n/2) by omega] at hh
    simpa [h] using hh
  · have hh : n=2*(n/2)+1 := by omega
    have he : fact n = n*fact (2*(n/2)) := by
      calc fact n = fact (2*(n/2)+1) := congrArg fact hh
           _ = (2*(n/2)+1)*fact (2*(n/2)) := rfl
           _ = _ := by rw [← hh]
    rw [he,fact_double]; simp [h]; grind

-- The valuation of n! is the sum of binary quotients; its complementary
-- digit sum is the number of ones. Both are defined by decreasing recursion.
def pc (n : Nat) : Nat := if h : n=0 then 0 else n%2+pc (n/2)
termination_by n
decreasing_by omega

def fv (n : Nat) : Nat := if h : n=0 then 0 else n/2+fv (n/2)
termination_by n
decreasing_by omega

theorem pc_zero : pc 0=0 := by rw [pc]; simp

theorem fv_zero : fv 0=0 := by rw [fv]; simp

theorem pc_step (n : Nat) : pc n=n%2+pc (n/2) := by
  by_cases h : n=0
  · subst n; simp [pc_zero]
  · rw [pc]; simp [h]

theorem fv_step (n : Nat) : fv n=n/2+fv (n/2) := by
  by_cases h : n=0
  · subst n; simp [fv_zero]
  · rw [fv]; simp [h]

theorem fv_pc (n : Nat) : fv n+pc n=n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n=0
    · simp [h,fv_zero,pc_zero]
    · rw [fv_step,pc_step]
      have hq:=ih (n/2) (by omega); omega

theorem val_fact (n : Nat) : Val (fact n) (fv n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n=0
    · subst n; exact ⟨1,by decide,by simp [fv_zero,fact]⟩
    · have hh := ih (n/2) (by omega)
      have h1 : Val (2^(n/2)) (n/2) := ⟨1,by decide,by simp⟩
      have h2 : Val (oddFact (n/2)) 0 := ⟨oddFact (n/2),oddFact_odd (n/2),by simp⟩
      have h3 : Val (if n%2=0 then 1 else n) 0 := by
        by_cases hn : n%2=0
        · simp [hn]; exact ⟨1,by decide,by simp⟩
        · simp [hn]; exact ⟨n,by omega,by simp⟩
      have he := val_mul (val_mul (val_mul h1 hh) h2) h3
      rw [← fact_split n] at he
      simpa only [Nat.add_zero,← fv_step n] using he

theorem central_val (r : Nat) : Val (choose (2*r) r) (pc r) := by
  have hf := choose_fact r r
  rw [show r+r=2*r by omega] at hf
  have hpos : 0<choose (2*r) r := by
    by_cases h : choose (2*r) r=0
    · have hz : choose (2*r) r=0 := h
      rw [hz] at hf; simp at hf
      have := fact_pos (2*r); omega
    · omega
  obtain ⟨v,hv⟩ := val_exists _ hpos
  have hh := val_mul (val_mul hv (val_fact r)) (val_fact r)
  rw [hf] at hh
  have hvv := val_unique hh (val_fact (2*r))
  have he : fv (2*r)=r+fv r := by rw [fv_step]; simp
  have hp := fv_pc r
  have h : v=pc r := by omega
  rwa [← h]

theorem pc_min (n : Nat) : 2^(pc n)≤n+1 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hz : n=0
    · simp [hz,pc_zero]
    · have hh:=ih (n/2) (by omega)
      rw [pc_step]
      by_cases h : n%2=0
      · simpa [h] using Nat.le_trans hh (show n/2+1≤n+1 by omega)
      · rw [show n%2=1 by omega,Nat.add_comm 1,Nat.pow_succ]
        have hp:=Nat.mul_le_mul_right 2 hh
        omega

theorem pc_high (L s : Nat) (hs : s<2^L) : pc (2^L+s)=1+pc s := by
  induction L generalizing s with
  | zero => have h : s=0 := by simp at hs; omega
            subst s; simp only [Nat.pow_zero,Nat.add_zero,pc_zero]; rw [pc_step 1]; simp [pc_zero]
  | succ L ih =>
    have hp : 0<2^L := Nat.pow_pos (by decide)
    have hq : s/2<2^L := by rw [Nat.pow_succ] at hs; omega
    rw [pc_step (2^(L+1)+s),Nat.pow_succ]
    have h1 : (2^L*2+s)%2=s%2 := by omega
    have h2 : (2^L*2+s)/2=2^L+s/2 := by omega
    rw [h1,h2,ih _ hq,pc_step s]; omega

-- The actual arithmetic implication used by the central sieve.
-- The augmentation premise is stated exactly for the first odd coefficient
-- and a power of two occurring as the exact central-binomial valuation.
theorem binary_shape (r v J : Nat) (hr : 2≤r) (hv : Val (choose (2*r) r) v)
    (hJ : J≤r ∧ choose (2*r-J) (r-J)%2=1 ∧ ∀ j<J, choose (2*r-j) (r-j)%2=0)
    (hAug : J<2^v) : J+1=2^v ∧ ∃ L k, 1≤L ∧ k≤L ∧ r=2^L+2^k-1 := by
  let L:=r.log2
  let s:=r-2^L
  have hr0 : r≠0 := by omega
  have hL : 1≤L := (Nat.le_log2 hr0).2 (by simpa using hr)
  have hlow : 2^L≤r := Nat.log2_self_le hr0
  have hhigh : r<2^(L+1) := Nat.lt_log2_self (n:=r)
  have hs : s<2^L := by dsimp [s]; rw [Nat.pow_succ] at hhigh; omega
  have hre : r=2^L+s := by dsimp [s]; omega
  have hh := first_odd_central L s hs
  dsimp at hh
  rw [← hre] at hh
  have hJ' : J=2*s+1 := by
    by_cases h : J<2*s+1
    · have := hh.2.2 J h; omega
    · by_cases h' : 2*s+1<J
      · have := hJ.2.2 (2*s+1) h'; omega
      · omega
  have hv' : v=pc r := val_unique hv (central_val r)
  have hpc : pc r=1+pc s := by rw [hre]; exact pc_high L s hs
  rw [hJ',hv',hpc,Nat.add_comm 1,Nat.pow_succ] at hAug
  have hmin := pc_min s
  have he : s+1=2^(pc s) := by omega
  have hk : pc s≤L := by
    have hpow : 2^(pc s)≤2^L := by omega
    exact (Nat.pow_le_pow_iff_right (by decide : 1<2)).1 hpow
  refine ⟨?_,L,pc s,hL,hk,by omega⟩
  rw [hJ',hv',hpc,Nat.add_comm 1,Nat.pow_succ]
  omega


#print axioms choose_fact
#print axioms val_exists
#print axioms central_val
#print axioms binary_shape


theorem choose_eq (n k : Nat) : choose n k=Q12Aug43.choose n k := by
  induction n generalizing k with
  | zero => cases k <;> rfl
  | succ n ih =>
    cases k with
    | zero => rfl
    | succ k => simp only [choose,Q12Aug43.choose,ih]

theorem first_odd_exists (r : Nat) (hr : 2≤r) :
    ∃ J, J≤r ∧ choose (2*r-J) (r-J)%2=1 ∧ ∀ j<J, choose (2*r-j) (r-j)%2=0 := by
  let L:=r.log2
  let s:=r-2^L
  have hr0 : r≠0 := by omega
  have hlow : 2^L≤r := Nat.log2_self_le hr0
  have hhigh : r<2^(L+1) := Nat.lt_log2_self (n:=r)
  have hs : s<2^L := by dsimp [s]; rw [Nat.pow_succ] at hhigh; omega
  have hre : r=2^L+s := by dsimp [s]; omega
  have hh := first_odd_central L s hs
  dsimp at hh
  rw [← hre] at hh
  exact ⟨2*s+1,hh⟩

theorem prime_two : Q12Aug43.Prime 2 := by
  refine ⟨by decide,?_⟩
  intro d hd
  have h := Nat.le_of_dvd (by decide : 0<2) hd
  have hn : d≠0 := by intro hh; subst d; simp at hd
  omega

-- Actual perfect enumeration, with the primary decomposition data explicitly
-- supplied. The shape and cyclicity are conclusions; binomial valuation and
-- Lucas's parity theorem are not hypotheses.
theorem central_shape_actual {H G : Type} [DecidableEq H]
    (M : Q12Aug43.AddMonoid H) (P : Q12Aug43.AddMonoid G)
    (bs : List (H × Nat)) (as carrier : List G) (r v : Nat)
    (hr : 2≤r) (hm : as.length=2*r)
    (φ : G → H) (hzero : φ P.zero=M.zero)
    (hadd : ∀ a b, φ (P.add a b)=M.add (φ a) (φ b))
    (hperfect : (Q12Aug43.sums P as r).Perm carrier) (y : H)
    (hunit : ¬(2:Int) ∣ ((carrier.map φ).countP (fun h => decide (h=y)) : Int))
    (hgen : Q12Aug43.Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, Q12Aug43.wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hpow : ∀ b ∈ bs, ∃ a : Nat, b.2+1=2^a)
    (hnontriv : ∀ b ∈ bs, 0<b.2)
    (hprod : Q12Aug43.orderProduct bs=2^v)
    (hv : Val carrier.length v) :
    bs.length≤1 ∧ ∃ L k, 1≤L ∧ k≤L ∧ r=2^L+2^k-1 := by
  have hlen := hperfect.length_eq
  rw [Q12Aug43.sums_length,hm,← choose_eq] at hlen
  have hv' : Val (choose (2*r) r) v := by rwa [hlen]
  obtain ⟨J,hJ⟩ := first_odd_exists r hr
  have hfirst : ∀ j, j≤r → j<J → (2:Int) ∣ (Q12Aug43.choose (as.length-j) (r-j) : Int) := by
    intro j _ hj
    have he := hJ.2.2 j hj
    rw [← hm,choose_eq] at he
    exact Int.natCast_dvd_natCast.mpr (Nat.dvd_of_mod_eq_zero he)
  have hb := Q12Aug43.primary_first_unit_bound M P 2 prime_two bs as carrier r J φ hzero hadd hperfect y hunit hgen horder hpow hfirst
  have hlt : J<2^v := by rw [← hprod]; exact hb.2
  obtain ⟨hEq,hshape⟩ := binary_shape r v J hr hv' hJ hlt
  have hbud := Q12Aug43.budget_product bs
  have hbudEq : Q12Aug43.budget bs+1=Q12Aug43.orderProduct bs := by omega
  exact ⟨Q12Aug43.budget_equality_cyclic bs hbudEq hnontriv,hshape⟩

#print axioms first_odd_central
#print axioms central_shape_actual
end Q12Binary43

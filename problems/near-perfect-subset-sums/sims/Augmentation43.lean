import Std
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

/- Finite-difference realization of the augmentation obstruction.
   No mathlib; the algebra below uses integer divisibility. -/
namespace Q12Aug43

structure AddMonoid (H : Type) where
  zero : H
  add : H -> H -> H
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a

variable {H : Type} (M : AddMonoid H)

def shift (g : H) (f : H → Int) : H → Int := fun x => f (M.add g x)
def diff (g : H) (f : H → Int) : H → Int := fun x => shift M g f x - f x
def plus (f h : H → Int) : H → Int := fun x => f x + h x
def Div (p : Int) (f : H → Int) : Prop := ∀ x, p ∣ f x

def multi : List H → (H → Int) → H → Int
  | [], f => f
  | a::as, f => multi as (diff M a f)

def iter (g : H) (n : Nat) (f : H → Int) := multi M (List.replicate n g) f

def Annih (p : Int) (n : Nat) (f : H → Int) : Prop :=
  ∀ gs : List H, n ≤ gs.length → Div p (multi M gs f)

theorem shift_comm (a b : H) (f : H → Int) : shift M a (shift M b f) = shift M b (shift M a f) := by
  funext x
  simp only [shift, ← M.assoc, M.comm b a]

theorem shift_plus (a : H) (f h : H → Int) : shift M a (plus f h) = plus (shift M a f) (shift M a h) := rfl

theorem diff_plus (a : H) (f h : H → Int) : diff M a (plus f h) = plus (diff M a f) (diff M a h) := by
  funext x; simp [diff,plus,shift]; omega

theorem diff_shift (a b : H) (f : H → Int) : diff M a (shift M b f) = shift M b (diff M a f) := by
  funext x
  have h : M.add b (M.add a x) = M.add a (M.add b x) := by rw [← M.assoc, M.comm b a, M.assoc]
  simp [diff, shift, h]

theorem diff_comm (a b : H) (f : H → Int) : diff M a (diff M b f) = diff M b (diff M a f) := by
  funext x
  have h : M.add b (M.add a x) = M.add a (M.add b x) := by rw [← M.assoc, M.comm b a, M.assoc]
  simp [diff, shift, h]; omega

theorem diff_add (a b : H) (f : H → Int) : diff M (M.add a b) f = plus (shift M a (diff M b f)) (diff M a f) := by
  funext x
  have h : M.add b (M.add a x) = M.add (M.add a b) x := by rw [← M.assoc, M.comm b a]
  simp [diff, shift, plus,h]; omega

theorem diff_zero (f : H → Int) : diff M M.zero f = fun _ => 0 := by
  funext x; simp [diff,shift,M.zero_add]

theorem div_plus (p : Int) (f h : H → Int) (hf : Div p f) (hh : Div p h) : Div p (plus f h) :=
  fun x => Int.dvd_add (hf x) (hh x)

theorem div_shift (p : Int) (g : H) (f : H → Int) (hf : Div p f) : Div p (shift M g f) := fun x => hf (M.add g x)

theorem div_diff (p : Int) (g : H) (f : H → Int) (hf : Div p f) : Div p (diff M g f) :=
  fun x => Int.dvd_sub (hf (M.add g x)) (hf x)

theorem multi_plus (gs : List H) (f h : H → Int) : multi M gs (plus f h) = plus (multi M gs f) (multi M gs h) := by
  induction gs generalizing f h with
  | nil => rfl
  | cons g gs ih => simp only [multi, diff_plus, ih]

theorem multi_shift (gs : List H) (g : H) (f : H → Int) : multi M gs (shift M g f) = shift M g (multi M gs f) := by
  induction gs generalizing f with
  | nil => rfl
  | cons a as ih => simp only [multi, diff_shift, ih]

theorem multi_diff (gs : List H) (g : H) (f : H → Int) : multi M gs (diff M g f) = diff M g (multi M gs f) := by
  induction gs generalizing f with
  | nil => rfl
  | cons a as ih => simp only [multi]; rw [diff_comm M a g, ih]

theorem multi_div (p : Int) (gs : List H) (f : H → Int) (hf : Div p f) : Div p (multi M gs f) := by
  induction gs generalizing f with
  | nil => exact hf
  | cons a as ih => exact ih _ (div_diff M p a f hf)

theorem annih_div (p : Int) (n : Nat) (f : H → Int) (hf : Div p f) : Annih M p n f := fun gs _ => multi_div M p gs f hf

theorem annih_plus (p : Int) (n : Nat) (f h : H → Int) (hf : Annih M p n f) (hh : Annih M p n h) : Annih M p n (plus f h) := by
  intro gs hl; rw [multi_plus]; exact div_plus p _ _ (hf gs hl) (hh gs hl)

theorem annih_shift (p : Int) (n : Nat) (g : H) (f : H → Int) (hf : Annih M p n f) : Annih M p n (shift M g f) := by
  intro gs hl; rw [multi_shift]; exact div_shift M p g _ (hf gs hl)

theorem annih_succ (p : Int) (n : Nat) (f : H → Int)
    (hf : ∀ g, Annih M p n (diff M g f)) : Annih M p (n+1) f := by
  intro gs hl
  cases gs with
  | nil => simp at hl
  | cons g gs => exact hf g gs (by simp at hl; omega)

def wordSum : List H → H
  | [] => M.zero
  | g::gs => M.add g (wordSum gs)

def Gen (gs : List H) : Prop := ∀ x : H, ∃ word : List H, (∀ g ∈ word, g ∈ gs) ∧ wordSum M word = x

theorem annih_word (p : Int) (n : Nat) (f : H → Int) (gs word : List H)
    (hg : ∀ g ∈ gs, Annih M p n (diff M g f)) (hw : ∀ g ∈ word, g ∈ gs) :
    Annih M p n (diff M (wordSum M word) f) := by
  induction word with
  | nil => rw [wordSum,diff_zero]; apply annih_div; intro x; simp
  | cons a as ih =>
    rw [wordSum,diff_add]
    apply annih_plus
    · apply annih_shift; exact ih (fun g h => hw g (List.mem_cons.mpr (Or.inr h)))
    · exact hg a (hw a (List.mem_cons.mpr (Or.inl rfl)))

theorem annih_gen (p : Int) (n : Nat) (f : H → Int) (gs : List H)
    (hgen : Gen M gs) (hg : ∀ g ∈ gs, Annih M p n (diff M g f)) : Annih M p (n+1) f := by
  apply annih_succ; intro x
  obtain ⟨w, hw, hx⟩ := hgen x
  rw [← hx]; exact annih_word M p n f gs w hg hw

def budget (bs : List (H × Nat)) : Nat := (bs.map Prod.snd).sum

def LocalNil (p : Int) (bs : List (H × Nat)) (f : H → Int) : Prop :=
  ∀ b ∈ bs, Div p (iter M b.1 (b.2+1) f)

theorem iter_zero (g : H) (f : H → Int) : iter M g 0 f = f := rfl

theorem iter_succ (g : H) (n : Nat) (f : H → Int) : iter M g (n+1) f = iter M g n (diff M g f) := by
  simp [iter, List.replicate_succ, multi]

theorem iter_comm (g h : H) (n : Nat) (f : H → Int) : iter M g n (diff M h f) = diff M h (iter M g n f) := multi_diff M _ h f

theorem nil_derivative (p : Int) (g : H) (bs : List (H × Nat)) (f : H → Int)
    (hn : LocalNil M p bs f) : LocalNil M p bs (diff M g f) := by
  intro b hb; rw [iter_comm]; exact div_diff M p g _ (hn b hb)

theorem budget_decrement (pre post : List (H × Nat)) (g : H) (k : Nat) :
    budget (pre ++ (g,k+1)::post) = budget (pre ++ (g,k)::post) + 1 := by
  simp [budget,List.sum_append]; omega

theorem local_decrement (p : Int) (pre post : List (H × Nat)) (g : H) (k : Nat) (f : H → Int)
    (hn : LocalNil M p (pre ++ (g,k+1)::post) f) : LocalNil M p (pre ++ (g,k)::post) (diff M g f) := by
  intro b hb
  rw [List.mem_append,List.mem_cons] at hb
  rcases hb with hb | hb | hb
  · exact nil_derivative M p g _ f hn b (List.mem_append.mpr (Or.inl hb))
  · subst b; rw [← iter_succ]; exact hn (g,k+1) (List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inl rfl))))
  · exact nil_derivative M p g _ f hn b (List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inr hb))))

/-- Multivariate nilpotence: every mixed difference of order > sum of coordinate budgets vanishes mod p. -/
theorem budget_annih (p : Int) (bs : List (H × Nat)) (f : H → Int)
    (hgen : Gen M (bs.map Prod.fst)) (hn : LocalNil M p bs f) : Annih M p (budget bs+1) f := by
  let P := fun n : Nat => ∀ (bs : List (H × Nat)) (f : H → Int), budget bs = n →
    Gen M (bs.map Prod.fst) → LocalNil M p bs f → Annih M p (n+1) f
  have hall : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro bs f hb hgen hn
      apply annih_gen M p n f (bs.map Prod.fst) hgen
      intro g hg
      obtain ⟨b, hbmem, heq⟩ := List.mem_map.mp hg
      rcases b with ⟨a,k⟩
      simp at heq
      subst a
      cases k with
      | zero =>
        have h := hn (g,0) hbmem
        rw [show (g,0).1=g by rfl, show (g,0).2=0 by rfl,iter_succ,iter_zero] at h
        exact annih_div M p n _ h
      | succ k =>
        obtain ⟨pre,post,he⟩ := List.append_of_mem hbmem
        subst bs
        have hb2 := budget_decrement pre post g k
        let bs' := pre ++ (g,k)::post
        have hlt : budget bs' < n := by dsimp [bs']; omega
        have hg' : Gen M (bs'.map Prod.fst) := by simpa [bs',List.map_append] using hgen
        have hn' := local_decrement M p pre post g k f hn
        have h := ih (budget bs') hlt bs' (diff M g f) rfl hg' hn'
        have he : budget bs'+1=n := by dsimp [bs']; omega
        rw [he] at h; exact h
  exact hall (budget bs) bs f rfl hgen hn


/-- Pascal binomial coefficients, including the convention k>n gives zero. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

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
  | succ n ih => simp [choose, ih, choose_gt n (n+1) (by omega)]

def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_add (n : Nat) (f g : Nat → Int) : sumN n (fun j => f j + g j) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih]; omega

theorem sumN_head (n : Nat) (f : Nat → Int) : sumN (n+1) f = f 0 + sumN n (fun j => f (j+1)) := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    change sumN (n+1) f + f (n+1) = f 0 + (sumN n (fun j => f (j+1)) + f (n+1))
    rw [ih]; omega

theorem sumN_congr (n : Nat) (f g : Nat → Int) (h : ∀ j, j<n → f j=g j) : sumN n f=sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih (fun j hj => h j (by omega)), h n (by omega)]

theorem sumN_dvd (p : Int) (n : Nat) (f : Nat → Int) (h : ∀ j, j<n → p ∣ f j) : p ∣ sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => exact Int.dvd_add (ih (fun j hj => h j (by omega))) (h n (by omega))

/-- The Pascal convolution with a shift, without signs. -/
theorem pascal_sum (n : Nat) (F : Nat → Int) :
    sumN (n+2) (fun j => (choose (n+1) j : Int)*F j) =
    sumN (n+1) (fun j => (choose n j : Int)*F j) +
    sumN (n+1) (fun j => (choose n j : Int)*F (j+1)) := by
  rw [sumN_head (n+1)]
  have he : sumN (n+1) (fun j => (choose (n+1) (j+1) : Int)*F (j+1)) =
      sumN (n+1) (fun j => (choose n j : Int)*F (j+1) + (choose n (j+1) : Int)*F (j+1)) := by
    apply sumN_congr; intro j _
    rw [show choose (n+1) (j+1) = choose n j + choose n (j+1) by rfl, Int.natCast_add, Int.add_mul]
  rw [he,sumN_add]
  have he2 : sumN (n+1) (fun j => (choose n (j+1) : Int)*F (j+1)) =
      sumN n (fun j => (choose n (j+1) : Int)*F (j+1)) := by
    rw [sumN]; simp [choose_gt n (n+1) (by omega)]
  rw [he2,sumN_head n (fun j => (choose n j : Int)*F j)]
  simp [choose_zero]; omega

def shiftPow (g : H) : Nat → (H → Int) → H → Int
  | 0, f => f
  | n+1, f => shiftPow g n (shift M g f)

theorem shiftPow_word (g : H) (n : Nat) (f : H → Int) : shiftPow M g n f = shift M (wordSum M (List.replicate n g)) f := by
  induction n generalizing f with
  | zero => funext x; simp [shiftPow,wordSum,shift,M.zero_add]
  | succ n ih =>
    rw [shiftPow,ih,List.replicate_succ,wordSum]
    funext x; simp [shift,M.assoc]

theorem iter_shift_step (g : H) (n : Nat) (f : H → Int) (x : H) :
    iter M g n (shift M g f) x = iter M g n f x + iter M g (n+1) f x := by
  have h := congrFun (multi_shift M (List.replicate n g) g f) x
  change iter M g n (shift M g f) x = shift M g (iter M g n f) x at h
  rw [h,iter_succ,iter_comm]; simp [diff]; omega

/-- Algebraic binomial theorem for one translation and its difference. -/
theorem shift_binomial (g : H) (n : Nat) (f : H → Int) (x : H) :
    shiftPow M g n f x = sumN (n+1) (fun j => (choose n j : Int)*iter M g j f x) := by
  induction n generalizing f with
  | zero => simp [shiftPow,sumN,choose,iter_zero]
  | succ n ih =>
    rw [shiftPow,ih,pascal_sum]
    have he : sumN (n+1) (fun j => (choose n j : Int)*iter M g j (shift M g f) x) =
      sumN (n+1) (fun j => (choose n j : Int)*iter M g j f x + (choose n j : Int)*iter M g (j+1) f x) := by
      apply sumN_congr; intro j _; rw [iter_shift_step,Int.mul_add]
    rw [he,sumN_add]

/-- A generator of exponent q has a nilpotent qth difference modulo p if
    all intermediate binomial coefficients of row q are divisible by p.
    For q=p^a and p prime the latter is Lucas's theorem. -/
theorem cyclic_nil (p : Int) (g : H) (q : Nat) (hq : 0<q)
    (horder : wordSum M (List.replicate q g)=M.zero)
    (hbin : ∀ j, 0<j → j<q → p ∣ (choose q j : Int)) (f : H → Int) : Div p (iter M g q f) := by
  intro x
  have h := shift_binomial M g q f x
  rw [shiftPow_word,horder] at h
  have hf : shift M M.zero f x=f x := by simp [shift,M.zero_add]
  rw [hf] at h
  have he : sumN (q+1) (fun j => (choose q j : Int)*iter M g j f x) =
      f x + sumN (q-1) (fun j => (choose q (j+1) : Int)*iter M g (j+1) f x) + iter M g q f x := by
    rw [sumN,choose_diag]
    have hh : q=q-1+1 := by omega
    have hsum : sumN q (fun j => (choose q j : Int)*iter M g j f x) =
        (choose q 0 : Int)*iter M g 0 f x + sumN (q-1) (fun j => (choose q (j+1) : Int)*iter M g (j+1) f x) :=
      (congrArg (fun n => sumN n (fun j => (choose q j : Int)*iter M g j f x)) hh).trans (sumN_head (q-1) _)
    rw [hsum]; simp [choose_zero,iter_zero]
  rw [he] at h
  have hd : p ∣ sumN (q-1) (fun j => (choose q (j+1) : Int)*iter M g (j+1) f x) := by
    apply sumN_dvd; intro j hj; exact Int.dvd_mul_of_dvd_left (hbin (j+1) (by omega) (by omega))
  have hi : iter M g q f x = -sumN (q-1) (fun j => (choose q (j+1) : Int)*iter M g (j+1) f x) := by omega
  rw [hi,Int.dvd_neg]; exact hd

/-- A product of cyclic generators of respective orders k+1 supplies the local nilpotence hypotheses. -/
theorem coordinate_annih (p : Int) (bs : List (H × Nat)) (f : H → Int)
    (hgen : Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hbin : ∀ b ∈ bs, ∀ j, 0<j → j<b.2+1 → p ∣ (choose (b.2+1) j : Int)) :
    Annih M p (budget bs+1) f := by
  apply budget_annih M p bs f hgen
  intro b hb
  exact cyclic_nil M p b.1 (b.2+1) (by omega) (horder b hb) (hbin b hb) f


/-- Evaluation on each indexed r-subset, with translation by its sum. -/
def eval : List H → Nat → (H → Int) → H → Int
  | _, 0, f => f
  | [], _+1, _ => fun _ => 0
  | a::as, r+1, f => plus (eval as (r+1) f) (eval as r (shift M a f))

/-- Weighted expansion in mixed finite differences, once per indexed sublist. -/
def mix : List H → (Nat → Int) → (H → Int) → H → Int
  | [], w, f => fun x => w 0 * f x
  | a::as, w, f => plus (mix as w f) (mix as (fun j => w (j+1)) (diff M a f))

def weight (m r j : Nat) : Int := if j≤r then (choose (m-j) (r-j) : Int) else 0

theorem weight_pascal (m r j : Nat) (hj : j≤m) :
    weight (m+1) (r+1) j = weight m (r+1) j + weight m r j := by
  by_cases h : j≤r
  · have h1 : m+1-j=(m-j)+1 := by omega
    have h2 : r+1-j=(r-j)+1 := by omega
    simp only [weight, ite_eq_left h, ite_eq_left (show j≤r+1 by omega)]
    rw [h1,h2,show choose (m-j+1) (r-j+1)=choose (m-j) (r-j)+choose (m-j) (r-j+1) by rfl, Int.natCast_add]
    omega
  · by_cases h2 : j≤r+1
    · have h3 : r+1-j=0 := by omega
      simp [weight,h,h2,h3,choose_zero]
    · simp [weight,h,h2]

theorem weight_shift (m r j : Nat) : weight (m+1) (r+1) (j+1) = weight m r j := by
  simp [weight, Nat.succ_sub_succ_eq_sub]

theorem mix_congr (as : List H) (w v : Nat → Int) (f : H → Int)
    (h : ∀ j, j≤as.length → w j=v j) : mix M as w f = mix M as v f := by
  induction as generalizing w v f with
  | nil => funext x; simp [mix,h 0 (by simp)]
  | cons a as ih =>
    simp only [mix]
    rw [ih w v f (fun j hj => h j (by simp; omega))]
    rw [ih (fun j => w (j+1)) (fun j => v (j+1)) (diff M a f) (fun j hj => h (j+1) (by simp; omega))]

theorem mix_add_weight (as : List H) (w v : Nat → Int) (f : H → Int) :
    mix M as (fun j => w j + v j) f = plus (mix M as w f) (mix M as v f) := by
  induction as generalizing w v f with
  | nil => funext x; simp [mix,plus,Int.add_mul]
  | cons a as ih =>
    simp only [mix,ih]
    funext x; simp [plus]; omega

theorem mix_add_f (as : List H) (w : Nat → Int) (f h : H → Int) :
    mix M as w (plus f h) = plus (mix M as w f) (mix M as w h) := by
  induction as generalizing w f h with
  | nil => funext x; simp [mix,plus,Int.mul_add]
  | cons a as ih =>
    simp only [mix,diff_plus,ih]
    funext x; simp [plus]; omega

theorem mix_shift_f (as : List H) (w : Nat → Int) (a : H) (f : H → Int) :
    mix M as w (shift M a f) = plus (mix M as w f) (mix M as w (diff M a f)) := by
  have he : shift M a f = plus f (diff M a f) := by funext x; simp [plus,diff]; omega
  rw [he,mix_add_f]
  -- Rewriting he may also replace shift in the target only through definally opaque diff; no issue.

theorem mix_zero (as : List H) (f : H → Int) : mix M as (fun _ => 0) f = fun _ => 0 := by
  induction as generalizing f with
  | nil => funext x; simp [mix]
  | cons a as ih =>
    simp [mix,ih]
    funext x; simp [plus]

theorem mix_first (as : List H) (f : H → Int) : mix M as (fun j => if j=0 then 1 else 0) f = f := by
  induction as generalizing f with
  | nil => funext x; simp [mix]
  | cons a as ih =>
    simp only [mix,ih]
    have he : (fun j : Nat => if j+1=0 then (1:Int) else 0)=(fun _ => 0) := by funext j; simp
    rw [he,mix_zero]; funext x; simp [plus]

/-- The coefficient of each j-fold difference is the exact number of its r-subset completions. -/
theorem eval_expansion (as : List H) (r : Nat) (f : H → Int) :
    eval M as r f = mix M as (weight as.length r) f := by
  induction as generalizing r f with
  | nil =>
    cases r with
    | zero => funext x; simp [eval,mix,weight,choose_zero]
    | succ r => funext x; simp [eval,mix,weight,choose_gt 0 (r+1) (by omega)]
  | cons a as ih =>
    cases r with
    | zero =>
      have he : weight (as.length+1) 0 = (fun j => if j=0 then 1 else 0) := by
        funext j; by_cases h : j=0
        · subst j; simp [weight,choose_zero]
        · simp [weight,h,show ¬j≤0 by omega]
      simp only [List.length_cons,eval,he,mix_first]
    | succ r =>
      simp only [List.length_cons,eval,mix]
      rw [ih (r+1) f,ih r (shift M a f),mix_shift_f]
      have h1 := mix_congr M as (weight (as.length+1) (r+1))
        (fun j => weight as.length (r+1) j + weight as.length r j) f
        (fun j hj => weight_pascal as.length r j hj)
      have h2 := mix_congr M as (fun j => weight (as.length+1) (r+1) (j+1))
        (weight as.length r) (diff M a f) (fun j _ => weight_shift as.length r j)
      rw [h1,h2,mix_add_weight]
      funext x; simp [plus]; omega

theorem mix_dvd (p : Int) (as : List H) (w : Nat → Int) (f : H → Int) (x : H)
    (h : ∀ gs : List H, gs.length≤as.length → p ∣ w gs.length * multi M gs f x) : p ∣ mix M as w f x := by
  induction as generalizing w f with
  | nil => exact h [] (by simp)
  | cons a as ih =>
    change p ∣ mix M as w f x + mix M as (fun j => w (j+1)) (diff M a f) x
    apply Int.dvd_add
    · exact ih w f (fun gs hg => h gs (by simp; omega))
    · apply ih
      intro gs hg
      exact h (a::gs) (by simp; omega)

/-- If the indexed subset coefficient is a unit modulo p, some binomial
    coefficient of index at most the sum of the coordinate budgets is a unit. -/
theorem augmentation (p : Int) (bs : List (H × Nat)) (as : List H) (r : Nat) (f : H → Int) (x : H)
    (hgen : Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hbin : ∀ b ∈ bs, ∀ j, 0<j → j<b.2+1 → p ∣ (choose (b.2+1) j : Int))
    (hunit : ¬p ∣ eval M as r f x) :
    ∃ j, j≤r ∧ j≤budget bs ∧ ¬p ∣ (choose (as.length-j) (r-j) : Int) := by
  apply Classical.byContradiction
  intro hno
  apply hunit
  rw [eval_expansion]
  apply mix_dvd
  intro gs _
  by_cases hr : gs.length≤r
  · by_cases hb : gs.length≤budget bs
    · have hc : p ∣ (choose (as.length-gs.length) (r-gs.length) : Int) := by
        apply Classical.byContradiction
        intro hn; exact hno ⟨gs.length,hr,hb,hn⟩
      simp only [weight,ite_eq_left hr]
      exact Int.dvd_mul_of_dvd_left hc
    · have ha := coordinate_annih M p bs f hgen horder hbin
      exact Int.dvd_mul_of_dvd_right (ha gs (by omega) x)
  · simp [weight,hr]

/-- Literal indexed subset sums. Equal labels in a quotient still occur at distinct indices. -/
def sums : List H → Nat → List H
  | _, 0 => [M.zero]
  | [], _+1 => []
  | a::as, r+1 => sums as (r+1) ++ (sums as r).map (M.add a)

theorem eval_sums (as : List H) (r : Nat) (f : H → Int) (x : H) :
    eval M as r f x = ((sums M as r).map (fun h => f (M.add h x))).sum := by
  induction as generalizing r f with
  | nil => cases r <;> simp [eval,sums,M.zero_add]
  | cons a as ih =>
    cases r with
    | zero => simp [eval,sums,M.zero_add]
    | succ r =>
      simp only [eval,sums,plus,List.map_append,List.map_map,List.sum_append]
      rw [ih (r+1) f,ih r (shift M a f)]
      congr 1
      simp [Function.comp_def,shift,M.assoc]

theorem sum_delta [DecidableEq H] (as : List H) (y : H) :
    (as.map (fun h => if h=y then (1:Int) else 0)).sum = (as.countP (fun h => decide (h=y)) : Int) := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    by_cases h : a=y <;> simp [h,ih,Int.natCast_add,Int.add_comm]

theorem eval_delta [DecidableEq H] (as : List H) (r : Nat) (y : H) :
    eval M as r (fun h => if h=y then 1 else 0) M.zero = ((sums M as r).countP (fun h => decide (h=y)) : Int) := by
  rw [eval_sums]
  have he : ∀ a, M.add a M.zero=a := fun a => (M.comm a M.zero).trans (M.zero_add a)
  simp only [he]
  exact sum_delta _ y

/-- Direct uniform-marginal formulation of the augmentation obstruction. -/
theorem augmentation_count [DecidableEq H] (p : Int) (bs : List (H × Nat)) (as : List H) (r : Nat) (y : H)
    (hgen : Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hbin : ∀ b ∈ bs, ∀ j, 0<j → j<b.2+1 → p ∣ (choose (b.2+1) j : Int))
    (hunit : ¬p ∣ ((sums M as r).countP (fun h => decide (h=y)) : Int)) :
    ∃ j, j≤r ∧ j≤budget bs ∧ ¬p ∣ (choose (as.length-j) (r-j) : Int) := by
  apply augmentation M p bs as r (fun h => if h=y then 1 else 0) M.zero hgen horder hbin
  rwa [eval_delta]


def orderProduct (bs : List (H × Nat)) : Nat := (bs.map (fun b => b.2+1)).prod

theorem budget_product (bs : List (H × Nat)) : budget bs+1 ≤ orderProduct bs := by
  induction bs with
  | nil => simp [budget,orderProduct]
  | cons b bs ih =>
    have he : (b.2+1)*(budget bs+1) = b.2+budget bs+1+b.2*budget bs := by grind
    have hl := Nat.mul_le_mul_left (b.2+1) ih
    simp only [budget,orderProduct,List.map_cons,List.sum_cons,List.prod_cons] at *
    omega

theorem budget_positive (bs : List (H × Nat)) (hne : bs ≠ []) (hpos : ∀ b ∈ bs, 0<b.2) : 0<budget bs := by
  cases bs with
  | nil => contradiction
  | cons b bs =>
    have h := hpos b (List.mem_cons.mpr (Or.inl rfl))
    simp [budget]; omega

theorem budget_strict (bs : List (H × Nat)) (hlen : 2≤bs.length) (hpos : ∀ b ∈ bs, 0<b.2) : budget bs+1 < orderProduct bs := by
  cases bs with
  | nil => simp at hlen
  | cons b bs =>
    have hb := hpos b (List.mem_cons.mpr (Or.inl rfl))
    have hn : bs≠[] := by intro h; subst bs; simp at hlen
    have hp := budget_positive bs hn (fun a ha => hpos a (List.mem_cons.mpr (Or.inr ha)))
    have hmul := Nat.mul_pos hb hp
    have he : (b.2+1)*(budget bs+1)=b.2+budget bs+1+b.2*budget bs := by grind
    have hh := Nat.mul_le_mul_left (b.2+1) (budget_product bs)
    simp only [budget,orderProduct,List.map_cons,List.sum_cons,List.prod_cons] at *
    omega

theorem budget_equality_cyclic (bs : List (H × Nat)) (heq : budget bs+1=orderProduct bs)
    (hpos : ∀ b ∈ bs, 0<b.2) : bs.length≤1 := by
  by_cases hh : 2≤bs.length
  · have h := budget_strict bs hh hpos; omega
  · omega

variable {G : Type} (P : AddMonoid G)

/-- Homomorphic projection preserves the literal enumeration with multiplicity. -/
theorem sums_map (φ : G → H) (hzero : φ P.zero=M.zero)
    (hadd : ∀ a b, φ (P.add a b)=M.add (φ a) (φ b)) (as : List G) (r : Nat) :
    sums M (as.map φ) r = (sums P as r).map φ := by
  induction as generalizing r with
  | nil => cases r <;> simp [sums,hzero]
  | cons a as ih =>
    cases r with
    | zero => simp [sums,hzero]
    | succ r => simp [sums,List.map_append,List.map_map,ih,hadd,Function.comp_def]

/-- Actual perfect enumeration transported through a homomorphism, whose
    carrier fibre at y has cardinality prime to p. No quotient labels need be distinct. -/
theorem perfect_augmentation [DecidableEq H] (p : Int) (bs : List (H × Nat)) (as carrier : List G) (r : Nat)
    (φ : G → H) (hzero : φ P.zero=M.zero) (hadd : ∀ a b, φ (P.add a b)=M.add (φ a) (φ b))
    (hperfect : (sums P as r).Perm carrier) (y : H)
    (hunit : ¬p ∣ ((carrier.map φ).countP (fun h => decide (h=y)) : Int))
    (hgen : Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hbin : ∀ b ∈ bs, ∀ j, 0<j → j<b.2+1 → p ∣ (choose (b.2+1) j : Int)) :
    ∃ j, j≤r ∧ j≤budget bs ∧ ¬p ∣ (choose (as.length-j) (r-j) : Int) := by
  have hp := List.Perm.map φ hperfect
  rw [← sums_map M P φ hzero hadd as r] at hp
  have he := hp.countP_eq (fun h => decide (h=y))
  have hu : ¬p ∣ ((sums M (as.map φ) r).countP (fun h => decide (h=y)) : Int) := by rwa [he]
  simpa using augmentation_count M p bs (as.map φ) r y hgen horder hbin hu

/-- Bound on the *first* nonzero coefficient J. Taking a primary product gives
    J <= sum_i (p^a_i-1) <= p^v-1; the last inequality is proved above. -/
theorem first_unit_bound [DecidableEq H] (p : Int) (bs : List (H × Nat)) (as carrier : List G) (r J : Nat)
    (φ : G → H) (hzero : φ P.zero=M.zero) (hadd : ∀ a b, φ (P.add a b)=M.add (φ a) (φ b))
    (hperfect : (sums P as r).Perm carrier) (y : H)
    (hunit : ¬p ∣ ((carrier.map φ).countP (fun h => decide (h=y)) : Int))
    (hgen : Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hbin : ∀ b ∈ bs, ∀ j, 0<j → j<b.2+1 → p ∣ (choose (b.2+1) j : Int))
    (hfirst : ∀ j, j≤r → j<J → p ∣ (choose (as.length-j) (r-j) : Int)) :
    J≤budget bs ∧ J<orderProduct bs := by
  obtain ⟨j,hjr,hjb,hu⟩ := perfect_augmentation M P p bs as carrier r φ hzero hadd hperfect y hunit hgen horder hbin
  have hj : J≤j := by
    by_cases h : j<J
    · exact False.elim (hu (hfirst j hjr h))
    · omega
  have hp := budget_product bs
  omega


/-- The usual divisor definition of a natural prime. -/
def Prime (p : Nat) : Prop := 2≤p ∧ ∀ d, d∣p → d=1 ∨ d=p

theorem prime_coprime (p k : Nat) (hp : Prime p) (h : ¬p∣k) : Nat.Coprime p k := by
  apply Nat.coprime_iff_gcd_eq_one.mpr
  rcases hp.2 (p.gcd k) (Nat.gcd_dvd_left p k) with hh | hh
  · exact hh
  · exact False.elim (h (hh ▸ Nat.gcd_dvd_right p k))

/-- Marking one of k+1 selected indices proves this Pascal-binomial identity. -/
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

/-- If 0<k<p^a, then p^a dividing kN forces p dividing N.
    Induction cancels a factor of p whenever p divides k. -/
theorem power_divisibility (p a k N : Nat) (hp : Prime p) (hk : 0<k) (hlt : k<p^a)
    (hd : p^a∣k*N) : p∣N := by
  induction a generalizing k with
  | zero => simp at hlt; omega
  | succ a ih =>
    have hp0 : 0<p := by have := hp.1; omega
    by_cases hpk : p∣k
    · obtain ⟨t,ht⟩ := hpk
      subst k
      have ht0 : 0<t := by cases t <;> simp at hk <;> omega
      have hlt' : t<p^a := by
        rw [Nat.pow_succ,Nat.mul_comm (p^a) p] at hlt
        exact Nat.lt_of_mul_lt_mul_left hlt
      obtain ⟨z,hz⟩ := hd
      have hdiv : p^a∣t*N := by
        refine ⟨z,?_⟩
        apply Nat.eq_of_mul_eq_mul_left hp0
        simpa [Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hz
      exact ih t ht0 hlt' hdiv
    · apply (prime_coprime p k hp hpk).dvd_of_dvd_mul_left
      exact Nat.dvd_trans (by rw [Nat.pow_succ]; exact Nat.dvd_mul_left p (p^a)) hd

/-- Full prime-power row divisibility, proved from the literal Pascal recurrence. -/
theorem choose_prime_power (p a k : Nat) (hp : Prime p) (hk : 0<k) (hlt : k<p^a) :
    p∣choose (p^a) k := by
  apply power_divisibility p a k (choose (p^a) k) hp hk hlt
  have hq : 0<p^a := Nat.pow_pos (by have := hp.1; omega)
  obtain ⟨n,hn⟩ : ∃ n, p^a=n+1 := ⟨p^a-1, by omega⟩
  obtain ⟨j,hj⟩ : ∃ j, k=j+1 := ⟨k-1, by omega⟩
  rw [hn,hj,choose_times]
  exact Nat.dvd_mul_right _ _

/-- Genuine prime-power coordinate version, with no binomial divisibility premise. -/
theorem primary_first_unit_bound [DecidableEq H] (p : Nat) (hp : Prime p) (bs : List (H × Nat)) (as carrier : List G) (r J : Nat)
    (φ : G → H) (hzero : φ P.zero=M.zero) (hadd : ∀ a b, φ (P.add a b)=M.add (φ a) (φ b))
    (hperfect : (sums P as r).Perm carrier) (y : H)
    (hunit : ¬(p:Int) ∣ ((carrier.map φ).countP (fun h => decide (h=y)) : Int))
    (hgen : Gen M (bs.map Prod.fst))
    (horder : ∀ b ∈ bs, wordSum M (List.replicate (b.2+1) b.1) = M.zero)
    (hpow : ∀ b ∈ bs, ∃ a : Nat, b.2+1=p^a)
    (hfirst : ∀ j, j≤r → j<J → (p:Int) ∣ (choose (as.length-j) (r-j) : Int)) :
    J≤budget bs ∧ J<orderProduct bs := by
  apply first_unit_bound M P (p:Int) bs as carrier r J φ hzero hadd hperfect y hunit hgen horder ?_ hfirst
  intro b hb j hj0 hjq
  obtain ⟨a,ha⟩ := hpow b hb
  rw [ha]
  exact Int.natCast_dvd_natCast.mpr (choose_prime_power p a j hp hj0 (by omega))

theorem sums_length (as : List H) (r : Nat) : (sums M as r).length=choose as.length r := by
  induction as generalizing r with
  | nil => cases r <;> simp [sums,choose]
  | cons a as ih =>
    cases r with
    | zero => simp [sums,choose_zero]
    | succ r => simp [sums,choose,ih,Nat.add_comm]

#print axioms budget_annih
#print axioms shift_binomial
#print axioms cyclic_nil
#print axioms coordinate_annih
#print axioms eval_expansion
#print axioms augmentation_count
#print axioms budget_product
#print axioms budget_equality_cyclic
#print axioms sums_map
#print axioms perfect_augmentation
#print axioms first_unit_bound
#print axioms choose_prime_power
#print axioms primary_first_unit_bound
#print axioms sums_length
end Q12Aug43

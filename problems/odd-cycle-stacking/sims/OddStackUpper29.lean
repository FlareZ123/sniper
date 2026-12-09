import Std
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

namespace OddStackUpper29

-- All quantities are signed integers; negative messages are permitted.
def F (s : Int) : Int := if s <= 1 then 2*s-3 else s/2-s%2
def G (s : Int) : Int := if s <= 1 then 2*s-3 else s/2-1
def I (z : Int) : Int := 2*z+3*max 0 ((2-z)/2)

theorem F_specs (s : Int) :
    F s % 3 = (-s)%3 ∧
    1 ≤ (2*s-F s)/3 ∧ 0 ≤ (s-2*F s)/3 ∧
    2*((2*s-F s)/3)-(s-2*F s)/3 = s ∧
    (2*s-F s)/3-2*((s-2*F s)/3) = F s := by
  unfold F
  split <;> omega

theorem F_max (s p q : Int) (hp : 1 ≤ p) (hq : 0 ≤ q)
    (h : 2*p-q=s) : p-2*q ≤ F s := by
  unfold F
  split <;> omega

theorem G_le_F (s : Int) : G s ≤ F s := by unfold G F; split <;> omega

theorem G_mono (s t : Int) (h : s ≤ t) : G s ≤ G t := by
  unfold G; split <;> split <;> omega

theorem I_specs (z : Int) :
    I z % 3 = (-z)%3 ∧
    1 ≤ z+2*max 0 ((2-z)/2) ∧
    2*(z+2*max 0 ((2-z)/2))-max 0 ((2-z)/2) = I z := by
  unfold I; simp only [Int.max_def]
  split <;> omega

theorem I_min (z p q : Int) (hp : 1 ≤ p) (hq : 0 ≤ q)
    (h : p-2*q=z) : I z ≤ 2*p-q := by
  unfold I; simp only [Int.max_def]
  split <;> omega

theorem I_add_three (z j : Int) (hj : 0 ≤ j) :
    ∃ p q : Int, 1 ≤ p ∧ 0 ≤ q ∧ p-2*q=z ∧ 2*p-q=I z+3*j := by
  refine ⟨z+2*max 0 ((2-z)/2)+2*j,max 0 ((2-z)/2)+j,?_⟩
  unfold I; simp only [Int.max_def]
  split <;> omega

theorem I_hi (z : Int) (h : 1 ≤ z) : I z = 2*z := by
  unfold I; simp only [Int.max_def]; split <;> omega

theorem I_lo (z : Int) (h : z ≤ 0) : 2*I z ≤ z+6 ∧ I z ≤ 3 := by
  unfold I; simp only [Int.max_def]; split <;> omega

theorem F_neg (s : Int) (h : F s < 0) : s ≤ 1 ∧ F s = 2*s-3 := by
  unfold F at *; split at h <;> split <;> omega

theorem F_nonneg_input (s : Int) (h : 0 ≤ F s) : s ≤ 2*F s+3 := by
  unfold F at *; split at h <;> split <;> omega

-- Literal recursion on the list of vertices nearest-to-farthest from root.
-- An empty suffix has zero moves, hence zero message.
def inward : List Int → Int
  | [] => 0
  | c::cs => if c+cs.sum=0 then 0 else F (c+inward cs)

def B (xs : List Int) : Int := 2 ^ xs.length

theorem B_pos (xs : List Int) : 1 ≤ B xs := by
  unfold B; have := Int.pow_pos (n:=2) (m:=xs.length) (by decide); omega

@[simp] theorem B_cons (c : Int) (cs : List Int) : B (c::cs)=2*B cs := by
  simp [B, Int.pow_succ, Int.mul_comm]

theorem sum_nonneg (xs : List Int) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons c cs ih =>
    have hc := h c (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.sum_cons]; omega

-- Inductive arithmetic step; b is 2^(k-1), so b>=2 except the one-edge base.
theorem inward_step (b m v c : Int) (hb : 2 ≤ b) (hm : 0 ≤ m) (hc : 0 ≤ c)
    (hmin : 3-2*b ≤ v)
    (hn : v < 0 → m-v ≤ 2*b-2)
    (hp : 0 ≤ v → m ≤ b*(v+3)-3) :
    let w := F (v+c)
    3-4*b ≤ w ∧
    (w < 0 → m+c-w ≤ 4*b-2) ∧
    (0 ≤ w → m+c ≤ (2*b)*(w+3)-3) ∧
    (w ≤ -4 → m+c ≤ 2*b-2+(w+3)/2) := by
  dsimp
  have hmin' : 3-4*b ≤ F (v+c) := by
    unfold F; split <;> omega
  refine ⟨hmin',?_,?_,?_⟩
  · intro hw
    obtain ⟨hs,he⟩ := F_neg (v+c) hw
    by_cases hv : v < 0
    · have hh := hn hv; omega
    · have hh := hp (by omega)
      have hv01 : v=0 ∨ v=1 := by omega
      rcases hv01 with rfl | rfl <;> simp only [Int.zero_add, Int.reduceAdd] at hh he hs ⊢ <;> omega
  · intro hw
    have hs := F_nonneg_input (v+c) hw
    by_cases hv : v < 0
    · have hh := hn hv
      have hm1 := Int.mul_nonneg (show 0 ≤ 2*b-2 by omega) (show 0 ≤ F (v+c) by omega)
      simp only [Int.sub_mul, Int.mul_add, Int.mul_assoc] at *
      omega
    · have hh := hp (by omega)
      have hm1 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ b by omega) hc
      have hm2 := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ b by omega)
      simp only [Int.one_mul, Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] at *
      omega
  · intro hw
    obtain ⟨hs,he⟩ := F_neg (v+c) (by omega)
    have hv : v<0 := by omega
    have hh := hn hv
    omega

-- Actual list theorem, not just an unconstrained scalar implication.
theorem inward_envelope (xs : List Int) (h : ∀ a ∈ xs, 0 ≤ a) :
    3-2*B xs ≤ inward xs ∨ xs=[] := by
  induction xs with
  | nil => exact Or.inr rfl
  | cons c cs ih =>
    have hc := h c (by simp)
    have hh : ∀ a ∈ cs, 0 ≤ a := fun a ha => h a (by simp [ha])
    have hm := sum_nonneg cs hh
    have hb := B_pos cs
    simp only [inward,B_cons]
    by_cases hz : c+cs.sum=0
    · simp [hz]; omega
    · simp [hz]
      cases ih hh with
      | inl hp => unfold F; split <;> omega
      | inr he => subst cs; simp [inward,B] at *; unfold F; split <;> omega

theorem inward_mass (xs : List Int) (h : ∀ a ∈ xs, 0 ≤ a) :
    (inward xs < 0 → xs.sum-inward xs ≤ 2*B xs-2) ∧
    (0 ≤ inward xs → xs.sum ≤ B xs*(inward xs+3)-3) ∧
    (2 ≤ xs.length → inward xs ≤ -4 → xs.sum ≤ B xs-2+(inward xs+3)/2) := by
  induction xs with
  | nil => simp [inward,B]
  | cons c cs ih =>
    have hc := h c (by simp)
    have hh : ∀ a ∈ cs, 0 ≤ a := fun a ha => h a (by simp [ha])
    have hm := sum_nonneg cs hh
    cases cs with
    | nil =>
      simp [inward,B] at *
      by_cases hz : c=0
      · simp [hz]
      · simp [hz,F]; split <;> omega
    | cons d ds =>
      have hb : 2 ≤ B (d::ds) := by rw [B_cons]; have := B_pos ds; omega
      have hmin := inward_envelope (d::ds) hh
      simp only [List.cons_ne_nil, or_false] at hmin
      obtain ⟨hn,hp,_⟩ := ih hh
      have hs := inward_step (B (d::ds)) (d::ds).sum (inward (d::ds)) c hb hm hc hmin hn hp
      rw [show inward (c::d::ds) = (if c+(d::ds).sum=0 then 0 else F (c+inward (d::ds))) from rfl,
        show (c::d::ds).sum = c+(d::ds).sum from rfl, B_cons c (d::ds)]
      by_cases hz : c+(d::ds).sum=0
      · rw [ite_eq_left hz]
        simp only [Int.zero_add, Int.mul_add, Int.add_mul, Int.mul_assoc]
        omega
      · rw [ite_eq_right hz]
        refine ⟨?_,?_,?_⟩
        · intro hw
          have hh := hs.2.1 (by simpa only [Int.add_comm] using hw)
          have hsum : (d::ds).sum = d+ds.sum := rfl
          simpa only [Int.add_comm c (d::ds).sum, Int.add_comm c (inward (d::ds)), ← Int.mul_assoc, Int.reduceMul] using hh
        · intro hw
          have hh := hs.2.2.1 (by simpa only [Int.add_comm] using hw)
          simpa only [Int.add_comm c (d::ds).sum, Int.add_comm c (inward (d::ds))] using hh
        · intro _ hw
          have hh := hs.2.2.2 (by simpa only [Int.add_comm] using hw)
          simpa only [Int.add_comm c (d::ds).sum, Int.add_comm c (inward (d::ds))] using hh


-- Outward cost: list consists of the interior piles, nearest to source first.
def outward (z : Int) : List Int → Int
  | [] => I z
  | c::cs => I (outward z cs-c)

def OB (a b m C : Int) : Prop :=
  2*C ≤ a*b ∧ (4 ≤ C → 2*(m+C) ≤ a*b) ∧
  (C ≤ 3 → 2*m ≤ (6-C)*b-2*(6-a))

theorem outward_step (a b m v c : Int)
    (ha : a=2 ∨ a=3) (hb : b=2 ∨ 4≤b) (hc : 0≤c)
    (hex : a=2 → b=2 → v≠3) (hv : OB a b m v) :
    OB a (2*b) (m+c) (I (v-c)) := by
  have hb2 : 2≤b := by omega
  obtain ⟨hu,hh,hl⟩ := hv
  have hab : 6 ≤ 2*(a*b) := by rcases ha with rfl|rfl <;> omega
  have hprod : a*(2*b)=2*(a*b) := by ac_rfl
  have hi : 1≤v-c → I (v-c)=2*(v-c) := I_hi _
  have hj : v-c≤0 → 2*I (v-c)≤v-c+6 ∧ I (v-c)≤3 := I_lo _
  refine ⟨?_,?_,?_⟩
  · by_cases hs : 1≤v-c
    · rw [hi hs, hprod]; omega
    · have h := (hj (by omega)).2
      rw [hprod]; omega
  · intro hC
    have hs : 2≤v-c := by
      by_cases h : 1≤v-c
      · have := hi h; omega
      · have := hj (by omega); omega
    rw [hi (by omega), hprod]
    by_cases h : 4≤v
    · have := hh h; omega
    · have h23 : v=2 ∨ v=3 := by omega
      rcases h23 with rfl|rfl
      · have := hl (by omega)
        rcases ha with rfl|rfl <;> omega
      · have := hl (by omega)
        rcases ha with rfl|rfl
        · have hb4 : 4≤b := by
            rcases hb with h|h
            · exact False.elim (hex rfl h rfl)
            · exact h
          omega
        · omega
  · intro hC
    have hs : v-c≤1 := by
      by_cases h : 2≤v-c
      · have := hi (by omega); omega
      · omega
    by_cases h1 : v-c=1
    · have hI : I (v-c)=2 := by rw [hi (by omega)]; omega
      rw [hI]
      by_cases h : 4≤v
      · have := hh h
        rcases ha with rfl|rfl <;> omega
      · have hlow := hl (by omega)
        have hmul := Int.mul_nonneg (show 0≤b-2 by omega) (show 0≤v by omega)
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_comm] at *
        omega
    · have hj' := hj (by omega)
      let C := I (v-c)
      change C≤3 at hC
      change 2*(m+c)≤(6-C)*(2*b)-2*(6-a)
      have hc' : c≤v-2*C+6 := by dsimp [C]; omega
      by_cases h : 4≤v
      · have hhigh := hh h
        have hmul := Int.mul_nonneg (show 0≤b-2 by omega) (show 0≤12-2*C-a by omega)
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.add_mul, Int.mul_add] at *
        omega
      · have hlow := hl (by omega)
        have hv' : 2*C-6≤v := by omega
        have hmul := Int.mul_le_mul_of_nonpos_left (show 2-b≤0 by omega) hv'
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.add_mul, Int.mul_add] at *
        omega


def a2 (z : Int) : Int := if z=0 then 3 else 2

theorem outward_mass (z : Int) (hz : z=-1 ∨ z=0 ∨ z=1)
    (xs : List Int) (h : ∀ a ∈ xs, 0≤a) :
    OB (a2 z) (2*B xs) xs.sum (outward z xs) := by
  have ha : a2 z=2 ∨ a2 z=3 := by unfold a2; split <;> omega
  induction xs with
  | nil => rcases hz with rfl|rfl|rfl <;> unfold OB <;> decide
  | cons c cs ih =>
    have hc := h c (by simp)
    have hh : ∀ a ∈ cs, 0≤a := fun a ha => h a (by simp [ha])
    have hb : 2*B cs=2 ∨ 4≤2*B cs := by
      cases cs with
      | nil => left; decide
      | cons d ds => rw [B_cons]; have := B_pos ds; omega
    have hex : a2 z=2 → 2*B cs=2 → outward z cs≠3 := by
      intro h1 h2
      cases cs with
      | nil => rcases hz with rfl|rfl|rfl <;> simp [a2,outward,I,Int.max_def] at *
      | cons d ds => rw [B_cons] at h2; have := B_pos ds; omega
    have hs := outward_step (a2 z) (2*B cs) cs.sum (outward z cs) c ha hb hc hex (ih hh)
    simpa only [B_cons, List.sum_cons, outward, Int.add_comm c cs.sum] using hs

-- A residue-compatible cost no more than x+2 is necessarily affordable.
theorem affordable (x k : Int) (h : k≤x+2) (hr : k%3=x%3) :
    ∃ j : Int, 0≤j ∧ x=k+3*j := by
  refine ⟨(x-k)/3,?_⟩; omega

-- Three consecutive signed residues cover all possibilities.
theorem residue_choice (x a b c e : Int)
    (he : e=1 ∨ e= -1) (hab : (b-a)%3=e%3)
    (hbc : (c-b)%3=e%3) : a%3=x%3 ∨ b%3=x%3 ∨ c%3=x%3 := by
  rcases he with rfl|rfl <;> omega

-- Final two-reservoir fallback: at most three moves on the connecting edge,
-- then independent augmentation by multiples of three on the two paths.
theorem two_reservoir (x y : Int) (hx : 6≤x) (hy : -3≤y)
    (hr : x%3=y%3) :
    ∃ p j k : Int, 0≤p ∧ p≤3 ∧ 0≤j ∧ 0≤k ∧
      x=2*p+3*j ∧ y+p=3*k := by
  let r := (-y)%3
  let p := if y+r<0 then r+3 else r
  refine ⟨p,(x-2*p)/3,(y+p)/3,?_⟩
  dsimp [p,r]; split <;> omega

-- Exact residues for both actual path recursions.
def alt : List Int → Int
  | [] => 0
  | c::cs => -c-alt cs

def sign : Nat → Int
  | 0 => 1
  | k+1 => -sign k

theorem sign_cases (k : Nat) : sign k=1 ∨ sign k= -1 := by
  induction k with
  | zero => left; rfl
  | succ k ih => simp only [sign]; omega

theorem alt_zero (xs : List Int) (h : ∀ a ∈ xs, 0≤a) (hz : xs.sum=0) : alt xs=0 := by
  induction xs with
  | nil => rfl
  | cons c cs ih =>
    have hc := h c (by simp)
    have hh : ∀ a ∈ cs, 0≤a := fun a ha => h a (by simp [ha])
    have hm := sum_nonneg cs hh
    simp only [List.sum_cons] at hz
    have hcz : c=0 := by omega
    have hsz : cs.sum=0 := by omega
    simp [alt,hcz,ih hh hsz]

theorem inward_residue (xs : List Int) (h : ∀ a ∈ xs, 0≤a) :
    inward xs % 3 = alt xs % 3 := by
  induction xs with
  | nil => decide
  | cons c cs ih =>
    have hh : ∀ a ∈ cs, 0≤a := fun a ha => h a (by simp [ha])
    by_cases hz : (c::cs).sum=0
    · have hzero := alt_zero (c::cs) h hz
      change (if c+cs.sum=0 then 0 else F (c+inward cs)) % 3 = alt (c::cs)%3
      rw [ite_eq_left (show c+cs.sum=0 from hz),hzero]
    · change (if c+cs.sum=0 then 0 else F (c+inward cs)) % 3 = alt (c::cs)%3
      rw [ite_eq_right (show c+cs.sum≠0 from hz)]
      have hf := (F_specs (c+inward cs)).1
      have hr := ih hh
      simp only [alt]
      omega

theorem outward_residue (z : Int) (xs : List Int) :
    outward z xs % 3 = (sign (xs.length+1)*z-alt xs)%3 := by
  induction xs with
  | nil => simpa [outward,sign,alt] using (I_specs z).1
  | cons c cs ih =>
    have hi := (I_specs (outward z cs-c)).1
    simp only [outward,List.length_cons,sign,alt] at *
    simp only [Int.neg_mul] at *
    omega

-- Quantitative lower estimate from a positive far tip, with monotone G.
def giter : Nat → Int → Int
  | 0,t => t
  | k+1,t => G (giter k t)

theorem giter_mono (k : Nat) (s t : Int) (h : s≤t) : giter k s≤giter k t := by
  induction k with
  | zero => exact h
  | succ k ih => exact G_mono _ _ ih

theorem giter_add (k l : Nat) (t : Int) : giter (k+l) t=giter k (giter l t) := by
  induction k with
  | zero => simp [giter]
  | succ k ih => rw [Nat.succ_add]; simp only [giter,ih]

theorem giter_small (k : Nat) (t : Int) (ht : t≤1) :
    giter k t=3+(t-3)*(2:Int)^k := by
  induction k with
  | zero => simp [giter]; omega
  | succ k ih =>
    have hp : 1≤(2:Int)^k := by have := Int.pow_pos (n:=2) (m:=k) (by decide); omega
    have hmul := Int.mul_nonpos_of_nonpos_of_nonneg (show t-3≤0 by omega) (show 0≤(2:Int)^k-1 by omega)
    have hsmall : giter k t≤1 := by rw [ih]; simp only [Int.mul_sub,Int.mul_one] at hmul; omega
    change G (giter k t)=3+(t-3)*(2:Int)^(k+1)
    have he : G (giter k t)=2*giter k t-3 := by unfold G; rw [ite_eq_left hsmall]
    rw [he,ih,Int.pow_succ]
    simp only [Int.mul_add,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm,Int.add_mul]
    omega

theorem inward_tip_lower (xs : List Int) (h : ∀ a ∈ xs,0≤a) (t : Int) (ht : 0<t) :
    giter (xs.length+1) t ≤ inward (xs++[t]) := by
  induction xs with
  | nil =>
    change G t ≤ (if t+0=0 then 0 else F (t+0))
    rw [Int.add_zero,ite_eq_right (by omega)]
    exact G_le_F _
  | cons c cs ih =>
    have hc := h c (by simp)
    have hh : ∀ a ∈ cs, 0≤a := fun a ha => h a (by simp [ha])
    have hm := sum_nonneg cs hh
    have hs : c+(cs++[t]).sum≠0 := by simp [List.sum_append]; omega
    change G (giter (cs.length+1) t) ≤ (if c+(cs++[t]).sum=0 then 0 else F (c+inward (cs++[t])))
    rw [ite_eq_right hs]
    have hi := ih hh
    have h1 := G_mono _ _ (show giter (cs.length+1) t≤c+inward (cs++[t]) by omega)
    have h2 := G_le_F (c+inward (cs++[t])); omega

theorem inward_append_zero (xs : List Int) : inward (xs++[0])=inward xs := by
  induction xs with
  | nil => decide
  | cons c cs ih => simp [inward,List.sum_append,ih]

theorem inward_compress_tip (xs : List Int) (h : ∀ a ∈ xs,0≤a)
    (c t : Int) (hc : 0≤c) (ht : 0<t) (hf : 1≤F t) :
    inward (xs++[c,t])=inward (xs++[c+F t]) := by
  induction xs with
  | nil =>
    have h1 : t+0≠0 := by omega
    have h2 : c+t≠0 := by omega
    have h3 : c+F t+0≠0 := by omega
    simp [inward,h1,h2,h3]
    split <;> omega
  | cons d ds ih =>
    have hd := h d (by simp)
    have hh : ∀ a ∈ ds, 0≤a := fun a ha => h a (by simp [ha])
    have hm := sum_nonneg ds hh
    have h1 : d+(ds++[c,t]).sum≠0 := by simp [List.sum_append]; omega
    have h2 : d+(ds++[c+F t]).sum≠0 := by simp [List.sum_append]; omega
    simp only [List.cons_append,inward,ite_eq_right h1,ite_eq_right h2,ih hh]

#print axioms inward_residue
#print axioms outward_residue
#print axioms giter_small
#print axioms inward_tip_lower
#print axioms inward_compress_tip
#print axioms F_specs
#print axioms F_max
#print axioms G_le_F
#print axioms G_mono
#print axioms I_specs
#print axioms I_min
#print axioms I_add_three
#print axioms inward_mass
#print axioms outward_mass
#print axioms affordable
#print axioms residue_choice
#print axioms two_reservoir
end OddStackUpper29

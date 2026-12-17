import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

namespace Sidon17
abbrev Msg := BitVec 5

def dot (x c : Msg) : Bool :=
  let t := x &&& c
  t.getLsbD 0 ^^ t.getLsbD 1 ^^ t.getLsbD 2 ^^ t.getLsbD 3 ^^ t.getLsbD 4

def msgs : List Msg := (List.finRange 32).map (@BitVec.ofFin 5)

def sumF (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

@[simp] theorem sumF_nil (f : α → Nat) : sumF [] f = 0 := rfl
@[simp] theorem sumF_cons (a : α) (l : List α) (f : α → Nat) :
    sumF (a :: l) f = f a + sumF l f := rfl

theorem sumF_add (l : List α) (f g : α → Nat) :
    sumF l (fun x => f x + g x) = sumF l f + sumF l g := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [sumF_cons, ih]; omega

theorem sumF_congr (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x = g x) : sumF l f = sumF l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [sumF_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem sumF_mono (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) : sumF l f ≤ sumF l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sumF_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem sumF_const (l : List α) (k : Nat) : sumF l (fun _ => k) = k * l.length := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_succ, Nat.add_comm]

theorem sumF_mul (l : List α) (f : α → Nat) (k : Nat) :
    sumF l (fun x => k * f x) = k * sumF l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem sumF_swap (l : List α) (s : List β) (f : α → β → Nat) :
    sumF l (fun x => sumF s (f x)) = sumF s (fun y => sumF l (fun x => f x y)) := by
  induction l with
  | nil => simp [sumF_const]
  | cons a l ih => simp only [sumF_cons, ih, sumF_add]

def bit (x c : Msg) : Nat := (dot x c).toNat

def wt (cs : List Msg) (x : Msg) : Nat := sumF cs (bit x)

@[simp] theorem wt_cons (a : Msg) (cs : List Msg) (x : Msg) :
    wt (a :: cs) x = bit x a + wt cs x := rfl

@[simp] theorem wt_nil (x : Msg) : wt [] x = 0 := rfl

theorem dot_zero_left : ∀ c : Msg, dot 0 c = false := by decide

theorem dot_zero_right : ∀ x : Msg, dot x 0 = false := by decide

theorem dot_xor (x y c : Msg) : dot (x ^^^ y) c = (dot x c ^^ dot y c) := by
  simp only [dot, BitVec.getLsbD_and, BitVec.getLsbD_xor, Bool.and_xor_distrib_right]
  letI : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩
  ac_rfl

theorem xor_nonzero (x y : Msg) (h : x ≠ y) : x ^^^ y ≠ 0 := by
  exact fun e => h (BitVec.xor_eq_zero_iff.mp e)

theorem wt_zero (cs : List Msg) : wt cs 0 = 0 := by
  induction cs with
  | nil => rfl
  | cons a cs ih =>
    change bit (0 : Msg) a + wt cs 0 = 0
    rw [ih]
    unfold bit
    rw [dot_zero_left]
    rfl

theorem wt_le (cs : List Msg) (x : Msg) : wt cs x ≤ cs.length := by
  induction cs with
  | nil => simp
  | cons a cs ih =>
    simp only [wt_cons, List.length_cons]
    unfold bit
    cases dot x a <;> simp <;> omega

-- All finite truth tables use kernel reduction, not native_decide.
theorem first_table : ∀ c : Msg, c ≠ 0 → sumF msgs (fun x => bit x c) = 16 := by decide

theorem dot_sym (x y : Msg) : dot x y = dot y x := by
  simp [dot, BitVec.and_comm]

theorem dot_xor_right (x a b : Msg) : dot x (a ^^^ b) = (dot x a ^^ dot x b) := by
  rw [dot_sym x (a ^^^ b), dot_xor, dot_sym a x, dot_sym b x]

theorem bit_pair_id (x a b : Msg) :
    2 * (bit x a * bit x b) + bit x (a ^^^ b) = bit x a + bit x b := by
  unfold bit
  rw [dot_xor_right]
  cases dot x a <;> cases dot x b <;> decide

theorem cross_table (a b : Msg) (ha : a ≠ 0) (hb : b ≠ 0) :
    sumF msgs (fun x => bit x a * bit x b) = if a = b then 16 else 8 := by
  have h := sumF_congr msgs
    (fun x => 2 * (bit x a * bit x b) + bit x (a ^^^ b))
    (fun x => bit x a + bit x b) (fun x _ => bit_pair_id x a b)
  simp only [sumF_add, sumF_mul] at h
  rw [first_table a ha, first_table b hb] at h
  by_cases hab : a = b
  · subst b
    have hz : a ^^^ a = 0 := BitVec.xor_eq_zero_iff.mpr rfl
    rw [hz] at h
    have hzero : sumF msgs (fun x => bit x 0) = 0 := by
      calc
        _ = sumF msgs (fun _ => 0) := sumF_congr _ _ _ (by
          intro x _; unfold bit; rw [dot_zero_right]; rfl)
        _ = 0 := by simp [sumF_const]
    rw [hzero] at h
    simp only [↓reduceIte]
    omega
  · rw [first_table (a ^^^ b) (xor_nonzero a b hab)] at h
    simp [hab]
    omega

theorem first_moment (cs : List Msg) (hn : ∀ c ∈ cs, c ≠ 0) :
    sumF msgs (fun x => wt cs x) = 16 * cs.length := by
  induction cs with
  | nil => simp [sumF_const]
  | cons a cs ih =>
    simp only [wt_cons, sumF_add, List.length_cons, Nat.mul_succ]
    rw [first_table a (hn a (by simp)), ih (fun c hc => hn c (by simp [hc]))]
    omega

theorem cross_moment_lower (cs : List Msg) (a : Msg) (ha : a ≠ 0)
    (hn : ∀ c ∈ cs, c ≠ 0) : 8 * cs.length ≤
    sumF msgs (fun x => bit x a * wt cs x) := by
  induction cs with
  | nil => simp [sumF_const]
  | cons c cs ih =>
    simp only [wt_cons, Nat.mul_add, sumF_add, List.length_cons, Nat.mul_succ]
    rw [cross_table a c ha (hn c (by simp))]
    have hh := ih (fun z hz => hn z (by simp [hz]))
    split <;> omega

theorem sq_expand (a b : Nat) : (a+b)*(a+b) = a*a + (2*(a*b) + b*b) := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.two_mul, Nat.mul_comm b a]
  omega

theorem second_moment_lower (cs : List Msg) (hn : ∀ c ∈ cs, c ≠ 0) :
    8 * cs.length * (cs.length + 1) ≤ sumF msgs (fun x => wt cs x * wt cs x) := by
  induction cs with
  | nil => simp [sumF_const]
  | cons a cs ih =>
    have ha := hn a (by simp)
    have hn' : ∀ c ∈ cs, c ≠ 0 := fun c hc => hn c (by simp [hc])
    simp only [wt_cons, sq_expand, sumF_add, sumF_mul, List.length_cons]
    rw [cross_table a a ha ha]
    simp only [↓reduceIte]
    have hc := cross_moment_lower cs a ha hn'
    have hh := ih hn'
    have hid : 8 * (cs.length + 1) * (cs.length + 1 + 1) =
        8 * cs.length * (cs.length + 1) + 16 * cs.length + 16 := by
      simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
      omega
    rw [hid]
    omega


def nz : List Msg := msgs.filter (fun x => x != 0)
theorem nz_length : nz.length = 31 := by decide
theorem nz_nodup : nz.Nodup := by decide
theorem mem_nz : ∀ x : Msg, x ∈ nz ↔ x ≠ 0 := by decide
theorem msgs_split : msgs = 0 :: nz := by decide

def count (cs : List Msg) (v : Nat) (xs : List Msg) : Nat :=
  xs.countP (fun x => wt cs x == v)

theorem hist (cs : List Msg) (xs : List Msg)
    (h : ∀ x ∈ xs, wt cs x = 6 ∨ wt cs x = 8 ∨ wt cs x = 10 ∨ wt cs x = 12) :
    xs.length = count cs 6 xs + count cs 8 xs + count cs 10 xs + count cs 12 xs ∧
    sumF xs (fun x => wt cs x) =
      6 * count cs 6 xs + 8 * count cs 8 xs + 10 * count cs 10 xs + 12 * count cs 12 xs ∧
    sumF xs (fun x => wt cs x * wt cs x) =
      36 * count cs 6 xs + 64 * count cs 8 xs + 100 * count cs 10 xs + 144 * count cs 12 xs := by
  induction xs with
  | nil => simp [count]
  | cons a xs ih =>
    obtain ⟨hl, hm, hs⟩ := ih (fun x hx => h x (by simp [hx]))
    have ha := h a (by simp)
    rcases ha with ha | ha | ha | ha <;>
      simp [count, ha] at * <;>
      omega

theorem pair_local (a b : Bool) : (a ^^ b).toNat + a.toNat + b.toNat ≤ 2 := by
  cases a <;> cases b <;> decide

theorem pair_local_eq (a b : Bool)
    (h : (a ^^ b).toNat + a.toNat + b.toNat = 2) : (a || b) = true := by
  cases a <;> cases b <;> simp_all

theorem wt_pair_le (cs : List Msg) (a b : Msg) :
    wt cs (a ^^^ b) + wt cs a + wt cs b ≤ 2 * cs.length := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hl := pair_local (dot a c) (dot b c)
    simp only [wt_cons, List.length_cons, bit, dot_xor]
    omega

theorem wt_pair_cover (cs : List Msg) (a b : Msg)
    (h : wt cs (a ^^^ b) + wt cs a + wt cs b = 2 * cs.length) :
    ∀ c ∈ cs, (dot a c || dot b c) = true := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hl := pair_local (dot a c) (dot b c)
    have ht := wt_pair_le cs a b
    simp only [wt_cons, List.length_cons, bit, dot_xor] at h
    have hl' : (dot a c ^^ dot b c).toNat + (dot a c).toNat + (dot b c).toNat = 2 := by omega
    have ht' : wt cs (a ^^^ b) + wt cs a + wt cs b = 2 * cs.length := by omega
    intro d hd
    rcases List.mem_cons.mp hd with he | he
    · subst d; exact pair_local_eq _ _ hl'
    · exact ih ht' d he

theorem four_local (a b c d : Bool)
    (h : (a || b) = true ∧ (a || c) = true ∧ (a || d) = true ∧
         (b || c) = true ∧ (b || d) = true ∧ (c || d) = true) :
    (((a ^^ b) ^^ c) ^^ d).toNat + a.toNat + b.toNat + c.toNat + d.toNat = 4 := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

theorem wt_four_cover (cs : List Msg) (a b c d : Msg)
    (h : ∀ z ∈ cs, (dot a z || dot b z) = true ∧ (dot a z || dot c z) = true ∧
      (dot a z || dot d z) = true ∧ (dot b z || dot c z) = true ∧
      (dot b z || dot d z) = true ∧ (dot c z || dot d z) = true) :
    wt cs (((a ^^^ b) ^^^ c) ^^^ d) + wt cs a + wt cs b + wt cs c + wt cs d = 4 * cs.length := by
  induction cs with
  | nil => simp
  | cons z cs ih =>
    have hl := four_local _ _ _ _ (h z (by simp))
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [wt_cons, List.length_cons, bit, dot_xor]
    omega

theorem filter_count_le_one (xs : List α) (p : α → Bool) (hn : xs.Nodup)
    (h : ∀ a b, a ∈ xs → b ∈ xs → p a = true → p b = true → a = b) : xs.countP p ≤ 1 := by
  rw [List.countP_eq_length_filter]
  let ys := xs.filter p
  change ys.length ≤ 1
  by_cases hh : ys.length ≤ 1
  · exact hh
  · have h0 : 0 < ys.length := by omega
    have h1 : 1 < ys.length := by omega
    have hn' : ys.Nodup := List.Nodup.sublist List.filter_sublist hn
    have ha := List.mem_filter.mp (List.getElem_mem (l := ys) h0)
    have hb := List.mem_filter.mp (List.getElem_mem (l := ys) h1)
    have he := h _ _ ha.1 hb.1 ha.2 hb.2
    have hi := hn'.getElem_inj.mp he
    omega

theorem no_code_nonzero (cs : List Msg) (hlen : cs.length ≤ 13)
    (hn : ∀ c ∈ cs, c ≠ 0)
    (hmin : ∀ x : Msg, x ≠ 0 → 6 ≤ wt cs x)
    (heven : ∀ x : Msg, wt cs x % 2 = 0) : False := by
  have hw : ∀ x ∈ nz, wt cs x = 6 ∨ wt cs x = 8 ∨ wt cs x = 10 ∨ wt cs x = 12 := by
    intro x hx
    have h := hmin x ((mem_nz x).mp hx)
    have he := heven x
    have hu := wt_le cs x
    omega
  obtain ⟨hcnt, hsum, hsq⟩ := hist cs nz hw
  rw [nz_length] at hcnt
  have hm := first_moment cs hn
  have hs := second_moment_lower cs hn
  rw [msgs_split, sumF_cons, wt_zero, Nat.zero_add, hsum] at hm
  rw [msgs_split, sumF_cons, wt_zero, Nat.zero_mul, Nat.zero_add, hsq] at hs
  have hlen' : cs.length = 12 ∨ cs.length = 13 := by omega
  have ht : cs.length = 13 := by
    rcases hlen' with h12 | h13
    · rw [h12] at hm hs
      omega
    · exact h13
  rw [ht] at hm hs
  have hheavy : 4 ≤ count cs 10 nz + 3 * count cs 12 nz := by omega
  have no12 : ∀ x : Msg, wt cs x ≠ 12 := by
    intro x hx
    have forbid : ∀ y : Msg, 10 ≤ wt cs y → y = x := by
      intro y hy
      by_cases h : y = x
      · exact h
      · have hb := wt_pair_le cs y x
        have hl := hmin (y ^^^ x) (xor_nonzero y x h)
        omega
    have h10 : count cs 10 nz = 0 := by
      unfold count
      apply List.countP_eq_zero.mpr
      intro y hy h
      have hyw : wt cs y = 10 := by simpa using h
      have hh := forbid y (by omega)
      subst y
      omega
    have h12 : count cs 12 nz ≤ 1 := by
      unfold count
      apply filter_count_le_one nz _ nz_nodup
      intro a b _ _ ha hb
      have ha' : wt cs a = 12 := by simpa using ha
      have hb' : wt cs b = 12 := by simpa using hb
      rw [forbid a (by omega), forbid b (by omega)]
    omega
  have hc12 : count cs 12 nz = 0 := by
    unfold count
    apply List.countP_eq_zero.mpr
    intro x _ h
    exact no12 x (by simpa using h)
  have hc10 : 4 ≤ count cs 10 nz := by omega
  let ys := nz.filter (fun x => wt cs x == 10)
  have hylen : 4 ≤ ys.length := by
    simpa [ys, count, List.countP_eq_length_filter] using hc10
  have hynd : ys.Nodup := List.Nodup.sublist List.filter_sublist nz_nodup
  have hi0 : 0 < ys.length := by omega
  have hi1 : 1 < ys.length := by omega
  have hi2 : 2 < ys.length := by omega
  have hi3 : 3 < ys.length := by omega
  let a := ys[0]
  let b := ys[1]
  let c := ys[2]
  let d := ys[3]
  have ha : wt cs a = 10 := by
    have h := (List.mem_filter.mp (List.getElem_mem (l := ys) hi0)).2
    simpa [a] using h
  have hb : wt cs b = 10 := by
    have h := (List.mem_filter.mp (List.getElem_mem (l := ys) hi1)).2
    simpa [b] using h
  have hc : wt cs c = 10 := by
    have h := (List.mem_filter.mp (List.getElem_mem (l := ys) hi2)).2
    simpa [c] using h
  have hd : wt cs d = 10 := by
    have h := (List.mem_filter.mp (List.getElem_mem (l := ys) hi3)).2
    simpa [d] using h
  have hab : a ≠ b := fun h => by have hh := hynd.getElem_inj.mp h; omega
  have hac : a ≠ c := fun h => by have hh := hynd.getElem_inj.mp h; omega
  have had : a ≠ d := fun h => by have hh := hynd.getElem_inj.mp h; omega
  have hbc : b ≠ c := fun h => by have hh := hynd.getElem_inj.mp h; omega
  have hbd : b ≠ d := fun h => by have hh := hynd.getElem_inj.mp h; omega
  have hcd : c ≠ d := fun h => by have hh := hynd.getElem_inj.mp h; omega
  have pair : ∀ u v : Msg, wt cs u = 10 → wt cs v = 10 → u ≠ v →
      ∀ z ∈ cs, (dot u z || dot v z) = true := by
    intro u v hu hv huv
    have hl := hmin (u ^^^ v) (xor_nonzero u v huv)
    have hupp := wt_pair_le cs u v
    apply wt_pair_cover
    omega
  have hf := wt_four_cover cs a b c d (fun z hz =>
    ⟨pair a b ha hb hab z hz, pair a c ha hc hac z hz, pair a d ha hd had z hz,
     pair b c hb hc hbc z hz, pair b d hb hd hbd z hz, pair c d hc hd hcd z hz⟩)
  exact no12 (((a ^^^ b) ^^^ c) ^^^ d) (by omega)

-- Zero columns are permitted in the generator. Removing them does not alter weights.
theorem wt_filter_active (cs : List Msg) (x : Msg) :
    wt (cs.filter (fun c => c != 0)) x = wt cs x := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    by_cases h : c = 0
    · subst c
      have hz : bit x 0 = 0 := by unfold bit; rw [dot_zero_right]; rfl
      simp only [List.filter_cons, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte, wt_cons]
      rw [ih, hz, Nat.zero_add]
    · have h' : (c != (0 : Msg)) = true := by simpa using h
      simp only [List.filter_cons, h', ↓reduceIte, wt_cons, ih]

/-- No generator with five binary message bits and at most thirteen coordinates
can have every nonzero codeword of even weight at least six. No injectivity
assumption is needed: the weight hypothesis already implies it. -/
theorem no_even_binary_code_13_5_6 (cs : List Msg) (hlen : cs.length ≤ 13)
    (hmin : ∀ x : Msg, x ≠ 0 → 6 ≤ wt cs x)
    (heven : ∀ x : Msg, wt cs x % 2 = 0) : False := by
  let active := cs.filter (fun c => c != 0)
  apply no_code_nonzero active (Nat.le_trans (List.length_filter_le _ _) hlen)
  · intro c hc
    have h := (List.mem_filter.mp hc).2
    simpa using h
  · intro x hx
    rw [wt_filter_active]
    exact hmin x hx
  · intro x
    rw [wt_filter_active]
    exact heven x

#print axioms no_even_binary_code_13_5_6
end Sidon17

import Std
namespace RobustParity21

-- All binary words of a prescribed length, in prefix blocks.
def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

def parity : List Bool → Bool
  | [] => false
  | b::w => b != parity w

-- Hamming distance on equal-length lists. We make the unmatched tail
-- contribute its length as well, so the definition is total.
def dist : List Bool → List Bool → Nat
  | [], v => v.length
  | u, [] => u.length
  | b::u, c::v => (if b=c then 0 else 1) + dist u v

@[simp] theorem words_length (n : Nat) : (words n).length=2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [words,List.length_append,List.length_map,ih,Nat.pow_succ]; omega

@[simp] theorem mem_words (n : Nat) (w : List Bool) : w ∈ words n ↔ w.length=n := by
  induction n generalizing w with
  | zero => cases w <;> simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words]
    | cons b w => cases b <;> simp [words,ih]

@[simp] theorem words_nodup (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    simp only [words,List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · exact List.Pairwise.map _ (by intro a b h he; exact h (List.cons.inj he).2) ih
    · exact List.Pairwise.map _ (by intro a b h he; exact h (List.cons.inj he).2) ih
    · intro a ha b hb he
      simp only [List.mem_map] at ha hb
      obtain ⟨x,_,rfl⟩ := ha
      obtain ⟨y,_,rfl⟩ := hb
      cases he

@[simp] theorem dist_self (u : List Bool) : dist u u=0 := by
  induction u with
  | nil => rfl
  | cons b u ih => simp [dist,ih]

@[simp] theorem dist_cons_same (b : Bool) (u v : List Bool) : dist (b::u) (b::v)=dist u v := by simp [dist]

theorem dist_cons_flip (b : Bool) (u v : List Bool) : dist (b::u) ((!b)::v)=1+dist u v := by cases b <;> simp [dist]

-- A code is separated even if any one coordinate is lost.  At the
-- combinatorial level it suffices to prohibit distinct distance-one pairs.
def Independent (P : List Bool → Bool) : Prop :=
  ∀ u v, dist u v=1 → P u=true → P v=false

theorem prefix_at_most_one (P : List Bool → Bool) (h : Independent P) (w : List Bool) :
    ¬ (P (false::w)=true ∧ P (true::w)=true) := by
  intro ⟨h0,h1⟩
  have he : dist (false::w) (true::w)=1 := by simp [dist]
  have := h _ _ he h0
  simp [h1] at this

-- Count one selected extension per suffix. This avoids postulating the
-- maximum-size or parity structure of the code.
def extCount (P : List Bool → Bool) (w : List Bool) : Nat :=
  (if P (false::w) then 1 else 0)+(if P (true::w) then 1 else 0)

theorem extCount_le_one (P : List Bool → Bool) (h : Independent P) (w : List Bool) :
    extCount P w≤1 := by
  have hn := prefix_at_most_one P h w
  unfold extCount
  cases h0 : P (false::w) <;> cases h1 : P (true::w) <;> simp_all

theorem count_filter (P : List Bool → Bool) (l : List (List Bool)) :
    ((l.map (false :: ·)).filter P).length+((l.map (true :: ·)).filter P).length =
    (l.map (extCount P)).sum := by
  induction l with
  | nil => rfl
  | cons w l ih =>
    simp only [List.map_cons,List.filter_cons,List.sum_cons,extCount]
    cases h0 : P (false::w) <;> cases h1 : P (true::w) <;> simp_all <;> omega

theorem sum_le_length {A : Type} (f : A → Nat) (l : List A) (hf : ∀ a ∈ l, f a≤1) :
    (l.map f).sum≤l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := hf a (by simp)
    have h2 := ih (fun b hb => hf b (by simp [hb]))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem sum_eq_length_all_one {A : Type} (f : A → Nat) (l : List A) (hf : ∀ a ∈ l, f a≤1)
    (hs : (l.map f).sum=l.length) : ∀ a ∈ l, f a=1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := hf a (by simp)
    have hl : ∀ b ∈ l, f b≤1 := fun b hb => hf b (by simp [hb])
    have h2 := sum_le_length f l hl
    simp only [List.map_cons,List.sum_cons,List.length_cons] at hs
    have ha : f a=1 := by omega
    have ht : (l.map f).sum=l.length := by omega
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with e|e
    · subst b; exact ha
    · exact ih hl ht b e

theorem code_capacity (P : List Bool → Bool) (h : Independent P) (n : Nat) :
    ((words (n+1)).filter P).length ≤ 2^n := by
  rw [words,List.filter_append,List.length_append,count_filter,← words_length]
  exact sum_le_length (extCount P) (words n) (fun w _ => extCount_le_one P h w)

theorem saturated_one_per_suffix (P : List Bool → Bool) (h : Independent P) (n : Nat)
    (hs : ((words (n+1)).filter P).length=2^n) :
    ∀ w, w.length=n → extCount P w=1 := by
  rw [words,List.filter_append,List.length_append,count_filter,← words_length] at hs
  intro w hw
  exact sum_eq_length_all_one (extCount P) (words n) (fun w _ => extCount_le_one P h w) hs w ((mem_words n w).2 hw)

-- The choice of head is exactly one boolean function of the suffix.
def chooseHead (P : List Bool → Bool) (w : List Bool) : Bool := P (true::w)

theorem chooseHead_spec (P : List Bool → Bool) (w : List Bool) (he : extCount P w=1) (b : Bool) :
    P (b::w)=true ↔ b=chooseHead P w := by
  unfold extCount at he
  unfold chooseHead
  cases h0 : P (false::w) <;> cases h1 : P (true::w) <;> cases b <;> simp_all

theorem choice_flips (P : List Bool → Bool) (h : Independent P) (u v : List Bool)
    (hu : extCount P u=1) (hv : extCount P v=1) (hd : dist u v=1) :
    chooseHead P u ≠ chooseHead P v := by
  intro he
  let b := chooseHead P u
  have hpu := (chooseHead_spec P u hu b).2 rfl
  have hpv := (chooseHead_spec P v hv b).2 he
  have hbad := h (b::u) (b::v) (by simpa using hd) hpu
  simp [hpv] at hbad

-- Connectedness of the cube expressed as a constructive induction:
-- any Boolean labeling flipping on Hamming neighbors is parity plus a
-- constant on the full fixed-length cube.
theorem flip_label_parity (n : Nat) (f : List Bool → Bool)
    (hf : ∀ u v, u.length=n → v.length=n → dist u v=1 → f u ≠ f v) :
    ∀ w, w.length=n → f w = (parity w != f (List.replicate n false)) := by
  induction n generalizing f with
  | zero => intro w hw; have : w=[] := List.length_eq_zero_iff.mp hw; subst w; simp [parity]
  | succ n ih =>
    let g : List Bool → Bool := fun u => f (false::u)
    have hg : ∀ u v, u.length=n → v.length=n → dist u v=1 → g u ≠ g v := by
      intro u v hu hv hd
      exact hf _ _ (by simp [hu]) (by simp [hv]) (by simpa using hd)
    intro w hw
    cases w with
    | nil => simp at hw
    | cons b w =>
      have hn : w.length=n := by simpa using hw
      have he := ih g hg w hn
      have hflip := hf (false::w) (true::w) (by simp [hn]) (by simp [hn]) (by simp [dist])
      change f (false::w) = (parity w != f (false::List.replicate n false)) at he
      cases b with
      | false => simpa [parity,List.replicate_succ] using he
      | true =>
        simp only [parity,List.replicate_succ]
        rw [Bool.eq_not_of_ne (Ne.symm hflip), he]
        cases parity w <;> cases f (false::List.replicate n false) <;> rfl

-- Full saturated-code classification, uniform in k, not an enumeration.
theorem saturated_code_parity (P : List Bool → Bool) (h : Independent P) (n : Nat)
    (hs : ((words (n+1)).filter P).length=2^n) :
    ∃ c : Bool, ∀ w, w.length=n+1 → (P w=true ↔ parity w=c) := by
  let f := chooseHead P
  have he := saturated_one_per_suffix P h n hs
  have hf : ∀ u v, u.length=n → v.length=n → dist u v=1 → f u ≠ f v := by
    intro u v hu hv hd
    exact choice_flips P h u v (he u hu) (he v hv) hd
  let c := f (List.replicate n false)
  refine ⟨c,?_⟩
  intro w hw
  cases w with
  | nil => simp at hw
  | cons b w =>
    have hn : w.length=n := by simpa using hw
    rw [chooseHead_spec P w (he w hn) b]
    have hpar := flip_label_parity n f hf w hn
    change b=f w ↔ parity (b::w)=c
    change f w=(parity w != c) at hpar
    rw [hpar]
    cases b <;> cases hp : parity w <;> cases hc : c <;> simp [parity,hp]

-- The concrete word distance is zero only for equal words.
theorem dist_zero_iff (u v : List Bool) : dist u v=0 ↔ u=v := by
  induction u generalizing v with
  | nil => cases v <;> simp [dist]
  | cons b u ih =>
    cases v with
    | nil => simp [dist]
    | cons c v =>
      by_cases h : b=c
      · subst c; simp [ih]
      · simp [dist,h]

theorem min_distance_two (P : List Bool → Bool) (h : Independent P)
    (u v : List Bool) (hu : P u=true) (hv : P v=true) (hne : u≠v) : 2≤dist u v := by
  have hz : dist u v≠0 := fun h0 => hne ((dist_zero_iff u v).1 h0)
  have ho : dist u v≠1 := by
    intro h1
    have hb := h u v h1 hu
    simp [hv] at hb
  omega

-- A fixed-length parity class chooses exactly one extension of each suffix.
theorem parity_extCount (c : Bool) (w : List Bool) : extCount (fun w => parity w == c) w=1 := by
  unfold extCount
  cases c <;> cases hp : parity w <;> simp [parity,hp]

theorem count_parity (c : Bool) (n : Nat) : ((words (n+1)).filter (fun w => parity w == c)).length=2^n := by
  rw [words,List.filter_append,List.length_append,count_filter,← words_length]
  have hm : (words n).map (extCount (fun w => parity w == c)) = (words n).map (fun _ => 1) := by
    apply List.map_congr_left
    intro w _
    exact parity_extCount c w
  rw [hm]
  have hf : ∀ l : List (List Bool), (l.map (fun _ => 1 : List Bool → Nat)).sum=l.length := by
    intro l
    induction l with
    | nil => rfl
    | cons w l ih => simp [ih,Nat.add_comm]
  rw [hf,words_length]

-- The head coordinate among a parity class has half its words, for k>=2.
theorem head_count (c : Bool) (n : Nat) :
    ((words (n+2)).filter (fun w => (parity w == c) && w.headD false)).length=2^n := by
  rw [words,List.filter_append,List.length_append]
  simp only [List.filter_map,Function.comp_def,parity,List.headD_cons,Bool.and_false,Bool.and_true]
  simp only [List.length_map]
  have he0 : ∀ l : List (List Bool), (l.filter (fun _ => false)).length=0 := by
    intro l
    induction l with
    | nil => rfl
    | cons w l ih => simp [ih]
  rw [he0,Nat.zero_add]
  have he : (fun w : List Bool => (true != parity w) == c) = (fun w => parity w == !c) := by
    funext w
    cases c <;> cases parity w <;> rfl
  rw [he,count_parity]

-- Conversely, each fixed-length parity class has minimum distance two.
theorem distance_one_flips_parity (u v : List Bool) (hl : u.length=v.length)
    (hd : dist u v=1) : parity u ≠ parity v := by
  induction u generalizing v with
  | nil => cases v <;> simp [dist] at hl hd
  | cons b u ih =>
    cases v with
    | nil => simp at hl
    | cons c v =>
      have ht : u.length=v.length := by simpa using hl
      by_cases h : b=c
      · subst c
        have he : dist u v=1 := by simpa using hd
        have hp := ih v ht he
        simp only [parity]
        cases b <;> cases hu : parity u <;> cases hv : parity v <;> simp_all
      · have he : dist u v=0 := by simp [dist,h] at hd; omega
        have hu : u=v := (dist_zero_iff u v).1 he; subst v
        simp only [parity]
        cases b <;> cases c <;> cases parity u <;> simp_all

#print axioms distance_one_flips_parity
#print axioms dist_zero_iff
#print axioms min_distance_two
#print axioms count_parity
#print axioms head_count
#print axioms words_length
#print axioms mem_words
#print axioms words_nodup
#print axioms code_capacity
#print axioms saturated_one_per_suffix
#print axioms flip_label_parity
#print axioms saturated_code_parity
end RobustParity21

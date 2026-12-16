import Std
set_option maxRecDepth 10000
namespace Truncated50

def num : Nat → Nat → Nat
  | 0, t => (t-1)*(t+1)*(t+2)
  | k+1,t => num k t * (t+3+k)

theorem num_pos (k t : Nat) (ht : 2 ≤ t) : 0 < num k t := by
  induction k with
  | zero => simp [num]; omega
  | succ k ih => exact Nat.mul_pos ih (by omega)

theorem four_diff (u : Nat) :
  (u+1)*(u+3)*(u+4)*(u+3)^3 = (u+2)*(u+4)*(u+5)*(u+2)^3 + (2*u^4+18*u^3+53*u^2+53*u+4) := by
  grind

theorem four (t : Nat) (ht : 2 ≤ t) : num 0 (t+1) * t^3 < num 0 t * (t+1)^3 := by
  have he : t = t-2+2 := by omega
  obtain ⟨u, rfl⟩ : ∃ u : Nat, t = u+2 := ⟨t-2,he⟩
  simp only [num, Nat.add_sub_cancel]
  have h1 : u + 2 - 1 = u+1 := by omega
  have h2 : u + 2 + 1 - 1 = u+2 := by omega
  rw [h1]
  have h := four_diff u
  grind

theorem uniform_excluded_strict (k t : Nat) (ht : 2 ≤ t) :
    num k (t+1)*t^(3+k) < num k t*(t+1)^(3+k) := by
  induction k with
  | zero => exact four t ht
  | succ k ih =>
    have hp : 0 < (t+1+3+k)*t := by exact Nat.mul_pos (by omega) (by omega)
    have hq : (t+1+3+k)*t < (t+3+k)*(t+1) := by
      have h : (t+3+k)*(t+1) = (t+1+3+k)*t + (3+k) := by grind
      omega
    have hr : 0 < num k t * (t+1)^(3+k) := Nat.mul_pos (num_pos k t ht) (Nat.pow_pos (by omega))
    have h₁ := Nat.mul_lt_mul_of_pos_right ih hp
    have h₂ := Nat.mul_lt_mul_of_pos_left hq hr
    calc
      num (k+1) (t+1)*t^(3+(k+1)) = (num k (t+1)*t^(3+k))*((t+1+3+k)*t) := by rw [num,show 3+(k+1) = (3+k)+1 by omega,Nat.pow_succ]; ac_rfl
      _ < (num k t*(t+1)^(3+k))*((t+1+3+k)*t) := h₁
      _ < (num k t*(t+1)^(3+k))*((t+3+k)*(t+1)) := h₂
      _ = num (k+1) t*(t+1)^(3+(k+1)) := by rw [num,show 3+(k+1) = (3+k)+1 by omega,Nat.pow_succ]; ac_rfl

-- Exact literal count for actual excluded lattice tuples in dimension four.
def words : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | d+1, t => (List.range t).flatMap (fun x => (words d t).map (List.cons x))
def ehr (d t : Nat) : Nat := ((words d t).filter fun w => w.sum ≤ (d-1)*(t-1)).length

theorem four_literal : ehr 4 2 = 15 ∧ ehr 4 3 = 76 ∧ ehr 4 4 = 241 := by decide

theorem consecutive_violation : ehr 4 2 * 3^4 < ehr 4 3 * 2^4 := by decide
theorem multiple_violation : ehr 4 2 * 4^4 < ehr 4 4 * 2^4 := by decide

-- Pascal recursion for the number of nonnegative d-tuples with sum at most s.
def count : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | d+1, s+1 => count d (s+1) + count (d+1) s

def rise : Nat → Nat → Nat
  | 0, _ => 1
  | d+1,s => (s+1)*rise d (s+1)

def fac (d : Nat) : Nat := rise d 0

theorem rise_last (d s : Nat) : rise (d+1) s = (s+d+1)*rise d s := by
  induction d generalizing s with
  | zero => simp [rise]
  | succ d ih =>
    rw [rise,ih (s+1),rise]
    grind

theorem fac_succ (d : Nat) : fac (d+1) = (d+1)*fac d := by
  simpa [fac] using rise_last d 0

theorem fac_pos (d : Nat) : 0 < fac d := by
  induction d with
  | zero => decide
  | succ d ih => rw [fac_succ]; exact Nat.mul_pos (by omega) ih

theorem count_product (d s : Nat) : fac d * count d s = rise d s := by
  induction d generalizing s with
  | zero => simp [fac,count,rise]
  | succ d ih =>
    induction s with
    | zero => simp [count,fac]
    | succ s is =>
      rw [count,Nat.mul_add,is,fac_succ, Nat.mul_assoc,ih]
      rw [rise_last (d:=d) (s:=s+1),rise]
      grind

theorem rise_num (k t : Nat) (ht : 2 ≤ t) : rise (4+k) (t-2) = t*num k t := by
  induction k with
  | zero =>
    have he : t = t-2+2 := by omega
    obtain ⟨u, rfl⟩ : ∃ u : Nat, t = u+2 := ⟨t-2,he⟩
    simp [rise,num]
    grind
  | succ k ih =>
    rw [show 4+(k+1)=4+k+1 by omega,rise_last,ih,num]
    have h : t-2+(4+k)+1 = t+3+k := by omega
    rw [h]; ac_rfl

theorem excluded_count_strict (k t : Nat) (ht : 2 ≤ t) :
  count (4+k) (t-1) * t^(4+k) < count (4+k) (t-2)*(t+1)^(4+k) := by
  let d := 4+k
  have h := uniform_excluded_strict k t ht
  have hp : 0 < t*(t+1) := Nat.mul_pos (by omega) (by omega)
  have h₂ := Nat.mul_lt_mul_of_pos_right h hp
  have hc : (t+1)-2 = t-1 := by omega
  have he : fac d * count d (t-1) = (t+1)*num k (t+1) := by
    rw [count_product]
    simpa [d,hc] using rise_num k (t+1) (by omega)
  have hf := (count_product d (t-2)).trans (rise_num k t ht)
  have hd : d = 3+k+1 := by dsimp [d]; omega
  have target : fac d * (count d (t-1)*t^d) < fac d * (count d (t-2)*(t+1)^d) := by
    rw [← Nat.mul_assoc,he,← Nat.mul_assoc,hf]
    rw [hd,Nat.pow_succ,Nat.pow_succ]
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h₂
  exact Nat.lt_of_mul_lt_mul_left target


def incHead : List Nat → List Nat
  | [] => []
  | x::xs => (x+1)::xs

def weak : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | d+1, 0 => (weak d 0).map (List.cons 0)
  | d+1, s+1 => (weak d (s+1)).map (List.cons 0) ++ (weak (d+1) s).map incHead

theorem weak_mem (d s : Nat) (w : List Nat) : w ∈ weak d s ↔ w.length=d ∧ w.sum≤s := by
  induction d generalizing s w with
  | zero => cases w <;> simp [weak]
  | succ d ih =>
    induction s generalizing w with
    | zero =>
      cases w with
      | nil => simp [weak]
      | cons x xs =>
        simp [weak,ih,List.mem_map]
        omega
    | succ s is =>
      cases w with
      | nil =>
        simp only [weak,List.mem_append,List.mem_map,List.length_nil,List.sum_nil]
        constructor
        · rintro (⟨a,ha,he⟩|⟨a,ha,he⟩)
          · cases he
          · have h := (is a).mp ha
            cases a with
            | nil => simp at h
            | cons x xs => cases he
        · omega
      | cons x xs =>
        cases x with
        | zero =>
          simp only [weak,List.mem_append,List.mem_map,List.cons.injEq,List.length_cons,List.sum_cons,Nat.zero_add,ih]
          constructor
          · rintro (⟨a,ha,_,rfl⟩|⟨a,ha,he⟩)
            · omega
            · cases a with
              | nil => cases he
              | cons x ys => simp [incHead] at he
          · intro h
            exact Or.inl ⟨xs,by omega,True.intro,rfl⟩
        | succ x =>
          simp only [weak,List.mem_append,List.mem_map,List.cons.injEq,List.length_cons,List.sum_cons,ih]
          constructor
          · rintro (⟨a,ha,he,he'⟩|⟨a,ha,he⟩)
            · omega
            · have hh := (is a).mp ha
              cases a with
              | nil => cases he
              | cons y ys =>
                simp [incHead] at he
                obtain ⟨rfl,rfl⟩ := he
                simp at hh
                omega
          · intro h
            exact Or.inr ⟨x::xs,(is _).mpr (by simp; omega),rfl⟩

theorem weak_length (d s : Nat) : (weak d s).length = count d s := by
  induction d generalizing s with
  | zero => simp [weak,count]
  | succ d ih =>
    induction s with
    | zero => simp [weak,count,ih]; cases d <;> simp [count]
    | succ s is => simp [weak,count,ih,is]

theorem inc_inj (a b : List Nat) (h : incHead a = incHead b) : a=b := by
  cases a <;> cases b <;> simp [incHead] at * <;> omega

theorem weak_nodup (d s : Nat) : (weak d s).Nodup := by
  induction d generalizing s with
  | zero => simp [weak]
  | succ d ih =>
    induction s with
    | zero =>
      rw [weak,List.nodup_iff_pairwise_ne,List.pairwise_map]
      exact (ih 0).imp (by intro a b h he; exact h (List.cons.inj he).2)
    | succ s is =>
      rw [weak,List.nodup_append]
      refine ⟨?_,?_,?_⟩
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact (ih (s+1)).imp (by intro a b h he; exact h (List.cons.inj he).2)
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact is.imp (by intro a b h he; exact h (inc_inj a b he))
      · intro a ha b hb he
        obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
        cases y <;> simp [incHead] at he


theorem words_mem (d t : Nat) (w : List Nat) :
  w ∈ words d t ↔ w.length=d ∧ ∀ x ∈ w, x<t := by
  induction d generalizing w with
  | zero => cases w <;> simp [words]
  | succ d ih =>
    cases w <;> simp [words,List.mem_flatMap,List.mem_map,ih] <;> grind

theorem words_nodup (d t : Nat) : (words d t).Nodup := by
  induction d with
  | zero => simp [words]
  | succ d ih =>
    rw [words,List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
    constructor
    · intro a ha
      rw [List.pairwise_map]
      exact ih.imp (by intro a b h he; exact h (List.cons.inj he).2)
    · exact (List.nodup_range (n:=t)).imp (by
        intro a b h x hx y hy he
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hx
        obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hy
        exact h (List.cons.inj he).1)

theorem words_length (d t : Nat) : (words d t).length = t^d := by
  induction d with
  | zero => simp [words]
  | succ d ih =>
    simp [words,List.length_flatMap,ih,Nat.pow_succ,Nat.mul_comm]
    rw [List.map_const', List.sum_replicate_nat, List.length_range]

def reflect (t : Nat) (w : List Nat) : List Nat := w.map (fun x => t-1-x)

theorem reflect_mem (t : Nat) (w : List Nat) (ht : 0<t) (_h : ∀ x∈w,x<t) : ∀ x∈reflect t w,x<t := by
  intro x hx
  obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
  omega

theorem reflect_inv (t : Nat) (w : List Nat) (h : ∀ x∈w,x<t) : reflect t (reflect t w) = w := by
  induction w with
  | nil => rfl
  | cons x xs ih =>
    have hx : x<t := h x (by simp)
    have hs : ∀ y∈xs,y<t := by intro y hy; exact h y (by simp [hy])
    change (t-1-(t-1-x))::reflect t (reflect t xs) = x::xs
    rw [ih hs,show t-1-(t-1-x)=x by omega]

theorem reflect_sum (t : Nat) (w : List Nat) (h : ∀ x∈w,x<t) :
    (reflect t w).sum+w.sum = w.length*(t-1) := by
  induction w with
  | nil => simp [reflect]
  | cons x xs ih =>
    have hx : x<t := h x (by simp)
    have hs : ∀ y∈xs,y<t := by intro y hy; exact h y (by simp [hy])
    have he := ih hs
    simp only [reflect,List.map_cons,List.sum_cons,List.length_cons,Nat.add_mul] at *
    omega

theorem sum_bound (w : List Nat) (x : Nat) (hx : x∈w) : x≤w.sum := by
  induction w with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with rfl|hs
    · simp
    · have h := ih hs
      simp; omega

def excluded (d t : Nat) : List (List Nat) := (words d t).filter fun w => w.sum > (d-1)*(t-1)

theorem excl_mem (d t : Nat) (w : List Nat) :
    w∈excluded d t ↔ (w.length=d ∧ ∀ x∈w,x<t) ∧ w.sum>(d-1)*(t-1) := by
  simp [excluded,words_mem]

theorem reflect_weak (d t : Nat) (hd : 0<d) (ht : 2≤t) (w : List Nat) :
  w∈ (excluded d t).map (reflect t) ↔ w∈weak d (t-2) := by
  rw [List.mem_map,weak_mem]
  have he : d*(t-1) = (d-1)*(t-1)+(t-1) := by
    have h : d = d-1+1 := by omega
    conv => lhs; rw [h,Nat.add_mul]; simp
  constructor
  · rintro ⟨u,hu,rfl⟩
    obtain ⟨⟨hl,hb⟩,hs⟩ := (excl_mem d t u).mp hu
    have hh := reflect_sum t u hb
    rw [hl,he] at hh
    exact ⟨by simpa [reflect] using hl,by omega⟩
  · intro ⟨hl,hs⟩
    have hb : ∀ x∈w,x<t := by
      intro x hx
      have hx' := sum_bound w x hx
      omega
    have hh := reflect_sum t w hb
    rw [hl,he] at hh
    refine ⟨reflect t w, (excl_mem d t _).mpr ⟨⟨by simpa [reflect] using hl,reflect_mem t w (by omega) hb⟩,by omega⟩,reflect_inv t w hb⟩

theorem excluded_length (d t : Nat) (hd : 0<d) (ht : 2≤t) : (excluded d t).length = count d (t-2) := by
  have hn : (excluded d t).Nodup := (words_nodup d t).sublist (List.filter_sublist ..)
  have hm : ((excluded d t).map (reflect t)).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply hn.imp_of_mem
    intro a b ha hb h he
    have hba := ((excl_mem d t a).mp ha).1.2
    have hbb := ((excl_mem d t b).mp hb).1.2
    exact h ((reflect_inv t a hba).symm.trans ((congrArg (reflect t) he).trans (reflect_inv t b hbb)))
  have hp := (List.perm_ext_iff_of_nodup hm (weak_nodup d (t-2))).mpr (reflect_weak d t hd ht)
  simpa [weak_length] using hp.length_eq

theorem filter_complement_length (l : List (List Nat)) (p : List Nat → Bool) :
    (l.filter p).length+(l.filter fun x => !p x).length=l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => cases h:p a <;> simp [h] at * <;> omega

theorem ehr_and_excluded (d t : Nat) (hd : 0<d) (ht : 2≤t) :
  ehr d t + count d (t-2) = t^d := by
  rw [← excluded_length d t hd ht,← words_length]
  unfold ehr excluded
  have h := filter_complement_length (words d t) (fun w => decide (w.sum ≤ (d-1)*(t-1)))
  have he : (fun w : List Nat => !(decide (w.sum ≤ (d-1)*(t-1)))) = (fun w : List Nat => decide (w.sum > (d-1)*(t-1))) := by
    funext w
    by_cases hw : w.sum ≤ (d-1)*(t-1) <;> simp [hw] <;> omega
  rw [he] at h
  exact h

theorem literal_all_dimensions (k t : Nat) (ht : 2≤t) :
  ehr (4+k) t * (t+1)^(4+k) < ehr (4+k) (t+1)*t^(4+k) := by
  let d := 4+k
  have h := excluded_count_strict k t ht
  have h₁ := ehr_and_excluded d t (by dsimp [d];omega) ht
  have h₂ := ehr_and_excluded d (t+1) (by dsimp [d];omega) (by omega)
  have h₃ : t+1-2=t-1 := by omega
  rw [h₃] at h₂
  have ha := congrArg (fun x => x*(t+1)^d) h₁
  have hb := congrArg (fun x => x*t^d) h₂
  simp only [Nat.add_mul] at ha hb
  rw [Nat.mul_comm ((t+1)^d) (t^d)] at hb
  change count d (t-1)*t^d < count d (t-2)*(t+1)^d at h
  change ehr d t*(t+1)^d < ehr d (t+1)*t^d
  omega

#print axioms num_pos
#print axioms four_diff
#print axioms four
#print axioms uniform_excluded_strict
#print axioms four_literal
#print axioms consecutive_violation
#print axioms multiple_violation
#print axioms count_product
#print axioms rise_num
#print axioms excluded_count_strict
#print axioms weak_mem
#print axioms weak_length
#print axioms weak_nodup
#print axioms words_mem
#print axioms words_nodup
#print axioms words_length
#print axioms reflect_inv
#print axioms reflect_sum
#print axioms excluded_length
#print axioms ehr_and_excluded
#print axioms literal_all_dimensions
end Truncated50

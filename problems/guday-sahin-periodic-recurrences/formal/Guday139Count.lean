import Std
namespace Guday139Count
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192
abbrev Triple := Nat × Nat × Nat

def triples (m : Nat) : List Triple :=
  (List.range (m+1)).flatMap fun a => (List.range (m+1)).flatMap fun b =>
  (List.range (m+1)).map fun c => (a,b,c)

def total (v : Triple) : Nat := v.1+v.2.1+v.2.2

def good (v : Triple) : Prop := v.2.1%3≠(v.1+1)%3 ∧ v.2.2%3≠(v.1+2)%3

def numDistinct (v : Triple) : Prop := v.1≠v.2.1 ∧ v.1≠v.2.2 ∧ v.2.1≠v.2.2

def resDistinct (v : Triple) : Prop := v.1%3≠v.2.1%3 ∧ v.1%3≠v.2.2%3 ∧ v.2.1%3≠v.2.2%3

def resEqual (v : Triple) : Prop := v.1%3=v.2.1%3 ∧ v.2.1%3=v.2.2%3

def swap (v : Triple) : Triple := (v.1,v.2.2,v.2.1)

instance (v : Triple) : Decidable (good v) := by unfold good; infer_instance
instance (v : Triple) : Decidable (numDistinct v) := by unfold numDistinct; infer_instance
instance (v : Triple) : Decidable (resDistinct v) := by unfold resDistinct; infer_instance
instance (v : Triple) : Decidable (resEqual v) := by unfold resEqual; infer_instance

def P (d : Nat) (v : Triple) : Bool := decide (total v=d ∧ good v)
def Q (d : Nat) (v : Triple) : Bool := P d (swap v)
def R (d : Nat) (v : Triple) : Bool := decide (total v=d ∧ resDistinct v)
def W (d : Nat) (v : Triple) : Bool := decide (total v=d)
def T (d : Nat) (v : Triple) : Bool := decide (total v=d ∧ numDistinct v)
def E (d : Nat) (v : Triple) : Bool := decide (total v=d ∧ numDistinct v ∧ resEqual v)

def Acount (m d : Nat) : Nat := ((triples m).filter (P d)).length
def Rcount (m d : Nat) : Nat := ((triples m).filter (R d)).length
def Wcount (m d : Nat) : Nat := ((triples m).filter (W d)).length
def Tcount (m d : Nat) : Nat := ((triples m).filter (T d)).length
def Ecount (m d : Nat) : Nat := ((triples m).filter (E d)).length

theorem mem_triples (m : Nat) (v : Triple) : v ∈ triples m ↔ v.1≤m ∧ v.2.1≤m ∧ v.2.2≤m := by
  rcases v with ⟨a,b,c⟩
  simp only [triples,List.mem_flatMap,List.mem_range,List.mem_map,Prod.mk.injEq,Nat.lt_succ_iff]
  constructor
  · rintro ⟨i,hi,j,hj,k,hk,rfl,rfl,rfl⟩
    exact ⟨hi,hj,hk⟩
  · intro h
    exact ⟨a,h.1,b,h.2.1,c,h.2.2,rfl,rfl,rfl⟩

theorem nodup_triples (m : Nat) : (triples m).Nodup := by
  unfold triples List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro a ha
    rw [List.pairwise_flatMap]
    constructor
    · intro b hb
      rw [List.pairwise_map]
      apply List.Pairwise.imp _ List.nodup_range
      intro c c' h he
      exact h (congrArg (fun v : Triple => v.2.2) he)
    · apply List.Pairwise.imp _ List.nodup_range
      intro b b' h x hx y hy he
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hx
      obtain ⟨c',hc',rfl⟩ := List.mem_map.mp hy
      exact h (congrArg (fun v : Triple => v.2.1) he)
  · apply List.Pairwise.imp _ List.nodup_range
    intro a a' h x hx y hy he
    obtain ⟨b,hb,hx⟩ := List.mem_flatMap.mp hx
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b',hb',hy⟩ := List.mem_flatMap.mp hy
    obtain ⟨c',hc',rfl⟩ := List.mem_map.mp hy
    exact h (congrArg (fun v : Triple => v.1) he)

theorem swap_twice (v : Triple) : swap (swap v)=v := by rcases v with ⟨a,b,c⟩; rfl

theorem swap_perm (m : Nat) : (List.map swap (triples m)).Perm (triples m) := by
  have hn := nodup_triples m
  have hmap : (List.map swap (triples m)).Nodup := by
    unfold List.Nodup at *
    rw [List.pairwise_map]
    apply List.Pairwise.imp _ hn
    intro x y h he
    exact h (by simpa only [swap_twice] using congrArg swap he)
  apply (List.perm_ext_iff_of_nodup hmap hn).2
  intro v
  constructor
  · intro hv
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hv
    rw [mem_triples] at hu ⊢
    exact ⟨hu.1,hu.2.2,hu.2.1⟩
  · intro hv
    refine List.mem_map.mpr ⟨swap v,?_,swap_twice v⟩
    rw [mem_triples] at hv ⊢
    exact ⟨hv.1,hv.2.2,hv.2.1⟩

theorem residue_cases (v : Triple) (h : total v%3=0) :
  (resEqual v ∧ good v ∧ good (swap v)) ∨
  (resDistinct v ∧ (good v ↔ ¬good (swap v))) := by
  rcases v with ⟨a,b,c⟩
  simp only [total,good,resEqual,resDistinct,swap] at *
  have ha : a%3=0 ∨ a%3=1 ∨ a%3=2 := by omega
  have hb : b%3=0 ∨ b%3=1 ∨ b%3=2 := by omega
  have hc : c%3=0 ∨ c%3=1 ∨ c%3=2 := by omega
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> rcases hc with hc|hc|hc <;>
    simp [Nat.add_mod a 1 3,Nat.add_mod a 2 3,ha,hb,hc] <;> omega

def ind (b : Bool) : Nat := if b then 1 else 0

theorem count_balance {α : Type} (l : List α) (p q r w : α → Bool)
    (h : ∀ x ∈ l, ind (p x)+ind (q x)+ind (r x)=2*ind (w x)) :
    l.countP p+l.countP q+l.countP r=2*l.countP w := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.countP_cons]
    unfold ind at ha
    split <;> split <;> split <;> split <;> simp_all <;> omega

theorem count_add {α : Type} (l : List α) (p q r : α → Bool)
    (h : ∀ x ∈ l, ind (p x)=ind (q x)+ind (r x)) :
    l.countP p=l.countP q+l.countP r := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.countP_cons]
    unfold ind at ha
    split <;> split <;> split <;> simp_all <;> omega

theorem point_balance (d : Nat) (hd : d%3=0) (v : Triple) :
    ind (P d v)+ind (Q d v)+ind (R d v)=2*ind (W d v) := by
  have hs : total (swap v)=total v := by rcases v with ⟨a,b,c⟩; simp [total,swap]; omega
  by_cases hv : total v=d
  · have hm : total v%3=0 := by rw [hv,hd]
    rcases residue_cases v hm with h|h
    · have hnot : ¬resDistinct v := by unfold resEqual at h; unfold resDistinct; omega
      simp [ind,P,Q,R,W,hv,hs,h.2.1,h.2.2,hnot]
    · by_cases hg : good v
      · have hn := h.2.mp hg
        simp [ind,P,Q,R,W,hv,hs,h.1,hg,hn]
      · have hy : good (swap v) := by
          by_cases hyes : good (swap v)
          · exact hyes
          · exact False.elim (hg (h.2.mpr hyes))
        simp [ind,P,Q,R,W,hv,hs,h.1,hg,hy]
  · simp [ind,P,Q,R,W,hv,hs]

theorem point_distinct (d : Nat) (hd : d%3=0) (v : Triple) :
    ind (T d v)=ind (R d v)+ind (E d v) := by
  by_cases hv : total v=d
  · have hm : total v%3=0 := by rw [hv,hd]
    rcases residue_cases v hm with h|h
    · have hnot : ¬resDistinct v := by unfold resEqual at h; unfold resDistinct; omega
      simp [ind,T,R,E,hv,h.1,hnot]
    · have hn : numDistinct v := by unfold resDistinct at h; unfold numDistinct; omega
      have he : ¬resEqual v := by unfold resDistinct at h; unfold resEqual; omega
      simp [ind,T,R,E,hv,h.1,hn,he]
  · simp [ind,T,R,E,hv]

-- All-m corrected cardinality equality, no finite-bound extrapolation.
theorem corrected_count (m d : Nat) (hd : d%3=0) :
    2*Acount m d+Rcount m d=2*Wcount m d := by
  have h := count_balance (triples m) (P d) (Q d) (R d) (W d)
    (fun v _ => point_balance d hd v)
  have hp := (swap_perm m).countP_eq (P d)
  rw [List.countP_map] at hp
  change (triples m).countP (Q d)=(triples m).countP (P d) at hp
  rw [hp] at h
  simp only [Acount,Rcount,Wcount,←List.countP_eq_length_filter]
  omega

theorem exact_excess (m d : Nat) (hd : d%3=0) :
    2*Acount m d+Tcount m d=2*Wcount m d+Ecount m d := by
  have h := count_add (triples m) (T d) (R d) (E d) (fun v _ => point_distinct d hd v)
  rw [List.countP_eq_length_filter,List.countP_eq_length_filter,List.countP_eq_length_filter] at h
  change Tcount m d=Rcount m d+Ecount m d at h
  have h2 := corrected_count m d hd
  omega

theorem no_small_equal_distinct (m : Nat) (hm : m≤5) (v : Triple) (hv : v∈triples m) :
    ¬(numDistinct v ∧ resEqual v) := by
  rcases v with ⟨a,b,c⟩
  rw [mem_triples] at hv
  simp only [numDistinct,resEqual] at *
  omega

theorem no_small_excess (m d : Nat) (hm : m≤5) : Ecount m d=0 := by
  unfold Ecount
  have h : (triples m).filter (E d)=[] := by
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    have h := no_small_equal_distinct m hm x hx
    simp [E,h]
  rw [h]; rfl

def six : List Triple := [(0,3,6),(0,6,3),(3,0,6),(3,6,0),(6,0,3),(6,3,0)]

theorem ordered_six (a b c : Nat) (hab : a<b) (hbc : b<c)
    (hs : a+b+c=9) (hr : a%3=b%3 ∧ b%3=c%3) : a=0 ∧ b=3 ∧ c=6 := by omega

theorem exact_six (v : Triple) : total v=9 ∧ numDistinct v ∧ resEqual v ↔ v∈six := by
  rcases v with ⟨a,b,c⟩
  simp only [total,numDistinct,resEqual]
  constructor
  · intro ⟨hs,hd,hr⟩
    have order : (a<b ∧ b<c) ∨ (a<c ∧ c<b) ∨ (b<a ∧ a<c) ∨
        (b<c ∧ c<a) ∨ (c<a ∧ a<b) ∨ (c<b ∧ b<a) := by omega
    rcases order with ho|ho|ho|ho|ho|ho
    · obtain ⟨rfl,rfl,rfl⟩ := ordered_six a b c ho.1 ho.2 hs hr; decide
    · obtain ⟨rfl,rfl,rfl⟩ := ordered_six a c b ho.1 ho.2 (by omega) (by omega); decide
    · obtain ⟨rfl,rfl,rfl⟩ := ordered_six b a c ho.1 ho.2 (by omega) (by omega); decide
    · obtain ⟨rfl,rfl,rfl⟩ := ordered_six b c a ho.1 ho.2 (by omega) (by omega); decide
    · obtain ⟨rfl,rfl,rfl⟩ := ordered_six c a b ho.1 ho.2 (by omega) (by omega); decide
    · obtain ⟨rfl,rfl,rfl⟩ := ordered_six c b a ho.1 ho.2 (by omega) (by omega); decide
  · intro h
    simp [six] at h
    rcases h with h|h|h|h|h|h <;> obtain ⟨rfl,rfl,rfl⟩ := h <;> decide

theorem excess_at_9 (m : Nat) (hm : 6≤m) : Ecount m 9=6 := by
  unfold Ecount
  have hn : ((triples m).filter (E 9)).Nodup := by
    exact List.Pairwise.filter _ (nodup_triples m)
  have hn6 : six.Nodup := by decide
  have hp : ((triples m).filter (E 9)).Perm six := by
    apply (List.perm_ext_iff_of_nodup hn hn6).2
    intro v
    simp only [List.mem_filter,E,decide_eq_true_eq]
    rw [exact_six]
    constructor
    · exact And.right
    · intro h; refine ⟨?_,h⟩
      rw [mem_triples]
      rcases v with ⟨a,b,c⟩
      change a≤m ∧ b≤m ∧ c≤m
      simp [six] at h
      omega
  exact hp.length_eq

theorem literal_conjecture_exact_threshold (m : Nat) :
    (∀ d, d%3=0 → 2*Acount m d+Tcount m d=2*Wcount m d) ↔ m≤5 := by
  constructor
  · intro h
    by_cases hn : m≤5
    · exact hn
    · have hm : 6≤m := by omega
      have he := excess_at_9 m hm
      have h9 := h 9 (by decide)
      have h2 := exact_excess m 9 (by decide)
      omega
  · intro hm d hd
    have h := exact_excess m d hd
    rw [no_small_excess m d hm] at h
    omega

theorem exact_counts : Acount 6 9=25 ∧ Wcount 6 9=37 ∧ Tcount 6 9=30 := by decide

#print axioms mem_triples
#print axioms nodup_triples
#print axioms swap_perm
#print axioms corrected_count
#print axioms exact_excess
#print axioms excess_at_9
#print axioms literal_conjecture_exact_threshold
#print axioms exact_counts
end Guday139Count

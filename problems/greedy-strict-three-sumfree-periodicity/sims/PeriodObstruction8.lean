import Std

namespace PeriodObstruction8

def StrictSumK (S : Nat → Prop) (k n : Nat) : Prop :=
  ∃ l : List Nat, l.length = k ∧ l.Nodup ∧ (∀ x ∈ l, S x) ∧ l.sum = n

def TailPeriodic (S : Nat → Prop) (t p : Nat) : Prop :=
  ∀ n : Nat, t ≤ n → (S n ↔ S (n+p))

def Unbounded (S : Nat → Prop) : Prop := ∀ M, ∃ n, M ≤ n ∧ S n

theorem sum_bound (l : List Nat) (M : Nat) (h : ∀ x ∈ l, x ≤ M) :
    l.sum ≤ l.length * M := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hrest := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem greedy_unbounded {S : Nat → Prop} {g k : Nat}
    (hrec : ∀ n > g, S n ↔ ¬ StrictSumK S k n) : Unbounded S := by
  intro M
  apply Classical.byContradiction
  intro hn
  have hno : ∀ x, M ≤ x → ¬ S x := fun x hx hS => hn ⟨x,hx,hS⟩
  let n := g + k*M + M + 1
  have hnS : S n := (hrec n (by dsimp [n]; omega)).mpr (by
    rintro ⟨l,hl,_,hmem,hsum⟩
    have hb : ∀ x ∈ l, x ≤ M := by
      intro x hx
      apply Classical.byContradiction
      intro hxM
      have he : M ≤ x := by omega
      exact hno x he (hmem x hx)
    have hsum' := sum_bound l M hb
    rw [hl,hsum] at hsum'
    dsimp [n] at hsum'
    omega)
  exact hno n (by dsimp [n]; omega) hnS

theorem mem_le_sum (l : List Nat) {x : Nat} (hx : x ∈ l) : x ≤ l.sum := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    simp only [List.mem_cons] at hx
    rw [List.sum_cons]
    rcases hx with rfl|hx
    · omega
    · have h := ih hx; omega

theorem periodic_multiple {S : Nat → Prop} {t p n : Nat}
    (hper : TailPeriodic S t p) (hn : t ≤ n) (m : Nat) :
    S n ↔ S (n+m*p) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h := hper (n+m*p) (by omega)
    rw [Nat.add_mul, Nat.one_mul, ← Nat.add_assoc]
    exact ih.trans h

/-- An eventual period cannot divide a sum of k-1 distinct accepted members.
This holds independently of the preperiod length. -/
theorem period_not_dvd {S : Nat → Prop} {g t p k q : Nat}
    (hrec : ∀ n > g, S n ↔ ¬ StrictSumK S (k+1) n)
    (hper : TailPeriodic S t p) (hq : StrictSumK S k q) : ¬ p ∣ q := by
  rintro ⟨m,hm⟩
  obtain ⟨l,hl,hnd,hmem,hsum⟩ := hq
  obtain ⟨x,hx,hxS⟩ := greedy_unbounded hrec (g+t+q+1)
  have hxnot : x ∉ l := by
    intro h
    have he := mem_le_sum l h
    omega
  have htarget : S (x+q) := by
    rw [hm, Nat.mul_comm p m]
    exact (periodic_multiple hper (by omega) m).mp hxS
  have hsumK : StrictSumK S (k+1) (x+q) := by
    refine ⟨x::l,by simp [hl],List.nodup_cons.mpr ⟨hxnot,hnd⟩,?_,by simp [hsum]⟩
    intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl|ha
    · exact hxS
    · exact hmem a ha
  exact ((hrec (x+q) (by omega)).mp htarget) hsumK

def PairRep (S : Nat → Prop) (s a b : Nat) : Prop :=
  a < b ∧ S a ∧ S b ∧ a+b=s

def HasPair (S : Nat → Prop) (s : Nat) : Prop := ∃ a b, PairRep S s a b

def HasTwoPairs (S : Nat → Prop) (s : Nat) : Prop :=
  ∃ a b c d, PairRep S s a b ∧ PairRep S s c d ∧ (a≠c ∨ b≠d)

def Collision (S : Nat → Prop) (x s : Nat) : Prop :=
  ∃ a b, PairRep S s a b ∧ (a=x ∨ b=x)

def AvoidingPair (S : Nat → Prop) (x s : Nat) : Prop :=
  ∃ a b, PairRep S s a b ∧ a≠x ∧ b≠x

/-- For a fixed sum, at most one canonical unordered pair contains x. -/
theorem colliding_pair_unique {S : Nat → Prop} {x s a b c d : Nat}
    (h1 : PairRep S s a b) (h2 : PairRep S s c d)
    (hx1 : a=x ∨ b=x) (hx2 : c=x ∨ d=x) : a=c ∧ b=d := by
  rcases h1 with ⟨hab,_,_,hs1⟩
  rcases h2 with ⟨hcd,_,_,hs2⟩
  rcases hx1 with rfl|rfl <;> rcases hx2 with h|h <;> omega

/-- Two distinct pair representations suffice to survive deletion of one x. -/
theorem two_pairs_avoid {S : Nat → Prop} {x s : Nat}
    (h : HasTwoPairs S s) : AvoidingPair S x s := by
  obtain ⟨a,b,c,d,h1,h2,hne⟩ := h
  by_cases ha : a=x ∨ b=x
  · by_cases hc : c=x ∨ d=x
    · obtain ⟨hca,hdb⟩ := colliding_pair_unique h1 h2 ha hc
      rcases hne with hn|hn <;> contradiction
    · exact ⟨c,d,h2,fun e => hc (Or.inl e),fun e => hc (Or.inr e)⟩
  · exact ⟨a,b,h1,fun e => ha (Or.inl e),fun e => ha (Or.inr e)⟩

/-- Exact cap-two test, with no counting of more than two pair witnesses. -/
theorem cap_two_test {S : Nat → Prop} {x s : Nat} :
    AvoidingPair S x s ↔ HasPair S s ∧ (¬ Collision S x s ∨ HasTwoPairs S s) := by
  constructor
  · rintro ⟨a,b,hab,ha,hb⟩
    refine ⟨⟨a,b,hab⟩,?_⟩
    by_cases hc : Collision S x s
    · right
      obtain ⟨c,d,hcd,hx⟩ := hc
      refine ⟨a,b,c,d,hab,hcd,?_⟩
      rcases hx with h|h
      · left; omega
      · right; omega
    · exact Or.inl hc
  · rintro ⟨⟨a,b,hab⟩,hc|ht⟩
    · exact ⟨a,b,hab,fun h => hc ⟨a,b,hab,Or.inl h⟩,fun h => hc ⟨a,b,hab,Or.inr h⟩⟩
    · exact two_pairs_avoid ht

noncomputable def pairCap (S : Nat → Prop) (s : Nat) : Nat := by
  classical
  exact if HasTwoPairs S s then 2 else if HasPair S s then 1 else 0

noncomputable def collisionBit (S : Nat → Prop) (x s : Nat) : Nat := by
  classical
  exact if Collision S x s then 1 else 0

theorem cap_bit_test {S : Nat → Prop} {x s : Nat} :
    collisionBit S x s < pairCap S s ↔ AvoidingPair S x s := by
  classical
  rw [cap_two_test]
  unfold collisionBit pairCap
  by_cases h2 : HasTwoPairs S s
  · have h1 : HasPair S s := by obtain ⟨a,b,c,d,ha,hb,hn⟩ := h2; exact ⟨a,b,ha⟩
    by_cases hc : Collision S x s <;> simp [h2,h1,hc]
  · by_cases h1 : HasPair S s
    · by_cases hc : Collision S x s <;> simp [h2,h1,hc]
    · simp [h2,h1]

theorem collision_le_cap {S : Nat → Prop} {x s : Nat} :
    collisionBit S x s ≤ pairCap S s := by
  classical
  unfold collisionBit pairCap
  by_cases hc : Collision S x s
  · have hp : HasPair S s := by obtain ⟨a,b,hab,_⟩ := hc; exact ⟨a,b,hab⟩
    by_cases ht : HasTwoPairs S s <;> simp [hc,hp,ht]
  · simp [hc]

#print axioms greedy_unbounded
#print axioms period_not_dvd
#print axioms colliding_pair_unique
#print axioms cap_two_test
#print axioms cap_bit_test
#print axioms collision_le_cap
end PeriodObstruction8

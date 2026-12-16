import Std
namespace SpanSwapCore18

-- The exact bad-next-set recurrence. No finite search assumption.
def Bad {V : Type} (add : V -> V -> V) (forbidden sums : V -> Prop) (a : V) : Prop :=
  exists s, sums s /\ forbidden (add a s)
def Extend {V : Type} (add : V -> V -> V) (sums : V -> Prop) (a t : V) : Prop :=
  sums t \/ exists s, sums s /\ t = add a s

theorem bad_update {V : Type} (add : V -> V -> V)
    (assoc : forall x y z, add x (add y z) = add (add x y) z)
    (forbidden sums : V -> Prop) (a b : V) :
    Bad add forbidden (Extend add sums a) b <->
    Bad add forbidden sums b \/ Bad add forbidden sums (add b a) := by
  constructor
  · rintro ⟨s, hs, hf⟩
    rcases hs with hs | ⟨t, ht, rfl⟩
    · exact Or.inl ⟨s, hs, hf⟩
    · exact Or.inr ⟨t, ht, (assoc b a t) ▸ hf⟩
  · rintro (⟨s, hs, hf⟩ | ⟨s, hs, hf⟩)
    · exact ⟨s, Or.inl hs, hf⟩
    · exact ⟨add a s, Or.inr ⟨s, hs, rfl⟩, (assoc b a s).symm ▸ hf⟩

-- If a prospective pair is bad already, it stays bad on every extension.
theorem bad_monotone {V : Type} (add : V -> V -> V)
    (F S : V -> Prop) (a b : V) :
    Bad add F S b -> Bad add F (Extend add S a) b := by
  rintro ⟨s, hs, hf⟩
  exact ⟨s, Or.inl hs, hf⟩

-- Rado deficient proper group subsets cannot occur in uniform family A.
theorem familyA_proper (p s d P : Nat) (hp : 3 <= p) (hs : s <= 7)
    (hD : d + 4*p <= P+s+1) (hP : P+5 <= 4*p)
    (hZ : P <= (p-1)*d) : False := by
  have hd : d <= 3 := by omega
  have hcases : d=0 \/ d=1 \/ d=2 \/ d=3 := by omega
  rcases hcases with h|h|h|h <;> subst d <;> simp [Nat.mul_succ] at hZ <;> omega

theorem familyA_rank (p : Nat) (hp : 3 <= p) : 3*(p-1) < 4*p-5 := by omega

-- Literal 7-by-7 Fano complement incidence and the inverse after clearing 4.
def inc (f v : Nat) : Int := if (List.range 3).countP (fun i => (f &&& v).testBit i) % 2 == 1 then 1 else 0
def pts := (List.range 7).map (·+1)
def sumPts (f : Nat -> Int) : Int := (pts.map f).sum

theorem fano_inverse :
  pts.all (fun v => pts.all (fun w =>
    sumPts (fun f => (2*inc f v-1)*inc f w) == (if v==w then 4 else 0))) = true := by decide

theorem fano_rhs : pts.all (fun v => sumPts (fun f => 2*inc f v-1) == 1) = true := by decide

#print axioms bad_update
#print axioms bad_monotone
#print axioms familyA_proper
#print axioms familyA_rank
#print axioms fano_inverse
#print axioms fano_rhs
end SpanSwapCore18

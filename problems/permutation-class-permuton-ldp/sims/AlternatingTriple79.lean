import Std
namespace AlternatingTriple79

structure Stats where
  n : Int
  plus : Int
  minus : Int
  pm : Int
  mp : Int
  triples : Int
  s : Int
  a : Int
  b : Int

def zero : Stats := ⟨0,0,0,0,0,0,0,0,0⟩

def step (r : Bool) (q : Stats) : Stats :=
  if r then
    ⟨q.n+1,q.plus+1,q.minus,q.pm+q.minus,q.mp,q.triples+q.mp,q.s+1,q.a+q.s,q.b+q.s*q.s⟩
  else
    ⟨q.n+1,q.plus,q.minus+1,q.pm,q.mp+q.plus,q.triples+q.pm,q.s-1,q.a+q.s,q.b+q.s*q.s⟩

def stats : List Bool → Stats
  | [] => zero
  | r :: rs => step r (stats rs)

def Invariant (q : Stats) : Prop :=
  q.n = q.plus+q.minus ∧ q.s=q.plus-q.minus ∧
  q.pm+q.mp=q.plus*q.minus ∧
  2*(q.mp-q.pm)=2*q.a-(q.n-1)*q.s ∧
  24*q.triples=q.n*q.n*q.n+2*q.n-12*q.b+12*q.s*q.a-3*q.n*q.s*q.s

set_option maxHeartbeats 1000000 in
private theorem step_inv (r : Bool) (q : Stats) (h : Invariant q) : Invariant (step r q) := by
  rcases h with ⟨hn,hs,hp,hd,ht⟩
  have hfour : 4*(q.pm+q.mp)=q.n*q.n-q.s*q.s := by
    rw [hp, hn, hs]
    grind only
  have hpm24 : 24*q.pm=3*(q.n*q.n)-3*(q.s*q.s)-12*q.a+6*(q.n*q.s)-6*q.s := by
    simp only [Int.sub_mul, Int.one_mul] at hd
    omega
  have hmp24 : 24*q.mp=3*(q.n*q.n)-3*(q.s*q.s)+12*q.a-6*(q.n*q.s)+6*q.s := by
    simp only [Int.sub_mul, Int.one_mul] at hd
    omega
  cases r <;> simp only [step, Bool.false_eq_true, ite_false, ite_true, Invariant]
  all_goals
    refine ⟨?_,?_,?_,?_,?_⟩
    · omega
    · omega
    · grind only
    · grind only
    · rw [Int.mul_add, ht]
      first | rw [hpm24] | rw [hmp24]
      grind only

theorem stats_inv (xs : List Bool) : Invariant (stats xs) := by
  induction xs with
  | nil => simp [stats, zero, Invariant]
  | cons r rs ih => exact step_inv r (stats rs) ih

def ordered (fs : List Bool) (xs : List Bool) : Int :=
  match fs, xs with
  | [], _ => 1
  | _ :: _, [] => 0
  | f :: gs, x :: ys => ordered (f :: gs) ys + (if f=x then ordered gs ys else 0)
termination_by xs.length

private theorem stats_counts (xs : List Bool) :
  (stats xs).n = xs.length ∧
  (stats xs).plus = ordered [true] xs ∧
  (stats xs).minus = ordered [false] xs ∧
  (stats xs).pm = ordered [true,false] xs ∧
  (stats xs).mp = ordered [false,true] xs ∧
  (stats xs).triples = ordered [true,false,true] xs + ordered [false,true,false] xs := by
  induction xs with
  | nil => simp [stats, zero, ordered]
  | cons r rs ih =>
    rcases ih with ⟨hn,hp,hm,hpm,hmp,ht⟩
    cases r <;> simp [stats, step, ordered, hn,hp,hm,hpm,hmp,ht] <;> omega

/-- Integer-scaled exact alternating-triple count in terms of right-prefix energy.
The recurrence accumulates a,b over right-prefix sums before each new sign. -/
theorem triple_energy (xs : List Bool) :
    24*(ordered [true,false,true] xs + ordered [false,true,false] xs) =
    (stats xs).n*(stats xs).n*(stats xs).n+2*(stats xs).n-12*(stats xs).b+
    12*(stats xs).s*(stats xs).a-3*(stats xs).n*(stats xs).s*(stats xs).s := by
  rw [← (stats_counts xs).2.2.2.2.2]
  exact (stats_inv xs).2.2.2.2

#print axioms triple_energy
end AlternatingTriple79

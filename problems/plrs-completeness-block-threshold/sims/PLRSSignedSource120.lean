import Std

namespace SignedSource120

/-- The order-L PLRS recurrence, zero-based. h 0 = H_1 = 1 follows from the same recurrence. -/
def forcing (L n : Nat) : Int := if n<L then 1 else 0
def csum (c : Nat → Nat) (k : Nat) : Int := ((List.range k).map (fun i => (c (i+1) : Int))).sum
def dot (c : Nat → Nat) (u : Nat → Int) (n k : Nat) : Int :=
  ((List.range k).map (fun i => (c (i+1) : Int)*u (n-(i+1)))).sum
def IsPLRS (L : Nat) (c : Nat → Nat) (h : Nat → Int) : Prop :=
  2≤L ∧ 0<c 1 ∧ 0<c L ∧ ∀ n, h n = dot c h n (min n L)+forcing L n
/-- Exact Brown gap b_n=1+H_1+...+H_n-H_(n+1). -/
def brown (h : Nat → Int) (n : Nat) : Int := 1+((List.range n).map h).sum-h n

theorem csum_succ (c : Nat → Nat) (k : Nat) : csum c (k+1)=csum c k+(c (k+1):Int) := by
  simp [csum,List.range_succ,List.map_append,List.sum_append]

theorem dot_succ (c : Nat → Nat) (u : Nat → Int) (n k : Nat) :
    dot c u n (k+1)=dot c u n k+(c (k+1):Int)*u (n-(k+1)) := by
  simp [dot,List.range_succ,List.map_append,List.sum_append]

theorem brown_succ (h : Nat → Int) (n : Nat) : brown h (n+1)-brown h n=2*h n-h (n+1) := by
  unfold brown
  rw [List.range_succ,List.map_append,List.sum_append]
  simp
  omega

theorem dot_brown_diff (c : Nat → Nat) (h : Nat → Int) (n k : Nat) (hk : k≤n) :
    dot c (brown h) (n+1) k-dot c (brown h) n k = 2*dot c h n k-dot c h (n+1) k := by
  induction k with
  | zero => simp [dot]
  | succ k ih =>
    have hp := ih (by omega)
    have he : n+1-(k+1)=n-(k+1)+1 := by omega
    have hb := brown_succ h (n-(k+1))
    rw [← he] at hb
    simp only [dot_succ]
    have hmul := congrArg (fun x : Int => (c (k+1):Int)*x) hb
    simp only [Int.mul_sub] at hmul
    rw [← Int.mul_assoc,Int.mul_comm (c (k+1):Int) 2,Int.mul_assoc] at hmul
    rw [Int.mul_add]
    omega

/-- The signed forcing is exactly that of the source PLRS, not an assumed substitute. -/
def q (L : Nat) (c : Nat → Nat) (n : Nat) : Int :=
    (min n (L-1):Int)-csum c (min n (L-1)) + (if L≤n then 2-(c L:Int) else 0)

theorem q_diff (L : Nat) (c : Nat → Nat) (hL : 2≤L) (n : Nat) :
    q L c (n+1)-q L c n = 2*forcing L n-forcing L (n+1)-(if n+1≤L then (c (n+1):Int) else 0) := by
  by_cases hn : n+1<L
  · have hm1 : min n (L-1)=n := by omega
    have hm2 : min (n+1) (L-1)=n+1 := by omega
    simp [q,forcing,hm1,hm2,csum_succ,show n<L by omega,hn,show ¬L≤n by omega,show ¬L≤n+1 by omega,show n+1≤L by omega]
    omega
  · by_cases he : n+1=L
    · have hnm : n=L-1 := by omega
      have hm1 : min n (L-1)=L-1 := by omega
      have hm2 : min (n+1) (L-1)=L-1 := by omega
      simp [q,forcing,hm1,hm2,he,show n<L by omega,show ¬L≤n by omega]
      omega
    · have hnL : L≤n := by omega
      have hm1 : min n (L-1)=L-1 := by omega
      have hm2 : min (n+1) (L-1)=L-1 := by omega
      simp [q,forcing,hm1,hm2,hnL,show ¬n<L by omega,show L≤n+1 by omega,show ¬n+1<L by omega,show ¬n+1≤L by omega]
      omega

theorem signed_recurrence {L : Nat} {c : Nat → Nat} {h : Nat → Int} (hp : IsPLRS L c h) (n : Nat) :
    brown h n=dot c (brown h) n (min n L)+q L c n := by
  rcases hp with ⟨hL,hc1,hcL,hrec⟩
  have h0 : h 0=1 := by simpa [dot,forcing,show 0<L by omega] using hrec 0
  have b0 : brown h 0=0 := by simp [brown,h0]
  induction n with
  | zero => simp [b0,dot,q,csum,show ¬L≤0 by omega]; omega
  | succ n ih =>
    have hd := dot_brown_diff c h n (min n L) (by omega)
    have hb := brown_succ h n
    have hq := q_diff L c hL n
    have hn0 := hrec n
    have hn1 := hrec (n+1)
    by_cases hn : n+1≤L
    · have hm : min n L=n := by omega
      have hm' : min (n+1) L=n+1 := by omega
      rw [hm] at hd ih hn0
      rw [hm'] at hn1 ⊢
      rw [dot_succ c h (n+1) n] at hn1
      rw [dot_succ c (brown h) (n+1) n]
      simp [h0,b0,hn] at hn1 hq ⊢
      omega
    · have hm : min n L=L := by omega
      have hm' : min (n+1) L=L := by omega
      rw [hm] at hd ih hn0
      rw [hm'] at hn1 ⊢
      simp [hn] at hq
      omega

#print axioms dot_brown_diff
#print axioms q_diff
#print axioms signed_recurrence

end SignedSource120

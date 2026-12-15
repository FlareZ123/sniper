import Std

namespace EndpointDigitBudget136

def s (n : Nat) : Nat :=
  if h : n = 0 then 0 else s (n / 2) + n % 2
termination_by n
decreasing_by omega

theorem s_zero : s 0 = 0 := by simp [s]

theorem s_split (n : Nat) : s n = s (n / 2) + n % 2 := by
  by_cases h : n = 0
  · subst n; simp [s_zero]
  · rw [s.eq_1]; simp [h]

theorem s_even (n : Nat) : s (2*n) = s n := by
  rw [s_split (2*n)]
  have h : (2*n)/2 = n := by omega
  have h' : (2*n)%2 = 0 := by omega
  simp [h,h']

theorem s_odd (n : Nat) : s (2*n+1) = s n + 1 := by
  rw [s_split (2*n+1)]
  have h : (2*n+1)/2 = n := by omega
  have h' : (2*n+1)%2 = 1 := by omega
  simp [h,h']

theorem s_le (n : Nat) : s n ≤ n := by
  by_cases h : n=0
  · simp [h,s_zero]
  · have ih := s_le (n/2)
    rw [s_split n]
    omega
termination_by n
decreasing_by omega

theorem s_pos (n : Nat) (hn : 0<n) : 0 < s n := by
  by_cases h : n/2=0
  · rw [s_split n]
    have h' : n%2=1 := by omega
    omega
  · have ih := s_pos (n/2) (by omega)
    rw [s_split n]
    omega
termination_by n
decreasing_by omega

theorem s_half (n : Nat) : 2*s n ≤ n+1 := by
  have h := s_le (n/2)
  rw [s_split n]
  omega

theorem s_succ (n : Nat) : s (n+1) ≤ s n+1 := by
  by_cases he : n%2=0
  · have h : n=2*(n/2) := by omega
    calc
      s (n+1) = s (2*(n/2)+1) := by rw [← h]
      _ = s (n/2)+1 := s_odd _
      _ = s n+1 := by rw [s_split n,he]
      _ ≤ s n+1 := Nat.le_refl _
  · have h : n=2*(n/2)+1 := by omega
    have ih := s_succ (n/2)
    have h' : n+1=2*(n/2+1) := by omega
    calc
      s (n+1) = s (2*(n/2+1)) := congrArg s h'
      _ = s (n/2+1) := s_even _
      _ ≤ s (n/2)+1 := ih
      _ ≤ s n+1 := by rw [s_split n]; omega
termination_by n
decreasing_by omega

theorem s_add (a b : Nat) : s (a+b) ≤ s a+s b := by
  by_cases hz : a+b=0
  · have ha : a=0 := by omega
    have hb : b=0 := by omega
    simp [ha,hb,s_zero]
  · have ih := s_add (a/2) (b/2)
    have hdiv : (a+b)/2 = a/2+b/2+(a%2+b%2)/2 := by omega
    have hmod : (a+b)%2 = (a%2+b%2)%2 := by omega
    rw [s_split (a+b),hdiv,hmod,s_split a,s_split b]
    by_cases h : a%2+b%2=2
    · have h1 : (a%2+b%2)/2=1 := by omega
      have h0 : (a%2+b%2)%2=0 := by omega
      rw [h1,h0]
      have hsucc := s_succ (a/2+b/2)
      omega
    · have h0 : (a%2+b%2)/2=0 := by omega
      have hmod' : (a%2+b%2)%2=a%2+b%2 := by omega
      rw [h0,hmod',Nat.add_zero]; omega
termination_by a+b
decreasing_by omega

theorem s_mul (a b : Nat) : s (a*b) ≤ s a*s b := by
  by_cases hz : b=0
  · simp [hz,s_zero]
  · have ih := s_mul a (b/2)
    by_cases he : b%2=0
    · have h : b=2*(b/2) := by omega
      have hm : a*b=2*(a*(b/2)) := by
        calc
          a*b = a*(2*(b/2)) := congrArg (a*·) h
          _ = 2*(a*(b/2)) := by rw [← Nat.mul_assoc,Nat.mul_comm a 2,Nat.mul_assoc]
      rw [hm,s_even,s_split b,he]
      simpa using ih
    · have h : b=2*(b/2)+1 := by omega
      have hm : a*b=2*(a*(b/2))+a := by
        calc
          a*b = a*(2*(b/2)+1) := congrArg (a*·) h
          _ = 2*(a*(b/2))+a := by rw [Nat.mul_add,Nat.mul_one,← Nat.mul_assoc,Nat.mul_comm a 2,Nat.mul_assoc]
      have hmod : b%2=1 := by omega
      rw [hm,s_split b,hmod,Nat.mul_add,Nat.mul_one]
      calc
        s (2*(a*(b/2))+a) ≤ s (2*(a*(b/2)))+s a := s_add _ _
        _ = s (a*(b/2))+s a := by rw [s_even]
        _ ≤ s a*s (b/2)+s a := Nat.add_le_add_right ih _
termination_by b
decreasing_by omega

def weight (j d : Nat) := d-1+s j

theorem c_le (j d : Nat) (hd : 1≤d) : s j+s d ≤ weight j d+1 := by
  have h := s_le d
  unfold weight
  omega

theorem group_budget (j d m : Nat) (hd : 1≤d) :
    s (j*m)+s (d*m) ≤ weight j d*m+s m := by
  have h1 := s_mul j m
  have h2 := s_mul d m
  have h3 := Nat.mul_le_mul_right (s m) (c_le j d hd)
  have h4 := Nat.mul_le_mul_left (weight j d) (s_le m)
  simp only [Nat.add_mul,Nat.one_mul] at h3
  omega

theorem marked_budget (j d m : Nat) (hd : 1≤d) (hm : 1≤m)
    (hw : 1≤weight j d)
    (hc : s (j-2)+s (d+1)+1 ≤ weight j d) :
    s (j-2)+s (d+1)+1+s (j*(m-1))+s (d*(m-1)) ≤ weight j d*m+s m := by
  have h1 := s_mul j (m-1)
  have h2 := s_mul d (m-1)
  have h3 := Nat.mul_le_mul_right (s (m-1)) (c_le j d hd)
  simp only [Nat.add_mul,Nat.one_mul] at h3
  by_cases he : m=1
  · simp [he,s_zero] at *; omega
  · have hh : 2*s (m-1) ≤ m := by have := s_half (m-1); omega
    have hpos := s_pos m (by omega)
    let w := weight j d
    let t := s (m-1)
    have hwt : (w+1)*t = w*t+t := by rw [Nat.add_mul,Nat.one_mul]
    have hmul : 2*((w+1)*t) ≤ (w+1)*m := by
      have hx := Nat.mul_le_mul_left (w+1) hh
      change (w+1)*(2*t) ≤ (w+1)*m at hx
      rwa [← Nat.mul_assoc,Nat.mul_comm (w+1) 2,Nat.mul_assoc] at hx
    have hlow : m-2 ≤ w*(m-2) := by
      have hx := Nat.mul_le_mul_right (m-2) hw
      simpa [w] using hx
    have hwm : w*m=w*(m-2)+2*w := by
      have hm' : m=(m-2)+2 := by omega
      calc
        w*m = w*((m-2)+2) := congrArg (w*·) hm'
        _ = _ := by rw [Nat.mul_add,Nat.mul_comm w 2]
    have hbase : 2*w+(w+1)*m ≤ 2*(w*m)+2 := by
      rw [Nat.add_mul,Nat.one_mul]
      omega
    change s (j-2)+s (d+1)+1+s (j*(m-1))+s (d*(m-1)) ≤ w*m+s m
    change s (j-2)+s (d+1)+1 ≤ w at hc
    change s j*t+s d*t ≤ w*t+t at h3
    change s (j*(m-1)) ≤ s j*t at h1
    change s (d*(m-1)) ≤ s d*t at h2
    omega


theorem marked_constant_large (j d : Nat) (hj : 6≤j) (hd : j+3≤d) :
    s (j-2)+s (d+1)+1 ≤ weight j d := by
  have h1 := s_half (j-2)
  have h2 := s_half (d+1)
  have h3 := s_pos j (by omega)
  unfold weight
  omega

theorem s_one : s 1=1 := by
  have h := s_odd 0
  simpa [s_zero] using h

theorem s_two : s 2=1 := by
  have h := s_even 1
  simpa [s_one] using h

theorem s_three : s 3=2 := by
  have h := s_odd 1
  simpa [s_one] using h

theorem s_four : s 4=1 := by
  have h := s_even 2
  simpa [s_two] using h

theorem s_five : s 5=2 := by
  have h := s_odd 2
  simpa [s_two] using h

theorem s_seven : s 7=3 := by
  have h := s_odd 3
  simpa [s_three] using h

theorem marked_constant4 : s (4-2)+s (3+1)+1 ≤ weight 4 3 := by
  change s 2+s 4+1 ≤ 2+s 4
  rw [s_two,s_four]; decide

theorem marked_constant5 : s (5-2)+s (6+1)+1 ≤ weight 5 6 := by
  change s 3+s 7+1 ≤ 5+s 5
  rw [s_three,s_seven,s_five]; decide

theorem only_three (h : Nat) (hh : 1≤h) :
    s (3*h-2)+s (h+1)+1 ≤ 2*h+s h := by
  by_cases h1 : h=1
  · subst h; simp [s_one,s_two]
  by_cases h2 : h=2
  · subst h; simp [s_two,s_three,s_four]
  by_cases h3 : h=3
  · subst h; simp [s_three,s_four,s_seven]
  have ha : 4≤h := by omega
  have he : 3*h-2=3*(h-1)+1 := by omega
  have hm := s_mul 3 (h-1)
  have hs := s_three
  have hh1 := s_half (h-1)
  have hh2 := s_half (h+1)
  have hp := s_pos h (by omega)
  have hsum := s_add (3*(h-1)) 1
  have hone := s_one
  rw [he]
  rw [hs] at hm
  rw [hone] at hsum
  omega

-- Aggregate the budgets for arbitrary finite triangular-partition supports.
def gap (j : Nat) := (j-1)*(j-2)/2

theorem gap_pos (j : Nat) (hj : 3≤j) : 1≤gap j := by
  have h := Nat.mul_le_mul (show 2≤j-1 by omega) (show 1≤j-2 by omega)
  unfold gap
  omega

theorem gap_large (j : Nat) (hj : 6≤j) : j+3≤gap j := by
  have h := Nat.mul_le_mul_left (j-1) (show 4≤j-2 by omega)
  unfold gap
  omega

theorem marked_constant (j : Nat) (hj : 4≤j) :
    s (j-2)+s (gap j+1)+1 ≤ weight j (gap j) := by
  by_cases h4 : j=4
  · subst j; exact marked_constant4
  by_cases h5 : j=5
  · subst j; exact marked_constant5
  exact marked_constant_large j (gap j) (by omega) (gap_large j (by omega))

def B (xs : List (Nat×Nat)) := (xs.map fun x => x.1*x.2).sum
def D (xs : List (Nat×Nat)) := (xs.map fun x => gap x.1*x.2).sum
def W (xs : List (Nat×Nat)) := (xs.map fun x => weight x.1 (gap x.1)*x.2+s x.2).sum

theorem rest_budget (xs : List (Nat×Nat)) (h : ∀ x∈xs, 3≤x.1) :
    s (B xs)+s (D xs) ≤ W xs := by
  induction xs with
  | nil => simp [B,D,W,s_zero]
  | cons x xs ih =>
    have hx : 3≤x.1 := h x (by simp)
    have hrest := ih (fun y hy => h y (by simp [hy]))
    have hgroup := group_budget x.1 (gap x.1) x.2 (gap_pos x.1 hx)
    have hB := s_add (x.1*x.2) (B xs)
    have hD := s_add (gap x.1*x.2) (D xs)
    change s (x.1*x.2+B xs)+s (gap x.1*x.2+D xs) ≤ weight x.1 (gap x.1)*x.2+s x.2+W xs
    omega

theorem mixed_budget_marked (j m : Nat) (xs : List (Nat×Nat)) (hj : 4≤j) (hm : 1≤m)
    (h : ∀ x∈xs, 3≤x.1) :
    s (B ((j,m)::xs)-2)+s (D ((j,m)::xs)+1)+1 ≤ W ((j,m)::xs) := by
  have hd := gap_pos j (by omega)
  have hc := marked_constant j hj
  have hw : 1≤weight j (gap j) := by omega
  have hmark := marked_budget j (gap j) m hd hm hw hc
  have hr := rest_budget xs h
  have hm' : m=m-1+1 := by omega
  have hjm : j*m=j*(m-1)+j := by
    calc
      j*m = j*(m-1+1) := congrArg (j*·) hm'
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have hdm : gap j*m=gap j*(m-1)+gap j := by
    calc
      gap j*m = gap j*(m-1+1) := congrArg (gap j*·) hm'
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have hB : j*m+B xs-2=(j-2)+j*(m-1)+B xs := by omega
  have hD : gap j*m+D xs+1=(gap j+1)+gap j*(m-1)+D xs := by omega
  change s (j*m+B xs-2)+s (gap j*m+D xs+1)+1 ≤ weight j (gap j)*m+s m+W xs
  rw [hB,hD]
  have hb1 := s_add (j-2) (j*(m-1))
  have hb2 := s_add ((j-2)+j*(m-1)) (B xs)
  have hd1 := s_add (gap j+1) (gap j*(m-1))
  have hd2 := s_add ((gap j+1)+gap j*(m-1)) (D xs)
  omega

theorem mixed_budget_three (m : Nat) (hm : 1≤m) :
    s (B [(3,m)]-2)+s (D [(3,m)]+1)+1 ≤ W [(3,m)] := by
  simpa [B,D,W,gap,weight,s_three] using only_three m hm

-- The integer valuation formula from Legendre's identity is
-- -1+s(L-1)+s(k)-s(J-2)+W, where n=k+A+D, L=k+A, J=2k+B.
-- This inequality says that every mixed term has valuation at least s(n).
theorem mixed_valuation_dominance (k A B' D' W' : Nat) (ha : 1≤A) (hb : 2≤B')
    (hbudget : s (B'-2)+s (D'+1)+1 ≤ W') :
    s (k+A+D')+1+s (2*k+B'-2) ≤ s (k+A-1)+s k+W' := by
  have hn : k+A+D'=(k+A-1)+(D'+1) := by omega
  have hj : 2*k+B'-2=2*k+(B'-2) := by omega
  have hs1 := s_add (k+A-1) (D'+1)
  have hs2 := s_add (2*k) (B'-2)
  rw [s_even] at hs2
  rw [hn,hj]
  omega

#print axioms mixed_budget_marked
#print axioms mixed_budget_three
#print axioms mixed_valuation_dominance

end EndpointDigitBudget136

import Std

namespace KimParkMargin43

def convolution (f : Nat → Nat) (n : Nat) : Nat :=
  ((List.range (n+1)).map (fun i => f i * f (n-i))).sum

theorem endpoint_convolution (f : Nat → Nat) (n : Nat) (hn : 9 ≤ n) :
    2 * (f 0*f n + f 1*f (n-1) + f 2*f (n-2) +
      f 3*f (n-3) + f 4*f (n-4)) ≤ convolution f n := by
  have hsplit : List.range (n+1) =
      List.range' 0 5 ++ List.range' 5 (n-9) ++ List.range' (n-4) 5 := by
    rw [List.range_eq_range']
    have he : n+1 = 5+(n-9)+5 := by omega
    have hs : n-4 = 0+1*(5+(n-9)) := by omega
    rw [he, hs, ← List.range'_append, ← List.range'_append]
  unfold convolution
  rw [hsplit]
  simp only [List.map_append, List.sum_append]
  have hp : List.range' 0 5 = [0,1,2,3,4] := by decide
  have hs : List.range' (n-4) 5 = [n-4,n-3,n-2,n-1,n] := by
    simp only [List.range'_succ, List.range'_zero]
    congr 1 <;> try omega
    all_goals congr 1 <;> try omega
    all_goals congr 1 <;> try omega
    all_goals congr 1 <;> try omega
    all_goals congr 1 <;> omega
  rw [hp,hs]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.sub_zero, Nat.add_zero, Nat.sub_self]
  have h1 : n-(n-1)=1 := by omega
  have h2 : n-(n-2)=2 := by omega
  have h3 : n-(n-3)=3 := by omega
  have h4 : n-(n-4)=4 := by omega
  rw [h1,h2,h3,h4]
  rw [Nat.mul_comm (f (n-4)) (f 4), Nat.mul_comm (f (n-3)) (f 3),
    Nat.mul_comm (f (n-2)) (f 2), Nat.mul_comm (f (n-1)) (f 1), Nat.mul_comm (f n) (f 0)]
  omega

theorem growth_iter (f : Nat → Nat) (hg : ∀ i, f (i+1) ≤ 6*f i) (i j : Nat) :
    f (i+j) ≤ 6^j * f i := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h := hg (i+j)
    have hh := Nat.mul_le_mul_left 6 ih
    rw [Nat.pow_succ]
    calc
      f (i+(j+1)) = f ((i+j)+1) := by rw [Nat.add_assoc]
      _ ≤ 6*f (i+j) := h
      _ ≤ 6*(6^j*f i) := hh
      _ = 6^j*6*f i := by ac_rfl

theorem scalar_five_halves (a f g1 g2 g3 g4 : Nat)
    (ha : 2*(f+g1+2*g2+5*g3+14*g4) ≤ a)
    (h1 : f ≤ 6*g1) (h2 : f ≤ 36*g2)
    (h3 : f ≤ 216*g3) (h4 : f ≤ 1296*g4) :
    5*f ≤ 2*a := by omega

theorem convolution_five_halves (f : Nat → Nat) (n : Nat) (hn : 9 ≤ n)
    (h0 : f 0 = 1) (h1 : f 1 = 1) (h2 : f 2 = 2) (h3 : f 3 = 5)
    (h4 : f 4 = 14) (hg : ∀ i, f (i+1) ≤ 6*f i) :
    5*f n ≤ 2*convolution f n := by
  have ha := endpoint_convolution f n hn
  rw [h0,h1,h2,h3,h4] at ha
  simp only [Nat.one_mul] at ha
  have g1 := growth_iter f hg (n-1) 1
  have g2 := growth_iter f hg (n-2) 2
  have g3 := growth_iter f hg (n-3) 3
  have g4 := growth_iter f hg (n-4) 4
  have e1 : n-1+1=n := by omega
  have e2 : n-2+2=n := by omega
  have e3 : n-3+3=n := by omega
  have e4 : n-4+4=n := by omega
  rw [e1] at g1
  rw [e2] at g2
  rw [e3] at g3
  rw [e4] at g4
  exact scalar_five_halves _ _ _ _ _ _ ha g1 g2 g3 g4

theorem derivative_tail_margin (N q a f h : Nat) (hN : 223 ≤ N)
    (hd : (N-98)*a ≤ 2*N*q)
    (ha : 5*h ≤ 2*a) (hg : f ≤ 36*h) :
    1192*f ≤ 61403*q := by
  have hc : 144*1192*N ≤ 5*61403*(N-98) := by omega
  have hq : 5*(N-98)*h ≤ 4*N*q := by
    calc
      5*(N-98)*h = (N-98)*(5*h) := by ac_rfl
      _ ≤ (N-98)*(2*a) := Nat.mul_le_mul_left _ ha
      _ = 2*((N-98)*a) := by ac_rfl
      _ ≤ 2*(2*N*q) := Nat.mul_le_mul_left _ hd
      _ = 4*N*q := by ac_rfl
  have hmain : (1192*f)* (4*N) ≤ (61403*q)*(4*N) := by
    calc
      (1192*f)*(4*N) = (4*1192*N)*f := by ac_rfl
      _ ≤ (4*1192*N)*(36*h) := Nat.mul_le_mul_left _ hg
      _ = (144*1192*N)*h := by ac_rfl
      _ ≤ (5*61403*(N-98))*h := Nat.mul_le_mul_right _ hc
      _ = 61403*(5*(N-98)*h) := by ac_rfl
      _ ≤ 61403*(4*N*q) := Nat.mul_le_mul_left _ hq
      _ = (61403*q)*(4*N) := by ac_rfl
  exact Nat.le_of_mul_le_mul_right hmain (by omega)

theorem upper_margin (f g t : Nat) (hg : f ≤ 1296*g) (ht : t+g ≤ 3*f) :
    1296*t ≤ 3887*f := by omega

#print axioms endpoint_convolution
#print axioms growth_iter
#print axioms scalar_five_halves
#print axioms convolution_five_halves
#print axioms derivative_tail_margin
#print axioms upper_margin
end KimParkMargin43

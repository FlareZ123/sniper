import Std

/-! Finite scalar core of the full effective submatching theorem. No graph or
real-analytic assertions are represented as kernel-checked here. -/
namespace FullPhase12

def H : Nat := 10^50
def N0 : Nat := 10^99
def C1 : Nat := 10^14
def K : Nat := 40
def C2 : Nat := 10^25*K^8
def M : Nat := 10^7
def Kh : Nat := 10^30
def Ch : Nat := 1000*(Kh+99+100+2)^2

theorem finite_hub_error : (30*(Ch+5)+9+4*Kh^2)*10^28 < N0 := by decide
theorem residual_overlap_error : (3000 : Nat)*10^27 <= 3*Kh := by decide
theorem small_degree_error : 400*C1 < 10^20 := by decide
theorem centered_error : (1000*M^3+28*M^2+2*C2)*100 < H := by decide
theorem phase_error : 1000*M^3+28*M^2+2*C2+100 < 10^40 := by decide
theorem anchor_sign_error : (9000 : Nat)*40 < 9*50000 := by decide
theorem conversion_error : ((10^9 : Nat)*10^10+10^10)*9 < 2*10^20 := by decide

theorem packed_derivative_numerator (R T V U : Int)
    (hV : 0 < V) (hr : 5*R >= 4*V) (ht : 100*T <= 51*V)
    (hu : U > R-T) : U+R > V := by omega

theorem star_max_anchor (N k : Int) (hn : N >= 10)
    (hk : k >= 2) (hkn : 2*k <= N) : k*(k+1) <= (k-1)*(N-1) := by
  have p := Int.mul_nonneg (show 0 <= k-1 by omega)
    (show 0 <= N-k-5 by omega)
  grind

theorem near_star_identity (N k l d : Int) (hd : d=N-k-l) :
    (k+l)*(N-1-2*l)-k*(N-1)=l*(2*d-N-1) := by grind

theorem near_star_strict (N k l d : Int) (hd : d=N-k-l)
    (hl : l>0) (hdeg : 2*d>N+1) :
    (k+l)*(N-1-2*l)>k*(N-1) := by
  have p := Int.mul_pos hl (show 0<2*d-N-1 by omega)
  have he := near_star_identity N k l d hd
  omega

theorem endpoint_gap (N l A : Int) (hn : N>=1001) (ha : A>=2)
    (hl : l<=A+1) (hl2 : 4*l<N+4) :
    10*A*(N-1-2*l)>19*(N-1) := by
  by_cases h : A<=3
  · have p := Int.mul_nonneg (show 0<=A-2 by omega) (show 0<=N-1-2*l by omega)
    grind
  · have p := Int.mul_nonneg (show 0<=A-4 by omega) (show 0<=N-1-2*l by omega)
    grind

theorem anchor_correction (h m A : Int) (hh : h>=m) (ha : 2*A>=h*h) :
    2*m*h-m*m<=2*A := by
  have p := Int.mul_nonneg (show 0<=h-m by omega) (show 0<=h-m by omega)
  grind

#print axioms finite_hub_error
#print axioms residual_overlap_error
#print axioms small_degree_error
#print axioms centered_error
#print axioms phase_error
#print axioms anchor_sign_error
#print axioms conversion_error
#print axioms packed_derivative_numerator
#print axioms star_max_anchor
#print axioms near_star_identity
#print axioms near_star_strict
#print axioms endpoint_gap
#print axioms anchor_correction
end FullPhase12

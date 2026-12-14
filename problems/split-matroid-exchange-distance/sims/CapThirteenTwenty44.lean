import Std.Tactic
set_option warningAsError true
namespace CapThirteenTwenty44

abbrev Vertex := Bool × Nat
def x (i : Nat) : Vertex := (false,i)
def y (i : Nat) : Vertex := (true,i)
def adj (f h : Nat → Nat) (v w : Vertex) : Prop :=
  (v.1 = false ∧ w.1 = false ∧ (f v.2 = w.2 ∨ f w.2 = v.2)) ∨
  (v.1 = true ∧ w.1 = true ∧ (h v.2 = w.2 ∨ h w.2 = v.2)) ∨
  (v.1 ≠ w.1 ∧ v.2 = w.2)

theorem pair_conflict (f h : Nat → Nat) (i j : Nat)
    (hi : h (f i) = i) (hj : h (f j) = j) :
    (adj f h (x i) (x j) ∨ adj f h (x i) (y (f j)) ∨
     adj f h (y (f i)) (x j) ∨ adj f h (y (f i)) (y (f j))) ↔
    f i = j ∨ f j = i := by
  simp [adj, x, y, hi, hj, eq_comm, or_left_comm, or_comm]

def cover (f fi hi : Nat → Nat) (i : Nat) : List Vertex :=
  [x i, x (f i), x (fi i), y (f i), y i, y (hi (f i))]

theorem pair_cover (f h fi hi : Nat → Nat) (i : Nat) (v : Vertex)
    (recip : h (f i) = i) (invf : ∀ a, fi (f a) = a)
    (invh : ∀ a, hi (h a) = a)
    (hv : v = x i ∨ v = y (f i) ∨ adj f h (x i) v ∨ adj f h (y (f i)) v) :
    v ∈ cover f fi hi i := by
  rcases v with ⟨b,j⟩
  cases b <;> simp [adj, x, y, recip, cover] at hv ⊢
  · grind
  · grind

theorem cover_six (f fi hi : Nat → Nat) (i : Nat) :
    (cover f fi hi i).length = 6 := rfl

theorem near_equality (n T r A : Int)
    (hn : n=3*T+r) (h : 14*A ≥ 14*T+5*r) (hA : 3*A ≤ n+1) :
    r ≤ 14 := by omega

theorem exact_equality (n T r A : Int)
    (hn : n=3*T+r) (h : 14*A ≥ 14*T+5*r) (hA : 3*A ≤ n) :
    r ≤ 0 := by omega

theorem gadget_weight (n T r t B q : Int)
    (rows : n-6*t=3*T+r) (weight : B≥2*t+T-q) :
    3*B≥n-r-3*q := by omega

theorem terminal_A_triangles (n T r t b aT : Int)
    (rows : n-6*t=3*T+r) (hr : r≤14)
    (hA : aT≥3*T-(b-6*t)) : aT≥n-14-b := by omega

theorem pair_extension (m p u A : Int)
    (hu : u≤6*p) (hA : 3*A≥3*m+2-u) :
    2*p+A≥m+1 := by omega

theorem fifth_reward_extension (m u A : Int)
    (hu : u≤12+4) (hA : 3*A≥3*m+2-u) :
    5+A≥m+1 := by omega

theorem two_AA_remainder (m u A : Int)
    (hu : u≤12) (hA : 3*A≥3*m+2-u) (upper : 4+A≤m+1) :
    3*m-10≤3*m+2-u ∧ 3*m+2-u≤3*m-9 := by omega

theorem B_pair_extension (m n u A : Int)
    (hn : n=3*m-10 ∨ n=3*m-9)
    (hu : u≤7 ∨ (n=3*m-9 ∧ u≤8)) (hA : 3*A≥n-u) :
    6+A≥m+1 := by omega

theorem B_pair_density (m b r : Int)
    (hb : b>m) (hr : r≥b-4) (hn : 3*r≤3*m-10) : False := by omega

theorem low_B_forces_six (m b aT p : Int)
    (hm : m≥10) (hb : b≤6) (ha : aT≥3*m+2-14-b)
    (hp : aT≤2*p) : p≥6 := by omega

theorem many_A_force_two_prisms (m b aT prisms : Int)
    (hm : m≥10) (hb : b≤m) (ha : aT≥3*m+2-14-b)
    (hcount : aT≤6*prisms) : prisms≥2 := by omega

theorem two_prism_reward (m B : Int)
    (hm : m≥10) (hb : 3*B≥3*m+2-12-14) : B+4≥6 := by omega

theorem one_prism_reward (m B : Int)
    (hm : m≥10) (hb : 3*B≥3*m+2-6-14) : B+2≥6 := by omega

theorem mixed_triangle_reward (m n B : Int)
    (hm : m≥10) (hn : n=3*m-4 ∨ n=3*m-3)
    (hb : 3*B≥n-14-3) : B+3≥6 := by omega

theorem score_route (k c M B S D C W : Int)
    (hc : C≤k-c-(M-B)-S) (hw : W≤2*k-B+S) (hs : S≤M-D)
    (hard : 12*C+13*W-36*k≥ -22) :
    11*M+B+D≤2*k+22-12*c := by omega

theorem twenty_residual (M B D : Int)
    (h : 11*M+B+D≤126) (hb : B≥0) (hd : D≥0) :
    M≤11 ∧ (M=11 → B+D≤5) := by omega

#print axioms pair_conflict
#print axioms pair_cover
#print axioms cover_six
#print axioms near_equality
#print axioms exact_equality
#print axioms gadget_weight
#print axioms terminal_A_triangles
#print axioms pair_extension
#print axioms fifth_reward_extension
#print axioms two_AA_remainder
#print axioms B_pair_extension
#print axioms B_pair_density
#print axioms low_B_forces_six
#print axioms many_A_force_two_prisms
#print axioms two_prism_reward
#print axioms one_prism_reward
#print axioms mixed_triangle_reward
#print axioms score_route
#print axioms twenty_residual
end CapThirteenTwenty44

import Std

namespace TwoWeightInverse60
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Polynomial identities at arbitrary integer evaluation points.
structure Mat where
  A : Int
  B : Int
  C : Int
  D : Int
  deriving DecidableEq, Repr

def mul (M N : Mat) : Mat := ⟨M.A*N.A+M.B*N.C,M.A*N.B+M.B*N.D,
  M.C*N.A+M.D*N.C,M.C*N.B+M.D*N.D⟩
def det (M : Mat) : Int := M.A*M.D-M.B*M.C

def U (s r t : Int) : Mat := ⟨t+s-r*s,-r*s*s,r,t+s+r*s⟩
def basis (alpha beta : Int) : Mat := ⟨-alpha,-beta,1,1⟩
def upper (alpha beta a t : Int) : Mat := ⟨t+alpha,a*(alpha-beta),0,t+alpha⟩
def lower (alpha beta b t : Int) : Mat := ⟨t+beta,0,-b*(alpha-beta),t+beta⟩

theorem basis_upper (alpha beta a t : Int) :
    mul (U alpha a t) (basis alpha beta) = mul (basis alpha beta) (upper alpha beta a t) := by
  simp [mul,U,basis,upper]
  constructor <;> grind (splits := 0)

theorem basis_lower (alpha beta b t : Int) :
    mul (U beta b t) (basis alpha beta) = mul (basis alpha beta) (lower alpha beta b t) := by
  simp [mul,U,basis,lower]
  constructor <;> grind (splits := 0)

def pair (delta a b y : Int) : Mat := ⟨y,a*delta,-b*delta*y,y-a*b*delta*delta⟩
def scale (beta t : Int) : Mat := ⟨1,0,0,t+beta⟩

theorem scaled_pair (alpha beta a b t : Int) :
    mul (scale beta t) (mul (lower alpha beta b t) (upper alpha beta a t)) =
    mul (pair (alpha-beta) a b ((t+alpha)*(t+beta))) (scale beta t) := by
  simp [mul,scale,lower,upper,pair]
  grind

theorem pair_det (delta a b y : Int) : det (pair delta a b y) = y*y := by
  simp [det,pair]; grind (splits := 0)

theorem mul_det (M N : Mat) : det (mul M N) = det M*det N := by
  simp [det,mul]; grind (splits := 0)

-- Recovering the even/odd components in y=(t+alpha)(t+beta).
def evenPart (alpha beta A B G D : Int) : Int := alpha*A-beta*D+alpha*beta*(G-B)
def oddPart (alpha beta B G : Int) : Int := -alpha*B+beta*G

theorem output_formula (alpha beta A B G D t : Int) :
    (t+beta)*(evenPart alpha beta A B G D + t*oddPart alpha beta B G) =
    -alpha*(t+beta)*(-A+B*(t+beta))-
      beta*(-(t+alpha)*(t+beta)*G+D*(t+beta)) := by
  simp [evenPart,oddPart]; grind (splits := 0)

-- Norm identity reducing inverse synthesis to a single known factorization.
def hPart (alpha beta A B G D y : Int) : Int :=
  let E := evenPart alpha beta A B G D
  let O := oddPart alpha beta B G
  (-(alpha-beta)*(E-alpha*O)+2*y*O)

def K (alpha beta A B G D t : Int) : Int :=
  let y := (t+alpha)*(t+beta)
  let w := 2*t+alpha+beta
  w*(alpha*A+beta*D)+alpha*w*w*B+hPart alpha beta A B G D y

theorem factor_norm (alpha beta A B G D t : Int) :
    let y := (t+alpha)*(t+beta)
    let w := 2*t+alpha+beta
    let tp := -alpha-beta-t
    let E := evenPart alpha beta A B G D
    let O := oddPart alpha beta B G
    K alpha beta A B G D t * K alpha beta A B G D tp =
      -4*y*(E+t*O)*(E+tp*O)-4*alpha*beta*w*w*(A*D-y*B*G) := by
  simp [K,hPart,evenPart,oddPart]
  grind (splits := 0)

-- Exact reconstruction equations, without dividing by any polynomial here.
theorem recover_matrix (alpha beta A B G D t : Int) :
    let y := (t+alpha)*(t+beta)
    let w := 2*t+alpha+beta
    let tp := -alpha-beta-t
    let E := evenPart alpha beta A B G D
    let O := oddPart alpha beta B G
    let H := hPart alpha beta A B G D y
    let kt := K alpha beta A B G D t
    let kr := K alpha beta A B G D tp
    kt-kr=2*w*(alpha*A+beta*D) ∧
    kt+kr-2*H=2*alpha*w*w*B ∧
    E-alpha*O-alpha*(alpha-beta)*B=alpha*A-beta*D ∧
    O+alpha*B=beta*G := by
  simp [K,hPart,evenPart,oddPart]
  grind

-- Reverse peeling of the triangular pair factors.
theorem peel_rows (delta a b y : Int) (M : Mat) :
    let R := mul (pair delta a b y) M
    R.C+b*delta*R.A=y*M.C ∧ R.D+b*delta*R.B=y*M.D ∧
    R.A-a*delta*M.C=y*M.A ∧ R.B-a*delta*M.D=y*M.B := by
  simp [mul,pair]
  grind

theorem peel_at_zero (delta a b : Int) (M : Mat) :
    let R := mul (pair delta a b 0) M
    R.B=a*delta*M.D ∧ R.D= -b*delta*R.B := by
  simp [mul,pair]
  grind (splits := 0)

#print axioms basis_upper
#print axioms basis_lower
#print axioms scaled_pair
#print axioms pair_det
#print axioms mul_det
#print axioms output_formula
#print axioms factor_norm
#print axioms recover_matrix
#print axioms peel_rows
#print axioms peel_at_zero
end TwoWeightInverse60

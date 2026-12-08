import Std
namespace SixAffineCover13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev V6 := Int × Int × Int × Int × Int × Int

def mom (a u v : V6) (i j k : Nat) : Int :=
  a.1^i*u.1^j*v.1^k + a.2.1^i*u.2.1^j*v.2.1^k +
  a.2.2.1^i*u.2.2.1^j*v.2.2.1^k + a.2.2.2.1^i*u.2.2.2.1^j*v.2.2.2.1^k +
  a.2.2.2.2.1^i*u.2.2.2.2.1^j*v.2.2.2.2.1^k + a.2.2.2.2.2^i*u.2.2.2.2.2^j*v.2.2.2.2.2^k

def S (a u v : V6) (x t : Int) : Int :=
  (a.1*x+u.1*t+v.1)^3 + (a.2.1*x+u.2.1*t+v.2.1)^3 +
  (a.2.2.1*x+u.2.2.1*t+v.2.2.1)^3 + (a.2.2.2.1*x+u.2.2.2.1*t+v.2.2.2.1)^3 +
  (a.2.2.2.2.1*x+u.2.2.2.2.1*t+v.2.2.2.2.1)^3 + (a.2.2.2.2.2*x+u.2.2.2.2.2*t+v.2.2.2.2.2)^3

def nz (a : V6) : Prop := a.1≠0 ∧ a.2.1≠0 ∧ a.2.2.1≠0 ∧ a.2.2.2.1≠0 ∧ a.2.2.2.2.1≠0 ∧ a.2.2.2.2.2≠0

def Valid (a u v : V6) (m r : Int) : Prop :=
  nz a ∧ mom a u v 0 0 3 = r ∧ 3*mom a u v 0 1 2 = m ∧
  mom a u v 0 2 1 = 0 ∧ mom a u v 0 3 0 = 0 ∧ mom a u v 1 0 2 = 0 ∧
  mom a u v 1 1 1 = 0 ∧ mom a u v 1 2 0 = 0 ∧ mom a u v 2 0 1 = 0 ∧
  mom a u v 2 1 0 = 0 ∧ mom a u v 3 0 0 = 0

instance (a u v : V6) (m r : Int) : Decidable (Valid a u v m r) := by unfold Valid nz; infer_instance

theorem cubic (a u v : V6) (x t : Int) :
  S a u v x t = mom a u v 0 0 3 + 3*mom a u v 0 1 2*t +
  3*mom a u v 0 2 1*t^2 + mom a u v 0 3 0*t^3 +
  3*mom a u v 1 0 2*x + 6*mom a u v 1 1 1*x*t +
  3*mom a u v 1 2 0*x*t^2 + 3*mom a u v 2 0 1*x^2 +
  3*mom a u v 2 1 0*x^2*t + mom a u v 3 0 0*x^3 := by
  unfold S mom
  grind

theorem validIdentity {a u v : V6} {m r : Int} (h : Valid a u v m r) (x t : Int) : S a u v x t = m*t+r := by
  rcases h with ⟨_,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
  rw [cubic,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9]
  simp
  omega

def a6_0 : V6 := (-40953316760609, -117072715698162, 107823392594325, 40585017081609, 70666956144162, -1384785363325)

def u6_0 : V6 := (1823449523955, 5212671514637, -4800844704389, -1807050952912, -3146451563219, 61657672962)

def v6_0 : V6 := (-17468432006504, -49936781455905, 45991528931984, 17311335617802, 30142636781953, -590673156610)

theorem cert6_0 : Valid a6_0 u6_0 v6_0 6 0 := by decide
theorem identity6_0 (x t : Int) : S a6_0 u6_0 v6_0 x t = 6*t+0 := validIdentity cert6_0 x t

def a6_3 : V6 := (7479832393372288, -101046759018205, -1631659149335376, -7460011496014038, 170419899772080, 1007300882550501)

def u6_3 : V6 := (3125500098656178, -42223092533481, -681800147920393, -3117217798546946, 71211142915793, 420907694479585)

def v6_3 : V6 := (-3725628986083289, 50330370577739, 812712946127413, 3715756397266294, -84884431307681, -501726398404083)

theorem cert6_3 : Valid a6_3 u6_3 v6_3 6 3 := by decide
theorem identity6_3 (x t : Int) : S a6_3 u6_3 v6_3 x t = 6*t+3 := validIdentity cert6_3 x t

def a18_1 : V6 := (840500465455484845, 177412152785487984, -708257318610647484, -628658523262201300, 218026139308641300, -181478838601143405)

def u18_1 : V6 := (123600635773100757, 26089521397560942, -104153487676877467, -92448007292034117, 32062051767096786, -26687551943602421)

def v18_1 : V6 := (-40715645920401020, -8594225331138539, 34309504147858289, 30453567711991547, -10561653979782888, 8791224316562620)

theorem cert18_1 : Valid a18_1 u18_1 v18_1 18 1 := by decide
theorem identity18_1 (x t : Int) : S a18_1 u18_1 v18_1 x t = 18*t+1 := validIdentity cert18_1 x t

def a18_2 : V6 := (22244116370191520762210355, -2210758122772638348101500, 8650593245715392205436566, -22652144762048915917730355, 68609065521313781621500, -2700179197795046187436566)

def u18_2 : V6 := (-10343430455710904051206918, 1027994212795061510505363, -4022493325812844450424835, 10533162123397561929977182, -31902957440107646961477, 1255573172049083718358485)

def v18_2 : V6 := (-8166023122593898372559207, 811589979506491919833068, -3175713671563496402737415, 8315814160688239154756543, -25187029511195828622414, 991261032687692764026265)

theorem cert18_2 : Valid a18_2 u18_2 v18_2 18 2 := by decide
theorem identity18_2 (x t : Int) : S a18_2 u18_2 v18_2 x t = 18*t+2 := validIdentity cert18_2 x t

def a18_7 : V6 := (1438787451632764464, 1789053869892429175, -374176354297358340, 186860614645801161, -33353958311578300, -2053458091345299660)

def u18_7 : V6 := (-536371377595601122, -666948608495280928, 139490712398428509, -69660522255868928, 12434156655693274, 765516924713100099)

def v18_7 : V6 := (-68005647944437489, -84561321055417125, 17685798819550322, -8832143449508411, 1576506340069746, 97058636332412522)

theorem cert18_7 : Valid a18_7 u18_7 v18_7 18 7 := by decide
theorem identity18_7 (x t : Int) : S a18_7 u18_7 v18_7 x t = 18*t+7 := validIdentity cert18_7 x t

def a18_8 : V6 := (6762510409831827552, 1580136113639995821, 971424559752153815, -6548687017975405152, -218829367541421, -3216570174244589015)

def u18_8 : V6 := (1038967009049434745, 242766249866722317, 149246065173592573, -1006115976453775187, -33620132126694, -494181907428017932)

def v18_8 : V6 := (3166129063148896533, 739801430268295236, 454809729623917452, -3066019427177861565, -102453385317028, -1505960907319693356)

theorem cert18_8 : Valid a18_8 u18_8 v18_8 18 8 := by decide
theorem identity18_8 (x t : Int) : S a18_8 u18_8 v18_8 x t = 18*t+8 := validIdentity cert18_8 x t

#print axioms cubic
#print axioms validIdentity
#print axioms identity6_0
#print axioms identity6_3
#print axioms identity18_1
#print axioms identity18_2
#print axioms identity18_7
#print axioms identity18_8
def affineIntercept (u v : V6) (t : Int) : V6 :=
  (u.1*t+v.1,u.2.1*t+v.2.1,u.2.2.1*t+v.2.2.1,u.2.2.2.1*t+v.2.2.2.1,
   u.2.2.2.2.1*t+v.2.2.2.2.1,u.2.2.2.2.2*t+v.2.2.2.2.2)

def line (a b : V6) (x : Int) : Int := S a (0,0,0,0,0,0) b x 0

def Rep (n : Int) : Prop := ∃ a b : V6, nz a ∧ ∀ x : Int, line a b x=n

theorem specialize {a u v : V6} {m r n t : Int} (h : Valid a u v m r) (hn : m*t+r=n) : Rep n := by
  refine ⟨a,affineIntercept u v t,h.1,?_⟩
  intro x
  have he : line a (affineIntercept u v t) x = S a u v x t := by
    unfold line affineIntercept S
    grind
  rw [he,validIdentity h,hn]

def negV (a : V6) : V6 := (-a.1,-a.2.1,-a.2.2.1,-a.2.2.2.1,-a.2.2.2.2.1,-a.2.2.2.2.2)

theorem repNeg {n : Int} (h : Rep n) : Rep (-n) := by
  obtain ⟨a,b,ha,hb⟩ := h
  refine ⟨negV a,negV b,?_,?_⟩
  · simpa [nz,negV] using ha
  · intro x
    have he : line (negV a) (negV b) x = -line a b x := by unfold line negV S; grind
    rw [he,hb]

theorem repOfValid {a u v : V6} {m r n : Int} (h : Valid a u v m r) (_hm : 0<m)
    (hr : n%m=r) : Rep n := by
  apply specialize (t:=n/m) h
  rw [← hr]
  exact Int.mul_ediv_add_emod n m

theorem repOfValidNeg {a u v : V6} {m r n : Int} (h : Valid a u v m r) (_hm : 0<m)
    (hr : (-n)%m=r) : Rep n := by
  have he : Rep (-n) := repOfValid h _hm hr
  simpa using repNeg he

theorem allNonexceptional (n : Int) (h4 : n%9≠4) (h5 : n%9≠5) : Rep n := by
  have h : n%6=0 ∨ n%6=3 ∨ n%18=1 ∨ (-n)%18=1 ∨ n%18=2 ∨ (-n)%18=2 ∨
    n%18=7 ∨ (-n)%18=7 ∨ n%18=8 ∨ (-n)%18=8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h
  · exact repOfValid cert6_0 (by decide) h
  · exact repOfValid cert6_3 (by decide) h
  · exact repOfValid cert18_1 (by decide) h
  · exact repOfValidNeg cert18_1 (by decide) h
  · exact repOfValid cert18_2 (by decide) h
  · exact repOfValidNeg cert18_2 (by decide) h
  · exact repOfValid cert18_7 (by decide) h
  · exact repOfValidNeg cert18_7 (by decide) h
  · exact repOfValid cert18_8 (by decide) h
  · exact repOfValidNeg cert18_8 (by decide) h

#print axioms specialize
#print axioms repNeg
#print axioms allNonexceptional
end SixAffineCover13

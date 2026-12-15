import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace Near17

-- All certificates below are explicit bivariate integer polynomial identities.
-- The coefficients are checked by decide, and identities by the kernel's grind proofs.
abbrev Mon := Nat × Nat × Int
abbrev Poly := List Mon

def term (x y : Int) (m : Mon) : Int := m.2.2 * x^m.1 * y^m.2.1

def value (x y : Int) : Poly -> Int
  | [] => 0
  | m::ms => term x y m + value x y ms

def nonnegative (p : Poly) : Bool := p.all fun m => 0 <= m.2.2

theorem value_nonnegative (x y : Int) (hx : 0<=x) (hy : 0<=y)
    (p : Poly) (hp : nonnegative p = true) : 0 <= value x y p := by
  induction p with
  | nil => simp [value]
  | cons m ms ih =>
    simp only [nonnegative,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at hp
    have h1 : 0 <= term x y m := by
      unfold term
      exact Int.mul_nonneg (Int.mul_nonneg hp.1 (Int.pow_nonneg hx)) (Int.pow_nonneg hy)
    have h2 := ih hp.2
    simp only [value]
    omega

-- Scaled, denominator-cleared inverse. A = a*D, j = v/D^2.
def inverseI (q j a A c t e m : Int) : Int :=
  let H := A*A*t-a*a*c
  let S := A*q+a*e
  let k := 3*q+m
  let L := a*a*(c*j-t)
  let N := c*A*A*j*j-a*a*t
  let Z := 2*A*A*j*(c*j-t)-N
  let U := N-2*L
  let V := 4*a*L*L-A*N*(N+2*L)
  q*H*V+S*((H+2*a*a*c)*U*U-4*H*(N-L)*L)-2*c*A*k*a*a*U*Z

def caseI (i : Nat) (q j : Int) : Int :=
  match i with
  | 0 => inverseI q j 2 (q*q-2*q-1) (q+1) 4 2 (-4)
  | 1 => inverseI q j 4 (2*q*q-5*q+1) (2*q+1) 16 1 (-4)
  | _ => inverseI q j 8 (q*q-5*q+2) (q+1) 16 2 (-8)

def rawInverse (q j D c t e m p : Int) : Int :=
  let H := D*D*t-c
  let S := D*q+e
  let k := 3*q+m
  q*H*(4-D*p*(p+2))+S*((H+2*c)*(p-2)*(p-2)-4*H*(p-1))-2*c*D*k*(p-2)*(2*D*D*j-p)

theorem digit_clear (D c t p j : Int) (hD : D ≠ 0)
    (h : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1)) :
    (c*j-t)*p=c*D*D*j*j-t := by
  have h0 : D*D*((c*j-t)*p-(c*D*D*j*j-t)) = 0 := by grind
  have hn : D*D ≠ 0 := fun h => (Int.mul_eq_zero.mp h).elim hD hD
  have h1 := (Int.mul_eq_zero.mp h0).resolve_left hn
  omega

theorem inverse_clear (q j a D c t e m p : Int) (hD : D ≠ 0)
    (hd : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1))
    (hi : rawInverse q j D c t e m p = 0) :
    inverseI q j a (a*D) c t e m = 0 := by
  have h := digit_clear D c t p j hD hd
  let L := a*a*(c*j-t)
  have hN : c*(a*D)*(a*D)*j*j-a*a*t = p*L := by dsimp [L]; grind
  have hZ : 2*(a*D)*(a*D)*j*(c*j-t)-(c*(a*D)*(a*D)*j*j-a*a*t) = (2*D*D*j-p)*L := by rw [hN]; dsimp [L]; grind
  unfold inverseI
  dsimp only
  rw [hZ,hN]
  change q*((a*D)*(a*D)*t-a*a*c)*(4*a*L*L-(a*D)*(p*L)*(p*L+2*L)) + ((a*D)*q+a*e)*(((a*D)*(a*D)*t-a*a*c+2*a*a*c)*(p*L-2*L)*(p*L-2*L)-4*((a*D)*(a*D)*t-a*a*c)*(p*L-L)*L)-2*c*(a*D)*(3*q+m)*a*a*(p*L-2*L)*((2*D*D*j-p)*L)=0
  calc
    _ = a*a*a*L*L*rawInverse q j D c t e m p := by unfold rawInverse; grind
    _ = 0 := by rw [hi]; simp

theorem scale_digit (D j p c t C T : Int) (ht : t ≠ 0) (hct : c*T=t*C)
    (h : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1)) :
    C*(D*D*j)*(p-D*D*j)=D*D*T*(p-1) := by
  apply Int.eq_of_mul_eq_mul_left ht
  calc
    t*(C*(D*D*j)*(p-D*D*j)) = T*(c*(D*D*j)*(p-D*D*j)) := by grind
    _ = t*(D*D*T*(p-1)) := by grind

theorem scale_inverse (q j D c t C T e m p : Int) (ht : t ≠ 0) (hct : c*T=t*C)
    (h : rawInverse q j D c t e m p = 0) : rawInverse q j D C T e m p = 0 := by
  have hl : t*rawInverse q j D C T e m p = T*rawInverse q j D c t e m p := by
    unfold rawInverse
    grind
  have hz : t*rawInverse q j D C T e m p = 0 := by rw [hl,h]; simp
  exact (Int.mul_eq_zero.mp hz).resolve_left ht
def cert01 : Poly := [(13,0,16),(12,0,1936),(11,0,102416),(10,0,3189968),(9,0,65898208),(8,0,959119328),(7,0,10158306528),(6,0,79487059552),(5,0,460414326288),(4,0,1952606035600),(3,0,5899835020560),(2,0,12037404232400),(1,0,14874384032000),(0,0,8411656319999)]
theorem eq01 (x y : Int) : value x y cert01 = caseI 0 (x+8) 1-1 := by
  simp [cert01,value,term,caseI,inverseI]
  grind

def cert02 : Poly := [(12,0,768),(11,0,65280),(10,0,2532352),(9,0,59275776),(8,0,932345856),(7,0,10380228608),(6,0,83869902336),(5,0,495455241728),(4,0,2123598738688),(3,0,6439783946496),(2,0,13113472431616),(1,0,16098091114496),(0,0,9008592814079)]
theorem eq02 (x y : Int) : value x y cert02 = caseI 0 (x+8) 2-1 := by
  simp [cert02,value,term,caseI,inverseI]
  grind

def cert03 : Poly := [(13,4,16),(13,3,160),(13,2,576),(13,1,864),(13,0,432),(12,4,1520),(12,3,15424),(12,2,56096),(12,1,84288),(12,0,41328),(11,4,66416),(11,3,683840),(11,2,2512416),(11,1,3783744),(11,0,1823472),(10,4,1767184),(10,3,18461536),(10,2,68513408),(10,1,103474848),(10,0,49123440),(9,4,31943456),(9,3,338570368),(9,2,1269096128),(9,1,1923070080),(9,0,901325088),(8,4,414191072),(8,3,4453751744),(8,2,16860680064),(8,1,25645417536),(8,0,11891952288),(7,4,3963118176),(7,3,43231271232),(7,2,165277866240),(7,1,252439550656),(7,0,116049608864),(6,4,28330387104),(6,3,313492087680),(6,2,1210245008064),(6,1,1856863374208),(6,0,847910164384),(5,4,151292001744),(5,3,1698165543648),(5,2,6619381010176),(5,1,10205323335712),(5,0,4637360625712),(4,4,596078692912),(4,3,6786308566528),(4,2,26706703418720),(4,1,41386137981056),(4,0,18746065697264),(3,4,1684052753456),(3,3,19445818747264),(3,2,77253624465632),(3,1,120360984541952),(3,0,54429342123632),(2,4,3230617082960),(2,3,37832869961504),(2,2,151712821187264),(2,1,237691561876448),(2,0,107467521136112),(1,4,3771595563264),(1,3,44791184282112),(1,2,181283367781376),(1,1,285662039735808),(1,0,129300169558784),(0,4,2023701304320),(0,3,24370530600960),(0,2,99538786529280),(0,1,157781228451840),(0,0,71580678405119)]
theorem eq03 (x y : Int) : value x y cert03 = -caseI 0 (x+8) (y+3)-1 := by
  simp [cert03,value,term,caseI,inverseI]
  grind

def cert11 : Poly := [(13,0,49152),(12,0,6668288),(11,0,371679232),(10,0,11859767296),(9,0,247315845120),(8,0,3603305731072),(7,0,38014833705472),(6,0,295437217560832),(5,0,1696852337214016),(4,0,7130092946250752),(3,0,21341273737136512),(2,0,43142996824530432),(1,0,52849867343273024),(0,0,29651273535070975)]
theorem eq11 (x y : Int) : value x y cert11 = caseI 1 (x+8) 1-1 := by
  simp [cert11,value,term,caseI,inverseI]
  grind

def cert12 : Poly := [(13,0,262144),(12,0,30932992),(11,0,1592786944),(10,0,48271327232),(9,0,970612834304),(8,0,13760883949568),(7,0,142113808121856),(6,0,1085589083807744),(5,0,6146629007184896),(4,0,25516813540372480),(3,0,75580659566053376),(2,0,151398905938518016),(1,0,183962006837019648),(0,0,102462861206368255)]
theorem eq12 (x y : Int) : value x y cert12 = caseI 1 (x+8) 2-1 := by
  simp [cert12,value,term,caseI,inverseI]
  grind

def cert13 : Poly := [(13,0,442368),(12,0,52346880),(11,0,2697781248),(10,0,81746325504),(9,0,1642418860032),(8,0,23257602819072),(7,0,239833724504576),(6,0,1828948769105152),(5,0,10336237546990144),(4,0,42823524430385152),(3,0,126574966177764736),(2,0,252987318788648448),(1,0,306694582203863104),(0,0,170417364477776639)]
theorem eq13 (x y : Int) : value x y cert13 = caseI 1 (x+8) 3-1 := by
  simp [cert13,value,term,caseI,inverseI]
  grind

def cert14 : Poly := [(12,0,14680064),(11,0,1221591040),(10,0,46480752640),(9,0,1069266763776),(8,0,16562807504896),(7,0,181983611650048),(6,0,1454294399352832),(5,0,8516396724699136),(4,0,36269849147899904),(3,0,109550743285006336),(2,0,222748123304558592),(1,0,273739694410317824),(0,0,153757384577318911)]
theorem eq14 (x y : Int) : value x y cert14 = caseI 1 (x+8) 4-1 := by
  simp [cert14,value,term,caseI,inverseI]
  grind

def cert15 : Poly := [(13,4,16384),(13,3,262144),(13,2,1474560),(13,1,3276800),(13,0,2048000),(12,4,1490944),(12,3,24281088),(12,2,137953280),(12,1,303923200),(12,0,174080000),(11,4,62480384),(11,3,1035649024),(11,2,5942476800),(11,1,12991283200),(11,0,6800384000),(10,4,1596485632),(10,3,26932191232),(10,2,156051292160),(10,1,338841395200),(10,0,161645056000),(9,4,27749793792),(9,3,476409131008),(9,2,2787189002240),(9,1,6016102092800),(9,0,2608305664000),(8,4,346480124928),(8,3,6053243721728),(8,2,35753216299008),(8,1,76778940033024),(8,0,30169679825920),(7,4,3196991218176),(7,3,56835074049024),(7,2,338870678458368),(7,1,724571498159104),(7,0,257355290881536),(6,4,22071494089984),(6,3,399251919916544),(6,2,2402731194774528),(6,1,5119156926009856),(6,0,1639311757709056),(5,4,114008564600768),(5,3,2098299184662784),(5,2,12744305674005632),(5,1,27074792020679936),(5,0,7798380242037184),(4,4,435163742189056),(4,3,8148366833288704),(4,2,49941300531254784),(4,1,105866465176064512),(4,0,27368518588009472),(3,4,1192981163481216),(3,3,22725386682689536),(3,2,140537055761341696),(3,1,297452400850174976),(3,0,68897007323035264),(2,4,2224370136365568),(2,3,43103720042049536),(2,2,268926871010268160),(2,1,568659320266031104),(2,0,117863675856888320),(1,4,2528229850960832),(1,3,49833615015189248),(1,2,313639675397309056),(1,1,662962056643560192),(1,0,122888072000161728),(0,4,1322947758071040),(0,3,26522377376039936),(0,2,168367811890396672),(0,1,355950990310433792),(0,0,59025223460687103)]
theorem eq15 (x y : Int) : value x y cert15 = -caseI 1 (x+8) (y+5)-1 := by
  simp [cert15,value,term,caseI,inverseI]
  grind

def cert21 : Poly := [(13,0,1536),(12,0,257024),(11,0,14117888),(10,0,411978752),(9,0,7555082240),(8,0,94263694336),(7,0,833734607872),(6,0,5330215306240),(5,0,24730129682944),(4,0,82409730732032),(3,0,191869201297408),(2,0,295543683350528),(1,0,269844676747264),(0,0,110267852783615)]
theorem eq21 (x y : Int) : value x y cert21 = caseI 2 (x+8) 1-1 := by
  simp [cert21,value,term,caseI,inverseI]
  grind

def cert22 : Poly := [(13,0,8192),(12,0,1081344),(11,0,54394880),(10,0,1513914368),(9,0,26929283072),(8,0,328699707392),(7,0,2857998352384),(6,0,18016341950464),(5,0,82593362518016),(4,0,272430396473344),(3,0,628961865433088),(2,0,962654930731008),(1,0,875280350707712),(0,0,356913109794815)]
theorem eq22 (x y : Int) : value x y cert22 = caseI 2 (x+8) 2-1 := by
  simp [cert22,value,term,caseI,inverseI]
  grind

def cert23 : Poly := [(13,0,13824),(12,0,1833984),(11,0,92150784),(10,0,2556288000),(9,0,45270153216),(8,0,549713396736),(7,0,4752054129664),(6,0,29766292026368),(5,0,135522748502528),(4,0,443734679302144),(3,0,1016542930120704),(2,0,1543487127486464),(1,0,1392160567205888),(0,0,563218805293055)]
theorem eq23 (x y : Int) : value x y cert23 = caseI 2 (x+8) 3-1 := by
  simp [cert23,value,term,caseI,inverseI]
  grind

def cert24 : Poly := [(12,0,917504),(11,0,64618496),(10,0,2058223616),(9,0,39170736128),(8,0,495602237440),(7,0,4387217735680),(6,0,27831240884224),(5,0,127327123406848),(4,0,416406681681920),(3,0,948084674658304),(2,0,1424537220546560),(1,0,1266547739852800),(0,0,503303897087999)]
theorem eq24 (x y : Int) : value x y cert24 = caseI 2 (x+8) 4-1 := by
  simp [cert24,value,term,caseI,inverseI]
  grind

def cert25 : Poly := [(13,4,512),(13,3,8192),(13,2,46080),(13,1,102400),(13,0,64000),(12,4,39936),(12,3,665600),(12,2,3829760),(12,1,8345600),(12,0,4224000),(11,4,1420288),(11,3,24664064),(11,2,145121280),(11,1,311552000),(11,0,125056000),(10,4,30473216),(10,3,551544832),(10,2,3317657600),(10,1,7047321600),(10,0,2192512000),(9,4,439771136),(9,3,8298870784),(9,2,51019089920),(9,1,107661158400),(9,0,25330432000),(8,4,4504495104),(8,3,88662038528),(8,2,556922277888),(8,1,1171811149824),(8,0,203444177920),(7,4,33665860608),(7,3,691439306752),(7,2,4436435410944),(7,1,9339055388672),(7,0,1173175688192),(6,4,185754686464),(6,3,3982350972928),(6,2,26092739284992),(6,1,55123132483584),(6,0,4995748600832),(5,4,756138884608),(5,3,16926582884352),(5,2,113218530731008),(5,1,240707220367360),(5,0,16332010229248),(4,4,2241373319168),(4,3,52399716114432),(4,2,357680103931904),(4,1,767190896402432),(4,0,43262453583872),(3,4,4700196966400),(3,3,114756589780992),(3,2,799054274600960),(3,1,1732827905294336),(3,0,95745348849664),(2,4,6600217395200),(2,3,168252682797056),(2,2,1194401713750016),(2,1,2623389529538560),(2,0,166103060643840),(1,4,5560949661696),(1,3,147932427681792),(1,2,1069817346473984),(1,1,2382952117927936),(1,0,188958509621248),(0,4,2122591371264),(0,3,58872754077696),(0,2,433282042036224),(0,1,979490626338816),(0,0,99654849921023)]
theorem eq25 (x y : Int) : value x y cert25 = -caseI 2 (x+8) (y+5)-1 := by
  simp [cert25,value,term,caseI,inverseI]
  grind

theorem low01 (q : Int) (hq : 8 <= q) : 0 < caseI 0 q 1 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert01 (by decide)
  rw [eq01] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low02 (q : Int) (hq : 8 <= q) : 0 < caseI 0 q 2 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert02 (by decide)
  rw [eq02] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem high03 (q j : Int) (hq : 8 <= q) (hj : 3 <= j) : caseI 0 q j < 0 := by
  have h := value_nonnegative (q-8) (j-3) (by omega) (by omega) cert03 (by decide)
  rw [eq03] at h
  have hq' : q-8+8=q := by omega
  have hj' : j-3+3=j := by omega
  rw [hq',hj'] at h
  omega

theorem low11 (q : Int) (hq : 8 <= q) : 0 < caseI 1 q 1 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert11 (by decide)
  rw [eq11] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low12 (q : Int) (hq : 8 <= q) : 0 < caseI 1 q 2 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert12 (by decide)
  rw [eq12] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low13 (q : Int) (hq : 8 <= q) : 0 < caseI 1 q 3 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert13 (by decide)
  rw [eq13] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low14 (q : Int) (hq : 8 <= q) : 0 < caseI 1 q 4 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert14 (by decide)
  rw [eq14] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem high15 (q j : Int) (hq : 8 <= q) (hj : 5 <= j) : caseI 1 q j < 0 := by
  have h := value_nonnegative (q-8) (j-5) (by omega) (by omega) cert15 (by decide)
  rw [eq15] at h
  have hq' : q-8+8=q := by omega
  have hj' : j-5+5=j := by omega
  rw [hq',hj'] at h
  omega

theorem low21 (q : Int) (hq : 8 <= q) : 0 < caseI 2 q 1 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert21 (by decide)
  rw [eq21] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low22 (q : Int) (hq : 8 <= q) : 0 < caseI 2 q 2 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert22 (by decide)
  rw [eq22] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low23 (q : Int) (hq : 8 <= q) : 0 < caseI 2 q 3 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert23 (by decide)
  rw [eq23] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem low24 (q : Int) (hq : 8 <= q) : 0 < caseI 2 q 4 := by
  have h := value_nonnegative (q-8) 0 (by omega) (by omega) cert24 (by decide)
  rw [eq24] at h
  have hq' : q-8+8=q := by omega
  rw [hq'] at h
  omega

theorem high25 (q j : Int) (hq : 8 <= q) (hj : 5 <= j) : caseI 2 q j < 0 := by
  have h := value_nonnegative (q-8) (j-5) (by omega) (by omega) cert25 (by decide)
  rw [eq25] at h
  have hq' : q-8+8=q := by omega
  have hj' : j-5+5=j := by omega
  rw [hq',hj'] at h
  omega

theorem terminalCases (i : Nat) (q j : Int) (hi : i<=2) (hq : 8<=q) (hj : 1<=j) : caseI i q j ≠ 0 := by
  have hi' : i=0 ∨ i=1 ∨ i=2 := by omega
  rcases hi' with rfl|rfl|rfl
  · by_cases h : j>=3
    · have h' := high03 q j hq h; omega
    · have h' : j=1 ∨ j=2 := by omega
      rcases h' with rfl|rfl
      · have h' := low01 q hq; omega
      · have h' := low02 q hq; omega
  · by_cases h : j>=5
    · have h' := high15 q j hq h; omega
    · have h' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
      rcases h' with rfl|rfl|rfl|rfl
      · have h' := low11 q hq; omega
      · have h' := low12 q hq; omega
      · have h' := low13 q hq; omega
      · have h' := low14 q hq; omega
  · by_cases h : j>=5
    · have h' := high25 q j hq h; omega
    · have h' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
      rcases h' with rfl|rfl|rfl|rfl
      · have h' := low21 q hq; omega
      · have h' := low22 q hq; omega
      · have h' := low23 q hq; omega
      · have h' := low24 q hq; omega

theorem noCase0 (q j D c t p : Int) (hq : 8<=q) (hj : 1<=j) (hD : D ≠ 0) (ht : t ≠ 0)
    (ha : 2*D=q*q-2*q-1) (hct : c*4=t*(q+1))
    (hd : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1))
    (hi : rawInverse q j D c t 2 (-4) p = 0) : False := by
  have h1 := scale_digit D j p c t (q+1) 4 ht hct hd
  have h2 := scale_inverse q j D c t (q+1) 4 2 (-4) p ht hct hi
  have h3 := inverse_clear q j 2 D (q+1) 4 2 (-4) p hD h1 h2
  rw [ha] at h3
  exact terminalCases 0 q j (by decide) hq hj h3

theorem noCase1 (q j D c t p : Int) (hq : 8<=q) (hj : 1<=j) (hD : D ≠ 0) (ht : t ≠ 0)
    (ha : 4*D=2*q*q-5*q+1) (hct : c*16=t*(2*q+1))
    (hd : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1))
    (hi : rawInverse q j D c t 1 (-4) p = 0) : False := by
  have h1 := scale_digit D j p c t (2*q+1) 16 ht hct hd
  have h2 := scale_inverse q j D c t (2*q+1) 16 1 (-4) p ht hct hi
  have h3 := inverse_clear q j 4 D (2*q+1) 16 1 (-4) p hD h1 h2
  rw [ha] at h3
  exact terminalCases 1 q j (by decide) hq hj h3

theorem noCase2 (q j D c t p : Int) (hq : 8<=q) (hj : 1<=j) (hD : D ≠ 0) (ht : t ≠ 0)
    (ha : 8*D=q*q-5*q+2) (hct : c*16=t*(q+1))
    (hd : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1))
    (hi : rawInverse q j D c t 2 (-8) p = 0) : False := by
  have h1 := scale_digit D j p c t (q+1) 16 ht hct hd
  have h2 := scale_inverse q j D c t (q+1) 16 2 (-8) p ht hct hi
  have h3 := inverse_clear q j 8 D (q+1) 16 2 (-8) p hD h1 h2
  rw [ha] at h3
  exact terminalCases 2 q j (by decide) hq hj h3

#print axioms noCase0
#print axioms noCase1
#print axioms noCase2
end Near17

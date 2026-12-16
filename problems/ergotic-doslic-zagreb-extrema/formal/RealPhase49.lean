import Std
namespace RealPhase49
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def S : Int := 1208925819614629174706176 -- 2^80

def ceilDiv (n d : Int) : Int := -((-n)/d)
structure Iv where
  lo : Int
  hi : Int
  ok : Bool := true
  deriving Repr

def pt (n : Int) : Iv := ⟨n,n,true⟩
def cn (n : Int) : Iv := pt (n*S)
def frac (n d : Int) : Iv := if d>0 then ⟨n*S/d,ceilDiv (n*S) d,true⟩ else ⟨0,0,false⟩
def add (x y : Iv) : Iv := ⟨x.lo+y.lo,x.hi+y.hi,x.ok && y.ok⟩
def neg (x : Iv) : Iv := ⟨-x.hi,-x.lo,x.ok⟩
def sub (x y : Iv) : Iv := add x (neg y)
def mul (x y : Iv) : Iv :=
  let a:=x.lo*y.lo; let b:=x.lo*y.hi; let c:=x.hi*y.lo; let d:=x.hi*y.hi
  ⟨(min (min a b) (min c d))/S,ceilDiv (max (max a b) (max c d)) S,x.ok && y.ok⟩
def recp (x : Iv) : Iv :=
  if x.lo>0 then ⟨S*S/x.hi,ceilDiv (S*S) x.lo,x.ok⟩
  else if x.hi<0 then neg ⟨S*S/(-x.lo),ceilDiv (S*S) (-x.hi),x.ok⟩
  else ⟨0,0,false⟩
def div (x y : Iv) : Iv := mul x (recp y)
instance : Add Iv := ⟨add⟩
instance : Neg Iv := ⟨neg⟩
instance : Sub Iv := ⟨sub⟩
instance : Mul Iv := ⟨mul⟩
instance : Div Iv := ⟨div⟩
instance : OfNat Iv n := ⟨cn (Int.ofNat n)⟩

def addUnit (x : Iv) : Iv := ⟨x.lo,x.hi+1,x.ok⟩
def logSeries (y : Iv) : Iv :=
  let yy:=y*y
  let (_,t):=(List.range 32).foldl (fun (p,t) k => (p*yy,t+p/cn (2*Int.ofNat k+1))) (y,cn 0)
  let t:=addUnit (2*t)
  ⟨t.lo,t.hi,t.ok && decide (0<=y.lo ∧ y.hi<=ceilDiv S 3)⟩
def log2 : Iv := logSeries (frac 1 3)
def logReduce : Nat → Int → Int → Int → Int × Int × Int × Bool
  | 0, n,d,k => (n,d,k,false)
  | fuel+1,n,d,k => if n<d then logReduce fuel (2*n) d (k-1)
    else if n>=2*d then logReduce fuel n (2*d) (k+1)
    else (n,d,k,true)
def logPoint (n : Int) : Iv :=
  if n<=0 then ⟨0,0,false⟩ else
  let (p,d,k,ok):=logReduce 120 n S 0
  let t:=logSeries (frac (p-d) (p+d))+cn k*log2
  ⟨t.lo,t.hi,t.ok && ok⟩
def ln (x : Iv) : Iv :=
  let l:=logPoint x.lo; let h:=logPoint x.hi
  ⟨l.lo,h.hi,x.ok && l.ok && h.ok⟩

def expReduce : Nat → Int → Int → Nat → Int × Nat × Bool
  | 0, _,d,k => (d,k,false)
  | fuel+1,n,d,k => if 2*n>d then expReduce fuel n (2*d) (k+1) else (d,k,true)
def expPos (n : Int) : Iv :=
  let (d,k,ok):=expReduce 120 n S 0
  let y:=frac n d
  let (_,t):=(List.range 26).foldl (fun (p,t) j => let p':=p*y/cn (Int.ofNat j+1); (p',t+p')) (cn 1,cn 1)
  let t:=(List.range k).foldl (fun z _ => z*z) (addUnit t)
  ⟨t.lo,t.hi,t.ok && ok && decide (n>=0)⟩
def expPoint (n : Int) : Iv := if n<0 then recp (expPos (-n)) else expPos n
def exp (x : Iv) : Iv :=
  let l:=expPoint x.lo; let h:=expPoint x.hi
  ⟨l.lo,h.hi,x.ok && l.ok && h.ok⟩
def power (x a : Iv) : Iv := exp (a*ln x)

def station (a q : Iv) : Iv := (1-1/q)*(power (q+1) a-1)-a
def R (a q u : Iv) : Iv := (a+1)*power (1-u) a/power (q+u) (a-1)+(a-1)*q-(a+1)*u
def D (a q u : Iv) : Iv := (q-u)*power (q+u) a-power (1-u) (a+1)-(a+1)*q+power 2 (-a)
def deriv (a q u : Iv) : Iv :=
  let p:=power (q+1) a
  let qp:=(1-(1-1/q)*p*ln (q+1))/((p-1)/(q*q)+(1-1/q)*a*power (q+1) (a-1))
  let dp:=(q-u)*power (q+u) a*ln (q+u)-power (1-u) (a+1)*ln (1-u)-q-power 2 (-a)*log2
  let dq:=power (q+u) (a-1)*((a+1)*q-(a-1)*u)-(a+1)
  dp+dq*qp

structure Box where
  al : Int
  ah : Int
  ql : Int
  qh : Int
  seed : Int
  deriving Repr

def qCheck (b : Box) : Bool :=
  let l:=station (pt b.ah) (pt b.ql)
  let h:=station (pt b.al) (pt b.qh)
  decide (S<=b.al ∧ b.al<=b.ah ∧ S<=b.ql ∧ b.ql<=b.qh ∧ b.qh<=2*S ∧ 0<b.seed ∧ b.seed<S) &&
  (b.ql==S || (l.ok && decide (l.hi<0))) &&
  (b.qh==2*S || (h.ok && decide (h.lo>0)))
def uBound (a q : Iv) (seed : Int) : Iv :=
  let v:=R a q (pt seed)
  let t:=pt seed+div ⟨min 0 v.lo,max 0 v.hi,v.ok⟩ (a+1)
  ⟨t.lo,t.hi,t.ok && decide (0<t.lo ∧ t.hi<S)⟩
def crit (a q u : Iv) (e : Nat) : Iv :=
  let x:=1/(q+1);let w:=x*(1-u)
  let f2:= -2*(1-power x a)-2*a*(1-2*x)*power x (a-1)-a*(a-1)*(1-x)*power x (a-1)
  let db:=1-(a+1)*power (x/2) a;let dg:=3-(a+1)*power x a-2*power (1-w) a
  let cb:= -(cn (Int.ofNat e))*(a-1)*power (x/2) a
  let cg:= -2+(2+cn (Int.ofNat e))*power (1-w) a+cn (Int.ofNat e)*a*(1-2*x+w)*power (1-w) (a-1)
  let mb:=cb-db*db/(2*f2); let mg:=cg-dg*dg/(2*f2)
  let t:=if e==0 then mg-mb-f2/8 else mg-mb+f2/8
  ⟨t.lo,t.hi,t.ok && decide (f2.hi<0)⟩
def signs (v : Iv) (pos : Bool) : Bool := v.ok && (if pos then decide (v.lo>0) else decide (v.hi<0))
-- kind 0=direct D, 1=derivative, 2=u-1/2, 3/4=critical comparison.
-- For kind 5, use the mean-value enclosure centered at the supplied point box.
def check (b : Box) (kind : Nat) (pos : Bool) (mid : Box) : Bool :=
  let a:Iv:=⟨b.al,b.ah,true⟩;let q:Iv:=⟨b.ql,b.qh,true⟩;let u:=uBound a q b.seed
  qCheck b && u.ok &&
  (if kind==5 then
    let am:=pt mid.al; let qm:Iv:=⟨mid.ql,mid.qh,true⟩; let um:=uBound am qm mid.seed
    qCheck mid && decide (b.al<=mid.al ∧ mid.al==mid.ah ∧ mid.ah<=b.ah) && um.ok &&
      signs (D am qm um+deriv a q u*(a-am)) pos
  else if kind==0 then signs (D a q u) pos
  else if kind==1 then signs (deriv a q u) pos
  else if kind==2 then signs (u-frac 1 2) pos
  else signs (crit a q u (kind-3)) pos)

-- Exact series-tail inequalities; no floating or native-decide axiom.
theorem logTail : 2*9*2^80 < 3^65*65*8 := by decide
theorem expTail : 2*2^80 < 2^27* (List.range 27).foldl (fun x i : Nat => x*(i+1)) 1 := by decide



def endpointBox0 : Box := ⟨2521741888463661122169901,2521741888463661122169902,1857922396443390387940642,1857922396445945678533342,730343533152142482436996⟩
theorem endpoint0 : check endpointBox0 0 false endpointBox0 = true := by decide
#print axioms endpoint0

def endpointBox1 : Box := ⟨2521743097389480736799076,2521743097389480736799077,1857922058366517152050466,1857922058369072442643166,730343645122646126736160⟩
theorem endpoint1 : check endpointBox1 0 true endpointBox1 = true := by decide
#print axioms endpoint1

def endpointBox2 : Box := ⟨2521741888463661122169901,2521743097389480736799077,1857922058366517152050466,1857922396445945678533342,730343589096496435748167⟩
theorem endpoint2 : check endpointBox2 3 false endpointBox2 = true := by decide
#print axioms endpoint2

def endpointBox3 : Box := ⟨2521741888463661122169901,2521743097389480736799077,1857922058366517152050466,1857922396445945678533342,730343589096496435748167⟩
theorem endpoint3 : check endpointBox3 4 true endpointBox3 = true := by decide
#print axioms endpoint3

-- General middle-attachment shifts, treating all degree powers as symbols.
def middleCore (r k m A B C : Int) : Int := (k+m)*(r-k)*(A-B)+(2-m)*k*(A-C)+k*A+2*(if m=0 then C else A)
theorem shiftZero (r k A B C D : Int) : middleCore r (k-1) 1 A B C - middleCore r k 0 A B D = (k-1)*(2*D-C)-k*B := by simp [middleCore]; grind
theorem shiftOne (r k A B C : Int) : middleCore r (k-1) 2 A B B - middleCore r k 1 A B C = k*C-(k+1)*B := by simp [middleCore]; grind
#print axioms shiftZero
#print axioms shiftOne
#print axioms logTail
#print axioms expTail
end RealPhase49

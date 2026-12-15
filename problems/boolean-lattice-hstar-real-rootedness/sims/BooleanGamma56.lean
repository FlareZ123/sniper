import Std

namespace BooleanGamma56

def scaledEval (cs : List Int) (a b : Int) : Int :=
  (cs.reverse.foldl (fun (v, p) c => (v * a + c * p, p * b)) ((0, 1) : Int × Int)).1

def ordered : List (Int × Int) → Bool
  | [] => true
  | [_] => true
  | (a,b) :: (c,d) :: rest => (a*d < c*b) && ordered ((c,d)::rest)

def valid (cs : List Int) (pts : List (Int × Int)) : Bool :=
  (cs.length == pts.length) && cs.all (fun c => c > 0) &&
  pts.all (fun (a,b) => a ≤ 0 && b > 0) && ordered pts &&
  (pts.zipIdx).all (fun ((a,b),i) =>
    scaledEval cs a b * (if (cs.length - 1 - i) % 2 == 0 then 1 else -1) > 0)

def gamma1 : List Int := [1]
def points1 : List (Int × Int) := [(0, 1)]
theorem signs1 : valid gamma1 points1 = true := by decide

def gamma2 : List Int := [1]
def points2 : List (Int × Int) := [(0, 1)]
theorem signs2 : valid gamma2 points2 = true := by decide

def gamma3 : List Int := [1, 7, 4]
def points3 : List (Int × Int) := [(-2, 1), (-1, 1), (0, 1)]
theorem signs3 : valid gamma3 points3 = true := by decide

def gamma4 : List Int := [1, 140, 3546, 24212, 43648, 14400]
def points4 : List (Int × Int) := [(-3, 1), (-2, 1), (-1, 3), (-1, 7), (-1, 21), (0, 1)]
theorem signs4 : valid gamma4 points4 = true := by decide

def gamma5 : List Int := [1, 7522, 7397856, 1788831750, 156536108800, 5959132799632, 108720420259084, 998115863522512, 4680866847265300, 11031089074793340, 12355750082427576, 5829390865696192, 885835268772736, 18428170583040]
def points5 : List (Int × Int) := [(-41, 1), (-40, 1), (-4, 1), (-1, 1), (-1, 2), (-1, 3), (-1, 5), (-1, 9), (-1, 16), (-1, 31), (-1, 66), (-1, 176), (-1, 805), (0, 1)]
theorem signs5 : valid gamma5 points5 = true := by decide

def gamma6 : List Int := [1, 7828232, 2413742645712, 101342989774424850, 856556964648165593100, 2199783617564911478702970, 2254514571903034291630104540, 1097234669443745142014193939480, 284908336316557625366300402631240, 42820494792026186931449512195624020, 3951280097465837713130253399800358870, 233846795802989851886140092072988677000, 9172229714373896356350141758379574327740, 244386181667338882889157044103126805709100, 4504776178771815139400185113405124135363320, 58199500856060096175237965649407080378566840, 531485070983982388918704605665863839045022360, 3445489821848885285464786460170311279417934920, 15859646075349409811630338671436103524325268240, 51626748554576698408612579607033932508100871680, 117816567464461753243985349469871196741750700560, 185808973790062946041968750503595963687408699600, 198214813218770051934558493450370650914215267040, 138633556918956456031716312513969900893536471920, 60744175735558620423953577256466009465474878320, 15571078404070235053212777908539818777407509056, 2092423962076947812514561924090126463260982272, 120924534803758410962716198911279684421194752, 1902053589166979398537100709828879426334720]
def points6 : List (Int × Int) := [(-42, 1), (-41, 1), (-10, 1), (-4, 1), (-2, 1), (-3, 2), (-1, 1), (-2, 3), (-1, 2), (-1, 3), (-1, 4), (-1, 5), (-1, 7), (-1, 9), (-1, 12), (-1, 16), (-1, 22), (-1, 31), (-1, 45), (-1, 69), (-1, 109), (-1, 185), (-1, 345), (-1, 736), (-1, 1905), (-1, 6757), (-1, 37856), (-1, 271556), (0, 1)]
theorem signs6 : valid gamma6 points6 = true := by decide

end BooleanGamma56

#print axioms BooleanGamma56.signs1
#print axioms BooleanGamma56.signs2
#print axioms BooleanGamma56.signs3
#print axioms BooleanGamma56.signs4
#print axioms BooleanGamma56.signs5
#print axioms BooleanGamma56.signs6

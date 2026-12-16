"""One additional exact certificate after excluding unit weight-six normals."""
from DualE56_94 import *
v=np.array([-39,27,101,199,42,-21,-89,1001,1001,58,-793,-255,393,1001,209,-853,-226,718,17,-198,58,304,1001,353,-191,95,55,633,1000],dtype=np.int64)
assert len(v)==29 and v[-1]>=0
e=4;hs=hist(e);tr=good=0
for h in hs:
 d=transform(h)
 if d is None:continue
 tr+=1
 S=(616-33*e-sum(i*(8-i)*h[i] for i in range(7)))//11
 if h[6]>S//2:continue
 good+=1
 C=min(h[6]*h[2],S//2*(h[6]+h[2]))
 b=np.append(pair(h),C)
 mask=np.all(lines<=h,axis=1)&np.all(line_s<=d+min_z,axis=1)&np.all(line_s>=maxpair_z-r-10*d,axis=1)
 assert v@b<0 and np.all(P[mask]@v>=0),(h,S)
assert (len(hs),tr,good)==(5735,4187,16)
print('PASS',e,len(hs),tr,good,'one exact certificate')

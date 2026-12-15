"""Exact rational checks for the Agent 15 uniform d>=256 proof.

No numerical root testing, floating point, or third-party packages.  The
manuscript supplies the analytic arguments; this verifies scalar margins.
"""
from fractions import Fraction as F
from math import prod

def q(x):
    return F(str(x))

def exp_bounds(x):
    """For x>=0 rational, positive Taylor sum plus geometric majorant."""
    x=q(x)
    assert 0 <= x < 128
    term=F(1); total=term
    for k in range(1,257):
        term*=x/k
        total+=term
    tail=term*x/257/(1-x/258)
    return total,total+tail

def exp_lt(x,y):
    assert exp_bounds(x)[1] < q(y), (x,y)

def exp_gt(x,y):
    assert exp_bounds(x)[0] > q(y), (x,y)

def log_gt(x,y):
    x,y=q(x),q(y)
    if y>=0: exp_lt(y,x)
    else: exp_gt(-y,1/x)

def log_lt(x,y):
    x,y=q(x),q(y)
    if y>=0: exp_gt(y,x)
    else: exp_lt(-y,1/x)

def B6(v):
    return prod((v+k)/k for k in range(1,7))

# Seam and two saddle constructions.
assert q('1.5')*F(27,28)**2 > q('1.39')
assert 1/(q('.6875')+F(1,256)) > q('1.44')
exp_gt('1.44',4)
assert (3*F(22,7)/2)**2/(24*q('.8')) < q('1.16')
assert q('1.16') < q('3.14')/2
assert 1-q('1.16')/24 > q('.95')
assert (F(22,7)+q('1.16'))/(24-q('1.16')) < q('.19')
assert (q('3.14')-q('1.16'))/q('1.5') == q('1.32')
assert q('1.5')*(F(27,26)/q('.95'))**2 < q('1.8')
assert 9+(F(22,7)/16)**2 < q('3.007')**2
assert 4+(F(22,7)/16)**2 < q('2.01')**2
Q0=16/q('3.007'); L=1-1/(8*Q0**2)
assert Q0>q('5.32') and L>q('.995')
assert F(2,3)/(L**2*(1-1/(2*Q0*L))) < q('.76')
assert 1-(F(7,12)+1/(8*Q0))/Q0 > q('.885')
assert F(22,7)/q('.885')**2+q('3.007')**3/(4*q('.885')**2*16) < q('4.56') < 3*q('3.14')/2
assert F(7,12)+1/(8*Q0) < q('.607')
assert 2/q('2.01') > q('.995')
assert q('.995')-q('.607')/Q0 > q('.88')
assert F(22,7)/4+q('.024') < q('.81')
assert q('.81')/(q('.88')*Q0) < q('.19')
assert q('3.14')/q('3.007')**2-q('.024') > q('.32')
assert 3/(9+(F(22,7)/16)**2)>q('.33')
assert 1/q('3.007')**2-q('.22')/(q('3.007')*16)-q('.2379')/256 > q('.105')
assert q('1.8')*6*q('.105') > 1
assert q('1.8')*26*(1+F(26,6)) < 256
Q1=16/q('2.01')
assert F(7,12)+1/(8*Q1) < q('.60')
assert Q1-q('.60') > 1/q('.137')
assert 1/q('2.01')-q('.60')/16 > q('.459')
assert 1+q('.60')/Q1 < q('1.076')
assert q('1.076')/q('3.14') < F(1,2)
assert q('2.01')**2/(8*256) < q('.002')
assert 1-F(7,12)*2/16-q('.002')>q('.925')
assert q('3.14')/q('2.01')**2-1/(8*Q1)>q('.76')

# Entropy comparisons.
log_gt(2,'.69'); log_lt(2,'.70'); log_gt(256,'5.54')
log_lt(6,'1.8'); log_lt(26,'3.26'); log_gt(F(26,6),'1.46')
log_lt('1.8','.59'); log_lt('3.6','1.29'); log_lt(70,'4.25')
assert 1-q('.38')**2/2>q('.92')
assert q('.92')*q('.19')*69>q('.17')*70
assert q('.17')*70>q('1.02')*q('4.25')+q('1.29')+q('1.8')
assert q('.17')*70>q('4.25')+q('1.8')
assert (q('.92')*6-q('2.02'))*q('1.46')-q('1.48')*q('1.8')-q('3.31')-F(3,13)+q('.92')*7*F(6,32)>0
assert q('.46')*27-q('1.48')*q('3.26')-q('3.31')-q('.7')>0
assert (q('.92')*6-1)*q('1.46')-q('1.46')*q('1.8')-q('2.72')+q('.92')*7*F(6,32)>0
assert q('.46')*27-q('1.46')*q('3.26')-q('2.72')>0
assert -q('.92')+q('.92')*F(650,1024)+F(26,1024)<0
assert -q('.92')+q('.46')/6+q('.92')*F(650,1024)<0
log_gt(q('.459')*q('.863'),'-.928')
assert (3-q('1.02'))*q('5.54')-q('.93')*6-q('.52')*q('1.8')-q('2.8')+q('.02')*q('.69')>0
assert (3-1)*q('5.54')-q('.93')*6-q('1.5')*q('1.8')-q('2.8')+q('.69')>0
assert B6(q('19.76'))>3*256**2
assert B6(q('12.35'))>60*256
assert B6(F(24))>5*256**2
assert 6*q('.76')*32/(q('.76')*32+6)>4
assert 6*q('.475')*32/(q('.475')*32+6)>2
assert F(6*32,32+6)>4
assert 1-q('1.2')*q('.137')**2/q('.5')>q('.97')**2
assert q('.97')*q('.5')*q('.459')*6>F(4,3)
assert q('.97')*q('.8')*q('.459')*6>F(32,15)
assert F(4,3)**6*256**2/720>60
assert F(32,15)**6*256/720>3

# Gaussian and tail estimates.
assert 6*F(26,32)**2>q('3.8')
assert 1/q('.863')<q('1.16')
assert 1/q('.863')**2<q('1.35')
assert 1-q('.38')**2/2>q('.927')
assert q('.65')**2*q('1.5')/q('.8')**2<1
assert q('.29')**2*6>q('.65')**2
assert q('.459')**2*6/q('1.35')>q('.65')**2
assert q('.28')-q('.28')**3/6>q('.274')
assert (1-q('.56')**2/2)/q('1.58')**2>q('.33')
log_lt(q('.637')/q('1.137'),'-.571')
log_lt(q('.137')/q('.863'),'-1.072')
assert q('.07')/q('1.35')>q('.05')
assert q('1.16')/(3*(1-q('.2')*q('1.16')))<q('.51')
A0=q('972.8')
assert A0>q('31.18')**2
assert 2*q('3.14')>q('2.5')**2
assert q('.51')/(q('2.5')*q('31.18')*q('.36')**2)<q('.051')
assert q('.4635')-q('.102')>q('.36')
assert 1/q('1.04')**2<q('.927')
assert q('1.04')+q('.051')<q('1.1')
L0=q('.2')*q('31.18')
assert L0>q('6.23')
exp_gt(q('.4635')*L0**2,1/(q('.001')*q('2.5')*q('.4635')*L0))
exp_gt(q('.11')*L0**2,q('1.03')/(q('.01')*q('2.5')*q('.11')*L0))
assert q('.055')*q('.04')>F(1,456)
assert q('.04125')-F(1,456)>q('.039')
exp_gt(q('.039')*A0,q('1.03')/(q('.001')*q('2.5')*q('.165')*q('31.18')))
exp_gt(2*q('3.14')*q('1.32')*q('.5'),1+1/q('.03'))
exp_gt(2*q('3.14')*q('1.32')*q('.8'),1+1/q('.002'))
exp_lt(F(1,6),'1.182')
assert q('.182')+q('.002')*q('1.182')<q('.185')
assert q('.041')-F(1,38)>q('.014')
log_lt(2*A0,'7.58')
assert 1+q('7.58')<q('31.18')/2
assert q('.014')*A0>1
exp_gt(q('.014')*A0,A0/(q('4.8')*q('.001')))
log_lt('5.5','1.71')
exp_gt(q('.09')*256,2*256/q('.001'))
assert q('.02')*256>2
exp_gt(q('.2')*q('3.14'),F(3,2))
log_gt(26,'3.2')
assert q('.65')*q('2.4')>q('1.5')
# Arc exponent >=1.3*d or >=.09*d. Bound both relative terms.
exp_gt(q('.09')*256,4/q('.001'))
assert q('.051')+q('.001')+q('.185')*q('1.1')+q('.01')+5*q('.001')<F(1,3)

# Seam phase.
assert 3*F(22,7)/(2*q('1.39'))<q('3.4')
assert q('3.4')**2/(28-q('3.4'))<q('.47')
assert F(22,7)/q('1.39')+q('.47')<q('2.74')
assert q('2.74')**2/(28-q('2.74'))<q('.30')
assert F(22,7)/q('1.39')+q('.30')<q('2.57')
assert q('1.5')*q('2.57')**3/(3*(28-q('2.57')))<q('.335')
assert q('2.57')/(27-q('2.57'))<q('.106')
assert q('.335')+q('.75')*q('.30')**2+2*q('.106')<q('.62')
assert 1-q('.62')**2/2>F(1,3)
assert 1-(F(22,7))**2/(8*256**2)>q('.99')
assert F(7,12)*F(22,7)/(q('.99')*256)<q('.008')
print('PASS: exact rational scalar bounds for uniform d>=256, even t>=6')

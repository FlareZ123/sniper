#!/usr/bin/env python3
"""Exact least gap preperiod Q for every positive integer seed pair f<g.
Standalone evaluator: no recurrence, numerical search, ISL or SymPy required.
Each table row is (parameter guard, integral numerator, positive denominator).
The unbounded table is certified by verify_closed116.py, after derive_prefix116.py.
"""
import re

def row(guard, numerator, denominator=1):return guard,numerator,denominator

VAR={
 'close seeds':[row('1=1','f+1')],
 '3f-1':[row('1=1','2*f+3')],
 'odd center':[row('1=1','h*f+2')],
 'odd center -1':[row('1=1','(h+1)*f+1')],
 'even multiple':[row('h=1','f+1'),row('h=2','2*f+4'),row('3<=h<=4','3*h*f+9'),row('h>=5','4*h*f+h+7')],
 'even+1':[row('h=1','f+1'),row('h=2','2*f+5'),row('h>=3','2*h*f+3*h+4')],
 'positive h1':[row('1=1','f+2')],
 'positive broad':[row('1=1','(h+3)*f+h+x+1')],
 'positive one':[row('1=1','(2*h+2)*f+h+7')],
 'positive two':[row('1=1','(2*h+2)*f+7')],
 'positive h2one':[row('1=1','2*f+2')],
 'positive h2three':[row('1=1','9*f+7')],
 'near-center negative':[
  row('h=1','4*f-2*x+5'),
  row('h=2 and x<=3','9*f+13-2*x'),
  row('h=2 and x>=4','9*f-3*x+17'),
  row('h=3 and x<=3','16*f+26-2*x'),
  row('h>=4 and x=2','2*f*(h**2-1)+5*(h-1)**2'),
  row('h>=4 and x=3','4*f*(h**2-1)+11*h**2-27*h+16',2),
  row('h=3 and x>=4','20*f-4*x+35'),
  row('h>=4 and x>=4','(4*h**2+2*h-2)*f+(h**2-7*h+4)*x+8*h**2+4*h-12',2)],
 'far-negative':[
  row('x=2 and h=1','f+1'),row('x=2 and h=2','2*f+6'),
  row('x=2 and h=3','3*f+8'),row('x=2 and h=4','8*f+19'),
  row('x=2 and h>=5 and h%2=0','(4*f+9)*h*(h-2)-4',4),
  row('x=2 and h>=5 and h%2=1','(4*f+9)*h*(h-2)-3',4),
  row('x>=3 and h=1','2*f+x+6'),row('x>=3 and h=2','6*f+3*x+13'),
  row('x=3 and h=3','12*f+40'),row('x=3 and h>=4','2*f*h*(h-1)+5*h**2-7'),
  row('x=4 and h=3','12*f+45'),row('x=4 and h>=4','4*f*h*(h-1)+11*h**2+h-10',2),
  row('x>=5 and h=3','15*f+6*x+35'),
  row('x>=5 and h>=4','(4*h**2-2*h)*f+h*(h+1)*(x+7)-12',2)],
 'odd-boundary':[
  row('h=1','9*f+15',2),
  row('h=2 and f=5','71'),row('h=2 and f=7','93'),row('h=2 and f>=9','21*f+41',2),
  row('h=3 and f=5','127'),row('h=3 and f=7','166'),row('h=3 and f>=9','18*f+41'),
  row('h>=4 and f=5','15*h**2-2*h-4'),
  row('h>=4 and f=7','39*h**2-3*h-16',2),
  row('h>=4 and f=9','24*h**2-3*h-8'),
  row('h>=4 and f>=11','(9*h**2-3*h)*f+15*h**2+15*h-32',4)],
 'f3 midpoint':[row('h=1','9'),row('h=2','26'),row('h>=3','21*h**2-15*h-6',2)],
}

# (f, y) -> (minimum h, slope, intercept) for g=2hf+y.
FIXED_Q={
 (1,0):(4,1,3), (2,0):(4,5,6), (2,1):(2,2,3),
 (2,2):(2,2,4), (2,3):(3,5,11), (3,0):(5,10,9),
 (3,1):(3,9,5), (3,3):(2,3,2), (3,4):(3,7,13),
 (3,5):(2,6,13), (4,0):(6,32,8),
}
FINITE_Q={
 (1,2):2,(1,4):4,(1,6):5,(2,4):2,(2,5):5,(2,6):6,(2,7):4,
 (2,8):5,(2,11):6,(2,12):7,(3,6):4,(3,7):4,(3,9):5,
 (3,10):5,(3,11):5,(3,12):19,(3,13):23,(3,16):8,(3,18):36,
 (3,24):81,(4,8):5,(4,9):5,(4,16):12,(4,24):116,(4,32):112,(4,40):193,
}

def key(name):return ' '.join(name.split()[:2]) if name.startswith('positive ') else name

# Only fixed internal table expressions are compiled; never user input.
def compile_guard(s):return compile(re.sub(r'(?<![<>!=])=(?!=)','==',s),'<guard>','eval')
COMPILED={n:[(compile_guard(c),compile(p,'<integer numerator>','eval'),d) for c,p,d in rows] for n,rows in VAR.items()}
def variable_q(name,h,f,x):
    env={'h':h,'f':f,'x':x};glob={'__builtins__':{}}
    hits=[(eval(p,glob,env),d) for c,p,d in COMPILED[key(name)] if eval(c,glob,env)]
    if len(hits)!=1:raise ArithmeticError(('nonunique table branch',name,h,f,x,hits))
    a,b=hits[0];q,r=divmod(a,b)
    if r or q<0:raise ArithmeticError(('nonintegral count',a,b))
    return q

def sector(f,g):
    """Explicit domain dispatcher; special fixed/finite cases handled first."""
    if g<2*f:return 'close seeds',0,g-f
    h,y=divmod(g,2*f)
    if f==3 and y==2:return 'f3 midpoint',h,2
    if y==0:return 'even multiple',h,0
    if y==1:return 'even+1',h,1
    if y==f:return 'odd center',h,0
    if y==f-1:return ('3f-1' if h==1 else 'odd center -1'),h,1
    if y<f:
        if 2*y<=f:return 'far-negative',h,y
        if 2*y==f+1:return 'odd-boundary',h,y
        return 'near-center negative',h,f-y
    x=y-f
    if h==1:return 'positive h1',h,x
    if x==1:return ('positive h2one' if h==2 else 'positive one'),h,x
    if x==2:return 'positive two',h,x
    if h==2 and x==3:return 'positive h2three',h,x
    return 'positive broad',h,x

def preperiod(f,g):
    if not isinstance(f,int) or not isinstance(g,int) or not 1<=f<g:raise ValueError('require positive integers f<g')
    if f==1 and g%2:return 0 if g==3 else 1
    if (f,g) in FINITE_Q:return FINITE_Q[f,g]
    h,y=divmod(g,2*f)
    if (f,y) in FIXED_Q:
        H,a,b=FIXED_Q[f,y]
        if h>=H:return a*h+b
    n,h,x=sector(f,g)
    return variable_q(n,h,f,x)

if __name__=='__main__':
    import sys
    if len(sys.argv)!=3:raise SystemExit('usage: closed_preperiod116.py f g')
    print(preperiod(int(sys.argv[1]),int(sys.argv[2])))

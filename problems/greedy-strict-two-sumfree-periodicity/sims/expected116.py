"""Closed forms for A116's exact stabilizers and last mismatches.
Variable-sector entries (condition, block j, raw column Q, raw digit V).
The numerical last mismatch is j*m0 + Q*f + V, with m0 the A60 block.
All identities are checked on their *unbounded* domains by periods116.py.
"""
def last_rows(name):
    def row(c,j,q,v):return c,str(j),str(q),str(v)
    if name.startswith('positive h1 '):return [row('1=1',0,5,'x')]
    if name.startswith('positive broad '):return [row('1=1',1,'2*h+5','2*x-1')]
    if name.startswith('positive one ') or name.startswith('positive two '):return [row('1=1',2,3,'x')]
    if name.startswith('positive h2one '):return [row('1=1',0,9,1)]
    if name.startswith('positive h2three '):return [row('1=1',3,3,3)]
    if name=='near-center negative':return [
        row('h<=2 or (h=3 and x<=3)','h','6*h','2*f-3*x-1'),
        row('h>=4 and x<=3','2*h-3','4*h+4','2*f-3*x-1'),
        row('h>=3 and x>=4','2*h-2','4*h+2','2*f-2*x-5')]
    if name=='far-negative':return [
        row('x=2 and h=1',0,3,1),row('x=2 and h=2',1,0,'f-1'),
        row('x=2 and h=3',1,2,'f-1'),row('x=2 and h=4',2,4,'f-1'),
        row('x=2 and h>=6 and h%2=0','h-2','2*h-6','f-1'),
        row('x=2 and h>=5 and h%2=1','h-2','2*h-8','f-1'),
        row('x>=3 and h=1',2,0,'f+1-x'),
        row('3<=x<=5 and h=2',3,2,'f+1-x'),
        row('x=3 and h=3',4,4,'f-2'),
        row('x=3 and h>=4','2*h-2','2*h-4','f-2'),
        row('x=4 and h>=3','2*h-2','2*h-2','f-3'),
        row('x>=5 and h>=2 and x>=8-h','2*h-1','2*h-2','f-4')]
    if name=='odd-boundary':return [
        row('h<=3','h+2','2*h','x'),
        row('h>=4 and f<=9','2*h-1','2*h-2','x'),
        row('h>=4 and f>=11','2*h-1','2*h-2','f-4')]
    if name=='even multiple':return [row('h=1',0,2,'f-1'),row('h=2',1,0,'f-1'),row('3<=h<=4',3,4,'f-3'),row('h>=5',4,4,'f-3')]
    if name=='even+1':return [row('h=1',0,3,0),row('h=2',1,0,'f-1'),row('h>=3',2,'2*h-2','f-2')]
    if name=='close seeds':return [row('1=1',0,2,'x-1')]
    if name=='3f-1':return [row('1=1',1,0,'f-1')]
    if name=='odd center':return [row('1=1',0,'4*h+1',0)]
    if name=='odd center -1':return [row('1=1',0,'4*h+1','f-2')]
    if name=='f3 midpoint':return [row('h=1',1,2,2),row('h=2',2,6,2),row('h>=3','2*h-2','6*h-8',2)]
    raise ValueError(name)

# Fixed first seed: (block j, numerical residue V, p slope, p intercept).
FIXED={
    'f1 even':(0,'4*h+3',2,3), 'f2 g0':(2,'9',3,0),
    'f2 g1':(0,'8*h+2',4,1), 'f2 g2':(0,'8*h+6',4,3),
    'f2 g3':(2,'7',3,3), 'f3 g0':(2,'12*h+6',4,4),
    'f3 g1':(1,'18*h-6',6,3), 'f3 g3':(0,'12*h+3',5,3),
    'f3 g4':(2,'10',4,4), 'f3 g5':(2,'11',3,5),
    'f4 g0':(5,'16*h-40',6,5)}

def gap_period(name,h,f,x):
    if name.startswith('positive h1 '):return 2*f+2
    if name.startswith('positive broad '):return (h+1)*(f-1)+3
    if name.startswith('positive '):return (h+1)*f-(h-1)*x+2*h
    if name=='near-center negative':return (h+1)*f+(h-1)*x+2*h
    if name=='far-negative':return h*(f+x+1)
    if name in ('odd-boundary','f3 midpoint'):return x
    if name=='even multiple':return h*(f+1)
    if name=='even+1':return h*(f+2)
    if name=='close seeds':return f
    if name=='3f-1':return 2*f+2
    if name=='odd center':return (h+1)*f+2*h
    if name=='odd center -1':return (h+1)*f+2*h-1
    if name in FIXED:
        _,_,a,b=FIXED[name];return a*h+b
    raise ValueError(name)

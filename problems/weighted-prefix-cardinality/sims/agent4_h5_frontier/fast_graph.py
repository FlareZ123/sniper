import ctypes as C
from pathlib import Path
import numpy as np
from base_census import enc
from markov_returns import row_functional
L=C.CDLL(str(Path(__file__).with_name('phase_graph.so')))
P=C.POINTER(C.c_int);Q=C.POINTER(C.c_uint8)
L.phase_graph.argtypes=[C.c_int,C.c_int,P,C.c_int,P,Q];L.phase_graph.restype=C.c_int
L.phase_valid.argtypes=[C.c_int,C.c_int,P];L.phase_valid.restype=C.c_int

def dec(i):return bin(i)[3:].translate(str.maketrans('01','ab'))
def graph(F,S):
    F=np.array(list(map(enc,F)),dtype=np.int32);cap=2048;ids=np.empty(cap,dtype=np.int32);bad=np.empty(cap*cap,dtype=np.uint8)
    n=L.phase_graph(S,len(F),F.ctypes.data_as(P),cap,ids.ctypes.data_as(P),bad.ctypes.data_as(Q))
    if n==-1:return None,None
    assert n>=0,n
    V=[dec(int(i)) for i in ids[:n]];A=bad[:n*n].reshape((n,n));return V,[int.from_bytes(np.packbits(a,bitorder='little').tobytes(),'little') for a in A]

def valid(W,S):
    F=np.array(list(map(enc,W)),dtype=np.int32);x=L.phase_valid(S,len(F),F.ctypes.data_as(P));assert x>=0,x;return bool(x)

def selftest():
    import itertools,random,time
    random.seed(42022320);k=0
    for s in (3,4,5):
        W=[''.join(x) for a in range(2,6+s) for x in itertools.product('ab',repeat=a) if 1<=x.count('a')<=5 and 1<=x.count('b')<=s]
        for _ in range(2000):
            v=random.sample(W,random.randrange(1,12));assert valid(v,s)==row_functional(v),(s,v)
        for _ in range(5):
            F=[]
            for w in random.sample([w for w in W if w.count('b')==1],8):
                if (w.count('a')>3 or all(v.count('a')!=w.count('a') for v in F)) and row_functional(F+[w]):F.append(w)
            V,A=graph(F,s);assert V is not None
            ref={w for w in W if w.count('b')>=2 and row_functional(F+[w])};assert set(V)==ref
            for i,j in [random.sample(range(len(V)),2) for _ in range(500)]:
                x,y=V[i],V[j];typ=lambda w:(w.count('a'),w.count('b'));b=(typ(x)==typ(y) and typ(x)[0]<=3) or not row_functional(F+[x,y]);assert b==bool(A[i]>>j&1);k+=1
    print('PASS 6000 graph checks and',k,'pair comparisons')
if __name__=='__main__':selftest()

L.phase_state_count.argtypes=[C.c_int];L.phase_state_count.restype=C.c_int
L.phase_states.argtypes=[C.c_int,C.c_int,P];L.phase_states.restype=C.c_int
L.phase_guarded.argtypes=[C.c_int,C.c_int,P,C.c_int,P,C.c_int,P,C.c_int,P,P,Q,Q,Q];L.phase_guarded.restype=C.c_int

def states(S):
    n=L.phase_state_count(S);assert n>0;a=np.zeros((n,7),dtype=np.int32);m=L.phase_states(S,n,a.ctypes.data_as(P));assert m==n
    return [()]+[(int(d),tuple(map(int,g[:k])),int(r)) for d,r,k,*g in a[1:]]

def guarded(F,V,S,Y=(),Z=(0,)):
    A=np.array(list(map(enc,F)),dtype=np.int32);B=np.array(list(map(enc,V)),dtype=np.int32);Y=np.array(Y,dtype=np.int32);Z=np.array(Z,dtype=np.int32)
    cap=len(V);m=L.phase_state_count(S);ids=np.empty(cap,dtype=np.int32);bad=np.empty(cap*cap,dtype=np.uint8);reach=np.empty((cap,m),dtype=np.uint8);kill=np.empty((cap,m),dtype=np.uint8)
    n=L.phase_guarded(S,len(A),A.ctypes.data_as(P),len(B),B.ctypes.data_as(P),len(Y),Y.ctypes.data_as(P),len(Z),Z.ctypes.data_as(P),ids.ctypes.data_as(P),bad.ctypes.data_as(Q),reach.ctypes.data_as(Q),kill.ctypes.data_as(Q))
    if n==-1:return None
    assert n>=0,n
    V=[dec(int(i)) for i in ids[:n]];A=bad[:n*n].reshape((n,n));return V,[int.from_bytes(np.packbits(a,bitorder='little').tobytes(),'little') for a in A],reach[:n],kill[:n]

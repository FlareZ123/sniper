#!/usr/bin/env python3
"""Independent exact checks for the Wormald bridge-tree profile certificates."""
def terminal_profile(n, edges, word, port):
    data = {}
    for colour in "01":
        adj = [[] for _ in range(n)]; degree = [0] * n
        for (u,v), bit in zip(edges,word):
            if bit == colour:
                adj[u].append(v); adj[v].append(u); degree[u]+=1; degree[v]+=1
        assert max(degree) <= 2
        seen=set(); components=[]
        for start in range(n):
            if start in seen: continue
            queue=[start]; seen.add(start); vertices=[]
            while queue:
                x=queue.pop(); vertices.append(x)
                for y in adj[x]:
                    if y not in seen: seen.add(y); queue.append(y)
            assert sum(degree[x] for x in vertices)//2 == len(vertices)-1
            components.append(vertices)
        data[colour]=(degree,components)
    rd,rc=data["0"]; bd,bc=data["1"]
    assert all(rd[v]>0 and bd[v]>0 for v in range(n) if v!=port)
    assert (rd[port],bd[port]) in ((0,2),(1,1))
    red_open=next(c for c in rc if port in c); p=len(red_open)
    others=[len(c) for c in rc if c is not red_open]+[len(c) for c in bc]
    assert 1<=p<=6 and all(2<=z<=6 for z in others)
    d=tuple(sum(len(c)==z for c in rc if c is not red_open)-sum(len(c)==z for c in bc) for z in range(2,7))
    return p,d

K4=[(0,2),(0,3),(1,2),(1,3),(2,3),(0,4),(1,4)]
K4_WORDS=[(1,(0,0,1,-1,0),"0001111"),(2,(0,1,0,-1,0),"0111010"),(3,(1,0,0,-1,0),"0110101"),(5,(-1,-1,0,0,0),"0001110")]
K33=[(0,4),(0,5),(0,6),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(3,6)]
PRISM_TRIANGLE=[(0,2),(0,3),(0,6),(1,2),(1,4),(1,6),(2,5),(3,4),(3,5),(4,5)]
PRISM_RUNG=[(0,1),(0,2),(0,6),(1,2),(1,4),(2,5),(3,4),(3,5),(3,6),(4,5)]
Q_WORDS=[
(1,(0,-1,-1,0,1),("0010110101","0110011001","1010010011")),
(2,(-1,0,0,0,0),("1100100011","1101010001","1100100011")),
(2,(0,-1,-1,1,0),("1101000101","1100110010","1100100110")),
(3,(-1,0,1,-1,0),("1011000110","0111000101","1001010011"))]
for p,d,w in K4_WORDS: assert terminal_profile(5,K4,w,4)==(p,d)
for p,d,words in Q_WORDS:
    for edges,w in zip((K33,PRISM_TRIANGLE,PRISM_RUNG),words):
        assert terminal_profile(7,edges,w,6)==(p,d)
print("terminal witnesses: 4 K4 + 12 seven-vertex colourings PASS")

def basis(order):
    assert 2<=order<=6
    return tuple(int(i==order) for i in range(2,7))
def join(x,y):
    p,d=x; q,f=y; out=[]
    if p+1<=6 and q+1<=6:
        out += [(p+1,tuple(d[i]-f[i]-basis(q+1)[i] for i in range(5)),"R"),
                 (q+1,tuple(f[i]-d[i]-basis(p+1)[i] for i in range(5)),"B")]
    if p+q+1<=6: out.append((1,tuple(-d[i]-f[i]-basis(p+q+1)[i] for i in range(5)),"X"))
    return out
def verify_closure(profiles,parent):
    for a in profiles:
        for b in profiles:
            generated={z[:2] for x in profiles[a] for y in profiles[b] for z in join(x,y)}
            assert set(profiles[parent(a,b)])<=generated,(a,b)
def verify_rows(profiles,parent,rows):
    for (a,b),(target,sequence) in rows.items():
        assert target==parent(a,b),(a,b,target,parent(a,b))
        outputs=[]
        for token in sequence.split():
            i,j,op=int(token[0])-1,int(token[1])-1,token[2]
            matches=[z for z in join(profiles[a][i],profiles[b][j]) if z[2]==op]
            assert matches,(a,b,token)
            outputs.append(matches[0][:2])
        assert outputs==profiles[target],(a,b,outputs,profiles[target])

MIXED={
"L":[(1,(0,0,1,-1,0)),(2,(0,1,0,-1,0)),(3,(1,0,0,-1,0)),(5,(-1,-1,0,0,0))],
"Q":[(1,(0,-1,-1,0,1)),(2,(-1,0,0,0,0)),(2,(0,-1,-1,1,0)),(3,(-1,0,1,-1,0))],
"A":[(1,(-1,0,-1,1,0)),(2,(-1,0,0,0,0)),(2,(1,1,1,-1,-1)),(3,(0,-1,0,0,0))],
"C":[(1,(0,0,1,-1,0)),(2,(1,0,-1,0,0)),(3,(-2,0,-1,1,0))],
"D":[(1,(2,0,0,-1,0)),(2,(-1,0,0,0,0)),(2,(1,-2,-1,0,1)),(3,(0,0,-2,1,0))],
"E":[(1,(0,0,1,-1,0)),(1,(1,0,-2,1,0)),(2,(0,0,2,-2,0)),(3,(-2,0,-1,1,0))],
"O":[(1,(-1,0,-1,1,0)),(1,(2,0,0,-1,0)),(2,(-1,0,0,0,0))]}
RES={"L":1,"C":1,"E":1,"Q":3,"A":3,"D":3,"O":3}
def mixed_parent(a,b):
    if (a,b)==("L","L"): return "A"
    if (a,b) in (("L","Q"),("Q","L")): return "C"
    if (a,b)==("Q","Q"): return "D"
    return "E" if (1+RES[a]+RES[b])%4==1 else "O"
MIXED_ROWS={
("L","L"):("A","13X 11R 14R 22R"),("L","Q"):("C","23X 14R 12B"),
("L","A"):("E","31X 12X 11R 12B"),("L","C"):("O","12X 13X 11R"),
("L","D"):("E","14X 12X 14R 12B"),("L","E"):("O","31X 14X 11R"),
("L","O"):("E","31X 13X 11R 13B"),("Q","Q"):("D","22X 11R 12R 24R"),
("Q","A"):("O","13X 21X 31B"),("Q","C"):("E","22X 21X 31B 21R"),
("Q","D"):("O","21X 22X 13R"),("Q","E"):("E","22X 21X 31B 21R"),
("Q","O"):("O","22X 21X 31B"),("A","A"):("O","34X 12X 11R"),
("A","C"):("E","12X 21X 11B 21R"),("A","D"):("O","21X 12X 14R"),
("A","E"):("E","22X 13X 11B 21R"),("A","O"):("O","22X 13X 11R"),
("C","C"):("O","12X 13X 11R"),("C","D"):("E","14X 12X 14R 12B"),
("C","E"):("O","21X 14X 11R"),("C","O"):("E","21X 13X 11R 13B"),
("D","D"):("O","12X 22X 11R"),("D","E"):("E","14X 21X 12R 21R"),
("D","O"):("O","13X 21X 12R"),("E","E"):("O","23X 14X 11R"),
("E","O"):("E","23X 13X 11R 13B"),("O","O"):("O","23X 13X 11R")}
verify_closure(MIXED,mixed_parent)
verify_rows(MIXED,mixed_parent,MIXED_ROWS)
neutral=(2,(-1,0,0,0,0))
assert all(neutral in MIXED[k] for k in ("Q","A","D","O"))
print("mixed theorem: 49 ordered closures + 28 witness rows + neutral PASS")

K4_ONLY={
"L":[(1,(0,0,1,-1,0)),(2,(0,1,0,-1,0)),(3,(1,0,0,-1,0)),(5,(-1,-1,0,0,0))],
"C":[(1,(-1,0,-1,1,0)),(2,(-1,0,0,0,0)),(2,(1,1,1,-1,-1)),(3,(0,-1,0,0,0))],
"E":[(1,(0,0,1,-1,0)),(2,(0,1,0,-1,0)),(3,(1,0,0,-1,0)),(4,(-1,-1,-1,1,0)),(4,(1,1,-1,-1,0))],
"O":[(1,(-1,0,-1,1,0)),(1,(1,1,0,0,-1)),(2,(-1,0,0,0,0)),(3,(0,-1,0,0,0)),(4,(0,-1,1,-1,0))]}
def k4_parent(a,b):
    if (a,b)==("L","L"): return "C"
    return "O" if (a in "LE")== (b in "LE") else "E"
K4_ROWS={
("L","L"):("C","13X 11R 14R 22R"),("L","C"):("E","31X 14R 22R 14B 34R"),
("L","O"):("E","31X 14R 23R 14B 34R"),("E","C"):("E","31X 14R 22R 14B 34R"),
("E","O"):("E","31X 14R 23R 14B 34R"),("L","E"):("O","13X 14X 11R 22R 35R"),
("E","E"):("O","13X 14X 11R 22R 35R"),("C","C"):("O","34X 24X 11R 22R 14B"),
("C","O"):("O","34X 15X 11R 23R 14B"),("O","O"):("O","25X 15X 11R 33R 14B")}
verify_closure(K4_ONLY,k4_parent)
verify_rows(K4_ONLY,k4_parent,K4_ROWS)
assert neutral in K4_ONLY["C"] and neutral in K4_ONLY["O"]
print("K4-only theorem: 16 ordered closures + 10 witness rows + neutral PASS")

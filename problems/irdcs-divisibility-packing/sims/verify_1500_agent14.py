#!/usr/bin/env python3
"""Positive certificate: a five-divisible IRDCS on [1,1500]. Standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd

N, Q = 1500, 5
# Each string describes one reduced lane of length 300 as d:a pairs.
LANES = (
    "2:1 4:4 8:6 16:10 64:50 80:66 112:82 144:130 160:2 176:34 192:98 240:18",
    "3:1 6:3 9:2 12:12 18:14 24:6 27:8 36:5 48:42 54:26 72:59 81:71 108:53 111:95 117:98 125:114 133:125 135:44 139:23 149:18 180:107 193:17 194:66",
    "5:3 10:5 15:6 20:10 30:19 40:14 45:11 50:27 55:52 60:2 65:7 70:47 75:44 78:76 86:80 88:61 90:67 91:69 92:60 94:46 96:20 97:32 100:64 102:82 104:102 105:92 113:34 114:106 115:89 116:84 118:26 120:99 121:40 122:57 124:100 127:114 128:121 129:22 130:42 132:124 134:132 137:59 142:142 143:16 147:74 152:29 156:131 159:120 161:136 162:112 163:4 164:12 168:24 169:71 170:41 171:9 178:31 183:39 184:87 188:1 190:17 196:104 199:97 201:91 202:37 213:86",
    "7:5 14:2 21:10 28:15 35:11 42:24 51:42 53:37 56:41 57:20 58:49 59:53 61:17 62:39 63:28 66:8 67:51 68:38 71:34 73:56 74:13 76:45 77:6 79:69 82:80 83:9 84:48 85:62 87:59 89:60 93:32 95:63 98:35 99:65 101:22 103:64 106:76 107:98 109:104 110:25 119:95 123:84 126:102 131:88 138:50 140:137 141:27 145:141 146:120 148:21 150:29 151:109 153:126 154:130 155:55 157:36 158:111 165:7 166:23 167:14 172:122 173:4 174:85 177:113 179:119 181:70 185:18 187:3 198:57 203:1 207:67 214:79",
    "1:1",
)
def make_rows():
    for r, lane in enumerate(LANES, 1):
        for item in lane.split():
            d, a = map(int, item.split(":"))
            yield Q*d, Q*(a-1)+r

def verify(n=N, verbose=True):
    rows = list(make_rows())
    assert len(rows)==174
    assert len({d for d,a in rows})==len(rows)
    count = 0
    sizes = Counter()
    lane_counts = Counter()
    occ = [0]*(n+1)
    for d,a in rows:
        assert d>1 and d%Q==0 and 1<=a<=d
        k=(n-a)//d+1
        assert k>=2
        sizes[k]+=1
        lane_counts[(a-1)%Q+1]+=k
        count+=k
        for x in range(a,n+1,d):
            occ[x]+=1
    assert count==n and occ[1:]==[1]*n
    # Independent CRT check: intersections in the entire integer lattice
    # either are incompatible or have least positive point beyond n.
    for (d,a),(e,b) in combinations(rows,2):
        g=gcd(d,e)
        if (b-a)%g: continue
        h=e//g
        j=0 if h==1 else ((b-a)//g*pow(d//g,-1,h))%h
        period=d*h
        least=(a+d*j-1)%period+1
        assert least>n, (d,a,e,b,least)
    heft=sum(Fraction(1,d) for d,a in rows)
    if verbose:
        print("PASS",n,"points;",len(rows),"classes;", "modulus range",min(d for d,a in rows),max(d for d,a in rows))
        print("lane sizes",dict(sorted(lane_counts.items())))
        print("hit-count histogram",dict(sorted(sizes.items())))
        print("heft",float(heft))
    return rows

if __name__=="__main__":
    verify()

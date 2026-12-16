#!/usr/bin/env python3
"""Generate the four-unit C=8 one-restoration projector from the pinned C=9 source."""
import hashlib
from pathlib import Path
p=Path(__file__).resolve().with_name("c9_one_restoration_agent3.cpp")
s=p.read_text()
assert hashlib.sha1(("blob "+str(len(s.encode()))+"\0").encode()+s.encode()).hexdigest()=="356aa12aa74d9f941b58ded0f88f1889ffca0288"
changes=[
("if(z||a.u[0]<=2)","if(z||a.u[0]<=3)"),
("localgraphs[4]","localgraphs[5]"),
("abs(w)<=3","abs(w)<=4"),
("cost+abs(a[2])>3","cost+abs(a[2])>4"),
("if(lower>3)","if(lower>4)"),
("A+B<=3","A+B<=4"),
("B+d>3","B+d>4"),
("assert(labels.size()>=5&&labels.size()<=11);","if(labels.size()>N)return;assert(labels.size()>=4);"),
("pp-5+(rc==0)+sigma>3","pp-5+(rc==0)+sigma>4"),
("suffix[0]>3","suffix[0]>4"),
("a.cost+suffix[z+1]<=3","a.cost+suffix[z+1]<=4"),
("if(c==9)testprofile()","if(c==8)testprofile()"),
("suffixmin[z]>9||c+suffixmax[z]<9","suffixmin[z]>8||c+suffixmax[z]<8"),
("suffixmin[0]>9||suffixmax[0]<9","suffixmin[0]>8||suffixmax[0]<8"),
("if(maxNo<9)","if(maxNo<8)"),
("if(mx<9)","if(mx<8)"),
]
for a,b in changes:
    assert s.count(a)==1,a
    s=s.replace(a,b)
print(s,end="")

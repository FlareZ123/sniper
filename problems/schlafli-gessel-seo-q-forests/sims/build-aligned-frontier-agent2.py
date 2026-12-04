#!/usr/bin/env python3
"""Use a positive rational coordinate scale and TN8 permanent witnesses."""
from pathlib import Path
import hashlib,sys
assert len(sys.argv)==3
src=Path(sys.argv[1]).read_bytes()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='72dbcd48bd5ce0f4ced92895eb139a4f9fb7a7cc'
s=src.decode()
anchor='using IM=vector<vector<I>>; using DM=vector<vector<double>>;'
assert s.count(anchor)==1
s=s.replace(anchor,'''// F is positive on 1/2<=p<=3/4, 0<=R<=2. The numerical fit only chose
// this coordinate change; the certificate requires no accuracy of the fit.
template<class A>A frontier_scale(A p,A R){A t=3-4*p;return (10234+13662*R+(4028-450*R)*R*R+t*(10946+13106*R+1194*R*R)+t*t*(2656+1212*R)+224*t*t*t)/A(4096);}
'''+anchor)
old='regime==0?64*w:(12+15*R)*w'
assert s.count(old)==2
s=s.replace(old,'frontier_scale(p,R)*w')
old='(regime==0?64:12+15*R)*w'
assert s.count(old)==1
s=s.replace(old,'frontier_scale(p,R)*w')
old='if(b.x[2].l>=.25&&finite_negative(b,4,true))return 2;if(b.x[2].h>=.25&&finite_negative(b,9,false))return 2;'
assert s.count(old)==1
s=s.replace(old,'if(b.x[2].l>=1&&finite_negative(b,8,true))return 2;if(b.x[2].h>=.875&&finite_negative(b,9,false))return 2;')
old='int mode=regime==0?3:b.x[2].h<=.375?0:b.x[2].l>=.125?2:1;'
assert s.count(old)==1
s=s.replace(old,'int mode=b.x[2].h<=.125?0:b.x[2].l>=.0625?2:1;')
old='assert(argc==7||argc==8);'
assert s.count(old)==1
s=s.replace(old,'assert(argc==7||argc==8||argc==9);')
a=s.index('assert(b.x[0].l>=.0078125');b=s.index('vector<Box>todo{b};',a)
s=s[:a]+'''assert(b.x[0].l>=.5&&b.x[0].h<=.75&&b.x[1].l>=0&&b.x[1].h<=2&&b.x[2].l>=0&&b.x[2].h<=1.125);
 if(b.x[1].l>=1)regime=3;else{assert(b.x[1].h<=1);regime=2;}bool cutoff_only=argc==9;if(cutoff_only)assert(b.x[2].l==1.125&&b.x[2].h==1.125);
 '''+s[b:]
old='long limit=argc==8?atol(argv[7]):0;'
assert s.count(old)==1
s=s.replace(old,'long limit=argc>=8?atol(argv[7]):0;')
old='int c=classify(b);++tries;'
assert s.count(old)==1
s=s.replace(old,'int c=cutoff_only?(finite_negative(b,8,false)?2:0):classify(b);++tries;')
Path(sys.argv[2]).write_text(s)

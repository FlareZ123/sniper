import sys
from three_sector_cert_agent60 import *
name,dom,mq,mr,hq,hr,rows=next(c for c in cases() if c[0]=='odd plus two')
dom='s>=6 and 2*g>=s+4 and 1<=s-g and x=2 and k=0'
for a in range(14):
 if len(sys.argv)>1 and a!=int(sys.argv[1]):continue
 d=AND(dom,f'0<=({mr})-{a}*s<s')
 q=read([d]);e=lib.isl_set_is_empty(q);free(q)
 if e==1:continue
 assert e==0
 certify('extended odd plus two carry '+str(a),d,(mq[0],mq[1]+a),f'({mr})-{a}*s',hq,hr,rows)
lib.isl_ctx_free(ctx)

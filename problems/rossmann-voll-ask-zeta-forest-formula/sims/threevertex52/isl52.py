import ctypes as C,json,sys,time
P=C.c_void_p;I=C.c_int;S=C.c_char_p
from ctypes.util import find_library
lib=C.CDLL(find_library('isl') or 'libisl.so.23')
def bind(name,ret,*args):
 f=getattr(lib,'isl_'+name);f.restype=ret;f.argtypes=list(args);return f
alloc=bind('ctx_alloc',P);free=bind('ctx_free',None,P);read=bind('set_read_from_str',P,P,S);sub=bind('set_subtract',P,P,P);union=bind('set_union',P,P,P);coal=bind('set_coalesce',P,P);empty=bind('set_is_empty',I,P);setfree=bind('set_free',P,P);tostr=bind('set_to_str',P,P)

def expr(a):
 terms=[f'{v}*m{i+1}' for i,v in enumerate(a[:-1]) if v]+([str(a[-1])] if a[-1] else [])
 return ' + '.join(terms) or '0'

def region(row):return ' and '.join('('+expr(a)+' '+op+' 0)' for op,a in row['constraints']) or '1=1'

def domain(case):
 cs=['m%d>=0'%i for i in range(1,7)]
 cs+=['m1=0','m2>=1','m4>=m2'] if case==1 else ['m1>=1','m2=0','m4=0','m3<=m5']
 p12='((m1>0 or m5>0) and (m2>0 or m6>0))';p14='((m1>0 or m3>0) and (m4>0 or m6>0))';p24='((m2>0 or m3>0) and (m4>0 or m5>0))'
 cs+=['(('+p12+' and '+p14+') or ('+p12+' and '+p24+') or ('+p14+' and '+p24+'))']
 return ' and '.join(cs)

def check(case):
 ctx=alloc();var='[m1,m2,m3,m4,m5,m6]';rows=[json.loads(l) for l in open(__import__('pathlib').Path(__file__).parent/f'regions52-{case}.jsonl')]
 D=read(ctx,('{ '+var+': '+domain(case)+' }').encode());assert D
 U=read(ctx,('{ '+ '; '.join(var+': '+region(row) for row in rows)+' }').encode());assert U
 start=time.time();R=sub(D,U);assert R;v=empty(R);print('ISL independent coverage',case,len(rows),'empty=',v,'seconds',time.time()-start,flush=True);setfree(R);free(ctx);assert v==1
if __name__=='__main__':check(int(sys.argv[1]))

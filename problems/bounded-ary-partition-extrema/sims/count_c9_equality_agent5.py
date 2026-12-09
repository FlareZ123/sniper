import ctypes as C, ctypes.util,re,json,time
from pathlib import Path
from verify_c9_equality_agent5 import *
lib=C.CDLL(ctypes.util.find_library('isl') or 'libisl.so.23');ptr=C.c_void_p

def sig(n,res,*args):
 f=getattr(lib,n);f.restype=res;f.argtypes=list(args);return f
alloc=sig('isl_ctx_alloc',ptr);read=sig('isl_set_read_from_str',ptr,ptr,C.c_char_p);coalesce=sig('isl_set_coalesce',ptr,ptr);n_basic=sig('isl_set_n_basic_set',C.c_int,ptr);to_str=sig('isl_set_to_str',C.c_char_p,ptr);fix_si=sig('isl_set_fix_si',ptr,ptr,C.c_int,C.c_uint,C.c_int);copy=sig('isl_set_copy',ptr,ptr);count=sig('isl_set_count_val',ptr,ptr);val_to_str=sig('isl_val_to_str',C.c_char_p,ptr);free_val=sig('isl_val_free',ptr,ptr);free_set=sig('isl_set_free',ptr,ptr)
union=sig('isl_set_union',ptr,ptr,ptr);intersect=sig('isl_set_intersect',ptr,ptr,ptr)
ctx=alloc()
def parse(s):
 xs=re.findall(r'\(|\)|[^()\s]+',s);i=0
 def go():
  nonlocal i
  x=xs[i];i+=1
  if x!='(':return x
  op=xs[i];i+=1;args=[]
  while xs[i]!=')':args.append(go())
  i+=1
  if op in ('and','or'):return '('+(' '+op+' ').join(args)+')'
  if op=='not':return 'not ('+args[0]+')'
  if op=='distinct':return '('+args[0]+' != '+args[1]+')'
  if op=='-':return '(-'+args[0]+')' if len(args)==1 else '('+' - '.join(args)+')'
  if op in ('+','*','=','>=','>','<=','<'):return '('+(' '+op+' ').join(args)+')'
  raise Exception(op,args)
 result=go();assert i==len(xs);return result.replace('true','1=1').replace('false','1=0')
def aff(c):
 return ' + '.join([str(c[0])]+[f'{k}*{n}' for k,n in zip(c[1:],NAMES) if k])
def setfrom(f):
 text='{ ['+','.join(NAMES)+'] : '+f+' }';z=read(ctx,text.encode());assert z,text[:200];return z
def make(typ,rows):
 dom=setfrom(parse(AND(*domain(typ))));z=intersect(copy(dom),setfrom(parse(base_guard(typ))))
 for p,kind,data in rows:
  if kind!='accept':continue
  tr=certificate(typ,p,(kind,data))
  g=' and '.join('('+aff(c)+') '+('!=' if op=='distinct' else op)+' 0' for op,c in sorted(tr.cs)) or '1=1'
  z=coalesce(union(z,intersect(copy(dom),setfrom(g))))
 free_set(dom);return coalesce(z)
if __name__=='__main__':
 if not __debug__:raise RuntimeError('Assertions must be enabled')
 Ls=list(map(int,sys.argv[1:])) or list(range(10,23));assert all(l>=10 for l in Ls)
 tot=[0]*len(Ls);cts={}
 for typ,rows in load_records():
  tm=time.monotonic();z=make(typ,rows);zs=to_str(z).decode();Path('c9_sets').mkdir(exist_ok=True);Path('c9_sets',typ+'.isl').write_text(zs+'\n');cs=[]
  for l in Ls:
   fixed=fix_si(copy(z),3,0,l);v=count(fixed);c=int(val_to_str(v));free_val(v);free_set(fixed);cs.append(c)
  fac=1 if sum(TYPES_MAP[typ][0][:2])+sum(TYPES_MAP[typ][0][2])==2 else 2
  tot=[a+fac*b for a,b in zip(tot,cs)];cts[typ]=cs;print(typ,'regions',n_basic(z),'len',len(zs),'counts',cs,'secs',round(time.monotonic()-tm,2),flush=True);free_set(z)
 print('L',Ls);print('TOTAL',tot);print('first diffs',[b-a for a,b in zip(tot,tot[1:])]);Path('c9_counts.json').write_text(json.dumps({'L':Ls,'families':cts,'totals':tot}))

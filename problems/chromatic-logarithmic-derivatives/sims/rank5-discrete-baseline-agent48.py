import concurrent.futures,itertools,subprocess,sys
def run(args):
 s=subprocess.check_output(['./packed_ratio',*map(str,args)],text=True).split()
 i=s.index(':');l,h=map(int,s[i+1:i+3]);assert s[i+3:i+5]==['/','16384']
 return ' '.join(map(str,[args[0],args[1]-2,*args[2:],l//4,(h+3)//4]))
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as E:
 with open('baseline.txt','w') as f:
  for s in E.map(run,itertools.product(range(36,51),range(3,11))):print(s,file=f,flush=True)

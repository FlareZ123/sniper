import subprocess,concurrent.futures as cf
jobs=[]
for t,s in ((2,3),(2,5),(2,6),(3,7)):
 for n in (0,1):jobs.append((t,s,n,0))
 for q in (0,1,*range(17,34)):jobs.append((t,s,2,q))
def go(j):
 with open('c_%d_%d_%d_%d.out'%j,'w') as f,open('c_%d_%d_%d_%d.log'%j,'w') as g:subprocess.run(['./catalog2',*map(str,j)],stdout=f,stderr=g,check=True)
with cf.ThreadPoolExecutor(4) as E:list(E.map(go,jobs))

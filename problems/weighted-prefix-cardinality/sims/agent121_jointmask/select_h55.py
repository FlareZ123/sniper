from masks import bases
import json,sys
H=[tuple(sum(w.count('a')==a for w in b)for a in range(1,6))for b in bases()]
D={(tuple(h),f,r,k)for path in sys.argv[1:]for (h,f,r,k,S),U in json.load(open(path))}
R=[t for t in json.load(open('maskrows.json'))if (H[t[0]],*t[1:])in D]
json.dump(R,open('h55_maskrows.json','w'))
print('selected',len(R))

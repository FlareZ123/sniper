"""Exact replay of last three PSL2(128) splits, using only Python stdlib."""
import base64,gzip,math
q=128;p=131;g=2
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&q:a^=p
 return c
M=[[mul(a,b) for b in range(q)] for a in range(q)];assert all(1 in M[a] for a in range(1,q))
inv=[0]+[M[a].index(1) for a in range(1,q)];P=[1]
for _ in range(q-2):P.append(M[P[-1]][g])
assert len(set(P))==q-1 and M[P[-1]][g]==1
sqroot=[0]*q
for a in range(q):sqroot[M[a][a]]=a
def prod(A,B):
 a,b,c,d=A;e,f,h,k=B
 return M[a][e]^M[b][h],M[a][f]^M[b][k],M[c][e]^M[d][h],M[c][f]^M[d][k]
def det(A):a,b,c,d=A;return M[a][d]^M[b][c]
def U(w):return (1,w,0,1)
def D(r):return (r,0,0,inv[r])
I=U(0);J=(0,1,1,0);T=[D(r) for r in range(1,q)]
def bit(mask,x):return (mask&x).bit_count()%2
def span(S):
 V={0}
 for x in S:V|={v^x for v in V}
 return V
def verify(A,B,a,b):
 A=set(A);B=set(B);assert (len(A),len(B))==(a,b) and all(det(x)==1 for x in A|B)
 n=q*(q*q-1);seen=bytearray(n);count=0
 for x in A:
  for y in B:
   u,v,w,z=prod(x,y);assert M[u][z]^M[v][w]==1
   j=(u*q+w-1)*q+(M[v][inv[u]] if u else M[z][inv[w]])
   assert not seen[j];seen[j]=1;count+=1
 assert count==n and all(seen)
 print('exact',a,b,count,flush=True)
def representative(x,y):
 assert x!=y
 if x==q:return (1,y,0,1)
 if y==q:return (x,1,1,0)
 z=inv[x^y];return (x,M[y][z],1,z)
data={
24:"H4sIAAAAAAAC/3VVPW5bMQwmVblljKIQjAwe2cIH8BHkwEPHjB1zFMXwkAIdgp4ga2/RAh16rJIUqaeXogJsPYnUJ/LjjwAbJGKQkQlIJgT4JX8IMUqRv1vbaqYH00hPKelGSgCGghBHn4Dvk2nX7y6BKwIpnP5Uvw6cjWvcL9gMr0Y9+P16vOVJy3HSUM1q6jn2ZEF9n/T7rp9oqzuSG6DbnF7czYzwYbES7n+Ebu0+7BaaFJzytARHm4aK+aRixpXAWNFDN3GqCho6LKSGFoYZ7VFkc5zEqk+ia2pFHAurucny83HmkbMH5NgZbJ0ecgLRvi4Em471miZjgpz31E/aMTOmIu3U7mzhosXqaeIaoTsskFfF62EYfkbkzoCmxrLayK+2yRxuEAF5qDmQE8tEg9ymKZNHbLJJHoutnJyiDGb432hD1HBJJpmaIiiHhTzINmuIE6ZIU+RvAG8d4cYppeFqjRRNqxojgjnFqimkEQileeQA7qBnzK7Ify1vgnNT2Cs92JfXlWMPDdAEkheJwwYeRROZG77QKFBVPupdMm8lS+fczyOpBZsZ8s/uXunCDKhfW4Ja0X1G4SsSBX/7Fxmgpqxmh2fc2arNGtM/o0xm46kWg07BRQeX7oRTu0g0aGqZlzzXehZyxMR1Va+oUY/aiGNZqcGKKptqnC6rTpdHxrMI3pnaznZNUvZD+310vOGThwu+WLKjkJj1HhHivncQ0eh+9bZgkHe9kBUkLscu5zCumZmJ9n3jJVKt9q4BXjp5YaVFC3O7tAQvsLQjCjug3o7Eeo4yF9FFFDfS7MipLUGXXpdrmrt8mNOsJto6LF7km3XrUsDUU48ursVC2MdA3JfxOk2NTw5V9bVCtEodX1GymAc4DYEo555UI9p/5h5YpicJOkkJnkeAmDXppMMHtDYv0y9bWV1YK+HUjSsOaAyPTnAC8NLUs2V5JTb+rM1EafHnw/La4/Ty/gXW1QWyIQgAAA==",
48:"H4sIAAAAAAAC/41VO04FMQy0rRQpLURBGRAHSUHBMd5RLERByREoOQZHI/84id+DSCxLdmyPxx/eIB0BD+txQOM91l+f+us8AoDxsO+n3BdXWH+KM0/9ljfwU8VTgQ8CtMBSSIFLZUUBdp4KRvnOd5qF+EmU2h1Z/KXnUJhyyyOsMjR2P7vxh/OrZjSIDGIlT6SZApfnnZ2Spv1KXYvzhMER7K+oM8ZeHADDjkAJuL76pRl4K7t57rPcrvrl8pRm6BS9tR7DsWNpOHIVh3u5AphtKnDz4LW/MwkfbNwfPsFiElhrtGbAu/ap7Uf/xoms5YoHFddDuLOXETOGM4aOZLA93oevKDmAW33wfzKVrlpctIq6J2R6fl4a7mgbfEh3vBBwsPVJs5Np7q0G9lMwwu4zKCGnFYV9E+JXAQanhKXx3nVjrRKqdHsISSYsc7DxDzFz530vm4DhcmWmvUqFZini2YaPffPEOMX8mGxHBt5ail7HCC0NHkFju2wSy9ibseKTU7JWLduLyh3h4+yosk5VrfK65W3uEG+NozHXbUK34b66iF/Y2iaJ2UMxkk1CWqL1iQ2wrzxfesWimlDSwK5Vno4JVFa5xggh3sge6j/KuH2qC+AXYYq/tSEIAAA="
}
for a in (24,48):
 mask=int.from_bytes(gzip.decompress(base64.b64decode(data[a])),'little')
 assert mask.bit_length()<=(q+1)**2 and mask.bit_count()==(q*(q+1))//a
 Y=[representative(x,y) for x in range(q+1) for y in range(q+1) if mask>>(x*(q+1)+y)&1]
 X=[I,U(8) if a==24 else D(2),J]
 verify([prod(U(w),x) for w in range(a//3) for x in X],[prod(y,t) for y in Y for t in T],a,q*(q*q-1)//a)
V=span([2,85]);t=[1,2,4];z=[0,2,0];normal=5;exception=14
assert all(not bit(normal,v) for v in V) and all(bit(normal,inv[a]) for a in t)
W=span([5,8,16,32]);assert len(W)==16 and len({w^v for w in W for v in V})==64 and all(not bit(normal,w) for w in W)
X=[];E=[];axes=[]
for i in range(3):
 Z={z[i]^M[t[i]][v]^e for v in V for e in [0,1]};assert len(Z)==8
 X.extend((1,M[a^1][inv[t[i]]],t[i],a) for a in Z)
 F={M[M[a][a^1]][inv[t[i]]] for a in Z};assert len(F)==4
 E.extend(x for x in F if x);axes.extend([t[i]] if 0 in F else [])
assert len(E)==len(set(E))==10 and len(axes)==2
assert all(bit(exception,inv[x]) for x in E) and bit(exception,axes[0]^axes[1])
positions=sorted(P.index(x) for x in E)
starts=[]
for i,a in enumerate(positions):
 b=positions[(i+1)%len(positions)];gap=(b-a)%(q-1)-1;assert gap%3==0
 starts.extend((a+1+k)%(q-1) for k in range(0,gap,3))
assert len(starts)==39
Y=[]
for j in starts:
 r=sqroot[P[j]];Y.extend(prod(D(r),U(M[w][inv[P[j]]])) for w in W)
Y.extend(prod(J,U(w)) for w in range(q) if not bit(exception,w))
assert len(X)==24==len(set(X)) and len(Y)==688==len(set(Y))
verify([prod(t,x) for t in T for x in X],Y,3048,688)
n=q*(q*q-1);S=[q*(q-1),2*(q-1),2*(q+1)];doubles={4*d for d in range(1,q+2) if (q+1)%d==0}
R={a for a in range(1,math.isqrt(n)+1) if n%a==0 and not any(k%a==0 or k%(n//a)==0 for k in S) and a not in doubles and n//a not in doubles}
assert R=={24,48,96,192,344,381,384,688,762,1376}
assert not R-{381,384,762,1376}-{96,192,344,762}-{24,48,688}
print('complete divisor coverage',flush=True)

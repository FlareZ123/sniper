#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
using V=array<int,4>;
struct SP4 {
 int q,Q; vector<V> v; vector<vector<int>> ad,mu,dot,form; vector<int> neg,nv,transpose; vector<Key> g; unordered_map<Key,int> ids; vector<int> inv;
 SP4(int q0,bool index=true):q(q0),Q(q*q*q*q){assert(q==3||q==4||q==5);ad.assign(q,vector<int>(q));mu=ad;neg.assign(q,-1);for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(q==4){ad[a][b]=a^b;int c=0;for(int i=0;i<2;++i)if((b>>i)&1)c^=a<<i;if(c&4)c^=7;mu[a][b]=c;}else{ad[a][b]=(a+b)%q;mu[a][b]=a*b%q;}if(ad[a][b]==0)neg[a]=b;}
  v.resize(Q);nv.resize(Q);for(int x=0;x<Q;++x){int z=x;for(int i=0;i<4;++i){v[x][i]=z%q;z/=q;}V w=v[x];for(int&i:w)i=neg[i];nv[x]=code(w);}
  dot.assign(Q,vector<int>(Q));form=dot;for(int x=0;x<Q;++x)for(int y=0;y<Q;++y){int d=0;for(int i=0;i<4;++i)d=ad[d][mu[v[x][i]][v[y][i]]];dot[x][y]=d;int a=ad[mu[v[x][0]][v[y][1]]][neg[mu[v[x][1]][v[y][0]]]];int b=ad[mu[v[x][2]][v[y][3]]][neg[mu[v[x][3]][v[y][2]]]];form[x][y]=ad[a][b];}
  Key n=Key(q)*q*q*q*(q*q-1)*(q*q*q*q-1)/(q%2?2:1);g.reserve(n);
  for(int a=1;a<Q;++a){if(a>nv[a])continue;for(int b=1;b<Q;++b)if(form[a][b]==1){vector<int>P;for(int c=1;c<Q;++c)if(!form[a][c]&&!form[b][c])P.push_back(c);assert(P.size()==size_t(q*q-1));for(int c:P)for(int d:P)if(form[c][d]==1)g.push_back(pack({a,b,c,d}));}}
  assert(g.size()==n);sort(g.begin(),g.end());assert(adjacent_find(g.begin(),g.end())==g.end());if(index){ids.reserve(n*2);for(int i=0;i<(int)n;++i)ids.emplace(g[i],i);inv.resize(n);for(int i=0;i<(int)n;++i)inv[i]=idx(inverse(g[i]));}
 }
 int code(V a)const{return a[0]+q*(a[1]+q*(a[2]+q*a[3]));}
 Key pack(V a)const{return a[0]+Key(Q)*(a[1]+Key(Q)*(a[2]+Key(Q)*a[3]));}
 V unpack(Key a)const{V c;for(int&i:c){i=a%Q;a/=Q;}return c;}
 Key canonical(V a)const{if(a[0]>nv[a[0]])for(int&i:a)i=nv[i];return pack(a);}
 V tr(V a)const{V b;for(int i=0;i<4;++i)b[i]=code({v[a[0]][i],v[a[1]][i],v[a[2]][i],v[a[3]][i]});return b;}
 Key mul(Key a,Key b)const{V x=tr(unpack(a)),y=unpack(b),z;for(int j=0;j<4;++j)z[j]=code({dot[x[0]][y[j]],dot[x[1]][y[j]],dot[x[2]][y[j]],dot[x[3]][y[j]]});return canonical(z);}
 // Inverse J^{-1} A^T J (all columns are symplectic bases).
 Key inverse(Key a)const{V x=tr(unpack(a)),z;for(int i=0;i<4;++i){V u=v[x[i^1]]; // row i^1 of A becomes col i; apply J^-1, sign from J e_i
  V w={neg[u[1]],u[0],neg[u[3]],u[2]};if(i%2==0)for(int&j:w)j=neg[j];z[i]=code(w);}return canonical(z);}
 Key e()const{return pack({1,q,q*q,q*q*q});}
 int idx(Key a)const{auto it=ids.find(a);assert(it!=ids.end());return it->second;}
 int prod(int a,int b)const{return idx(mul(g[a],g[b]));}
 vector<Key> H()const{ // block order three and involution
  // first block [[0,-1],[1,-1]] of order three; second -I (odd), transvection (even)
  V a={code({0,1,0,0}),code({neg[1],neg[1],0,0}),code({0,0,q%2?neg[1]:1,0}),code({0,0,q%2?0:1,q%2?neg[1]:1})};
  Key h=canonical(a);vector<Key> H={e()};for(int i=1;i<6;++i)H.push_back(mul(H.back(),h));assert(mul(H.back(),h)==e()&&unordered_set<Key>(H.begin(),H.end()).size()==6);return H;
 }
};

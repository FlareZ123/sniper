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
using namespace std;using UKey=uint64_t;using UV=array<int,3>;
struct U3 {
 int q,Q,V;bool pg;vector<vector<int>> ad,mu;vector<int> neg,conj,normone,center;vector<UV> vec;vector<UKey> g;vector<int> iv;unordered_map<UKey,int> id;
 U3(int q0,bool pg0):q(q0),Q(q*q),V(Q*Q*Q),pg(pg0){assert(q==2||q==3||q==4||q==5);int p=q==4?2:q;ad.assign(Q,vector<int>(Q));mu=ad;neg.assign(Q,-1);conj.resize(Q);
  // For q=2,3,5 use quadratic extension: X^2+X+1, X^2+1, X^2-2.
  // For q=4 use F16=F2[X]/(X^4+X+1).
  for(int a=0;a<Q;++a)for(int b=0;b<Q;++b){if(q==4){ad[a][b]=a^b;int c=0;for(int i=0;i<4;++i)if((b>>i)&1)c^=a<<i;for(int i=6;i>=4;--i)if((c>>i)&1)c^=19<<(i-4);mu[a][b]=c;}
  else{int a0=a%p,a1=a/p,b0=b%p,b1=b/p;ad[a][b]=(a0+b0)%p+p*((a1+b1)%p);int z=q==2?1:q==3?2:2;mu[a][b]=(a0*b0+z*a1*b1)%p+p*((a0*b1+a1*b0+(q==2?a1*b1:0))%p);}if(ad[a][b]==0)neg[a]=b;}
  for(int a=0;a<Q;++a){int x=1;for(int i=0;i<q;++i)x=mu[x][a];conj[a]=x;if(mu[a][x]==1){normone.push_back(a);if(pg||mu[mu[a][a]][a]==1)center.push_back(a);}}assert(normone.size()==size_t(q+1));assert(center.size()==size_t(pg?q+1:gcd(3,q+1)));
  vec.resize(V);vector<int> unit;for(int x=0;x<V;++x){int z=x;for(int&i:vec[x]){i=z%Q;z/=Q;}if(inner(x,x)==1)unit.push_back(x);}
  // Wait: all vec entries used by inner(x,x) already initialized for x.
  for(int a:unit){bool ok=true;for(int s:center)if(scale(a,s)<a)ok=false;if(!ok)continue;for(int b:unit)if(inner(a,b)==0){auto A=vec[a],B=vec[b];UV c;for(int i=0;i<3;++i){int j=(i+1)%3,k=(i+2)%3;c[i]=conj[ad[mu[A[j]][B[k]]][neg[mu[A[k]][B[j]]]]];}int C=code(c);assert(inner(a,C)==0&&inner(b,C)==0&&inner(C,C)==1);if(pg){for(int s:normone)g.push_back(pack({a,b,scale(C,s)}));}else g.push_back(pack({a,b,C}));}}
  int n=q*q*q*(q*q-1)*(q*q*q+1)/(pg?1:gcd(3,q+1));assert((int)g.size()==n);sort(g.begin(),g.end());assert(adjacent_find(g.begin(),g.end())==g.end());id.reserve(g.size()*2);for(int i=0;i<n;++i)id.emplace(g[i],i);iv.resize(n);for(int i=0;i<n;++i){auto a=unpack(g[i]);UV b;for(int j=0;j<3;++j)b[j]=code({conj[vec[a[0]][j]],conj[vec[a[1]][j]],conj[vec[a[2]][j]]});iv[i]=idx(canon(b));}
 }
 int code(UV v)const{return v[0]+Q*(v[1]+Q*v[2]);}
 int scale(int v,int s)const{auto a=vec[v];for(int&i:a)i=mu[i][s];return code(a);}
 int inner(int a,int b)const{int z=0;for(int i=0;i<3;++i)z=ad[z][mu[conj[vec[a][i]]][vec[b][i]]];return z;}
 UKey pack(UV a)const{return a[0]+UKey(V)*(a[1]+UKey(V)*a[2]);}
 UV unpack(UKey k)const{UV a;for(int&i:a){i=k%V;k/=V;}return a;}
 UKey canon(UV a)const{int s0=1,m=a[0];for(int s:center){int x=scale(a[0],s);if(x<m){m=x;s0=s;}}if(s0!=1)for(int&i:a)i=scale(i,s0);return pack(a);}
 int idx(UKey k)const{auto it=id.find(k);assert(it!=id.end());return it->second;}
 int e()const{return idx(pack({1,Q,Q*Q}));}
 int prod(int a,int b)const{auto A=unpack(g[a]),B=unpack(g[b]);UV C;for(int j=0;j<3;++j){UV v{};for(int k=0;k<3;++k){int s=vec[B[j]][k];for(int i=0;i<3;++i)v[i]=ad[v[i]][mu[vec[A[k]][i]][s]];}C[j]=code(v);}return idx(canon(C));}
 vector<int> diff(const vector<int>&a)const{vector<char>hit(g.size());for(int x:a)for(int y:a)hit[prod(iv[x],y)]=1;vector<int>D;for(int i=0;i<(int)g.size();++i)if(hit[i])D.push_back(i);return D;}
 vector<int> greedy(const vector<int>&D,const vector<int>&start,const vector<int>&order)const{vector<char>hit(g.size());vector<int>b;auto add=[&](int x){b.push_back(x);for(int y:D)hit[prod(y,x)]=1;};for(int x:start){if(hit[x])return {};add(x);}for(int x:order)if(!hit[x])add(x);return b;}
};

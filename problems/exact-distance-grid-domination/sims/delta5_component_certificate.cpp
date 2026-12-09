#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using P=pair<int,int>;using Shape=set<P>;
const P O={0,0};
P add(P a,P b){return {a.first+b.first,a.second+b.second};}
P sub(P a,P b){return {a.first-b.first,a.second-b.second};}
int d(P a,P b=O){return abs(a.first-b.first)+abs(a.second-b.second);}
Shape T,adj;
Shape ball(int r){Shape s;for(int x=-r;x<=r;x++)for(int y=-r;y<=r;y++)if(abs(x)+abs(y)<=r)s.insert({x,y});return s;}
Shape region(const Shape&C){Shape s;for(auto v:C)for(auto p:T)s.insert(add(v,p));return s;}
int excess(const Shape&C){return 21*C.size()-region(C).size();}
Shape canon(const Shape&C){Shape best;for(int sx:{-1,1})for(int sy:{-1,1})for(int sw:{0,1}){Shape tmp;int a=100,b=100;for(auto[x,y]:C){if(sw)swap(x,y);x*=sx;y*=sy;a=min(a,x);b=min(b,y);tmp.insert({x,y});}Shape r;for(auto p:tmp)r.insert(sub(p,{a,b}));if(best.empty()||r<best)best=r;}return best;}
using Mask=bitset<256>;
struct Hash {size_t operator()(const Mask&a)const{return hash<Mask>()(a);}};
struct Search{
 vector<P> C,W,H,Z;vector<vector<int>> I,L;vector<Mask> cov;vector<array<int,257>> vals;vector<int> cnt;Mask FULL,free;int cutoff;uint64_t nodes=0,leaves=0,limit;unordered_set<Mask,Hash> seen;bool stopped=false;int minfloor=100000;
 Search(const Shape&shape,int rad,int cutoff_,uint64_t lim):C(shape.begin(),shape.end()),cutoff(cutoff_),limit(lim){
  Shape Wset=region(shape),Hset;W.assign(Wset.begin(),Wset.end());for(P c:C)for(P p:ball(rad))if(!Wset.count(add(c,p)))Hset.insert(add(c,p));H.assign(Hset.begin(),Hset.end());assert(H.size()<=256);for(int i=0;i<(int)H.size();i++)FULL.set(i);
  Shape Zset;for(P h:H)for(P p:T){P z=add(h,p);bool ok=true;for(P c:C)if(d(z,c)<=1){ok=false;break;}if(ok)Zset.insert(z);}Z.assign(Zset.begin(),Zset.end());assert(Z.size()<=256);I.resize(Z.size());L.resize(H.size());cov.resize(Z.size());cnt.resize(W.size());vals.resize(W.size());
  for(int i=0;i<(int)W.size();i++){int a=0;for(P c:C)a+=T.count(sub(W[i],c));assert(a>0);for(int b=0;b<=256;b++)vals[i][b]=60*b/(a+b);}
  for(int j=0;j<(int)Z.size();j++){for(int i=0;i<(int)W.size();i++)if(T.count(sub(W[i],Z[j])))I[j].push_back(i);for(int i=0;i<(int)H.size();i++)if(T.count(sub(H[i],Z[j]))){cov[j].set(i);L[i].push_back(j);}if(I[j].empty())free|=cov[j];}
 }
 int inc(int j){int x=0;for(int i:I[j])x+=vals[i][cnt[i]+1]-vals[i][cnt[i]];return x;}
 void dfs(Mask h,int cost,Mask m){
  if(stopped)return;if(++nodes>limit){stopped=true;return;}if(cost>=cutoff)return;if(!seen.insert(m).second)return;
  if(h==FULL){leaves++;minfloor=min(minfloor,cost);return;}
  vector<pair<int,int>> opts;int best=100000;
  Mask rem=FULL^h;
  for(size_t i=rem._Find_first();i<256;i=rem._Find_next(i)){vector<pair<int,int>> curr;for(int j:L[i]){int v=inc(j);if(cost+v<cutoff){curr.emplace_back(j,v);if((int)curr.size()>=best)break;}}if(curr.empty())return;if((int)curr.size()<best){opts=move(curr);best=opts.size();if(best==1)break;}}
  for(auto[j,v]:opts){assert(!m[j]);for(int i:I[j])cnt[i]++;m.set(j);dfs(h|cov[j],cost+v,m);m.reset(j);for(int i:I[j])cnt[i]--;if(stopped)return;}
 }
};
int main(int argc,char**argv){for(P p:ball(5))if(d(p)==5||p==O)T.insert(p);adj=ball(1);adj.erase(O);int target=argc>1?atoi(argv[1]):180,rad=argc>2?atoi(argv[2]):4;uint64_t lim=argc>3?strtoull(argv[3],nullptr,10):10000000;int minsz=argc>4?atoi(argv[4]):2,maxsz=argc>5?atoi(argv[5]):7;set<Shape>D{{O}};for(int n=1;n<=maxsz;n++){if(n>1){set<Shape>E;for(auto&C:D)for(P p:C)for(P a:adj){P q=add(p,a);if(!C.count(q)){Shape N=C;N.insert(q);E.insert(canon(N));}}D=move(E);}if(n<minsz)continue;for(auto&C:D){int e=excess(C),cap=n*target-60*e;if(cap<=0)continue;Search s(C,rad,cap,lim);auto start=chrono::steady_clock::now();s.dfs(s.free,0,Mask{});cout<<"n="<<n<<" C=";for(auto[x,y]:C)cout<<"("<<x<<","<<y<<")";cout<<" e="<<e<<" need="<<cap<<" nodes="<<s.nodes<<" leaves="<<s.leaves<<" minfloor="<<s.minfloor<<" STOP="<<s.stopped<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(s.stopped || s.leaves!=0)return 1;}}}

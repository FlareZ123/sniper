// Exact bipartite geodesic maximization by cover-first half-square search.
// Independent implementation; graph and path partition inspired by Director.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;using W=__uint128_t;using I=int64_t;using Q=uint64_t;
int ctzW(W a){assert(a);Q l=a;return l?__builtin_ctzll(l):64+__builtin_ctzll(Q(a>>64));}
int popW(W a){return __builtin_popcountll(Q(a))+__builtin_popcountll(Q(a>>64));}
struct HashW{size_t operator()(W x)const{return hash<Q>{}(Q(x))^(hash<Q>{}(Q(x>>64))*0x9e3779b97f4a7c15ULL);}};
string hexW(W x){string z;do{z.push_back("0123456789abcdef"[int(x&15)]);x>>=4;}while(x);reverse(z.begin(),z.end());return z;}

constexpr int MAXR=15, MAXT=(1<<MAXR)-1, NW=(MAXT+63)/64, MAXC=MAXR+1;
struct Bits{
 vector<Q>a;
 void set(int i){if(int(a.size())<=i/64)a.resize(i/64+1);a[i>>6]|=Q(1)<<(i&63);} void clear(int i){if(int(a.size())>i/64)a[i>>6]&=~(Q(1)<<(i&63));}
 bool get(int i)const{return int(a.size())>i/64&&(a[i>>6]>>(i&63)&1);}
 bool any()const{for(Q x:a)if(x)return true;return false;}
 int count()const{int z=0;for(Q x:a)z+=__builtin_popcountll(x);return z;}
 bool intersects(const Bits&b)const{for(size_t i=0;i<min(a.size(),b.a.size());++i)if(a[i]&b.a[i])return true;return false;}
 Bits operator&(const Bits&b)const{Bits c;c.a.resize(min(a.size(),b.a.size()));for(size_t i=0;i<c.a.size();++i)c.a[i]=a[i]&b.a[i];return c;}
 Bits operator|(const Bits&b)const{Bits c;c.a.resize(max(a.size(),b.a.size()));for(size_t i=0;i<a.size();++i)c.a[i]=a[i];for(size_t i=0;i<b.a.size();++i)c.a[i]|=b.a[i];return c;}
 Bits minus(const Bits&b)const{Bits c=*this;for(size_t i=0;i<min(a.size(),b.a.size());++i)c.a[i]&=~b.a[i];return c;}
 template<class F> void each(F f)const{for(size_t i=0;i<a.size();++i){Q x=a[i];while(x){int j=__builtin_ctzll(x);x&=x-1;f(64*i+j);}}}
};
vector<U> graph(int r,W mask){vector<U>a(r);int e=0;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j,++e)if(mask>>e&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
W mask_of(const vector<U>&a,const vector<int>&p){int r=a.size(),e=0;W m=0;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j,++e)if(a[p[i]]>>p[j]&1)m|=W(1)<<e;return m;}
// Packed deterministic equitable refinement. New vertex must be in the
// canonical first stable color class for the minimum-degree augmentation.
W canon_fast(const vector<U>&a,bool require_new_first=true){
 int r=a.size(),c[MAXR]={},q[MAXR]={},k=1,p[MAXR]={}; W key[MAXR]; U cls[MAXR]={};
 for(;;){fill(cls,cls+k,0);for(int i=0;i<r;++i)cls[c[i]]|=1u<<i;
  for(int i=0;i<r;++i){W z=c[i];for(int j=0;j<k;++j)z=(z<<4)|__builtin_popcount(a[i]&cls[j]);key[i]=z;p[i]=i;}
  for(int i=1;i<r;++i){int u=p[i],j=i;while(j&&key[u]<key[p[j-1]]){p[j]=p[j-1];--j;}p[j]=u;}
  int kk=1;q[p[0]]=0;for(int i=1;i<r;++i){if(key[p[i]]!=key[p[i-1]])++kk;q[p[i]]=kk-1;}
  copy(q,q+r,c);if(kk==k||kk==r){k=kk;break;}k=kk;
 }
 if(require_new_first&&c[r-1]!=0)return ~W(0);
 if(k==r){W m=0;int e=0;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j,++e)if(a[p[i]]>>p[j]&1)m|=W(1)<<e;return m;}
 fill(cls,cls+k,0);for(int i=0;i<r;++i)cls[c[i]]|=1u<<i;int colors[MAXR],pos=0;for(int i=0;i<k;++i)for(int j=0;j<__builtin_popcount(cls[i]);++j)colors[pos++]=i;
 W best=~W(0);auto rec=[&](auto&&self,int i,U used)->void{if(i==r){W m=0;int e=0;for(int x=0;x<r;++x)for(int y=x+1;y<r;++y,++e)if(a[p[x]]>>p[y]&1)m|=W(1)<<e;best=min(best,m);return;}
  U options=cls[colors[i]]&~used,seen=0;for(U b=options;b;b&=b-1){int u=__builtin_ctz(b);bool twin=false;for(U t=seen;t;t&=t-1){int v=__builtin_ctz(t);if(((a[u]^a[v])&~((1u<<u)|(1u<<v)))==0){twin=true;break;}}if(twin)continue;seen|=1u<<u;p[i]=u;self(self,i+1,used|(1u<<u));}};rec(rec,0,0);return best;
}
vector<W> extend(const vector<W>&prev,int r){vector<W>out;out.reserve(prev.size()*min(40,1<<(r-1)));int deg[MAXR];
 for(W h:prev){auto a=graph(r-1,h);a.push_back(0);int mind=r;for(int i=0;i<r-1;++i){deg[i]=__builtin_popcount(a[i]);mind=min(mind,deg[i]);}
  for(U b=0;b<(1u<<(r-1));++b){int d=__builtin_popcount(b);if(d>mind+1)continue;bool ok=true;for(int i=0;i<r-1;++i)if(deg[i]+int(b>>i&1)<d){ok=false;break;}if(!ok)continue;
   a[r-1]=b;for(int i=0;i<r-1;++i)a[i]=(a[i]&((1u<<(r-1))-1))|((b>>i&1)<<(r-1));W z=canon_fast(a);if(z!=~W(0))out.push_back(z);
  }
 }sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;
}
bool connected(const vector<U>&a){U seen=1,old=0;while(seen!=old){old=seen;for(int i=0;i<(int)a.size();++i)if(old>>i&1)seen|=a[i];}return seen==((1u<<a.size())-1);}
I target(int n){I z=1;int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;assert(k>=0);for(int i=0;i<k;++i)z*=3;return n%3==0?(121*z+66*k-9)/4:n%3==1?(529*z+66*k+31)/4:(253*z+66*k+11)/4;}
vector<int> target_widths(int n){int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;vector<int>w{1,2};if(n%3==1)w.push_back(2);for(int i=0;i<k;++i)w.push_back(3);w.push_back(2);if(n%3!=0)w.push_back(2);w.push_back(1);return w;}
#include "root_cap18_general.hpp"
struct Path{vector<int>rows;int k,cnum;array<int,MAXC>cnt{};array<Bits,MAXC> cats{};Bits marked;vector<int8_t> cat;};
struct Solver{
 int n,r,s,nt,ne,mode;I K;W H,full;vector<U>a,T;vector<W>edge,Tedge,maxCover;vector<vector<W>>edgeCover;
 vector<Bits>edgeTypes;vector<vector<int>>dist;vector<Path>P;vector<vector<pair<int,int>>>affected;vector<int>mult,chosen;Bits all;
 unordered_map<W,int,HashW>memo;I nodes=0,leaves=0,ties=0,best=0,feasPrunes=0,pathPrunes=0,margPrunes=0,initialU=-1;bool fail=false;int maxd=0;
 Solver(int n_,int r_,W h,int m):n(n_),r(r_),s(n_-r_),mode(m),K(target(n_)),H(h),a(graph(r_,h)){
  for(int i=0;i<r;++i)for(int j=i+1;j<r;++j)if(a[i]>>j&1)edge.push_back((1u<<i)|(1u<<j));ne=edge.size();full=(W(1)<<ne)-1;
  for(U t=1;t<(1u<<r);++t){bool clique=true;for(int i=0;i<r;++i)if((t>>i&1)&&(t&~(a[i]|1u<<i)))clique=false;if(clique)T.push_back(t);}
  sort(T.begin(),T.end(),[](U x,U y){int a=__builtin_popcount(x),b=__builtin_popcount(y);return a!=b?a>b:x<y;});nt=T.size();assert(nt<=MAXT);edgeTypes.resize(ne);
  for(int j=0;j<nt;++j){all.set(j);W e=0;for(int i=0;i<ne;++i)if((T[j]&edge[i])==edge[i]){e|=W(1)<<i;edgeTypes[i].set(j);}Tedge.push_back(e);}
  // Only maximal cliques are needed for unrestricted minimum edge cover.
  for(int j=0;j<nt;++j)if(Tedge[j]){bool max=true;for(int i=0;i<j;++i)if((T[j]&T[i])==T[j]){max=false;break;}if(max)maxCover.push_back(Tedge[j]);}
  edgeCover.resize(ne);for(W e:maxCover)for(int i=0;i<ne;++i)if(e>>i&1)edgeCover[i].push_back(e);
  dist.assign(r,vector<int>(r,100));for(int i=0;i<r;++i){dist[i][i]=0;for(int j=0;j<r;++j)if(a[i]>>j&1)dist[i][j]=1;}for(int k=0;k<r;++k)for(int i=0;i<r;++i)for(int j=0;j<r;++j)dist[i][j]=min(dist[i][j],dist[i][k]+dist[k][j]);for(auto&v:dist)for(int z:v){assert(z<100);maxd=max(maxd,z);}
  for(int i=0;i<r;++i){addpath({i});for(int j=i+1;j<r;++j){vector<int>p{i};paths(i,j,p);}}
  mult.resize(nt);affected.resize(nt);for(int i=0;i<(int)P.size();++i)for(int j=0;j<nt;++j)if(P[i].cat[j]>=0)affected[j].push_back({i,P[i].cat[j]});memo.emplace(0,0);
 }
 void paths(int i,int j,vector<int>&p){if(i==j){addpath(p);return;}for(int k=0;k<r;++k)if((a[i]>>k&1)&&dist[k][j]+1==dist[i][j]){p.push_back(k);paths(k,j,p);p.pop_back();}}
 void addpath(const vector<int>&v){Path p;p.rows=v;p.k=v.size();p.cnum=p.k==1?1:p.k+1;p.cat.assign(nt,-1);int k=p.k;
  for(int j=0;j<nt;++j){U t=T[j];int c=-1;if(k==1){if(t>>v[0]&1)c=0;}else{
   for(int i=0;i<k-1;++i)if((t>>v[i]&1)&&(t>>v[i+1]&1)){assert(c==-1);c=i;}
   if(t>>v.front()&1){bool ok=true;for(int u=0;u<r;++u)if((t>>u&1)&&dist[u][v.back()]<k-1)ok=false;if(ok){assert(c==-1);c=k-1;}}
   if(t>>v.back()&1){bool ok=true;for(int u=0;u<r;++u)if((t>>u&1)&&dist[u][v.front()]<k-1)ok=false;if(ok){assert(c==-1);c=k;}}
  }p.cat[j]=c;if(c>=0){p.cats[c].set(j);p.marked.set(j);}}
  P.push_back(move(p));
 }
 int cover(W f){auto it=memo.find(f);if(it!=memo.end())return it->second;int e=-1;for(W x=f;x;x&=x-1){int i=ctzW(x);if(e<0||edgeCover[i].size()<edgeCover[e].size())e=i;}assert(e>=0);int b=100;for(W c:edgeCover[e])b=min(b,1+cover(f&~c));memo.emplace(f,b);return b;}
 W outside(W f,const Bits&g){W z=0;for(W x=f;x;x&=x-1){int i=ctzW(x);if(!edgeTypes[i].intersects(g))z|=W(1)<<i;}return z;}
 // Product of current factors plus at most budget unit increments into allowed factors.
 // Optionally skip one factor (a marginal). Optional individual caps and mandatory minima.
 static I water(int m,const array<int,MAXC>&base,int budget,int mask,int skip=-1,const array<int,MAXC>*mx=nullptr,const array<int,MAXC>*mn=nullptr){
  auto v=base;array<int,MAXC>up{};for(int i=0;i<m;++i){up[i]=v[i]+((mask>>i&1)?budget:0);if(mx)up[i]=min(up[i],v[i]+(*mx)[i]);if(i==skip)continue;if(mn){int d=(*mn)[i];if(d>up[i]-v[i])return -1;v[i]+=d;budget-=d;}}if(budget<0)return -1;
  for(int q=0;q<budget;++q){int j=-1;for(int i=0;i<m;++i)if(i!=skip&&v[i]<up[i]&&(j<0||v[i]<v[j]))j=i;if(j<0)break;++v[j];}I z=1;for(int i=0;i<m;++i)if(i!=skip)z*=v[i];return z;
 }
 I basic_upper(int rem,W f,const Bits&allow,bool strong){I z=s;for(auto&p:P){Bits marked=p.marked&allow;int b=rem-(f?cover(outside(f,marked)):0);if(b<0)return -1;if(p.k==1){int d=p.cnt[0]+(marked.any()?b:0);z+=1+d+I(d)*(d-1)/2;continue;}
  array<int,MAXC>v=p.cnt;v[p.k-1]++;v[p.k]++;int mask=0;for(int i=0;i<p.cnum;++i)if(p.cats[i].intersects(allow))mask|=1<<i;
  if(!strong||!f){z+=water(p.cnum,v,b,mask);continue;}
  array<int,MAXC>mx{},mn{};for(int i=0;i<p.cnum;++i){if(mask>>i&1){Bits only=p.cats[i]&allow;mx[i]=min(b,rem-cover(outside(f,only)));mn[i]=cover(outside(f,allow.minus(only)));if(mx[i]<mn[i])return -1;}else{mx[i]=mn[i]=0;}}
  I t=water(p.cnum,v,b,mask,-1,&mx,&mn);if(t<0)return -1;z+=t;
 }return z;}
 // Necessary deletion-score bounds; the exact geodesics through a vertex
 // are bounded by the associated terms (row) or marginal (column) of Q.
 bool deletion_filter(int rem,W f,Bits&allow,I gap){
  for(;;){if(outside(f,allow)||cover(f)>rem||(rem&&!allow.any()))return false;
   array<I,MAXR>R{};vector<I>D(nt),S(nt);allow.each([&](int t){D[t]=1;});for(int t:chosen)S[t]=1;
   for(auto&p:P){Bits marked=p.marked&allow;int b=rem-(f?cover(outside(f,marked)):0);if(b<0)return false;
    if(p.k==1){int d=p.cnt[0]+(marked.any()?b:0);R[p.rows[0]]+=1+d+I(d)*(d-1)/2;
      if(b)marked.each([&](int t){D[t]+=d;});p.marked.each([&](int t){if(mult[t])S[t]+=d;});
      continue;
    }
    auto v=p.cnt;v[p.k-1]++;v[p.k]++;int mask=0;for(int i=0;i<p.cnum;++i)if(p.cats[i].intersects(allow))mask|=1<<i;
    I cap=water(p.cnum,v,b,mask);for(int u:p.rows)R[u]+=cap;
    for(int c=0;c<p.cnum;++c){if(b&&(mask>>c&1)){I d=water(p.cnum,v,b-1,mask,c);(p.cats[c]&allow).each([&](int t){D[t]+=d;});}
      if(p.cnt[c]){I d=water(p.cnum,v,b,mask,c);p.cats[c].each([&](int t){if(mult[t])S[t]+=d;});}
    }
   }
   for(int u=0;u<r;++u)if(R[u]<gap)return false;
   for(int t:chosen)if(S[t]<gap)return false;
   Bits before=allow;allow.each([&](int t){if(D[t]<gap)allow.clear(t);});if(before.count()==allow.count())return true;
  }
 }
 I relaxed_current(){I z=chosen.size();for(auto&p:P){if(p.k==1){int d=p.cnt[0];z+=1+d+I(d)*(d-1)/2;}else{I w=1;for(int i=0;i<p.cnum;++i)w*=p.cnt[i]+(i>=p.k-1);z+=w;}}return z;}
 // Averaged insertion-order marginal cap for the relaxed path polynomial.
 I marginal_upper(int rem,W f,const Bits&allow){if(!rem)return relaxed_current();vector<I>M(nt);allow.each([&](int t){M[t]=rem;});
  for(auto&p:P){Bits marked=p.marked&allow;if(!marked.any())continue;int b=rem-(f?cover(outside(f,marked)):0);if(b<=0)continue;
   if(p.k==1){I z=0;for(int j=0;j<rem;++j)z+=p.cnt[0]+1+min(j,b-1);marked.each([&](int t){M[t]+=z;});continue;}
   array<int,MAXC>v=p.cnt;v[p.k-1]++;v[p.k]++;int mask=0;for(int i=0;i<p.cnum;++i)if(p.cats[i].intersects(allow))mask|=1<<i;
   for(int c=0;c<p.cnum;++c)if(mask>>c&1){I z=0;for(int j=0;j<rem;++j)z+=water(p.cnum,v,min(j,b-1),mask,c);Bits types=p.cats[c]&allow;types.each([&](int t){M[t]+=z;});}
  }
  I m=0;allow.each([&](int t){m=max(m,M[t]);});
  // At least cover(F \ E_max) future columns use a type below the maximum.
  // Several nested value thresholds give additive penalties.
  I penalty=0;if(f){vector<pair<I,int>>ts;allow.each([&](int t){ts.push_back({M[t],t});});sort(ts.begin(),ts.end(),greater<pair<I,int>>());W have=0;for(size_t i=0;i<ts.size();){I v=ts[i].first;while(i<ts.size()&&ts[i].first==v){have|=Tedge[ts[i].second];++i;}if(i<ts.size())penalty+=(v-ts[i].first)*cover(f&~have);else if((f&~have)!=0)return -1;}}
  return relaxed_current()+m-((penalty+rem-1)/rem);
 }
 void change(int t,int d){mult[t]+=d;for(auto [i,c]:affected[t])P[i].cnt[c]+=d;}
 I exact(){I z=chosen.size();for(auto&p:P){if(p.k==1){int d=p.cnt[0];z+=1+d+I(d)*(d-1)/2;continue;}I w=1;for(int i=0;i<p.k-1;++i)w*=p.cnt[i];if(!w)continue;I q=1+p.cnt[p.k-1]+p.cnt[p.k];for(int t:chosen)if(p.cat[t]==p.k-1)for(int u:chosen)if(p.cat[u]==p.k){bool ok=true;for(U x=T[t];x;x&=x-1)for(U y=T[u];y;y&=y-1)if(dist[__builtin_ctz(x)][__builtin_ctz(y)]<p.k-1)ok=false;if(ok)++q;}z+=w*q;}return z;}
 vector<U> incidence(){vector<U>g(n);for(int j=0;j<s;++j)for(int i=0;i<r;++i)if(T[chosen[j]]>>i&1){g[i]|=1u<<(r+j);g[r+j]|=1u<<i;}return g;}
 I bfs_score(const vector<U>&g){I z=n;for(int u=0;u<n;++u){vector<int>d(n,-1);vector<I>w(n);vector<int>q{u};d[u]=0;w[u]=1;for(size_t j=0;j<q.size();++j){int a=q[j];for(U x=g[a];x;x&=x-1){int b=__builtin_ctz(x);if(d[b]<0){d[b]=d[a]+1;q.push_back(b);}if(d[b]==d[a]+1)w[b]+=w[a];}}assert((int)q.size()==n);for(int v=u+1;v<n;++v)z+=w[v];}return z;}
 bool canonical(const vector<U>&g){auto w=target_widths(n);for(int u=0;u<n;++u){vector<int>d(n,-1),q{u};d[u]=0;for(size_t i=0;i<q.size();++i)for(U x=g[q[i]];x;x&=x-1){int v=__builtin_ctz(x);if(d[v]<0){d[v]=d[q[i]]+1;q.push_back(v);}}assert((int)q.size()==n);int k=*max_element(d.begin(),d.end())+1;if(k!=(int)w.size())continue;vector<int>ww(k);for(int x:d)++ww[x];if(ww!=w)continue;bool ok=true;for(int i=0;i<n;++i){int degree=(d[i]>0?w[d[i]-1]:0)+(d[i]+1<k?w[d[i]+1]:0);if(__builtin_popcount(g[i])!=degree)ok=false;}if(ok)return true;}return false;}
 void leaf(){++leaves;I z=exact();best=max(best,z);auto g=incidence();assert(z==bfs_score(g));if(z<K)return;if(z==K&&canonical(g)){++ties;return;}fail=true;cerr<<"WITNESS n "<<n<<" r "<<r<<" H "<<hexW(H)<<" score "<<z<<" columns";for(int t:chosen)cerr<<" "<<T[t];cerr<<endl;}
 void dfs(int rem,W f,Bits allow){++nodes;if(fail)return;if(cover(f)>rem||outside(f,allow)||(rem&&!allow.any())){++feasPrunes;return;}if(!rem){assert(!f);leaf();return;}
  if((mode&4)&&!deletion_filter(rem,f,allow,K-target(n-1))){++feasPrunes;return;}
  I b=basic_upper(rem,f,allow,false);if(b<K){++pathPrunes;return;}
  if((mode&1)&&f){b=basic_upper(rem,f,allow,true);if(b<K){++pathPrunes;return;}}
  if((mode&2)&&rem>=2){I m=marginal_upper(rem,f,allow);if(m<K){++margPrunes;return;}}
  if(f){int e=-1,num=100000;for(W x=f;x;x&=x-1){int i=ctzW(x),c=(edgeTypes[i]&allow).count();if(c<num){e=i;num=c;}}assert(e>=0&&num>0);Bits cand=edgeTypes[e]&allow;
   // Choose the least type of the remaining multiset covering e. As we
   // try later alternatives, earlier types covering e are forbidden.
   cand.each([&](int t){if(fail)return;change(t,1);chosen.push_back(t);dfs(rem-1,f&~Tedge[t],allow);chosen.pop_back();change(t,-1);allow.clear(t);});
  }else{
   // No coverage obligation: ordinary sorted multiset enumeration.
   Bits cand=allow;cand.each([&](int t){if(fail)return;change(t,1);chosen.push_back(t);dfs(rem-1,0,allow);chosen.pop_back();change(t,-1);allow.clear(t);});
  }
 }
};
// Every full H with score >= K and diameter <= 8 has a chain of induced
// row deletions, each satisfying the inverse-survival weighted threshold.
struct Generator{
 const vector<vector<W>>&base;int n,r,s;I K,gap;vector<W>cand;
 I highProfiles=0;vector<int>width;
 Generator(const vector<vector<W>>&b,int N,int R):base(b),n(N),r(R),s(N-R),K(target(N)),gap(K-target(N-1)){}
 bool root_test(const vector<U>&h,int target_r,int D,bool final,bool maxdiam=false){RootCap cap(h,s,target_r,D);if(!cap.evaluate(K,final?gap:0,-1,false))return false;if(maxdiam&&cap.maxd>D)return false;RootCap mc(h,s,target_r,D);return mc.evaluate(K,final?gap:0,-1,true);}
 void low(){int start=min(r,9),D=min(r-1,8);vector<W>hs=base[start];for(int q=start;q<=r;++q){I raw=0;if(q>start){vector<W>out;for(W h:hs){auto a=graph(q-1,h);a.push_back(0);for(U b=0;b<(1u<<(q-1));++b){a[q-1]=b;for(int u=0;u<q-1;++u)a[u]=(a[u]&((1u<<(q-1))-1))|((b>>u&1)<<(q-1));++raw;out.push_back(canon_fast(a,false));}}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());hs=move(out);}
  vector<W>next;I tested=0,basicPass=0;for(W h:hs){auto a=graph(q,h);if(q==r&&!connected(a))continue;++tested;RootCap cap(a,s,r,D);if(!cap.evaluate(K,q==r?gap:0,-1,false))continue;if(q==r&&cap.maxd>D)continue;++basicPass;RootCap mc(a,s,r,D);if(!mc.evaluate(K,q==r?gap:0,-1,true))continue;next.push_back(h);}cout<<"n "<<n<<" split "<<r<<","<<s<<" low q "<<q<<" raw "<<raw<<" generated "<<hs.size()<<" tested "<<tested<<" basic "<<basicPass<<" retained "<<next.size()<<endl;hs=move(next);if(hs.empty())break;
 }cand=move(hs);}
 // Exclude large half-square diameter by root deletion and BFS widths.
 // A clique spans at most two adjacent BFS layers and covers at most one
 // transition. For a path whose farthest row is at level j, the d-j-1
 // later transitions reserve that many unmarked columns.
 I width_cap()const{int d=width.size()-1,b=s-max(0,d-1);assert(b>=0);I z=1+b+I(b)*(b-1)/2;
  for(int j=1;j<=d;++j){I count=1;for(int u=1;u<=j;++u)count*=width[u];z+=count*RootCap::prod(j+2,s-max(0,d-j-1)+2);}
  for(int i=1;i<=d;++i)for(int j=i;j<=d;++j){I count=1;for(int u=1;u<=i;++u)count*=width[u]*(width[u]-1);for(int u=i+1;u<=j;++u)count*=width[u];if(i==j){assert(count%2==0);count/=2;}z+=count*RootCap::prod(i+j+2,s-max(0,d-j-1)+2);}
  return z;}
 I highMax=0;
 void compositions(int rem,int layers){if(layers==0){assert(rem==0);++highProfiles;highMax=max(highMax,width_cap());return;}for(int w=(layers==1?rem:1);w<=rem-layers+1;++w){width.push_back(w);compositions(rem-w,layers-1);width.pop_back();}}
 bool high(){for(int d=9;d<r;++d){width={1};I p=highProfiles;highMax=0;compositions(r-1,d);cout<<"n "<<n<<" split "<<r<<","<<s<<" high d "<<d<<" profiles "<<highProfiles-p<<" Jcap "<<highMax<<" gap "<<gap<<endl;if(highMax>=gap)return false;}return true;}
 bool solve(){low();if(!high()){cerr<<"HIGH DIAMETER OPEN "<<n<<" "<<r<<endl;return false;}sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());I nodes=0,leaves=0,ties=0,best=0,search=0;for(W h:cand){Solver q(n,r,h,7);if(q.cover(q.full)>s)continue;I u=q.basic_upper(s,q.full,q.all,false);if(u<K)continue;++search;q.dfs(s,q.full,q.all);if(q.fail)return false;nodes+=q.nodes;leaves+=q.leaves;ties+=q.ties;best=max(best,q.best);}cout<<"n "<<n<<" split "<<r<<","<<s<<" FINAL candidates "<<cand.size()<<" searched "<<search<<" nodes "<<nodes<<" leaves "<<leaves<<" bestleaf "<<best<<" ties "<<ties<<endl;totalTies=ties;return true;}
 I totalTies=0;
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):20,hi=argc>2?atoi(argv[2]):lo,first=argc>3?atoi(argv[3]):1,last=argc>4?atoi(argv[4]):15;assert(lo>=20&&hi<=30&&lo<=hi&&first>=1&&last<=15);vector<vector<W>>base(10);base[1]={0};int known[10]={0,1,2,4,11,34,156,1044,12346,274668};for(int q=2;q<=min(9,hi/2);++q){base[q]=extend(base[q-1],q);assert(int(base[q].size())==known[q]);cout<<"base "<<q<<" graphs "<<base[q].size()<<endl;}
 for(int n=lo;n<=hi;++n){I ties=0;for(int r=first;r<=min(last,n/2);++r){Generator g(base,n,r);if(!g.solve())return 1;ties+=g.totalTies;}if(first==1&&last>=n/2){assert(ties>0);cout<<"ORDER "<<n<<" K "<<target(n)<<" canonical equality leaves "<<ties<<" PASS"<<endl;}}
}

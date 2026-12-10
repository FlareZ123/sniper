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
using U=uint32_t;using W=uint64_t;using I=int64_t;
constexpr int MAXR=9, MAXT=(1<<MAXR)-1, NW=(MAXT+63)/64, MAXC=MAXR+1;
struct Bits{
 array<W,NW> a{};
 void set(int i){a[i>>6]|=W(1)<<(i&63);} void clear(int i){a[i>>6]&=~(W(1)<<(i&63));}
 bool get(int i)const{return a[i>>6]>>(i&63)&1;}
 bool any()const{for(W x:a)if(x)return true;return false;}
 int count()const{int z=0;for(W x:a)z+=__builtin_popcountll(x);return z;}
 bool intersects(const Bits&b)const{for(int i=0;i<NW;++i)if(a[i]&b.a[i])return true;return false;}
 Bits operator&(const Bits&b)const{Bits c;for(int i=0;i<NW;++i)c.a[i]=a[i]&b.a[i];return c;}
 Bits operator|(const Bits&b)const{Bits c;for(int i=0;i<NW;++i)c.a[i]=a[i]|b.a[i];return c;}
 Bits minus(const Bits&b)const{Bits c;for(int i=0;i<NW;++i)c.a[i]=a[i]&~b.a[i];return c;}
 template<class F> void each(F f)const{for(int i=0;i<NW;++i){W x=a[i];while(x){int j=__builtin_ctzll(x);x&=x-1;f(64*i+j);}}}
};
vector<U> graph(int r,W mask){vector<U>a(r);int e=0;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j,++e)if(mask>>e&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
W mask_of(const vector<U>&a,const vector<int>&p){int r=a.size(),e=0;W m=0;for(int i=0;i<r;++i)for(int j=i+1;j<r;++j,++e)if(a[p[i]]>>p[j]&1)m|=W(1)<<e;return m;}
// Canonical exact degree-refinement partition, then all within-class orders.
W canon(const vector<U>&a){int r=a.size();vector<int>c(r),q(r);for(;;){int k=*max_element(c.begin(),c.end())+1;vector<vector<int>>sig(r,vector<int>(k+1));for(int i=0;i<r;++i){sig[i][0]=c[i];for(int j=0;j<r;++j)if(a[i]>>j&1)++sig[i][1+c[j]];}
 vector<vector<int>> uniq=sig;sort(uniq.begin(),uniq.end());uniq.erase(unique(uniq.begin(),uniq.end()),uniq.end());for(int i=0;i<r;++i)q[i]=lower_bound(uniq.begin(),uniq.end(),sig[i])-uniq.begin();if(q==c)break;c=q;}
 vector<vector<int>>cl(*max_element(c.begin(),c.end())+1);for(int i=0;i<r;++i)cl[c[i]].push_back(i);vector<int>p;W best=~W(0);
 function<void(int)>rec=[&](int i){if(i==(int)cl.size()){best=min(best,mask_of(a,p));return;}auto& v=cl[i];do{p.insert(p.end(),v.begin(),v.end());rec(i+1);p.resize(p.size()-v.size());}while(next_permutation(v.begin(),v.end()));};rec(0);assert(best!=~W(0));return best;}
vector<W> extend(const vector<W>&prev,int r){set<W>out;for(W h:prev){auto a=graph(r-1,h);a.push_back(0);for(U b=0;b<(1u<<(r-1));++b){a[r-1]=b;for(int i=0;i<r-1;++i)a[i]=(a[i]&((1u<<(r-1))-1))|((b>>i&1)<<(r-1));out.insert(canon(a));}}return {out.begin(),out.end()};}
bool connected(const vector<U>&a){U seen=1,old=0;while(seen!=old){old=seen;for(int i=0;i<(int)a.size();++i)if(old>>i&1)seen|=a[i];}return seen==((1u<<a.size())-1);}
I target(int n){I z=1;int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;assert(k>=0);for(int i=0;i<k;++i)z*=3;return n%3==0?(121*z+66*k-9)/4:n%3==1?(529*z+66*k+31)/4:(253*z+66*k+11)/4;}
vector<int> target_widths(int n){int k=n%3==0?(n-6)/3:n%3==1?(n-10)/3:(n-8)/3;vector<int>w{1,2};if(n%3==1)w.push_back(2);for(int i=0;i<k;++i)w.push_back(3);w.push_back(2);if(n%3!=0)w.push_back(2);w.push_back(1);return w;}
struct Path{vector<int>rows;int k,cnum;array<int,MAXC>cnt{};array<Bits,MAXC> cats{};Bits marked;vector<int8_t> cat;vector<Bits>compat;};
struct Solver{
 int n,r,s,nt,ne,mode;I K;W H,full;vector<U>a,T;vector<W>edge,Tedge,maxCover;vector<vector<W>>edgeCover;
 vector<Bits>edgeTypes;vector<vector<int>>dist;vector<Path>P;vector<vector<pair<int,int>>>affected;vector<int>mult,chosen;Bits all;
 unordered_map<W,int>memo;I nodes=0,leaves=0,ties=0,best=0,feasPrunes=0,pathPrunes=0,margPrunes=0,initialU=-1;bool fail=false;int maxd=0;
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
 void addpath(const vector<int>&v){Path p;p.rows=v;p.k=v.size();p.cnum=p.k==1?1:p.k+1;p.cat.assign(nt,-1);p.compat.resize(nt);int k=p.k;
  for(int j=0;j<nt;++j){U t=T[j];int c=-1;if(k==1){if(t>>v[0]&1)c=0;}else{
   for(int i=0;i<k-1;++i)if((t>>v[i]&1)&&(t>>v[i+1]&1)){assert(c==-1);c=i;}
   if(t>>v.front()&1){bool ok=true;for(int u=0;u<r;++u)if((t>>u&1)&&dist[u][v.back()]<k-1)ok=false;if(ok){assert(c==-1);c=k-1;}}
   if(t>>v.back()&1){bool ok=true;for(int u=0;u<r;++u)if((t>>u&1)&&dist[u][v.front()]<k-1)ok=false;if(ok){assert(c==-1);c=k;}}
  }p.cat[j]=c;if(c>=0){p.cats[c].set(j);p.marked.set(j);}}
  if(k>1)p.cats[k-1].each([&](int i){p.cats[k].each([&](int j){bool ok=true;for(int u=0;u<r;++u)if(T[i]>>u&1)for(int v=0;v<r;++v)if((T[j]>>v&1)&&dist[u][v]<k-1)ok=false;if(ok)p.compat[i].set(j);});});P.push_back(move(p));
 }
 int cover(W f){auto it=memo.find(f);if(it!=memo.end())return it->second;int e=-1;for(W x=f;x;x&=x-1){int i=__builtin_ctzll(x);if(e<0||edgeCover[i].size()<edgeCover[e].size())e=i;}assert(e>=0);int b=100;for(W c:edgeCover[e])b=min(b,1+cover(f&~c));memo.emplace(f,b);return b;}
 W outside(W f,const Bits&g){W z=0;for(W x=f;x;x&=x-1){int i=__builtin_ctzll(x);if(!edgeTypes[i].intersects(g))z|=W(1)<<i;}return z;}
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
 I relaxed_current(){I z=chosen.size();for(auto&p:P){if(p.k==1){int d=p.cnt[0];z+=1+d+I(d)*(d-1)/2;}else{I w=1;for(int i=0;i<p.cnum;++i)w*=p.cnt[i]+(i>=p.k-1);z+=w;}}return z;}
 // Averaged insertion-order marginal cap for the relaxed path polynomial.
 I marginal_upper(int rem,W f,const Bits&allow){if(!rem)return relaxed_current();array<I,MAXT> M{};allow.each([&](int t){M[t]=rem;});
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
 I exact(){I z=chosen.size();for(auto&p:P){if(p.k==1){int d=p.cnt[0];z+=1+d+I(d)*(d-1)/2;continue;}I w=1;for(int i=0;i<p.k-1;++i)w*=p.cnt[i];if(!w)continue;I q=1+p.cnt[p.k-1]+p.cnt[p.k];for(int t:chosen)if(p.cat[t]==p.k-1)p.compat[t].each([&](int u){q+=mult[u];});z+=w*q;}return z;}
 vector<U> incidence(){vector<U>g(n);for(int j=0;j<s;++j)for(int i=0;i<r;++i)if(T[chosen[j]]>>i&1){g[i]|=1u<<(r+j);g[r+j]|=1u<<i;}return g;}
 I bfs_score(const vector<U>&g){I z=n;for(int u=0;u<n;++u){vector<int>d(n,-1);vector<I>w(n);vector<int>q{u};d[u]=0;w[u]=1;for(size_t j=0;j<q.size();++j){int a=q[j];for(U x=g[a];x;x&=x-1){int b=__builtin_ctz(x);if(d[b]<0){d[b]=d[a]+1;q.push_back(b);}if(d[b]==d[a]+1)w[b]+=w[a];}}assert((int)q.size()==n);for(int v=u+1;v<n;++v)z+=w[v];}return z;}
 bool canonical(const vector<U>&g){auto w=target_widths(n);for(int u=0;u<n;++u){vector<int>d(n,-1),q{u};d[u]=0;for(size_t i=0;i<q.size();++i)for(U x=g[q[i]];x;x&=x-1){int v=__builtin_ctz(x);if(d[v]<0){d[v]=d[q[i]]+1;q.push_back(v);}}assert((int)q.size()==n);int k=*max_element(d.begin(),d.end())+1;if(k!=(int)w.size())continue;vector<int>ww(k);for(int x:d)++ww[x];if(ww!=w)continue;bool ok=true;for(int i=0;i<n;++i){int degree=(d[i]>0?w[d[i]-1]:0)+(d[i]+1<k?w[d[i]+1]:0);if(__builtin_popcount(g[i])!=degree)ok=false;}if(ok)return true;}return false;}
 void leaf(){++leaves;I z=exact();best=max(best,z);auto g=incidence();assert(z==bfs_score(g));if(z<K)return;if(z==K&&canonical(g)){++ties;return;}fail=true;cerr<<"WITNESS n "<<n<<" r "<<r<<" H "<<H<<" score "<<z<<" columns";for(int t:chosen)cerr<<" "<<T[t];cerr<<endl;}
 void dfs(int rem,W f,Bits allow){++nodes;if(fail)return;if(cover(f)>rem||outside(f,allow)||(rem&&!allow.any())){++feasPrunes;return;}if(!rem){assert(!f);leaf();return;}
  I b=basic_upper(rem,f,allow,false);if(b<K){++pathPrunes;return;}
  if((mode&1)&&f){b=basic_upper(rem,f,allow,true);if(b<K){++pathPrunes;return;}}
  if((mode&2)&&rem>=2){I m=marginal_upper(rem,f,allow);if(m<K){++margPrunes;return;}}
  if(f){int e=-1,num=100000;for(W x=f;x;x&=x-1){int i=__builtin_ctzll(x),c=(edgeTypes[i]&allow).count();if(c<num){e=i;num=c;}}assert(e>=0&&num>0);Bits cand=edgeTypes[e]&allow;
   // Choose the least type of the remaining multiset covering e. As we
   // try later alternatives, earlier types covering e are forbidden.
   cand.each([&](int t){if(fail)return;change(t,1);chosen.push_back(t);dfs(rem-1,f&~Tedge[t],allow);chosen.pop_back();change(t,-1);allow.clear(t);});
  }else{
   // No coverage obligation: ordinary sorted multiset enumeration.
   Bits cand=allow;cand.each([&](int t){if(fail)return;change(t,1);chosen.push_back(t);dfs(rem-1,0,allow);chosen.pop_back();change(t,-1);allow.clear(t);});
  }
 }
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):16,first=argc>2?atoi(argv[2]):1,last=argc>3?atoi(argv[3]):n/2,mode=argc>4?atoi(argv[4]):3;int shard=argc>5?atoi(argv[5]):0,shards=argc>6?atoi(argv[6]):1;assert(n>=15&&n<=19&&first>=1&&last<=min(MAXR,n/2)&&first<=last&&shards>=1&&shard>=0&&shard<shards);vector<W>hs{0};int known[10]={0,1,2,4,11,34,156,1044,12346,274668},conn[10]={0,1,1,2,6,21,112,853,11117,261080};
 for(int r=1;r<=last;++r){if(r>1)hs=extend(hs,r);assert((int)hs.size()==known[r]);if(r<first)continue;I cc=0,visited=0,complete=0,infeasible=0,initial=0,searched=0,nodes=0,leaves=0,ties=0,best=0,feas=0,prune=0,marg=0;for(W h:hs){if(!connected(graph(r,h)))continue;I idx=cc++;if(idx%shards!=shard)continue;++visited;
  // Complete H forces diameter <=4. The independent short_diameter18.cpp
  // integer convolution certifies D=4 U<K for every order 15..19.
  if(h==((W(1)<<(r*(r-1)/2))-1)){++complete;continue;}
  Solver q(n,r,h,mode);if(q.cover(q.full)>q.s){++infeasible;continue;}I u=q.basic_upper(q.s,q.full,q.all,false);if(u<q.K){++initial;continue;}q.initialU=u;q.dfs(q.s,q.full,q.all);if(q.fail)return 1;++searched;nodes+=q.nodes;leaves+=q.leaves;ties+=q.ties;best=max(best,q.best);feas+=q.feasPrunes;prune+=q.pathPrunes;marg+=q.margPrunes;
  if(idx%100==0&&r>=8)cerr<<"progress "<<r<<" "<<idx<<" nodes "<<nodes<<" H "<<h<<endl;
 }assert(cc==conn[r]);assert(visited==complete+infeasible+initial+searched);cout<<"n "<<n<<" split "<<r<<","<<n-r<<" shard "<<shard<<"/"<<shards<<" allH "<<hs.size()<<" connected "<<cc<<" visited "<<visited<<" complete "<<complete<<" infeasible "<<infeasible<<" initial "<<initial<<" searched "<<searched<<" nodes "<<nodes<<" feasible-prunes "<<feas<<" path-prunes "<<prune<<" marginal-prunes "<<marg<<" leaves "<<leaves<<" bestleaf "<<best<<" ties "<<ties<<endl;}
 return 0;
}

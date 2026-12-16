#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;using Edge=pair<int,int>;using Row=array<int,5>;using Bits=bitset<128>;
const int M=5;
struct Solver{
 int n; vector<int> g,s,out; Mask sm=0,full;vector<Edge> opt;vector<int> active; array<int,32> idx,center;
 vector<vector<int>> adj,edg; vector<int8_t> dp;unordered_map<uint64_t,int> sparse;Row f;array<Bits,M> fs;Bits badSupport;bool bad=false;uint64_t states=0,calls=0;
 vector<pair<Bits,vector<Row>>> seeds; vector<Bits> pairbad,conflicts; vector<vector<int>> cfindex; Bits all; vector<Mask> baseAdj,optionalAdj; int eno[32][32];
 uint64_t searchNodes=0,oracleCalls=0,oracleNodes=0,memoHits=0,conflictHits=0; bool report=false;
 Solver(vector<int> g0):g(g0){n=M+accumulate(g.begin(),g.end(),0);int p=0;for(int a:g){s.push_back(p);sm|=1u<<p;p++;while(a--)out.push_back(p++);}assert(p==n&&n<=30);full=(1u<<n)-1;}
 static bool valid(Row r){sort(r.begin(),r.end());for(int j=0;j<M;j++)if(r[j]<j)return false;return true;}
 void build(int w,const vector<Edge>& E,const vector<int>* ids=nullptr){Mask a=sm|(1u<<w);for(auto [x,y]:E)a|=(1u<<x)|(1u<<y);active.clear();idx.fill(-1);center.fill(-1);for(int i=0;i<n;i++)if(a>>i&1u){idx[i]=active.size();active.push_back(i);}int k=active.size();adj.assign(k,vector<int>(k));edg.assign(k,vector<int>(k,-1));auto add=[&](int x,int y,int z,int id=-1){if(z>adj[x][y]){adj[x][y]=adj[y][x]=z;edg[x][y]=edg[y][x]=id;}};for(int i=0;i<k;i++){int j=(i+1)%k;add(i,j,(active[j]-active[i]+n)%n);}for(int i=0;i<M;i++){center[idx[s[i]]]=i;for(int j=0;j<i;j++)add(idx[s[i]],idx[s[j]],1);}for(int i=0;i<(int)E.size();i++){auto[x,y]=E[i];add(idx[x],idx[y],1,ids?(*ids)[i]:-1);}if(k<=17)dp.assign((size_t(1)<<k)*k,-1);else sparse.clear();}
 void dfs(Mask mask,int u,int len,Bits supp){int k=active.size();size_t key=size_t(mask)*k+u;if(k<=17){auto &v=dp[key];if(v>=len)return;v=len;}else{auto it=sparse.find(key);if(it!=sparse.end()&&it->second>=len)return;sparse[key]=len;}++states;int j=center[u];if(j>=0&&n-1-len<f[j]){f[j]=n-1-len;fs[j]=supp;if(!valid(f)){bad=true;badSupport.reset();for(int d=0;d<M-1;d++){int count=0;Bits b;for(int t=0;t<M;t++)if(f[t]<=d){count++;b|=fs[t];}if(count>d+1){badSupport=b;break;}}return;}}for(int v=0;v<k;v++)if(!(mask>>v&1u)&&adj[u][v]){Bits b=supp;if(edg[u][v]>=0)b.set(edg[u][v]);dfs(mask|(1u<<v),v,len+adj[u][v],b);if(bad)return;}}
 bool rows(const vector<Edge>&E,vector<Row>&rs,const vector<Row>* upper=nullptr,const vector<int>* ids=nullptr){rs.resize(n);for(int w:out){++calls;build(w,E,ids);bad=false;if(upper)f=(*upper)[w];else f.fill(n);for(auto& x:fs)x.reset();int i=idx[w];dfs(1u<<i,i,0,Bits{});if(bad)return false;rs[w]=f;}return true;}
 vector<Edge> allowed(const vector<Row>&base){vector<Edge> E;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(y!=x+1&&!(x==0&&y==n-1)&&!((sm>>x&1u)&&(sm>>y&1u))){vector<Row> rs;if(rows({{x,y}},rs,&base))E.emplace_back(x,y);}return E;}
 void setup(vector<Row>&base){opt=allowed(base);int p=opt.size();assert(p<=128);pairbad.assign(p,Bits{});cfindex.assign(p,{});baseAdj.assign(n,0);optionalAdj.assign(n,0);for(int i=0;i<n;i++)for(int j=0;j<n;j++)eno[i][j]=-1;auto add=[&](int x,int y){baseAdj[x]|=1u<<y;baseAdj[y]|=1u<<x;};for(int i=0;i<n;i++)add(i,(i+1)%n);for(int i=0;i<M;i++)for(int j=0;j<i;j++)add(s[i],s[j]);all.reset();for(int i=0;i<p;i++){all.set(i);auto[x,y]=opt[i];eno[x][y]=eno[y][x]=i;optionalAdj[x]|=1u<<y;optionalAdj[y]|=1u<<x;}for(int i=0;i<p;i++){Bits b;b.set(i);vector<Row> rs;assert(rows({opt[i]},rs,&base));seeds.emplace_back(b,move(rs));}for(int i=0;i<p;i++)for(int j=0;j<i;j++){vector<Row> rs;if(!rows({opt[i],opt[j]},rs,&base)){pairbad[i].set(j);pairbad[j].set(i);}else{Bits b;b.set(i);b.set(j);seeds.emplace_back(b,move(rs));}}}
 bool subset(const Bits&a,const Bits&b){return (a&b)==a;}
 void learn(const Bits& C){for(auto &x:conflicts)if(subset(x,C))return;int k=conflicts.size();conflicts.push_back(C);for(int i=0;i<(int)opt.size();i++)if(C[i])cfindex[i].push_back(k);if(C.count()==2){int a=-1,b=-1;for(int i=0;i<(int)opt.size();i++)if(C[i]){if(a<0)a=i;else b=i;}pairbad[a].set(b);pairbad[b].set(a);}}
 bool reduce(const Bits&C,Bits& avail){avail=all;for(int i=0;i<(int)opt.size();i++)if(C[i]){if((C&pairbad[i]).any())return false;avail&=~pairbad[i];}for(auto &x:conflicts){Bits miss=x&~C;if(miss.none())return false;if(miss.count()==1)avail&=~miss;}return true;}
 bool addEdge(Bits& C,Bits& avail,int e){if(C[e])return true;if(!avail[e])return false;C.set(e);avail&=~pairbad[e];for(int j:cfindex[e]){Bits miss=conflicts[j]&~C;if(miss.none())return false;if(miss.count()==1)avail&=~miss;}return true;}
 struct Key{uint64_t q;Bits C;bool operator==(const Key&o)const{return q==o.q&&C==o.C;}};struct KH{size_t operator()(const Key&k)const{return hash<Bits>{}(k.C)^(k.q*0x9e3779b97f4a7c15ULL);}};
 unordered_set<Key,KH> memo;Bits found;int need,targ;int path[32];int start;Bits initial;Mask tnb,initialRot;int cap;
 Mask neigh(int v,Mask allowedVertices,const Bits& avail){Mask a=baseAdj[v]&allowedVertices;Mask b=optionalAdj[v]&allowedVertices;while(b){int u=__builtin_ctz(b);b&=b-1;if(avail[eno[v][u]])a|=1u<<u;}return a;}
 bool feasible(Mask mask,int v,int depth,const Bits& avail){Mask keep=(full&~mask)|(1u<<v);int must=need-depth+1; if(__builtin_popcount(keep)<must)return false;
   // Iterative deletion of vertices which cannot be internal on a v-targ path.
   bool changed=true;while(changed){changed=false;Mask x=keep&~((1u<<v)|(1u<<targ));while(x){int u=__builtin_ctz(x);x&=x-1;if(__builtin_popcount(neigh(u,keep,avail))<2){keep&=~(1u<<u);changed=true;}}if(__builtin_popcount(keep)<must)return false;}
   if(!(neigh(v,keep,avail))||!(neigh(targ,keep,avail)))return false;
   Mask reach=1u<<v,q=reach;while(q){int u=__builtin_ctz(q);q&=q-1;Mask a=neigh(u,keep,avail)&~reach;reach|=a;q|=a;}return (reach>>targ&1u)&&__builtin_popcount(reach)>=must;
 }
 bool walk(Mask mask,int v,int depth,Bits C,Bits avail,Mask rot){++oracleNodes;path[depth-1]=v;if(v==targ){if(depth<need)return false;found=C;return true;}Mask rem=full&~mask;Mask nb=neigh(v,rem,avail);if(depth+1<need)nb&=~(1u<<targ);if(!nb)return false;
   Key key{(uint64_t(rot)<<35)|(uint64_t(mask)<<5)|uint64_t(v),C};if(memo.find(key)!=memo.end()){memoHits++;return false;}
   if((depth>n/3 || __builtin_popcount(nb)<=2)&&!feasible(mask,v,depth,avail)){if(memo.size()<200000)memo.insert(key);return false;}
   // Base edges first, then already-chosen optional, then new optional.
   Mask b=nb&baseAdj[v];for(int phase=0;phase<3;phase++){Mask q=phase==0?b:nb&~b;while(q){int u=__builtin_ctz(q);q&=q-1;int e=eno[v][u];if(phase>0&&((phase==1)!=bool(C[e])))continue;Bits c=C,a=avail;if(e>=0&&!addEdge(c,a,e))continue;Mask rr=rot;if((sm>>u&1u)&&(tnb>>v&1u))rr|=1u<<u;if(__builtin_popcount(rr)>cap)continue;if(walk(mask|(1u<<u),u,depth+1,c,a,rr))return true;}}
   if(memo.size()<200000)memo.insert(key);return false;
 }
 bool oracle(const Bits&C,const Bits& avail,int w,int t,int d,const Row& row,Bits& supp){++oracleCalls;targ=t;need=n-d;start=w;initial=C;cap=d+1;tnb=baseAdj[t];for(int i=0;i<(int)opt.size();i++)if(C[i]){auto[x,y]=opt[i];if(x==t)tnb|=1u<<y;if(y==t)tnb|=1u<<x;}initialRot=1u<<t;for(int i=0;i<M;i++)if(row[i]<=d)initialRot|=1u<<s[i];if(__builtin_popcount(initialRot)>cap)return false;memo.clear();if(!walk(1u<<w,w,1,C,avail,initialRot))return false;supp=found;return true;}
 vector<Bits> family;
 bool hasSupport(const Bits&C){for(auto &x:family)if(subset(x,C))return true;return false;}
 void addSupport(const Bits&C){if(hasSupport(C))return;family.erase(remove_if(family.begin(),family.end(),[&](const Bits&x){return subset(C,x);}),family.end());family.push_back(C);}
 void enumerateWalk(Mask mask,int v,int depth,Bits C,Bits avail,Mask rot){++oracleNodes;if(hasSupport(C))return;if(v==targ){if(depth>=need)addSupport(C);return;}Mask rem=full&~mask;Mask nb=neigh(v,rem,avail);if(depth+1<need)nb&=~(1u<<targ);if(!nb)return;
   Key key{(uint64_t(rot)<<35)|(uint64_t(mask)<<5)|uint64_t(v),C};if(memo.find(key)!=memo.end())return;
   if((depth>n/3 || __builtin_popcount(nb)<=2)&&!feasible(mask,v,depth,avail)){if(memo.size()<200000) memo.insert(key);return;}
   Mask b=nb&baseAdj[v];for(int phase=0;phase<3;phase++){Mask q=phase==0?b:nb&~b;while(q){int u=__builtin_ctz(q);q&=q-1;int e=eno[v][u];if(phase>0&&((phase==1)!=bool(C[e])))continue;Bits c=C,a=avail;if(e>=0&&!addEdge(c,a,e))continue;Mask rr=rot;if((sm>>u&1u)&&(tnb>>v&1u))rr|=1u<<u;if(__builtin_popcount(rr)>cap)continue;enumerateWalk(mask|(1u<<u),u,depth+1,c,a,rr);}}
   if(memo.size()<200000)memo.insert(key);
 }
 void enumerateSupport(int w,int t,int d,const Row& row){targ=t;need=n-d;start=w;cap=d+1;tnb=baseAdj[t];initialRot=1u<<t;for(int i=0;i<M;i++)if(row[i]<=d)initialRot|=1u<<s[i];if(__builtin_popcount(initialRot)>cap)return;memo.clear();enumerateWalk(1u<<w,w,1,Bits{},all,initialRot);}
 bool exactRows(const Bits& C,vector<Row>& rs){vector<Edge>E;vector<int> ids;for(int i=0;i<(int)opt.size();i++)if(C[i]){E.push_back(opt[i]);ids.push_back(i);}return rows(E,rs,nullptr,&ids);}
 bool solve(const Bits&C,vector<Row>* parent,Bits& solution){++searchNodes;Bits avail;if(!reduce(C,avail)){conflictHits++;return false;}vector<Row> rs;if(parent)rs=*parent;else if(!exactRows(C,rs)){assert(subset(badSupport,C));learn(badSupport);return false;}
   vector<array<int,4>> ties;for(int w:out)for(int a=0;a<M;a++)for(int b=a+1;b<M;b++)if(rs[w][a]==rs[w][b])ties.push_back({rs[w][a]-1,w,a,b});if(ties.empty()){solution=C;return true;}sort(ties.begin(),ties.end());
   // Scan the distinct tied endpoint queries at shallow nodes. The oracle
   // has exact pair/higher-conflict and endpoint-rotation pruning.
   auto [d,w,a,b]=ties.front();assert(d>=0);
   Bits seed;bool haveSeed=false;int bestScore=100000;
   if(C.count()<=3){
     map<array<int,3>,pair<bool,Bits>> cache;
     auto query=[&](int dd,int ww,int tt)->pair<bool,Bits>{array<int,3> k{dd,ww,tt};auto it=cache.find(k);if(it!=cache.end())return it->second;Bits x;bool ok=oracle(C,avail,ww,s[tt],dd,rs[ww],x);return cache.emplace(k,make_pair(ok,x)).first->second;};
     for(auto [dd,ww,aa,bb]:ties){auto [pa,xa]=query(dd,ww,aa);auto [pb,xb]=query(dd,ww,bb);if(!pa&&!pb){learn(C);return false;}Bits x=pa&&(!pb||xa.count()<=xb.count())?xa:xb;int score=(pa&&pb?1000:0)+10*dd+(int)(x.count()-C.count());if(score<bestScore){bestScore=score;d=dd;w=ww;a=aa;b=bb;seed=x;haveSeed=true;}}
   }
   while(reduce(C,avail)){
     Bits X;if(haveSeed){X=seed;haveSeed=false;}else if(!oracle(C,avail,w,s[a],d,rs[w],X)&&!oracle(C,avail,w,s[b],d,rs[w],X)){learn(C);return false;}
     assert(subset(C,X)&&X!=C);
     if(solve(X,nullptr,solution))return true;
     // Failed recursive search learned a conflict contained in X, or
     // detected an existing one. The next oracle cannot return X again.
     bool blocked=false;for(auto& f:conflicts)if(subset(f,X)){blocked=true;break;}if(!blocked){for(int i=0;i<(int)opt.size();i++)if(X[i]&&(X&pairbad[i]).any()){blocked=true;break;}}assert(blocked);
     if(report&&searchNodes%1000==0)cerr<<"progress nodes="<<searchNodes<<" conflicts="<<conflicts.size()<<" oracle="<<oracleCalls<<" pathnodes="<<oracleNodes<<endl;
   }
   return false;
 }
};
vector<int> canon(vector<int>g){auto b=g;for(int d=0;d<2;d++){for(int k=0;k<M;k++){b=min(b,g);rotate(g.begin(),g.begin()+1,g.end());}reverse(g.begin(),g.end());}return b;}
set<vector<int>> patterns(int n){set<vector<int>>ans;vector<int>g(M);int G=n-M;function<void(int,int)> rec=[&](int i,int rem){if(i==M){if(rem)return;if(G<M*(M-1)/2+*max_element(g.begin(),g.end())+1)return;ans.insert(canon(g));return;}for(int x=2;x<=rem-2*(M-i-1);x++){g[i]=x;rec(i+1,rem-x);}};rec(0,G);return ans;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):26,ii=argc>2?atoi(argv[2]):138,idx=0;vector<int> g;for(auto a:patterns(n))if(++idx==ii){g=a;break;}assert(!g.empty());Solver s(g);vector<Row> base;if(!s.rows({},base)){cout<<"BASE EXCLUDED\n";return 0;}s.setup(base);cout<<"n="<<n<<" pattern="<<ii<<" g=";for(int a:g)cout<<a<<",";cout<<" allowed="<<s.opt.size()<<" seeds="<<s.seeds.size()<<endl;
 using Families=vector<Bits>;struct Cat{bool ready=false;Families f;};vector<array<vector<Cat>,5>> cat(n);for(int w:s.out)for(int t=0;t<5;t++)cat[w][t].resize(base[w][t]);
 vector<vector<int>> maps;for(int refl=0;refl<2;refl++)for(int k=0;k<n;k++){vector<int>a(n);Mask b=0;for(int x=0;x<n;x++){a[x]=((refl?n-x:x)+k)%n;if(s.sm>>x&1u)b|=1u<<a[x];}if(b==s.sm)maps.push_back(a);}
 auto minimize=[&](Families&f,Bits C){for(auto x:f)if(s.subset(x,C))return;f.erase(remove_if(f.begin(),f.end(),[&](Bits x){return s.subset(C,x);}),f.end());f.push_back(C);};
 unordered_map<Bits,bool> supportGood;for(auto &p:s.seeds)supportGood[p.first]=true;uint64_t cats=0;
 function<Families&(int,int,int)> getCat=[&](int w,int t,int d)->Families&{
   assert(d>=0&&d<base[w][t]);auto &cc=cat[w][t][d];if(cc.ready)return cc.f;
   s.family.clear();for(int k=0;k<d;k++)if(cat[w][t][k].ready)for(auto X:cat[w][t][k].f)minimize(s.family,X);
   for(auto &[X,rr]:s.seeds)if(rr[w][t]<=d)minimize(s.family,X);
   // Seeds are actual paths; even if already conflicting they may safely
   // dominate supersets, which then cannot be DDD completions.
   s.enumerateSupport(w,s.s[t],d,base[w]);Families f;
   for(auto X:s.family){Bits a;if(!s.reduce(X,a))continue;auto it=supportGood.find(X);bool good;if(it==supportGood.end()){vector<Row> rr;good=s.exactRows(X,rr);supportGood[X]=good;if(!good)s.learn(s.badSupport);else if(X.count()<=3)s.seeds.emplace_back(X,move(rr));}else good=it->second;if(good)f.push_back(X);}
   for(auto &mapv:maps){int ww=mapv[w],tt=find(s.s.begin(),s.s.end(),mapv[s.s[t]])-s.s.begin();assert(tt<5&&base[ww][tt]==base[w][t]);auto&dst=cat[ww][tt][d];if(dst.ready)continue;dst.ready=true;for(auto X:f){Bits D;for(int i=0;i<(int)s.opt.size();i++)if(X[i]){auto[x,y]=s.opt[i];x=mapv[x];y=mapv[y];assert(s.eno[x][y]>=0);D.set(s.eno[x][y]);}dst.f.push_back(D);}}
   ++cats;assert(cc.ready);if(cats%10==0)cerr<<"catalogs="<<cats<<" last="<<w<<","<<t<<","<<d<<" supports="<<cc.f.size()<<" pathnodes="<<s.oracleNodes<<" conflicts="<<s.conflicts.size()<<endl;return cc.f;
 };
 uint64_t nodes=0,probes=0;Bits solution;
 auto compatible=[&](const Bits&C,const Bits&avail,const Bits&X){if((X&~avail).any())return false;Bits U=C|X;for(int i=0;i<(int)s.opt.size();i++)if(X[i]&&!C[i])for(int j:s.cfindex[i])if(s.subset(s.conflicts[j],U))return false;return true;};
 function<bool(Bits)> dfs=[&](Bits C){++nodes;Bits avail;if(!s.reduce(C,avail))return false;vector<Row> rs;if(C.none())rs=base;else if(!s.exactRows(C,rs)){s.learn(s.badSupport);return false;}bool distinct=true;
   for(int w:s.out){auto row=rs[w];sort(row.begin(),row.end());for(int j=1;j<5;j++)if(row[j]==row[j-1])distinct=false;}
   if(distinct){solution=C;return true;}
   struct Req{int d,w,mask,k;};vector<Req> req;map<array<int,3>,int> uniq;
   for(int w:s.out)for(int U:rs[w])for(int d=0;d<U;d++){int q=0,r=0,mask=0;for(int t=0;t<5;t++)if(rs[w][t]<=U){q++;if(rs[w][t]<=d)r++;else mask|=1<<t;}int k=q-(U-d)-r;if(k>0)uniq[{d,w,mask}]=max(uniq[{d,w,mask}],k);}
   for(auto [key,k]:uniq)req.push_back({key[0],key[1],key[2],k});assert(!req.empty());
   sort(req.begin(),req.end(),[](Req a,Req b){return array<int,4>{a.d,__builtin_popcount((unsigned)a.mask)-a.k,a.w,a.mask}<array<int,4>{b.d,__builtin_popcount((unsigned)b.mask)-b.k,b.w,b.mask};});
   Families best;bool first=true;map<array<int,3>,Families> cache;
   auto get=[&](int w,int t,int d)->Families&{array<int,3> key{w,t,d};auto it=cache.find(key);if(it!=cache.end())return it->second;Families f;for(auto X:getCat(w,t,d)){++probes;if(compatible(C,avail,X))minimize(f,X&~C);}return cache.emplace(key,move(f)).first->second;};
   int nreq=0;for(auto r:req){if(!first&&nreq>=12&&r.d>req.front().d)break;++nreq;vector<pair<int,int>> good;for(int t=0;t<5;t++)if(r.mask>>t&1){auto&f=get(r.w,t,r.d);if(!f.empty())good.emplace_back(f.size(),t);}int p=good.size();if(p<r.k){s.learn(C);return false;}sort(good.begin(),good.end());Families f;for(int j=0;j<p-r.k+1;j++)for(auto X:get(r.w,good[j].second,r.d))minimize(f,X);assert(!f.empty());if(first||f.size()<best.size()){best=move(f);first=false;}if(best.size()==1)break;}
   assert(!first);sort(best.begin(),best.end(),[](auto a,auto b){return a.count()<b.count();});for(auto X:best){assert(X.any());if(dfs(C|X))return true;}s.learn(C);if(nodes%1000==0)cerr<<"search nodes="<<nodes<<" cats="<<cats<<" conflicts="<<s.conflicts.size()<<" probes="<<probes<<endl;return false;
 };
 bool yes=dfs(Bits{});cout<<(yes?"FOUND":"EXCLUDED")<<" nodes="<<nodes<<" cats="<<cats<<" learned="<<s.conflicts.size()<<" probes="<<probes<<" pathnodes="<<s.oracleNodes<<" states="<<s.states<<endl;if(yes){for(int i=0;i<(int)s.opt.size();i++)if(solution[i]){auto[x,y]=s.opt[i];cout<<x<<","<<y<<";";}cout<<endl;}
}

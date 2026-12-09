// Exact six-clique frontier: clique-pivot two-rotation and reversed-prefix pruning.
// Derived from pinned strong solver 981d8fad163fb61846db8fe12e9e45d40ab4cb67.
#include "fastrows.hpp"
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
using Mask=uint64_t;using Edge=pair<int,int>;using Row=array<int,6>;using Bits=bitset<256>;
const int M=6;
struct Solver{
 int n; vector<int> g,s,out; Mask sm=0,full;vector<Edge> opt;vector<int> active; array<int,64> idx,center;
 vector<vector<int>> adj,edg; vector<int8_t> dp;unordered_map<uint64_t,int> sparse;Row f;array<Bits,M> fs;Bits badSupport;bool bad=false;uint64_t states=0,calls=0,faststates=0;
 vector<pair<Bits,vector<Row>>> seeds; vector<Bits> pairbad,conflicts; vector<vector<int>> cfindex; Bits all; vector<Mask> baseAdj,optionalAdj; int eno[64][64];
 uint64_t searchNodes=0,oracleCalls=0,oracleNodes=0,memoHits=0,conflictHits=0; bool report=false;
 Solver(vector<int> g0):g(g0){n=M+accumulate(g.begin(),g.end(),0);int p=0;for(int a:g){s.push_back(p);sm|=1ULL<<p;p++;while(a--)out.push_back(p++);}assert(p==n&&n<=40);full=(1ULL<<n)-1;}
 static bool valid(Row r){sort(r.begin(),r.end());for(int j=0;j<M;j++)if(r[j]<j)return false;return true;}
 void build(int w,const vector<Edge>& E,const vector<int>* ids=nullptr){Mask a=sm|(1ULL<<w);for(auto [x,y]:E)a|=(1ULL<<x)|(1ULL<<y);active.clear();idx.fill(-1);center.fill(-1);for(int i=0;i<n;i++)if(a>>i&1u){idx[i]=active.size();active.push_back(i);}int k=active.size();adj.assign(k,vector<int>(k));edg.assign(k,vector<int>(k,-1));auto add=[&](int x,int y,int z,int id=-1){if(z>adj[x][y]){adj[x][y]=adj[y][x]=z;edg[x][y]=edg[y][x]=id;}};for(int i=0;i<k;i++){int j=(i+1)%k;add(i,j,(active[j]-active[i]+n)%n);}for(int i=0;i<M;i++){center[idx[s[i]]]=i;for(int j=0;j<i;j++)add(idx[s[i]],idx[s[j]],1);}for(int i=0;i<(int)E.size();i++){auto[x,y]=E[i];add(idx[x],idx[y],1,ids?(*ids)[i]:-1);}if(k<=17)dp.assign((size_t(1)<<k)*k,-1);else sparse.clear();}
 void dfs(Mask mask,int u,int len,Bits supp){int k=active.size();size_t key=size_t(mask)*k+u;if(k<=17){auto &v=dp[key];if(v>=len)return;v=len;}else{auto it=sparse.find(key);if(it!=sparse.end()&&it->second>=len)return;sparse[key]=len;}++states;int j=center[u];if(j>=0&&n-1-len<f[j]){f[j]=n-1-len;fs[j]=supp;if(!valid(f)){bad=true;badSupport.reset();for(int d=0;d<M-1;d++){int count=0;Bits b;for(int t=0;t<M;t++)if(f[t]<=d){count++;b|=fs[t];}if(count>d+1){badSupport=b;break;}}return;}}for(int v=0;v<k;v++)if(!(mask>>v&1u)&&adj[u][v]){Bits b=supp;if(edg[u][v]>=0)b.set(edg[u][v]);dfs(mask|(1ULL<<v),v,len+adj[u][v],b);if(bad)return;}}
 bool rows(const vector<Edge>&E,vector<Row>&rs,const vector<Row>* upper=nullptr,const vector<int>* ids=nullptr){
 if(!ids&&E.size()<=2)return a17::rows<M>(n,s,E,rs,upper,&faststates);
 // The new exact all-row DP may also give a valid row for small supports;
 // on failure use the old path-labelled recurrence for a smaller conflict.
 if(ids&&E.size()<=5&&a17::rows<M>(n,s,E,rs,upper,&faststates))return true;
 rs.resize(n);for(int w:out){++calls;build(w,E,ids);bad=false;if(upper)f=(*upper)[w];else f.fill(n);for(auto& x:fs)x.reset();int i=idx[w];dfs(1ULL<<i,i,0,Bits{});if(bad)return false;rs[w]=f;}return true;}
 vector<Edge> allowed(const vector<Row>&base){vector<Edge> E;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(y!=x+1&&!(x==0&&y==n-1)&&!((sm>>x&1u)&&(sm>>y&1u))){vector<Row> rs;if(rows({{x,y}},rs,&base))E.emplace_back(x,y);}return E;}
 void setup(vector<Row>&base){opt=allowed(base);int p=opt.size();assert(p<=256);pairbad.assign(p,Bits{});cfindex.assign(p,{});baseAdj.assign(n,0);optionalAdj.assign(n,0);for(int i=0;i<n;i++)for(int j=0;j<n;j++)eno[i][j]=-1;auto add=[&](int x,int y){baseAdj[x]|=1ULL<<y;baseAdj[y]|=1ULL<<x;};for(int i=0;i<n;i++)add(i,(i+1)%n);for(int i=0;i<M;i++)for(int j=0;j<i;j++)add(s[i],s[j]);all.reset();for(int i=0;i<p;i++){all.set(i);auto[x,y]=opt[i];eno[x][y]=eno[y][x]=i;optionalAdj[x]|=1ULL<<y;optionalAdj[y]|=1ULL<<x;}for(int i=0;i<p;i++){Bits b;b.set(i);vector<Row> rs;assert(rows({opt[i]},rs,&base));seeds.emplace_back(b,move(rs));}for(int i=0;i<p;i++)for(int j=0;j<i;j++){vector<Row> rs;if(!rows({opt[i],opt[j]},rs,&base)){pairbad[i].set(j);pairbad[j].set(i);}else{Bits b;b.set(i);b.set(j);seeds.emplace_back(b,move(rs));}}}
 using U=__uint128_t;
 struct Pack { array<array<U,2>,M-1> a{}; void merge(const Pack& o){for(int d=0;d<M-1;d++)for(int k=0;k<2;k++)a[d][k]|=o.a[d][k];} };
 Pack basePack; vector<Pack> singles; vector<vector<Pack>> pairs; array<U,2> lsb{},guard{}; int rowIdx[64],selIdx[64];
 Pack pack(const vector<Row>&rs){Pack q;for(int w:out)for(int t=0;t<M;t++)for(int d=0;d<M-1;d++)if(rs[w][t]<=d)q.a[d][rowIdx[w]/16]|=U(1)<<((rowIdx[w]%16)*M+t);return q;}
 bool packValid(const Pack& p){for(int d=0;d<M-1;d++)for(int k=0;k<2;k++){U x=p.a[d][k],sum=0;for(int t=0;t<M;t++)sum+=(x>>t)&lsb[k];if((sum+lsb[k]*(6-d))&guard[k])return false;}return true;}
 void initPack(const vector<Row>& base){fill(rowIdx,rowIdx+64,-1);fill(selIdx,selIdx+64,-1);assert(out.size()<=32);for(int i=0;i<(int)out.size();i++){rowIdx[out[i]]=i;lsb[i/16]|=U(1)<<(M*(i%16));}for(int i=0;i<M;i++)selIdx[s[i]]=i;for(int k=0;k<2;k++)guard[k]=lsb[k]<<3;basePack=pack(base);assert(packValid(basePack));int p=opt.size();singles.resize(p);pairs.assign(p,vector<Pack>(p));for(auto& [b,r]:seeds){int e=b._Find_first(),f=b._Find_next(e);Pack q=pack(r);assert(packValid(q));if(f>=256)singles[e]=q;else pairs[e][f]=pairs[f][e]=q;}}
 bool subset(const Bits&a,const Bits&b){return (a&b)==a;}
 void learn(const Bits& C){for(auto &x:conflicts)if(subset(x,C))return;int k=conflicts.size();conflicts.push_back(C);for(int i=C._Find_first();i<256;i=C._Find_next(i))cfindex[i].push_back(k);if(C.count()==2){int a=C._Find_first(),b=C._Find_next(a);pairbad[a].set(b);pairbad[b].set(a);}}
 bool reduce(const Bits&C,Bits& avail){avail=all;for(int i=C._Find_first();i<256;i=C._Find_next(i)){if((C&pairbad[i]).any())return false;avail&=~pairbad[i];}for(auto &x:conflicts){Bits miss=x&~C;if(miss.none())return false;if(miss.count()==1)avail&=~miss;}return true;}
 bool addEdge(Bits& C,Bits& avail,int e,Pack& known){if(C[e])return true;if(!avail[e])return false;known.merge(singles[e]);for(int i=C._Find_first();i<256;i=C._Find_next(i))known.merge(pairs[e][i]);if(!packValid(known)){++packPrunes;return false;}C.set(e);avail&=~pairbad[e];for(int j:cfindex[e]){Bits miss=conflicts[j]&~C;if(miss.none())return false;if(miss.count()==1)avail&=~miss;}return true;}
 struct Key{uint64_t q,succ,pred;Bits C;bool operator==(const Key&o)const{return q==o.q&&succ==o.succ&&pred==o.pred&&C==o.C;}};struct KH{size_t operator()(const Key&k)const{uint64_t z=k.q;z^=k.succ+0x9e3779b97f4a7c15ULL+(z<<6)+(z>>2);z^=k.pred+0x9e3779b97f4a7c15ULL+(z<<6)+(z>>2);return hash<Bits>{}(k.C)^z;}};
 unordered_set<Key,KH> memo;int need,targ,start,cap,threshold;Mask tnb; uint64_t packPrunes=0,rotationPrunes=0,cutPrunes=0;
 Mask neigh(int v,Mask allowedVertices,const Bits& avail){Mask a=baseAdj[v]&allowedVertices;Mask b=optionalAdj[v]&allowedVertices;while(b){int u=__builtin_ctzll(b);b&=b-1;if(avail[eno[v][u]])a|=1ULL<<u;}if(threshold==0 && (sm>>v&1u) && v!=targ)a&=~(sm&~(1ULL<<targ));return a;}
 uint64_t degreePrunes=0,cliqueRotPrunes=0,reversePrefixPrunes=0;
 bool forceHamilton(Mask mask,int v,const Bits&C,const Bits&avail,const Pack&known){
   Mask keep=(full&~mask)|(1ULL<<v);array<Mask,40> A{},F{};Bits c=C,a=avail;Pack p=known;
   for(Mask z=keep;z;z&=z-1){int u=__builtin_ctzll(z);A[u]=neigh(u,keep,a);}
   auto req=[&](int u){return u==v||u==targ?1:2;};
   bool changed=true;
   while(changed){changed=false;
     for(Mask z=keep;z;z&=z-1){int u=__builtin_ctzll(z);int r=req(u),d=__builtin_popcountll(A[u]),f=__builtin_popcountll(F[u]);
       if(d<r||f>r||(F[u]&~A[u]))return false;
       if(d==r){Mask e=A[u]&~F[u];if(e)changed=true;while(e){int w=__builtin_ctzll(e);e&=e-1;F[u]|=1ULL<<w;F[w]|=1ULL<<u;int id=eno[u][w];if(id>=0&&!addEdge(c,a,id,p))return false;}}
       if(__builtin_popcountll(F[u])==r){Mask e=A[u]&~F[u];if(e)changed=true;while(e){int w=__builtin_ctzll(e);e&=e-1;A[u]&=~(1ULL<<w);A[w]&=~(1ULL<<u);}}
     }
     for(Mask z=keep;z;z&=z-1){int u=__builtin_ctzll(z);Mask e=A[u]&optionalAdj[u];while(e){int w=__builtin_ctzll(e);e&=e-1;if(!a[eno[u][w]]){A[u]&=~(1ULL<<w);A[w]&=~(1ULL<<u);changed=true;}}}
   }
   // Every forced-edge component is a path or a cycle. A cycle is impossible;
   // a forced v--target path must contain all remaining vertices.
   Mask unseen=keep;
   while(unseen){int u=__builtin_ctzll(unseen);Mask comp=1ULL<<u,queue=comp;int edges=0;while(queue){int w=__builtin_ctzll(queue);queue&=queue-1;edges+=__builtin_popcountll(F[w]);Mask z=F[w]&~comp;comp|=z;queue|=z;}unseen&=~comp;if(edges>=2*__builtin_popcountll(comp))return false;if((comp>>v&1u)&&(comp>>targ&1u)&&comp!=keep)return false;}
   Mask reach=1ULL<<v,queue=reach;while(queue){int u=__builtin_ctzll(queue);queue&=queue-1;Mask z=A[u]&~reach;reach|=z;queue|=z;}return reach==keep;
 }
 Mask flood(int v,Mask keep,const Bits& avail){Mask reach=1ULL<<v,q=reach;while(q){int u=__builtin_ctzll(q);q&=q-1;Mask a=neigh(u,keep,avail)&~reach;reach|=a;q|=a;}return reach;}
 bool feasible(Mask mask,int v,int depth,const Bits& avail){Mask keep=(full&~mask)|(1ULL<<v);int must=need-depth+1; if(__builtin_popcountll(keep)<must)return false;
   bool changed=true;while(changed){changed=false;Mask x=keep&~((1ULL<<v)|(1ULL<<targ));while(x){int u=__builtin_ctzll(x);x&=x-1;if(__builtin_popcountll(neigh(u,keep,avail))<2){keep&=~(1ULL<<u);changed=true;}}if(__builtin_popcountll(keep)<must)return false;}
   if(!(neigh(v,keep,avail))||!(neigh(targ,keep,avail)))return false;
   Mask reach=flood(v,keep,avail);if(!(reach>>targ&1u)||__builtin_popcountll(reach)<must)return false;
   if(depth>=n/2&&must>=5){Mask x=reach;while(x){int u=__builtin_ctzll(x);x&=x-1;Mask k=reach&~(1ULL<<u);Mask R=0;if(u!=v)R=flood(v,k,avail);if(u!=targ&&!(R>>targ&1u))R|=flood(targ,k,avail);if(__builtin_popcountll(R)+1<must){++cutPrunes;return false;}}}
   return true;
 }
 vector<Bits> family;
 bool hasSupport(const Bits&C){for(auto &x:family)if(subset(x,C))return true;return false;}
 void addSupport(const Bits&C){if(hasSupport(C))return;family.erase(remove_if(family.begin(),family.end(),[&](const Bits&x){return subset(C,x);}),family.end());family.push_back(C);}
 unsigned selectedKnown(const Pack& known){if(threshold>=M-1)return 0;return unsigned((known.a[threshold][rowIdx[start]/16]>>(M*(rowIdx[start]%16)))&((1<<M)-1));}
 void enumerateWalk(Mask mask,int v,int depth,Bits C,Bits avail,Pack known,unsigned rot,bool pivot,Mask succ,uint64_t pred,bool extraPred){++oracleNodes;if(hasSupport(C))return;if(v==targ){if(depth>=need)addSupport(C);return;}Mask rem=full&~mask;Mask nb=neigh(v,rem,avail);if(depth+1<need)nb&=~(1ULL<<targ);if(!nb)return;
   Key key{(uint64_t(extraPred)<<53)|(uint64_t(pivot)<<52)|(uint64_t(rot)<<46)|(uint64_t(mask)<<6)|uint64_t(v),succ,pred,C};if(memo.find(key)!=memo.end()){++memoHits;return;}
   if((depth>n/3 || __builtin_popcountll(nb)<=2)&&!feasible(mask,v,depth,avail)){if(memo.size()<500000) memo.insert(key);return;}
   if(threshold==0&&(depth==1||depth%4==0||__builtin_popcountll(nb)==1)&&!forceHamilton(mask,v,C,avail,known)){++degreePrunes;if(memo.size()<500000) memo.insert(key);return;}
   Mask b=nb&baseAdj[v];for(int phase=0;phase<3;phase++){Mask q=phase==0?b:nb&~b;while(q){int u=__builtin_ctzll(q);q&=q-1;int e=eno[v][u];if(phase>0&&((phase==1)!=bool(C[e])))continue;Bits c=C,a=avail;Pack p=known;if(e>=0&&!addEdge(c,a,e,p))continue;unsigned rr=rot;bool pp=pivot;if(selIdx[u]>=0&&(tnb>>v&1u)){rr|=1ULL<<selIdx[u];pp=true;}if(pivot&&selIdx[u]>=0&&selIdx[v]>=0)rr|=1ULL<<selIdx[v];if(__builtin_popcountll(rr|selectedKnown(p))>cap){++rotationPrunes;continue;}
       // Rotate at any earlier selected pivot using the clique edge to targ.
       // Its old successor is an alternative endpoint. A second rotation
       // through a later selected successor or an earlier predecessor
       // witnesses the corresponding selected pivot as another endpoint.
       Mask ss=succ;uint64_t pr=pred;bool ex=extraPred;unsigned more=0;
       if(selIdx[v]>=0){
         if(baseAdj[u]&succ)more|=1u<<selIdx[v];
         if(threshold==0){
           // Every stored predecessor belongs to a nonterminal selected
           // vertex. Any additional selected endpoint violates quota one.
           if(baseAdj[u]&(Mask(pred)|(ex?(1ULL<<start):0))){++cliqueRotPrunes;continue;}
         }else{
           for(int j=0;j<M;j++){int z=int((pred>>(6*j))&63u);if(z&&(baseAdj[u]>>(z-1)&1u))more|=1u<<j;}
         }
         ss|=1ULL<<u;
       }
       if(__builtin_popcountll(rr|more|selectedKnown(p))>cap){++cliqueRotPrunes;continue;}
       rr|=more;
       // Initial rotation at a base neighbor of the outside start.
       // In the reversed prefix, old selected predecessors become
       // successors. For a spanning witness they must be independent.
       if(threshold==0&&rowIdx[v]>=0&&v!=start&&(baseAdj[start]>>u&1u)){
         unsigned kx=unsigned((p.a[0][rowIdx[v]/16]>>(M*(rowIdx[v]%16)))&((1u<<M)-1));
         if(kx&~(1u<<selIdx[targ])){++reversePrefixPrunes;continue;}
         bool badPred=false;for(Mask m=pred;m;m&=m-1){int z=__builtin_ctzll(m);if(baseAdj[z]&pred){badPred=true;break;}}
         if(badPred){++reversePrefixPrunes;continue;}
         // If the pivot successor is selected, its new predecessor
         // is start; every later selected successor must avoid start.
         if(selIdx[u]>=0&&u!=targ)ex=true;
       }
       if(selIdx[u]>=0&&u!=targ){
         if(threshold==0)pr|=1ULL<<v;
         else{assert(((pr>>(6*selIdx[u]))&63u)==0);pr|=uint64_t(v+1)<<(6*selIdx[u]);}
       }
       enumerateWalk(mask|(1ULL<<u),u,depth+1,c,a,p,rr,pp,ss,pr,ex);}}
   if(memo.size()<500000)memo.insert(key);
 }
 void enumerateSupport(int w,int t,int d){targ=t;need=n-d;start=w;cap=d+1;threshold=d;tnb=baseAdj[t];unsigned rot=1ULL<<selIdx[t];if(__builtin_popcountll(rot|selectedKnown(basePack))>cap)return;memo.clear();enumerateWalk(1ULL<<w,w,1,Bits{},all,basePack,rot,false,0,0,false);}
 bool exactRows(const Bits& C,vector<Row>& rs){vector<Edge>E;vector<int> ids;for(int i=C._Find_first();i<256;i=C._Find_next(i)){E.push_back(opt[i]);ids.push_back(i);}return rows(E,rs,nullptr,&ids);}
};
int main(int argc,char**argv){assert(argc==M+1);vector<int> g;for(int i=1;i<argc;i++)g.push_back(atoi(argv[i]));Solver s(g);vector<Row> base;assert(s.rows({},base));s.setup(base);s.initPack(base);cout<<"allowed="<<s.opt.size()<<" seeds="<<s.seeds.size()<<endl;
 using Families=vector<Bits>;struct Cat{bool ready=false;Families f;};vector<array<vector<Cat>,M>> cat(s.n);for(int w:s.out)for(int t=0;t<M;t++)cat[w][t].resize(base[w][t]);
 vector<vector<int>> maps;for(int refl=0;refl<2;refl++)for(int k=0;k<s.n;k++){vector<int>a(s.n);Mask b=0;for(int x=0;x<s.n;x++){a[x]=((refl?s.n-x:x)+k)%s.n;if(s.sm>>x&1u)b|=1ULL<<a[x];}if(b==s.sm)maps.push_back(a);}
 auto minimize=[&](Families&f,Bits C){for(auto x:f)if(s.subset(x,C))return;f.erase(remove_if(f.begin(),f.end(),[&](Bits x){return s.subset(C,x);}),f.end());f.push_back(C);};
 unordered_map<Bits,bool> supportGood;for(auto &p:s.seeds)supportGood[p.first]=true;uint64_t cats=0;
 function<Families&(int,int,int)> getCat=[&](int w,int t,int d)->Families&{
   assert(d>=0&&d<base[w][t]);auto &cc=cat[w][t][d];if(cc.ready)return cc.f;
   s.family.clear();for(int k=0;k<d;k++)if(cat[w][t][k].ready)for(auto X:cat[w][t][k].f)minimize(s.family,X);
   for(auto &[X,rr]:s.seeds)if(rr[w][t]<=d)minimize(s.family,X);
   cerr<<"starting cat "<<w<<","<<t<<","<<d<<" seeds="<<s.family.size()<<endl;
   s.enumerateSupport(w,s.s[t],d);Families f;
   for(auto X:s.family){Bits a;if(!s.reduce(X,a))continue;auto it=supportGood.find(X);bool good;if(it==supportGood.end()){vector<Row> rr;good=s.exactRows(X,rr);supportGood[X]=good;if(!good)s.learn(s.badSupport);else if(X.count()<=3)s.seeds.emplace_back(X,move(rr));}else good=it->second;if(good)f.push_back(X);}
   for(auto &mapv:maps){int ww=mapv[w],tt=find(s.s.begin(),s.s.end(),mapv[s.s[t]])-s.s.begin();assert(tt<M&&base[ww][tt]==base[w][t]);auto&dst=cat[ww][tt][d];if(dst.ready)continue;dst.ready=true;for(auto X:f){Bits D;for(int i=X._Find_first();i<256;i=X._Find_next(i)){auto[x,y]=s.opt[i];x=mapv[x];y=mapv[y];assert(s.eno[x][y]>=0);D.set(s.eno[x][y]);}dst.f.push_back(D);}}
   ++cats;assert(cc.ready);cerr<<"catalogs="<<cats<<" last="<<w<<","<<t<<","<<d<<" supports="<<cc.f.size()<<" pathnodes="<<s.oracleNodes<<" conflicts="<<s.conflicts.size()<<" packprune="<<s.packPrunes<<" rotprune="<<s.rotationPrunes<<" cutprune="<<s.cutPrunes<<endl;return cc.f;
 };
 uint64_t nodes=0,probes=0;Bits solution;
 auto compatible=[&](const Bits&C,const Bits&avail,const Bits&X){if((X&~avail).any())return false;Bits U=C|X;for(int i=X._Find_first();i<256;i=X._Find_next(i))if(!C[i])for(int j:s.cfindex[i])if(s.subset(s.conflicts[j],U))return false;return true;};
 function<bool(Bits)> dfs=[&](Bits C){++nodes;Bits avail;if(!s.reduce(C,avail))return false;vector<Row> rs;if(C.none())rs=base;else if(!s.exactRows(C,rs)){s.learn(s.badSupport);return false;}bool distinct=true;
   for(int w:s.out){auto row=rs[w];sort(row.begin(),row.end());for(int j=1;j<M;j++)if(row[j]==row[j-1])distinct=false;}
   if(distinct){solution=C;return true;}
   struct Req{int d,w,mask,k;};vector<Req> req;map<array<int,3>,int> uniq;
   for(int w:s.out)for(int U:rs[w])for(int d=0;d<U;d++){int q=0,r=0,mask=0;for(int t=0;t<M;t++)if(rs[w][t]<=U){q++;if(rs[w][t]<=d)r++;else mask|=1<<t;}int k=q-(U-d)-r;if(k>0)uniq[{d,w,mask}]=max(uniq[{d,w,mask}],k);}
   for(auto [key,k]:uniq)req.push_back({key[0],key[1],key[2],k});assert(!req.empty());
   sort(req.begin(),req.end(),[](Req a,Req b){return array<int,4>{a.d,__builtin_popcountll((unsigned)a.mask)-a.k,a.w,a.mask}<array<int,4>{b.d,__builtin_popcountll((unsigned)b.mask)-b.k,b.w,b.mask};});
   Families best;bool first=true;map<array<int,3>,Families> cache;
   auto get=[&](int w,int t,int d)->Families&{array<int,3> key{w,t,d};auto it=cache.find(key);if(it!=cache.end())return it->second;Families f;for(auto X:getCat(w,t,d)){++probes;if(compatible(C,avail,X))minimize(f,X&~C);}return cache.emplace(key,move(f)).first->second;};
   int nreq=0;for(auto r:req){if(!first&&nreq>=12&&r.d>req.front().d)break;++nreq;vector<pair<int,int>> good;for(int t=0;t<M;t++)if(r.mask>>t&1){auto&f=get(r.w,t,r.d);if(!f.empty())good.emplace_back(f.size(),t);}int p=good.size();if(p<r.k){s.learn(C);return false;}sort(good.begin(),good.end());Families f;for(int j=0;j<p-r.k+1;j++)for(auto X:get(r.w,good[j].second,r.d))minimize(f,X);assert(!f.empty());if(first||f.size()<best.size()){best=move(f);first=false;}if(best.size()==1)break;}
   assert(!first);sort(best.begin(),best.end(),[](auto a,auto b){return a.count()<b.count();});for(auto X:best){assert(X.any());if(dfs(C|X))return true;}s.learn(C);if(nodes%100==0)cerr<<"search nodes="<<nodes<<" cats="<<cats<<" conflicts="<<s.conflicts.size()<<" probes="<<probes<<endl;return false;
 };
 bool yes=dfs(Bits{});cout<<(yes?"FOUND":"EXCLUDED")<<" nodes="<<nodes<<" cats="<<cats<<" learned="<<s.conflicts.size()<<" probes="<<probes<<" pathnodes="<<s.oracleNodes<<" states="<<s.states<<" packprune="<<s.packPrunes<<" rotprune="<<s.rotationPrunes<<" cutprune="<<s.cutPrunes<<" faststates="<<s.faststates<<" degreeprune="<<s.degreePrunes<<" cliquerotprune="<<s.cliqueRotPrunes<<" reverseprefixprune="<<s.reversePrefixPrunes<<endl;if(yes){for(int i=0;i<(int)s.opt.size();i++)if(solution[i]){auto[x,y]=s.opt[i];cout<<x<<","<<y<<";";}cout<<endl;}
}

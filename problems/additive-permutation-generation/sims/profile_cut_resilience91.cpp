#include <algorithm>
#include <array>
#include <atomic>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <thread>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint32_t; using V=uint64_t;
struct Desc {int l,u,h; U interior;};
struct S{U mask,reverse;int profile;vector<U>blocks;};
struct Graph{array<U,32>a{};};
struct Profile{vector<int> ds;vector<int> members;U must=~0u,may=0;Graph own;};
int t=6,r=14,n=29,s=10;U full=(1u<<29)-1;
U rev(U m){U w=0;while(m){int i=countr_zero(m);m&=m-1;w|=1u<<(n-1-i);}return w;}
U rangeMask(int l,int u){if(l>u)return 0;return ((1u<<(u+1))-1)^((1u<<l)-1);}
U sums(U b,U c){V z=0;while(b){int i=countr_zero(b);b&=b-1;z|=(V)c<<i;}return (U)(z>>r)&full;}
vector<Desc>D;vector<S>A;vector<Profile>P;vector<U>table;uint64_t choose[33][33];vector<vector<uint64_t>>weakmat;vector<vector<vector<uint64_t>>>cutIndex;U possibleCut[32]={};
int rankMask(U h){uint64_t k=0;int j=1;while(h){int b=countr_zero(h);h&=h-1;k+=choose[b][j++];}return (int)k;}
void supports(){unordered_map<int,int>dm;unordered_map<string,int>pm;U h=(1u<<t)-1;while(h<=full){U m=full^h;vector<U>b;int prev=-100;for(int i=0;i<n;i++)if(m>>i&1){if(i-prev>2||i-r>s)b.push_back(0);b.back()|=1u<<i;prev=i;}vector<int>ds;string key;for(U x:b){int l=countr_zero(x),u=31-countl_zero(x),z=u-l+1-popcount(x);int code=l*1024+u*32+z;auto [it,newd]=dm.emplace(code,D.size());if(newd)D.push_back({l,u,z,rangeMask(l+1,u-1)});int d=it->second;ds.push_back(d);key+=char(code&255);key+=char(code>>8);}auto [it,newp]=pm.emplace(key,P.size());if(newp){sort(ds.begin(),ds.end(),[](int a,int b){return D[a].u-D[a].l-D[a].h>D[b].u-D[b].l-D[b].h;});P.push_back({ds,{}});}int pi=it->second;int ai=A.size();if(rankMask(h)!=ai){cerr<<"rank mismatch\n";exit(2);}P[pi].members.push_back(ai);P[pi].must&=rev(m);P[pi].may|=rev(m);sort(b.begin(),b.end(),[](U x,U y){return popcount(x)>popcount(y);});A.push_back({m,rev(m),pi,b});U low=h&-h,next=h+low;h=next|(((h^next)>>2)/low);}}
bool extendible(const Desc&d,U forced){if((forced&~d.interior)||(forced&(forced<<1)))return false;int k=popcount(forced);if(k>d.h)return false;U avail=d.interior&~(forced|(forced<<1)|(forced>>1));while(avail&&k<d.h){U b=avail&-avail;avail&=~(b|(b<<1));k++;}return k>=d.h;}
U guaranteed(const Desc&a,const Desc&b){U out=0;for(int z=0;z<n;z++){int l=max(a.l,z+r-b.u),u=min(a.u,z+r-b.l);if(l>u)continue;U x[2]={},y[2]={};for(int i=l;i<=u;i++){int j=z+r-i;x[(i-l)&1]|=1u<<i;y[1-((i-l)&1)]|=1u<<j;}if((extendible(a,x[0])&&extendible(b,y[0]))||(extendible(a,x[1])&&extendible(b,y[1])))continue;out|=1u<<z;}return out;}
void prep(){int m=D.size();table.resize((size_t)m*m);for(int i=0;i<m;i++)for(int j=i;j<m;j++)table[i*m+j]=table[j*m+i]=guaranteed(D[i],D[j]);}
void add(Graph &g,U z){U w=z;while(w){int k=countr_zero(w);w&=w-1;g.a[k]|=z;}}
Graph graphP(const Profile&a,const Profile&b){Graph g;int m=D.size();for(int x:a.ds)for(int y:b.ds){U z=table[x*m+y];if(z==full){g.a.fill(full);return g;}add(g,z);}return g;}
Graph graphS(const S&a,const S&b){Graph g;for(U x:a.blocks)for(U y:b.blocks){U z=sums(x,y);if(z==full){g.a.fill(full);return g;}add(g,z);}return g;}
// Exact block X plus a descriptor: absence forces every corresponding Y label to be a hole.
U guaranteedActual(U x,const Desc&b){U out=0;for(int z=0;z<n;z++){int l=max(0,z+r-b.u),u=min(n-1,z+r-b.l);if(l>u)continue;U v=x&rangeMask(l,u);if(!v)continue;U forced=0;while(v){int i=countr_zero(v);v&=v-1;forced|=1u<<(z+r-i);}if(!extendible(b,forced))out|=1u<<z;}return out;}
Graph graphPS(const Profile&a,const S&b){Graph g;for(int x:a.ds)for(U y:b.blocks){U z=guaranteedActual(y,D[x]);if(z==full){g.a.fill(full);return g;}add(g,z);}return g;}
bool connected(const Graph&g,U m){U todo=m&-m,seen=0;while(todo){int u=countr_zero(todo);todo&=todo-1;seen|=1u<<u;todo|=g.a[u]&m&~seen;}return seen==m;}
bool robust(const Graph&g){for(int u=0;u<n;u++){U non=(full&~g.a[u])&possibleCut[u];while(non){int v=countr_zero(non);non&=non-1;if(popcount((g.a[u]&g.a[v])|rangeMask(u+1,v-1))<=t)return false;}}return true;}
bool isweak(int a,int b){if(a>b)swap(a,b);return (weakmat[a][b>>6]>>(b&63))&1;}
void prepareWeak(int threads){size_t m=P.size();weakmat.assign(m,vector<uint64_t>((m+63)/64));atomic<int>next{0};vector<thread>th;for(int z=0;z<threads;z++)th.emplace_back([&]{int i;while((i=next++)<(int)m){for(int j=i;j<(int)m;j++)if(!robust(graphP(P[i],P[j])))weakmat[i][j>>6]|=1ull<<(j&63);}});for(auto&x:th)x.join();uint64_t count=0;for(auto&r:weakmat)for(auto x:r)count+=popcount(x);cerr<<"weak profile pairs "<<count<<" / "<<(m*(m+1)/2)<<"\n";for(int i=0;i<(int)m;i++)for(size_t w=(i+1)/64;w<weakmat[i].size();w++){uint64_t v=weakmat[i][w];while(v){int j=64*w+countr_zero(v);v&=v-1;if(j>i)weakmat[j][i>>6]|=1ull<<(i&63);}}}
bool connectedOwn(const Graph&g,const Profile&p,U m){U todo=m&-m,seen=0;while(todo){int u=countr_zero(todo);todo&=todo-1;seen|=1u<<u;todo|=(g.a[u]|p.own.a[u])&m&~seen;}return seen==m;}
bool allConnected(const Graph&g,const Profile&p){return p.must&&connectedOwn(g,p,p.must);}
bool finish(const S&A,const S&B,const S&C){array<vector<U>,3>v={A.blocks,B.blocks,C.blocks};for(;;){size_t old=v[0].size()+v[1].size()+v[2].size();for(int i=0;i<3;i++){vector<U>&a=v[i];const vector<U>&b=v[(i+1)%3];const vector<U>&c=v[(i+2)%3];for(U x:b)for(U y:c){U z=rev(sums(x,y)),u=0;int hits=0;for(size_t j=0;j<a.size();){if(z&a[j]){u|=a[j];hits++;a[j]=a.back();a.pop_back();}else j++;}if(hits)a.push_back(u);}}size_t now=v[0].size()+v[1].size()+v[2].size();if(v[0].size()==1||v[1].size()==1||v[2].size()==1)return true;if(now==old)return false;}}
struct Stats{uint64_t pairs=0,weak=0,witness_pairs=0,branches=0,candidate_profiles=0,profile_survive=0,actual_triples=0,allthree=0;};atomic<int>nexti{0};atomic<bool>fail{false};
vector<vector<uint64_t>>possibleHole,possibleKeep;
void prepIndex(){size_t words=(P.size()+63)/64;possibleHole.assign(n,vector<uint64_t>(words));possibleKeep.assign(n,vector<uint64_t>(words));cutIndex.assign(n,vector<vector<uint64_t>>(n,vector<uint64_t>(words)));for(size_t k=0;k<P.size();k++){U h=full&~P[k].must,m=P[k].may;while(h){int x=countr_zero(h);h&=h-1;possibleHole[x][k>>6]|=1ull<<(k&63);}while(m){int x=countr_zero(m);m&=m-1;possibleKeep[x][k>>6]|=1ull<<(k&63);}vector<pair<int,int>>hulls;for(int d:P[k].ds){int l=n-1-D[d].u,u=n-1-D[d].l;hulls.push_back({l,u});U z=rangeMask(l,u);for(int x=l;x<=u;x++)P[k].own.a[x]=z;}sort(hulls.begin(),hulls.end());for(size_t q=1;q<hulls.size();q++){int u=hulls[q-1].second,v=hulls[q].first;cutIndex[u][v][k>>6]|=1ull<<(k&63);possibleCut[u]|=1u<<v;}}}
struct Word{int i;uint64_t bits;};
struct Worker{Stats st;int i,j;Graph g;vector<int>aa,bb,cc,xa,xb;vector<uint64_t>unseen;vector<Word>base;array<vector<Word>,10>scratch;
 Worker():unseen((P.size()+63)/64,0){}
 void candidateProfile(int k){unseen[k>>6]&=~(1ull<<(k&63));st.candidate_profiles++;
 Graph g1=graphP(P[j],P[k]);if(allConnected(g1,P[i]))return;Graph g2=graphP(P[i],P[k]);if(allConnected(g2,P[j]))return;if(allConnected(g,P[k]))return;
 aa.clear();bb.clear();cc.clear();for(int a:P[i].members)if(!connectedOwn(g1,P[A[a].profile],A[a].reverse))aa.push_back(a);if(aa.empty())return;for(int b:P[j].members)if(!connectedOwn(g2,P[A[b].profile],A[b].reverse))bb.push_back(b);if(bb.empty())return;for(int c:P[k].members)if(!connectedOwn(g,P[A[c].profile],A[c].reverse))cc.push_back(c);if(cc.empty())return;st.profile_survive++;
 for(int c:cc){const vector<int>*ap=&aa,*bp=&bb;if(aa.size()+bb.size()>8){Graph h1=graphPS(P[j],A[c]),h2=graphPS(P[i],A[c]);xa.clear();xb.clear();for(int a:aa)if(!connectedOwn(h1,P[A[a].profile],A[a].reverse))xa.push_back(a);if(xa.empty())continue;for(int b:bb)if(!connectedOwn(h2,P[A[b].profile],A[b].reverse))xb.push_back(b);if(xb.empty())continue;ap=&xa;bp=&xb;}
 for(int a:*ap)for(int b:*bp){st.actual_triples++;if(connectedOwn(graphS(A[a],A[b]),P[A[c].profile],A[c].reverse))continue;if(connectedOwn(graphS(A[a],A[c]),P[A[b].profile],A[b].reverse))continue;if(connectedOwn(graphS(A[b],A[c]),P[A[a].profile],A[a].reverse))continue;st.allthree++;if(!finish(A[a],A[b],A[c])){cerr<<"FAIL masks "<<A[a].mask<<" "<<A[b].mask<<" "<<A[c].mask<<"\n";fail=true;return;}}}
 }
 U path(int u,int v,U holes){U seen=1u<<u,front=seen;int parent[32];parent[u]=-1;while(front){int x=countr_zero(front);front&=front-1;U add=g.a[x]&full&~holes&~seen;while(add){int y=countr_zero(add);add&=add-1;parent[y]=x;if(y==v){U p=0;for(int z=parent[v];z!=u;z=parent[z])p|=1u<<z;return p;}seen|=1u<<y;front|=1u<<y;}}return 0;}
 void separate(int u,int v,U h,U avail,int need,const vector<Word>&eligible,int depth){st.branches++;U p=path(u,v,h);if(!p){for(auto [w,bits]:eligible){bits&=unseen[w];while(bits){int k=64*w+countr_zero(bits);bits&=bits-1;candidateProfile(k);if(fail)return;}}return;}if(!need)return;while(p){U bit=p&-p;p^=bit;if(!(avail&bit))continue;avail^=bit;int x=countr_zero(bit);auto&vnext=scratch[depth+1];vnext.clear();for(auto[w,bits]:eligible){bits&=unseen[w]&possibleHole[x][w];if(bits)vnext.push_back({w,bits});}if(!vnext.empty())separate(u,v,h|bit,avail,need-1,vnext,depth+1);if(fail)return;}}
 void run(){while(!fail&&(i=nexti++)<(int)P.size()){for(j=i;j<(int)P.size();j++){st.pairs++;if(!isweak(i,j))continue;st.weak++;g=graphP(P[i],P[j]);base.clear();fill(unseen.begin(),unseen.end(),0);for(size_t w=j>>6;w<unseen.size();w++){uint64_t v=weakmat[i][w]&weakmat[j][w];if(w==(size_t)(j>>6))v&=~0ull<<(j&63);if(v){unseen[w]=v;base.push_back({(int)w,v});}}if(base.empty())continue;
 for(int u=0;u<n;u++){U non=(full&~g.a[u])&possibleCut[u];while(non){int v=countr_zero(non);non&=non-1;U common=(g.a[u]&g.a[v])|rangeMask(u+1,v-1);int count=popcount(common);if(count>t)continue;st.witness_pairs++;auto &e=scratch[0];e.clear();for(auto[w,bits]:base){bits&=unseen[w]&cutIndex[u][v][w];if(!bits)continue;U h=common;while(h&&bits){int x=countr_zero(h);h&=h-1;bits&=possibleHole[x][w];}if(bits)e.push_back({w,bits});}if(e.empty())continue;U avail=full&~(common|(1u<<u)|(1u<<v));separate(u,v,common,avail,t-count,e,0);if(fail)return;}}}if(i%500==0)cerr<<"i="<<i<<" done\n";}}
};
int main(int argc,char**argv){if(argc>1){t=atoi(argv[1]);r=2*t+2;n=2*r+1;s=t+4;if(n>31||t<1)return 2;full=(1u<<n)-1;}int threads=argc>2?atoi(argv[2]):4;if(threads<1)return 2;for(int i=0;i<=n;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}supports();cerr<<"supports "<<A.size()<<" profiles "<<P.size()<<" desc "<<D.size()<<"\n";prep();prepIndex();prepareWeak(threads);cerr<<"prepped\n";vector<Worker>w(threads);vector<thread>th;auto start=chrono::steady_clock::now();for(auto&x:w)th.emplace_back([&x]{x.run();});for(auto&x:th)x.join();Stats z;for(auto&x:w){z.pairs+=x.st.pairs;z.weak+=x.st.weak;z.witness_pairs+=x.st.witness_pairs;z.branches+=x.st.branches;z.candidate_profiles+=x.st.candidate_profiles;z.profile_survive+=x.st.profile_survive;z.actual_triples+=x.st.actual_triples;z.allthree+=x.st.allthree;}cout<<(fail?"FAIL":"PASS")<<" t="<<t<<" supports="<<A.size()<<" profiles="<<P.size()<<" pairs="<<z.pairs<<" weak="<<z.weak<<" witness_pairs="<<z.witness_pairs<<" branches="<<z.branches<<" candidate_profiles="<<z.candidate_profiles<<" profile_survive="<<z.profile_survive<<" actual_triples="<<z.actual_triples<<" allthree="<<z.allthree<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return fail?1:0;}

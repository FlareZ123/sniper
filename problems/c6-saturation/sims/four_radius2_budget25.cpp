
// Exact resource-budget enumeration for radius-two nonadjacent-four-ear components.
// All vertices/edges are explicit. External hub paths are a necessary relaxation.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int lb(U x){return __builtin_ctzll(x);}
U bit(int i){return U(1)<<i;}
struct Graph {
  array<U,64> e{}; int n=0;
  bool path(int u,int v,int l,U seen=0)const{
    if(l==0)return u==v;
    if(u==v)return false;
    if(l==1)return bool(e[u]&bit(v));
    U q=e[u]&~(seen|bit(u)|bit(v));
    while(q){int w=lb(q);q&=q-1;if(path(w,v,l-1,seen|bit(u)))return true;}
    return false;
  }
  void raw(int u,int v){assert(u!=v&&!(e[u]&bit(v)));e[u]|=bit(v);e[v]|=bit(u);}
  bool add(int u,int v){if(path(u,v,5))return false;raw(u,v);return true;}
};
struct DSU {
  array<int,16> p{}; int comps=0;
  DSU()=default;
  DSU(int a):comps(a){iota(p.begin(),p.end(),0);}
  int root(int v)const{while(p[v]!=v)v=p[v];return v;}
  bool join(int u,int v){u=root(u);v=root(v);if(u==v)return false;p[u]=v;--comps;return true;}
};
struct Shape {int n,e; vector<pair<int,int>> edges; vector<int> deg; vector<vector<int>> autos;};
vector<Shape> shapes[10];
bool conn(int n,const vector<pair<int,int>>& E){
  DSU d(n);for(auto [u,v]:E)d.join(u,v);return d.comps==1;
}
int BUD;

// Canonical degree-ordered graph code, with all within-degree permutations.
U code_shape(int n,const vector<pair<int,int>>& E,vector<vector<int>>* autos=nullptr){
 vector<int> deg(n,0);for(auto [u,v]:E){deg[u]++;deg[v]++;}
 vector<int> p(n);iota(p.begin(),p.end(),0);
 sort(p.begin(),p.end(),[&](int u,int v){return deg[u]!=deg[v]?deg[u]<deg[v]:u<v;});
 vector<pair<int,int>> blocks;for(int l=0;l<n;){int r=l+1;while(r<n&&deg[p[r]]==deg[p[l]])r++;blocks.push_back({l,r});l=r;}
 int idx[10][10]{};int m=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)idx[u][v]=idx[v][u]=m++;
 U best=~U(0),orig=0;for(auto [u,v]:E)orig|=bit(idx[u][v]);
 function<void(int)> rec=[&](int b){
   if(b==(int)blocks.size()){
     int inv[10];for(int i=0;i<n;i++)inv[p[i]]=i;
     U q=0;for(auto [u,v]:E)q|=bit(idx[inv[u]][inv[v]]);
     best=min(best,q);
     if(autos&&q==orig){vector<int> z(n);for(int i=0;i<n;i++)z[i]=inv[i];autos->push_back(z);}
     return;
   }
   auto [l,r]=blocks[b];do{rec(b+1);}while(next_permutation(p.begin()+l,p.begin()+r));
 };
 rec(0);return best;
}
void gen_shapes(int vmax,int maxrho){
 shapes[1].push_back({1,0,{},vector<int>{0},vector<vector<int>>{{0}}});
 for(int n=2;n<=vmax;n++){
   set<U> keys;
   for(const auto& old:shapes[n-1]){
     int rho0=old.e-(n-1)+1;
     for(U m=1;m<bit(n-1);m++){
       int rho=rho0+pc(m)-1;
       if(rho>maxrho||n-2+3*rho>BUD)continue;
       auto E=old.edges;for(U w=m;w;w&=w-1)E.push_back({lb(w),n-1});
       U key=code_shape(n,E);if(!keys.insert(key).second)continue;
       vector<pair<int,int>> F;int k=0;
       for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,k++)if(key&bit(k))F.push_back({u,v});
       Shape s{n,(int)F.size(),F,vector<int>(n,0),{}};
       for(auto [u,v]:F){s.deg[u]++;s.deg[v]++;}
       code_shape(n,F,&s.autos);
       assert(!s.autos.empty());
       shapes[n].push_back(move(s));
     }
   }
 }
}
struct Template {const Shape* sh;int eta,s,rho;};
struct State {Graph g;DSU d;int R=0,rsum=0,ssum=0;U act=0;};
struct Stats {unsigned long long mark=0,colors=0,pos=0,neutral=0,complete=0,pathpass=0;};
int a,hx,hy,ear0; U allm,L,hue,hasmark;int t,ell,Z,basecost;vector<Template> T;vector<pair<int,int>> markE;
Stats stats;map<tuple<int,int,int,int>,unsigned long long> survivors;
int maxprint=12;
int budget(const State& st){return BUD-basecost-st.ssum-max(st.R,Z);}
bool viable(const State& st){
 return budget(st)>=0 && a+st.R+st.rsum<=2*BUD && st.g.n-5+ell<=5*(BUD-1)+3
 && pc(allm&~st.act)<=2*budget(st) && pc((allm^hasmark)&~st.act)<=budget(st);
}
void add_dummy(Graph& g,int u,int v,int len){int old=u;for(int i=1;i<len;i++){int w=g.n++;g.raw(old,w);old=w;}g.raw(old,v);}
void terminal(const State& st){
 if(st.d.comps!=1||st.R<Z)return;
 int d=basecost+st.ssum+st.R-1;
 if(d<0||d>=BUD)return;
 if(a+st.R+st.rsum>2*(d+1))return;
 // Leaves only on marked vertices, fixed L; every core neighbor except the hubs must have degree >=3.
 for(U q=L;q;q&=q-1){int u=lb(q);for(U w=st.g.e[u]&~(bit(hx)|bit(hy));w;w&=w-1)if(pc(st.g.e[lb(w)])<3)return;}
 stats.complete++;
 Graph g=st.g;
 bool p3=g.path(hx,hy,3),p4=g.path(hx,hy,4,bit(ear0)|bit(ear0+1)|bit(ear0+2)),p5=g.path(hx,hy,5);
 for(U q=L;q;q&=q-1){int u=lb(q),v=g.n++;g.raw(u,v);}
 int real=g.n;
 if(!p3)add_dummy(g,hx,hy,3);
 add_dummy(g,hx,hy,4);
 add_dummy(g,hx,hy,5);
 // Original vertices include chosen ear, hubs, component, and its leaves.
 for(int u=0;u<real;u++)for(int v=u+1;v<real;v++)
   if(!(g.e[u]&bit(v))&&!g.path(u,v,5))return;
 stats.pathpass++;
 survivors[{d,p3,p4,p5}]++;
 // Exact terminal properties used by the theorem (not pruning).
 assert(d==6 && a==4 && st.R+st.rsum==1 && L==0 && real-5==6);
 assert(p4 && p5);
 if(p3) assert(min(pc(st.g.e[hx]),pc(st.g.e[hy]))==2);
 if(maxprint-->0){
   cout<<"SURVIVOR d="<<d<<" marks="<<a<<" r="<<st.R+st.rsum<<" L="<<L<<" hue="<<hue<<" p="<<p3<<p4<<p5<<" nP="<<real-5<<" edges:";
   for(int u=0;u<real;u++)for(int v=u+1;v<real;v++)if(g.e[u]&bit(v))cout<<" "<<u<<"-"<<v;
   cout<<"\n";
 }
}
vector<pair<int,int>> neutralPairs;
vector<U> masksBySize[16];
void neutral(const State& st,int start){
 stats.neutral++;
 if(st.d.comps==1)terminal(st);
 for(int i=start;i<(int)neutralPairs.size();i++){
   auto [u,v]=neutralPairs[i];
   State q=st; if(!q.d.join(u,v))q.R++;
   if(budget(q)<0||a+q.R+q.rsum>2*BUD||q.g.n-5+ell+2>5*(BUD-1)+3)continue;
   if(q.g.path(u,v,3))continue; // new length-three path would close a 6-cycle.
   int z=q.g.n;q.g.n+=2;q.g.raw(u,z);q.g.raw(z,z+1);q.g.raw(z+1,v);
   neutral(q,i+1);
 }
}
struct Key {int ti=-1;vector<U> ports;};
bool keyless(const Key& x,const Key& y){return x.ti!=y.ti?x.ti<y.ti:x.ports<y.ports;}
void positive(const State&,Key,bool);
void attach(const State& st,int ti,const vector<U>& ports,Key low,bool activePhase,int missing){
 const auto& tp=T[ti];const auto& sh=*tp.sh;
 U act=st.act;for(U p:ports)if(pc(p)>=2)act|=p;
 if(missing>=0&&!(act&bit(missing)))return;
 if(!activePhase&&keyless(Key{ti,ports},low))return;
 // Canonicalize connector port lists under internal graph automorphisms.
 for(const auto& perm:sh.autos){for(int i=0;i<sh.n;i++){if(ports[perm[i]]<ports[i])return;if(ports[perm[i]]>ports[i])break;}}
 State q=st;q.act=act;q.rsum+=tp.rho;q.ssum+=tp.s;
 int first=-1;
 for(U p:ports)for(U w=p;w;w&=w-1){
   int u=lb(w);if(first<0)first=u;else if(!q.d.join(first,u))q.R++;
 }
 if(!viable(q))return;
 int z=q.g.n;q.g.n+=sh.n;if(q.g.n-5+ell>5*(BUD-1)+3)return;
 for(auto [u,v]:sh.edges)if(!q.g.add(z+u,z+v))return;
 for(int i=0;i<sh.n;i++)for(U w=ports[i];w;w&=w-1)if(!q.g.add(z+i,lb(w)))return;
 if(activePhase)positive(q,Key{},true);
 else positive(q,Key{ti,ports},false);
}
void ports_rec(const State& st,int ti,int i,int rem,vector<U>& ports,Key low,bool phase,int missing){
 const auto& tp=T[ti];const auto& sh=*tp.sh;
 if(i==sh.n){
   if(rem)return;
   if(sh.n==1&&!(ports[0]&hasmark))return; // midpoint-to-B three-path must use a marked edge
   attach(st,ti,ports,low,phase,missing);return;
 }
 for(int c=1;c<=min(a,rem+1);c++)for(U p:masksBySize[c]){
   if(c+sh.deg[i]<2)continue;
   if(c+sh.deg[i]==2&&(p&L))continue;
   ports[i]=p;
   ports_rec(st,ti,i+1,rem-(c-1),ports,low,phase,missing);
 }
}
void positive(const State& st,Key low,bool activePhase){
 stats.pos++;
 if(!viable(st))return;
 int missing=(st.act==allm)?-1:lb(allm&~st.act);
 if(missing<0&&activePhase){positive(st,Key{},false);return;}
 if(!activePhase){assert(missing<0);neutral(st,0);}
 int rem=budget(st);
 for(int ti=0;ti<(int)T.size();ti++){
   const auto& tp=T[ti];
   if(tp.s>rem||(!activePhase&&ti<low.ti))continue;
   if(missing>=0&&tp.eta==0)continue;
   if(missing>=0&&tp.sh->n==1&&tp.eta==1&&(L&bit(missing)))continue;
   // At most 2 eta marks get activated (singleton k=eta+1 also fits).
   if(pc(allm&~st.act)>2*tp.eta+2*(rem-tp.s))continue;
   vector<U> ports(tp.sh->n);
   ports_rec(st,ti,0,tp.eta,ports,low,activePhase,missing);
 }
}
void processM(int am,const vector<pair<int,int>>& E){
 a=am;if(a<2)return;allm=bit(a)-1;
 static int cachedA=-1;
 if(cachedA!=a){cachedA=a;for(auto& xs:masksBySize)xs.clear();for(U p=1;p<=allm;p++)masksBySize[pc(p)].push_back(p);}
 t=E.size();markE=E;hx=a;hy=a+1;ear0=a+2;
 vector<U> M(a,0);State init;init.d=DSU(a);init.g.n=a+5;
 for(auto [u,v]:E){M[u]|=bit(v);M[v]|=bit(u);if(!init.g.add(u,v))return;if(!init.d.join(u,v))init.R++;}
 if(a+init.R>2*BUD)return;
 hasmark=0;for(int u=0;u<a;u++){if(M[u])hasmark|=bit(u);for(U w=M[u];w;w&=w-1)if(pc(M[lb(w)])>=2)init.act|=bit(u);}
 stats.mark++;
 for(L=hasmark;;L=(L-1)&hasmark){
   ell=pc(L);Z=0;for(auto [u,v]:E)if(pc(M[u])==1&&pc(M[v])==1&&(L&bit(u))&&(L&bit(v)))Z++;
   basecost=2*t-ell;
   if(basecost+max(init.R,Z)<=BUD&&pc(allm&~init.act)<=2*(BUD-basecost-max(init.R,Z))&&pc(allm^hasmark)<=BUD-basecost-max(init.R,Z)){
     for(hue=1;hue<allm;hue+=2){ // mark zero has color one; swap hubs covers complement
       bool ok=true;
       // Isolates are interchangeable; put color-one isolates first.
       bool seen_zero=false;
       for(int u=0;u<a;u++)if(!(hasmark&bit(u))){if(!(hue&bit(u)))seen_zero=true;else if(seen_zero){ok=false;break;}}
       if(!ok)continue;
       for(int u=0;u<a;u++){
         U same=(hue&bit(u))?hue:(allm^hue);
         if(pc(same)==1&&((L&bit(u))||!(M[u]&~same))){ok=false;break;}
       }
       if(!ok)continue;
       State q=init;bool valid=true;
       for(int u=0;u<a;u++)if(!q.g.add(u,(hue&bit(u))?hx:hy)){valid=false;break;}
       if(!valid)continue;
       q.g.raw(hx,ear0);q.g.raw(ear0,ear0+1);q.g.raw(ear0+1,ear0+2);q.g.raw(ear0+2,hy);
       neutralPairs.clear();for(int u=0;u<a;u++)for(int v=u+1;v<a;v++)if(!(L&(bit(u)|bit(v))))neutralPairs.push_back({u,v});
       stats.colors++;
       positive(q,Key{},true);
     }
   }
   if(!L)break;
 }
}
vector<const Shape*> Mtypes;
void mark_rec(int a0,vector<pair<int,int>>& E,int start,int mincost){
 if(a0>=2)processM(a0,E);
 for(int i=start;i<(int)Mtypes.size();i++){
   auto s=Mtypes[i];int w=max(0,2*s->e-s->n);
   if(a0+s->n>2*BUD||mincost+w>BUD)continue;
   int old=E.size();for(auto [u,v]:s->edges)E.push_back({a0+u,a0+v});
   mark_rec(a0+s->n,E,i,mincost+w);E.resize(old);
 }
}
int main(int argc,char**argv){
 BUD=argc>1?atoi(argv[1]):3;assert(BUD>=1&&BUD<=7);
 gen_shapes(BUD+2,BUD/3);
 for(int j=1;j<=BUD+2;j++)for(auto& sh:shapes[j]){
   int rho=sh.e-sh.n+1;
   for(int eta=0;eta<=BUD+2;eta++){
     int s=j-2+2*eta+3*rho;
     if(j==1&&eta<1)continue;
     if(s<=0||s>BUD)continue;
     T.push_back({&sh,eta,s,rho});
   }
   if(max(0,2*sh.e-sh.n)<=BUD)Mtypes.push_back(&sh);
 }
 vector<pair<int,int>> E;
 mark_rec(0,E,0,0);
 cout<<"budget "<<BUD<<" mark "<<stats.mark<<" colors "<<stats.colors<<" positive "<<stats.pos<<" neutral "<<stats.neutral<<" complete "<<stats.complete<<" pathpass "<<stats.pathpass<<"\n";
 for(auto [k,v]:survivors){auto [d,p3,p4,p5]=k;cout<<"d="<<d<<" role="<<p3<<p4<<p5<<" count="<<v<<"\n";}
 if(BUD<=6)assert(survivors.empty());
 if(BUD==7){
   assert(stats.mark==3872 && stats.colors==153291 && stats.pos==769467 && stats.neutral==116769 && stats.complete==60158 && stats.pathpass==3);
   assert(survivors.size()==2);
   assert((survivors[make_tuple(6,0,1,1)]==2 && survivors[make_tuple(6,1,1,1)]==1));
 }
 cout<<"PASS\n";
}

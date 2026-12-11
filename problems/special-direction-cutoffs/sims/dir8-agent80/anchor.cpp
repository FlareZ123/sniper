#define main join_main
#include "join.cpp"
#undef main
#include <omp.h>
struct Ref{int id,h;};
struct CG{int a,b,c;vector<Prof> v;};
vector<CG> groups;
vector<Ref> refs;
int gid(int a,int b,int c){return (a*p+b)*p+c;}
void prepare_groups(){
 refs.resize(p*p*p,{-1,0});vector<int> canon(p*p*p,-1);
 for(int a=1;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++){
 int t=gid(a,b,c),best=t,hbest=1;
 for(int h=1;h<p;h++){int z=gid(M[a][P[6][h]],M[b][P[4][h]],M[c][P[3][h]]);if(z<best)best=z,hbest=h;}
 if(canon[best]<0){canon[best]=groups.size();groups.push_back({best/p/p,best/p%p,best%p,{}});}
 refs[t]={canon[best],inv[hbest]};
 }
 cout<<"canonical groups="<<groups.size()<<endl;
}
void generate(int n){
 int cap=n*(p-n)-7*40;uint64_t total=0,bases=0;int lowmin=INF,lowmax=0,nonlowmin=INF;
 #pragma omp parallel for reduction(+:total,bases) reduction(min:lowmin,nonlowmin) reduction(max:lowmax) schedule(dynamic,1)
 for(int id=0;id<(int)groups.size();id++){
 auto&g=groups[id];g.v.clear();int r[MAX],s[MAX];for(int x=0;x<p;x++)r[x]=add(add(M[g.a][P[6][x]],M[g.b][P[4][x]]),M[g.c][P[3][x]]);
 for(int d=0;d<p;d++){
 for(int x=0;x<p;x++)s[x]=add(r[x],M[d][P[2][x]]);
 for(int e=0;e<p;e++){
 uint8_t hist[MAX]={};int S=0,V=0;for(int x=0;x<p;x++){int h=add(s[x],M[e][x]);++hist[h];S+=h;V+=h*h;}
 assert(S%p==0&&V%p==0);int nn=S/p,v=V/p;
 for(int f=0;f<p;f++){int w=v-nn*nn;if(nn==n){
 assert(w>=40);if(w<56){assert((w==40||w==42)&&g.c==0);lowmin=min(lowmin,w);lowmax=max(lowmax,w);}else nonlowmin=min(nonlowmin,w);
 if(w<=cap)g.v.push_back({g.c,d,e,f,w});}
 int h=hist[p-1-f];v+=2*nn+1-p*h;nn+=1-h;}bases++;
 }}
 sort(g.v.begin(),g.v.end());total+=g.v.size();
 }
 cout<<"n="<<n<<" cap="<<cap<<" bases="<<bases<<" stored="<<total<<" low="<<lowmin<<","<<lowmax<<" nonlowmin="<<nonlowmin<<endl;
}
int minABC[MAX][MAX][MAX],minAB[MAX][MAX];
vector<int> lowB[MAX];
void minima(){
 for(int a=1;a<p;a++){lowB[a].clear();for(int b=0;b<p;b++){
 minAB[a][b]=INF;
 for(int c=0;c<p;c++){auto& g=groups[refs[gid(a,b,c)].id];int w=g.v.empty()?INF:g.v.front().v;minABC[a][b][c]=w;minAB[a][b]=min(minAB[a][b],w);}
 if(minABC[a][b][0]<56)lowB[a].push_back(b);
 }}
}
struct AC{uint64_t dir=0,anchor=0,b=0,c=0,left=0,right=0;};
bool lowjoin(Dir ds,Dir a,array<int,8>b,array<int,8> c,array<bool,8> islow,int n,AC&ct){
 const int T=n*(p-n);int mv=0;array<int,8> mins;for(int i=0;i<8;i++){mins[i]=minABC[a[i]][b[i]][c[i]];mv+=mins[i];}if(mv>T)return false;
 array<Cgroup,8> g;array<const Cgroup*,8> ptr;for(int i=0;i<8;i++){
 auto ref=refs[gid(a[i],b[i],c[i])];auto& l=groups[ref.id].v;int cap=mins[i]+T-mv;if(islow[i])cap=min(cap,42);
 g[i].c=c[i];g[i].minv=mins[i];for(auto z:l){if(z.v>cap)break;g[i].list.push_back({c[i],M[z.d][P[2][ref.h]],M[z.e][ref.h],z.f,z.v});}assert(!g[i].list.empty());ptr[i]=&g[i];
 }
 Counts c0;bool ans=join(ds,a,b,ptr,n,c0);ct.c+=c0.c;ct.left+=c0.left;ct.right+=c0.right;return ans;}
bool anchor_search(const vector<Dir>& D,const vector<int>& S,int n,int s0=0,int ns=1){
 const int T=n*(p-n);AC ct;for(int index=s0;index<(int)D.size();index+=ns)for(int L:S){Dir ds=D[index],a=leading(ds,L);ct.dir++;
 for(int x=0;x<8;x++)for(int y=x+1;y<8;y++)for(int z=y+1;z<8;z++){
 if(lowB[a[x]].empty()||lowB[a[y]].empty()||lowB[a[z]].empty())continue;
 array<int,8> ord={x,y,z,0,0,0,0,0};int pos=3;array<bool,8> low{};low[x]=low[y]=low[z]=true;for(int i=0;i<8;i++)if(!low[i])ord[pos++]=i;
 Solve sol4(ds,4,ord),sol3(ds,3,ord);array<array<int,8>,MAX> cc{};for(int t=0;t<p;t++){cc[t][ord[3]]=t;sol3.complete(cc[t]);}
 for(int bx:lowB[a[x]])for(int by:lowB[a[y]])for(int bz:lowB[a[z]]){
 ct.anchor++;array<int,8>b{};b[x]=bx;b[y]=by;b[z]=bz;sol4.complete(b);
 int v=0;for(int i=0;i<8;i++)v+=low[i]?minABC[a[i]][b[i]][0]:minAB[a[i]][b[i]];if(v>T)continue;ct.b++;
 for(int t=0;t<p;t++)if(lowjoin(ds,a,b,cc[t],low,n,ct)){cout<<"FOUND anchor counts dir="<<ct.dir<<" anchor="<<ct.anchor<<" b="<<ct.b<<" c="<<ct.c<<" left="<<ct.left<<" right="<<ct.right<<endl;return true;}
 }}
 }
 cout<<"NO anchor n="<<n<<" slice="<<s0<<"/"<<ns<<" dir="<<ct.dir<<" anchor="<<ct.anchor<<" b="<<ct.b<<" c="<<ct.c<<" left="<<ct.left<<" right="<<ct.right<<endl;return false;}
int main(int argc,char**argv){p=41;prep();prepare_groups();auto D=orbits();auto S=scales();cout<<"p="<<p<<" orbits="<<D.size()<<" scales="<<S.size()<<endl;assert(argc>=2);for(int k=1;k<argc;k++){int n=atoi(argv[k]);generate(n);minima();if(anchor_search(D,S,n))return 1;}return 0;}

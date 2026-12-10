#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <string>
using namespace std;
using B=uint8_t;using U=uint64_t;
struct M { U w[4]{}; void set(int i){w[i>>6]|=1ull<<(i&63);} bool has(int i)const{return (w[i>>6]>>(i&63))&1;} bool any()const{return w[0]|w[1]|w[2]|w[3];} int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);} M operator&(const M&b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};} M operator|(const M&b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};} M operator~()const{return {{~w[0],~w[1],~w[2],~w[3]}};} M& operator&=(const M&b){for(int i=0;i<4;i++)w[i]&=b.w[i];return *this;} M& operator|=(const M&b){for(int i=0;i<4;i++)w[i]|=b.w[i];return *this;} template<class F> void each(F f)const{for(int j=0;j<4;j++){U a=w[j];while(a){int k=__builtin_ctzll(a);f(j*64+k);a&=a-1;}}}};
static B mul[256][256],inv[256];static M par[256],can[256];
static B gf(int x,int y){int s=0;while(y){if(y&1)s^=x;y>>=1;x<<=1;if(x&256)x^=0x11b;}return s;}
void init(){for(int i=0;i<256;i++)for(int j=0;j<256;j++){mul[i][j]=gf(i,j);if(mul[i][j]==1)inv[i]=j;if(__builtin_parity(i&j))par[i].set(j);}for(int i=1;i<256;i++){assert(mul[i][inv[i]]==1);can[i]=~par[i&-i];}}
vector<int> topclasses(){bool done[256]={};vector<int> out;for(int a=2;a<256;a++)if(!done[a]){out.push_back(a);vector<int> todo={a};done[a]=1;for(size_t k=0;k<todo.size();k++){int x=todo[k];for(int y:{x^1,(int)inv[x],(int)mul[x][x]})if(!done[y]){done[y]=1;todo.push_back(y);}}}return out;}
struct Coset{vector<B> xs; M invs; array<M,256> func; M goodell;};
struct Row{vector<B> S,reps;array<B,256> cls; vector<Coset> local;};
static Row rows[256];static vector<B> E;static B emod[256];
void mkrow(int r){auto &R=rows[r];R.S.clear();R.reps.clear();R.local.clear();bool used[256]={};for(auto e:E)for(auto f:E){int x=e^mul[r][f];if(!used[x]){used[x]=1;R.S.push_back(x);}}sort(R.S.begin(),R.S.end());fill(begin(used),end(used),false);for(int x=0;x<256;x++)if(!used[x]){int k=R.reps.size();R.reps.push_back(x);for(int s:R.S){int y=x^s;used[y]=1;R.cls[y]=k;}}assert(R.reps[0]==0);}
void mklocal(int r){auto &R=rows[r];R.local.resize(R.reps.size());for(int k=1;k<(int)R.reps.size();k++){auto &C=R.local[k];for(int s:R.S){int x=R.reps[k]^s;assert(x);C.xs.push_back(x);C.invs.set(inv[x]);}for(int ell=1;ell<256;ell++){M mask=can[ell];mask.w[0]&=~1ull;for(int x:C.xs){int t=inv[x];if(!__builtin_parity(ell&t))mask&=~par[t];}C.func[ell]=mask;if(mask.any())C.goodell.set(ell);}}}
void prepare(int a){E={0,1,(B)a,(B)(1^a)};for(int x=0;x<256;x++){int y=x;for(int e:E)y=min(y,x^e);emod[x]=y;}for(int r=2;r<256;r++)mkrow(r);for(int r=2;r<256;r+=2)mklocal(r);}
// xI+g_p+r g_q on ker ell, with g_p,g_q binary functionals.
struct Constraints { M m[3]; };
void add(Constraints &cs,int r,int f){auto &R=rows[r];assert(R.cls[f]);for(int s:R.S){int x=f^s;assert(x);int t=inv[x];cs.m[0].set(t);cs.m[1].set(mul[r][t]);cs.m[2].set(mul[r^1][t]);}}
bool pairOK(const Constraints &cs,int ell,int u,int v){for(int i=0;i<4;i++){U base=~par[ell].w[i],a=par[u].w[i],b=par[v].w[i];if(base&((cs.m[0].w[i]&a&~b)|(cs.m[1].w[i]&~a&b)|(cs.m[2].w[i]&a&b)))return false;}return true;}
struct Stat{uint64_t prefixes=0,scalar=0,ellcases=0,ucases=0,vtests=0,leaves=0;};
void scan(int a,int beginidx,int endidx,const char* path){prepare(a);FILE* file=fopen(path,"w");assert(file);Stat n;int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<beginidx||tid>=endidx)continue;n.prefixes++;auto &A=rows[p],&Brow=rows[q],&C=rows[p^q];int r[4],k=0;for(int ep=0;ep<2;ep++)for(int eq=0;eq<2;eq++)r[k++]=mul[p^ep][inv[q^eq]];for(int i=1;i<(int)A.reps.size();i++){int f=A.reps[i];auto &L=A.local[i];for(int g=0;g<256;g++)if(emod[g]==g){int j=Brow.cls[g],l=C.cls[f^g];if(!j||!l)continue;bool ok=true;int z[4];for(int i=0;i<4;i++){z[i]=f^mul[r[i]][g];if(!rows[r[i]].cls[z[i]]){ok=false;break;}}if(!ok)continue;n.scalar++;auto &N=Brow.local[j];auto &O=C.local[l];M es=L.goodell&N.goodell&O.goodell;if(!es.any())continue;Constraints cs;for(int i=0;i<4;i++)add(cs,r[i],z[i]);es.each([&](int ell){n.ellcases++;auto &lm=L.func[ell],&nm=N.func[ell],&om=O.func[ell];lm.each([&](int u){n.ucases++;nm.each([&](int v){if(!om.has(u^v))return;n.vtests++;if(!pairOK(cs,ell,u,v))return;n.leaves++;fprintf(file,"%d %d %d %d %d %d %d %d\n",a,p,q,f,g,ell,u,v);});});});}}}assert(tid==2666);fclose(file);printf("PREFIX %d %d %d T %llu scalar %llu ell %llu u %llu v %llu leaves %llu\n",a,beginidx,endidx,(unsigned long long)n.prefixes,(unsigned long long)n.scalar,(unsigned long long)n.ellcases,(unsigned long long)n.ucases,(unsigned long long)n.vtests,(unsigned long long)n.leaves);fflush(stdout);}

struct Edge{int i,j;Constraints cs;};
void extend(const char* infile,const char* outfile){
 FILE* fin=fopen(infile,"r"),*out=fopen(outfile,"w");assert(fin&&out);
 int a,p,q,f,g,ell,u,v,oldA=-1;uint64_t leaves=0,inputs=0,spaces=0,scalar=0,wtests=0;uint64_t per[8]={};
 while(fscanf(fin,"%d%d%d%d%d%d%d%d",&a,&p,&q,&f,&g,&ell,&u,&v)==8){
  inputs++;if(a!=oldA){prepare(a);oldA=a;}
  int t[8]={};for(int i=0;i<8;i++)t[i]=((i&1)?1:0)^((i&2)?p:0)^((i&4)?q:0);
  int count=0;
  for(int z=1;z<256;z++){
   bool least=true;for(int x:t)if((z^x)<z){least=false;break;}if(!least)continue;
   spaces++;count++;
   int P[16]={};for(int i=0;i<16;i++)P[i]=t[i&7]^((i&8)?z:0);
   for(int h=0;h<256;h++)if(emod[h]==h){
    int F[16]={};for(int i=0;i<16;i++)F[i]=((i&2)?f:0)^((i&4)?g:0)^((i&8)?h:0);
    vector<Edge> edges;bool good=true;
    for(int i=1;i<16&&good;i++)for(int j=i+1;j<16;j++)if((i^j)>j&&(i&8||j&8)){
     int r=mul[P[i]][inv[P[j]]],x=F[i]^mul[r][F[j]];if(!rows[r].cls[x]){good=false;break;}
     Edge e{i,j,{}};add(e.cs,r,x);edges.push_back(e);
    }
    if(!good)continue;assert(edges.size()==28);scalar++;
    can[ell].each([&](int w){wtests++;int G[16]={};for(int i=0;i<16;i++)G[i]=((i&2)?u:0)^((i&4)?v:0)^((i&8)?w:0);
     for(auto &e:edges)if(!pairOK(e.cs,ell,G[e.i],G[e.j]))return;
     leaves++;fprintf(out,"%d %d %d %d %d %d %d %d %d %d %d\n",a,p,q,z,f,g,h,ell,u,v,w);
    });
   }
  }assert(count==31);
 }
 assert(feof(fin));fclose(fin);fclose(out);printf("EXTEND inputs %llu spaces %llu scalar %llu wtests %llu leaves %llu\n",(unsigned long long)inputs,(unsigned long long)spaces,(unsigned long long)scalar,(unsigned long long)wtests,(unsigned long long)leaves);
}
int main(int argc,char**argv){init();auto tops=topclasses();fprintf(stderr,"TOPS");for(int a:tops)fprintf(stderr," %d",a);fprintf(stderr,"\n");assert(tops.size()==8);if(argc==4&&string(argv[1])=="extend"){extend(argv[2],argv[3]);return 0;}if(argc!=5){fprintf(stderr,"usage: %s topIndex firstT endT outfile\n",argv[0]);return 2;}int i=atoi(argv[1]);assert(i>=0&&i<8);scan(tops[i],atoi(argv[2]),atoi(argv[3]),argv[4]);}

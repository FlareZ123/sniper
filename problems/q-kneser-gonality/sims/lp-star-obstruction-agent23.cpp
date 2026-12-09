#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int R=1024, N=5, Q=4;
using Vec=uint16_t;
using Line=array<Vec,16>;
using Perm=array<Vec,R>;
static Vec mul[R][R],inv[R],fro[R],tr[R];
static uint8_t subidx[R];
static array<Vec,4> scalars;
static vector<Line> lines;
struct UData {array<uint8_t,R> id{};array<Vec,16> reps{};array<Vec,64> elem{};Vec l1,l2;};
static vector<UData> spaces;
static uint64_t tests=0,passes1=0,passes2=0,passes3=0,full=0;
static int highfield=0,highrepl=0;static uint64_t inputs=0;
static Vec prod(Vec x,Vec y) { return mul[x][y]; }
static Vec power(Vec x,int p){Vec a=1;while(p){if(p&1)a=prod(a,x);x=prod(x,x);p>>=1;}return a;}
static void init(){
  // GF(2^10), polynomial X^10+X^3+1, 2 is primitive (checked).
  array<Vec,2046> ex{};array<int,R> lg{};lg.fill(-1);Vec x=1;
  for(int i=0;i<1023;i++){assert(lg[x]<0);lg[x]=i;ex[i]=ex[i+1023]=x;x<<=1;if(x&R)x^=0x409;}
  assert(x==1);for(int a=1;a<R;a++)for(int b=1;b<R;b++)mul[a][b]=ex[lg[a]+lg[b]];
  for(int a=1;a<R;a++){inv[a]=ex[1023-lg[a]];assert(prod(a,inv[a])==1);}
  Vec omega=ex[341];scalars={0,1,omega,Vec(omega^1)};assert(prod(omega,omega)==(omega^1));
  subidx[0]=0;subidx[1]=1;subidx[omega]=2;subidx[omega^1]=3;
  for(int a=0;a<R;a++){fro[a]=power(a,4);Vec v=a,s=0;for(int i=0;i<N;i++){s^=v;v=power(v,4);}assert(v==a);tr[a]=s;assert(find(scalars.begin(),scalars.end(),s)!=scalars.end());}
  vector<Vec> pts;
  for(Vec a=1;a<R;a++)if(a==min({a,prod(a,omega),prod(a,omega^1)}))pts.push_back(a);
  assert(pts.size()==341);
  set<Line> uniq;
  for(size_t i=0;i<pts.size();i++)for(size_t j=i+1;j<pts.size();j++){
    Line L{};int b=0;for(Vec s:scalars)for(Vec t:scalars)L[b++]=prod(s,pts[i])^prod(t,pts[j]);
    sort(L.begin(),L.end());assert(adjacent_find(L.begin(),L.end())==L.end());uniq.insert(L);
  }
  lines.assign(uniq.begin(),uniq.end());assert(lines.size()==5797);
  for(const Line &L:lines){Vec a=L[1],b=0;for(Vec z:L)if(z&&find(scalars.begin(),scalars.end(),prod(z,inv[a]))==scalars.end()){b=z;break;}assert(b);
    UData U;U.l1=a;U.l2=b;int n=0;array<int,16> cnt{};
    for(int z=0;z<R;z++){int id=subidx[tr[prod(a,z)]]+4*subidx[tr[prod(b,z)]];U.id[z]=id;if(cnt[id]++==0)U.reps[id]=z;if(!id)U.elem[n++]=z;}
    assert(n==64);for(int c:cnt)assert(c==64);spaces.push_back(U);
  }
  cout<<"GF(1024), GF(4) element "<<omega<<", lines "<<lines.size()<<", orthogonal 3-spaces "<<spaces.size()<<endl;
}
static bool minFroLine(const Line &L){Line t=L;for(int i=1;i<N;i++){for(Vec &x:t)x=fro[x];sort(t.begin(),t.end());if(t<L)return false;}return true;}
static bool minFroElem(Vec x){Vec y=x;for(int i=1;i<N;i++){y=fro[y];if(y<x)return false;}return true;}
static vector<Vec> projReps(){vector<Vec> p;for(Vec z=1;z<R;z++)if(z==min({z,prod(z,scalars[2]),prod(z,scalars[3])}))p.push_back(z);assert(p.size()==341);return p;}
static Perm binomial(int s){Perm f{};for(int x=0;x<R;x++)f[x]=power(x,1<<(2*s))^prod(scalars[2],power(x,1<<(2*(N-s))));return f;}
static Perm invertMinus(const Perm &f,Vec m){Perm g{};array<bool,R> seen{};for(Vec x=0;x<R;x++){Vec z=f[x]^prod(m,x);assert(!seen[z]);seen[z]=true;g[z]=x;}return g;}
static void witness(const Perm &P,const UData &U,Vec a,Vec u,Vec v,int s,int H){
  cout<<"WITNESS s="<<s<<" high="<<H<<" Cbasis="<<u<<","<<v<<" annihilator="<<U.l1<<","<<U.l2<<" offsets="<<a<<","<<P[a]<<"\n";
  for(Vec w:U.elem)assert(U.id[P[a^w]]==U.id[P[a]]);
  cout<<"64 exact coset images verified."<<endl;exit(0);
}
static void check(const Perm &P,Vec u,Vec v,int s,int H){
  inputs++;for(const UData &U:spaces){const auto &id=U.id;const auto &e=U.elem;
    for(Vec a:U.reps){tests++;const uint8_t y=id[P[a]];
      if(id[P[a^e[1]]]!=y)continue;passes1++;
      if(id[P[a^e[8]]]!=y)continue;passes2++;
      if(id[P[a^e[32]]]!=y)continue;passes3++;
      bool ok=true;for(int i=2;i<64;i++){if(id[P[a^e[i]]]!=y){ok=false;break;}}
      if(ok){full++;witness(P,U,a,u,v,s,H);}
    }
  }
}
static void scalarInvariant(const Perm &g,int s,int H,bool froReduce){
  // Graph slopes indexed by evaluation at input 1. On the replaced orbit,
  // g(t)/t gives that index and g(v*t)/t is the evaluation at v.
  array<Vec,R> ts{};for(Vec t:projReps()){Vec a=prod(g[t],inv[t]);assert(ts[a]==0);ts[a]=t;}
  int cnt=0;for(const Line &L:lines){if(!binary_search(L.begin(),L.end(),Vec(1)))continue;cnt++;if(froReduce&&!minFroLine(L))continue;
    Vec v=0;for(Vec z:L)if(z&&find(scalars.begin(),scalars.end(),z)==scalars.end()){v=z;break;}assert(v);
    Perm P{};array<bool,R> seen{};for(Vec a=0;a<R;a++){Vec t=ts[a];P[a]=t?prod(g[prod(v,t)],inv[t]):prod(a,v);assert(!seen[P[a]]);seen[P[a]]=true;}
    check(P,1,v,s,H);
  }assert(cnt==85);highfield++;
}
static void replacement(const Perm &f,int s){
  vector<Perm> orig;array<bool,R> in{};
  for(Vec t:projReps()) {Vec a=prod(f[t],inv[t]);assert(!in[a]);in[a]=true;Perm p{};for(Vec x=0;x<R;x++)p[x]=prod(f[prod(t,x)],inv[t]);orig.push_back(p);}
  for(Vec a=0;a<R;a++)if(!in[a]){Perm p{};for(Vec x=0;x<R;x++)p[x]=prod(a,x);orig.push_back(p);}
  assert(orig.size()==R);vector<Perm> maps(1);int skipped=0;
  for(const auto &T:orig){if(T==f){skipped++;continue;}Perm M{};array<bool,R> seen{};for(Vec x=0;x<R;x++){Vec a=T[x]^f[x];assert(!seen[a]);seen[a]=true;M[a]=x;}maps.push_back(M);}
  assert(skipped==1&&maps.size()==R);
  // Transformed vertical is the old f-graph, old vertical becomes zero graph.
  for(const Line &L:lines){if(!minFroLine(L))continue;Vec u=L[1],v=0;for(Vec z:L)if(z&&find(scalars.begin(),scalars.end(),prod(z,inv[u]))==scalars.end()){v=z;break;}assert(v);
    Perm P{};array<bool,R> sx{},sy{};for(const Perm &T:maps){Vec a=T[u],b=T[v];assert(!sx[a]&&!sy[b]);sx[a]=sy[b]=true;P[a]=b;}
    check(P,u,v,s,-2);
  }highrepl++;
}
int main(int argc,char **argv){
  init();int s0=argc>1?atoi(argv[1]):1,s1=argc>1?s0:2;
  for(int s=s0;s<=s1;s++){auto start=chrono::steady_clock::now();Perm f=binomial(s);array<bool,R> in{};for(Vec t:projReps()){Vec a=prod(f[t],inv[t]);assert(!in[a]);in[a]=true;}
    uint64_t before=tests,bi=inputs;int hf=highfield;scalarInvariant(f,s,-1,true);
    for(Vec m=0;m<R;m++)if(!in[m]&&minFroElem(m)) {auto g=invertMinus(f,m);scalarInvariant(g,s,m,fro[m]==m);if(highfield%20==0)cout<<"s="<<s<<" retained representatives tested "<<highfield-hf<<" cosets "<<tests-before<<endl;}
    replacement(f,s);cout<<"s="<<s<<" field-high representatives "<<highfield-hf<<" replacement-high representatives 1 inputs "<<inputs-bi<<" coset tests "<<tests-before<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec"<<endl;
  }
  cout<<"PASS no sharp star; high field "<<highfield<<", high replacement "<<highrepl<<", input planes "<<inputs<<", coset tests "<<tests<<", pass1 "<<passes1<<", pass2 "<<passes2<<", pass3 "<<passes3<<", full "<<full<<endl;
return 0;
}

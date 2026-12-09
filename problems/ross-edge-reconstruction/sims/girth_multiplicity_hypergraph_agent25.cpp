#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t; using T=array<int,3>; using P=array<int,2>;
int pc(Mask m){return __builtin_popcountll(m);} int low(Mask m){assert(m);return __builtin_ctzll(m);} Mask bit(int i){assert(i>=0&&i<64);return Mask(1)<<i;}
T sort3(int a,int b,int c){T t={a,b,c};sort(t.begin(),t.end());return t;}
T edge(int c,int q,int r){return {c,min(q,r),max(q,r)};}
struct Req {Mask v,e; bool operator<(const Req&o)const{return tie(v,e)<tie(o.v,o.e);} bool ok(Mask V,Mask E)const{return (v&V)==v&&(e&E)==e;}};
struct Model{Mask z;array<vector<vector<Req>>,3> good;vector<array<vector<Req>,3>> fourth;};
struct Checker {
 int M,q;vector<T> V,E;map<T,int> vi,ei;map<P,Mask> hv; vector<vector<Model>> models;int off;
 vector<Mask> vr,vc,ec,eh1,eh2,allc; // each v: unique edge requirements, counts. each e: two incident vertex masks
 vector<vector<Mask>> bad;Mask high=0,allv=0,alle=0;
 uint64_t nodes=0,universal=0,infeasible=0,dynamic=0,full=0,subsets=0,residue=0; 
 Mask vbit(T t){auto it=vi.find(t);return it==vi.end()?0:bit(it->second);}
 Mask ebit(T t){auto it=ei.find(t);return it==ei.end()?0:bit(it->second);}
 Checker(int M,int q):M(M),q(q),off(3*M){
  set<T> vs,es;set<P> hs;for(int a=0;a<=M;a++)for(int b=a;b<=M;b++)for(int c=b;c+b<=M;c++)vs.insert({a,b,c});
  while(true){
   hs.clear();for(auto v:vs)for(int r:v)hs.insert({v[0]+v[1]+v[2]-r,r});
   es.clear();for(auto [c,r]:hs)if(hs.count({c,q}))es.insert(edge(c,q,r));
   set<T> nvs;for(auto v:vs){bool ok=true;for(int r:v)if(!es.count(edge(v[0]+v[1]+v[2]-r,q,r)))ok=false;if(ok)nvs.insert(v);}
   if(nvs==vs)break;vs.swap(nvs);
  }
  V.assign(vs.begin(),vs.end());E.assign(es.begin(),es.end());assert(V.size()<64&&E.size()<64);
  for(int i=0;i<(int)V.size();i++){vi[V[i]]=i;allv|=bit(i);for(int r:V[i])hv[{V[i][0]+V[i][1]+V[i][2]-r,r}]|=bit(i);}
  allc.resize(M+1);for(int i=0;i<(int)E.size();i++){ei[E[i]]=i;alle|=bit(i);allc[E[i][0]]|=bit(i);if(E[i][0]==M)high|=bit(i);eh1.push_back(hv[{E[i][0],E[i][1]}]);eh2.push_back(hv[{E[i][0],E[i][2]}]);}
  for(auto v:V){Mask rmask=0,cmask=0;for(int r:v){int c=v[0]+v[1]+v[2]-r;if(r==q)cmask|=bit(c);else rmask|=ebit(edge(c,q,r));}vr.push_back(rmask);vc.push_back(cmask);}
  models.resize((2*off+1)*(2*off+1));
 }
 int idx(int a,int b){assert(abs(a)<=off&&abs(b)<=off);return (a+off)*(2*off+1)+(b+off);}
 void build(){
  long long total=0,ret=0;int m[4][4]={};vector<P> pairs;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)pairs.push_back({a,b});
  long long n=1;for(int a=0;a<6;a++)n*=M+1;
  for(long long z=0;z<n;z++){
   long long u=z;for(auto p:pairs){m[p[0]][p[1]]=m[p[1]][p[0]]=u%(M+1);u/=M+1;}
   Mask zm=0;bool ok=true;for(int i=0;i<3;i++){T a;int k=0;for(auto p:pairs)if(p[0]!=i&&p[1]!=i)a[k++]=m[p[0]][p[1]];sort(a.begin(),a.end());auto b=vbit(a);if(!b){ok=false;break;}zm|=b;}
   if(!ok)continue;ret++;
   int D[4];for(int j=0;j<4;j++)D[j]=accumulate(m[j],m[j]+4,0);
   Model mod;mod.z=zm;
   for(int j=0;j<3;j++){
    mod.good[j].resize(M+1);int ks[3],pos=0;for(int k=0;k<4;k++)if(k!=j)ks[pos++]=k;bool anyr=false;
    for(int r=0;r<=M;r++){
     Mask em=0;bool ok=true;for(int i=0;i<3;i++)if(i!=j){int k[2],p=0;for(int l=0;l<4;l++)if(l!=i&&l!=j)k[p++]=l;auto e=ebit(edge(D[j]-m[i][j],r,m[k[0]][k[1]]));if(!e){ok=false;break;}em|=e;}if(!ok)continue;
     set<Req> reqs;
     for(int x=0;x<=m[j][ks[0]];x++)for(int y=0;y<=m[j][ks[1]];y++)for(int zz=0;zz<=m[j][ks[2]];zz++){
      int X[4]={};X[ks[0]]=x;X[ks[1]]=y;X[ks[2]]=zz;
      Mask vm=0;bool ok=true;for(int i=0;i<3;i++)if(i!=j){int s=x+y+zz-X[i],t=D[j]-m[i][j]-s;auto b=vbit(sort3(r,s,t));if(!b){ok=false;break;}vm|=b;}
      if(ok)reqs.insert({vm,em});
     }
     mod.good[j][r]=vector<Req>(reqs.begin(),reqs.end());if(!reqs.empty())anyr=true;
    }if(!anyr){ok=false;break;}
   }if(!ok)continue;
   for(int x=0;x<=m[3][0];x++)for(int y=0;y<=m[3][1];y++)for(int z=0;z<=m[3][2];z++){
    int X[3]={x,y,z};array<vector<Req>,3> per;bool ok=true;
    for(int i=0;i<3;i++){
     int s=x+y+z-X[i],t=D[3]-m[i][3]-s,k=(i+1)%3,l=(i+2)%3;
     for(int r=0;r<=M;r++){auto v=vbit(sort3(r,s,t));auto e=ebit(edge(s+t,r,m[k][l]));if(v&&e)per[i].push_back({v,e});}
     if(per[i].empty()){ok=false;break;}
    }if(ok)mod.fourth.push_back(move(per));
   }
   if(mod.fourth.empty())continue;
   models[idx(D[1]-D[0],D[2]-D[0])].push_back(move(mod));total++;
  }
  cerr<<"M="<<M<<" q="<<q<<" V/E="<<V.size()<<'/'<<E.size()<<" F="<<ret<<" models="<<total<<endl;
 }
 bool possible(int a,int b,int c,Mask vm,Mask em){
  if(a>b)swap(a,b);if(b>c)swap(b,c);if(a>b)swap(a,b);
  T t[3]={E[a],E[b],E[c]};auto &mods=models[idx(t[1][0]-t[0][0],t[2][0]-t[0][0])];
  for(int q=t[0][1];q<=t[0][2];q++){
   if(q!=t[0][1]&&q!=t[0][2])continue;
   if((q!=t[1][1]&&q!=t[1][2])||(q!=t[2][1]&&q!=t[2][2]))continue;
   int r[3];for(int i=0;i<3;i++)r[i]=t[i][1]+t[i][2]-q;
   for(auto &m:mods){if((m.z&vm)!=m.z)continue;bool ok=true;for(int j=0;j<3;j++){bool any=false;for(auto &req:m.good[j][r[j]])if(req.ok(vm,em)){any=true;break;}if(!any){ok=false;break;}}
    if(!ok)continue;for(auto &per:m.fourth){bool ok=true;for(auto &opt:per){bool any=false;for(auto &req:opt)if(req.ok(vm,em)){any=true;break;}if(!any){ok=false;break;}}if(ok)return true;}
   }
  }return false;
 }
 Mask maxv(Mask em){Mask cm=0,vm=0;for(int c=0;c<=M;c++)if(em&allc[c])cm|=bit(c);for(int i=0;i<(int)V.size();i++)if((vr[i]&em)==vr[i]&&(vc[i]&cm)==vc[i])vm|=bit(i);return vm;}
 bool viable(Mask em,Mask vm){for(Mask s=em;s;s&=s-1){int e=low(s);if(!(eh1[e]&vm)||!(eh2[e]&vm))return false;}return true;}
 bool distinct(Mask em,Mask vm,Mask allowed){
  for(Mask i=em;i;i&=i-1){int a=low(i);Mask jmask=i&(i-1);for(Mask j=jmask;j;j&=j-1){int b=low(j);for(Mask k=j&(j-1);k;k&=k-1)if(!possible(a,b,low(k),vm,allowed))return true;}}
  return false;
 }
 bool repeats(Mask em,Mask vm){
  int lower[64]={},num[16][16]={},which[16][16]={};
  for(Mask s=em;s;s&=s-1){int e=low(s);lower[e]=1;auto t=E[e];num[t[0]][t[1]]++;which[t[0]][t[1]]=e;if(t[1]!=t[2]){num[t[0]][t[2]]++;which[t[0]][t[2]]=e;}}
  for(Mask s=vm;s;s&=s-1){auto v=V[low(s)];int S=v[0]+v[1]+v[2],a[3],n=0;for(int r:v)if(num[S-r][r]==1)a[n++]=which[S-r][r];for(int j=0;j<n;j++){int z=0;for(int k=0;k<n;k++)z+=a[k]==a[j];lower[a[j]]=max(lower[a[j]],z);}}
  for(Mask i=em;i;i&=i-1){int a=low(i);if(lower[a]>=3&&!possible(a,a,a,vm,em))return true;if(lower[a]>=2)for(Mask j=em&~bit(a);j;j&=j-1)if(!possible(a,a,low(j),vm,em))return true;}
  return false;
 }
 void exact(Mask em,Mask vmax){
  // Every actual V is a subset of vmax that realizes both half types of every e.
  if(distinct(em,vmax,em)){full++;return;}
  for(Mask vm=vmax;vm;vm=(vm-1)&vmax){if(!viable(em,vm))continue;subsets++;
   if(distinct(em,vm,em)||repeats(em,vm))continue;
   residue++;if(!((M==4||M==8)&&q==M/2&&pc(vm)==1&&pc(em)==1&&V[low(vm)]==T({q,q,q})&&E[low(em)]==T({M,q,q}))){cerr<<"UNEXPECTED residue shape"<<endl;exit(1);}cerr<<"RESIDUE M="<<M<<" q="<<q<<" V";for(Mask s=vm;s;s&=s-1){auto t=V[low(s)];cerr<<' '<<t[0]<<t[1]<<t[2];}cerr<<" E";for(Mask s=em;s;s&=s-1){auto t=E[low(s)];cerr<<' '<<t[0]<<t[1]<<t[2];}cerr<<endl;
  }
 }
 void dfs(Mask em,Mask avail,Mask forbid){
  nodes++;if((nodes&((1<<22)-1))==0)cerr<<"progress "<<nodes<<" exact "<<subsets<<" residue "<<residue<<endl;
  Mask all=em|avail;if(!(all&high)){infeasible++;return;}
  Mask vm=maxv(all);if(!viable(em,vm)){infeasible++;return;}
  // All descendant supports are subsets of all, so an excluded selected triple excludes the entire subtree.
  if(pc(em)>=3&&distinct(em,vm,all)){dynamic++;return;}
  if(em&high){Mask w=maxv(em);if(viable(em,w))exact(em,w);}
  for(Mask s=avail;s;s&=s-1){int e=low(s);Mask f=forbid;for(Mask t=em;t;t&=t-1)f|=bad[e][low(t)];Mask rem=s&(s-1);universal+=pc(rem&f);dfs(em|bit(e),rem&~f,f);}
 }
 void run(){
  if(!high){cerr<<"No maximum "<<M<<" support for q="<<q<<endl;return;}build();bad.assign(E.size(),vector<Mask>(E.size()));uint64_t nbad=0;
  for(int a=0;a<(int)E.size();a++)for(int b=a+1;b<(int)E.size();b++)for(int c=b+1;c<(int)E.size();c++)if(!possible(a,b,c,allv,alle)){bad[a][b]|=bit(c);bad[b][a]|=bit(c);bad[a][c]|=bit(b);bad[c][a]|=bit(b);bad[b][c]|=bit(a);bad[c][b]|=bit(a);nbad++;}
  auto start=chrono::steady_clock::now();cerr<<"universal bad triples "<<nbad<<endl;dfs(0,alle,0);cerr<<"DONE M="<<M<<" q="<<q<<" nodes="<<nodes<<" universal="<<universal<<" infeasible="<<infeasible<<" dynamic="<<dynamic<<" full="<<full<<" subsets="<<subsets<<" residue="<<residue<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
};
int main(int argc,char**argv){
 // No NDEBUG: assertions guard exact mask ranges and expected residue shapes.
 int lo=1,hi=8;if(argc==2)lo=hi=atoi(argv[1]);
 if(argc>2||lo<1||hi>8){cerr<<"usage: checker [M=1..8]\n";return 2;}
 for(int M=lo;M<=hi;M++){uint64_t total=0;for(int q=0;q<=M;q++){Checker c(M,q);c.run();total+=c.residue;}
  uint64_t expected=(M==4||M==8);if(total!=expected){cerr<<"UNEXPECTED residue count "<<total<<" expected "<<expected<<endl;return 1;}
  cerr<<"PASS M="<<M<<" residues="<<total<<endl;
 }
}

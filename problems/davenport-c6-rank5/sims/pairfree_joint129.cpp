
#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <numeric>
using namespace std;
using A8=array<int,8>;
int add3[27][27],mul3[3][27],neg3[27],coords[27][3];
int v3(int a,int b,int c){return a+3*b+9*c;}
int sum(int a,int b){return add3[a][b];}
int det(int a,int b,int c){int *x=coords[a],*y=coords[b],*z=coords[c];return ((x[0]*(y[1]*z[2]-y[2]*z[1])-x[1]*(y[0]*z[2]-y[2]*z[0])+x[2]*(y[0]*z[1]-y[1]*z[0]))%3+3)%3;}
void init(){for(int a=0;a<27;a++){coords[a][0]=a%3;coords[a][1]=a/3%3;coords[a][2]=a/9;for(int k=0;k<3;k++)mul3[k][a]=v3(k*coords[a][0]%3,k*coords[a][1]%3,k*coords[a][2]%3);neg3[a]=mul3[2][a];}for(int a=0;a<27;a++)for(int b=0;b<27;b++)add3[a][b]=v3((coords[a][0]+coords[b][0])%3,(coords[a][1]+coords[b][1])%3,(coords[a][2]+coords[b][2])%3);}
A8 canon(A8 Z){A8 best;best.fill(27);int done[27];for(int i=0;i<8;i++)for(int j=0;j<8;j++)for(int k=0;k<8;k++){if(!det(Z[i],Z[j],Z[k]))continue;for(int x=0;x<27;x++)done[sum(sum(mul3[x%3][Z[i]],mul3[x/3%3][Z[j]]),mul3[x/9][Z[k]])]=x;A8 R;for(int h=0;h<8;h++)R[h]=done[Z[h]];sort(R.begin(),R.end());best=min(best,R);}return best;}
map<array<int,6>,int> pcache;
int phi(array<int,6> v){sort(v.begin(),v.end());auto p=pcache.find(v);if(p!=pcache.end())return p->second;int x[27]={1},y[27];for(int z:v){fill(y,y+27,0);for(int a=0;a<27;a++)if(x[a])for(int j=0;j<3;j++)if(coords[a][j]<2){int b=a+(j==0?1:j==1?3:9);y[b]=(y[b]+x[a]*coords[z][j])%3;}copy(y,y+27,x);}return pcache[v]=x[26];}
int cofactor(A8 Z,int P[8][8],int &rank){int M[8][9]={};for(int i=0;i<8;i++){M[i][8]=1;for(int j=i+1;j<8;j++){array<int,6>v;int h=0;for(int k=0;k<8;k++)if(k!=i&&k!=j)v[h++]=Z[k];M[i][j]=M[j][i]=P[i][j]=P[j][i]=phi(v);}}
 int piv[8];rank=0;for(int j=0;j<8;j++){int k=rank;while(k<8&&!M[k][j])k++;if(k==8)continue;for(int l=0;l<9;l++)swap(M[rank][l],M[k][l]);int inv=M[rank][j];for(int l=0;l<9;l++)M[rank][l]=M[rank][l]*inv%3;for(k=0;k<8;k++)if(k!=rank&&M[k][j]){int t=M[k][j];for(int l=0;l<9;l++)M[k][l]=(M[k][l]+6-t*M[rank][l])%3;}piv[rank++]=j;}for(int k=rank;k<8;k++)if(M[k][8])return -1;int s=0;for(int k=0;k<rank;k++)s+=M[k][8];return s%3;}
vector<int> zmask(A8 Z){int Zs[256]={};vector<int>R;for(int m=1;m<256;m++){int j=__builtin_ctz((unsigned)m);Zs[m]=sum(Zs[m^(1<<j)],Z[j]);if(!Zs[m])R.push_back(m);}return R;}
vector<A8> lifts(A8 z,int P[8][8],bool scalar){int p[3];bool done=false;for(int i=0;i<8&&!done;i++)for(int j=i+1;j<8&&!done;j++)for(int k=j+1;k<8&&!done;k++)if(det(z[i],z[j],z[k])){p[0]=i;p[1]=j;p[2]=k;done=true;}assert(done);vector<int>free;for(int i=0;i<8;i++)if(i!=p[0]&&i!=p[1]&&i!=p[2])free.push_back(i);vector<A8>R;for(int n=0;n<243;n++){int h=n;A8 a{};for(int i:free){a[i]=h%3;h/=3;}if(scalar){bool ok=true;for(int i=0;i<8;i++){int v=0;for(int j=0;j<8;j++)v+=P[i][j]*a[j];if(v%3!=2){ok=false;break;}}if(!ok)continue;}R.push_back(a);}return R;}
set<A8> getorbits(){set<A8>orbits;for(int a=1;a<27;a++)for(int b=a;b<27;b++)for(int c=b;c<27;c++)for(int d=c;d<27;d++)for(int e=d;e<27;e++){A8 z{1,3,9,a,b,c,d,e};int t=0;for(int x:z)t=sum(t,x);if(t)continue;int P[8][8]={},r;int s=cofactor(z,P,r);if(s>=0)orbits.insert(canon(z));}assert(orbits.size()==48);return orbits;}

using U=__uint128_t;
struct Sig {U E,O; bool operator<(const Sig& x)const{return E==x.E?O<x.O:E<x.E;}};
vector<int> masksums(const A8 &a,const vector<int>& masks,bool binary=false){
 vector<int> out;
 for(int m:masks){int v=0;for(int j=0;j<8;j++)if(m>>j&1)v=binary?(v^a[j]):(v+a[j])%3;out.push_back(v);}
 return out;
}
int addL(int x,int y){return (x%3+y%3)%3+3*((x/3+y/3)%3);}
int negL(int x){return (3-x%3)%3+3*((3-x/3)%3);}
int addG(int x,int y){return 9*((x/9)^(y/9))+addL(x%9,y%9);}
int negG(int x){return 9*(x/9)+negL(x%9);}
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int low(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
U translate(U x,int y){U out=0;while(x){int i=low(x);x^=bit(i);out|=bit(addG(i,y));}return out;}
U mink(U a,U b){if(pc(a)>pc(b))swap(a,b);U out=0;while(a){int i=low(a);a^=bit(i);out|=translate(b,i);}return out;}
U negset(U a){U out=0;while(a){int i=low(a);a^=bit(i);out|=bit(negG(i));}return out;}
U core(int type){array<int,3> c= type==0?array<int,3>{3,1,3}:array<int,3>{4,1,5};U x=1;for(int i=0;i<3;i++)x|=translate(x,9*(i+1)+c[i]);return x;}
int totalcore(int type){return type==0?7:7; /* verify: 3+1+3=7; 4+1+5=(1+1+2=1,1+0+1=2)=7 */}
bool atom4(int Y, array<int,3> t){int vals[4]={Y,t[0],t[1],t[2]};int s=0;for(int x:vals)s=addL(s,x);if(s)return false;for(int m=1;m<15;m++){int x=0;for(int j=0;j<4;j++)if(m>>j&1)x=addL(x,vals[j]);if(!x)return false;}return true;}
struct Role {array<int,3> t;int i;U forbid;};
vector<Role> roles(int type){
 vector<Role> out;int Y=totalcore(type);U C=core(type);
 for(int x=1;x<9;x++)for(int y=x;y<9;y++)for(int z=y;z<9;z++){array<int,3> t{x,y,z};if(!atom4(Y,t))continue;
 for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;U b=(bit(0)|bit(t[j])|bit(t[k])|bit(addL(t[j],t[k])));out.push_back({t,i,negset(mink(C,b))});}}
 return out;
}

struct Node {vector<pair<int,int>> child;bool end=false;};
struct Trie {
 vector<Node> nodes{Node{}};
 bool contains(int n,U E,U O)const{
   if(nodes[n].end)return true;
   for(auto [b,k]:nodes[n].child){if((b<72?E&bit(b):O&bit(b-72))&&contains(k,E,O))return true;}
   return false;
 }
 void add(U E,U O){
  int n=0;
  while(E||O){bool odd=!E;int b=odd?low(O)+72:low(E);if(odd)O^=bit(b-72);else E^=bit(b);
   int k=-1;for(auto [v,t]:nodes[n].child)if(v==b){k=t;break;}
   if(k==-1){k=nodes.size();nodes[n].child.push_back({b,k});nodes.emplace_back();}
   n=k;
  }
  nodes[n].end=true;
 }
};
vector<Sig> prune(const set<Sig>& ss,int T){
 U ends=bit(0)|bit(T);vector<Sig> v(ss.begin(),ss.end()),out;
 sort(v.begin(),v.end(),[](auto a,auto b){return pc(a.E)+pc(a.O)<pc(b.E)+pc(b.O);});
 Trie tr;
 for(auto s:v){U e=s.E&~ends;if(!tr.contains(0,e,s.O)){tr.add(e,s.O);out.push_back(s);}}
 return out;
}

using Local=vector<Sig>;
using Row=array<Local,48>;
array<vector<Row>,2> full,evenonly;
array<vector<array<Trie,48>>,2> tfull,teven;
int sv[48];bool hasodd[48];
A8 orbitZ[48];
U ALL=(U(1)<<72)-1;
U gshift(U x,int h){return translate(x,9*h);}
U canonicalOdd(U x){U best=x;for(int h=1;h<8;h++)best=min(best,gshift(x,h));return best;}
U shear(U x,int w){U y=0;while(x){int i=low(x);x^=bit(i);int h=i/9; if(h&4)h^=w;y|=bit(9*h+i%9);}return y;}
bool firstCanonical(Sig s,bool odd){
 if(odd&&s.O!=canonicalOdd(s.O))return false;
 for(int w=1;w<4;w++){
   Sig t{shear(s.E,w),shear(s.O,w)};
   if(odd)t.O=canonicalOdd(t.O);
   if(t<s)return false;
 }
 return true;
}
bool secondCanonical(Sig s,bool odd){return !odd||s.O==canonicalOdd(s.O);}
Trie makeTrie(const Local &v,int T){Trie t;U ends=bit(0)|bit(T);for(auto s:v)t.add(s.E&~ends,s.O);return t;}
int search(int typ,int p,array<int,3> orbit,bool odd,uint64_t &pairs,uint64_t cap,const vector<Role>&rr){
  const auto &ll=odd?full[typ]:evenonly[typ];const auto &tt=odd?tfull[typ]:teven[typ];
  array<int,3> ix{0,1,2};
  for(int i:ix)if(ll[3*p+i][orbit[i]].empty())return 0;
  sort(ix.begin(),ix.end(),[&](int a,int b){return ll[3*p+a][orbit[a]].size()<ll[3*p+b][orbit[b]].size();});
  int i=ix[0],j=ix[1],k=ix[2];auto t=rr[3*p].t;
  const auto &a=ll[3*p+i][orbit[i]],&b=ll[3*p+j][orbit[j]],&c=ll[3*p+k][orbit[k]];
  const auto &ct=tt[3*p+k][orbit[k]];
  U C=core(typ),endsK=bit(0)|bit(t[k]);
  // Use complement symmetry. Each first-stage local support has exactly one zero
  // representation with the core, so after adding the second support we need
  // exactly one zero from their sum.
  for(auto s:a){
    if(!firstCanonical(s,odd))continue;
    U ae=mink(C,s.E),aneg=negset(ae);
    U ao=odd?mink(C,s.O):0;
    for(auto u:b){
      if(!secondCanonical(u,odd))continue;
      if(++pairs>cap)return -1;
      if((aneg&u.E)!=bit(0))continue;
      U forbiddenE=negset(mink(ae,u.E));
      // The zero and total of block k must be the two endpoint solutions.
      // All proper masks in that block were already tested to have neither value.
      U allowedE=(ALL^forbiddenE)|endsK;
      U allowedO=odd?(ALL^negset(mink(ao,u.O))):ALL;
      if(ct.contains(0,allowedE&~endsK,allowedO))return 1;
    }
  }
  return 0;
}
int main(int argc,char**argv){
 init();uint64_t cap=argc>1?stoull(argv[1]):100000;
 auto ors=getorbits();auto R0=roles(0),R1=roles(1);
 for(int typ=0;typ<2;typ++){
   size_t n=(typ?R1:R0).size();full[typ].resize(n);evenonly[typ].resize(n);tfull[typ].resize(n);teven[typ].resize(n);
 }
 int oid=0;uint64_t rawcases=0,localcases=0;
 for(auto z:ors){int P[8][8]={},r;int s=cofactor(z,P,r);sv[oid]=s;orbitZ[oid]=z;
 auto as=lifts(z,P,true),bs=lifts(z,P,false);auto masks=zmask(z);masks.insert(masks.begin(),0);
 set<vector<int>> ap,bp,hp;
 for(auto a:as)ap.insert(masksums(a,masks));
 for(auto b:bs)bp.insert(masksums(b,masks));
 A8 h{0,1,2,3,4,5,6,7};do{hp.insert(masksums(h,masks,true));}while(next_permutation(h.begin(),h.end()));
 vector<set<Sig>> ss0(R0.size()),ss1(R1.size());
 uint64_t cases=0,local=0;
 vector<int> parity;for(int m:masks){parity.push_back(__builtin_popcount((unsigned)m)&1);hasodd[oid]|=parity.back();}
 for(const auto &H:hp)for(const auto &A:ap)for(const auto &B:bp){
   ++cases;int T=A.back()+3*B.back();if(!T)continue;U E=0,O=0,proper=0;bool bad=false;
   for(size_t j=0;j<masks.size();j++){
      int x=9*H[j]+A[j]+3*B[j];
      if(parity[j])O|=bit(x);else{E|=bit(x);if(j&&j+1<masks.size()){if(x==0||x==T){bad=true;break;}proper|=bit(x);}}
   }
   if(bad)continue;
   ++local;
   Sig sig{E,O};
   for(size_t j=0;j<R0.size();j++)if(R0[j].t[R0[j].i]==T&&!(proper&R0[j].forbid))ss0[j].insert(sig);
   for(size_t j=0;j<R1.size();j++)if(R1[j].t[R1[j].i]==T&&!(proper&R1[j].forbid))ss1[j].insert(sig);
 }
 rawcases+=cases;localcases+=local;
 for(int typ=0;typ<2;typ++){
  auto& ss=typ?ss1:ss0;auto& rr=typ?R1:R0;
  for(size_t j=0;j<ss.size();j++){
    int T=rr[j].t[rr[j].i];
    full[typ][j][oid]=prune(ss[j],T);
    set<Sig> e;for(auto u:full[typ][j][oid])e.insert({u.E,0});
    evenonly[typ][j][oid]=prune(e,T);
    tfull[typ][j][oid]=makeTrie(full[typ][j][oid],T);
    teven[typ][j][oid]=makeTrie(evenonly[typ][j][oid],T);
  }
 }
 oid++;
 }
 cerr<<"LOCAL "<<rawcases<<" "<<localcases<<"\n";
 map<array<int,3>,array<int,3>> global;
 array<uint64_t,3> counts{};uint64_t totalpairs=0;
 for(int typ=0;typ<2;typ++){auto& rr=typ?R1:R0;for(int p=0;p<(int)rr.size()/3;p++){
   auto t=rr[3*p].t;array<int,3> want{};for(int i=0;i<3;i++)want[i]=2*(t[i]%3)%3;
   array<uint64_t,3> cnt{};uint64_t pcount=0;
   for(int a=0;a<48;a++)if(sv[a]==want[0])for(int b=0;b<48;b++)if(sv[b]==want[1]&&(t[0]!=t[1]||a<=b))for(int c=0;c<48;c++)if(sv[c]==want[2]&&(t[1]!=t[2]||b<=c)){
      array<int,3> o{a,b,c},key=o;sort(key.begin(),key.end());bool odd=hasodd[a]&&hasodd[b]&&hasodd[c];
      uint64_t pairs=0;int r=search(typ,p,o,odd,pairs,cap,rr);totalpairs+=pairs;pcount+=pairs;cnt[r+1]++;counts[r+1]++;global[key][r+1]++;
      if(r<=0)cout<<"CASE "<<typ<<" "<<p<<" "<<a<<" "<<b<<" "<<c<<" "<<r<<" "<<pairs<<"\n";
   }
   cerr<<"PROFILE "<<typ<<" "<<p<<" T "<<t[0]<<","<<t[1]<<","<<t[2]<<" unknown "<<cnt[0]<<" excluded "<<cnt[1]<<" survives "<<cnt[2]<<" pairs "<<pcount<<"\n";
 }}
 uint64_t gex=0,gunknown=0,gsurv=0;for(auto [k,v]:global){if(v[2])gsurv++;else if(v[0])gunknown++;else {gex++;cout<<"EXCLUDED "<<k[0]<<" "<<k[1]<<" "<<k[2]<<" "<<v[1]<<"\n";}}
 cout<<"SUMMARY local "<<rawcases<<" "<<localcases<<" cases "<<counts[0]<<" "<<counts[1]<<" "<<counts[2]<<" global "<<gunknown<<" "<<gex<<" "<<gsurv<<" pairs "<<totalpairs<<"\n";
}

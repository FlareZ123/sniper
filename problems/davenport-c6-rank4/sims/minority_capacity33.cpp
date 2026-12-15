// Mass-only consequences of the affine-slot derivative/erasure theorem.
// No lift tuple, pair search, or existing terminal output is an input.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using A=array<int,12>; using V=array<int,3>; using Poly=array<uint8_t,125>;
const int N=12, MAXKEY=244140625;
int pw[N], p3[3]={1,5,25};
const int raw[4][N]={
 {1,1,5,5,25,25,31,31,26,26,30,30},
 {1,1,5,5,25,25,31,31,26,26,120,120},
 {1,1,5,20,25,25,34,121,29,101,30,30},
 {1,1,5,22,25,27,106,109,101,26,105,47}};
struct Triple{int i,j,k,mask,key; bool good;};
vector<Triple> good, bases;
V u[N]; A m{}; int stride[N], grid, mkey;
vector<uint8_t> memo;
unordered_map<int,Poly> polycache;
vector<int> mons6;
long long profiles=0, hist[5][14]={}, maxprof=0;
using BM=array<uint64_t,3>;
array<BM,4096> disjointBases; BM allBases{};
int maxv=-1; A maxm{},maxV{};
int mod(int x){x%=5;return x<0?x+5:x;}
int det(V a,V b,V c){return mod(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));}
bool indep2(V a,V b){for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(mod(a[i]*b[j]-a[j]*b[i]))return true;return false;}
int wt(int key){int s=0;while(key){s+=key%5;key/=5;}return s;}
const Poly& poly6(int key){
 auto it=polycache.find(key);if(it!=polycache.end())return it->second;
 assert(wt(key)==6); Poly a{};a[0]=1;int k=key;
 for(int i=0;i<N;i++){int ct=k%5;k/=5;for(int z=0;z<ct;z++){
  Poly b{};for(int e=0;e<125;e++)if(a[e])for(int j=0;j<3;j++)if(e/p3[j]%5<4)b[e+p3[j]]=(b[e+p3[j]]+a[e]*u[i][j])%5;a=b;
 }}return polycache.emplace(key,a).first->second;
}
int tau(int key){
 assert(key>=0&&key<MAXKEY); auto &q=memo[key];if(q!=255)return q;
 int rem=6, k=key, l=0;
 for(int i=0;i<N&&rem;i++){int n=min(k%5,rem);k/=5;l+=n*pw[i];rem-=n;}
 assert(!rem&&wt(key)==12);const Poly &a=poly6(l),&b=poly6(key-l);int s=0;
 for(int e:mons6)s+=a[e]*b[124-e];
 q=s%5;return q;
}
// All h<=cap with |h|=4, in mixed-radix / base-five encodings.
// Return true early when the callback requests it.
template<class F> bool remove4(const A&cap,int i,int left,int key,int index,F&&f){
 if(!left)return f(key,index);
 for(int j=i;j<N;j++)if(cap[j]){
  int tmax=min(cap[j],left);
  for(int t=1;t<=tmax;t++)if(remove4(cap,j+1,left-t,key+t*pw[j],index+t*stride[j],f))return true;
 }
 return false;
}
void upward(vector<uint8_t>&b){
 for(int i=0;i<N;i++){
  int s=stride[i],r=m[i]+1;
  for(int block=0;block<grid;block+=s*r)for(int d=1;d<r;d++)for(int j=0;j<s;j++)b[block+d*s+j]|=b[block+(d-1)*s+j];
 }
}
int rankMask(int mask){
 if(!mask)return 0;
 int a=__builtin_ctz((unsigned)mask);int b=-1;
 for(int i=a+1;i<N;i++)if((mask>>i&1)&&indep2(u[a],u[i])){b=i;break;}
 if(b<0)return 1;
 for(int i=0;i<N;i++)if((mask>>i&1)&&det(u[a],u[b],u[i]))return 3;
 return 2;
}
array<int,4096> ranks;
void checkProfile(){
 profiles++;mkey=0;grid=1;int active=0;
 for(int i=0;i<N;i++){stride[i]=grid;grid*=m[i]+1;mkey+=m[i]*pw[i];if(m[i])active|=1<<i;}
 vector<uint8_t> bad(grid,0);
 remove4(m,0,4,0,0,[&](int h,int ix){for(auto J:good)if(tau(mkey-h+J.key)){bad[ix]=1;break;}return false;});
 upward(bad);
 for(int ix=0;ix<grid;ix++)if(!bad[ix]){
  int z=ix,q=0,constant=4095;A e{},v{};
  for(int i=0;i<N;i++){v[i]=z%(m[i]+1);z/=m[i]+1;e[i]=m[i]-v[i];q+=v[i];if(v[i])constant^=1<<i;}
  hist[0][q]++;
  // Trace: for every good profile the constant selected labels must span R,
  // so their distinct projected labels must be dependent.
  bool ok=true;for(auto J:good){int cm=constant&(active|J.mask);if(__builtin_popcount((unsigned)cm)==ranks[cm]){ok=false;break;}}
  if(!ok)continue;
  hist[1][q]++;
  // Erase all variable slots, then shear to kill the fixed lift of any
  // independent projected basis. The remaining factors must supply R^4.
  int E=13-q;for(auto I:bases){if(E-e[I.i]-e[I.j]-e[I.k]<(I.good?4:3)){ok=false;break;}}
  if(!ok)continue;
  hist[2][q]++;
  // Stronger exact projected support: after erasing variable slots,
  // at least one nonzero projected tau coefficient must be accessible
  // by allocating four R factors to the remaining fixed slots.
  for(auto J:good){A cap=e;cap[J.i]++;cap[J.j]++;cap[J.k]++;
   if(!remove4(cap,0,4,0,0,[&](int h,int){return tau(mkey+J.key-h)!=0;})){ok=false;break;}
  }
  if(!ok)continue;
  hist[3][q]++;
  // Every independent basis can be sheared to have zero lift.
  // Nonzero projected terms must therefore cover every basis by disjointness.
  if(q>=4)for(auto J:good){A cap=e;cap[J.i]++;cap[J.j]++;cap[J.k]++;BM seen{};
   bool all=remove4(cap,0,4,0,0,[&](int h,int){if(tau(mkey+J.key-h)){
     int mask=0,k=h;for(int g=0;k;g++,k/=5)if(k%5)mask|=1<<g;
     for(int b=0;b<3;b++)seen[b]|=disjointBases[mask][b];
   }return seen==allBases;});
   if(!all){ok=false;break;}
  }
  if(!ok)continue;
  hist[4][q]++;
  if(q>maxv){maxv=q;maxm=m;maxV=v;maxprof=1;}else if(q==maxv)maxprof++;
 }
}
void mass(int i,int rem,V sum){
 if(i==N){if(!rem&&sum==V{})checkProfile();return;}
 for(int k=max(0,rem-3*(N-i-1));k<=min(3,rem);k++){
  m[i]=k;V s=sum;for(int j=0;j<3;j++)s[j]=mod(s[j]+(2*k+1)*u[i][j]);mass(i+1,rem-k,s);
 }
}
int main(int argc,char**argv){
 if(argc!=2)return 2;
 int sh=atoi(argv[1]);assert(sh>=0&&sh<4);pw[0]=1;for(int i=1;i<N;i++)pw[i]=5*pw[i-1];
 for(int i=0;i<N;i++)u[i]={raw[sh][i]%5,raw[sh][i]/5%5,raw[sh][i]/25};
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){
  bool g=i/4==k/4 || ((i+4)^(j+4)^(k+4))==0;
  Triple t{i,j,k,(1<<i)|(1<<j)|(1<<k),pw[i]+pw[j]+pw[k],g};if(g)good.push_back(t);if(det(u[i],u[j],u[k]))bases.push_back(t);
 }
 assert(good.size()==28&&bases.size()<=192);
 for(int i=0;i<4096;i++)ranks[i]=rankMask(i);
 for(size_t j=0;j<bases.size();j++){allBases[j/64]|=1ULL<<(j%64);for(int m=0;m<4096;m++)if(!(m&bases[j].mask))disjointBases[m][j/64]|=1ULL<<(j%64);}
 for(int i=0;i<125;i++)if(wt(i)==6)mons6.push_back(i);
 memo.assign(MAXKEY,255);
 mass(0,13,V{});
 const char *names[]={"four-slot derivatives","plus constant-span trace","plus shear capacity","plus exact projected support","plus all exact shears for q>=4 (q<=3 unchanged)"};
 cout<<"shape "<<sh<<" masses "<<profiles<<" independent bases "<<bases.size()<<"\n";
 for(int k=0;k<5;k++){cout<<names[k]<<":";for(int q=0;q<14;q++)cout<<" "<<hist[k][q];cout<<"\n";}
 cout<<"max variable slots "<<maxv<<" occurrences "<<maxprof<<"\nm:";for(int x:maxm)cout<<" "<<x;cout<<"\nv:";for(int x:maxV)cout<<" "<<x;cout<<"\n";
}

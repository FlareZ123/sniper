// Exact, rank-free simultaneous endpoint interpolation for family B, p=5.
// Input: one space-separated packed 12-singleton tuple per line (base-5 digits).
// Output: exact domain and independent safe-prefix test per tuple.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using R=vector<int>;
using Matrix=vector<R>;
constexpr int p=5,V=625,M=70;
int inv[5]={0,1,3,2,4};
int mod(int x){ x%=p;return x<0?x+p:x; }
int add[V][V],neg[V],halfv[V],lineid[V];
array<int,4> dig[V];
vector<array<int,4>> mon;
Matrix ev;
vector<Matrix> odd;
int choose(int n,int k){if(k<0||k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int power(int x,int a){int r=1;while(a--)r=r*x%p;return r;}
int degree(const array<int,4>& a){return accumulate(a.begin(),a.end(),0);}
int pack(const array<int,4>& a){return a[0]+5*a[1]+25*a[2]+125*a[3];}
int sub(int a,int b){return add[a][neg[b]];}
struct Sys {
 int n; Matrix piv; bool ok=true;
 explicit Sys(int n):n(n),piv(n){}
 bool put(R r){
  assert(int(r.size())==n+1); if(!ok)return false;
  for(int j=0;j<n;j++)if(r[j]&&!piv[j].empty()){
    int a=r[j]; for(int k=j;k<=n;k++)r[k]=mod(r[k]-a*piv[j][k]);
  }
  int j=0;while(j<n&&!r[j])j++;
  if(j==n){if(r[n])ok=false;return ok;}
  int a=inv[r[j]]; for(int k=j;k<=n;k++)r[k]=r[k]*a%p;
  for(int i=0;i<n;i++)if(!piv[i].empty()&&piv[i][j]){
    a=piv[i][j]; for(int k=j;k<=n;k++)piv[i][k]=mod(piv[i][k]-a*r[k]);
  }
  piv[j]=move(r); return true;
 }
 int dim()const{int d=0;for(auto&r:piv)d+=r.empty();return d;}
 // x_i = sum_j A[i][j]*t_j + A[i][d].
 Matrix affine() const {
  assert(ok);vector<int> f;for(int i=0;i<n;i++)if(piv[i].empty())f.push_back(i);
  int d=f.size();Matrix a(n,R(d+1));
  for(int j=0;j<d;j++)a[f[j]][j]=1;
  for(int i=0;i<n;i++)if(!piv[i].empty()){
    for(int j=0;j<d;j++)a[i][j]=mod(-piv[i][f[j]]);
    a[i][d]=piv[i][n];
  }
  return a;
 }
};
// Substitute an affine parametrization in a homogeneous linear form.
R restrictForm(const R& r,const Matrix& A,int d){
 assert(r.size()==A.size());R t(d+1);
 for(size_t i=0;i<r.size();i++)if(r[i])for(int j=0;j<=d;j++)t[j]+=r[i]*A[i][j];
 for(auto&x:t)x%=p;
 return t;
}
R restrictAffine(const R& r,const Matrix&A,int d){
 assert(r.size()==A.size()+1);R t=restrictForm(R(r.begin(),r.end()-1),A,d);
 t[d]=(t[d]+r.back())%p;return t;
}
R equation(R r,int rhs){r.back()=mod(rhs-r.back());return r;}
void init(){
 for(int x=0;x<V;x++){int z=x;for(int k=0;k<4;k++){dig[x][k]=z%p;z/=p;}}
 for(int x=0;x<V;x++){
  array<int,4>a{},b{},l{};int lead=0;for(int k=0;k<4;k++)if(dig[x][k]){lead=dig[x][k];break;}
  for(int k=0;k<4;k++){a[k]=mod(-dig[x][k]);b[k]=3*dig[x][k]%p;l[k]=lead?inv[lead]*dig[x][k]%p:0;}
  neg[x]=pack(a);halfv[x]=pack(b);lineid[x]=pack(l);
  for(int y=0;y<V;y++){for(int k=0;k<4;k++)a[k]=(dig[x][k]+dig[y][k])%p;add[x][y]=pack(a);}
 }
 for(int a=0;a<=4;a++)for(int b=0;b<=4-a;b++)for(int c=0;c<=4-a-b;c++)for(int d=0;d<=4-a-b-c;d++)mon.push_back({a,b,c,d});
 assert(mon.size()==M);ev.assign(V,R(M));odd.resize(V);
 for(int x=0;x<V;x++){
  for(int j=0;j<M;j++){int t=1;for(int k=0;k<4;k++)t=t*power(dig[x][k],mon[j][k])%p;ev[x][j]=t;}
  for(int i=0;i<M;i++)if(degree(mon[i])%2){R row(M);
   for(int j=0;j<M;j++){int t=1;for(int k=0;k<4;k++){
    if(mon[j][k]<mon[i][k]){t=0;break;}
    t=t*choose(mon[j][k],mon[i][k])*power(dig[x][k],mon[j][k]-mon[i][k])%p;
   }row[j]=t;}
   odd[x].push_back(row);
  }
  assert(odd[x].size()==24);
 }
}
struct Prefix {
 vector<int> dom; array<bool,V> forbidden{};array<int,V> counts{};
 uint64_t nodes=0,prunes=0;
 bool search(int depth,int start,const vector<int>& ss){
  nodes++; if(depth==12)return true;
  vector<int> can; array<bool,V> seen{};int cap=0;
  for(int j=start;j<int(dom.size());j++){
   int a=dom[j],l=lineid[a];if(counts[l]==4)continue;
   bool ok=true;for(int t:ss)if(forbidden[add[a][t]]){ok=false;break;}
   if(!ok)continue;
   can.push_back(j);if(!seen[l]){seen[l]=true;cap+=4-counts[l];}
  }
  if(cap<12-depth){prunes++;return false;}
  for(int j:can){int a=dom[j],l=lineid[a];vector<int> next=ss;array<bool,V> have{};
   for(int t:ss)have[t]=true;
   for(int t:ss){int x=add[t][a];if(!have[x]){have[x]=true;next.push_back(x);}}
   counts[l]++;if(search(depth+1,j,next)){counts[l]--;return true;}counts[l]--;
  }
  return false;
 }
};
struct Result {int dim=0,centers=0,sums=0,types=0;uint64_t splits=0,nodes=0,prunes=0;bool survives=false; vector<pair<int,int>> domain;};
Result solve(const array<int,12>& y,bool domainOnly){
 array<int,4096> sum{},bits{};array<set<int>,16> xs;int S=0;
 for(int i=0;i<12;i++){assert(y[i]>0&&y[i]<V);S=add[S][neg[y[i]]];}
 for(int m=0;m<4096;m++){
  if(m){int i=__builtin_ctz(unsigned(m)),b=m&(m-1);sum[m]=add[sum[b]][neg[y[i]]];bits[m]=bits[b]^(i+4);}
  xs[bits[m]].insert(sum[m]);
 }
 assert(bits[4095]==0&&sum[4095]==S);
 Sys base(M); Prefix prefix; prefix.forbidden[0]=prefix.forbidden[S]=true;
 for(int m=0;m<4096;m++)if(bits[m]==0){R r=ev[sum[m]];r.push_back(m==0);if(!base.put(r))return {};
  if(m&&m!=4095)prefix.forbidden[sum[m]]=true;
 }
 Result res; int d=base.dim();res.dim=d;Matrix A=base.affine(),be(V);
 for(int x=0;x<V;x++)be[x]=restrictForm(ev[x],A,d);
 for(int a=1;a<V;a++){
  if(prefix.forbidden[a]||prefix.forbidden[sub(S,a)])continue;
  int c=halfv[sub(S,a)];Sys center(d);
  for(const R&r:odd[c])if(!center.put(equation(restrictForm(r,A,d),0)))break;
  if(!center.ok)continue;
  res.centers++;int k=center.dim();Matrix B=center.affine(),ce(V);
  for(int x=0;x<V;x++)ce[x]=restrictAffine(be[x],B,k);
  int types=0;
  for(int g=0;g<12;g++){
   const auto& X=xs[g+4];bool yes=false;
   for(int u=1;u<V;u++){
    int v=sub(a,u);if(!v||u>v)continue;
    // Necessity: the only nonzero targets in the expanded kernel are the empty/full masks.
    // Test the masks including u but not v; evenness covers those including v but not u.
    bool ok=true;
    if(k==0){for(int x:X)if(ce[sub(x,u)][0]){ok=false;break;}}
    else{
     Sys one(k);
     for(int x:X)if(!one.put(equation(ce[sub(x,u)],0)))break;
     ok=one.ok;
    }
    if(ok){yes=true;res.splits++;}
   }
   if(yes){types|=1<<g;res.types++;}
  }
  if(types){prefix.dom.push_back(a);res.domain.push_back({a,types});res.sums++;}
 }
 if(!domainOnly){res.survives=prefix.search(0,0,{0});res.nodes=prefix.nodes;res.prunes=prefix.prunes;}
 return res;
}
void selftest(){
 // Independent coefficient-shift test: evaluate an explicitly even quartic about every center;
 // translate monomial expansions, then verify every odd row vanishes.
 for(int c=0;c<V;c++){
  R coeff(M);for(int j=0;j<M;j++)if(!(degree(mon[j])%2)){
   int w=(j*17+2)%p;for(int i=0;i<M;i++){
    int t=w;for(int k=0;k<4;k++){
     if(mon[i][k]>mon[j][k]){t=0;break;}
     t=t*choose(mon[j][k],mon[i][k])*power(mod(-dig[c][k]),mon[j][k]-mon[i][k])%p;
    }coeff[i]=(coeff[i]+t)%p;
   }
  }
  for(const R&r:odd[c])assert(inner_product(r.begin(),r.end(),coeff.begin(),0)%p==0);
  for(int t=0;t<V;t++){
   int w=sub(add[c][c],t);assert(inner_product(ev[t].begin(),ev[t].end(),coeff.begin(),0)%p==inner_product(ev[w].begin(),ev[w].end(),coeff.begin(),0)%p);
  }
 }
 // Affine composition (including zero free variables and inconsistent systems).
 Sys x(3);assert(x.put({1,2,0,4}));assert(x.put({0,1,1,3}));auto A=x.affine();
 for(int t=0;t<p;t++){
  R v(3);for(int i=0;i<3;i++)v[i]=(A[i][0]*t+A[i][1])%p;
  assert((v[0]+2*v[1])%p==4&&(v[1]+v[2])%p==3);
 }
 assert(!x.put({1,2,0,3}));Sys z(0);assert(z.put({0}));assert(!z.put({1}));
 cerr<<"shift/affine tests PASS\n";
}
int main(int argc,char**argv){
 init();selftest();if(argc==1)return 0;ifstream in(argv[1]);assert(in);bool only=argc>2&&string(argv[2])=="--domains-only";
 int i=0,nSurv=0;uint64_t sums=0,types=0,splits=0,centers=0,nodes=0,prunes=0;
 array<int,12> y;while(in>>y[0]){
  for(int j=1;j<12;j++){in>>y[j];assert(in);}
  Result r=solve(y,only);nSurv+=r.survives;sums+=r.sums;types+=r.types;splits+=r.splits;centers+=r.centers;nodes+=r.nodes;prunes+=r.prunes;
  cout<<"case "<<i++<<" dim "<<r.dim<<" centers "<<r.centers<<" sums "<<r.sums<<" types "<<r.types<<" splits "<<r.splits<<" nodes "<<r.nodes<<" prunes "<<r.prunes<<" survives "<<r.survives;
  for(auto [a,t]:r.domain)cout<<" "<<a<<":"<<t;
  cout<<"\n";cout.flush();
 }
 assert(in.eof());cerr<<"cases="<<i<<" centers="<<centers<<" sums="<<sums<<" types="<<types<<" splits="<<splits<<" nodes="<<nodes<<" prunes="<<prunes<<" surviving="<<nSurv<<"\n";
 if(!only&&nSurv)return 1;
}

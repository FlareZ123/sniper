// Independent radius-39 C22->C44 lift.  No external project headers.
// Integer packed cyclic DP; direct low-bit polynomial; two affine bit systems.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t; using W=__uint128_t;
constexpr int P=11,R=39;
using Row=array<W,4>; using Poly=array<Row,R+1>;
const W ONES=[](){W x=0;for(int i=0;i<P;i++)x|=W(1)<<(8*i);return x;}();
const W ALL=(W(1)<<88)-1;
W N=0;
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
int mod(int x,int q){x%=q;return x<0?x+q:x;}
struct Ring {
 int d,q; bool neg; W mask;
 Ring(int d_,int q_,bool n=false):d(d_),q(q_),neg(n),mask(ONES*(q-1)){}
 W rot(W x,int a)const{a%=P;return a?((x<<(8*a))|(x>>(8*(P-a))))&ALL:x;}
 W minus(W x)const{return (ONES*q-x)&mask;}
 Row shift(const Row &a,int x,int s)const{
  Row b{};for(int i=0;i<d;i++){int j=i+s;W z=rot(a[i],x);if(neg&&(j/d&1))z=minus(z);b[j%d]=z;}return b;
 }
 Row add(const Row&a,const Row&b)const{Row c{};for(int i=0;i<d;i++)c[i]=(a[i]+b[i])&mask;return c;}
 Row sub(const Row&a,const Row&b)const{Row c{};for(int i=0;i<d;i++)c[i]=(a[i]+ONES*q-b[i])&mask;return c;}
 Row times(const Row&a,int k)const{Row c{};for(int i=0;i<d;i++)c[i]=(a[i]*k)&mask;return c;}
 U plane(const Row&a,int k)const{U c=0;for(int x=0;x<P;x++)for(int s=0;s<d;s++)c|=U((a[s]>>(8*x+k))&1)<<(d*x+s);return c;}
 int at(const Row&a,int x,int s)const{return int((a[s]>>(8*x))&(q-1));}
 Poly build(const vector<int>&n,int phases)const{
  Poly a{};a[0][0]=1;int t=0;
  for(int x=0;x<P;x++)for(int s=0;s<phases;s++)for(int j=0;j<n[phases*x+s];j++){
   ++t;for(int k=min(t,R);k>0;k--)a[k]=add(a[k],shift(a[k-1],x,s));
  }return a;
 }
 Poly divide(const Poly&a,int x,int s)const{
  Poly b{};b[0]=a[0];for(int k=1;k<=R;k++)b[k]=sub(a[k],shift(b[k-1],x,s));return b;
 }
 // Formal division by (1+z g)^2 in characteristic two.
 Poly divideSquare2(const Poly&a,int x,int s)const{
  assert(q==2);Poly b{};for(int k=0;k<=R;k++)b[k]=k<2?a[k]:add(a[k],shift(b[k-2],2*x,2*s));return b;
 }
};
// Compute incidence D modulo 16 by deleting a single distinguished index.
vector<vector<int>> inc(const vector<int>&n,int d){
 Ring z(d,16);auto F=z.build(n,d);int k=P*d;
 vector<vector<int>> D(k,vector<int>(k));
 for(int i=0;i<k;i++)if(n[i]){auto Q=z.divide(F,i/d,i%d);auto a=z.shift(Q[R-1],i/d,i%d);for(int y=0;y<k;y++)D[y][i]=z.at(a,y/d,y%d);}
 return D;
}
struct Aff {bool ok=false; U x=0;vector<U> ker;};
// Diagonalize over Z/2^k, retaining the parity of the column transformation.
// Pivots give fixed parities, free columns give the full parity image.
Aff affine(vector<vector<int>> A,vector<int>b,int q,int k){
 int m=A.size();assert(k<=44);vector<uint64_t> V(k);for(int i=0;i<k;i++)V[i]=uint64_t(1)<<i;
 int t=0;uint64_t x=0;
 while(t<m&&t<k){int a=-1,c=-1,d=q;
  for(int i=t;i<m;i++)for(int j=t;j<k;j++)if(A[i][j]){int e=A[i][j]&-A[i][j];if(e<d){d=e;a=i;c=j;}}
  if(a<0)break;
  swap(A[t],A[a]);swap(b[t],b[a]);
  for(int i=0;i<m;i++)swap(A[i][t],A[i][c]);swap(V[t],V[c]);
  int odd=A[t][t]/d,inv=1;while((odd*inv)%q!=1)inv+=2;
  for(int j=t;j<k;j++)A[t][j]=A[t][j]*inv%q;b[t]=b[t]*inv%q;
  assert(A[t][t]==d);
  for(int i=t+1;i<m;i++){assert(A[i][t]%d==0);int h=A[i][t]/d;for(int j=t;j<k;j++)A[i][j]=mod(A[i][j]-h*A[t][j],q);b[i]=mod(b[i]-h*b[t],q);}
  for(int j=t+1;j<k;j++){assert(A[t][j]%d==0);int h=A[t][j]/d;if(h&1)V[j]^=V[t];A[t][j]=0;}
  if(b[t]%d)return {};if((b[t]/d)&1)x^=V[t];++t;
 }
 for(int i=t;i<m;i++)if(b[i])return {};
 Aff out;out.ok=true;if(k<=32){out.x=U(x);for(int j=t;j<k;j++)out.ker.push_back(U(V[j]));}return out;
}
Aff primary(const vector<int>&n,int d,const vector<int>&occ){
 auto D=inc(n,d);int q=16/d;vector<vector<int>>A(P*d,vector<int>(occ.size()));vector<int>b(P*d);
 for(int y=0;y<P*d;y++){
  int h=int(N/(P*d)%16)*(y%d+(16-d)/2)%16;
  for(int j=0;j<(int)occ.size();j++){int i=occ[j];h-=D[y][i]*(i%d)*n[i];A[y][j]=D[y][i]%q;}
  h=mod(h,16);if(h%d)return {};b[y]=h/d;
 }return affine(A,b,q,occ.size());
}
// Binary system in original variable positions, via column-space elimination.
// Each variable is a syndrome column. Null vectors arise exactly at dependent columns.
Aff binary(const vector<U>&cols,U target,U allowed){
 U value[32]{},expr[32]{};Aff o;
 for(U u=allowed;u;u&=u-1){int j=first(u);U v=cols[j],w=1u<<j;
  while(v){int i=first(v);if(!value[i]){value[i]=v;expr[i]=w;break;}v^=value[i];w^=expr[i];}
  if(!v)o.ker.push_back(w);
 }
 U x=0;while(target){int i=first(target);if(!value[i])return {};target^=value[i];x^=expr[i];}
 o.ok=true;o.x=x;return o;
}
vector<U> span(const vector<U>&v,U base=0){vector<U>a{base};for(U z:v){int n=a.size();for(int i=0;i<n;i++)a.push_back(a[i]^z);}return a;}
vector<int> occs(const vector<int>&n){vector<int>a;for(int i=0;i<(int)n.size();i++)if(n[i])a.push_back(i);return a;}
W binom(int n,int r){W x=1;for(int i=1;i<=r;i++)x=x*(n-i+1)/i;return x;}
// Exact, nonnegative indexed subset sums. All coefficients <= C(78,39)<2^75.
bool exact(const vector<int>&n,int d){
 vector<vector<W>>F(R+1,vector<W>(P*d));F[0][0]=1;int t=0;
 for(int i=0;i<P*d;i++)for(int j=0;j<n[i];j++){++t;for(int k=min(t,R);k>0;k--)for(int y=0;y<P*d;y++)F[k][d*((i/d+y/d)%P)+(i%d+y%d)%d]+=F[k-1][y];}
 for(W v:F[R])if(v!=N/(P*d))return false;return true;
}
struct Stats{uint64_t profiles=0,primary22=0,alphas=0,bounds=0,alpha8=0,betaOK=0,betas=0,betaBounds=0,gammas=0,primary44=0,exact44=0;
 void print()const{cerr<<"profiles="<<profiles<<" primary22="<<primary22<<" alphas="<<alphas<<" bounds="<<bounds<<" alpha8="<<alpha8<<" betaOK="<<betaOK<<" betas="<<betas<<" betaBounds="<<betaBounds<<" gammas="<<gammas<<" primary44="<<primary44<<" exact44="<<exact44<<'\n';}};
struct Gamma{U mask;};
uint64_t key(U v,int a,int b){return uint64_t(v)<<12|uint64_t(a)<<6|b;}
set<vector<int>> final_profiles,incidence_profiles;
void lift(const vector<int>&n,Stats&st,bool doExact=true){
 ++st.profiles;auto occ=occs(n);int k=occ.size();assert(k<=22);
 auto af=primary(n,2,occ);if(!af.ok)return;++st.primary22;
 auto alphas=span(af.ker,af.x);st.alphas+=alphas.size();
 U grp[2]{};int goal[2]{};for(int i=0;i<k;i++){int s=occ[i]%2;grp[s]|=1u<<i;goal[s]+=n[occ[i]];}for(int&v:goal)v/=2;
 Ring z4(2,4,true),z8(2,8,true),z32(2,32,true),z2(2,2,true);
 auto F4=z4.build(n,2),F8=z8.build(n,2),F2=z2.build(n,2);
 U f0=z8.plane(F8[R],2);assert(!z8.plane(F8[R],0)&&!z8.plane(F8[R],1));
 vector<U> L(k);vector<vector<U>> Q(k,vector<U>(k)),K(k,vector<U>(k));
 for(int i=0;i<k;i++){
  int x=occ[i]/2,s=occ[i]%2;auto Fi=z4.divide(F4,x,s);auto Li=z4.shift(Fi[R-1],x,s);assert(!z4.plane(Li,0));L[i]=z4.plane(Li,1);
  auto G=z2.divide(F2,x,s),H=z2.divideSquare2(F2,x,s);
  for(int j=i;j<k;j++){
   int y=occ[j]/2,t=occ[j]%2;
   if(j>i){auto Gj=z2.divide(G,y,t);Q[i][j]=z2.plane(z2.shift(Gj[R-2],x+y,s+t),0);}
   auto Hj=z2.divideSquare2(H,y,t);K[i][j]=z2.plane(z2.shift(Hj[R-2],x+y,s+t),0);
  }
 }
 for(U alpha:alphas){
  int na[2]={pc(alpha&grp[0]),pc(alpha&grp[1])};bool possible=true;
  for(int s=0;s<2;s++){
   int mx=0;for(U u=grp[s];u;u&=u-1){int i=first(u),b=alpha>>i&1,nn=n[occ[i]];mx+=nn-((nn-b)&1);}
   if(na[s]>goal[s]||mx<goal[s]||((goal[s]-na[s])&1))possible=false;
  }if(!possible)continue;++st.bounds;
  U z=f0;for(U u=alpha;u;u&=u-1){int i=first(u);z^=L[i];for(U v=u&(u-1);v;v&=v-1)z^=Q[i][first(v)];}
  if(z)continue;++st.alpha8;
  // Rebuild the actual indexed polynomial for this low-bit split.  No quartic table.
  vector<int>nn(44);for(int i=0;i<k;i++){int x=occ[i]/2,s=occ[i]%2,a=alpha>>i&1;nn[4*x+s]=n[occ[i]]-a;nn[4*x+s+2]=a;}
  auto Fa=z32.build(nn,4);Row f=Fa[R];assert(!z32.plane(f,0)&&!z32.plane(f,1)&&!z32.plane(f,2));
  vector<Row> Wc(k);vector<U> col(k),gcol(k);U avail=0,ga=0;
  for(int i=0;i<k;i++){
   int a=alpha>>i&1,x=occ[i]/2,s=occ[i]%2;if(n[occ[i]]<a+2)continue;
   avail|=1u<<i;auto H=z8.divide(z8.divide(Fa,x,s),x,s);Wc[i]=z8.shift(H[R-1],x,s);assert(!z8.plane(Wc[i],0));
   U l=z8.plane(Wc[i],1);col[i]=l|(1u<<(22+s));gcol[i]=l^K[i][i];if(n[occ[i]]>=a+4)ga|=1u<<i;
  }
  U tgt=z32.plane(f,3);for(int s=0;s<2;s++)tgt|=U((goal[s]-na[s])/2&1)<<(22+s);
  auto bf=binary(col,tgt,avail);if(!bf.ok)continue;++st.betaOK;
  auto betas=span(bf.ker,bf.x);st.betas+=betas.size();
  unordered_multimap<uint64_t,U> gm;U g=ga;for(;;){U sig=0;for(U u=g;u;u&=u-1)sig^=gcol[first(u)];gm.emplace(key(sig,pc(g&grp[0]),pc(g&grp[1])),g);if(!g)break;g=(g-1)&ga;}
  for(U beta:betas){
   int req[2];bool ok=true;for(int s=0;s<2;s++){int a=goal[s]-na[s]-2*pc(beta&grp[s]);assert(a%4==0);req[s]=a/4;if(req[s]<0)ok=false;}if(!ok)continue;
   U allowed=ga;for(U u=beta&ga;u;u&=u-1){int i=first(u);if(n[occ[i]]<6+int(alpha>>i&1))allowed^=1u<<i;}
   if(req[0]>pc(allowed&grp[0])||req[1]>pc(allowed&grp[1]))continue;++st.betaBounds;
   Row h=f;U cross=0;for(U u=beta;u;u&=u-1){int i=first(u);h=z32.sub(h,z32.times(Wc[i],4));for(U v=u&(u-1);v;v&=v-1)cross^=K[i][first(v)];}
   assert(!z32.plane(h,0)&&!z32.plane(h,1)&&!z32.plane(h,2)&&!z32.plane(h,3));
   U synd=z32.plane(h,4)^cross;
   auto range=gm.equal_range(key(synd,req[0],req[1]));for(auto it=range.first;it!=range.second;++it){U gamma=it->second;if(gamma&~allowed)continue;++st.gammas;
    vector<int>v(44);for(int i=0;i<k;i++){int x=occ[i]/2,s=occ[i]%2,c=(alpha>>i&1)+2*(beta>>i&1)+4*(gamma>>i&1);assert(c<=n[occ[i]]);v[4*x+s]=n[occ[i]]-c;v[4*x+s+2]=c;}
    if(!doExact)continue;
    // Full primary first-incidence is necessary even before checking uniformity.
    if(!primary(v,4,occs(v)).ok)continue;++st.primary44;incidence_profiles.insert(v);
    if(!exact(v,4))continue;++st.exact44;final_profiles.insert(v);
   }
  }
 }
}
vector<vector<int>> reflected(int B){
 set<vector<int>> reps;
 for(int b0=1;b0<=7;b0+=2)for(int mask=0;mask<(1<<15);mask++){
  vector<int>b(11);b[0]=b0;int t=b0;for(int i=1;i<=5;i++){b[i]=b[11-i]=mask>>(3*(i-1))&7;t+=2*b[i];}if(t!=B)continue;
  vector<int>canon=b;for(int a=2;a<11;a++){vector<int>c(11);for(int x=0;x<11;x++)c[(a*x)%11]=b[x];canon=min(canon,c);}if(canon!=b)continue;
  vector<int>n(22);for(int x=0;x<11;x++){n[2*x]=(x?7:8)-b[x];n[2*x+1]=b[x];}reps.insert(n);
 }return {reps.begin(),reps.end()};
}
int main(int argc,char**argv){
 N=binom(78,39);assert(N%176==0&&N%32!=0);
 int from=argc>1?atoi(argv[1]):0,to=argc>2?atoi(argv[2]):100000;
 int t=0;for(int B:{15,31}){auto a=reflected(B);cerr<<"B="<<B<<" reflected orbits="<<a.size()<<'\n';Stats s;
  for(auto&n:a){int j=t++;if(j<from||j>=to)continue;lift(n,s);if((j+1)%100==0){cerr<<"at "<<j+1<<' ';s.print();}}
  s.print();}
 cerr<<"distinct C44 incidence survivors="<<incidence_profiles.size()<<'\n';
 if(getenv("PRINT_INCIDENCE"))final_profiles=incidence_profiles;
 cerr<<"distinct C44 survivors="<<final_profiles.size()<<'\n';for(auto&v:final_profiles){for(int i=0;i<44;i++)cout<<v[i]<<(i==43?'\n':' ');}
 return 0;
}

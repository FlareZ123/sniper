#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
constexpr I Q=16384;
constexpr int LO[]={0,16384,25968,32768,38042,42352,45995,49152,51936,54426,56679,58736,60628,62379,64010,65536,66968,68320,69598,70810};
constexpr int HI[]={0,16384,25969,32768,38043,42353,45996,49152,51937,54427,56680,58737,60629,62380,64011,65536,66969,68321,69599,70811};
struct Line {I a,b; I at(I p)const{return a+b*p;}};
Line operator-(Line a,Line b){return {a.a-b.a,a.b-b.b};}
struct Box {int n,N,d,D;};
int cap=1000000; vector<int> ps,pi; int cuts[]={50000,10000,3000,1000}; I maxsmall[4];
I nodes=0,leaf=0,area=0,stagecalls[4]={},pruned[4]={},mass[4]={},threshold;
// Quotients at the two endpoints of n and d. On this run all
// relevant remainder and triangle-wave extrema are affine in p.
struct Affines {Line mn[2];bool present[2];Line ds[4];int nd;};
Affines forms(const Box&x,int a,int A,int b,int B){
 Affines f{};
 for(int t=0;t<2;t++){
  if((a&1)==t){f.present[t]=true;f.mn[t]={x.n,-a};}
  else if(a<A){f.present[t]=true;f.mn[t]={0,0};}
 }
 f.ds[0]=(b&1)?Line{-x.d,b+1}:Line{x.d,-b};
 f.ds[1]=(B&1)?Line{-x.D,B+1}:Line{x.D,-B};f.nd=2;
 if(b<B){f.ds[f.nd++]=((b+1)&1)?Line{0,1}:Line{0,0};}
 if(B-b>=2){f.ds[f.nd++]=((b+1)&1)?Line{0,0}:Line{0,1};}
 return f;
}
// All possible carry witnesses at even and odd n quotient:
// even min residue < max triangular residue of d;
// odd min residue + min triangular residue of d < p.
bool possible(const Box&x,int p){
 auto f=forms(x,x.n/p,x.N/p,x.d/p,x.D/p);
 for(int j=0;j<f.nd;j++){
  if(f.present[0]&&f.mn[0].at(p)<f.ds[j].at(p))return true;
  if(f.present[1]&&f.mn[1].at(p)+f.ds[j].at(p)<p)return true;
 }
 return false;
}
int large(const Box&x,int cut){
 int sum=0,p=cut+1;
 while(p<=x.N){
  int a=x.n/p,A=x.N/p,b=x.d/p,B=x.D/p,r=x.N;
  if(a)r=min(r,x.n/a);
  if(A)r=min(r,x.N/A);
  if(b)r=min(r,x.d/b);
  if(B)r=min(r,x.D/B);
  auto f=forms(x,a,A,b,B);
  int pref=p-1,suff=r+1;
  auto add=[&](Line z){
   I l=z.at(p),h=z.at(r);
   if(l>0&&h>0){pref=r;return;}
   if(l<=0&&h<=0)return;
   if(z.b>0){assert(l<=0&&h>0);suff=min(suff,int(p+(-l)/z.b+1));}
   else{assert(z.b<0&&l>0&&h<=0);pref=max(pref,int(p+(l-1)/(-z.b)));}
  };
  for(int j=0;j<f.nd&&pref<suff-1;j++){
   if(f.present[0])add(f.ds[j]-f.mn[0]);
   if(f.present[1])add(Line{0,1}-f.mn[1]-f.ds[j]);
  }
  if(pref>=suff-1)sum+=pi[r]-pi[p-1];
  else sum+=pi[pref]-pi[p-1]+pi[r]-pi[suff-1];
  p=r+1;
 }
 return sum;
}
I small(const Box&x,int cut,bool tight,bool lower=false){
 I s=0;
 for(int p:ps){if(p>cut||p>x.N)break;int e=0;
  for(I z=p;z<=x.N;z*=p)if(!tight||possible(x,z))e++;
  assert(e<20);s+=(lower?LO[e]:HI[e]);
 }
 return s;
}
bool norm(Box&x){x.n=max(x.n,x.d+2);x.D=min(x.D,x.N-2);return x.n<=x.N&&x.d<=x.D;}
I size(const Box&x){
 I ans=0;
 for(int r=0;r<2;r++){
  I l=(x.n+1-r)/2,u=(x.N-r)/2,a=(x.d+1-r)/2,b=min(I((x.D-r)/2),u-1);
  // x.D=0 and r=1 needs floor(-1/2)=-1 rather than C++ truncation.
  if(x.D<r||x.N<r||l>u||a>b)continue;
  I c=min(b,l-1);if(a<=c)ans+=(c-a+1)*(u-l+1);
  a=max(a,l);if(a<=b)ans+=(b-a+1)*u-(a+b)*(b-a+1)/2;
 }
 return ans;
}
I lower(int n,int k){Box x{n,n,n-2*k,n-2*k};return I(large(x,1000))*Q+small(x,1000,true,true);}
void emit(const Box&x){int k=(x.n-x.d)/2;array<int,20> hist{};
 // Independently refactor every retained leaf using all prime powers.
 for(int p:ps){if(p>x.n)break;int e=0;for(I z=p;z<=x.n;z*=p)e+=x.n/z-k/z-(x.n-k)/z;assert(0<=e&&e<20);if(e)hist[e]++;}
 cout<<"LEAF "<<x.n<<' '<<k;for(int e=1;e<20;e++)cout<<' '<<hist[e];cout<<'\n';
}
void dfs(Box x){
 if(!norm(x))return;
 I a=size(x);if(!a)return;nodes++;
 for(int j=0;j<4;j++){
  stagecalls[j]++;I u=I(large(x,cuts[j]))*Q+(j==3?small(x,1000,true):maxsmall[j]);
  if(u<threshold){pruned[j]++;mass[j]+=a;area+=a;return;}
 }
 if(x.n==x.N&&x.d==x.D){assert(a==1&&((x.n-x.d)&1)==0);leaf++;area++;emit(x);return;}
 // Split the longer coordinate. Ties split n.
 if(x.N-x.n>=x.D-x.d){int m=x.n+(x.N-x.n)/2;Box y=x;y.n=m+1;dfs(y);x.N=m;dfs(x);}
 else{int m=x.d+(x.D-x.d)/2;Box y=x;y.d=m+1;x.D=m;dfs(x);dfs(y);}
}
int main(int argc,char**argv){
 int n=999973,k=499979,drop=4;if(argc==5){cap=atoi(argv[1]);n=atoi(argv[2]);k=atoi(argv[3]);drop=atoi(argv[4]);}else assert(argc==1);
 assert(cap>=2&&cap<=1000000&&k>=1&&2*k<=n&&n<=cap&&drop>=0);
 pi.resize(cap+1);vector<bool> sp(cap+1);
 for(int i=2;i<=cap;i++){if(!sp[i]){ps.push_back(i);if(I(i)*i<=cap)for(int j=i*i;j<=cap;j+=i)sp[j]=true;}pi[i]=ps.size();}
 Box root{2,cap,0,cap-2};for(int j=0;j<4;j++)maxsmall[j]=small(root,cuts[j],false);
 threshold=lower(n,k)-I(drop)*Q;cerr<<"THRESHOLD "<<threshold<<"\n";dfs(root);
 assert(area==I(cap/2)*(cap-cap/2)&&area==size(root));
 cerr<<"TOTAL "<<nodes<<' '<<leaf<<' '<<area<<'\n';for(int j=0;j<4;j++)cerr<<"STAGE "<<cuts[j]<<' '<<stagecalls[j]<<' '<<pruned[j]<<' '<<mass[j]<<'\n';
}

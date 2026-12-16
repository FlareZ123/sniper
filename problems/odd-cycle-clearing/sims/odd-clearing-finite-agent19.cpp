#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int R=128, MIN=-128, MAX=127, W=256, NEG=-1000000;
int n,N,B,T,cap,k;
int mod(int x){x%=3;return x<0?x+3:x;}
int F(int x){return x<=1?2*x-3:x/2-x%2;}
int I(int x){return 2*x+3*max(0,(2-x)/2);}// For x>2, max0 discards truncation; for x<=2 numerator >=0.
struct Prof {
 array<int,W> C,D;
 int shortD;
 Prof(){C.fill(NEG);D.fill(NEG);shortD=NEG;}
 int c(int z) const {assert(z>=MIN&&z<=MAX);return C[z+R];}
 int d(int s) const {assert(s>=MIN&&s<=MAX);return D[s+R];}
 int ordinary(int t)const{return t?d(t):shortD;}
};
vector<array<Prof,3>> groups;
vector<array<vector<array<int,4>>,3>> arms;
int cc[5];uint64_t compositions=0;
void insert(int q){
 int residue=0;for(int j=0;j<k;j++)residue+=(j%2?1:-1)*cc[j];
 Prof& g=groups[q][mod(residue)];
 array<int,4> v{};for(int j=0;j<k;j++)v[j]=cc[j];arms[q][mod(residue)].push_back(v);
 int z=0;bool active=false;for(int j=k-1;j>=0;j--){active|=cc[j]>0;if(active)z=F(z+cc[j]);}
 g.shortD=max(g.shortD,-z);
 for(int s=MIN;s<=MAX;s++){
  int a=F(s),b=I(s);
  for(int j=k-1;j>=0;j--){a=F(a+cc[j]);b=I(b-cc[j]);}
  g.D[s+R]=max(g.D[s+R],-a);g.C[s+R]=max(g.C[s+R],b);
 }
 compositions++;
}
void enumc(int i,int q){if(i==k){insert(q);return;}for(int x=0;x<=cap-q;x++){cc[i]=x;enumc(i+1,q+x);}}
struct Rec {int a,b,tag;};
// all tested inequalities are monotone in the two cost coordinates; the
// group profile stores independent coordinatewise maxima, giving a safe bound.
int test(Prof const&A,Prof const&D,int x,int a,int b,int s){
 if(s&&A.ordinary(a)+D.ordinary(b)<x)return 1;
 // Both inward with signed seam counts, including every small direction mix.
 for(int p=0;p<=6;p++)for(int q=0;q<=6;q++)if(p+q&&mod(s-p-q)){
  if(A.d(a-2*p+q)+D.d(b-2*q+p)<x)return 2;
 }
 // Sweep around cycle, either direction.  p positive forward at seam.
 for(int p=1;p<=6;p++)for(int q=0;q<=3;q++)if(mod(s-p-q)){
  if(A.c(2*p-q-a)+D.d(b+p-2*q)<x || D.c(2*p-q-b)+A.d(a+p-2*q)<x)return 3;
 }
 // Outward plus opposite interior-only or full inward.
 for(int u=1;u<=8;u++){
  if(mod(u+b)==s&&mod(u-b)&&A.c(u-a)+D.shortD<=x)return 4;
  if(mod(u+a)==s&&mod(u-a)&&D.c(u-b)+A.shortD<=x)return 4;
  if(mod(u)==s&&mod(u)&&A.c(u-a)+D.ordinary(b)<=x)return 5;
  if(mod(u)==s&&mod(u)&&D.c(u-b)+A.ordinary(a)<=x)return 5;
 }
 // Both outward, clearable edge pair.
 for(int u=1;u<=8;u++)for(int v=1;v<=8;v++)if(mod(u+v)==s&&mod(u-v)&&A.c(u-a)+D.c(v-b)<=x)return 6;
 return 0;
}
Prof exactprof(array<int,4> const& v){
 Prof g;int z=0;bool active=false;for(int j=k-1;j>=0;j--){active|=v[j]>0;if(active)z=F(z+v[j]);}g.shortD=-z;
 for(int s=MIN;s<=MAX;s++){
  int a=F(s),b=I(s);for(int j=k-1;j>=0;j--){a=F(a+v[j]);b=I(b-v[j]);}
  g.D[s+R]=-a;g.C[s+R]=b;
 }
 return g;
}
uint64_t residual=0,exactfail=0;
bool exactcheck(int x,int a,int b,array<int,4> const& u,array<int,4> const& v){
 array<int,11> c{};c[0]=x;c[n]=a;c[n+1]=b;for(int j=0;j<k;j++){c[j+1]=u[j];c[N-j-1]=v[j];}
 assert(accumulate(c.begin(),c.begin()+N,0)==T);
 for(int r=0;r<N;r++){
  array<int,4> A{},D{};int w=c[r];for(int j=1;j<=n;j++){int aa=c[(r+j)%N],bb=c[(r-j+N)%N];w+=(j%2?-1:1)*(aa+bb);if(j<n){A[j-1]=aa;D[j-1]=bb;}}
  int aa=c[(r+n)%N],bb=c[(r-n+N)%N];
  if(test(exactprof(A),exactprof(D),c[r],aa,bb,mod((n%2?-1:1)*w)))return true;
 }
 return false;
}
int main(int argc,char**argv){
 assert(argc==2);
 n=atoi(argv[1]);N=2*n+1;B=1<<n;T=3*B-2;cap=(T+N)/2;k=n-1;
 groups.resize(cap+1);arms.resize(cap+1);enumc(0,0);
 cerr<<"n "<<n<<" arm compositions "<<compositions<<" cap "<<cap<<endl;
 uint64_t count=0,fail=0;array<uint64_t,7> hits{};
 for(int x=2;x<=T;x++)for(int mA=0;mA<=cap;mA++){
  int mD=T-x-mA;if(mD<0||mD>cap)continue;
  for(int a=0;a<=min(x,mA);a++)for(int b=0;b<=min(x,mD);b++){
   if(a<b)continue;
   int qA=mA-a,qD=mD-b;
   for(int rA=0;rA<3;rA++)for(int rD=0;rD<3;rD++){
    auto const&A=groups[qA][rA];auto const&D=groups[qD][rD];
    if(A.shortD==NEG||D.shortD==NEG)continue;
    int s=mod((n%2?-1:1)*(x+rA+rD)+a+b);
    count++;int z=test(A,D,x,a,b,s);hits[z]++;
    if(!z){
     fail++;cout<<"RESIDUAL "<<x<<" "<<a<<" "<<b<<" "<<qA<<" "<<qD<<" "<<rA<<" "<<rD<<" "<<s<<endl;
     for(auto const&u:arms[qA][rA])for(auto const&v:arms[qD][rD]){residual++;if(!exactcheck(x,a,b,u,v)){exactfail++;cout<<"EXACT FAIL "<<x<<" "<<a<<" "<<b<<" |";for(int j=0;j<k;j++)cout<<" "<<u[j];cout<<" |";for(int j=0;j<k;j++)cout<<" "<<v[j];cout<<endl;}}
    }
   }
  }
 }
 cout<<"groups "<<count<<" residual groups "<<fail<<" exact residual configurations "<<residual<<" exact failures "<<exactfail<<" hits";for(auto v:hits)cout<<" "<<v;cout<<endl;return exactfail!=0;
}

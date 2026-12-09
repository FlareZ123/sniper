#include <array>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t; using V=array<int64_t,6>; using S=array<V,6>; using F=array<double,6>;
const int64_t DEN=60LL*(1LL<<41); const int K=1024;
const double C=425./6498.;
const array<array<int,2>,10> edges={{{0,1},{1,2},{2,3},{3,4},{4,0},{0,5},{1,5},{2,5},{3,5},{4,5}}};
struct Cut {int split,mask,k;};
uint64_t nodes=0,leaves=0,localleaves=0,fail=0; int maxdepth=0;
I dot(const V&a,const V&b){I q=0;for(auto e:edges)q+=(I)a[e[0]]*b[e[1]]+(I)a[e[1]]*b[e[0]];return q;}
bool alloc(const V&w,const Cut&c,V&a,V&b){
  int64_t s=0;int sp=c.split;
  if(c.k>=0){for(int j=0;j<5;j++){a[j]=(j==sp?c.k:((c.mask>>j&1)?K:0))*w[j];s+=a[j];}a[5]=DEN*K/2-s;}
  else {for(int j=0;j<6;j++)if(j!=sp){a[j]=((c.mask>>j&1)?K:0)*w[j];s+=a[j];}a[sp]=DEN*K/2-s;}
  for(int j=0;j<6;j++){b[j]=K*w[j]-a[j];if(a[j]<0||b[j]<0)return false;}
  return true;
}
bool check(const S&v,const Cut&c){array<V,6>a,b;for(int j=0;j<6;j++)if(!alloc(v[j],c,a[j],b[j]))return false;
 const I rhs=(I)850*(DEN*(I)K)*(DEN*(I)K);
 for(int j=0;j<6;j++)for(int l=0;l<=j;l++)if(dot(a[j],a[l])*6498>rhs||dot(b[j],b[l])*6498>rhs)return false;return true;
}
bool local(const S&v){for(const V&w:v){int64_t p=DEN-w[5];if(2*p>DEN)return false;for(int i=0;i<5;i++)if(40*llabs(5*w[i]-p)>p)return false;}return true;}
bool cover(const S&v){
 if(local(v)){localleaves++;return true;}
 F w{};for(auto x:v)for(int j=0;j<6;j++)w[j]+=double(x[j])/(6.*DEN);
 double p=1-w[5],lo=max(0.,p-.5),hi=min(p,.5),L=1-2*p;
 vector<pair<double,Cut>> cuts; cuts.reserve(512);
 auto add=[&](Cut c){F a{},b{};double s=0;if(c.k>=0){for(int j=0;j<5;j++){a[j]=w[j]*(j==c.split?double(c.k)/K:((c.mask>>j&1)?1.:0.));s+=a[j];}a[5]=.5-s;}else{for(int j=0;j<6;j++)if(j!=c.split){a[j]=w[j]*((c.mask>>j&1)?1.:0.);s+=a[j];}a[c.split]=.5-s;}
   for(int j=0;j<6;j++){b[j]=w[j]-a[j];if(a[j]<-1e-10||b[j]<-1e-10)return;}double ea=0,eb=0;for(auto e:edges){ea+=a[e[0]]*a[e[1]];eb+=b[e[0]]*b[e[1]];}double f=max(ea,eb);if(f<C+1e-12)cuts.push_back({f,c});};
 for(int i=0;i<6;i++)for(int m=0;m<64;m++)if(!(m>>i&1)&&!(m>>__builtin_ctz((unsigned)(63^(1<<i)))&1))add({i,m,-1});
 for(int i=0;i<5;i++)for(int m=0;m<32;m++)if(!(m>>i&1)){
  double s=0,ea=0,eb=0;F a{},b{};for(int j=0;j<5;j++){a[j]=(m>>j&1)?w[j]:0.;b[j]=w[j]-a[j];s+=a[j];}
  for(int j=0;j<5;j++){int k=(j+1)%5;ea+=a[j]*a[k];eb+=b[j]*b[k];}
  if(w[i]<1e-15)continue;
  double xl=max(0.,lo-s),xu=min(w[i],hi-s);if(xl>xu+1e-12)continue;
  double d=ea-eb+L*(s-p/2),slope=w[(i+1)%5]+w[(i+4)%5]+L;
  double x[4]={xl,xu,abs(slope)>1e-12?clamp(-d/slope,xl,xu):(xl+xu)/2,(xl+xu)/2};
  for(double y:x){int k=lround(y/w[i]*K);for(int dk=-1;dk<=1;dk++)if(k+dk>=0&&k+dk<=K)add({i,m,k+dk});}
 }
 sort(cuts.begin(),cuts.end(),[](auto&a,auto&b){return a.first<b.first;});
 for(auto&c:cuts)if(check(v,c.second))return true;
 return false;
}
void walk(S v,int depth){nodes++;maxdepth=max(maxdepth,depth);if(nodes%100000==0)cerr<<"nodes="<<nodes<<" leaves="<<leaves<<" local="<<localleaves<<" depth="<<maxdepth<<"\n";if(cover(v)){leaves++;return;}
 int i0=0,j0=1;I best=-1;for(int i=0;i<6;i++)for(int j=0;j<i;j++){I d=0;for(int k=0;k<6;k++){I x=(I)v[i][k]-v[j][k];d+=x*x;}if(d>best){best=d;i0=i;j0=j;}}
 V m;for(int k=0;k<6;k++){if((v[i0][k]+v[j0][k])%2){cerr<<"grid exhausted at "<<depth<<"\n";fail++;return;}m[k]=(v[i0][k]+v[j0][k])/2;}
 if(best<=0){cerr<<"zero simplex\n";fail++;return;}
 if(depth>=90){cerr<<"depth exceeded: ";for(auto x:v[0])cerr<<double(x)/DEN<<" ";cerr<<"\n";fail++;return;}
 S a=v,b=v;a[i0]=m;b[j0]=m;walk(a,depth+1);walk(b,depth+1);
}
int main(int argc,char**argv){array<int,5> perm={0,1,2,3,4};int sec=0;do{
 if(perm[0]!=0||perm[1]>5-perm[1])continue;
 sec++;if(argc>1&&stoi(argv[1])!=sec)continue;
 S v{};v[0][5]=DEN;for(int k=1;k<=5;k++)for(int j=0;j<k;j++)v[k][perm[j]]=DEN/k;
 cerr<<"sector "<<sec<<"\n";walk(v,0);cerr<<"finished sector "<<sec<<" nodes="<<nodes<<" leaves="<<leaves<<" local="<<localleaves<<" fail="<<fail<<" maxdepth="<<maxdepth<<"\n";
 }while(next_permutation(perm.begin(),perm.end()));cout<<"nodes="<<nodes<<" leaves="<<leaves<<" local="<<localleaves<<" fail="<<fail<<" maxdepth="<<maxdepth<<"\n";return fail?1:0;}

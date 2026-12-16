// Agent 6: exact two-ended quotient-box count for n=17, 4<=r<=9.
// GNU C++17, Boost multiprecision. No graph atlas, floating point or external data.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <set>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=int64_t; using boost::multiprecision::cpp_int;
int bin(int n,int k){if(k<0||k>n||n<0)return 0;int v=1;for(int j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
cpp_int powi(int a,int k){cpp_int z=1;while(k--)z*=a;return z;}
int fl(int a,int b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}int ce(int a,int b){return -fl(-a,b);}
using V=array<int,6>;
struct Bound{
 int n,r;vector<int>L,U;vector<vector<int>> cap,skip;
 Bound(int nn,int rr):n(nn),r(rr),L(r+1),U(r+1),cap(r),skip(r-1){
  U[0]=1;for(int color=0;color<r;color++){int s=n/r+(color<n%r);for(int j=color+1;j>=1;j--)U[j]+=s*U[j-1];}
  for(int j=0;j<=r;j++)L[j]=bin(r,j);L[1]=U[1]=n;U[2]=min(U[2],bin(n,2)-(n-1));
  vector<vector<int>> ranks(r+1,vector<int>(1<<n,-1));vector<vector<int>> masks(r+1);
  ranks[0][0]=0;masks[0].push_back(0);
  for(int m=1;m<(1<<n);m++){int colors=0;bool ok=true;for(int v=m;v;v&=v-1){int c=__builtin_ctz((unsigned)v)%r;if(colors>>c&1){ok=false;break;}colors|=1<<c;}if(ok){int j=__builtin_popcount((unsigned)m);ranks[j][m]=masks[j].size();masks[j].push_back(m);}}
  for(int j=1;j<r;j++){
   vector<int> last(masks[j].size());for(int m:masks[j+1]){int z=-1;for(int v=m;v;v&=v-1){int w=m^(v&-v);z=max(z,ranks[j][w]);}assert(z>=0);last[z]++;}
   partial_sum(last.begin(),last.end(),last.begin());cap[j].resize(U[j]+1);int b=0;
   for(int a=1;a<=U[j];a++){
    int lim=min({U[j+1],last[a-1],(n-j)*a/(j+1)});
    while(b<lim&&powi(b+1,j)*powi(bin(r,j),j+1)<=powi(a,j+1)*powi(bin(r,j+1),j))++b;
    cap[j][a]=b;
   }
  }
  for(int j=1;j+2<=r;j++){skip[j].resize(U[j]+1);for(int a=0;a<=U[j];a++)skip[j][a]=cap[j+1][cap[j][a]];}
 }
 int gap(int k,int a)const{return skip[k][a];}
 int need(int k,int b)const{return lower_bound(skip[k].begin(),skip[k].end(),b)-skip[k].begin();}
 vector<V> parity(int p,int h){
  int m=(r-p)/2;assert(m<=4);V c{};c[0]=(p?n:1);vector<V> out;
  auto emit=[&](){for(int j=1;j<=m;j++){int k=p+2*j;if(c[j]<L[k]||c[j]>U[k])return;if(j>=2&&c[j]>gap(k-2,c[j-1]))return;}out.push_back(c);};
  if(m==1){c[1]=h*c[0];emit();return out;}
  int k1=p+2,km=p+2*m;
  for(int c1=L[k1];c1<=U[k1];c1++){
   c[1]=c1;int q1=c1-h*c[0];
   if(m==2){c[2]=h*q1;emit();continue;}
   for(int qlast=ce(L[km],h);qlast<=fl(U[km],h);qlast++){
    c[m]=h*qlast;
    if(m==3){c[2]=qlast+h*q1;emit();continue;}
    assert(m==4);
    int k2=p+4,k3=p+6;
    int lo2=L[k2],hi2=min(U[k2],gap(k1,c1));
    int lo3=max(L[k3],need(k3,c[m])),hi3=U[k3];
    int low=max(lo2-h*q1,ce(lo3-qlast,h)),high=min(hi2-h*q1,fl(hi3-qlast,h));
    for(int q2=low;q2<=high;q2++){c[2]=q2+h*q1;c[3]=qlast+h*q2;emit();}
   }
  }
  return out;
 }
};
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):17;assert(n==17);
 for(int r=4;r<=9;r++){
  if(argc>2&&r!=atoi(argv[2]))continue;Bound B(n,r);
  for(int h=2;h<=40;h++){
   int z=1;while(z*z<h)z++;if(z*z==h)continue;if(argc>3&&h!=atoi(argv[3]))continue;
   auto E=B.parity(0,h),O=B.parity(1,h);
   I hits=0;set<pair<int,int>> top;
   int m=(r-1)/2;
   for(const V&e:E){
    int E2=e[1],v=2*E2/n,w=2*E2%n;int rhs=(n-w)*v*v+w*(v+1)*(v+1)-n*E2+n-2;
    int ext=n-r,sum=max(0,E2-bin(r,2)-bin(ext,2)),d=sum/ext,b=sum%ext;
    auto core=[&](int k){return bin(r,k)+(ext-b)*bin(d,k-1)+b*bin(d+1,k-1);};
    bool ok=true;for(int j=2;j<=r/2;j++)if(e[j]<core(2*j))ok=false;if(!ok)continue;
    V low{},high{};low[0]=high[0]=n;
    for(int j=1;j<=m;j++){
     int k=2*j+1;low[j]=max(B.L[k],core(k));high[j]=B.cap[k-1][e[j]];
     if(k<r){auto&a=B.cap[k];low[j]=max(low[j],int(lower_bound(a.begin(),a.end(),e[j+1])-a.begin()));}
    }
    low[1]=max(low[1],ce(rhs,3));for(int j=1;j<=m;j++)if(low[j]>high[j])ok=false;if(!ok)continue;
    if(m==1){if(low[1]<=h*n&&h*n<=high[1]){hits++;top.insert({e[r/2],h*n});}continue;}
    for(int c1=low[1];c1<=high[1];c1++){
     int q1=c1-h*n;
     if(m==2){int c2=h*q1;if(low[2]<=c2&&c2<=high[2]){hits++;top.insert(r%2?make_pair(c2,e[r/2]):make_pair(e[r/2],c2));}continue;}
     for(int qlast=ce(low[m],h);qlast<=fl(high[m],h);qlast++){
      int count=0;if(m==3){int c2=qlast+h*q1;count=(low[2]<=c2&&c2<=high[2]);}
      else{assert(m==4);int l=max(low[2]-h*q1,ce(low[3]-qlast,h)),u=min(high[2]-h*q1,fl(high[3]-qlast,h));count=max(0,u-l+1);}
      if(count){hits+=count;top.insert(r%2?make_pair(h*qlast,e[r/2]):make_pair(e[r/2],h*qlast));if(argc>4&&string(argv[4])=="--vectors"&&r==8&&h==2){V o{};o[0]=n;o[1]=c1;o[2]=qlast+h*q1;o[3]=h*qlast;for(int j=0;j<=r;j++)cout<<(j%2?o:e)[j/2]<<" ";cout<<"\n";}}
     }
    }
   }
   I expected=(r==8&&h==2)?3326:(r==9&&h==2)?12786193:(r==9&&h==3)?194:0;
   assert(hits==expected);
   cout<<r<<" "<<h<<" "<<E.size()<<" "<<O.size()<<" "<<hits<<" top "<<top.size()<<endl;
  }
 }
}

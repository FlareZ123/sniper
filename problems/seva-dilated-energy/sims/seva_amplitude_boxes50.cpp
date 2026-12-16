#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
using I=int64_t;using Z=__int128_t;
constexpr I Q=1LL<<20, Q2=Q*Q;constexpr Z Q4=Z(Q2)*Q2;
struct Pat{std::vector<int> w;I cap;};
const std::vector<Pat> P={{{1,1},1243},{{1,1,1},1450},{{1,2,1},2180},{{2,1,2},2500},{{1,1,1,1},1730},{{1,2,2,1},2740},{{2,1,1,2},2640}};
struct Linear{std::array<int,4>w;I cap;};
std::vector<Linear> L;
I ceildiv(I a,I b){assert(b>0);return a>=0?(a+b-1)/b:a/b;}
struct Box{std::array<I,4>l,u;};
I nodes=0,pruned=0;int maxdepth=0;I target;
I sq(I a){return a*a;}
Z cross(I A,I E,I X,I Y,I r){
 I x=std::min(X,r),y=std::min(Y,r-x);Z v=Z(A)*x+Z(E)*y-Z(x)*y;
 y=std::min(Y,r);x=std::min(X,r-y);return std::max(v,Z(A)*x+Z(E)*y-Z(x)*y);
}
bool bound(Box &b){
 for(int sweep=0;sweep<3;sweep++){
  b.u[0]=std::min(b.u[0],b.u[3]);b.l[3]=std::max(b.l[3],b.l[0]);
  for(const auto& p:L){I a=0;for(int i=0;i<4;i++)a+=1000*p.w[i]*b.l[i];I r=p.cap*Q-a;if(r<0)return true;
   for(int i=0;i<4;i++)if(p.w[i])b.u[i]=std::min(b.u[i],b.l[i]+ceildiv(r,1000*p.w[i]));
  }
  for(int i=0;i<4;i++)if(b.u[i]<b.l[i])return true;
 }
 I t0=0,t1=0;std::array<I,4>a,A;
 for(int i=0;i<4;i++){a[i]=sq(b.l[i]);A[i]=sq(b.u[i]);t0+=a[i];t1+=A[i];}
 if(1000*t0>917*Q2||1000*t1<=4*target*Q2)return true;
 t1=std::min(t1,ceildiv(917*Q2,1000));
 I r=Q2-t0;if(r<0)return true;
 Z F=Z(t1)*t1+Z(Q2-t1)*(Q2-t1);
 I imbalance=std::max<I>({0,a[0]+a[2]-A[1]-A[3],a[1]+a[3]-A[0]-A[2]});
 F-=Z(imbalance)*imbalance;
 I x=b.u[3],y=b.u[0];
 for(const auto& p:P){I c=p.cap*Q,d=c;for(int j=1;j<(int)p.w.size();j++){c-=1000*p.w[j]*b.l[j-1];d-=1000*p.w[j]*b.l[4-j];}
  if(c<0||d<0)return true;
  x=std::min(x,ceildiv(c,1000*p.w[0]));y=std::min(y,ceildiv(d,1000*p.w[0]));
 }
 I X=sq(x),Y=sq(y);
 F-=4*Z(std::max<I>(0,a[0]-Y))*std::max<I>(0,a[3]-X);
 if(1000*F<=4*target*Q4)return true;
 Z J=4*(Z(A[0])*A[1]+Z(A[1])*A[2]+Z(A[2])*A[3]+cross(A[0],A[3],X,Y,r))+Z(r)*r;
 return 1000*J<=4*target*Q4;
}
bool dfs(Box b,int depth){
 nodes++;maxdepth=std::max(maxdepth,depth);if(bound(b)){pruned++;return true;}
 int i=0;for(int j=1;j<4;j++)if(b.u[j]-b.l[j]>b.u[i]-b.l[i])i=j;
 if(b.u[i]-b.l[i]<=1){std::cout<<"UNRESOLVED ";for(int j=0;j<4;j++)std::cout<<b.l[j]<<':'<<b.u[j]<<' ';std::cout<<'\n';return false;}
 I m=(b.u[i]+b.l[i])/2;Box a=b;a.u[i]=m;b.l[i]=m;
 return dfs(a,depth+1)&&dfs(b,depth+1);
}
int main(int argc,char**argv){target=argc>1?atoi(argv[1]):182;assert(target>=126&&target<=249);
 for(const auto& p:P)for(int start=0;start+(int)p.w.size()<=4;start++){
  Linear a{{0,0,0,0},p.cap};for(int j=0;j<(int)p.w.size();j++)a.w[start+j]=p.w[j];L.push_back(a);
 }
 Box b{{0,0,0,0},{ceildiv(829*Q,1000),ceildiv(829*Q,1000),ceildiv(829*Q,1000),ceildiv(829*Q,1000)}};
 bool ok=dfs(b,0);std::cout<<(ok?"PASS":"FAIL")<<" target="<<target<<" nodes="<<nodes<<" leaves="<<pruned<<" depth="<<maxdepth<<'\n';return !ok;
}

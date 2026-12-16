#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
using I=int64_t;using Z=__int128_t;
constexpr I Q=1LL<<20,Q2=Q*Q,SCALE=100000;constexpr Z Q4=Z(Q2)*Q2;
struct Pat{std::vector<int>w;I cap;};std::vector<Pat>P;
struct Lin{std::array<int,6>w;I cap;};std::vector<Lin>L;
I ceildiv(I a,I b){assert(b>0);return a>=0?(a+b-1)/b:a/b;}
struct Box{std::array<I,4>l,u;};
I nodes=0,pruned=0;int maxdepth=0;I target;
I sq(I a){return a*a;}
Z cross(I A,I E,I X,I Y,I r){
 I x=std::min(X,r),y=std::min(Y,r-x);Z v=Z(A)*x+Z(E)*y-Z(x)*y;
 y=std::min(Y,r);x=std::min(X,r-y);return std::max(v,Z(A)*x+Z(E)*y-Z(x)*y);
}
bool bound(Box &b){
 I x=b.u[3],y=b.u[0];
 for(int sweep=0;sweep<2;sweep++){
  for(const auto& p:L){I a=0;for(int i=0;i<4;i++)a+=SCALE*p.w[i+1]*b.l[i];I r=p.cap*Q-a;if(r<0)return true;
   for(int i=0;i<4;i++)if(p.w[i+1])b.u[i]=std::min(b.u[i],b.l[i]+ceildiv(r,SCALE*p.w[i+1]));
   if(p.w[0])x=std::min(x,ceildiv(r,SCALE*p.w[0]));if(p.w[5])y=std::min(y,ceildiv(r,SCALE*p.w[5]));
  }
  for(int i=0;i<4;i++)if(b.u[i]<b.l[i])return true;
 }
 x=std::min(x,b.u[3]);y=std::min(y,b.u[0]);
 I t0=0,t1=0;std::array<I,4>a,A;
 for(int i=0;i<4;i++){a[i]=sq(b.l[i]);A[i]=sq(b.u[i]);t0+=a[i];t1+=A[i];}
 if(1000*t0>917*Q2||1000*t1<=4*target*Q2)return true;
 t1=std::min(t1,ceildiv(917*Q2,1000));
 I r=Q2-t0;if(r<0)return true;
 Z F=Z(t1)*t1+Z(Q2-t1)*(Q2-t1);
 I imbalance=std::max<I>({0,a[0]+a[2]-A[1]-A[3],a[1]+a[3]-A[0]-A[2]});F-=Z(imbalance)*imbalance;
 I X=sq(x),Y=sq(y);F-=4*Z(std::max<I>(0,a[0]-Y))*std::max<I>(0,a[3]-X);
 if(1000*F<=4*target*Q4)return true;
 Z J=4*(Z(A[0])*A[1]+Z(A[1])*A[2]+Z(A[2])*A[3]+cross(A[0],A[3],X,Y,r))+Z(r)*r;
 return 1000*J<=4*target*Q4;
}
bool dfs(Box b,int depth){
 nodes++;maxdepth=std::max(maxdepth,depth);if(nodes%1000000==0)std::cerr<<nodes<<" nodes depth "<<maxdepth<<'\n';if(bound(b)){pruned++;return true;}
 int i=0;for(int j=1;j<4;j++)if(b.u[j]-b.l[j]>b.u[i]-b.l[i])i=j;
 if(b.u[i]-b.l[i]<=1){std::cout<<"UNRESOLVED ";for(int j=0;j<4;j++)std::cout<<b.l[j]<<':'<<b.u[j]<<' ';std::cout<<'\n';return false;}
 I m=(b.u[i]+b.l[i])/2;Box a=b;a.u[i]=m;b.l[i]=m;
 return dfs(a,depth+1)&&dfs(b,depth+1);
}
int main(int argc,char**argv){target=argc>1?atoi(argv[1]):165;assert(target>=126&&target<=249);
 int n;std::cin>>n;assert(n>0);for(int i=0;i<n;i++){int d;I cap;std::cin>>d>>cap;assert(d>=2&&d<=6&&cap>0);Pat p; p.cap=cap;p.w.resize(d);for(int &x:p.w){std::cin>>x;assert(x>0);}P.push_back(p);}assert(std::cin);
 for(const auto& p:P)for(int start=0;start+(int)p.w.size()<=6;start++){
  Lin a{{0,0,0,0,0,0},p.cap};for(int j=0;j<(int)p.w.size();j++)a.w[start+j]=p.w[j];L.push_back(a);
 }
 std::cerr<<P.size()<<" caps "<<L.size()<<" linear constraints\n";
 Box b{{0,0,0,0},{ceildiv(829*Q,1000),ceildiv(829*Q,1000),ceildiv(829*Q,1000),ceildiv(829*Q,1000)}};
 bool ok=dfs(b,0);std::cout<<(ok?"PASS":"FAIL")<<" target="<<target<<" nodes="<<nodes<<" leaves="<<pruned<<" depth="<<maxdepth<<'\n';return !ok;
}

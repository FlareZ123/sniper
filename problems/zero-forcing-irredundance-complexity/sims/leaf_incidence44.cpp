// Literal subset diagnostic for the bipartite leaf-incidence theorem.
// Independent from its analytic proof; no capped profiles are used here.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
int lo(Mask x){return __builtin_ctz(x);}
struct G {
 vector<Mask> a;
 G(int n):a(n){}
 int add(){a.push_back(0);assert(a.size()<31);return int(a.size())-1;}
 void edge(int x,int y){a[x]|=Mask(1)<<y;a[y]|=Mask(1)<<x;}
 Mask all() const{return (Mask(1)<<a.size())-1;}
 Mask cl(Mask c) const {
  for(;;){Mask d=c;for(Mask s=c;s;s&=s-1){Mask w=a[lo(s)]&~c;if(w&&!(w&(w-1)))d|=w;}
   if(d==c)return c;
   c=d;
  }
 }
};
uint64_t cases=0,subsets=0;
void check(int u,int r,Mask edges,const vector<int>&t){
 G g(u+r);int T=0;
 vector<Mask> N(r);
 for(int j=0;j<r;j++)for(int i=0;i<u;i++)if(edges>>(j*u+i)&1){g.edge(i,u+j);N[j]|=Mask(1)<<i;}
 for(int j=0;j<r;j++){T+=t[j]-1;for(int k=0;k<t[j];k++)g.edge(u+j,g.add());}
 int phi=0;
 for(Mask w=0;w<(Mask(1)<<u);w++){
  int x=-pc(w);for(auto a:N)x+=pc(a&w)>=2;phi=max(phi,x);
 }
 vector<Mask> c(g.all()+1);int z=100,zbar=-1,I=-1;
 for(Mask s=0;s<=g.all();s++)c[s]=g.cl(s);
 for(Mask s=0;s<=g.all();s++){
  bool ir=true;for(Mask q=s;q;q&=q-1){Mask x=q&-q;if(c[s^x]&x){ir=false;break;}}
  if(!ir)continue;
  int n=pc(s);I=max(I,n);
  if(c[s]==g.all()){z=min(z,n);zbar=max(zbar,n);}
 }
 if(z!=T+u||zbar!=z||I!=z+phi){cerr<<"FAIL u="<<u<<" r="<<r<<" edges="<<edges<<" z="<<z<<" Zbar="<<zbar<<" I="<<I<<" expected="<<T+u<<","<<T+u+phi<<endl;abort();}
 ++cases;subsets+=g.all()+1;
}
int main(){
 for(int u=0;u<=4;u++)for(int r=0;r<=3;r++){
  for(Mask h=0;h<(Mask(1)<<(u*r));h++){
   check(u,r,h,vector<int>(r,2));
   if(u<=3)for(Mask t=1;t<(Mask(1)<<r);t++){
    vector<int> v(r,2);for(int j=0;j<r;j++)v[j]+=t>>j&1;check(u,r,h,v);
   }
  }
 }
 cout<<"PASS cases="<<cases<<" literal_subsets="<<subsets<<endl;
}

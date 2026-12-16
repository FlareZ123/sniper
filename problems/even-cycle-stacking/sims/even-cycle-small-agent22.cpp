#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using Arm = std::array<int,3>;
int F(int s){return s<=1?2*s-3:s/2-s%2;}
int I(int z){return 2*z+3*std::max(0,(2-z)/2);}
int inward(const Arm& a,int k,int t){
    int v=0;bool active=t>=1;
    if(active)v=F(t);
    for(int j=k-1;j>=0;--j){active=active||a[j]>0;if(active)v=F(a[j]+v);}
    return v;
}
int forced_inward(const Arm& a,int k,int t){
    int v=F(t);for(int j=k-1;j>=0;--j)v=F(a[j]+v);return v;
}
int outward(const Arm& a,int k,int z){int v=I(z);for(int j=k-1;j>=0;--j)v=I(v-a[j]);return v;}
void generate(int k,int j,int remaining,Arm& a,std::vector<Arm>& out){
    if(j==k){out.push_back(a);return;}
    for(int i=0;i<=remaining;++i){a[j]=i;generate(k,j+1,remaining-i,a,out);}
}
int mass(const Arm& a,int k){int m=0;for(int j=0;j<k;++j)m+=a[j];return m;}
int main(){
 for(int n=2;n<=4;++n){int B=1<<n,T=2*B-1,k=n-1;uint64_t splits=0,sweeps=0,single=0,dbl=0,total=0;
  for(int t=0;t<B;++t){Arm a{};std::vector<Arm> arms;generate(k,0,B-1-t,a,arms);
   for(const auto&A:arms)for(const auto&Barm:arms){int x=T-t-mass(A,k)-mass(Barm,k);assert(x>t&&x+mass(A,k)>=B&&x+mass(Barm,k)>=B);++total;bool ok=false;
    for(int p=0;p<=t;++p)if(x+inward(A,k,p)+inward(Barm,k,t-p)>0){++splits;ok=true;break;}
    if(ok)continue;
    for(int z=-t;z<=3&&!ok;++z){
      if(x-outward(A,k,z)+forced_inward(Barm,k,t+z)>0||x-outward(Barm,k,z)+forced_inward(A,k,t+z)>0){++sweeps;ok=true;}
    }
    if(ok)continue;
    for(int z=1-t;z<=3&&!ok;++z){int c1=outward(A,k,z)-inward(Barm,k,0),c2=outward(Barm,k,z)-inward(A,k,0);if((c1<=x&&(x-c1)%3==0)||(c2<=x&&(x-c2)%3==0)){++single;ok=true;}}
    if(ok)continue;
    for(int z=1-t;z<=3&&!ok;++z)for(int w=1-t;w<=3&&!ok;++w){if(t+z+w<=0)continue;int c=outward(A,k,z)+outward(Barm,k,w);if(c<=x&&(x-c)%3==0){++dbl;ok=true;}}
    if(!ok){std::printf("FAIL n=%d x=%d t=%d A=%d,%d,%d B=%d,%d,%d\n",n,x,t,A[0],A[1],A[2],Barm[0],Barm[1],Barm[2]);return 1;}
   }
  }
  std::printf("n=%d total=%llu splits=%llu sweeps=%llu single=%llu double=%llu PASS\n",n,(unsigned long long)total,(unsigned long long)splits,(unsigned long long)sweeps,(unsigned long long)single,(unsigned long long)dbl);
 }
}

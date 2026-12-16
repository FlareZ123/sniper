#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using A3=std::array<int,3>;using A4=std::array<int,4>;
constexpr int I[4]={0,1,1,2},J[4]={1,0,2,1};
struct State{A3 n{},f{},r{};A4 d{},u{};int mask=0;};
int m,ell,cutoff,max_depth=0;A3 total;std::uint64_t nodes=0;std::vector<int> path,answer;bool center_late[360][360];
void late_center_table(){
 int A=total[0],C=total[2];
 for(int a=A;a>=1;--a)for(int c=C;c>=1;--c){
  int x=A-a,z=C-c,charge=std::max(std::max(a-2,0)*z+std::max(c-2,0)*x,x&&z?x+z-1:0);
  bool ok=(a-3)*(c-3)-13+charge<=0;
  if(a<A)ok=ok||center_late[a+1][c];if(c<C)ok=ok||center_late[a][c+1];center_late[a][c]=ok;
 }
}
bool gap(int p,int q){if(p>q)std::swap(p,q);int d=q-p-1;return d<1||2*d*m<=2*p*p+4*p*d+d*(d-1);}
bool shape(A3 n){
 for(int i=0;i<3;i++)if(n[i]>total[i])return false;
 if(n[0]>=2&&n[1]>=2||n[1]>=2&&n[2]>=2||n[1]>=3||n[0]>=3&&n[2]>=3)return false;
 for(int i:{0,2})if(n[i]>=3){int N=n[i],O=total[2-i],B=total[1];
  if(n[1]||(N-2)*(2*ell+N-1)>2*ell+total[i]-2)return false;
  if(O*(2*m-2*B-O+1)<(B-1)*(2*m-B+2))return false;
 }
 return true;
}
bool any_shape(){
 for(int x=0;x<=std::min(total[0],ell);x++)for(int y=0;y<=std::min(total[1],ell-x);y++)if(shape({x,y,ell-x-y}))return true;
 return false;
}
bool chronological(const State&s,int k){
 A3 L{},U{},r=s.r;
 for(int i=0;i<3;i++){int q=total[i]-s.n[i];L[i]=s.f[i]+q*(2*k+q+1)/2;U[i]=s.f[i]+q*(2*m-q+1)/2;if(!r[i])r[i]=m-total[i]+1;}
 int lo=std::max({L[1],L[0]-r[0],L[2]-r[2]});int hi=std::min({U[1],U[0]+r[1],U[2]+r[1]});
 if(lo>hi)return false;int T=m*(m+1)/2;
 auto upper=[&](int b){return b+std::min(U[0],b+r[0])+std::min(U[2],b+r[2]);};
 if(upper(hi)<T)return false;
 while(lo<hi){int mid=(lo+hi)/2;if(upper(mid)>=T)hi=mid;else lo=mid+1;}
 return lo+std::max(L[0],lo-r[1])+std::max(L[2],lo-r[1])<=T;
}
bool bounds(const State&s,int k){
 if(s.mask==5&&!center_late[s.n[0]][s.n[2]])return false;
 if((s.mask&3)==3&&s.d[0]+s.d[1]>0)return false;
 if((s.mask&6)==6&&s.d[2]+s.d[3]>0)return false;
 for(int z=0;z<4;z++){
  int a=total[I[z]]-s.n[I[z]],b=total[J[z]]-s.n[J[z]],q=m-k-a-b;
  int low=s.d[z]-a*(2*m-a+1)/2;
  if(s.mask&(1<<J[z]))low+=q*s.u[z]+b*(2*(k+q)+b+1)/2;
  else if(b)low+=(b-1)*(2*(k+q)+b+2)/2;
  else continue;
  if(low>0)return false;
 }
 if(s.mask==7){
  int A=total[0]-s.n[0],C=total[2]-s.n[2],R=s.u[0]+s.u[1],S=s.u[2]+s.u[3];
  if(s.d[0]+s.d[1]+C*R>0||s.d[2]+s.d[3]+A*S>0)return false;
  int charge=std::max(A*S+C*R,A&&C?A+C-1:0);
  if(s.d[0]+s.d[1]+s.d[2]+s.d[3]+charge>0)return false;
 }
 return true;
}
bool dfs(const State&s,int k,int heavy=-1,int terminalN=0,int middleA=0,int middleE=0){
 ++nodes;max_depth=std::max(max_depth,k);if(!bounds(s,k))return false;
 if(k==ell){if(!shape(s.n)||!chronological(s,k))return false;for(int i:{0,2})if(s.n[i]>=3){heavy=i;terminalN=s.n[i];}}
 if(k==cutoff){if(!chronological(s,k))return false;answer=path;return true;}
 for(int t=0;t<3;t++)if(s.n[t]<total[t]){
  State v=s;v.n[t]++;v.f[t]+=k+1;if(!v.r[t])v.r[t]=k+1;v.mask|=1<<t;
  int a=middleA,e=middleE;
  if(heavy>=0){int other=2-heavy;
   if(t==other&&(s.mask&2))continue;
   if(!(s.mask&2)){
    if(t==heavy)++a;
    if(t==other)e+=a;
    if(t==1){int q=total[other]-(ell-terminalN);
      if(v.n[other]!=total[other]||a<1||e>a-1||(terminalN-2)*q+e>2*ell+2-terminalN+a)continue;
    }
   }
  }
  for(int z=0;z<4;z++){
   if(t==I[z]){v.d[z]-=k+1;v.u[z]=std::max(0,s.u[z]-1);}
   else if(t==J[z]){if(s.mask&(1<<t)){v.d[z]+=k+1;v.u[z]++;}}
   else v.d[z]+=s.u[z];
  }
  path.push_back(t);if(dfs(v,k+1,heavy,terminalN,a,e))return true;path.pop_back();
 }
 return false;
}
int main(int argc,char**argv){int K=argc>1?std::atoi(argv[1]):22;int maxm=argc>2?std::atoi(argv[2]):356;std::uint64_t profiles=0,shape_profiles=0;int maximum=0;
 if(K<1||maxm<21||maxm>356){std::cerr<<"Require K>=1 and21<=maximum length<=356\n";return 2;}
 for(m=21;m<=maxm;m++){
  int survivors=0;
  for(int A=1;A<m-1;A++)for(int C=A;A+C<m;C++){
   int B=m-A-C;total={A,B,C};ell=A/3+1;cutoff=std::min(m,std::max(K,ell));
   if(!gap(A,B)||!gap(B,C))continue;
   if(3*(A+B)*(A+B+1)>2*m*(m+1)+6*m||3*(B+C)*(B+C+1)>2*m*(m+1)+6*m)continue;
   ++profiles;if(!any_shape())continue;++shape_profiles;late_center_table();path.clear();answer.clear();State s;
   if(dfs(s,0)){++survivors;maximum=m;std::cout<<"SURVIVE "<<m<<" "<<A<<","<<B<<","<<C<<" rev=";for(int a:answer)std::cout<<a+1;std::cout<<"\n";}
  }
  std::cout<<"LAYER "<<m<<" survivors "<<survivors<<" cumulative_nodes "<<nodes<<"\n"<<std::flush;
 }
 std::cout<<"MAX "<<maximum<<" K "<<K<<" profiles "<<profiles<<" shape_profiles "<<shape_profiles<<" nodes "<<nodes<<" max_depth "<<max_depth<<"\n";
 return maximum?1:0;
}

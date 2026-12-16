#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int p=17;
int md(int x){x%=p;return x<0?x+p:x;}
int inv(int x){assert(x);for(int y=1;y<p;y++)if(x*y%p==1)return y;abort();}
int pw(int x,int n){int r=1;while(n--)r=r*x%p;return r;}
using Mask=uint32_t;
struct Profile {int a0,a1,a2,a4; array<int,17> res; vector<array<int,17>> lifts;};
vector<Profile> prof[17];
int vx(int i){return i==17?0:1;}int vy(int i){return i==17?1:i;}
int dir(int x,int y){return x?md(y*inv(x)):17;}
void lift(Profile& r,int k,int n,int neg,array<int,17>& v){
 if(n<0||neg>8||n>17-k)return;
 if(k==17){if(n==0)r.lifts.push_back(v);return;}
 v[k]=r.res[k];lift(r,k+1,n,neg,v);
 if(r.res[k]>=9&&n>0){v[k]=r.res[k]-17;lift(r,k+1,n-1,neg+17-r.res[k],v);v[k]=r.res[k];}
}
vector<Mask> orbits(){
 vector<array<int,18>> G;
 for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){
  if(md(a*d-b*c)==0)continue;int first=a?a:b?b:c?c:d;if(first!=1)continue;
  array<int,18> perm;for(int j=0;j<18;j++)perm[j]=dir(md(a*vx(j)+b*vy(j)),md(c*vx(j)+d*vy(j)));G.push_back(perm);
 }
 assert(G.size()==4896);vector<char> seen(1<<18);vector<Mask> reps;
 for(Mask m=0;m<(1<<18);m++)if(__builtin_popcount(m)==6&&!seen[m]){
  reps.push_back(m);for(auto&g:G){Mask r=0;for(int j=0;j<18;j++)if(m>>j&1)r|=1u<<g[j];seen[r]=1;}
 }
 return reps;
}
array<int,6> null4(array<int,6> const&dirs){
 int a[5][6];for(int j=0;j<6;j++)for(int k=0;k<5;k++)a[k][j]=pw(vx(dirs[j]),4-k)*pw(vy(dirs[j]),k)%17;
 for(int i=0;i<5;i++){int j=i;while(j<5&&!a[j][i])++j;assert(j<5);for(int k=0;k<6;k++)swap(a[i][k],a[j][k]);int z=inv(a[i][i]);for(int k=i;k<6;k++)a[i][k]=a[i][k]*z%17;for(int j=0;j<5;j++)if(j!=i){int u=a[j][i];for(int k=i;k<6;k++)a[j][k]=md(a[j][k]-u*a[i][k]);}}
 array<int,6> A;for(int i=0;i<5;i++)A[i]=md(-a[i][5]);A[5]=1;for(int v:A)assert(v);return A;
}
struct Search{
 array<int,6> dirs,A; int eval[6][289];const Profile* sel[6];const array<int,17>* ls[6];uint64_t partial[7]{},poly=0,liftleaves=0,solutions=0;int accum[289]{};
 void lifts(int j){
  if(j==6){++liftleaves;int neg=0,pos=0;for(int z=0;z<289;z++){int n=accum[z]-10;assert(n%17==0);int f=n/17;if(f>1||f<-1)return;if(f<0){if(++neg>8)return;}else pos+=f;}assert(pos-neg==34);++solutions;if(solutions<=3){cout<<"SOLUTION dirs";for(int d:dirs)cout<<' '<<d;cout<<" neg "<<neg<<'\n';for(int i=0;i<6;i++){cout<<"coeff "<<sel[i]->a0<<' '<<sel[i]->a1<<' '<<sel[i]->a2<<" 0 "<<sel[i]->a4<<" counts";for(int c:*ls[i])cout<<' '<<c;cout<<'\n';}for(int z=0;z<289;z++)if(accum[z]!=10)cout<<z/17<<','<<z%17<<':'<<(accum[z]-10)/17<<' ';cout<<'\n';}return;}
  for(auto&v:sel[j]->lifts){ls[j]=&v;for(int z=0;z<289;z++)accum[z]+=v[eval[j][z]];lifts(j+1);for(int z=0;z<289;z++)accum[z]-=v[eval[j][z]];}
 }
 void dfs(int j,array<int,6> s){
  ++partial[j];if(j==6){if(s!=array<int,6>{10,0,0,0,0,0})return;++poly;lifts(0);return;}
  int x=vx(dirs[j]),y=vy(dirs[j]);
  for(auto&r:prof[A[j]]){
   auto n=s;n[0]=md(n[0]+r.a0);n[1]=md(n[1]+r.a1*x);n[2]=md(n[2]+r.a1*y);n[3]=md(n[3]+r.a2*x*x);n[4]=md(n[4]+r.a2*x*y);n[5]=md(n[5]+r.a2*y*y);sel[j]=&r;dfs(j+1,n);
  }
 }
 void run(){for(int j=0;j<6;j++)for(int z=0;z<289;z++)eval[j][z]=md(vx(dirs[j])*(z/17)+vy(dirs[j])*(z%17));auto a=null4(dirs);for(int l=1;l<17;l++){for(int j=0;j<6;j++)A[j]=a[j]*l%17;dfs(0,{});}}
};
int main(){
 for(int a4=1;a4<17;a4++)for(int a2=0;a2<17;a2++)for(int a1=0;a1<17;a1++)for(int a0=0;a0<17;a0++){
  Profile r{a0,a1,a2,a4,{},{}};int sum=0;for(int x=0;x<17;x++){r.res[x]=md(a0+a1*x+a2*pw(x,2)+a4*pw(x,4));sum+=r.res[x];}assert((sum-34)%17==0);int n=(sum-34)/17;int cost=0,m=n;vector<int> costs;for(int z:r.res)if(z>=9)costs.push_back(17-z);sort(costs.begin(),costs.end());if(n<0||n>int(costs.size()))continue;for(int i=0;i<n;i++)cost+=costs[i];if(cost>8)continue;array<int,17> tmp;lift(r,0,n,0,tmp);if(!r.lifts.empty())prof[a4].push_back(move(r));
 }
 for(int i=1;i<17;i++){int n=0;for(auto&r:prof[i])n+=r.lifts.size();cout<<"lead "<<i<<" profiles "<<prof[i].size()<<" lifts "<<n<<'\n';}
 auto reps=orbits();cout<<"orbits "<<reps.size()<<'\n';uint64_t sp=0,sl=0,ss=0;
 for(Mask m:reps){Search s;int k=0;for(int j=0;j<18;j++)if(m>>j&1)s.dirs[k++]=j;assert(k==6);s.run();sp+=s.poly;sl+=s.liftleaves;ss+=s.solutions;cout<<"mask "<<m<<" poly "<<s.poly<<" liftleaves "<<s.liftleaves<<" solutions "<<s.solutions<<" nodes";for(auto n:s.partial)cout<<' '<<n;cout<<endl;}
 cout<<"TOTAL poly "<<sp<<" lifts "<<sl<<" solutions "<<ss<<endl;
 assert(reps.size()==10 && sp==156 && sl==156 && ss==0);
}

#include <iostream>
#include <vector>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using Z=boost::multiprecision::cpp_int;
constexpr int R=16;
int inv(int a,int p){for(int i=1;i<p;++i)if(a*i%p==1)return i;abort();}
bool modzero(int a,int b,int c,int p,int z){int ps[3]={(a+b+c)%p,(a+b*z+c*z*z)%p,(a+b*z*z+c*z)%p};int e[R+1]={1};static int iv[200][R+1]={};if(!iv[p][1])for(int j=1;j<=R;j++)iv[p][j]=inv(j,p);for(int k=1;k<=R;k++){int u=0;for(int j=1;j<=k;j++)u+=(j%2?1:-1)*ps[j%3]*e[k-j];e[k]=((u%p+p)%p)*iv[p][k]%p;}return !e[R];}
bool exact(int a,int b,int c){array<Z,2> ps[3]={{{a+b+c,0}},{{a-c,b-c}},{{a-b,c-b}}};array<Z,2> e[R+1];e[0]={1,0};for(int k=1;k<=R;k++){Z x=0,y=0;for(int j=1;j<=k;j++){auto u=ps[j%3],v=e[k-j];Z xx=u[0]*v[0]-u[1]*v[1], yy=u[0]*v[1]+u[1]*v[0]-u[1]*v[1];if(j%2){x+=xx;y+=yy;}else{x-=xx;y-=yy;}}if(x%k!=0||y%k!=0)abort();e[k]={x/k,y/k};}return e[R][0]==0&&e[R][1]==0;}
int main(){for(int p:{19,31})for(int d=2;d*d<=p;d++)if(p%d==0)abort();for(auto pz:{pair<int,int>{19,7},{19,11},{31,5},{31,25}}){auto [p,z]=pz;if(p<=R||z==1||z*z*z%p!=1)abort();}int m;long long total=0,passed=0,zeros=0;while(cin>>m){long long mz=0;for(int a=0;a<=m/3;a++)for(int b=a;b<=(m-a)/2;b++){int c=m-a-b;total++;if(!modzero(a,b,c,19,7)||!modzero(a,b,c,19,11)||!modzero(a,b,c,31,5)||!modzero(a,b,c,31,25))continue;passed++;if(exact(a,b,c)){cout<<m<<" "<<a<<" "<<b<<" "<<c<<"\n";mz++;zeros++;}}cerr<<m<<":"<<mz<<" ";}cerr<<"\n"<<total<<" candidates, "<<passed<<" exact tests, "<<zeros<<" zeros\n";}

#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=14,P=7,M=98,INF=10000;
using Vec=array<int,Q>;
int F(int m){return 1+(m+1)*(m+1)/4;}
Vec n{};long long nodes=0,leaves=0,ori=0,neg=0,paid=0,allfull=0,proper=0;long long bym[20]{},bymbad[20]{};
vector<Vec> bad;
// Unit orbit normalization followed by independently reorienting each opposite label pair.
bool canon(){for(int a:{3,5,9,11}){for(int j=1;j<Q;j++){int t=n[j*a%Q];if(j!=7){int b=n[(Q-j)*a%Q];t=(j<7?max(t,b):min(t,b));}if(t<n[j])return false;if(t>n[j])break;}}return true;}
void eval(int m,int H){leaves++;bym[m]++;
 int ae=n[0];for(int j=2;j<Q;j+=2)ae+=n[j];
 if(2*F(ae)>=F(m)||7*F(n[0]+n[7])>=F(m)||14*F(n[0])>=F(m))return;
 if(!canon())return;
 ori++;
 Vec E{},B;E.fill(INF);E[0]=0;
 for(int j=1;j<Q;j++)if(n[j]){B.fill(INF);int x=n[j];for(int r=0;r<Q;r++)if(E[r]<INF)for(int k=0;k<=x;k++)B[(r+j*k)%Q]=min(B[(r+j*k)%Q],E[r]+x*x/4-k*(x-k));E=B;}
 if(*max_element(E.begin(),E.end())==INF){proper++;return;}
 int s=0;for(int e:E)s+=min(P,H-e);
 if(s==M){allfull++;return;}if(s>=F(m)){paid++;return;}
 neg++;bymbad[m]++;bad.push_back(n);
}
void rec(int j,int m,int H){nodes++;
 if(j==7){if(m>=13&&m<=19)eval(m,H);return;}
 int a=j,b=Q-j;for(int x=0;x<=min(7,19-m);x++)for(int y=0;y<=min(x,19-m-x);y++){n[a]=x;n[b]=y;rec(j+1,m+x+y,H+x*x/4+y*y/4);}
}
int main(){for(int a=0;a<=3;a++)for(int b=0;b<=6;b++){n[0]=a;n[7]=b;rec(1,a+b,1+(a+1)*(a+1)/4+b*b/4);}cerr<<"nodes="<<nodes<<" leaves="<<leaves<<" canon="<<ori<<" full="<<allfull<<" paid="<<paid<<" proper="<<proper<<" residual="<<neg<<"\n";for(int m=13;m<=19;m++)cerr<<m<<" "<<bym[m]<<" "<<bymbad[m]<<"\n";for(auto a:bad){for(int i=0;i<Q;i++)cout<<a[i]<<(i+1==Q?'\n':' ');}}

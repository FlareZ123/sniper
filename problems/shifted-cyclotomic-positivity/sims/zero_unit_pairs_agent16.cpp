#include <algorithm>
#include <array>
#include <chrono>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
using namespace std;
using ll=long long;
bool reg(array<int,5>w,array<int,5>t){
 int gg[32]={};
 for(int s=1;s<32;s++){
  int low=__builtin_ctz((unsigned)s); int prev=s&(s-1); gg[s]=gcd(gg[prev],w[low]);
  if(gg[s]==1 || (prev&&gg[s]==gg[prev])) continue;
  int den=0,num=0;
  for(int z:w) den+=(z%gg[s]==0);
  for(int z:t) num+=(z%gg[s]==0);
  if(num<den) return false;
 }
 return true;
}
int mask(int w,array<int,5>t){int m=0;for(int z=1;z<5;z++) if(t[z]%w==0)m|=1<<(z-1);return m;}
bool match3(int m0,int m1,int m2){for(int i=0;i<4;i++)if(m0>>i&1)for(int j=0;j<4;j++)if(j!=i&&(m1>>j&1))if(m2&~((1<<i)|(1<<j)))return true;return false;}
ll mincoef(array<int,5>w,int C){int degree=5*C-2*accumulate(w.begin(),w.end(),0);int H=degree/2;vector<ll> p(H+1);p[0]=1;for(int v:w)for(int i=v;i<=H;i++)p[i]+=p[i-v];for(int v:w)for(int i=H;i>=C-v;i--)p[i]-=p[i-(C-v)];return *min_element(p.begin(),p.end());}
int main(int argc,char**argv){int maxC=argc>1?atoi(argv[1]):1000;if(maxC>2000||maxC<1)return 2;vector<vector<int>> divs(maxC+1);for(int d=2;d<=maxC;d++)for(int i=d;i<=maxC;i+=d)divs[i].push_back(d);
 ll normal=0,eligible=0,regular=0,unmatched=0,neg=0,covered=0;map<int,ll> remaining;map<array<int,3>,pair<ll,array<int,6>>> patterns;vector<int> seen(maxC+1);int stamp=0;
 for(int g=2;g<=maxC/12;g++)for(int A=3;g*A*A<maxC;A++)for(int B=A+1;g*A*B<maxC;B++)if(gcd(A,B)==1){int a=g*A,b=g*B,L=g*A*B;if(2*(a+b)>=L)continue;
 for(int c=2;c<=min(maxC-L,L-2*(a+b)-1);c++)if(gcd(c,g)==1){int C=L+c,D=C-a,E=C-b;for(int x=1;2*(x*a+b)+c<L;x++)for(int y=1;2*(x*a+y*b)+c<L;y++){
 int h=c+x*a+y*b,N=C-h;normal++;
 int cm=(N%c==0?1:0)|(D%c==0?2:0)|(E%c==0?4:0);int hm=(N%h==0?1:0)|(D%h==0?2:0)|(E%h==0?4:0);
 bool cL=L%c==0,hL=L%h==0;
 ++stamp;
 for(int T:{L,N,D,E,C})for(int d:divs[T]){
  if(seen[d]==stamp)continue;seen[d]=stamp;if(2*d>=C||gcd(d,g)>1)continue;
  int Z=C-d,mc=cm|(Z%c==0?8:0),mh=hm|(Z%h==0?8:0);if((!mc&&!cL)||(!mh&&!hL))continue;
  array<int,5>w={a,b,c,h,d},t={L,N,D,E,Z};int md=mask(d,t);if(!md&&L%d!=0)continue;eligible++;
  if(!reg(w,t))continue;regular++;
  if(match3(mc,mh,md))continue;unmatched++;
  auto key=array<int,3>{mc,mh,md};auto &p=patterns[key];p.first++;if(p.second[0]==0||C<p.second[0])p.second={C,a,b,c,h,d};
  int s=gcd(h,d); bool reg2=(N%h==0||Z%h==0)&&(N%d==0||Z%d==0)&&N%s==0&&Z%s==0;
  bool distinct2=mh&&md&&__builtin_popcount((unsigned)(mh|md))>=2;
  if(cL&&(distinct2||(md&8)||reg2))covered++;else remaining[(cL?4:0)|(L%d==0?2:0)|(distinct2?1:0)]++;
  if(mincoef(w,C)<0){neg++;cerr<<"NEG "<<C<<" "<<a<<" "<<b<<" "<<c<<" "<<h<<" "<<d<<"\n";return 1;}
 }
 }}}
 cerr<<"C="<<maxC<<" normal="<<normal<<" eligible="<<eligible<<" regular="<<regular<<" unmatched="<<unmatched<<" negative="<<neg<<" patterns="<<patterns.size()<<"\n";
 cerr<<"cL-covered="<<covered<<" remaining classes=";for(auto [k,v]:remaining)cerr<<k<<":"<<v<<",";cerr<<"\n";
 for(auto [k,v]:patterns){cout<<k[0]<<","<<k[1]<<","<<k[2]<<" count="<<v.first<<" first=";for(int t:v.second)cout<<t<<",";cout<<"\n";}
}

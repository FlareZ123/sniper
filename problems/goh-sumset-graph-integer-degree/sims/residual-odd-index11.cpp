#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <array>
#include <vector>
using namespace std;
using U=uint32_t;
int q; U full;
U rot(U x,int n){return ((x<<n)|(x>>(q-n)))&full;}
int pc(U x){return __builtin_popcount(x);} int bit(U x){return __builtin_ctz(x);}
vector<int> units,periods,inv; vector<vector<U>> mul;
U transform(U x,int d){U y=0;while(x){int i=bit(x);x&=x-1;y|=mul[d][i];}return y;}
bool canon(U b,bool prime){if(prime&&pc(b)>1&&!(b&2))return false;for(U xs=b;xs;xs&=xs-1){int x=bit(xs);U shift=rot(b,(q-x)%q);if(prime){if(pc(b)==1)continue;for(int d:units)if((shift&(1u<<d))&&transform(shift,inv[d])<b)return false;}else for(int d:units)if(transform(shift,d)<b)return false;}return true;}
struct Line{int b,s,t,e;U B,C;};
bool ge(int a,int b,int c,int d){return (long long)a*d>=(long long)c*b;}
bool dominates(const Line&a,const Line&b){return ge(a.b*a.t,a.s,b.b*b.t,b.s)&&ge(a.b*(a.t-a.e),a.s,b.b*(b.t-b.e),b.s);}
vector<Line> lines;
void insert(Line a){for(auto &b:lines)if(dominates(b,a))return;lines.erase(remove_if(lines.begin(),lines.end(),[&](const Line&b){return dominates(a,b);}),lines.end());lines.push_back(a);}
void run(int n){assert(n>=3&&n<31);q=n;full=(1u<<q)-1;units.clear();periods.clear();lines.clear();mul.assign(q,vector<U>(q));inv.assign(q,0);for(int d=1;d<q;d++)if(gcd(d,q)==1){units.push_back(d);for(int i=0;i<q;i++){mul[d][i]=1u<<((d*i)%q);if((d*i)%q==1)inv[d]=i;}}for(int p=2;p<=q;p++)if(q%p==0){bool isp=true;for(int d=2;d*d<=p;d++)if(p%d==0)isp=false;if(isp)periods.push_back(q/p);}bool prime=(int)units.size()==q-1;unsigned long long nb=0,nc=0,positive=0;
for(U B=1;B<=full;B+=2){int b=pc(B);if(2*b>=q||!canon(B,prime))continue;nb++;U BB=0;for(U x=B;x;x&=x-1)BB|=rot(B,bit(x));if(BB==full)continue;U avail=full^B;for(U C=avail;C;C=(C-1)&avail){int c=pc(C);if(2*b+c-1>=q)continue;nc++;U S=BB;for(U x=B;x;x&=x-1){S|=rot(C,bit(x));if(S==full)break;}if(S==full)continue;bool aper=true;for(int p:periods)if(rot(S,p)==S){aper=false;break;}if(!aper)continue;int s=pc(S),t=c,e=0;
 for(U x=C;x;x&=x-1){int i=bit(x),v=c-pc(C&rot(S,(q-i)%q)),self=!(S&(1u<<((2*i)%q)));if(v<t){t=v;e=self;}else if(v==t)e=max(e,self);if(t==0)break;}if(t<=0)continue;positive++;insert({b,s,t,e,B,C});}}
printf("q=%d canonicalB=%llu checkedC=%llu positive=%llu nondominated=%zu\n",q,nb,nc,positive,lines.size());for(auto a:lines)printf(" b=%d s=%d t=%d eps=%d Bmask=%u Cmask=%u slope=%d/%d value1=%d/%d\n",a.b,a.s,a.t,a.e,a.B,a.C,a.b*a.t,a.s,a.b*(a.t-a.e),a.s);fflush(stdout);}
void scalar(){
 using P=array<int,6>; vector<P> actual;
 unsigned long long count=0;
 for(int q=3;q<500;q++){
  if(q%3==0||q%5==0||q%7==0||q%4==0)continue;
  vector<int> div;for(int j=1;j<=q;j++)if(q%j==0)div.push_back(j);
  for(int c=1;c<=q-2;c++){
   int L=q;for(int j:div)L=min(L,(2*((c+j-1)/j)-1)*j);
   for(int b=1;2*b+c-1<q;b++){
    ++count;int s=2*b+c-1,u=q-s,t=min(c,u);
    if(L>u)t=min(t,c-1);
    if(L>1)t=min(t,(u+c*(c-1)/(L-1))/2);
    if(64*b*t>=5*s*q)actual.push_back({q,b,c,s,t,L});
   }
  }
 }
 const vector<P> expected={{11,2,3,6,3,5},{13,3,3,8,3,5},
                           {17,3,4,9,4,7},{19,3,5,10,5,9}};
 assert(actual==expected);assert(count==3586364);
 printf("scalar profiles=%llu survivors=%zu\n",count,actual.size());
}
int main(int argc,char**argv){scalar();if(argc==1){for(int n:{11,13,17,19,22,23})run(n);}else for(int i=1;i<argc;i++)run(atoi(argv[i]));}

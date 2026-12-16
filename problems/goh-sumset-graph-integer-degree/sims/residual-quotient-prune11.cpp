#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
int q; U full;
U rot(U x,int n){return ((x<<n)|(x>>(q-n)))&full;}
int pc(U x){return __builtin_popcountll(x);} int bit(U x){return __builtin_ctzll(x);}
vector<int> units,periods,inv,divs; vector<vector<U>> mul;
U transform(U x,int d){U y=0;while(x){int i=bit(x);x&=x-1;y|=mul[d][i];}return y;}
bool canon(U b,bool prime){if(prime&&pc(b)>1&&!(b&2))return false;for(U xs=b;xs;xs&=xs-1){int x=bit(xs);U shift=rot(b,(q-x)%q);if(prime){if(pc(b)==1)continue;for(int d:units)if((shift&(1ull<<d))&&transform(shift,inv[d])<b)return false;}else for(int d:units)if(transform(shift,d)<b)return false;}return true;}
struct Line{int b,s,t,e;U B,C;};
bool ge(int a,int b,int c,int d){return (long long)a*d>=(long long)c*b;}
bool dominates(const Line&a,const Line&b){return ge(a.b*a.t,a.s,b.b*b.t,b.s)&&ge(a.b*(a.t-a.e),a.s,b.b*(b.t-b.e),b.s);}
vector<Line> lines;
void insert(Line a){for(auto &b:lines)if(dominates(b,a))return;lines.erase(remove_if(lines.begin(),lines.end(),[&](const Line&b){return dominates(a,b);}),lines.end());lines.push_back(a);}
int L[64],maxS[64][64],maxB[64]; U B,shiftB[64];int b,c,s0; bool prime;
unsigned long long bn,bc,cn,leaf,pruned;
bool aper(U S){for(int p:periods)if(rot(S,p)==S)return false;return true;}
void eval(U B,U C,U S){if(S==full||!aper(S))return;int b=pc(B),c=pc(C),s=pc(S),t=c,e=0;for(U x=C;x;x&=x-1){int i=bit(x),v=c-pc(C&rot(S,(q-i)%q)),self=!(S&(1ull<<((2*i)%q)));if(v<t){t=v;e=self;}else if(v==t)e=max(e,self);if(t==0)return;}if(t>0)insert({b,s,t,e,B,C});}
void eval(U B,U C){U S=0;for(U x=B;x;x&=x-1)S|=rot(B|C,bit(x));eval(B,C,S);}
// Sound bound for all integer h: separately dominate value at h=1,
// and value at h=2 together with asymptotic slope.
bool covered(int b,int c,int s,int t){if(t<=0)return true;int v1=b*min(t,c-1),v2=b*min(2*t,2*c-1),slope=b*t;bool one=false,tail=false;for(auto a:lines){if(ge(a.b*(a.t-a.e),a.s,v1,s))one=true;if(ge(a.b*(2*a.t-a.e),a.s,v2,s)&&ge(a.b*a.t,a.s,slope,s))tail=true;}return one&&tail;}
int tup(int c,int s){int u=q-s,t=min(c,u);if(L[c]>u)t=min(t,c-1);if(L[c]>1)t=min(t,(u+c*(c-1)/(L[c]-1))/2);return t;}
void recC(U avail,U C,U S,int k){++cn;int s=max(s0,pc(S));if(s>maxS[b][c])return;int t=tup(c,s);for(U x=C;x;x&=x-1)t=min(t,c-pc(C&rot(S,(q-bit(x))%q)));if(covered(b,c,s,t)){++pruned;return;}if(k==0){++leaf;eval(B,C,S);return;}while(pc(avail)>=k){int x=bit(avail);avail&=avail-1;U next=S|shiftB[x];if(pc(next)<=maxS[b][c])recC(avail,C|(1ull<<x),next,k-1);}}
void recB(U avail,U D,U S,int k){++bn;if(pc(S)>maxB[b])return;if(k==0){if(!canon(D,prime))return;B=D;++bc;for(int x=0;x<q;x++)shiftB[x]=rot(B,x);for(c=1;2*b+c-1<q;c++){s0=2*b+c-1;if(maxS[b][c]<max(s0,pc(S)))continue;recC(full^B,0,S,c);}return;}while(pc(avail)>=k){int x=bit(avail);avail&=avail-1;U next=S|rot(D,x)|(1ull<<((2*x)%q));if(pc(next)<=maxB[b])recB(avail,D|(1ull<<x),next,k-1);}}
void run(int n){assert(n>=3&&n<64);q=n;full=(1ull<<q)-1;units.clear();periods.clear();divs.clear();lines.clear();mul.assign(q,vector<U>(q));inv.assign(q,0);for(int d=1;d<q;d++)if(gcd(d,q)==1){units.push_back(d);for(int i=0;i<q;i++){mul[d][i]=1ull<<((d*i)%q);if((d*i)%q==1)inv[d]=i;}}for(int p=2;p<=q;p++)if(q%p==0){bool isp=true;for(int d=2;d*d<=p;d++)if(p%d==0)isp=false;if(isp)periods.push_back(q/p);}for(int j=1;j<=q;j++)if(q%j==0)divs.push_back(j);prime=(int)units.size()==q-1;
// Seed genuine lines from interval pairs; this never assumes their optimality.
for(int b=1;2*b<q;b++)for(int c=1;2*b+c-1<q;c++)for(int a=b;a+c<=q;a++)eval((1ull<<b)-1,((1ull<<c)-1)<<a);
for(auto a:lines)printf("seed b=%d s=%d t=%d eps=%d B=%llu C=%llu\n",a.b,a.s,a.t,a.e,(unsigned long long)a.B,(unsigned long long)a.C);
for(int c=1;c<q;c++){L[c]=q;for(int j:divs)L[c]=min(L[c],(2*((c+j-1)/j)-1)*j);}for(b=1;2*b<q;b++){maxB[b]=0;for(c=1;2*b+c-1<q;c++){maxS[b][c]=0;for(int s=2*b+c-1;s<q;s++)if(!covered(b,c,s,tup(c,s)))maxS[b][c]=s;maxB[b]=max(maxB[b],maxS[b][c]);}}
bn=bc=cn=leaf=pruned=0;for(b=1;2*b<q;b++){if(!maxB[b])continue;U D=prime&&b>=2?3:1,S=prime&&b>=2?7:1;recB(full^D,D,S,b-pc(D));printf("q=%d b=%d maxS=%d bn=%llu bc=%llu cn=%llu leaf=%llu pruned=%llu\n",q,b,maxB[b],bn,bc,cn,leaf,pruned);fflush(stdout);}printf("q=%d done\n",q);for(auto a:lines)printf(" b=%d s=%d t=%d eps=%d B=%llu C=%llu slope=%d/%d value1=%d/%d\n",a.b,a.s,a.t,a.e,(unsigned long long)a.B,(unsigned long long)a.C,a.b*a.t,a.s,a.b*(a.t-a.e),a.s);fflush(stdout);}
int main(int argc,char**argv){for(int i=1;i<argc;i++)run(atoi(argv[i]));}

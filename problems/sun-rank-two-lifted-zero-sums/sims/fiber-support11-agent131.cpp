#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstring>
#include <map>
#include <set>
using namespace std;
constexpr int P=11,H=P-1;
using A=array<int,P>;
int ix(int a,int b,int k){return (a*(H+1)+b)*(H+1)+k;}
constexpr int STATES=(H+1)*(H+1)*(H+1);
bool greedy(A c){int K=0;for(int side=0;side<2;side++){int need=H;while(need){int j=max_element(c.begin(),c.end())-c.begin();if(c[j]<2)return false;int u=min(c[j],need+1);c[j]-=u;need-=u-1;if(++K>=H)return false;}}int z=H-K,cap=0;for(int j=1;j<P;j++)cap+=min(c[j],z);return cap>=H;}
bool exact(A c){if(greedy(c))return true;
 int sum=0;for(int x:c)sum+=x;
 for(int z=H-2;z>=1;--z){int maxK=min(H-z,sum-3*H);if(maxK<2)continue;
  int8_t old[STATES],next[STATES];memset(old,-1,sizeof old);old[ix(0,0,0)]=0;
  for(int j=0;j<P;j++){
   if(!c[j])continue;
   memset(next,-1,sizeof next);
   struct Opt{int a,b,k,q;};vector<Opt> opts;
   for(int a=0;a<=c[j];a++)if(a!=1)for(int b=0;b<=c[j]-a;b++)if(b!=1){int ea=max(0,a-1),eb=max(0,b-1);if(ea>H||eb>H)continue;opts.push_back({ea,eb,(a>0)+(b>0),j?min(z,c[j]-a-b):0});}
   for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=maxK;k++){
    int v=old[ix(a,b,k)];if(v<0)continue;
    for(auto o:opts)if(a+o.a<=H&&b+o.b<=H&&k+o.k<=maxK){int w=min(H,v+o.q);int id=ix(a+o.a,b+o.b,k+o.k);next[id]=max<int>(next[id],w);}
   }
   memcpy(old,next,sizeof old);
  }
  for(int k=2;k<=maxK;k++)if(old[ix(H,H,k)]>=H)return true;
 }
 return false;
}
bool exchange(A c){
 int hist[P+1]={};for(int j=1;j<P;j++)hist[c[j]]++;
 for(int z=H-2;z>=0;--z){int maxK=H-z;
  int8_t old[STATES],next[STATES];memset(old,-1,sizeof old);
  for(int a=0;a<=c[0];a++)if(a!=1)for(int b=0;b<=c[0]-a;b++)if(b!=1){old[ix(max(0,a-1),max(0,b-1),(a>0)+(b>0))]=0;}
  for(int n=1;n<=P;n++)if(hist[n]){
   int s=hist[n];memset(next,-1,sizeof next);
   struct Opt{int a,b,k,q;};vector<Opt> opts;
   for(int t=0;t<=s;t++)for(int a=0;a<=s-t;a++)for(int b=0;b<=s-t-a;b++){
    int r=a+b;if(n==1&&r)continue;
    int q=r*(s-t-r)+t*min(n,z);
    opts.push_back({min(H,a*(n-1)),min(H,b*(n-1)),r,min(H,q)});
   }
   for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=maxK;k++){
    int v=old[ix(a,b,k)];if(v<0)continue;
    for(auto o:opts)if(k+o.k<=maxK){int w=min(H,v+o.q);int id=ix(min(H,a+o.a),min(H,b+o.b),k+o.k);next[id]=max<int>(next[id],w);}
   }
   memcpy(old,next,sizeof old);
  }
  for(int k=2;k<=maxK;k++)if(old[ix(H,H,k)]>=H)return true;
 }
 return false;
}
bool test(A c,bool use_exact){auto f=[&](A x){return use_exact?(exact(x)||exchange(x)):greedy(x);};
 if(c[0]){--c[0];if(f(c))return true;++c[0];}
 set<int> seen;for(int j=0;j<P;j++)if(c[j]>=2&&(j==0||seen.insert(c[j]).second)){c[j]-=2;if(f(c))return true;c[j]+=2;}
 return false;
}
long long hist,ngreedy,nexact;A c;vector<A> bad;
void rec(int j,int n,int hi){if(j==P){if(n==0){++hist;if((c[0]>=5&&c[3]>=10)||c[3]==11)return;if(test(c,false))return;++ngreedy;if(test(c,true))return;++nexact;bad.push_back(c);}return;}
 for(int x=min(hi,n);x>=0&&n-x<=(P-j-1)*x;--x){c[j]=x;rec(j+1,n-x,x);}}
int main(int argc,char**argv){for(int N=argc>1?atoi(argv[1]):40;N>=(argc>2?atoi(argv[2]):40);--N){hist=ngreedy=nexact=0;bad.clear();for(int n0=0;n0<=H;n0++){c[0]=n0;rec(1,N-n0,P);}int maxE=0;map<int,int> maxBy;for(auto a:bad){int E=0;for(int x:a)E+=x*(x-1)/2;maxE=max(maxE,E);maxBy[a[0]]=max(maxBy[a[0]],E);}cout<<N<<" hist "<<hist<<" greedy survivors "<<ngreedy<<" exact survivors "<<nexact<<" maxE "<<maxE<<"\n";for(auto [n,e]:maxBy)cout<<n<<":"<<e<<" ";cout<<"\n";if(bad.size()<=100){for(auto a:bad){for(int x:a)cout<<x<<",";cout<<"\n";}}cout<<flush;}}

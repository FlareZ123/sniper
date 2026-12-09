// Exact finite singleton scan, adapted from finite_even_pair71.cpp (A71).
// Unlike the pair scan, uses only necessary singleton conditions; no pair
// integrality or pair sum filter. Every reported survivor passes all points.
// g++ -O3 -std=c++17 finite_singleton22.cpp -o singleton && ./singleton 510 14 0
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using boost::multiprecision::cpp_int;
using I=cpp_int; using U=uint64_t;
struct Stats {U groups=0, directions=0, profiles=0, integrality=0, sumtest=0, positives=0, nondeg=0, middle=0, parity=0;};
vector<int> divs(int n){vector<int>d;for(int a=1;a*a<=n;++a)if(n%a==0){d.push_back(a);if(a*a!=n)d.push_back(n/a);}sort(d.begin(),d.end());return d;}
int mob(int n){int s=1;for(int p=2;p*p<=n;++p)if(n%p==0){n/=p;s=-s;if(n%p==0)return 0;while(n%p==0)n/=p;}return n>1?-s:s;}
vector<I> binoms(int n,int k){vector<I> a(k+1);a[0]=1;for(int i=1;i<=k;i++)a[i]=a[i-1]*(n-i+1)/i;return a;}
void printvec(const vector<int>&v){for(int a:v)cout<<a<<",";}
void scan_group(const vector<int>&ds,Stats&st,bool all){
 int n=1,q=1;for(int d:ds){n*=d;q*=gcd(d,2);}int E=ds.back(),v=n-2,K=n/2-1,R=ds.size(),h=n/q;
 if(K<6||h<=2)return;
 ++st.groups;
 vector<int>rad(R,1);for(int i=1;i<R;i++)rad[i]=rad[i-1]*ds[i-1];
 vector<vector<int>> coord(n,vector<int>(R));
 for(int x=0;x<n;x++)for(int i=0;i<R;i++)coord[x][i]=(x/rad[i])%ds[i];
 vector<vector<int>> sub(n,vector<int>(n));
 vector<int> H(n,1);
 for(int x=0;x<n;x++){
  for(int i=0;i<R;i++)if(coord[x][i]%gcd(2,ds[i]))H[x]=0;
  for(int y=0;y<n;y++){
   int z=0;for(int i=0;i<R;i++)z+=rad[i]*((coord[x][i]-coord[y][i]+ds[i])%ds[i]);sub[x][y]=z;
  }
 }
 int S=0;for(int i=0;i<R;i++)S+=rad[i]*int((U(n/ds[i])*ds[i]*(ds[i]-1)/2)%ds[i]);
 auto mul=[&](int x,U m){int z=0;for(int i=0;i<R;i++)z+=rad[i]*int((m*coord[x][i])%ds[i]);return z;};
 vector<int> ed=divs(E);int M=ed.size();vector<vector<int>> ram(M,vector<int>(n));
 vector<vector<I>> C(M);
 for(int j=0;j<M;j++){
  int e=ed[j];C[j]=binoms(n/e,K/e);
  for(int d:divs(e)){
   int mu=mob(e/d);if(mu==0)continue;int gd=1;vector<int> g(R);for(int i=0;i<R;i++){g[i]=gcd(d,ds[i]);gd*=g[i];}
   for(int x=0;x<n;x++){bool in=true;for(int i=0;i<R;i++)if(coord[x][i]%g[i]){in=false;break;}if(in)ram[j][x]+=mu*gd;}
  }
 }
 // Unrestricted subset count by character order, then remove zero.
 vector<vector<I>> D0(K+1,vector<I>(n));D0[0][0]=1;
 vector<I> totals=binoms(n-1,K);
 for(int k=1;k<=K;k++){
  auto &row=D0[k];
  for(int j=0;j<M;j++)if(k%ed[j]==0){int e=ed[j];I c=C[j][k/e];if((k+k/e)%2)c=-c;
   for(int x=0;x<n;x++)if(ram[j][x])row[x]+=c*ram[j][x];
  }
  I total=0;for(int x=0;x<n;x++){assert(row[x]%n==0);row[x]=row[x]/n-D0[k-1][x];assert(row[x]>=0);total+=row[x];}
  assert(total==totals[k]);
 }
 // Equal-factor blocks: each vector is carried by an automorphism to
 // (g,0,...,0), g dividing d, with g=d representing zero.
 vector<int> dirs={0};
 for(int i=0;i<R;){int d=ds[i],j=i+1;while(j<R&&ds[j]==d)j++;vector<int> next;
  for(int a:dirs)for(int g:divs(d))next.push_back(a+(g==d?0:g*rad[i]));dirs.swap(next);i=j;
 }
 vector<U> mod(K+1);for(int k=6;k<=K;k++)mod[k]=U(v)/gcd(U(k),U(v));
 vector<I> Utot=binoms(v,K);
 vector<vector<I>> P(K+1,vector<I>(n));P[0][0]=1;
 auto inc=[&](int k,int x,int y){I ans=0;for(int j=1;j<=k;j++){x=sub[x][y];if(j&1)ans+=P[k-j][x];else ans-=P[k-j][x];}return ans;};
 for(int a:dirs)if(a){
  ++st.directions;int SU=sub[S][a];vector<int> allowed;for(int y=1;y<n;y++)if(y!=a)allowed.push_back(y);
  for(int k=1;k<=K;k++){
   auto &row=P[k];auto&prev=P[k-1];I total=0;for(int x=0;x<n;x++){row[x]=D0[k][x]-prev[sub[x][a]];assert(row[x]>=0);total+=row[x];}assert(total==Utot[k]);
   if(k<6)continue;
   bool middle=H[a]&&(k==K)&&(k%2==1);
   bool parity=!H[a]&&q==2&&(k%2==0);
   if(!all&&(middle||parity))continue;
   st.profiles+=n;
   for(int x=0;x<n;x++){
    const I& b=row[x];if(b==0||b%mod[k]!=0)continue;++st.integrality;
    I r=b*k/v;U rm=(r%E).convert_to<U>(),bm=(b%E).convert_to<U>();
    if(mul(x,bm)!=mul(SU,rm))continue;++st.sumtest;
    bool ok=true;for(int y:allowed)if(inc(k,x,y)!=r){ok=false;break;}if(!ok)continue;
    ++st.positives;st.middle+=middle;st.parity+=parity;st.nondeg+=!middle&&!parity;
    cout<<"POSITIVE n="<<n<<" group=";printvec(ds);cout<<" a="<<a<<" k="<<k<<" x="<<x<<" q="<<q<<" h="<<h<<" middle="<<middle<<" parity="<<parity<<" complement="<<(mul(x,2)==SU)<<"\n";
   }
  }
 }
}
void gen(int rem,int lo,vector<int>&ds,Stats&st,bool all){if(rem==1){scan_group(ds,st,all);return;}for(int d:divs(rem))if(d>=2&&d%lo==0){ds.push_back(d);gen(rem/d,d,ds,st,all);ds.pop_back();}}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):510,minn=argc>2?stoi(argv[2]):14;bool all=argc>3&&stoi(argv[3]);Stats st;auto start=chrono::steady_clock::now();for(int n=minn+(minn&1);n<=maxn;n+=2){vector<int>ds;gen(n,1,ds,st,all);if(n%32==0||n==maxn){cerr<<"n="<<n<<" groups="<<st.groups<<" dirs="<<st.directions<<" profiles="<<st.profiles<<" integral="<<st.integrality<<" sum="<<st.sumtest<<" positive="<<st.positives<<" nondeg="<<st.nondeg<<" middle="<<st.middle<<" parity="<<st.parity<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}}}

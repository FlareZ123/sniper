#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;using States=vector<U>;
const U BAD=~U(0),FLAGS=U(3)<<62;
struct DP {
 int a,b; array<int,3> dirs;vector<vector<int>> suf;mutable vector<unordered_map<U,bool>> memo;
 DP(int a,int b):a(a),b(b),dirs{a,b-a,b},suf(b),memo(b){assert(b<=15);for(int j=0;j<b;j++){auto v=diff(b);for(int d:dirs){int i=2*b-d-1-j;if(i>=0&&i<j)v.push_back(b-j+i);}suf[j]=v;}}
 U add(U st,int w,const vector<int>&ns,int c)const{
  U fl=st&FLAGS;if(fl&(U(1)<<(62+c)))return BAD;
  int x[16],map[32];for(int i=0;i<w;i++){int v=(st>>(4*i))&15;x[i]=v>=14?2*i+(v-14):x[v];}
  unsigned con=0;for(int j:ns){assert(j>=0&&j<w);int z=x[j];if((z&1)==c){if(con>>z&1)return BAD;con|=1u<<z;}}
  int z=2*w+c;for(int i=0;i<w;i++)if(con>>x[i]&1)x[i]=z;x[w]=z;
  int lo=w==b?1:0;
  if(lo){bool present=false,same=false;for(int i=1;i<=w;i++){present|=x[i]==x[0];same|=(x[i]&1)==(x[0]&1);}
   if(!present){int d=x[0]&1;if(same||(fl&(U(1)<<(62+d))))return BAD;fl|=U(1)<<(62+d);}
  }
  fill(map,map+32,-1);U ans=fl;
  for(int i=lo;i<=w;i++){int &q=map[x[i]],v;if(q<0){q=i-lo;v=14+(x[i]&1);}else{v=q;assert(v<14);}ans|=U(v)<<(4*(i-lo));}
  return ans;
 }
 States step(const States&s,int w,const vector<int>&ns)const{
  States t;t.reserve(2*s.size());for(U x:s){U y=add(x,w,ns,0);if(y!=BAD)t.push_back(y);y=add(x,w,ns,1);if(y!=BAD)t.push_back(y);}sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());return t;
 }
 bool accepting(U x,int w)const{
  int cnt[2]={int(x>>62&1),int(x>>63&1)};for(int i=0;i<w;i++){int y=(x>>(4*i))&15;if(y>=14)cnt[y-14]++;}return cnt[0]==1&&cnt[1]==1;
 }
 vector<int> diff(int i)const{vector<int> v;int w=min(i,b);for(int d:dirs)if(d<=i)v.push_back(w-d);return v;}
 States prefix()const{States s={0};for(int i=0;i<=b;i++){int w=min(i,b),base=i-w;auto v=diff(i);for(int d:dirs){int j=d-i;if(j>0&&j<i)v.push_back(j-base);}s=step(s,w,v);}return s;}
 bool suffix(U x,int j=0)const{if(j==b)return accepting(x,b);auto &M=memo[j];auto it=M.find(x);if(it!=M.end())return it->second;bool yes=false;for(int c=0;c<2;c++){U y=add(x,b,suf[j],c);if(y!=BAD&&suffix(y,j+1)){yes=true;break;}}M.emplace(x,yes);return yes;}
 bool accept_suffix(const States&s)const{for(U x:s)if(suffix(x))return true;return false;}
 bool direct(int n)const{
  int m=(n-1)/2;vector<vector<int>> E(m+1);
  for(int tag:dirs){int d=tag%n;d=min(d,n-d);assert(d>0);set<pair<int,int>>edges;
   for(int i=0;i<n;i++){int j=(i+d)%n;int x=min(i,n-i),y=min(j,n-j);if(x>y)swap(x,y);if(x!=y)edges.insert({x,y});}
   for(auto [x,y]:edges){assert(y-x<=b);E[y].push_back(x);}
  }
  States s={0};for(int i=0;i<=m;i++){int w=min(i,b),base=i-w;vector<int>v;for(int x:E[i])v.push_back(x-base);s=step(s,w,v);}
  for(U x:s)if(accepting(x,min(b,m+1)))return true;return false;
 }
};
// Fingerprints only locate possible repetitions. Equality is exact.
U hash64(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
U fingerprint(const States&s){U h=hash64(s.size());for(U x:s)h^=hash64(x+0x9e3779b97f4a7c15ULL);return h;}
int main(int argc,char**argv){
 int maxb=argc>1?atoi(argv[1]):15,minb=argc>2?atoi(argv[2]):2,maxL=argc>3?atoi(argv[3]):1600,onlya=argc>4?atoi(argv[4]):0;
 assert(maxb<=15);bool pass=true;
 for(int b=minb;b<=maxb;b++)for(int a=1;2*a<=b;a++)if(gcd(a,b)==1&&(!onlya||onlya==a)){
  DP d(a,b);auto s=d.prefix();auto ns=d.diff(b);vector<int>bad;
  for(int n=5;n<4*b+1;n+=4)if(b<n&&!d.direct(n))bad.push_back(n);
  int L=0;bool acc=d.accept_suffix(s);if(!acc)bad.push_back(4*b+1);
  size_t maxstates=s.size();bool stable=false;
  unordered_map<U,vector<int>> loc;vector<States> hist;vector<bool> accept;
  loc[fingerprint(s)].push_back(0);hist.push_back(s);accept.push_back(acc);
  for(;L<maxL;){
   auto t=d.step(s,b,ns);t=d.step(t,b,ns);L+=2;maxstates=max(maxstates,t.size());
   bool now=d.accept_suffix(t);if(!now)bad.push_back(4*b+2*L+1);
   int rep=-1;U h=fingerprint(t);for(int i:loc[h])if(hist[i]==t){rep=i;break;}
   if(rep>=0){
    bool all=true;for(int i=rep;i<(int)accept.size();i++)all&=accept[i];
    cout<<"a="<<a<<" b="<<b<<" n>="<<4*b+4*rep+1<<" period="<<L/2-rep<<" all="<<all<<" states="<<hist[rep].size()<<" max="<<maxstates<<" bad=";
    for(int x:bad)cout<<x<<",";cout<<"\n"<<flush;
    vector<int> expected;if((a==1&&b==5)||(a==2&&b==13))expected={21};
    pass&=all&&bad==expected;stable=true;break;
   }
   if(L<=8)assert(now==d.direct(4*b+2*L+1));
   loc[h].push_back(L/2);hist.push_back(t);accept.push_back(now);s=move(t);acc=now;
  }
  if(!stable){cout<<"UNRES a="<<a<<" b="<<b<<" L="<<L<<" states="<<s.size()<<" max="<<maxstates<<" bad=";for(int x:bad)cout<<x<<",";cout<<"\n"<<flush;pass=false;}
 }
 return pass?0:1;
}

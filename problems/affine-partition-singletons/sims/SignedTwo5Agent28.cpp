// Extended Agent 28 signed-two census with five balanced directions.
// Exact finite certificate for 221-hole direction excess six. Build with g++ -O3 -std=c++17; keep assertions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <map>
#include <vector>
using namespace std;using U=uint32_t;using V=vector<int>;using Pt=pair<int,int>;
constexpr U ALL=(1u<<17)-1;int m(int x){x%=17;return x<0?x+17:x;}int pw(int x,int n){int a=1;while(n-->0)a=m(a*x);return a;}int inv(int x){assert(m(x));return pw(m(x),15);}U rot(U u,int a){a=m(a);return ((u<<a)|(u>>(17-a)))&ALL;}
struct Cap{U a=ALL,b=0,c=0;void add(int t){U bit=1u<<t;if(b&bit)c|=bit;else b|=bit;}void take(int t){U bit=1u<<t;assert(a&bit);if(c&bit)c^=bit;else if(b&bit)b^=bit;else a^=bit;}};
struct Case{V dirs;V slopes;int stab;};
vector<Case> cases(){vector<array<int,18>> perms;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,18> v;for(int x=0;x<18;x++){int u=x==17?a:m(a*x+b),w=x==17?c:m(c*x+d);v[x]=w?m(u*inv(w)):17;}perms.push_back(v);}assert(perms.size()==4896);set<U> rem;for(U u=0;u<(1u<<18);u++)if(__builtin_popcount(u)==5)rem.insert(u);vector<Case> out;while(!rem.empty()){U z=*rem.begin(),rep=1u<<18;V dirs;for(int x=0;x<18;x++)if(z&(1u<<x))dirs.push_back(x);for(auto &v:perms){U w=0;for(int x:dirs)w|=1u<<v[x];rem.erase(w);if((w&3)==3&&(w&(1u<<17)))rep=min(rep,w);}assert(rep<(1u<<18));dirs.clear();for(int x=0;x<18;x++)if(rep&(1u<<x))dirs.push_back(x);vector<array<int,18>> stab;for(auto &v:perms){U w=0;for(int x:dirs)w|=1u<<v[x];if(w==rep)stab.push_back(v);}set<int> r;for(int x=0;x<18;x++)r.insert(x);V ds;while(!r.empty()){int x=*r.begin();ds.push_back(x);for(auto &v:stab)r.erase(v[x]);}out.push_back({dirs,ds,int(stab.size())});}assert(out.size()==4);return out;}
struct Search{V d;int ex,ey,mode;array<int,17> need;array<U,17> allowed;vector<Pt> pts;uint64_t nodes=0,sols=0;map<pair<int,int>,uint64_t> hist;map<U,set<int>> amplitudes;
Search(V ds,int e):d(ds),mode(e){assert(d.back()==17);d.pop_back();ex=e==17||e==18?0:1;ey=e==17?1:e==18?0:e;need.fill(1);allowed.fill(ALL);if(e<0){ex=ey=0;allowed[0]=1;}else{need[0]++;need[ex]++;allowed[0]&=~1u;allowed[ex]&=~(1u<<ey);}}
int comb(int n,int k){if(n<k)return 0;return k==1?n:k==2?n*(n-1)/2:n*(n-1)*(n-2)/6;}
void rec(U rows,array<Cap,4> cap){++nodes;if(!rows){for(auto c:cap)assert(!(c.a|c.b|c.c));++sols;assert(pts.size()==(mode<0?17u:19u));int n=0,idx=16;U mask=0;for(int a=0;a<18;a++){int cnt[17]={};if(mode>=0){cnt[0]++;cnt[a==17?ex:m(ey-a*ex)]++;}for(auto [x,y]:pts)cnt[a==17?x:m(y-a*x)]--;bool ok=true;for(int t:cnt)ok&=t==-1;if(ok){n++;mask|=1u<<a;}}
 if(mode<0&&n==17)return;
 for(int e=1;e<16&&idx==16;e++)for(int j=0;j<=e;j++){int s=mode<0?0:-pw(ex,j)*pw(ey,e-j);for(auto [x,y]:pts)s+=pw(x,j)*pw(y,e-j);if(m(s))idx=e;}++hist[{n,idx}];
 if(mode<0){assert(n==8&&idx==8);int a=__builtin_ctz((~mask)&ALL),v=0;for(auto [x,y]:pts)v=m(v+pw(m(y-a*x),8));assert(v);amplitudes[mask].insert(v);}
 return;}
 int best=10000,xbest=-1;U mb=0;for(U u=rows;u;u&=u-1){int x=__builtin_ctz(u);U c=allowed[x];for(int j=0;j<4;j++)c&=rot(cap[j].a,d[j]*x);int k=comb(__builtin_popcount(c),need[x]);if(k<best){best=k;xbest=x;mb=c;if(k<=1)break;}}if(!best)return;rows^=1u<<xbest;
 int k=need[xbest];for(U a=mb;a;a&=a-1){int y=__builtin_ctz(a);auto c=cap;for(int j=0;j<4;j++)c[j].take(m(y-d[j]*xbest));pts.emplace_back(xbest,y);if(k==1)rec(rows,c);else for(U b=a&(a-1);b;b&=b-1){int z=__builtin_ctz(b);auto cc=c;for(int j=0;j<4;j++)cc[j].take(m(z-d[j]*xbest));pts.emplace_back(xbest,z);if(k==2)rec(rows,cc);else for(U u=b&(b-1);u;u&=u-1){int w=__builtin_ctz(u);auto ccc=cc;for(int j=0;j<4;j++)ccc[j].take(m(w-d[j]*xbest));pts.emplace_back(xbest,w);rec(rows,ccc);pts.pop_back();}pts.pop_back();}pts.pop_back();}
}
void run(){array<Cap,4> c;for(int j=0;j<4;j++){if(mode>=0){c[j].add(0);c[j].add(m(ey-d[j]*ex));}}rec(ALL,c);}
};
int ffrank(vector<V> a){if(a.empty())return 0;int r=0;for(int j=0;j<(int)a[0].size();j++){int i=r;while(i<(int)a.size()&&!a[i][j])i++;if(i==(int)a.size())continue;swap(a[r],a[i]);int u=inv(a[r][j]);for(int &x:a[r])x=m(x*u);for(i=r+1;i<(int)a.size();i++){u=a[i][j];for(int k=0;k<(int)a[i].size();k++)a[i][k]=m(a[i][k]-u*a[r][k]);}r++;}return r;}
V roots(U mask){V v={1};for(int a=0;a<17;a++)if(mask&(1u<<a)){V w(v.size()+1);for(int i=0;i<(int)v.size();i++){w[i]=m(w[i]-a*v[i]);w[i+1]=m(w[i+1]+v[i]);}v=w;}return v;}
void rangecheck(){set<U> rem;for(U u=0;u<=ALL;u++)if(__builtin_popcount(u)==6)rem.insert(u);int n=0;uint64_t tested=0;map<int,int> hist;while(!rem.empty()){U z=*rem.begin();for(int a=1;a<17;a++)for(int b=0;b<17;b++){U w=0;for(U u=z;u;u&=u-1)w|=1u<<m(a*__builtin_ctz(u)+b);rem.erase(w);}n++;int R[17];for(int t=0;t<17;t++){R[t]=1;for(U u=z;u;u&=u-1)R[t]=m(R[t]*(t-__builtin_ctz(u)));}int best=0;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)if(a||b||c){tested++;int good=0;for(int t=0;t<17;t++){int v=m(R[t]*(a+b*t+c*t*t));good+=v==1||v==16;}best=max(best,good);}assert(best<=8);hist[best]++;}assert(n==49&&tested==240688);cout<<"range masks="<<n<<" quadratics="<<tested;for(auto [k,v]:hist)cout<<" max"<<k<<":"<<v;cout<<endl;}
int main(){auto cs=cases();uint64_t nodes=0,sols=0;int pairs=0;map<int,uint64_t>hist;
 for(auto& c:cs){V slopes=c.slopes;slopes.push_back(18);
  for(int e:slopes){pairs++;Search s(c.dirs,e);s.run();nodes+=s.nodes;sols+=s.sols;
   for(auto [k,v]:s.hist){assert(k.second<=6);hist[k.second]+=v;}
  }
 }
 cout<<"TOTAL pairs "<<pairs<<" nodes "<<nodes<<" sols "<<sols;for(auto [k,v]:hist)cout<<" index "<<k<<":"<<v;cout<<endl;
 assert(pairs==40&&nodes==41478119&&sols==265&&hist[5]==224&&hist[6]==41);
}

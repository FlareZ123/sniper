// Exact local annihilator code, parity-loss bound, and global weight profiles.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;
U shift(U a,int v){U b=0;while(a){int i=__builtin_ctz(a);a&=a-1;b|=1u<<(i^v);}return b;}
bool add(U a,array<U,32>& b){while(a){int i=31-__builtin_clz(a);if(!b[i]){b[i]=a;return true;}a^=b[i];}return false;}
int maxweight(U a,U b){
 array<U,32> basis{};
 for(U c=b;c;c&=c-1)add(shift(a,__builtin_ctz(c)),basis);
 for(U c=a;c;c&=c-1)add(shift(b,__builtin_ctz(c)),basis);
 vector<U> v;for(U c:basis)if(c)v.push_back(c);assert(v.size()<=16);
 U z=0;int mx=0;for(unsigned i=1;i<(1u<<v.size());++i){z^=v[__builtin_ctz(i)];mx=max(mx,__builtin_popcount(z));}return mx;
}
struct T{int a,m,d;};vector<T> ts;vector<int> ms;int N;
struct P{vector<int> v;int d,energy;};
vector<P> gen(int mass){
 vector<P> out;vector<int> p;
 function<void(int,int,int,int)> go=[&](int n,int start,int d,int en){
  if(n==0){if(d<=mass-3)out.push_back({p,d,en});return;}
  for(int i=start;i<N;++i){auto t=ts[i];if(t.a>n)break;if(d+t.d>mass-3)continue;
   p.push_back(i);go(n-t.a,i,d+t.d,en+t.a*t.a);p.pop_back();}
 };go(mass,0,0,0);return out;
}
int main(){
 U S=(1u<<0)|(1u<<1)|(1u<<2)|(1u<<4)|(1u<<8)|(1u<<16);
 array<U,32> basis{};for(int v=0;v<32;++v)add(shift(S,v),basis);
 vector<U> C{0};for(U b:basis)if(b){auto n=C.size();for(size_t i=0;i<n;++i)C.push_back(C[i]^b);}
 assert(C.size()==65536);
 array<vector<U>,33> reps;array<int,33> counts{};
 for(U a:C){int w=__builtin_popcount(a);counts[w]++;
  int x=0;for(U z=a;z;z&=z-1)x^=__builtin_ctz(z);
  assert(x==(w%4==2?31:0));
  U b=a;for(int v=1;v<32;++v)b=min(b,shift(a,v));if(a==b)reps[w].push_back(a);
 }
 for(int i=0;i<33;++i)if(counts[i]){cout<<"CODE "<<i<<" "<<counts[i]<<" "<<reps[i].size()<<"\n";ms.push_back(i);}
 assert((ms==vector<int>{0,6,8,10,12,14,16,18,20,22,24,26,32}));
 map<pair<int,int>,int> mx;
 for(int m:ms)for(int n:ms)if(m&&m<=n&&m*n<96){
  int w=0;for(U a:reps[m])for(U b:reps[n])w=max(w,maxweight(a,b));mx[{m,n}]=w;
  cout<<"GRAPH "<<m<<" "<<n<<" "<<w<<"\n";
 }
 const map<pair<int,int>,int> expected={{{6,6},10},{{6,8},24},{{6,10},24},{{6,12},24},{{6,14},26},{{8,8},32},{{8,10},32}};
 assert(mx==expected);
 auto graphmax=[&](int m,int n){if(m>n)swap(m,n);if(!m)return 0;auto it=mx.find({m,n});return it==mx.end()?32:it->second;};
 for(int a=1;a<=24;++a)for(int m:ms)if(m/2<=a)ts.push_back({a,m,a-m/2});
 N=ts.size();auto X=gen(22),Y=gen(24);cout<<"PROFILES "<<X.size()<<" "<<Y.size()<<endl;
 assert(X.size()==48614&&Y.size()==110569);
 vector<vector<int>> loss(N,vector<int>(N)),peak(N,vector<int>(N));
 for(int i=0;i<N;++i)for(int j=0;j<N;++j){
  auto a=ts[i],b=ts[j];int u=min(32,graphmax(a.m,b.m)+a.d*b.m+b.d*a.m);
  u=min(u,2*a.a*b.a);
  vector<int> ws=ms;
  if(a.m%4==0&&b.m%4==0)ws={0,8,12,16,20,24,32};
  else if(a.m==0||b.m==0){int bit=((a.m/2)*b.d+(b.m/2)*a.d)%2;ws=bit?vector<int>{6,10,14,18,22,26}:vector<int>{0,8,12,16,20,24,32};}
  int best=0;for(int w:ws)if(w<=u)best=w;
  loss[i][j]=2*a.a*b.a-best;peak[i][j]=max(0,a.a*b.a-16);
 }
 ofstream f("profiles44.txt");long long total=0;
 for(auto &a:X)for(auto &b:Y){
  if(a.d*b.d>19||a.v.size()*b.v.size()<32)continue;
  int l=0,p=0;bool bad=0;
  for(int i:a.v){for(int j:b.v){l+=loss[i][j];p+=peak[i][j];if(l>38||p>16){bad=1;break;}}if(bad)break;}
  if(bad)continue;
  total++;f<<a.d<<" "<<b.d<<" "<<a.energy<<" "<<b.energy<<" "<<l<<" "<<p<<" :";
  for(int i:a.v)f<<" "<<ts[i].a<<","<<ts[i].m;f<<" :";
  for(int j:b.v)f<<" "<<ts[j].a<<","<<ts[j].m;f<<"\n";
 }
 cout<<"SURVIVORS "<<total<<endl;assert(total==8848);
}

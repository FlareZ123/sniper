#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <fstream>
#include <set>
using namespace std;
using W=uint64_t;
W bit(int i){return 1ULL<<i;} int idx(W a){return countr_zero(a);} bool single(W a){return a&&!(a&(a-1));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct Other{int a,b;};struct Pair{int k=0;Other p[2];};
struct OT{int n=0,v=-1;array<bool,400> next{};};
struct XT{W win=0;array<W,37> next{};};
struct Key{W x,o; bool operator==(const Key&)const=default;};struct Hash{size_t operator()(const Key&k)const{return mix(k.x)^rotl(mix(k.o),13);}};
struct Game{
 int n,N; vector<int>P,far,ord;array<int,400> pos;vector<Pair> pairs;vector<W> squares;unordered_map<Key,bool,Hash> memo;uint64_t calls=0,hits=0;
 Game(int n):n(n),N(n*n),pairs(N*N){pos.fill(-1);for(int i=0;i<9;i++)for(int j=0;j<9;j++)if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0)){pos[i*n+j]=P.size();P.push_back(i*n+j);}for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(max(i,j)>=17)far.push_back(i*n+j);for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int d=1;i+d<n&&j+d<n;d++){int a[]={i*n+j,(i+d)*n+j,i*n+j+d,(i+d)*n+j+d};W s=0;bool ok=true;for(int u:a){if(pos[u]<0)ok=false;else s|=bit(pos[u]);}if(ok)squares.push_back(s);for(int k=0;k<4;k++)for(int l=0;l<4;l++)if(k!=l){int q[2],t=0;for(int m=0;m<4;m++)if(m!=k&&m!=l)q[t++]=a[m];auto& p=pairs[a[k]*N+a[l]];assert(p.k<2);p.p[p.k++]={q[0],q[1]};}}
 for(int i=0;i<37;i++)ord.push_back(i);stable_sort(ord.begin(),ord.end(),[&](int a,int b){int x=0,y=0;for(auto s:squares){x+=!!(s&bit(a));y+=!!(s&bit(b));}return x>y;});}
 W enc(const array<int,7>&o,int k){W v=0;for(int i=0;i<k;i++)v|=W(o[i])<<(9*i);return v;}
 array<int,7> add(const array<int,7>&o,int k,int a){auto b=o;int i=k;while(i>0&&b[i-1]>a){b[i]=b[i-1];--i;}b[i]=a;return b;}
 XT tx(W x,W o){XT t;for(W s:squares){if(s&o)continue;W z=s&~x;int p=popcount(z);if(p==1)t.win|=z;else if(p==2){int a=idx(z),b=idx(z&(z-1));t.next[a]|=bit(b);t.next[b]|=bit(a);}}return t;}
 OT to(W x,const array<int,7>&o,int k,bool needNext){OT t;array<bool,400> om{},xm{};for(int i=0;i<k;i++)om[o[i]]=true;for(W u=x;u;u&=u-1)xm[P[idx(u)]]=true;for(int i=0;i<k;i++)for(int j=0;j<i;j++){auto&p=pairs[o[i]*N+o[j]];for(int z=0;z<p.k;z++){auto[a,b]=p.p[z];if(xm[a]||xm[b])continue;if(om[a]&&om[b]){t.n=2;return t;}if(om[a]||om[b]){int v=om[a]?b:a;if(t.n&&t.v!=v){t.n=2;return t;}t.n=1;t.v=v;}else if(needNext){t.next[a]=t.next[b]=true;}}}return t;}
 bool win(W x,const array<int,7>&o,int k,int r){++calls;W op=0;for(int i=0;i<k;i++)if(pos[o[i]]>=0)op|=bit(pos[o[i]]);auto t=tx(x,op);if(t.win)return true;if(r<=1)return false;auto u=to(x,o,k,true);if(u.n>=2)return false;W legal=((1ULL<<37)-1)&~(x|op);if(u.n){if(pos[u.v]<0)return false;legal&=bit(pos[u.v]);}if(!legal)return false;Key key{x,enc(o,k)};if(auto it=memo.find(key);it!=memo.end()){++hits;return it->second;}auto finish=[&](bool a){if(memo.size()<2000000)memo.emplace(key,a);return a;};
 for(int c:ord)if(legal&bit(c)){W z=t.next[c];if(z&&!single(z))return finish(true);}if(r==2)return finish(false);
 for(int c:ord)if((legal&bit(c))&&single(t.next[c])){int d=P[idx(t.next[c])];if(win(x|bit(c),add(o,k,d),k+1,r-1))return finish(true);}
 for(int c:ord)if((legal&bit(c))&&!t.next[c]){W y=x|bit(c);array<bool,400> occ{};for(int i=0;i<k;i++)occ[o[i]]=true;for(W z=y;z;z&=z-1)occ[P[idx(z)]]=true;auto nx=tx(y,op);bool ok=true;for(int pass=0;pass<3&&ok;pass++)for(int d=0;d<N;d++)if(!occ[d]){int p=u.next[d]?0:(pos[d]>=0&&nx.next[pos[d]])?1:2;if(p==pass&&!win(y,add(o,k,d),k+1,r-1)){ok=false;break;}}if(ok)return finish(true);}
 return finish(false);}
 bool bad(int a,int b,int z,int c){if(a==b||a==z||a==c||b==z||b==c||c==z)return false;W x=bit(pos[a])|bit(pos[b]);array<int,7> o{};o[0]=min(c,z);o[1]=max(c,z);return !win(x,o,2,5);}
 vector<int> anchors(int a,int b){vector<int> v;auto&p=pairs[a*N+b];for(int i=0;i<p.k;i++){v.push_back(p.p[i].a);v.push_back(p.p[i].b);}return v;}
 bool isbad(int a,int b,int z,int& witness){auto v=anchors(a,b);for(int c:v)if(bad(a,b,z,c)){witness=c;return true;}for(int c=0;c<N;c++)if(find(v.begin(),v.end(),c)==v.end()&&bad(a,b,z,c)){witness=c;return true;}return false;}
};
int main(int argc,char**argv){int n=atoi(argv[1]);Game g(n);if(n==9){for(auto [a,z]:{pair{2,12},pair{4,40},pair{20,31},pair{21,40},pair{22,39},pair{30,41},pair{31,48}}){g.memo.clear();g.calls=g.hits=0;for(int b:g.P)if(b!=a&&b!=z){int c=-1;if(!g.isbad(a,b,z,c)){cerr<<"CENTER FAIL "<<a<<' '<<z<<' '<<b<<endl;return 1;}}cout<<"CENTER EXCLUDED "<<a<<" O1="<<z<<" calls="<<g.calls<<endl;}return 0;}int b,z;while(cin>>b>>z){g.memo.clear();g.calls=g.hits=0;int w=-1;bool a=g.isbad(4*n+4,b,z,w);cout<<b<<' '<<z<<' '<<a<<' '<<w<<' '<<g.calls<<' '<<g.hits<<endl;}}

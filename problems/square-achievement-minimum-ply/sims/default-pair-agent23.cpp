// Exact pure forcing default-pair exception census, finite B_R.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;using M=uint64_t;
int R=7,K=49,rem=6;vector<M> sq;vector<vector<M>> contain;uint64_t nodes=0,hits=0;
M b(int i){return 1ull<<i;}int pc(M m){return popcount(m);}int lo(M m){return countr_zero(m);}M full;
struct Key{M x,o;int r;bool operator==(const Key&)const=default;};
struct H{size_t operator()(const Key&k)const{auto x=k.x+0x9e3779b97f4a7c15ull+(k.o<<6)+(k.o>>2);x^=k.o*0xbf58476d1ce4e5b9ull+k.r*0x94d049bb133111ebull;return x^(x>>31);}};
unordered_map<Key,bool,H> memo;
M complete(M x,M o){M z=0;for(M s:sq)if(!(s&o)&&pc(s&x)==3)z|=s&~x;return z;}
M candidates(M x,M o){M z=0;for(M s:sq)if(!(s&o)&&pc(s&x)==2)z|=s&~x;return z;}
bool pure(M x,M o,int r){++nodes;if(complete(x,o))return true;if(r<=1)return false;Key k{x,o,r};auto it=memo.find(k);if(it!=memo.end()){++hits;return it->second;}M D=complete(o,x);if(pc(D)>=2)return memo[k]=false;M C=candidates(x,o);if(D)C&=D;while(C){int c=lo(C);C&=C-1;M X=x|b(c);assert(!((x|o)&b(c)));if(complete(o,X))continue;M t=complete(X,o);if(!t)continue;if(pc(t)>=2||pure(X,o|t,r-1))return memo[k]=true;}return memo[k]=false;}
int trans(int a,int s){int i=a/R,j=a%R;if(s&1)swap(i,j);if(s&2)i=R-1-i;if(s&4)j=R-1-j;return i*R+j;}
bool canon(int a,int c){for(int s=0;s<8;++s){int x=trans(a,s),y=trans(c,s);if(x>y)swap(x,y);if(pair(x,y)<pair(a,c))return false;}return true;}
int main(int argc,char**argv){if(argc>1)R=atoi(argv[1]);K=R*R;assert(K<64);if(argc>2)rem=atoi(argv[2]);full=(1ull<<K)-1;for(int i=0;i<R;++i)for(int j=0;j<R;++j)for(int d=1;i+d<R&&j+d<R;++d)sq.push_back(b(i*R+j)|b(i*R+j+d)|b((i+d)*R+j)|b((i+d)*R+j+d));
 int best=-1,pairs=0;map<int,int> hist;auto start=chrono::steady_clock::now();for(int a=0;a<K;++a)for(int c=a+1;c<K;++c)if(canon(a,c)){++pairs;memo.clear();M x=b(a)|b(c),bad=0;vector<pair<int,int>> witnesses;
  for(int p=0;p<K;++p)if(!(x&b(p))&&!(bad&b(p))){for(int q=0;q<K;++q)if(p!=q&&!(x&b(q))&&!pure(x,b(p)|b(q),rem)){bad|=b(p)|b(q);witnesses.emplace_back(p,q);break;}}
  int safe=K-2-pc(bad);++hist[safe];if(safe>best||(safe==best&&safe>0)){best=safe;cout<<"pair "<<a<<","<<c<<" safe "<<safe<<" exceptions "<<pc(bad)+1<<" bad";for(int i=0;i<K;++i)if(bad&b(i))cout<<" "<<i;cout<<" witnesses";for(auto[p,q]:witnesses)cout<<" "<<p<<","<<q;cout<<" nodes "<<nodes<<" hits "<<hits<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
 cout<<"PASS R="<<R<<" remaining="<<rem<<" canonical pairs="<<pairs<<" maxsafe="<<best<<" exceptions="<<K-1-best<<" nodes="<<nodes<<" hits="<<hits<<" histogram";for(auto[k,n]:hist)cout<<" "<<k<<":"<<n;cout<<endl;
}

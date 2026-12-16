// Independent complete connected-subset exact-cover counts for small odd tori.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t;
int m,n,N,cmax,smax; U all,adj[64]; vector<U> by[64]; unordered_set<U> masks; uint64_t nodes=0;
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);}
void gen(U S,U frontier,U blocked){nodes++;int size=pc(S);if(size>=4){bool ok=true;for(U x=S;x;x&=x-1)if(pc(adj[low(x)]&S)<2){ok=false;break;}if(ok){for(int r=0;r<n;r++)for(int c=0;c<m;c++){U T=0;for(U x=S;x;x&=x-1){int v=low(x);T|=1ULL<<(((v/m+r)%n)*m+(v%m+c)%m);}masks.insert(T);}}}if(size==smax)return;while(frontier){int v=low(frontier);U bit=1ULL<<v;frontier^=bit;gen(S|bit,frontier|(adj[v]&~(S|blocked|bit)),blocked);blocked|=bit;}}
struct Key{U rem;int k;bool operator==(const Key&o)const{return rem==o.rem&&k==o.k;}};
struct Hash{size_t operator()(const Key&k)const{return (k.rem^(k.rem>>23))*0x9e3779b97f4a7c15ULL+k.k;}};
unordered_map<Key,U,Hash> memo;uint64_t calls=0;
U count(U rem,int k){calls++;int z=pc(rem);if(k==0)return !rem;if(z<4*k||z>smax*k)return 0;Key key{rem,k};auto it=memo.find(key);if(it!=memo.end())return it->second;
 // A leftover isolated vertex cannot have internal degree two.
 for(U x=rem;x;x&=x-1)if(pc(adj[low(x)]&rem)<2)return 0;
 int maxsz=z-4*(k-1);vector<U> opts;bool first=true;
 for(U x=rem;x;x&=x-1){int v=low(x);vector<U>tmp;for(U s:by[v]){if(pc(s)>maxsz)break;if((s&rem)==s)tmp.push_back(s);if(!first&&tmp.size()>=opts.size())break;}if(first||tmp.size()<opts.size()){opts.swap(tmp);first=false;}if(opts.size()<=1)break;}
 U ans=0;for(U s:opts)ans+=count(rem^s,k-1);memo[key]=ans;return ans;}
int main(int argc,char**argv){assert(argc==3);n=atoi(argv[1]);m=atoi(argv[2]);N=n*m;assert(n>=5&&m>=n&&N<=63);all=(1ULL<<N)-1;cmax=(n/2)*(m/2)+1;smax=N-4*(cmax-1);for(int r=0;r<n;r++)for(int c=0;c<m;c++){int v=r*m+c;adj[v]=(1ULL<<(r*m+(c+1)%m))|(1ULL<<(r*m+(c+m-1)%m))|(1ULL<<(((r+1)%n)*m+c))|(1ULL<<(((r+n-1)%n)*m+c));}gen(1,adj[0],0);for(U s:masks)for(U x=s;x;x&=x-1)by[low(x)].push_back(s);for(int v=0;v<N;v++)sort(by[v].begin(),by[v].end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});cerr<<"connected nodes "<<nodes<<" admissible "<<masks.size()<<" maxsize "<<smax<<'\n';cout<<n<<'x'<<m<<" count "<<count(all,cmax)<<" states "<<memo.size()<<" calls "<<calls<<'\n';}

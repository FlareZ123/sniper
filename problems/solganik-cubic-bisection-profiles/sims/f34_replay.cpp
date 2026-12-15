#include <array>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <queue>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;
U bit(int i){return U(1)<<i;}int pc(U x){return __builtin_popcountll(x);}int pos(U x){return __builtin_ctzll(x);}
struct G{static constexpr int n=34;static constexpr U all=(U(1)<<n)-1;array<U,n>N{};void add(int a,int b){if(a==b||(N[a]&bit(b)))abort();N[a]|=bit(b);N[b]|=bit(a);}bool cubic(){U v=1,q=1;while(q){int x=pos(q);q&=q-1;U p=N[x]&~v;v|=p;q|=p;}if(v!=all)return false;for(auto x:N)if(pc(x)!=3)return false;return true;}
int phi(U red,int maxlen=5){array<int,n+1> p{};for(int sign:{1,-1}){U s=sign==1?red:all^red;while(s){U c=s&-s,t=c;int deg=0;while(t){int i=pos(t);t&=t-1;U v=N[i]&s;int d=pc(v);if(d>2)return -1;deg+=d;U nxt=v&~c;c|=nxt;t|=nxt;if(pc(c)>maxlen)return -1;}int k=pc(c);if(deg!=2*(k-1))return -1;p[k]+=sign;s^=c;}}int z=0;for(int k=3;k<=maxlen;k++)z+=abs(p[k]);return z;}
bool terminal(U r){for(int i=0;i<n;i++)if(pc(N[i]&((r&bit(i))?r:(all^r)))>1)return false;return true;}
vector<int> safe(U q){vector<int> v;for(U z=q;z;z&=z-1){int i=pos(z);if(pc(N[i]&q)!=1)continue;for(U w=N[i]&~q;w;w&=w-1)if(!(N[pos(w)]&~q)){v.push_back(i);break;}}return v;}
int repair(U start){unordered_map<U,int> dist{{start,0}};vector<U> queue{start};for(size_t t=0;t<queue.size();++t){U x=queue[t];int d=dist.at(x);for(U r=x;r;r&=r-1)for(U b=all^x;b;b&=b-1){U y=x^bit(pos(r))^bit(pos(b));if(dist.count(y))continue;int p=phi(y);if(p==0)return d+1;if(p==1){dist[y]=d+1;queue.push_back(y);}}}return -1;}
};
int main(){const vector<pair<int,int>> E={{0,1},{0,21},{0,31},{1,21},{1,31},{2,3},{2,22},{2,27},{3,22},{3,27},{4,5},{4,26},{4,33},{5,26},{5,33},{6,7},{6,29},{6,30},{7,29},{7,30},{8,9},{8,20},{8,28},{9,20},{9,28},{10,11},{10,19},{10,32},{11,19},{11,32},{12,13},{12,18},{12,24},{13,18},{13,24},{14,15},{14,25},{14,32},{15,25},{15,32},{16,17},{16,23},{16,33},{17,23},{17,31},{18,19},{20,21},{22,23},{24,25},{26,27},{28,29}};
G raw;for(auto [i,j]:E)raw.add(i,j);if(pc(raw.N[30])!=2||pc(raw.N[32])!=4)abort();for(int i=0;i<34;i++)if(i!=30&&i!=32&&pc(raw.N[i])!=3)abort();
const U Q=bit(18)-1;for(int u:{10,11,14,15}){G g;for(auto [i,j]:E){if(i==u&&j==32)j=30;g.add(i,j);}if(!g.cubic()||!g.terminal(Q))abort();cout<<"correction "<<u<<" ->30\n";
for(int k=0;k<=3;k++){long long total=0,strong=0,strong2=0;function<void(U,int,int)> blue=[&](U x,int j,int k){if(!k){total++;if(g.phi(x,17)==0){strong++;if(g.terminal(x))strong2++;}return;}for(int i=j;i<=34-k;i++)blue(x^bit(i),i+1,k-1);};function<void(U,int,int)> red=[&](U x,int j,int k0){if(!k0){blue(x,18,k);return;}for(int i=j;i<=18-k0;i++)red(x^bit(i),i+1,k0-1);};red(Q,0,k+1);cout<<2*k+1<<" total="<<total<<" strong="<<strong<<" strong2="<<strong2<<"\n";if(total!=array<long long,4>{18,2448,97920,1713600}[k]||strong!=(k==3?800:0)||strong2!=(k==3?8:0))abort();}
for(int v:g.safe(Q)){int d=g.repair(Q^bit(v));cout<<"safe "<<v<<" shortest swaps="<<d<<"\n";if(d!=3)abort();}}
}

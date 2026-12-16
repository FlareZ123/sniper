#include <array>
#include <vector>
#include <algorithm>
#include <unordered_map>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using U=uint64_t; using S=array<int,8>;
const int K=2;
struct Graph{
 int n,m,p,N; U all,B; array<U,64> adj{};
 Graph(const S&s){n=s[0]+s[1]+s[2]+s[3];m=s[4]+s[5]+s[6]+s[7];p=n+m;N=2*p;assert(N<=64);all=N==64?~0ULL:(1ULL<<N)-1;B=0;
 int i=0;for(int z=0;z<8;++z)for(int k=0;k<s[z];++k,++i){if(z%4&1)B|=1ULL<<i;if(z%4&2)B|=1ULL<<(i+p);}
 U A=(1ULL<<n)-1, C=((1ULL<<p)-1)^A;
 for(i=0;i<N;++i)adj[i]=((i%p<n?C:A)<<(i/p*p))|(1ULL<<((i+p)%N));}
 S counts(U b)const{S s{};for(int i=0;i<p;++i)++s[(i<n?0:4)+((b>>i)&1)+2*((b>>(p+i))&1)];return s;}
 U force(U b,U w)const{U f=0;while(b){int i=__builtin_ctzll(b);b&=b-1;U v=adj[i]&w;if(v&&!(v&(v-1)))f|=v;}return f;}
 U closure(U b,U w)const{while(w){U f=force(b,w);if(!f)break;b|=f;w^=f;}return b;}
 vector<U> comps(U w)const{vector<U> v;while(w){U x=w&-w,r=x;w^=x;while(r){int i=__builtin_ctzll(r);r&=r-1;U d=adj[i]&w;x|=d;r|=d;w^=d;}v.push_back(x);}return v;}
};
uint64_t key(S s){uint64_t x=0;for(int z:s)x=x*17+z;return x;}
S sym(S s){S a=s,b=s,c=s;for(int j=0;j<2;++j)swap(a[4*j+1],a[4*j+2]);for(int j=0;j<4;++j){swap(b[j],b[j+4]);}c=b;for(int j=0;j<2;++j)swap(c[4*j+1],c[4*j+2]);return min(min(s,a),min(b,c));}
unordered_map<U,int> mem;
int f(S s){s=sym(s);U k=key(s);auto it=mem.find(k);if(it!=mem.end())return it->second;Graph g(s);U w=g.all^g.B;if(!w)return mem[k]=0;U b=g.closure(g.B,w);if(b!=g.B)return mem[k]=f(g.counts(b));int best=100;for(int j=0;j<8;++j){if(j%4==3||!s[j])continue;for(int d:{1,2})if(!(j%4&d)){S t=s;t[j]--;t[j+d]++;best=min(best,1+f(t));}}
 auto v=g.comps(w);vector<int> one;for(U c:v){U z=g.closure(g.B,c);one.push_back(z==g.B?100:f(g.counts(z)));}for(int i=0;i<(int)v.size();++i)for(int j=i+1;j<(int)v.size();++j){if(max(one[i],one[j])>=best)continue;U z=g.closure(g.B,v[i]|v[j]);if(z!=g.B)best=min(best,max({one[i],one[j],f(g.counts(z))}));}return mem[k]=best;}
int P(S s){int over=max(0,s[0]-K)+max(0,s[4]-K);for(int&x:s)x=min(x,K);return over+f(s);}
void print(S s){for(int i:s)cout<<i<<' ';cout<<" P="<<P(s)<<'\n';}
int main(){S start={2,0,0,0,2,0,0,0};if(P(start)!=4)return 1;cout<<"initial representative P="<<P(start)<<'\n';long cnt=0, tok=0,force=0,pairs=0;S s{};int L=K+2;uint64_t limit=1;for(int i=0;i<8;i++)limit*=L+1;for(U code=0;code<limit;++code){U k=code;for(int&i:s){i=k%(L+1);k/=L+1;}if(s!=sym(s))continue;int n=s[0]+s[1]+s[2]+s[3],m=s[4]+s[5]+s[6]+s[7];if(min(n,m)<2)continue;++cnt;Graph g(s);int p=P(s);U w=g.all^g.B;for(int j=0;j<8;j++){if(j%4==3||!s[j])continue;for(int d:{1,2})if(!(j%4&d)){S t=s;t[j]--;t[j+d]++;++tok;if(P(t)<p-1||P(t)>p){cout<<"TOK FAIL\n";print(s);print(t);return 1;}}}
 U b=g.closure(g.B,w);++force;if(P(g.counts(b))<p){cout<<"FORCE FAIL\n";print(s);print(g.counts(b));return 1;}
 // Redundant direct check of every individual ordinary force. The token test also establishes P monotonicity.
 U ff=g.force(g.B,w);while(ff){U x=ff&-ff;ff^=x;if(P(g.counts(g.B|x))<p){cout<<"ONE FORCE FAIL\n";print(s);print(g.counts(g.B|x));return 1;}}
 auto v=g.comps(w);vector<int> one;for(U c:v)one.push_back(P(g.counts(g.closure(g.B,c))));for(int i=0;i<(int)v.size();++i)for(int j=i+1;j<(int)v.size();++j){++pairs;if(max(one[i],one[j])>=p)continue;int both=P(g.counts(g.closure(g.B,v[i]|v[j])));if(both<p){cout<<"PAIR FAIL "<<one[i]<<' '<<one[j]<<' '<<both<<"\n";print(s);print(g.counts(g.closure(g.B,v[i])));print(g.counts(g.closure(g.B,v[j])));print(g.counts(g.closure(g.B,v[i]|v[j])));return 1;}}
 }cout<<"PASS states="<<cnt<<" token="<<tok<<" force="<<force<<" pairs="<<pairs<<" memo="<<mem.size()<<'\n';}

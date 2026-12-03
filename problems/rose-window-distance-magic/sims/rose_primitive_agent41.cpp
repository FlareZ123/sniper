// Exact reachability over all primitive frames with bounded offsets.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using U=__uint128_t;
using Frame=array<array<int,2>,2>;using Key=array<Frame,3>;
const int H1[4][4]={{-1,-1,1,-1},{1,-1,1,1},{-1,-1,-1,1},{1,-1,-1,-1}};
const int H2[4][4]={{-1,1,-1,1},{-1,-1,-1,-1},{1,1,-1,-1},{-1,1,1,-1}};
struct Move{U mask;int t;};
struct Pattern{Key key;int gcd,maxd,boundary=0;array<vector<Move>,2> trans;vector<array<vector<Move>,2>> fixed;};
vector<Pattern> P[2];
int lowbit(U x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(x>>64));}
U reflect(U m){const U E=(U(0x5555555555555555ULL)<<64)|0x5555555555555555ULL;return ((m&E)<<1)|((m&~E)>>1);}
void add_move(Pattern &p,int t,int C,bool outer){auto f=p.key[t];array<int,8> v;int j=0;for(int i=0;i<2;i++)for(int d:f[i])for(int s:{-1,1}){int L=(i?-C:C)+s*d;assert(L%2);v[j++]=2*((abs(L)-1)/2)+(L<0);}int anchor=*min_element(v.begin(),v.end())/2;U m=0;for(int z:v){int k=z-2*anchor;assert(k>=0&&k<128);m|=U(1)<<k;}if(__builtin_popcountll(uint64_t(m))+__builtin_popcountll(uint64_t(m>>64))!=8)return;if(outer)assert(anchor==0);else{p.boundary=max(p.boundary,anchor+1);if(int(p.fixed.size())<=anchor)p.fixed.resize(anchor+1);}for(int tr=0;tr<2;tr++)if((m>>tr)&1)(outer?p.trans[tr]:p.fixed[anchor][tr]).push_back({m,t});}
void generate(int D){set<Key> seen[2];int B=D/2;for(int a=-B;a<=B;a++)for(int b=-B;b<=B;b++)for(int c=-B;c<=B;c++)for(int d=-B;d<=B;d++){array<int,4> u={a,b,c,d};if(((a^b)&1)==((c^d)&1))continue;int side=((a^b)&1)?(c&1):(a&1);Key k;bool ok=true;for(int t=0;t<3;t++){array<int,4> f;for(int i=0;i<4;i++){f[i]=t?0:2*u[i];if(t)for(int j=0;j<4;j++)f[i]+=(t==1?H1[i][j]:H2[i][j])*u[j];f[i]=abs(f[i]);}auto sorted=f;sort(sorted.begin(),sorted.end());if(sorted[0]==0||sorted[3]>D||adjacent_find(sorted.begin(),sorted.end())!=sorted.end()){ok=false;break;}for(int i=0;i<2;i++){k[t][i]={f[2*i],f[2*i+1]};sort(k[t][i].begin(),k[t][i].end());}sort(k[t].begin(),k[t].end());}if(ok){sort(k.begin(),k.end());seen[side].insert(k);}}
for(int s=0;s<2;s++)for(auto k:seen[s]){Pattern p;p.key=k;p.gcd=0;p.maxd=0;for(int t=0;t<3;t++){int m=0;for(auto a:k[t])for(int x:a){p.gcd=gcd(p.gcd,x);m=max(m,x);}p.maxd=max(p.maxd,m);add_move(p,t,m+1,true);add_move(p,t,-m-1,true);for(int C=-m+1;C<m;C+=2)add_move(p,t,C,false);}P[s].push_back(move(p));}}
struct State{U m;uint32_t code;bool operator==(const State&o)const{return m==o.m&&code==o.code;}};
struct Hash{size_t operator()(const State&s)const{uint64_t h=uint64_t(s.m)*0x9e3779b97f4a7c15ULL+uint64_t(s.m>>64)*0xbf58476d1ce4e5b9ULL+s.code;return h^(h>>32);}};
#ifdef STANDARD_HASH
struct Table { unordered_set<State,Hash> seen; vector<State> queue;
 void reset(){seen.clear();queue.clear();}
 bool insert(State s){if(!seen.insert(s).second)return false;queue.push_back(s);return true;}
} seen;
#else
struct Table{vector<uint32_t> ix,stamp;uint32_t ep=0;vector<State> queue;
 Table(){ix.resize(4096);stamp.resize(4096);queue.reserve(4096);}
 size_t hash(const State&s){uint64_t h=uint64_t(s.m)*0x9e3779b97f4a7c15ULL+uint64_t(s.m>>64)*0xbf58476d1ce4e5b9ULL+s.code*0x94d049bb133111ebULL;h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;return h^(h>>27);}
 void reset(){queue.clear();if(++ep==0){fill(stamp.begin(),stamp.end(),0);ep=1;}}
 void grow(){ix.resize(2*ix.size());stamp.assign(ix.size(),0);ep=1;for(unsigned i=0;i<queue.size();i++){size_t j=hash(queue[i])&(ix.size()-1);while(stamp[j]==ep)j=(j+1)&(ix.size()-1);stamp[j]=ep;ix[j]=i;}}
 bool insert(State s){if(queue.size()*2>=ix.size())grow();size_t j=hash(s)&(ix.size()-1);while(stamp[j]==ep){if(queue[ix[j]]==s)return false;j=(j+1)&(ix.size()-1);}stamp[j]=ep;ix[j]=queue.size();queue.push_back(s);return true;}
} seen;
#endif
uint64_t total=0,maxstates=0;array<uint64_t,7> weight_hist{};bool test(const Pattern &a,const Pattern &b){seen.reset();seen.insert({0,0});int boundary=max(a.boundary,b.boundary),weight=0;for(size_t i=0;i<seen.queue.size();i++){auto s=seen.queue[i];int pos=s.code>>6,par=s.code&63,tr=s.m&1;if(s.m==0){if(par==63)return true;weight=max(weight,__builtin_popcount(par));}auto use=[&](const vector<Move>&v,int off){for(auto t:v){if(s.m&t.mask)continue;U m=s.m|t.mask;int delta=lowbit(~m)/2;assert(delta<64);m>>=2*delta;m=min(m,reflect(m));State n{m,uint32_t((min(boundary,pos+delta)<<6)|(par^(1<<(t.t+off))))};seen.insert(n);}};use(a.trans[tr],0);use(b.trans[tr],3);if(pos<a.boundary&&pos<int(a.fixed.size()))use(a.fixed[pos][tr],0);if(pos<b.boundary&&pos<int(b.fixed.size()))use(b.fixed[pos][tr],3);}
total+=seen.queue.size();maxstates=max(maxstates,uint64_t(seen.queue.size()));weight_hist[weight]++;return false;}
int main(int argc,char**argv){int D=argc>1?atoi(argv[1]):31;assert(D>0&&D<=62);int old=argc>2?atoi(argv[2]):0;generate(D);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):P[0].size();assert(0<=lo&&lo<=hi&&hi<=int(P[0].size()));cout<<"D="<<D<<" old="<<old<<" patterns="<<P[0].size()<<","<<P[1].size()<<" range="<<lo<<","<<hi<<endl;uint64_t pairs=0;for(int i=lo;i<hi;i++)for(int j=0;j<int(P[1].size());j++){auto&a=P[0][i];auto&b=P[1][j];if(max(a.maxd,b.maxd)<=old||gcd(a.gcd,b.gcd)>1)continue;pairs++;if(test(a,b)){cout<<"SURVIVOR "<<i<<","<<j<<"\n";for(auto p:{a,b}){for(auto f:p.key){for(auto q:f)cout<<q[0]<<","<<q[1]<<";";cout<<" / ";}cout<<"\n";}return 1;}}cout<<"PASS pairs="<<pairs<<" states="<<total<<" maxstates="<<maxstates<<" weight_hist=";for(auto v:weight_hist)cout<<v<<",";cout<<endl;}

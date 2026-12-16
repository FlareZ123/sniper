// Exact invariant-five local input-plane census, Agent94.
// F2^6 encodes either (u,v) in F8^2 or a two-column map into F2^3.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t;
int mul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&8)a^=11;}return c;}
int pow8(int a,int e){int r=1;for(;e;e>>=1,a=mul(a,a))if(e&1)r=mul(r,a);return r;}
int tr(int a){int r=a^mul(a,a)^pow8(a,4);assert(r<2);return r;}
int dim(Mask m){int n=__builtin_popcountll(m);assert(n && !(n&(n-1)));return __builtin_ctz(n);}
Mask span_add(Mask m,int x){Mask a=m;while(a){int y=__builtin_ctzll(a);a&=a-1;m|=Mask(1)<<(x^y);}return m;}
vector<int> basis(Mask m){vector<int>b;Mask s=1;for(int x=1;x<64;x++)if((m>>x&1)&&!(s>>x&1)){b.push_back(x);s=span_add(s,x);}assert(s==m);return b;}
vector<Mask> all[7];
Mask ground[8],carrier[8],hole[2];
int eval_lambda(int l,int w){return tr(mul(l,w&7)) | (tr(mul(l,w>>3))<<1);}
int rank2(int z){int a=z&7,b=z>>3;return a&&b&&(a!=b);}
struct Eq {uint32_t m;int b;};
struct Lin {array<uint32_t,32> a{}; bool add(uint32_t m,int b){while(m){int i=31-__builtin_clz(m);uint32_t v=m|(uint32_t(b)<<31); // variables 0..29
    if(!a[i]){a[i]=v;return true;} v^=a[i];m=v&0x7fffffffU;b=v>>31;}
    return b==0;} uint32_t solve()const{uint32_t x=0;for(int i=0;i<30;i++)if(a[i]){int b=a[i]>>31;if(__builtin_parity(a[i]&0x7fffffffU&x)!=b)x|=uint32_t(1)<<i;}return x;}};
struct Group{vector<vector<Eq>> choices;};
// Exhaust every injective quotient assignment on a basis of each carrier fiber.
bool dfs(const vector<Group>& gs,int i,Lin L,uint32_t& witness){if(i==(int)gs.size()){witness=L.solve();return true;}for(const auto &ch:gs[i].choices){Lin M=L;bool ok=true;for(auto e:ch)if(!M.add(e.m,e.b)){ok=false;break;}if(ok&&dfs(gs,i+1,M,witness))return true;}return false;}
uint32_t form(int coord,int l,int ell,int t){uint32_t m=0;for(int i=0;i<t;i++)if(coord>>i&1)for(int j=0;j<6;j++)if(__builtin_parity(unsigned(ell&eval_lambda(l,1<<j))))m|=uint32_t(1)<<(6*i+j);return m;}
struct Top {Mask m;int t;array<int,64>coord{};array<vector<int>,8>sub;array<int,2>hd;int n2;};
Top top(Mask m){Top t;t.m=m;auto bs=basis(m);t.t=bs.size();for(int k=0;k<(1<<t.t);k++){int x=0;for(int i=0;i<t.t;i++)if(k>>i&1)x^=bs[i];t.coord[x]=k;}t.n2=0;for(int l=1;l<8;l++){t.sub[l]=basis(m&carrier[l]);t.n2+=(1<<t.sub[l].size())-1;}for(int h=0;h<2;h++)t.hd[h]=dim(m&hole[h]);assert(t.n2+(1<<t.hd[0])+(1<<t.hd[1])-2==(1<<t.t)-1);return t;}
struct Bot {Mask m;int d;array<int,8>proj{};array<vector<int>,8>ann;};
Bot bot(Mask m){Bot k;k.m=m;k.d=dim(m);for(int l=1;l<8;l++){int v=0;Mask s=m;while(s){int x=__builtin_ctzll(s);s&=s-1;v|=1<<eval_lambda(l,x);}k.proj[l]=v;int a=1;for(int y=1;y<4;y++){bool ok=true;for(int x=0;x<4;x++)if((v>>x&1)&&__builtin_parity(unsigned(y&x)))ok=false;if(ok&&!(a>>y&1)){k.ann[l].push_back(y);a|=1<<y;for(int z=0;z<4;z++)if(a>>z&1)a|=1<<(z^y);}}assert((int)k.ann[l].size()==2-dim(v));}return k;}
// All necessary carrier-capacity inequalities; then exact simultaneous lifts.
int test(const Top&t,const Bot&k){for(int l=1;l<8;l++)if(t.sub[l].size()>k.ann[l].size())return 0;vector<Group> gs;for(int l=1;l<8;l++){int d=t.sub[l].size(),q=k.ann[l].size();if(!d)continue;Group g;for(int a=1;a<(1<<q);a++)for(int b=(d==2?1:0);b<(d==2?(1<<q):1);b++){if(d==2&&a==b)continue;vector<Eq> ch;for(int j=0;j<d;j++)for(int i=0;i<q;i++)ch.push_back({form(t.coord[t.sub[l][j]],l,k.ann[l][i],t.t),((j?b:a)>>i)&1});g.choices.push_back(ch);}assert(!g.choices.empty());gs.push_back(g);}sort(gs.begin(),gs.end(),[](auto&a,auto&b){return a.choices.size()<b.choices.size();});uint32_t w=0;if(!dfs(gs,0,Lin{},w))return 1;
// Directly test the resulting actual two-column lifts, not just the equations.
for(int z=1;z<64;z++)if(t.m>>z&1){int u=z&7,v=z>>3;if(!u||!v)continue;int hz=0;for(int i=0;i<t.t;i++)if(t.coord[z]>>i&1)hz^=(w>>(6*i))&63;Mask ks=k.m;while(ks){int b=__builtin_ctzll(ks);ks&=ks-1;int bottom=hz^b;int im=1;for(int x=0;x<8;x++)im|=1<<(mul(u,x)^mul(v,pow8(x,2)));int a=bottom&7,c=bottom>>3;assert(!(im>>a&1)||!(im>>c&1));}}
return 2;}
int main(){all[0]={1};for(int d=1;d<=6;d++){set<Mask> s;for(auto m:all[d-1])for(int x=1;x<64;x++)if(!(m>>x&1))s.insert(span_add(m,x));all[d]=vector<Mask>(s.begin(),s.end());}int expected[]={1,63,651,1395,651,63,1};for(int d=0;d<=6;d++){assert((int)all[d].size()==expected[d]);cerr<<"subspaces "<<d<<" "<<all[d].size()<<"\n";}
for(int t=0;t<64;t++){int u=t&7,v=t>>3;if(!v)hole[0]|=Mask(1)<<t;if(!u)hole[1]|=Mask(1)<<t;if(u&&v){int x=mul(u,pow8(v,6));ground[x]|=Mask(1)<<t;int n=0;for(int l=1;l<8;l++)if(mul(l,u)==pow8(mul(l,v),4)){carrier[l]|=Mask(1)<<t;n++;for(int y=0;y<8;y++)assert(tr(mul(l,mul(u,y)^mul(v,pow8(y,2))))==0);}assert(n==1);}}
for(int i=1;i<8;i++){ground[i]|=1;carrier[i]|=1;}for(int i=1;i<8;i++){assert(dim(ground[i])==3&&dim(carrier[i])==3);for(int j=1;j<8;j++)assert(dim(ground[i]&carrier[j])==1);}assert(dim(hole[0])==3&&dim(hole[1])==3);
vector<Top> tops[7];vector<Bot> bots[4];for(int d=0;d<=6;d++)for(auto m:all[d]){tops[d].push_back(top(m));if(d<=3){bool ok=true;Mask s=m&~Mask(1);while(s){int z=__builtin_ctzll(s);s&=s-1;if(!rank2(z)){ok=false;break;}}if(ok)bots[d].push_back(bot(m));}}
for(int d=0;d<=3;d++)cerr<<"bottom pencils "<<d<<" "<<bots[d].size()<<"\n";
for(int d=0;d<=3;d++)for(int r=0;r<=(d==3?2:1);r++){int t=4+r-d;uint64_t cap=0,pass=0,fail=0;map<tuple<int,int,int>,array<uint64_t,3>> hist;for(auto &k:bots[d])for(auto &T:tops[t]){int z=test(T,k);auto key=make_tuple(T.hd[0],T.hd[1],T.n2);hist[key][z]++;if(z>=1)cap++;if(z==2)pass++;if(z==1){fail++;if(fail<=10)cerr<<"FAIL d="<<d<<" r="<<r<<" K="<<hex<<k.m<<" T="<<T.m<<dec<<"\n";}}cout<<"d="<<d<<" r="<<r<<" t="<<t<<" total="<<uint64_t(bots[d].size())*tops[t].size()<<" cap="<<cap<<" pass="<<pass<<" joint_fail="<<fail<<"\n";for(auto [key,v]:hist)if(v[1]||v[2]){auto [h0,h1,n2]=key;cout<<"  holes="<<h0<<","<<h1<<" n2="<<n2<<" fail="<<v[1]<<" pass="<<v[2]<<"\n";}}
}

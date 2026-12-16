#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint32_t;using K=uint64_t;using I=int64_t;using R=std::array<I,4>;constexpr U p=1000000009,X=984460694;constexpr R one{1,0,0,0},zero{};constexpr int budget=26;
R add(R a,R b){for(int j=0;j<4;j++)a[j]+=b[j];return a;}R sub(R a,R b){for(int j=0;j<4;j++)a[j]-=b[j];return a;}
R mul(R a,R b){I r[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)r[i+j]+=a[i]*b[j];for(int i=6;i>=4;i--){r[i-2]-=3*r[i];r[i-4]-=r[i];}return {r[0],r[1],r[2],r[3]};}
U plus(U a,U b){U x=a+b;return x>=p?x-p:x;}U minus(U a,U b){return a>=b?a-b:a+p-b;}U times(U a,U b){return K(a)*b%p;}U power(U a,U n){U b=1;for(;n;n>>=1,a=times(a,a))if(n&1)b=times(b,a);return b;}U ev(R a){I r=0;for(int j=3;j>=0;j--)r=(r*I(X)+a[j])%I(p);return (r+p)%p;}
struct Node{int n;R a;K graph;U y;};std::vector<Node>a;int prefix[40]={};
// Full open-addressed index: each bucket points to all library entries with that field image.
constexpr int H=1<<16;std::array<U,H> hashkey;std::array<int,H> first;std::vector<int> nextid;U slot(U x){U h=(x*0x9e3779b9u)>>(32-16);while(first[h]!=-1&&hashkey[h]!=x)h=(h+1)&(H-1);return h;}
using A=std::array<U,7>;A decode(U g,int n){A a{};int b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++)if(g>>b&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}U encode(const A&a,int n,const int*q){U g=0;int b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++)if(a[q[j]]>>q[i]&1)g|=1u<<b;return g;}
bool prime(const A&a,int n){U M=(1u<<n)-1;for(U s=1;s<M;s++)if((s&(s-1))){bool module=true;for(U t=M^s;t;t&=t-1){U h=a[__builtin_ctz(t)]&s;if(h&&h!=s){module=false;break;}}if(module)return false;}return true;}
bool coconnected(const A&a,int n){U all=(1u<<n)-1,seen=1,work=1;while(work){int u=__builtin_ctz(work);work&=work-1;U fresh=all&~(a[u]|seen);seen|=fresh;work|=fresh;}return seen==all;}
std::vector<U> modules(const A&a,int n){std::vector<U>out;U M=(1u<<n)-1;for(U s=1;s<M;s++)if(s&(s-1)){bool mod=true;for(U t=M^s;t;t&=t-1){U h=a[__builtin_ctz(t)]&s;if(h&&h!=s){mod=false;break;}}if(mod)out.push_back(s);}return out;}
struct Q{int n;U code;A adj;std::vector<std::pair<int,int>> pairs;std::vector<U> mods;};
std::vector<Q> quotients(int n,int mode){std::unordered_set<U>seen;std::vector<Q>out;for(U code=0;code<(1u<<(n*(n-1)/2));code++){if(seen.count(code))continue;A a=decode(code,n);if(!coconnected(a,n))continue;if(mode==0&&!prime(a,n))continue;if(mode==1&&prime(a,n))continue;int q[7];std::iota(q,q+n,0);std::vector<std::array<int,7>>aut;do{U z=encode(a,n,q);seen.insert(z);if(z==code){std::array<int,7>b{};std::copy(q,q+n,b.begin());aut.push_back(b);}}while(std::next_permutation(q,q+n));Q t{n,code,a,{},modules(a,n)};bool done[7][7]={};for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&!done[i][j]){t.pairs.push_back({i,j});for(auto z:aut)done[z[i]][z[j]]=true;}out.push_back(t);}return out;}
K tuples=0,modhits=0,degenerate=0,roots=0;bool found=false;int chosen[7]={};
struct Search{
 Q q;int u,v,s,order[7];std::vector<U> terms[4];std::array<U,1<<5> prod;std::vector<U> den,pre;std::vector<int> Bids;K local=0,localhits=0;
 Search(Q q0,int u0,int v0):q(q0),u(u0),v(v0),s(q.n-2){int j=0;for(int i=0;i<q.n;i++)if(i!=u&&i!=v)order[j++]=i;for(U t=0;t<(1u<<q.n);t++){bool cl=true;for(U z=t;z;z&=z-1){int i=__builtin_ctz(z);if(((z&(z-1))&q.adj[i])!=(z&(z-1))){cl=false;break;}}if(!cl)continue;int k=((t>>u)&1)|(((t>>v)&1)<<1);U m=0;for(int i=0;i<s;i++)if(t>>order[i]&1)m|=1u<<i;terms[k].push_back(m);}prod[0]=1;den.reserve(a.size());pre.reserve(a.size()+1);}
 void check(int i,int j,int sum,int mx){int cost=a[i].n+a[j].n+sum;if(cost>budget||a[i].n<a[j].n||a[j].n<mx)return;chosen[u]=i;chosen[v]=j;for(U M:q.mods){int wt=0;for(U t=M;t;t&=t-1)wt+=a[chosen[__builtin_ctz(t)]].n;if(wt<=10)return;}++modhits;++localhits;chosen[u]=i;chosen[v]=j;R z=zero;for(int k=0;k<4;k++)for(U t:terms[k]){R b=one;if(k&1)b=mul(b,sub(a[i].a,one));if(k&2)b=mul(b,sub(a[j].a,one));for(U w=t;w;w&=w-1)b=mul(b,sub(a[chosen[order[__builtin_ctz(w)]]].a,one));z=add(z,b);}if(z==zero){std::cout<<"WITNESS order "<<cost<<" quotient "<<q.n<<' '<<q.code<<" largest pair "<<u<<' '<<v<<'\n';for(int w=0;w<q.n;w++){auto x=a[chosen[w]];std::cout<<w<<' '<<x.n<<' '<<x.graph<<' ';for(I d:x.a)std::cout<<d<<' ';std::cout<<'\n';}std::cout<<std::flush;found=true;}}
 void lookup(U y,int j,int sum,int mx){U h=slot(y);if(first[h]<0)return;for(int i=first[h];i>=0;i=nextid[i])check(i,j,sum,mx);}
 void base(int sum,int mx){if(found)return;int bmin=std::max(1,mx),amin=1,abmin=0;for(U M:q.mods){int wt=0;for(U t=M&~((1u<<u)|(1u<<v));t;t&=t-1)wt+=a[chosen[__builtin_ctz(t)]].n;int k=((M>>u)&1)|(((M>>v)&1)<<1);if(k==0&&wt<=10)return;if(k==1)amin=std::max(amin,11-wt);if(k==2)bmin=std::max(bmin,11-wt);if(k==3)abmin=std::max(abmin,11-wt);}if(amin>10)return;bmin=std::max(bmin,abmin-10);if(abmin>budget-sum||bmin>10)return;int lo=prefix[bmin-1],hi=prefix[std::max(0,std::min({10,(budget-sum)/2,budget-sum-amin}))];if(hi<=lo)return;for(U t=1;t<(1u<<s);t++){int k=__builtin_ctz(t);prod[t]=times(prod[t&(t-1)],a[chosen[order[k]]].y);}U c[4]={};for(int k=0;k<4;k++)for(U t:terms[k])c[k]=plus(c[k],prod[t]); // c0+c1*y_u+c2*y_v+c3*y_u*y_v
 tuples+=hi-lo;local+=hi-lo;
 if(!c[3]){if(c[1]){U iv=power(c[1],p-2),t=times(minus(0,c[0]),iv),k=times(minus(0,c[2]),iv);for(int j=lo;j<hi&&!found;j++)lookup(plus(t,times(k,a[j].y)),j,sum,mx);}else{for(int j=lo;j<hi&&!found;j++)if(plus(c[0],times(c[2],a[j].y))==0){++degenerate;for(int i=prefix[a[j].n-1];i<prefix[std::min(10,budget-sum-a[j].n)]&&!found;i++)check(i,j,sum,mx);}}return;}
 den.resize(hi-lo);pre.resize(hi-lo+1);pre[0]=1;for(int j=lo;j<hi;j++){U d=plus(c[1],times(c[3],a[j].y));den[j-lo]=d;pre[j-lo+1]=times(pre[j-lo],d?d:1);}U inv=power(pre.back(),p-2);for(int j=hi-1;j>=lo&&!found;j--){U d=den[j-lo],t=plus(c[0],times(c[2],a[j].y));if(d){U iv=times(inv,pre[j-lo]);inv=times(inv,d);lookup(times(minus(0,t),iv),j,sum,mx);}else if(!t){++degenerate;for(int i=prefix[a[j].n-1];i<prefix[std::min(10,budget-sum-a[j].n)]&&!found;i++)check(i,j,sum,mx);}}
 }
 void rec(int k,int sum,int mx){if(found)return;if(k==s){base(sum,mx);return;}int left=s-k-1;for(int size=1;size<=10;size++){int m=std::max(mx,size);if(sum+size+left+2*m>budget)break;for(int j=prefix[size-1];j<prefix[size]&&!found;j++){chosen[order[k]]=j;rec(k+1,sum+size,m);}}}
};
int main(int argc,char**argv){for(U d=2;K(d)*d<=p;d++)assert(p%d);assert((power(X,4)+3*power(X,2)+1)%p==0);std::ifstream in("golden_full_lib.txt");assert(in);Node z;while(in>>z.n>>z.a[0]>>z.a[1]>>z.a[2]>>z.a[3]>>z.graph){z.y=minus(ev(z.a),1);a.push_back(z);}assert(in.eof()&&a.size()==8732);int counts[11]={};for(auto z:a){assert(z.n>=1&&z.n<=10);counts[z.n]++;}const int expected[]={0,1,2,4,9,21,54,152,471,1638,6380};for(int i=1;i<=10;i++)assert(counts[i]==expected[i]);for(int i=0;i<40;i++)prefix[i]=std::upper_bound(a.begin(),a.end(),i,[](int n,const Node&a){return n<a.n;})-a.begin();first.fill(-1);nextid.resize(a.size());for(int i=0;i<(int)a.size();i++){U h=slot(a[i].y);hashkey[h]=a[i].y;nextid[i]=first[h];first[h]=i;}
 int n=argc>1?atoi(argv[1]):5,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):100;int mode=argc>4?atoi(argv[4]):0;assert(n>=2&&n<=6&&mode>=0&&mode<=1);auto qs=quotients(n,mode);std::cout<<"prime quotients "<<qs.size()<<'\n';for(int j=0;j<(int)qs.size();j++)std::cout<<"Q "<<j<<" code "<<qs[j].code<<" pair orbits "<<qs[j].pairs.size()<<'\n';std::cout<<std::flush;auto start=std::chrono::steady_clock::now();for(int j=lo;j<std::min(hi,(int)qs.size())&&!found;j++){auto q=qs[j];for(auto [u,v]:q.pairs){Search w(q,u,v);w.rec(0,0,0);++roots;std::cout<<"DONE "<<j<<' '<<q.code<<' '<<u<<' '<<v<<" tuples "<<w.local<<" hits "<<w.localhits<<" sec "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<'\n'<<std::flush;if(found)break;}}
 std::cout<<"TOTAL roots "<<roots<<" tuples "<<tuples<<" hits "<<modhits<<" degenerate "<<degenerate<<" found "<<found<<'\n';}

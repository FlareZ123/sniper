// Exact companion checks for vertex-minor Ramsey number 6.
// g++ -O3 -std=c++17 vm6-agent20.cpp -o vm6
// ./vm6 scan 18 ; ./vm6 scan 19 ; ./vm6 scan 20
// ./vm6 extensions ; ./vm6 cores
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t; using W=uint64_t;
int wt(U x){return __builtin_popcount(x);} int par(U x){return __builtin_parity(x);}
struct Graph{int n=0; array<U,32>a{}; void join(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}};
Graph read6(string s){Graph g;g.n=s[0]-63;assert(g.n<32);int k=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1)g.join(i,j);return g;}
Graph circ(int n,U m){Graph g;g.n=n;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(m>>(min(j-i,n-j+i)-1)&1)g.join(i,j);return g;}
struct Basis{array<U,32>b{};int rank=0;U reduce(U x)const{while(x){int j=31-__builtin_clz(x);if(!b[j])break;x^=b[j];}return x;}void add(U x){x=reduce(x);if(x){b[31-__builtin_clz(x)]=x;rank++;}}};
bool decide(const Graph&g,int lim,U pending,Basis b,array<U,32>&certificate){
 if(b.rank>lim)return false;if(!pending)return true;
 int v=-1;U rows[3]{};
 for(U m=pending;m;m&=m-1){int i=__builtin_ctz(m);U s=1u<<i,z=g.a[i];if(!b.reduce(s)||!b.reduce(z)||!b.reduce(s^z)){
 certificate[i]=!b.reduce(s)?s:!b.reduce(z)?z:s^z;return decide(g,lim,pending^(1u<<i),b,certificate);}
 if(v<0){v=i;rows[0]=s;rows[1]=z;rows[2]=s^z;}}
 if(b.rank==lim)return false;
 for(U row:rows){Basis c=b;c.add(row);certificate[v]=row;if(decide(g,lim,pending^(1u<<v),c,certificate))return true;}return false;
}
bool has(const Graph&g,int k){if(g.n<k)return false;array<U,32> cert{};bool ok=decide(g,g.n-k,(1u<<g.n)-1,Basis{},cert);
 if(ok){array<U,32>b{};int rank=0;for(int i=0;i<g.n;i++){U x=cert[i];assert(x==(1u<<i)||x==g.a[i]||x==((1u<<i)^g.a[i]));while(x){int j=__builtin_ctz(x);if(b[j])x^=b[j];else{b[j]=x;rank++;break;}}}assert(rank<=g.n-k);}return ok;}
template<class F> void visit(const Graph&g,int lim,U pending,Basis b,F&mark){
 if(b.rank>lim)return;if(!pending){assert(b.rank==lim);mark(b);return;}
 int v=-1;U rows[3]{};
 for(U m=pending;m;m&=m-1){int i=__builtin_ctz(m);U s=1u<<i,z=g.a[i];if(!b.reduce(s)||!b.reduce(z)||!b.reduce(s^z)){visit(g,lim,pending^(1u<<i),b,mark);return;}if(v<0){v=i;rows[0]=s;rows[1]=z;rows[2]=s^z;}}
 if(b.rank==lim)return;for(U row:rows){Basis c=b;c.add(row);visit(g,lim,pending^(1u<<v),c,mark);}
}
vector<U> span(const Basis&b){vector<U>s{0};for(U x:b.b)if(x){size_t t=s.size();for(size_t i=0;i<t;i++)s.push_back(s[i]^x);}return s;}
struct Compat{
 const Graph&g;int N,words,lim;vector<W>adj;size_t leaves=0;
 Compat(const Graph&h,int k):g(h),N(1u<<h.n),words(N/64),lim(h.n-k),adj(size_t(N)*words,~W(0)){}
 W* row(U a){return &adj[size_t(a)*words];}
 bool edge(int a,int b){return row(a)[b/64]>>(b%64)&1;}
 void init(){auto mark=[&](const Basis&b){leaves++;auto s=span(b);vector<W>bits(words);for(U x:s)bits[x/64]|=W(1)<<(x%64);for(U x:s){auto a=row(x);for(int j=0;j<words;j++)a[j]&=~bits[j];}};visit(g,lim,(1u<<g.n)-1,{},mark);
 degree.resize(N);long long edges=0;int maxd=0,rep=0;for(int i=0;i<N;i++){rep+=edge(i,i);row(i)[i/64]&=~(W(1)<<(i%64));for(int j=0;j<words;j++)degree[i]+=__builtin_popcountll(row(i)[j]);edges+=degree[i];maxd=max(maxd,degree[i]);}assert(rep==0);cout<<"leaves "<<leaves<<" edges "<<edges/2<<" maxdeg "<<maxd<<" repeatable "<<rep<<endl;}
 vector<int>degree,cl,lowmin,lowmax,counts;vector<U>lowwords;long long calls=0;int target,best;
 bool extend(int v){for(int i=0;i<(int)cl.size();i++)for(int j=0;j<i;j++)if(!edge(cl[i]^cl[j],cl[i]^v))return false;return true;}
 void color_sort(const vector<int>&P,vector<int>&ord,vector<int>&bounds){vector<int>rest=P;int col=0;while(!rest.empty()){col++;vector<int>remaining;vector<W>avail(words);for(int v:rest)avail[v/64]|=W(1)<<(v%64);for(int v:rest){if(avail[v/64]>>(v%64)&1){ord.push_back(v);bounds.push_back(col);auto a=row(v);for(int j=0;j<words;j++)avail[j]&=~a[j];avail[v/64]&=~(W(1)<<(v%64));}else remaining.push_back(v);}rest.swap(remaining);}}
 bool update(int v,int delta){bool ok=true;int left=target-cl.size();for(size_t j=0;j<lowwords.size();j++){counts[j]+=delta*par(v&lowwords[j]);if(counts[j]>lowmax[j]||counts[j]+left<lowmin[j])ok=false;}return ok;}
 void expand(const vector<int>&P){calls++;if(best>=target)return;vector<int>ord,bounds;color_sort(P,ord,bounds);for(int i=int(ord.size())-1;i>=0;i--){if(int(cl.size())+bounds[i]<target)return;int v=ord[i];if(!extend(v))continue;cl.push_back(v);bool ok=update(v,1);if(ok){best=max(best,(int)cl.size());if(best>=target){cout<<"witness";for(int a:cl)cout<<" "<<a;cout<<endl;update(v,-1);cl.pop_back();return;}vector<int>Q;for(int j=0;j<i;j++)if(edge(v,ord[j])&&extend(ord[j]))Q.push_back(ord[j]);if(int(Q.size()+cl.size())>=target)expand(Q);}update(v,-1);cl.pop_back();if(best>=target)return;}}
 bool run(int t,int mind){target=t;best=0;calls=0;lowwords.clear();lowmin.clear();lowmax.clear();for(U x=1;x<(1u<<g.n);x++){U z=0;for(U s=x;s;s&=s-1)z^=g.a[__builtin_ctz(s)];int w=wt(x|z);int mn=max(0,mind-w),mx=min(t,w+1+t-mind);if(mn>mx)return false;if(mn>0||mx<t){lowwords.push_back(x);lowmin.push_back(mn);lowmax.push_back(mx);}}
 counts.assign(lowwords.size(),0);cout<<"target "<<t<<" distance "<<mind<<" coverage constraints "<<lowwords.size()<<endl;vector<int>P(N);iota(P.begin(),P.end(),0);sort(P.begin(),P.end(),[&](int a,int b){return degree[a]>degree[b];});expand(P);cout<<"found "<<(best>=target)<<" deepest visited "<<best<<" calls "<<calls<<endl;return best>=target;}
};
int main(int argc,char**argv){assert(argc>=2);string mode=argv[1];vector<U>expected{283,315,379,457,466,489,498,499,505};
 if(mode=="scan"){assert(argc==3);int n=stoi(argv[2]);assert(n>=18&&n<=20);vector<U>out;for(U m=0;m<(1u<<(n/2));m++)if(!has(circ(n,m),6)){out.push_back(m);cout<<"avoider "<<m<<endl;}assert(out==(n==18?expected:vector<U>{}));cout<<"n "<<n<<" avoiders "<<out.size()<<endl;}
 else if(mode=="extensions"){for(U m:expected){auto g=circ(18,m);assert(has(g,5)&&!has(g,6));vector<unsigned char>seen(1u<<g.n);size_t covered=0,leaves=0;auto mark=[&](const Basis&b){if(covered==seen.size())return;leaves++;for(U x:span(b))if(!seen[x]){seen[x]=1;covered++;}};visit(g,13,(1u<<g.n)-1,{},mark);cout<<"mask "<<m<<" covered "<<covered<<" of "<<seen.size()<<" leaves "<<leaves<<endl;assert(covered==seen.size());}}
 else if(mode=="cores"){for(string s:{"M_Chb}}~w?O@OMoN_","MAgrCnM?B_saRuu~?","MAgrCnM?B_gqzScm?","MKCiSK?oHp\\tN^u}?","MKCiSK?oHTEs}[t]_","MGaPqw?gIHZM{zJ~?","M@UeF{?KITKsc~b|_"}){cout<<s<<endl;auto g=read6(s);assert(has(g,4)&&!has(g,5));Compat c(g,4);c.init();assert(!c.run(6,7));assert(!c.run(7,8));}}
 else assert(false);
}

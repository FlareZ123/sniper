#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_set>
#include <vector>
using U=unsigned;
using Code=uint64_t;
struct G {
 int n; std::array<U,12> a{};
 U all()const{return (1u<<n)-1;}
 bool conn(U s)const{if(!s)return false;U t=s&-s,front=t;while(front){int v=__builtin_ctz(front);front&=front-1;U add=a[v]&s&~t;t|=add;front|=add;}return t==s;}
 bool clique(U s)const{while(s){int v=__builtin_ctz(s);s&=s-1;if(s&~a[v])return false;}return true;}
 bool chordal()const{U s=all();while(s){U t=s;bool ok=false;while(t){int v=__builtin_ctz(t);t&=t-1;if(clique(a[v]&s)){s^=1u<<v;ok=true;break;}}if(!ok)return false;}return true;}
 bool clawfree()const{for(int v=0;v<n;v++){U s=a[v];while(s){int x=__builtin_ctz(s);s&=s-1;U t=s&~a[x];while(t){int y=__builtin_ctz(t);t&=t-1;if(t&~a[y])return false;}}}return true;}
 void extend(U s){a[n]=s;for(int u=0;u<n;u++)if(s>>u&1)a[u]|=1u<<n;n++;}
 static G decode(int n,Code code){G g{n,{}};for(int v=1;v<n;v++)for(int u=0;u<v;u++)if(code>>(v*(v-1)/2+u)&1){g.a[u]|=1u<<v;g.a[v]|=1u<<u;}return g;}
};
using Colors=std::array<int,12>;
// Invariant equitable refinement. New colors are sorted by (old color,
// counts of neighbors in each old color); old color is retained in the key.
int refine(const G&g,Colors&c,int k){for(;;){std::array<std::pair<Code,int>,12> sig;for(int u=0;u<g.n;u++){Code s=Code(c[u])<<(4*k);for(U t=g.a[u];t;t&=t-1)s+=1ull<<(4*c[__builtin_ctz(t)]);sig[u]={s,u};}std::sort(sig.begin(),sig.begin()+g.n);int h=0;Code prev=0;for(int i=0;i<g.n;i++){if(i==0||sig[i].first!=prev)h++;c[sig[i].second]=h-1;prev=sig[i].first;}if(h==k)return h;k=h;}}
Code canon_rec(const G&g,Colors c,int k){k=refine(g,c,k);if(k==g.n){Code code=0;for(int u=0;u<g.n;u++)for(int v=u+1;v<g.n;v++)if(g.a[u]>>v&1){int x=c[u],y=c[v];if(x>y)std::swap(x,y);code|=1ull<<(y*(y-1)/2+x);}return code;}
 int sizes[12]={};for(int u=0;u<g.n;u++)sizes[c[u]]++;int chosen=-1;for(int i=0;i<k;i++)if(sizes[i]>1&&(chosen<0||sizes[i]<sizes[chosen]))chosen=i;Code best=UINT64_MAX;U tried=0;for(int u=0;u<g.n;u++)if(c[u]==chosen){bool twin=false;for(U t=tried;t;t&=t-1){int v=__builtin_ctz(t);if(((g.a[u]^g.a[v])&~((1u<<u)|(1u<<v)))==0){twin=true;break;}}if(twin)continue;tried|=1u<<u;Colors d=c;d[u]=k;best=std::min(best,canon_rec(g,d,k+1));}return best;}
Code canonical(const G&g){Colors c{};return canon_rec(g,c,1);}
struct Ans{int z,zt,zc;U w,wt,wc;};
Ans solve(const G&g){U all=g.all();bool win[4096]={};win[all]=true;Ans a{g.n,g.n,g.n,all,all,all};for(U s=all-1;s;s--){U t=s;while(t){int v=__builtin_ctz(t);t&=t-1;U w=g.a[v]&~s;if(w&&!(w&(w-1))&&win[s|w]){win[s]=true;break;}}if(!win[s])continue;int k=__builtin_popcount(s);if(k<a.z){a.z=k;a.w=s;}if(k<a.zt){bool total=true;for(t=s;t;t&=t-1)if(!(g.a[__builtin_ctz(t)]&s)){total=false;break;}if(total){a.zt=k;a.wt=s;}}if(k<a.zc&&g.conn(s)){a.zc=k;a.wc=s;}}return a;}
void printGraph(const G&g,Ans a,bool c,bool k){printf("witness n=%d chordal=%d clawfree=%d z=%d zt=%d zc=%d seeds=%u,%u,%u edges=",g.n,c,k,a.z,a.zt,a.zc,a.w,a.wt,a.wc);for(int u=0;u<g.n;u++)for(int v=u+1;v<g.n;v++)if(g.a[u]>>v&1)printf("%d-%d,",u,v);puts("");fflush(stdout);}
void test_eulerian(const std::unordered_set<Code>&old,int n){uint64_t conn=0,ch=0,cf=0,both=0,chbad=0,cfbad=0;std::unordered_set<Code> seen;bool gotch=false,gotcf=false;for(Code code:old){G g=G::decode(n-1,code);U odd=0;for(int u=0;u<g.n;u++)if(__builtin_popcount(g.a[u])&1)odd|=1u<<u;g.extend(odd);if(!g.conn(g.all()))continue;bool c=g.chordal(),k=g.clawfree();if(!c&&!k)continue;Code h=canonical(g);if(!seen.insert(h).second)continue;conn++;ch+=c;cf+=k;both+=c&&k;Ans a=solve(g);if(c&&a.zc>a.zt){chbad++;if(!gotch){printGraph(g,a,c,k);gotch=true;}}if(k&&5*a.zc>6*a.zt-2){cfbad++;if(!gotcf){printGraph(g,a,c,k);gotcf=true;}}}printf("Eulerian n=%d tested %llu unique chordal-or-clawfree; chordal=%llu clawfree=%llu both=%llu chordal_bad=%llu clawfree_bad=%llu\n",n,(unsigned long long)conn,(unsigned long long)ch,(unsigned long long)cf,(unsigned long long)both,(unsigned long long)chbad,(unsigned long long)cfbad);fflush(stdout);}
int main(int argc,char**argv){if(argc<2){fprintf(stderr,"usage: %s maxn [unrestricted]\n",argv[0]);return 2;}int maxn=atoi(argv[1]);if(maxn<2||maxn>11){fprintf(stderr,"maxn must be in [2,11]\n");return 2;}bool unrestricted=argc>2;std::unordered_set<Code> old{0};for(int n=2;n<=maxn;n++){if(n>=3&&!unrestricted)test_eulerian(old,n);if(n==maxn&&!unrestricted)break;std::unordered_set<Code> next;for(Code code:old){G p=G::decode(n-1,code);for(U s=0;s<(1u<<(n-1));s++){G g=p;g.extend(s);if(!unrestricted&&!g.chordal()&&!g.clawfree())continue;next.insert(canonical(g));}}printf("all n=%d count=%zu unrestricted=%d\n",n,next.size(),unrestricted);fflush(stdout);old.swap(next);}}

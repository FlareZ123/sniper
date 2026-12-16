// Exhaustive local augmented-kernel census, orders 7..10.
// At n=10 use bordered inverse tests to avoid canonicalizing 140M extensions.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;using Code=uint64_t;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}
using Part=vector<Mask>;using G=array<Mask,10>;
G decode(Code c,int n){G g{};int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(c>>k&1){g[i]|=1u<<j;g[j]|=1u<<i;}return g;}
Code encode(const G&g,const vector<int>&v){Code c=0;int k=0;for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++,k++)if(g[v[i]]>>v[j]&1)c|=1ULL<<k;return c;}
Part refine(const G&g,Part p){for(;;){Part q;for(Mask m:p){map<Code,Mask> by;for(Mask z=m;z;z&=z-1){int v=first(z);Code c=0;for(Mask w:p)c=c*16+pc(g[v]&w);by[c]|=1u<<v;}for(auto [c,w]:by)q.push_back(w);}if(q.size()==p.size())return q;p=move(q);}}
Code canon_rec(const G&g,Part p){p=refine(g,move(p));int a=-1;for(int i=0;i<(int)p.size();i++)if(pc(p[i])>1&&(a<0||pc(p[i])<pc(p[a])))a=i;if(a<0){vector<int>v;for(Mask m:p)v.push_back(first(m));return encode(g,v);}Code best=~0ULL;Mask cell=p[a],done=0;for(Mask z=cell;z;z&=z-1){int v=first(z);bool twin=false;for(Mask h=done;h;h&=h-1){int w=first(h);if(((g[v]^g[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;done|=1u<<v;Part q=p;q[a]=1u<<v;q.insert(q.begin()+a+1,cell^(1u<<v));best=min(best,canon_rec(g,move(q)));}return best;}
Code canon(const G&g,int n){array<Mask,10> by{};for(int i=0;i<n;i++)by[pc(g[i])]|=1u<<i;Part p;for(Mask m:by)if(m)p.push_back(m);return canon_rec(g,move(p));}
int inv(int a,int p){int r=1,e=p-2;for(;e;e>>=1,a=(long long)a*a%p)if(e&1)r=(long long)r*a%p;return r;}
int rank_aug(const G&g,int n,int a,int p){int A[11][10]{};for(int i=0;i<n;i++)for(int j=0;j<n;j++)A[i][j]=(i==j?a:((g[i]>>j)&1));for(int j=0;j<n;j++)A[n][j]=1;int r=0;for(int j=0;j<n;j++){int i=r;while(i<=n&&!A[i][j])i++;if(i>n)continue;for(int h=j;h<n;h++)swap(A[i][h],A[r][h]);int b=inv(A[r][j],p);for(int h=j;h<n;h++)A[r][h]=(long long)A[r][h]*b%p;for(i=r+1;i<=n;i++)if(A[i][j]){int k=A[i][j];for(int h=j;h<n;h++)A[i][h]=(A[i][h]-(long long)k*A[r][h]%p+p)%p;}r++;}return r;}
bool inverse9(const G&g,int a,int p,int B[9][9]){int A[9][18]{};for(int i=0;i<9;i++){for(int j=0;j<9;j++)A[i][j]=(i==j?a:(g[i]>>j&1));A[i][9+i]=1;}for(int j=0;j<9;j++){int r=j;while(r<9&&!A[r][j])r++;if(r==9)return false;for(int h=j;h<18;h++)swap(A[r][h],A[j][h]);int v=inv(A[j][j],p);for(int h=j;h<18;h++)A[j][h]=(long long)A[j][h]*v%p;for(int i=0;i<9;i++)if(i!=j&&A[i][j]){int k=A[i][j];for(int h=j;h<18;h++)A[i][h]=(A[i][h]-(long long)k*A[j][h]%p+p)%p;}}for(int i=0;i<9;i++)for(int j=0;j<9;j++)B[i][j]=A[i][j+9];return true;}
int main(int argc,char**argv){
 assert(argc>=4);int n=atoi(argv[1]),a=atoi(argv[2]),p=atoi(argv[3]),minE=argc>4?atoi(argv[4]):0;
 assert(n>=7&&n<=10&&a>0&&a<p&&p<10000);for(int i=2;i*i<=p;i++)assert(p%i);
 vector<Code> v={0};const size_t expected[]={0,1,2,4,11,34,156,1044,12346,274668};
 for(int k=2;k<=min(n,9);k++){unordered_set<Code> out;for(Code c:v){G g=decode(c,k-1);for(Mask m=0;m<(1u<<(k-1));m++){g[k-1]=m;for(int i=0;i<k-1;i++){g[i]&=~(1u<<(k-1));if(m>>i&1)g[i]|=1u<<(k-1);}out.insert(canon(g,k));}}v.assign(out.begin(),out.end());assert(v.size()==expected[k]);cerr<<k<<" graphs "<<v.size()<<"\n";}
 if(n<=9){long long count=0,bad=0;for(Code c:v){int e=__builtin_popcountll(c);if(e<minE)continue;count++;G g=decode(c,n);int r=rank_aug(g,n,a,p);if(r<n){bad++;cout<<c<<" "<<e<<" "<<r<<"\n";}}cerr<<"tested "<<count<<", rank deficient "<<bad<<"\n";return 0;}
 long long count=0,sing=0,passed=0,bad=0;unordered_set<Code> found;
 for(Code code:v){G g=decode(code,9);int B[9][9]{};bool invertible=inverse9(g,a,p,B);if(!invertible)sing++;int w[9]{};if(invertible)for(int j=0;j<9;j++)for(int i=0;i<9;i++)w[j]=(w[j]+B[i][j])%p;int sums[512]{};
 for(Mask m=0;m<512;m++){count++;if(invertible){if(m)sums[m]=(sums[m&(m-1)]+w[first(m)])%p;if(sums[m]!=1)continue;int q=0;for(Mask z=m;z;z&=z-1)for(Mask h=m;h;h&=h-1)q+=B[first(z)][first(h)];if(q%p!=a)continue;}if(__builtin_popcountll(code)+pc(m)<minE)continue;passed++;g[9]=m;for(int i=0;i<9;i++){g[i]&=~(1u<<9);if(m>>i&1)g[i]|=1u<<9;}if(rank_aug(g,10,a,p)<10){bad++;found.insert(canon(g,10));}}}
 for(Code c:found){G g=decode(c,10);cout<<c<<" "<<__builtin_popcountll(c)<<" "<<rank_aug(g,10,a,p)<<"\n";}
 cerr<<"tested "<<count<<" singular parents "<<sing<<" full rank checks "<<passed<<" bad extensions "<<bad<<" distinct bad "<<found.size()<<"\n";
}

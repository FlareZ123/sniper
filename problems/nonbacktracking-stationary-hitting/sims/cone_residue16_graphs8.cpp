// Exhaustively enumerate isomorphism classes of simple 8-vertex graphs.
// Output precisely those for which [204 I + A; 1^T] has rank < 8 mod 313.
// C++17. No external graph package.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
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
int main(){const int n=8,a=204,p=313;vector<Code> v={0};const size_t expected[]={0,1,2,4,11,34,156,1044,12346};
 for(int k=2;k<=n;k++){unordered_set<Code> out;for(Code c:v){G g=decode(c,k-1);for(Mask m=0;m<(1u<<(k-1));m++){g[k-1]=m;for(int i=0;i<k-1;i++){g[i]&=~(1u<<(k-1));if(m>>i&1)g[i]|=1u<<(k-1);}out.insert(canon(g,k));}}v.assign(out.begin(),out.end());assert(v.size()==expected[k]);cerr<<k<<" graphs "<<v.size()<<"\n";}
 long long bad=0;for(Code c:v){G g=decode(c,n);int rank=rank_aug(g,n,a,p);if(rank<n){bad++;cout<<c<<" "<<__builtin_popcountll(c)<<" "<<rank<<"\n";}}
 assert(bad==3);cerr<<"PASS: tested "<<v.size()<<" classes, rank deficient "<<bad<<"\n";
}

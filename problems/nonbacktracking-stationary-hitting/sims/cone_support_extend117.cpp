// Agent 117: A8's exact canonical support extension census, with dynamic prime buckets.
// Only the fixed prime limit has changed. Invoke with p prime; intended for moderate p.
// Exhaustive modular eigenvector support screen, C++17.
// Canonical generation adapted from cone_residue16_graphs8.cpp.
// Usage: N d beta p [parent-file [start-index]].
// No extra args: all support sizes 2..N. With parent-file, save all
// (N-1)-vertex parents, and emit the smaller support hits. With a start
// index, screen the next 20000 parents from that file at size N.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;using Code=uint64_t;using Part=vector<Mask>;using G=array<Mask,11>;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}
G decode(Code c,int n){G g{};int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(c>>k&1){g[i]|=1u<<j;g[j]|=1u<<i;}return g;}
Code encode(const G&g,const vector<int>&v){Code c=0;int k=0;for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++,k++)if(g[v[i]]>>v[j]&1)c|=1ULL<<k;return c;}
Part refine(const G&g,Part p){for(;;){Part q;for(Mask m:p){map<Code,Mask> by;for(Mask z=m;z;z&=z-1){int v=first(z);Code c=0;for(Mask w:p)c=c*16+pc(g[v]&w);by[c]|=1u<<v;}for(auto [c,w]:by)q.push_back(w);}if(q.size()==p.size())return q;p=move(q);}}
Code canon_rec(const G&g,Part p){p=refine(g,move(p));int a=-1;for(int i=0;i<(int)p.size();i++)if(pc(p[i])>1&&(a<0||pc(p[i])<pc(p[a])))a=i;if(a<0){vector<int>v;for(Mask m:p)v.push_back(first(m));return encode(g,v);}Code best=~0ULL;Mask cell=p[a],done=0;for(Mask z=cell;z;z&=z-1){int v=first(z);bool twin=false;for(Mask h=done;h;h&=h-1){int w=first(h);if(((g[v]^g[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;done|=1u<<v;Part q=p;q[a]=1u<<v;q.insert(q.begin()+a+1,cell^(1u<<v));best=min(best,canon_rec(g,move(q)));}return best;}
Code canon(const G&g,int n){array<Mask,11> by{};for(int i=0;i<n;i++)by[pc(g[i])]|=1u<<i;Part p;for(Mask m:by)if(m)p.push_back(m);return canon_rec(g,move(p));}
vector<int> inverses(int p){vector<int> inv(p);inv[1]=1;for(int i=2;i<p;i++)inv[i]=p-(long long)(p/i)*inv[p%i]%p;return inv;}
G extend(G g,int n,Mask m){g[n]=m;for(int i=0;i<n;i++)if(m>>i&1)g[i]|=1u<<n;return g;}
Mask allowed(const G&g,int n,int d){Mask m=0;for(int i=0;i<n;i++)if(pc(g[i])<d)m|=1u<<i;return m;}
// A fixed last coordinate 1 gives [beta I-A;1^T]w=[b;-1].
// The transformed left-null rows restrict b; the final eigen-equation
// b^T w=beta is tested for solvability on the remaining affine space.
// Old-coordinate nonvanishing is tested separately by the Python checker.
vector<Mask> good_masks(const G&g,int n,int d,int beta,int p,const vector<int>&inv){
 int M[12][23]{};
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)M[i][j]=(i==j?beta:((g[i]>>j&1)?p-1:0));
 for(int j=0;j<n;j++)M[n][j]=1;
 for(int i=0;i<=n;i++)M[i][n+i]=1;
 vector<int> piv;int rank=0;
 for(int j=0;j<n;j++){
  int i=rank;while(i<=n&&!M[i][j])i++;if(i>n)continue;
  for(int h=0;h<=2*n;h++)swap(M[i][h],M[rank][h]);
  int z=inv[M[rank][j]];for(int h=0;h<=2*n;h++)M[rank][h]=(long long)M[rank][h]*z%p;
  for(i=0;i<=n;i++)if(i!=rank&&M[i][j]){int k=M[i][j];for(int h=0;h<=2*n;h++)M[i][h]=(M[i][h]-(long long)k*M[rank][h]%p+p)%p;}
  piv.push_back(j);rank++;
 }
 assert(rank<=n);
 Mask allow=allowed(g,n,d);vector<vector<Mask>> by(p);
 int a=n/2;Mask lo=allow&((1u<<a)-1),hi=allow^lo;
 auto eval=[&](int row,Mask m){int z=0;for(Mask q=m;q;q&=q-1)z+=M[row][n+first(q)];return z%p;};
 for(Mask m=lo;;m=(m-1)&lo){by[eval(rank,m)].push_back(m);if(!m)break;}
 vector<Mask> out;
 for(Mask m=hi;;m=(m-1)&hi){int want=(M[rank][2*n]-eval(rank,m)+p)%p;
  for(Mask l:by[want]){Mask b=m|l;if(pc(b)>d)continue;
   bool ok=true;for(int i=rank+1;i<=n;i++)if(eval(i,b)!=M[i][2*n]){ok=false;break;}if(!ok)continue;
   int z=0;vector<int> is_piv(n);for(int i=0;i<rank;i++){is_piv[piv[i]]=1;if(b>>piv[i]&1)z+=(eval(i,b)-M[i][2*n]+p)%p;}
   z%=p;
   if(z!=beta){bool free=false;for(int j=0;j<n;j++)if(!is_piv[j]){int v=(b>>j&1);for(int i=0;i<rank;i++)if(b>>piv[i]&1)v-=M[i][j];if(v%p){free=true;break;}}if(!free)continue;}
   out.push_back(b);
  }
  if(!m)break;
 }
 return out;
}
int main(int argc,char**argv){if(argc<5||argc>7)return 2;int N=atoi(argv[1]),d=atoi(argv[2]),beta=atoi(argv[3]),p=atoi(argv[4]);assert(N<=11&&N>=2&&d<N&&beta>=0&&beta<p);auto inv=inverses(p);
 vector<Code> parents={0};
 if(argc==7){
  ifstream f(argv[5]);parents.clear();Code c;while(f>>c)parents.push_back(c);int start=atoi(argv[6]);int end=min(start+20000,(int)parents.size());unordered_set<Code> hits;for(int i=start;i<end;i++){G g=decode(parents[i],N-1);for(auto m:good_masks(g,N-1,d,beta,p,inv))hits.insert(canon(extend(g,N-1,m),N));}for(auto c:hits)cout<<N<<" "<<c<<"\n";cerr<<"chunk "<<start<<" "<<end<<" / "<<parents.size()<<" hits "<<hits.size()<<"\n";return 0;
 }
 for(int n=1;n<N;n++){
  unordered_set<Code> hits;for(auto c:parents){G g=decode(c,n);for(auto m:good_masks(g,n,d,beta,p,inv))hits.insert(canon(extend(g,n,m),n+1));}for(auto c:hits)cout<<n+1<<" "<<c<<"\n";cerr<<n+1<<" support candidates "<<hits.size()<<" parents "<<parents.size()<<"\n";
  if(n+1==N)break;
  unordered_set<Code> all;for(auto c:parents){G g=decode(c,n);auto allow=allowed(g,n,d);for(Mask m=allow;;m=(m-1)&allow){if(pc(m)<=d)all.insert(canon(extend(g,n,m),n+1));if(!m)break;}}parents.assign(all.begin(),all.end());
  if(argc==6&&n+2==N){sort(parents.begin(),parents.end());ofstream f(argv[5]);for(auto c:parents)f<<c<<"\n";cerr<<"saved "<<parents.size()<<" parents\n";break;}
 }
}

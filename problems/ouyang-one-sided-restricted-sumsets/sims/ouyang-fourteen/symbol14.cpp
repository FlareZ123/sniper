#include <bits/stdc++.h>
using namespace std;
// Exact rational row-space enumeration via primitive exterior coordinates.
// A rank-j wedge of j original equality rows represents their row space;
// its wedge with a difference gives the image in the quotient, up to scale.
constexpr int N=14,R=19,KMAX=6,PBOUND=512,LMAX=20;
using Key=array<short,LMAX>;
struct Hash{size_t operator()(const Key&a)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(short v:a)h=(h^(uint16_t(v)+0x9e3779b9ULL+(h<<6)+(h>>2)))*0xbf58476d1ce4e5b9ULL;return h;}};
int K,W,limit,partition_id,sl[7],lens[7],run[N],off[N],np;
vector<int> masks[7];int idx[7][64];
vector<pair<int,int>> maps[7][6]; // (source-index, signed output-index+1)
unordered_set<Key,Hash> seen[7];
long long nodes[7],dups[7],collision[7],overweight[7],good[7],branches[7],linePrime,exShapes,exactLine,exactPlane;
bool isprime[PBOUND+1];
set<pair<int,vector<int>>> exceptions;
int cls(int d,int p){d=abs(d);return min(d,p-d);}
Key norm(Key v){for(short x:v)if(x){if(x<0)for(short &y:v)y=-y;break;}return v;}
Key primitive(Key v){int g=0;for(int x:v)g=gcd(g,abs(x));assert(g);for(short &x:v)x/=g;return norm(v);}
Key add(const Key&a,const Key&b,int s,int l){Key v{};for(int i=0;i<l;i++){int z=a[i]+s*b[i];assert(abs(z)<32768);v[i]=z;}return v;}
void prep(){for(int j=0;j<=K;j++){masks[j].clear();fill(idx[j],idx[j]+64,-1);for(int m=0;m<(1<<K);m++)if(__builtin_popcount(m)==j){idx[j][m]=masks[j].size();masks[j].push_back(m);}}
 for(int j=0;j<K;j++)for(int k=0;k<K;k++){auto &v=maps[j][k];v.clear();for(int i=0;i<(int)masks[j].size();i++){int m=masks[j][i];if(m>>k&1)continue;int s=__builtin_popcount((unsigned)m>>(k+1))&1?-1:1;v.emplace_back(i,s*(idx[j+1][m|(1<<k)]+1));}}
 np=0;for(int i=0;i<K;i++)for(int t=0;t<lens[i];t++)run[np]=i,off[np]=t,np++;assert(np==N);
 for(int j=0;j<=K;j++){seen[j].clear();nodes[j]=dups[j]=collision[j]=overweight[j]=good[j]=branches[j]=0;}
}
vector<int> canonical(vector<int>B,int p){vector<int> best;for(int b:B)for(int s:{1,-1}){vector<int> a;for(int x:B)a.push_back((s*(x-b)+p)%p);sort(a.begin(),a.end());if(best.empty()||a<best)best=a;}return best;}
void line(const vector<Key>&pv,const vector<Key>&classes,int step){
 // If the rational pattern is not already exact modulo p, a nonzero
 // difference between signed class images is divisible by p. Every such
 // determinant has absolute value <= W*2^K <= 512 < 2p.
 int mx=0;for(const Key&v:classes)mx=max(mx,int(v[0]));if(2*mx<=256){exactLine++;return;}
 bitset<PBOUND+1> candidates;for(int i=0;i<(int)classes.size();i++)for(int j=0;j<i;j++)for(int s:{1,-1}){int d=abs(int(classes[i][0])+s*classes[j][0]);assert(d<=W*(1<<K));if(d>256&&d<=limit&&isprime[d])candidates.set(d);}
 if(candidates.none()){exactLine++;return;}linePrime++;
 for(int p=257;p<=limit;p++)if(candidates[p]){
  assert(step%p);int inv=1;while((1LL*(step%p+p)*inv)%p!=1)inv++;
  vector<int>B;for(auto&v:pv){int x=(1LL*v[0]*inv)%p;if(x<0)x+=p;B.push_back(x);}sort(B.begin(),B.end());if(unique(B.begin(),B.end())!=B.end())continue;
  int hist[PBOUND+1]={};int r=0,wm=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++){int d=cls(B[i]-B[j],p);if(!hist[d]++)r++;wm=max(wm,hist[d]);}
  if(r>R||r<18||wm!=W||hist[1]!=W)continue;
  auto can=canonical(B,p);if(exceptions.emplace(p,can).second){exShapes++;cout<<p<<' '<<r<<' '<<W;for(int x:can)cout<<' '<<x;cout<<'\n'<<flush;}
 }
}
void rec(int j,const Key&wedge){
 if(!seen[j].insert(wedge).second){dups[j]++;return;}nodes[j]++;
 if((nodes[j]&((1<<20)-1))==0){cerr<<"PROGRESS K="<<K<<" lens=";for(int i=0;i<K;i++)cerr<<lens[i]<<',';cerr<<" rank="<<j<<" nodes="<<nodes[j]<<" total="<<accumulate(nodes,nodes+K,0LL)<<" exceptions="<<exShapes<<'\n';}
 int len=masks[j+1].size();Key unit[KMAX]{};
 for(int k=0;k<K;k++)for(auto [i,z]:maps[j][k])unit[k][abs(z)-1]=(z>0?wedge[i]:-wedge[i]);
 Key zero{},step=norm(unit[0]);if(step==zero){collision[j]++;return;}
 vector<Key> pv(N);for(int i=0;i<N;i++){for(int c=0;c<len;c++){int v=off[i]*int(unit[0][c])+(run[i]?unit[run[i]][c]:0);assert(abs(v)<32768);pv[i][c]=v;}}
 vector<Key> classes;vector<int> weight;classes.reserve(91);weight.reserve(91);
 // Order differences by maximum point index; the first R+1 generic classes
 // belong to an initial run prefix, forcing a local relation whenever possible.
 for(int i=1;i<N;i++)for(int k=0;k<i;k++){
  Key v=norm(add(pv[i],pv[k],-1,len));if(v==zero){collision[j]++;return;}
  auto it=find(classes.begin(),classes.end(),v);if(it==classes.end()){classes.push_back(v);weight.push_back(1);}else{int t=it-classes.begin();if(++weight[t]>W){overweight[j]++;return;}}
 }
 if(j==K-1){line(pv,classes,unit[0][0]);return;}
 int q=classes.size();if(q<=R){good[j]++;assert(K-j<=2);exactPlane++;}
 // If q>R, some pair among the first R+1 must merge in every actual shape.
 // If q<=R, exact rational projections are covered by the pinned rational
 // census; branch through all possible additional equalities.
 q=min(q,R+1);
 vector<Key> children;children.reserve(q*q);
 for(int a=0;a<q;a++)for(int b=0;b<a;b++)for(int s:{1,-1}){
  Key v=primitive(add(classes[a],classes[b],s,len));
  // The new relation cannot kill step, any point difference, or merge the
  // already maximal step class with another generic class. The next node
  // checks these exactly; checking proportional wedge vectors here is cheap.
  children.push_back(v);
 }
 sort(children.begin(),children.end());children.erase(unique(children.begin(),children.end()),children.end());branches[j]+=children.size();
 for(auto&v:children)rec(j+1,v);
}
void partitions(int i,int rem,int last,int lo,int hi){if(i==K){if(rem)return;partition_id++;if(partition_id<lo||partition_id>hi)return;prep();cerr<<"START "<<partition_id<<" K="<<K<<" lens=";for(int j=0;j<K;j++)cerr<<lens[j]<<',';cerr<<'\n';Key v{};v[0]=1;rec(0,v);cerr<<"PASS partition="<<partition_id<<" lens=";for(int j=0;j<K;j++)cerr<<lens[j]<<',';cerr<<" nodes=";for(int j=0;j<K;j++)cerr<<nodes[j]<<',';cerr<<" dups=";for(int j=0;j<K;j++)cerr<<dups[j]<<',';cerr<<" collision=";for(int j=0;j<K;j++)cerr<<collision[j]<<',';cerr<<" overweight=";for(int j=0;j<K;j++)cerr<<overweight[j]<<',';cerr<<" good=";for(int j=0;j<K;j++)cerr<<good[j]<<',';cerr<<" exceptions="<<exShapes<<" linePrime="<<linePrime<<" exactLine="<<exactLine<<" exactPlane="<<exactPlane<<'\n';return;}
 for(int l=min(last,rem-(K-i-1));l>=max(1,(rem+K-i-1)/(K-i));l--){lens[i]=l;partitions(i+1,rem-l,l,lo,hi);}}
int main(int argc,char**argv){assert(argc>=4);W=atoi(argv[1]);K=N-W;assert(K>=2&&K<=KMAX);limit=W*(1<<K);assert(limit<=PBOUND);for(int p=2;p<=PBOUND;p++){isprime[p]=true;for(int d=2;d*d<=p;d++)if(p%d==0)isprime[p]=false;}partitions(0,N,N,atoi(argv[2]),atoi(argv[3]));cerr<<"ALL partitions="<<partition_id<<" K="<<K<<" W="<<W<<" exceptions="<<exShapes<<'\n';}

#include "order17-canonical-agent8.h"
constexpr int MAX=20;
using A=array<int,MAX>;
int C[MAX][MAX];int r,m,n;
struct Node{map<int,int> child;int cnt=0;};vector<Node> trie(1);
void insert(A w){int u=0;for(int s=1;s<=r+1;s++){auto it=trie[u].child.find(w[s]);if(it==trie[u].child.end()){int v=trie.size();trie[u].child[w[s]]=v;trie.push_back({});u=v;}else u=it->second;}trie[u].cnt++;}
void prep(string file){set<A> WV;auto graphs=outside_fast(m);ofstream out(file);for(auto a:graphs){auto adj=decode_graph(m,a);A w{};vector<bool> cl(1<<m);cl[0]=true;for(int t=1;t<(1<<m);t++){int a=__builtin_ctz(t),s=t&(t-1);if((cl[t]=cl[s]&&((adj[a]&s)==(U)s)))w[__builtin_popcount((unsigned)t)]++;}bool ok=true;for(int s=r+1;s<=m;s++)if(w[s])ok=false;if(ok)WV.insert(w);}for(auto&w:WV){insert(w);for(int s=1;s<=r;s++)out<<w[s]<<" ";out<<"\n";}cerr<<"outside vectors="<<WV.size()<<" trie nodes="<<trie.size()<<endl;}
void load(string file){ifstream f(file);A w{};while(f>>w[1]){for(int s=2;s<=r;s++)f>>w[s];insert(w);}cerr<<"trie nodes="<<trie.size()<<endl;}
long long tested=0,steps=0,profiles=0;A P;vector<A> path;
// For fixed singleton degrees, capacity of possible clique subsets whose
// intersection can lie in any prescribed degree interval.
struct Caps{unsigned short a[13][13][13]{};unsigned char vs[13]{};};
unordered_map<uint64_t,Caps> cache;const Caps* current=nullptr;
uint64_t code(const A&v){uint64_t z=0;for(int d=0;d<r;d++)z|=uint64_t(v[d])<<(4*d);return z;}
const Caps& makecap(const A&v){uint64_t z=code(v);auto it=cache.find(z);if(it!=cache.end())return it->second;Caps a;vector<int>d;for(int k=0;k<r;k++)for(int i=0;i<v[k];i++)d.push_back(k);assert((int)d.size()==m);for(int S=1;S<(1<<m);S++){int s=__builtin_popcount((unsigned)S);if(s>r)continue;int sum=0,hi=r-s;for(int T=S;T;T&=T-1){int q=d[__builtin_ctz((unsigned)T)];sum+=q;hi=min(hi,q);}int lo=max(0,sum-(s-1)*r);if(lo>hi)continue;for(int l=0;l<=hi;l++)for(int u=max(l,lo);u<=r-s;u++)a.a[s][l][u]++;}
 for(int d0=0;d0<r;d0++){int v0=0;for(int k=d0;k<r;k++)v0+=v[k];a.vs[d0]=v0;}
 return cache.emplace(code(v),a).first->second;}
// Kruskal-Katona upper bound: greedily expand c in binomial basis of rank k.
int KK(int c,int k){int ans=0,a=m;while(c>0&&k>0){while(a>=k&&C[a][k]>c)--a;if(a<k)break;c-=C[a][k];ans+=C[a][k+1];--a;--k;}return ans;}
int kk[13][600];
// Every candidate next clique count is a key in the exact outside-vector trie.
// This implies a range for the first moment of the histogram.
// Count extension inequalities for tails (shadow) hold for every threshold D.
bool rec(int s,A rem,int u,const A&old);
bool hist(int s,int d,int left,int total,int assigned,int moment,int minmom,int maxmom,A&rem,int u,const A&old,A&cur,const A&tail){
 ++steps;
 if(left<0||moment>maxmom||moment+left*d<minmom)return false;
 if(d==0){if(rem[s]<left)return false;if(s>1){int ct=left;for(int e=0;e<=r-s;e++){if(e)ct+=cur[e];if(ct>current->a[s][0][e])return false;}}int nex=rem[s+1];auto it=trie[u].child.find(nex);if(it==trie[u].child.end())return false;
  cur[0]=left;rem[s]-=left;if(rem[s]!=0){rem[s]+=left;return false;}path.push_back(cur);if(s==1)current=&makecap(cur);bool ok=rec(s+1,rem,it->second,cur);path.pop_back();rem[s]+=left;return ok;
 }
 int cap=left;for(int k=1;k<=d;k++)cap=min(cap,rem[s+k]/C[d][k]);
 int lower=0;
 if(s>1){int v=current->vs[d],M=max(0,v-s+1);cap=min({cap,M*tail[d]/s-assigned,C[v][s]-assigned,kk[s-1][tail[d]]-assigned});int z=0;for(int e=d;e<=r-s;e++){if(e>d)z+=cur[e];cap=min(cap,int(current->a[s][d][e])-z);}lower=max(0,left-int(current->a[s][0][d-1]));}

 // Weighted moments may be restricted using capacities at higher tail thresholds;
 // cap is exact, with all remaining degrees <= d-1.
 bool any=false;for(int a=lower;a<=cap;a++){if(moment+a*d>maxmom)break;if(moment+a*d+(left-a)*(d-1)<minmom)continue;cur[d]=a;for(int k=0;k<=d;k++)rem[s+k]-=a*C[d][k];if(hist(s,d-1,left-a,total,assigned+a,moment+a*d,minmom,maxmom,rem,u,old,cur,tail))any=true;for(int k=0;k<=d;k++)rem[s+k]+=a*C[d][k];}cur[d]=0;return any;
}
bool rec(int s,A rem,int u,const A&old){++tested;if(s>r){for(int k=0;k<=r;k++)if(rem[k])return false;++profiles;cout<<"PROFILE ";for(int k=0;k<=r;k++)cout<<P[k]<<" ";cout<<"\n";for(int j=0;j<(int)path.size();j++){cout<<j+1<<":";for(int d=0;d<=r-j-1;d++)cout<<" "<<path[j][d];cout<<"\n";}cout.flush();return true;}
 if(trie[u].child.empty())return false;if(s>1&&rem[s]>current->a[s][0][r-s])return false;
 if(rem[s]==0){auto it=trie[u].child.find(0);if(it==trie[u].child.end())return false;A zero{};path.push_back(zero);bool ans=rec(s+1,rem,it->second,zero);path.pop_back();return ans;}
 int minmom=max(0,rem[s+1]-trie[u].child.rbegin()->first),maxmom=rem[s+1]-trie[u].child.begin()->first;if(maxmom<minmom)return false;
 A tail{},cur{};for(int d=r-s;d>=0;d--)tail[d]=tail[d+1]+old[d]+(d==r-s?old[d+1]:0);
 return hist(s,r-s,rem[s],rem[s],0,0,minmom,maxmom,rem,u,old,cur,tail);
}
int main(int argc,char**argv){n=atoi(argv[1]);r=atoi(argv[2]);m=n-r;for(int i=0;i<MAX;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int k=1;k<=r;k++)for(int j=0;j<600;j++)kk[k][j]=KK(j,k);string file="/tmp/outside-vectors-"+to_string(m)+"-"+to_string(r)+".txt";if(ifstream(file))load(file);else prep(file);if(argc<4)return 0;ifstream f(argv[3]);assert(f);int cnt=0,pass=0,start=argc>4?atoi(argv[4]):0,end=argc>5?atoi(argv[5]):INT_MAX;while(f>>P[0]){for(int k=1;k<=r;k++)f>>P[k];int i=cnt++;if(i<start)continue;if(i>=end)break;A rem{};for(int k=0;k<=r;k++)rem[k]=P[k]-C[r][k];if(rem[1]!=m)abort();A zero{};if(rec(1,rem,trie[0].child.at(m),zero))++pass;if(cnt%100==0)cerr<<"P="<<cnt<<" pass="<<pass<<" tested="<<tested<<" steps="<<steps<<endl;}
 cerr<<"DONE "<<cnt<<" pass="<<pass<<" profiles="<<profiles<<" tested="<<tested<<" steps="<<steps<<endl;
}

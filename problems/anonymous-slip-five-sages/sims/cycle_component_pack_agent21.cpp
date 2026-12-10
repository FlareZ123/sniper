// Exact path-component packing for the cyclic-word capacity problem.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;constexpr int NV=24;constexpr uint32_t ALL=(1u<<NV)-1;
using Word=array<int,5>;using Colors=array<uint64_t,3>;
struct Token{int c,t,k;friend bool operator==(const Token&a,const Token&b){return a.c==b.c&&a.t==b.t&&a.k==b.k;}};
struct State{Word w;array<Token,5>t;vector<int> marks;};vector<State>S;array<array<pair<int,int>,5>,NV>A;array<array<int,5>,NV>edgeid;array<uint64_t,NV>incident;
struct Comp{uint32_t v,internal;Colors c;bool rootNear;int len()const{return __builtin_popcount(v);}bool operator<(const Comp&b)const{return tie(v,c,internal,rootNear)<tie(b.v,b.c,b.internal,b.rootNear);}bool operator==(const Comp&b)const{return v==b.v&&c==b.c&&internal==b.internal&&rootNear==b.rootNear;}};
vector<Comp>C;array<vector<int>,NV>byV;unordered_map<uint32_t,vector<int>>byMask;vector<int> roots;array<array<vector<int>,21>,5> match;
int code(Token x){assert(x.t&&x.k>=0);return x.c*7+1+(x.t-1)*3+x.k;}
bool compatible(const Colors&a,const Colors&b){return !(a[0]&(b[1]|b[2]))&&!(a[1]&(b[0]|b[2]))&&!(a[2]&(b[0]|b[1]));}
Colors join(Colors a,const Colors&b){for(int i=0;i<3;i++)a[i]|=b[i];return a;}
Colors wordColors(int v,int s){Colors c{};for(int i=0;i<5;i++)c[S[s].w[i]]|=1ull<<edgeid[v][i];return c;}
Token token(const Word&w,int i){int p=w[(i+2)%5],a=w[(i+1)%5],b=w[(i+4)%5],r=w[(i+3)%5];if(p==a&&b==r&&a!=b)return{w[i],1,3-a-b};if(a==b&&p!=a&&p!=r&&a!=r)return{w[i],2,a};return{w[i],0,-1};}
void setup(){for(int n=0;n<243;n++){State s;int q=n;for(int i=4;i>=0;i--){s.w[i]=q%3;q/=3;}for(int i=0;i<5;i++){s.t[i]=token(s.w,i);if(s.t[i].t){s.marks.push_back(i);match[i][code(s.t[i])].push_back(n);}}assert(s.marks.size()<=2);S.push_back(s);}map<array<int,3>,vector<pair<int,int>>> inc;Word p{0,1,2,3,4};int v=0;do{if(p[0])continue;for(int i=0;i<5;i++)inc[{p[i],p[(i+1)%5],p[(i+2)%5]}].push_back({v,i});v++;}while(next_permutation(p.begin(),p.end()));assert(v==NV&&inc.size()==60);int e=0;for(auto&[t,x]:inc){assert(x.size()==2);auto[v,i]=x[0];auto[u,j]=x[1];A[v][i]={u,j};A[u][j]={v,i};edgeid[v][i]=edgeid[u][j]=e;incident[v]|=1ull<<e;incident[u]|=1ull<<e;e++;}}
// Enumerate every directed path with matched marks and common-edge colors.
// Closing a cycle with all vertices using two marks is checked separately below.
uint64_t genNodes=0,cycleCount=0;int longest=0;vector<int> seq;
void paths(int start,int v,int s,int out,uint32_t used,uint32_t internal,Colors c,int firstIn){++genNodes;auto[u,j]=A[v][out];auto t=S[s].t[out];Token target{t.c,3-t.t,t.k};if(used>>u&1){if(u==start&&j==firstIn){/* start is an endpoint here; cycles checked separately */}return;}
 for(int z:match[j][code(target)]){auto d=wordColors(u,z);if(!compatible(c,d))continue;uint32_t n=used|(1u<<u);auto col=join(c,d);int l=__builtin_popcount(n);longest=max(longest,l);seq.push_back(u);
  if(start<u){bool near=false;if(internal&1){int k=find(seq.begin(),seq.end(),0)-seq.begin();near=(k==1||k==2||k==l-2||k==l-3);}C.push_back({n,internal,col,near});}
  if(S[z].marks.size()==2){int k=S[z].marks[0]^S[z].marks[1]^j;assert(k!=j);paths(start,u,z,k,n,internal|(1u<<u),col,firstIn);}seq.pop_back();
 }
}
void cycles(int start,int startS,int firstIn,int v,int s,int out,uint32_t used,Colors c){auto[u,j]=A[v][out];auto t=S[s].t[out];Token target{t.c,3-t.t,t.k};if(used>>u&1){if(u==start&&j==firstIn&&S[startS].t[j]==target)++cycleCount;return;}for(int z:match[j][code(target)])if(S[z].marks.size()==2){auto d=wordColors(u,z);if(!compatible(c,d))continue;int k=S[z].marks[0]^S[z].marks[1]^j;cycles(start,startS,firstIn,u,z,k,used|(1u<<u),join(c,d));}}
void generate(){for(int s=0;s<243;s++)if(S[s].marks.size()==2)for(int i:S[s].marks){int j=S[s].marks[0]^S[s].marks[1]^i;cycles(0,s,i,0,s,j,1,wordColors(0,s));}assert(cycleCount==0);for(int v=0;v<NV;v++)for(int s=0;s<243;s++){auto c=wordColors(v,s);if(s==0)C.push_back({1u<<v,0,Colors{},false});seq={v};for(int i:S[s].marks)paths(v,v,s,i,1u<<v,0,c,-1);}sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());cerr<<"components "<<C.size()<<" generation nodes "<<genNodes<<" longest "<<longest<<" cycles "<<cycleCount<<endl;
 int z=0,m=0;while(S[z].w!=Word{0,0,0,1,1})z++;while(S[m].w!=Word{0,1,0,1,2})m++;assert(S[z].marks.size()==2&&S[m].marks.size()==2);auto target=wordColors(0,z),target2=wordColors(0,m);array<uint64_t,25> hist{};
 for(int i=0;i<(int)C.size();i++){auto&c=C[i];hist[c.len()]++;byMask[c.v].push_back(i);for(uint32_t a=c.v;a;a&=a-1)byV[__builtin_ctz(a)].push_back(i);if((c.internal&1)&&c.rootNear&&(compatible(c.c,target)||compatible(c.c,target2)))roots.push_back(i);}for(int i=1;i<=longest;i++)cerr<<i<<":"<<hist[i]<<" ";cerr<<"\nroot candidates "<<roots.size()<<endl;for(auto&v:byV)sort(v.begin(),v.end(),[](int a,int b){return C[a].len()>C[b].len();});sort(roots.begin(),roots.end(),[](int a,int b){return C[a].len()>C[b].len();});}
uint64_t nodes=0,tests=0;vector<int> picked;int budget;chrono::steady_clock::time_point starttime;bool dfs(uint32_t free,const vector<int>&cand,int q,int L){++nodes;if(!free)return true;int n=__builtin_popcount(free);if(q<=0||n>q*L)return false;if(q==1){for(int k:cand){++tests;if(C[k].v==free){picked.push_back(k);return true;}}return false;}
 int minlen=max(1,n-(q-1)*L);array<int,NV>count{};int mx=0;for(int k:cand){auto&x=C[k];int len=x.len();if(len<minlen)continue;mx=max(mx,len);for(uint32_t a=x.v;a;a&=a-1)count[__builtin_ctz(a)]++;}if(mx*q<n)return false;
 int v=-1,best=INT32_MAX;for(uint32_t a=free;a;a&=a-1){int u=__builtin_ctz(a);if(count[u]<best){best=count[u];v=u;}}if(!best)return false;assert(v>=0);
 for(int k:cand){auto&x=C[k];int len=x.len();if(!(x.v>>v&1)||len<minlen)continue;uint32_t rem=free^x.v;if(!rem){picked.push_back(k);return true;}int need=max(1,n-len-(q-2)*L);vector<int>next;next.reserve(cand.size()/3);for(int j:cand){++tests;auto&y=C[j];if((y.v&x.v)||y.len()<need||!compatible(x.c,y.c))continue;next.push_back(j);}picked.push_back(k);if(dfs(rem,next,q-1,L))return true;picked.pop_back();}return false;}

int main(int argc,char**argv){setup();generate();budget=argc>1?atoi(argv[1]):4;assert(budget>=2&&budget<=11);starttime=chrono::steady_clock::now();int done=0;for(int k:roots){auto&x=C[k];int L=x.len();if(L*budget<NV)break;picked={k};vector<int>cand;int minlen=max(1,NV-L-(budget-2)*L);for(int i=0;i<(int)C.size();i++)if(!(C[i].v&x.v)&&C[i].len()<=L&&C[i].len()>=minlen&&compatible(C[i].c,x.c))cand.push_back(i);if(dfs(ALL^x.v,cand,budget-1,L)){cout<<"SAT budget "<<budget<<" picked "<<picked.size()<<" nodes "<<nodes<<" tests "<<tests<<"\n";Colors col{};uint32_t used=0;for(int i:picked){assert(!(used&C[i].v)&&compatible(col,C[i].c));used|=C[i].v;col=join(col,C[i].c);}assert(used==ALL);array<int,60> color{};for(int e=0;e<60;e++){for(int c=0;c<3;c++)if(col[c]>>e&1)color[e]=c;cout<<color[e];}cout<<"\n";int K=0;array<Word,NV>w;for(int v=0;v<NV;v++)for(int i=0;i<5;i++)w[v][i]=color[edgeid[v][i]];for(int v=0;v<NV;v++)for(int i=0;i<5;i++){auto[u,j]=A[v][i];if(u<v)continue;auto a=token(w[v],i),b=token(w[u],j);K+=bool(a.t&&b.t&&a.t!=b.t&&a.k==b.k);}assert(K>=NV-budget);cout<<"LITERAL K "<<K<<"\n";return 0;}if(++done%100==0)cerr<<"roots "<<done<<" nodes "<<nodes<<" tests "<<tests<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-starttime).count()<<endl;}cout<<"UNSAT budget "<<budget<<" roots "<<done<<" nodes "<<nodes<<" tests "<<tests<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-starttime).count()<<endl;}

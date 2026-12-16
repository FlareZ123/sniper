// Independent canonical labeling and near-Hamiltonian pruning review, Agent 11.
// Generate connected 8/9 classes using command line argument 8 or 9,
// or read connected 9 masks and generate hard 10 masks using argument 10.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
#include <map>
using namespace std; using U=uint64_t;
template<int N> U canonical(U m){
 int a[N]={}; for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
 array<int,N> c{},next{};
 for(;;){
  array<array<int,N+1>,N> sig{};
  for(int i=0;i<N;++i){sig[i][0]=c[i];for(int w=a[i];w;w&=w-1)++sig[i][1+c[__builtin_ctz(w)]];}
  auto s=sig;sort(s.begin(),s.end());auto end=unique(s.begin(),s.end());
  for(int i=0;i<N;++i)next[i]=lower_bound(s.begin(),end,sig[i])-s.begin();
  if(next==c)break;c=next;
 }
 array<int,N> p{};for(int i=0;i<N;++i)p[i]=i;
 sort(p.begin(),p.end(),[&](int i,int j){return c[i]<c[j]||(c[i]==c[j]&&i<j);});
 U best=~U(0);
 for(;;){U v=0;for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(a[p[i]]>>p[j]&1)v|=U(1)<<(j*(j-1)/2+i);best=min(best,v);
  int hi=N;bool advanced=false;while(hi>0){int lo=hi-1;while(lo>0&&c[p[lo-1]]==c[p[hi-1]])--lo;if(next_permutation(p.begin()+lo,p.begin()+hi)){advanced=true;break;}hi=lo;}if(!advanced)break;
 }return best;
}
template<int N> void extend(){U x;unordered_set<U> out;int count=0;while(cin>>x){++count;for(U s=1;s<(1<<(N-1));++s)out.insert(canonical<N>(x|(s<<((N-1)*(N-2)/2))));}vector<U> v(out.begin(),out.end());sort(v.begin(),v.end());cerr<<count<<" bases, "<<v.size()<<" classes\n";for(U m:v)cout<<m<<'\n';}
constexpr int B=9, NB=1<<B, FB=NB-1, N=10, NN=1<<N,FN=NN-1;
int a[N];
void read(U m,int n){fill(a,a+N,0);for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}}
bool biconnected(){for(int v=0;v<N;++v){int allowed=FN^(1<<v),seen=allowed&-allowed,front=seen;while(front){int x=__builtin_ctz(front);front&=front-1;int newv=a[x]&allowed&~seen;seen|=newv;front|=newv;}if(seen!=allowed)return false;}return true;}
int tour(){unsigned char dist[N*NN]={};int q[N*NN],lo=0,hi=0;q[hi++]=1;dist[1]=1;while(lo<hi){int t=q[lo++],v=t>>N,s=t&FN;if(v==0&&s==FN)return dist[t]-1;int w=a[v];while(w){int j=__builtin_ctz(w);w&=w-1;int k=(j<<N)|(s|1<<j);if(!dist[k]){dist[k]=dist[t]+1;q[hi++]=k;}}}return -1;}
int hard10(){U m;long long base=0,ham=0,ns=0,bc=0,hard=0;map<U,int> out;int deg[NB];while(cin>>m){++base;read(m,B);
 deg[0]=0;for(int s=1;s<NB;++s)deg[s]=deg[s&(s-1)]|a[__builtin_ctz(s)];
 int end[B]={}; bool isham=false;
 for(int st=0;st<B;++st){int dp0[NB]={},dp1[NB]={};dp0[1<<st]=1<<st;
  for(int s=1<<st;s<NB;++s){if(!(s>>st&1))continue;
   int n0=deg[dp0[s]];dp1[s]|=n0&s;int w=n0&~s;
   while(w){int b=w&-w;w-=b;dp0[s|b]|=b;}
   w=deg[dp1[s]]&~s;while(w){int b=w&-w;w-=b;dp1[s|b]|=b;}
  }
  if(st==0&&(dp0[FB]&a[0])){isham=true;break;}
  end[st]=(dp0[FB]|dp1[FB])&~(1<<st);
 }
 if(isham){++ham;continue;}
 bool allowed[NB]={true};
 for(int s=1;s<NB;++s){int b=s&-s,st=__builtin_ctz(b),r=s^b;allowed[s]=allowed[r]&&!(end[st]&r);if(!allowed[s]||!r)continue;
  ++ns;for(int i=0;i<B;++i)if(s>>i&1)a[i]|=1<<B; a[B]=s;
  if(biconnected()){++bc;int t=tour();if(t>=12){++hard;U k=canonical<N>(m|(U(s)<<36));auto [it,ok]=out.emplace(k,t);if(!ok&&it->second!=t)return 2;}}
  for(int i=0;i<B;++i)a[i]&=FB;a[B]=0;
 }
 }
 cerr<<"base "<<base<<" ham "<<ham<<" allowed "<<ns<<" bc "<<bc<<" hard "<<hard<<" unique "<<out.size()<<"\n";map<int,int> hist;for(auto [k,t]:out){cout<<k<<' '<<t<<'\n';++hist[t];}for(auto [t,c]:hist)cerr<<t<<" "<<c<<"\n";return 0;
}
int main(int argc,char**argv){if(argc!=2)return 1;if(argv[1][0]=='8')extend<8>();else if(argv[1][0]=='9')extend<9>();else return hard10();return 0;}

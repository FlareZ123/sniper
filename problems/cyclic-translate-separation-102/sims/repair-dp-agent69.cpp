// Exact bounded repair by memoized set cover. Agent69, based on the Agent57 neighborhood formulation.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_map>
#include <vector>
using namespace std;using U=__uint128_t;
constexpr int N=102,M=204,P=N*(N-1)/2;
int A[10]={0,1,4,43,54,71,74,85,98,100},B[10]={0,2,10,22,34,40,47,55,66,89};
bool inside[M][N],old[M];int u[P],v[P],dx[P];int n=20,target=20,seed[21];uint32_t sig[N];
U bit(int i){return U(1)<<i;}int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
struct Hash { size_t operator()(U x)const{uint64_t a=x,b=x>>64;return a^(b*0x9e3779b97f4a7c15ull+(a<<7)+(a>>3));}};
struct B204{uint64_t w[4]={};void set(int p){w[p>>6]|=1ull<<(p&63);}bool any()const{return w[0]||w[1]||w[2]||w[3];}B204 operator|(B204 y)const{B204 r;for(int j=0;j<4;j++)r.w[j]=w[j]|y.w[j];return r;}B204 operator&(B204 y)const{B204 r;for(int j=0;j<4;j++)r.w[j]=w[j]&y.w[j];return r;}};
vector<int> sep[P],opts[128];B204 support[128];vector<pair<U,int>> cm;unordered_map<U,uint8_t,Hash> memo;
long long nodes=0,patterns=0,skips=0,caps=0,rootnodes=0,cap=0;vector<int> chosen;int R;
int solve(U todo,int k){++nodes;++rootnodes;if(cap&&rootnodes>cap)return -1;if(!todo)return 1;if(!k)return 0;auto it=memo.find(todo);if(it!=memo.end()&&it->second>=k)return 0;
 int top[21]={},cnt=pc(todo);for(auto [cover,id]:cm){int gain=pc(cover&todo);if(gain==cnt){chosen.push_back(id);return 1;}for(int i=0;i<k&&gain;i++)if(gain>top[i])swap(gain,top[i]);}
 int s=0;for(int i=0;i<k;i++)s+=top[i];if(s<cnt){memo[todo]=k;return 0;}
 vector<int> obs;for(U x=todo;x;){int p=first(x);x^=bit(p);obs.push_back(p);}sort(obs.begin(),obs.end(),[](int a,int b){return opts[a].size()<opts[b].size();});
 int lb=0;B204 used;for(int p:obs)if(!(used&support[p]).any()){used=used|support[p];if(++lb>k){memo[todo]=k;return 0;}}
 int pivot=obs[0];vector<pair<U,int>> cand;for(int i:opts[pivot]){auto [cover,id]=cm[i];cand.push_back({cover&todo,id});}
 sort(cand.begin(),cand.end(),[](auto a,auto b){return pc(a.first)>pc(b.first);});vector<pair<U,int>> unique;
 for(auto [cover,id]:cand){bool dom=false;for(auto [c,j]:unique)if((cover&c)==cover){dom=true;break;}if(!dom)unique.push_back({cover,id});}
 for(auto [c,id]:unique){chosen.push_back(id);int res=solve(todo&~c,k-1);if(res==1)return 1;chosen.pop_back();if(res==-1)return -1;}
 memo[todo]=k;return 0;
}
bool root(int mask,int k){++patterns;R=0;rootnodes=0;chosen.clear();memo.clear();array<U,M> cov{};for(int p=0;p<P;p++)if((dx[p]&mask)==dx[p]){if(R>=128){++skips;return false;}for(int s:sep[p])cov[s]|=bit(R);++R;}
 U all=R==128?~U(0):bit(R)-1;cm.clear();for(int i=0;i<M;i++)if(cov[i])cm.push_back({cov[i],i});
 sort(cm.begin(),cm.end(),[](auto a,auto b){return pc(a.first)>pc(b.first);});vector<pair<U,int>> kept;for(auto [c,i]:cm){bool dom=false;for(auto [a,j]:kept)if((c&a)==c){dom=true;break;}if(!dom)kept.push_back({c,i});}cm.swap(kept);
 for(int j=0;j<R;j++){opts[j].clear();support[j]=B204{};}for(int i=0;i<(int)cm.size();i++)for(U x=cm[i].first;x;){int p=first(x);x^=bit(p);opts[p].push_back(i);support[p].set(i);}for(int j=0;j<R;j++)if(opts[j].empty())return false;
 int result=solve(all,k);if(result==-1)++caps;
 if(result==1){vector<int> sol;for(int i=0;i<n;++i)if(!(mask&(1<<i)))sol.push_back(seed[i]);for(int x:chosen)sol.push_back(x);for(int x=0;x<M && (int)sol.size()<target;++x)if(!old[x]&&find(sol.begin(),sol.end(),x)==sol.end())sol.push_back(x);if(sol.size()!=target)abort();
  for(int p=0;p<P;p++){bool s=false;for(int i:sol)s|=inside[i][u[p]]!=inside[i][v[p]];if(!s)abort();}cout<<"WITNESS";for(int x:sol)cout<<" "<<x;cout<<"\n";return true;}return false;
}
bool rec(int start,int k,int mask,int K){if(!k)return root(mask,K);for(int i=start;i<=n-k;++i)if(rec(i+1,k-1,mask|(1<<i),K))return true;return false;}
int main(int argc,char**argv){if(argc<6)return 2;n=atoi(argv[1]);target=atoi(argv[2]);int k=atoi(argv[3]),samples=atoi(argv[4]);cap=atoll(argv[5]);if(n<1||n>21||target<1||target>n||k<n-target||k>n||argc!=6+n)return 2;
 for(int i=0;i<n;i++){seed[i]=atoi(argv[6+i]);if(seed[i]<0||seed[i]>=M||old[seed[i]])return 2;old[seed[i]]=1;}
 for(int i=0;i<M;++i)for(int j=0;j<10;++j)inside[i][((i<102?A[j]:B[j])+i)%102]=true;
 for(int j=0;j<n;++j)for(int i=0;i<N;++i)if(inside[seed[j]][i])sig[i]|=1u<<j;
 int p=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){u[p]=i;v[p]=j;dx[p]=sig[i]^sig[j];for(int s=0;s<M;s++)if(!old[s]&&(inside[s][i]!=inside[s][j]))sep[p].push_back(s);++p;}
 bool r=false;if(samples==0)r=rec(0,k,0,k-(n-target));else{mt19937 gen(731+seed[0]+k);vector<int> perm(n);iota(perm.begin(),perm.end(),0);for(int j=0;j<samples;j++){shuffle(perm.begin(),perm.end(),gen);int m=0;for(int t=0;t<k;t++)m|=1<<perm[t];if(root(m,k-(n-target))){r=true;break;}}}
 cerr<<"END "<<n<<" "<<target<<" "<<k<<" patterns="<<patterns<<" nodes="<<nodes<<" skips="<<skips<<" caps="<<caps<<" found="<<r<<"\n";return r?0:1;
}

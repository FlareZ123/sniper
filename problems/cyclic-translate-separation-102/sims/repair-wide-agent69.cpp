// Agent57 neighborhood algorithm generalized by Agent69 to arbitrary seed and a specific removal mask.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
constexpr int N=102,M=204,P=N*(N-1)/2;
int A[10]={0,1,4,43,54,71,74,85,98,100},B[10]={0,2,10,22,34,40,47,55,66,89};
bool inside[M][N],old[M];int u[P],v[P],dx[P];int n=20,target=20,seed[21];uint32_t sig[N];
struct bits{
 uint64_t a=0,b=0,c=0,d=0;
 bits operator&(bits y)const{return {a&y.a,b&y.b,c&y.c,d&y.d};}
 bits operator|(bits y)const{return {a|y.a,b|y.b,c|y.c,d|y.d};}
 bits operator-(bits y)const{return {a&~y.a,b&~y.b,c&~y.c,d&~y.d};}
 bool empty()const{return !(a|b|c|d);}
 int count()const{return __builtin_popcountll(a)+__builtin_popcountll(b)+__builtin_popcountll(c)+__builtin_popcountll(d);}
 void set(int i){if(i<64)a|=1ull<<i;else if(i<128)b|=1ull<<(i-64);else if(i<192)c|=1ull<<(i-128);else d|=1ull<<(i-192);}
 int first()const{if(a)return __builtin_ctzll(a);if(b)return 64+__builtin_ctzll(b);if(c)return 128+__builtin_ctzll(c);return 192+__builtin_ctzll(d);}
};
bits cm[M],pm[256],sep[P];int req[256],R;long long nodes=0,patterns=0,skips=0,caps=0,rootnodes=0,cap=0;vector<int> chosen;
int solve(bits todo,bits allowed,int k){
 ++nodes;++rootnodes;if(cap&&rootnodes>cap)return -1;if(todo.empty())return 1;if(!k)return 0;
 int t=todo.count(), top[20]={0}, choices[256], mincnt=M+1,pivot=-1;bits a=allowed;
 while(!a.empty()){
  int x=a.first();bits s;s.set(x);a=a-s;
  int gain=(cm[x]&todo).count();if(gain==t)return chosen.push_back(x),1;
  if(gain){for(int i=0;i<k;++i)if(gain>top[i]){swap(gain,top[i]);}}
 }
 int capacity=0;for(int i=0;i<k;++i)capacity+=top[i];if(capacity<t)return 0;
 int nchoice=0;bits z=todo;
 while(!z.empty()){
  int p=z.first();bits s;s.set(p);z=z-s;
  int c=(pm[p]&allowed).count();if(!c)return 0;
  if(c<mincnt){mincnt=c;pivot=p;}
  choices[nchoice++]=p;
 }
 sort(choices,choices+nchoice,[&](int a,int b){return (pm[a]&allowed).count()<(pm[b]&allowed).count();});
 bits unionc;int lower=0;
 for(int i=0;i<nchoice;++i){bits cand=pm[choices[i]]&allowed;if((cand&unionc).empty()){unionc=unionc|cand;if(++lower>k)return 0;}}
 bits cand=pm[pivot]&allowed;vector<pair<int,int>> branch;
 while(!cand.empty()){int x=cand.first();bits b;b.set(x);cand=cand-b;branch.emplace_back(-(cm[x]&todo).count(),x);}
 sort(branch.begin(),branch.end());
 for(auto [ng,x]:branch){bits b;b.set(x);allowed=allowed-b;chosen.push_back(x);int result=solve(todo-cm[x],allowed,k-1);if(result==1)return 1;chosen.pop_back();if(result==-1)return -1;}
 return 0;
}
bool root(int mask,int k){++patterns;R=0;rootnodes=0;chosen.clear();
 for(int p=0;p<P;++p)if((dx[p]&mask)==dx[p]){if(R>=256){++skips;return false;}req[R++]=p;}
 bits all;for(int i=0;i<R;++i)all.set(i);fill(cm,cm+M,bits{});bits allowed;
 for(int j=0;j<R;++j){pm[j]=sep[req[j]];bits t=pm[j];allowed=allowed|t;while(!t.empty()){int i=t.first();bits q;q.set(i);t=t-q;cm[i].set(j);}}
 int result=solve(all,allowed,k);if(result==-1)++caps;
 if(result==1){vector<int> sol;for(int i=0;i<n;++i)if(!(mask&(1<<i)))sol.push_back(seed[i]);for(int x:chosen)sol.push_back(x);for(int x=0;x<M && (int)sol.size()<target;++x)if(!old[x]&&find(sol.begin(),sol.end(),x)==sol.end())sol.push_back(x);if(sol.size()!=target)abort();
  for(int p=0;p<P;p++){bool s=false;for(int i:sol)s|=inside[i][u[p]]!=inside[i][v[p]];if(!s)abort();}cout<<"WITNESS";for(int x:sol)cout<<" "<<x;cout<<"\n";return true;}
 return false;
}
bool rec(int start,int k,int mask,int K){if(!k)return root(mask,K);for(int i=start;i<=n-k;++i)if(rec(i+1,k-1,mask|(1<<i),K))return true;return false;}
int main(int argc,char**argv){if(argc<6)return 2;n=atoi(argv[1]);target=atoi(argv[2]);int k=atoi(argv[3]),samples=atoi(argv[4]);cap=atoll(argv[5]);if(n<1||n>21||target<1||target>n||k<n-target||k>n||argc!=6+n)return 2;
 for(int i=0;i<n;i++){seed[i]=atoi(argv[6+i]);if(seed[i]<0||seed[i]>=M||old[seed[i]])return 2;old[seed[i]]=1;}
 for(int i=0;i<M;++i)for(int j=0;j<10;++j)inside[i][((i<102?A[j]:B[j])+i)%102]=true;
 for(int j=0;j<n;++j)for(int i=0;i<N;++i)if(inside[seed[j]][i])sig[i]|=1u<<j;
 int p=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){u[p]=i;v[p]=j;dx[p]=sig[i]^sig[j];for(int s=0;s<M;s++)if(!old[s]&&(inside[s][i]!=inside[s][j]))sep[p].set(s);++p;}
 bool r=false;if(samples==0)r=rec(0,k,0,k-(n-target));else if(samples<0)r=root(-samples,k-(n-target));else{mt19937 gen(731+seed[0]+k);vector<int> perm(n);iota(perm.begin(),perm.end(),0);for(int j=0;j<samples;j++){shuffle(perm.begin(),perm.end(),gen);int m=0;for(int t=0;t<k;++t)m|=1<<perm[t];if(root(m,k-(n-target))){r=true;break;}}}
 cerr<<"END "<<n<<" "<<target<<" "<<k<<" patterns="<<patterns<<" nodes="<<nodes<<" skips="<<skips<<" caps="<<caps<<" found="<<r<<"\n";return r?0:1;
}

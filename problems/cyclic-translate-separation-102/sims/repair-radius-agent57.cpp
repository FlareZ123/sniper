// Exact bounded-neighborhood search, Agent 57, 2026-12-04.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=102,M=204,P=N*(N-1)/2;
int A[10]={0,1,4,43,54,71,74,85,98,100},B[10]={0,2,10,22,34,40,47,55,66,89};
bool inside[M][N],old[M];int u[P],v[P],dx[P];
int n=20,target=20,seed[21]={12,24,73,5,23,100,14,58,67,39,92,101,82,48,42,32,91,57,80,33};
const int good21[21]={201,134,151,20,199,98,64,130,10,77,203,171,39,86,57,76,31,72,106,172,125};
uint32_t sig[N];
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
bits cm[M],pm[256];
int req[256],R;long long nodes=0,patterns=0,roots=0;
vector<int> chosen,removed;
bool solve(bits todo,bits allowed,int k){
 ++nodes;if(todo.empty())return true;if(!k)return false;
 int t=todo.count(), top[20]={0}, choices[256], mincnt=M+1,pivot=-1;
 bits a=allowed;
 while(!a.empty()){
  int x=a.first();bits s;s.set(x);a=a-s;
  int gain=(cm[x]&todo).count();
  if(gain){for(int i=0;i<k;++i)if(gain>top[i]){swap(gain,top[i]);}}
 }
 int cap=0;for(int i=0;i<k;++i)cap+=top[i];if(cap<t)return false;
 int nchoice=0;bits z=todo;
 while(!z.empty()){
  int p=z.first();bits s;s.set(p);z=z-s;
  int c=(pm[p]&allowed).count();if(!c)return false;
  if(c<mincnt){mincnt=c;pivot=p;}
  choices[nchoice++]=p;
 }
 sort(choices,choices+nchoice,[&](int a,int b){return (pm[a]&allowed).count()<(pm[b]&allowed).count();});
 bits unionc;int lower=0;
 for(int i=0;i<nchoice;++i){bits cand=pm[choices[i]]&allowed;if((cand&unionc).empty()){unionc=unionc|cand;if(++lower>k)return false;}}
 bits cand=pm[pivot]&allowed;vector<pair<int,int>> branch;
 while(!cand.empty()){int x=cand.first();bits b;b.set(x);cand=cand-b;branch.emplace_back(-(cm[x]&todo).count(),x);}
 sort(branch.begin(),branch.end());
 for(auto [ng,x]:branch){
  bits b;b.set(x);allowed=allowed-b;chosen.push_back(x);
  if(solve(todo-cm[x],allowed,k-1))return true;
  chosen.pop_back();
 }
 return false;
}
bool root(int mask,int k){
 ++patterns;R=0;
 for(int p=0;p<P;++p)if((dx[p]&mask)==dx[p]){
  if(R>=256){cerr<<"too many req\n";exit(2);}req[R++]=p;
 }
 bits all;for(int i=0;i<R;++i)all.set(i);
 fill(pm,pm+R,bits{});fill(cm,cm+M,bits{});bits allowed;
 for(int s=0;s<M;++s)if(!old[s]){
  for(int j=0;j<R;++j)if(inside[s][u[req[j]]]!=inside[s][v[req[j]]]){cm[s].set(j);pm[j].set(s);}
  if(!cm[s].empty())allowed.set(s);
 }
 if(solve(all,allowed,k)){
  cerr<<"FOUND k="<<k<<" patterns="<<patterns<<" nodes="<<nodes<<"\n";
  vector<int> sol;for(int i=0;i<n;++i)if(!(mask&(1<<i)))sol.push_back(seed[i]);for(int x:chosen)sol.push_back(x);
  for(int x=0;x<M && (int)sol.size()<target;++x)if(find(sol.begin(),sol.end(),x)==sol.end())sol.push_back(x);
  for(int x:sol)cout<<x<<" ";cout<<"\n";return true;
 }
 if(patterns%1000==0)cerr<<"progress "<<patterns<<" nodes "<<nodes<<"\n";
 return false;
}
bool rec(int start,int k,int mask,int K,int prefix){
 if(!k)return root(mask,K);
 for(int i=start;i<=n-k;++i){if(mask==0&&prefix>=0&&i!=prefix)continue;if(rec(i+1,k-1,mask|(1<<i),K,prefix))return true;}
 return false;
}
int main(int argc,char**argv){
 if(argc<3 || (atoi(argv[1])!=20 && atoi(argv[1])!=21))return 2;
 n=atoi(argv[1]);if(n==21)copy(good21,good21+21,seed);
 for(int i=0;i<M;++i)for(int j=0;j<10;++j)inside[i][((i<102?A[j]:B[j])+i)%102]=true;
 for(int j=0;j<n;++j){old[seed[j]]=1;for(int i=0;i<N;++i)if(inside[seed[j]][i])sig[i]|=1u<<j;}
 int p=0;for(int i=0;i<N;++i)for(int j=i+1;j<N;++j){u[p]=i;v[p]=j;dx[p]=sig[i]^sig[j];++p;}
 int k=atoi(argv[2]),prefix=argc>3?atoi(argv[3]):-1;
 if(k<1 || k>5 || prefix>=n || prefix< -1)return 2;
 bool r=rec(0,k,0,k-(n-target),prefix);
 cerr<<"END "<<n<<" "<<k<<" "<<prefix<<" "<<patterns<<" "<<nodes<<" "<<r<<"\n";
 return r?0:1;
}

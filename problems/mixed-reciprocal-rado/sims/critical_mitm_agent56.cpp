// Exact CRT range-reporting and smooth-coin bitset, Agent56.
// g++ -O3 -std=c++17 -pthread critical_mitm_agent56.cpp -o critical_mitm_agent56
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <vector>
#include <thread>
#include <atomic>
#include <mutex>
using namespace std; using U=uint64_t; using W=__uint128_t;
const U S=1ull<<60;
struct G{int p,d;vector<U> h,cost,crt,weight;};
vector<G> gs,selected,rest;U upper,M=1;int w=5;
thread_local U tests=0,passed=0,leftN=0;thread_local vector<U> accepted;
struct Pair { U val,cost;};vector<Pair> rightV;vector<U> tree;size_t N=1;
int inv(int a,int p){for(int b=1;b<p;b++)if(a*b%p==1)return b;abort();}
inline U modsum(U a,U b){U v=a+b;return v>=M?v-M:v;}
void rgen(int i,U v,U c){if(i==w){rightV.push_back({v,c});return;}auto &g=selected[i];for(int h=0;h<g.p;h++){U d=c+g.weight[h];if(d<=M)rgen(i+1,modsum(v,g.crt[h]),d);}}
inline void check(U r,U cost){
 assert(r>=1&&r<=upper);tests++;U c=(W(cost)*S)/M;
 for(auto &g:rest){c+=g.cost[r%g.p];if(c>S)return;}
 accepted.push_back(r);passed++;
}
void report(size_t node,U bound,U a,U ac){
 if(tree[node]>bound)return;
 if(node>=N){size_t i=node-N;assert(i<rightV.size());check(modsum(a,rightV[i].val),ac+rightV[i].cost);return;}
 report(node*2,bound,a,ac);report(node*2+1,bound,a,ac);
}
void range(U lo,U hi,U a,U ac){
 if(lo>hi)return;
 auto l=lower_bound(rightV.begin(),rightV.end(),lo,[](const Pair&x,U v){return x.val<v;})-rightV.begin();
 auto r=upper_bound(rightV.begin(),rightV.end(),hi,[](U v,const Pair&x){return v<x.val;})-rightV.begin();
 U bound=M-ac;
 for(size_t L=l+N,R=r+N;L<R;L>>=1,R>>=1){if(L&1)report(L++,bound,a,ac);if(R&1)report(--R,bound,a,ac);}
}
void lgen(int i,U a,U c){
 if(i==(int)selected.size()){
  leftN++;
  U lo=(M+1-a)%M,hi=(M+upper-a)%M;
  if(lo<=hi)range(lo,hi,a,c);else{range(lo,M-1,a,c);range(0,hi,a,c);}return;
 }
 auto &g=selected[i];for(int h=0;h<g.p;h++){U d=c+g.weight[h];if(d<=M)lgen(i+1,modsum(a,g.crt[h]),d);}
}
void search(const char*file,int nt){
 ifstream f(file);int n;f>>n>>upper;assert(f&&n>0&&upper>0&&nt>0);
 for(int i=0;i<n;i++){G g;f>>g.p>>g.d;for(int a=0;a<g.p;a++){U h;f>>h;assert(f&&h<(U)g.p*g.d);g.h.push_back(h);g.cost.push_back((W(S)*h)/(g.p*g.d));}gs.push_back(move(g));}
 vector<int> ps={59,61,67,71,73,79,83,89,97};
 for(int p:ps){auto it=find_if(gs.begin(),gs.end(),[&](const G&g){return g.p==p;});assert(it!=gs.end()&&it->d==1);selected.push_back(*it);M*=p;}
 assert(upper<M&&M<(1ull<<63));
 for(auto &g:gs)if(find(ps.begin(),ps.end(),g.p)==ps.end())rest.push_back(g);
 for(auto &g:selected){g.crt.resize(g.p);g.weight.resize(g.p);vector<int> seen(g.p);for(int a=0;a<g.p;a++){U h=g.h[a];assert(h<(U)g.p&&!seen[h]++);g.crt[h]=(W(a)*(M/g.p)*inv(M/g.p%g.p,g.p))%M;g.weight[h]=h*(M/g.p);}}
 rgen(0,0,0);sort(rightV.begin(),rightV.end(),[](auto&x,auto&y){return x.val<y.val;});while(N<rightV.size())N*=2;tree.assign(2*N,M+1);for(size_t i=0;i<rightV.size();i++)tree[N+i]=rightV[i].cost;for(size_t i=N;i-->1;)tree[i]=min(tree[2*i],tree[2*i+1]);
 cerr<<"right records "<<rightV.size()<<" M "<<M<<" upper "<<upper<<"\n";
 atomic<int> nextH(0);mutex mu;U allL=0,allT=0,allP=0;vector<U> allA;vector<thread> threads;
 for(int j=0;j<nt;j++)threads.emplace_back([&]{auto &g=selected[w];for(;;){int h=nextH.fetch_add(1);if(h>=g.p)break;lgen(w+1,g.crt[h],g.weight[h]);}lock_guard<mutex>lk(mu);allL+=leftN;allT+=tests;allP+=passed;allA.insert(allA.end(),accepted.begin(),accepted.end());});
 for(auto&th:threads)th.join();sort(allA.begin(),allA.end());assert(adjacent_find(allA.begin(),allA.end())==allA.end());for(U r:allA)cout<<r<<'\n';cerr<<"left records "<<allL<<" exact wheel pairs "<<allT<<" group survivors "<<allP<<"\n";
}
void shift_or(vector<U>&bits,U shift,U D){U words=shift/64,sh=shift%64;for(U i=bits.size();i-->words;){U x=bits[i-words]<<sh;if(sh&&i>words)x|=bits[i-words-1]>>(64-sh);bits[i]|=x;}if(D%64)bits.back()&=(1ULL<<(D%64))-1;}
void smooth(const char*file){ifstream f(file);U D;int n,k;f>>D>>n>>k;assert(f&&D>0&&n>=0&&k>=0);vector<U>a((D+63)/64);a[0]=1;for(int i=0;i<n;i++){U w;f>>w;assert(f&&w>0);for(;w<D;w*=2){shift_or(a,w,D);if(w>=(D+1)/2)break;}}
 for(int i=0;i<k;i++){U r,t;f>>r>>t;assert(f&&t<D);cout<<r<<" "<<t<<" "<<((a[t/64]>>(t%64))&1)<<"\n";}}
int main(int argc,char**argv){if(argc<3)return 2;string mode=argv[1];if(mode=="search")search(argv[2],argc>3?atoi(argv[3]):1);else if(mode=="smooth")smooth(argv[2]);else return 2;}

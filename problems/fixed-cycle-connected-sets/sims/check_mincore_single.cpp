// g++ -O3 -std=c++17 check_mincore_single.cpp -o check_mincore_single
// python3 enum_max_kernels.py | ./check_mincore_single
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <vector>
#include <map>
#include <tuple>
using namespace std; using U=uint64_t;
struct Edge{int u,v,l;};
map<tuple<int,int,int,int>,int> results;
U total_all=0;
struct Check{
 int q,b,E,cap,s,t;vector<Edge>e;U total=0,chall=0;
 U binom(int n){return U(n)*(n-1)/2;}
 U count(){
 int Smax=1<<b;U T[128],cross[128],F[128],all=0;
 for(auto x:e)all+=x.l*(x.l+1)/2;
 for(int S=0;S<Smax;S++){U t=1,c=1;for(auto x:e){int k=(S>>x.u&1)+(S>>x.v&1);if(k==2)t*=1+x.l*(x.l+1)/2;else if(k==1)c*=x.l+1;}T[S]=t;cross[S]=c;}
 F[0]=0;
 for(int S=1;S<Smax;S++){U f=T[S];int low=S&-S;
 for(int sub=(S-1)&S;sub;sub=(sub-1)&S){if(!(sub&low))continue;int rest=S^sub;U w=1;for(auto x:e)if(((sub>>x.u&1)&&(rest>>x.v&1))||((sub>>x.v&1)&&(rest>>x.u&1))){w*=x.l*(x.l+1)/2;if(!w)break;}U z=F[sub]*T[rest]*w;assert(f>=z);f-=z;}
 F[S]=f;all+=f*cross[S];}
 return all;
 }
 pair<U,U> brute(int m){
 vector<unsigned>adj(m);auto add=[&](int a,int c){adj[a]|=1u<<c;adj[c]|=1u<<a;};int k=b;
 for(auto x:e){int u=x.u;for(int j=0;j<x.l;j++){add(u,k);u=k++;}add(u,x.v);}assert(k==m);
 vector<U>root(m);U N=0;for(unsigned S=1;S<(1u<<m);S++){
 unsigned reached=S&-S,front=reached;
 while(front){int v=__builtin_ctz(front);front&=front-1;unsigned more=adj[v]&S&~reached;reached|=more;front|=more;}
 if(reached!=S)continue;N++;for(unsigned tmp=S;tmp;tmp&=tmp-1)root[__builtin_ctz(tmp)]++;
 }
 return {N,*min_element(root.begin(),root.end())};
 }
 void test(int lsum){int m=b+lsum;++total;U N=count(),exc=N-binom(m+1);if((long long)exc-s*m>t)return;++chall;auto [N2,r]=brute(m);assert(N==N2);int R=int(r)-m;results[{q,m,int(N),R}]++;cout<<"C "<<q<<" "<<m<<" "<<N<<" "<<R<<" "<<b<<" "<<E;for(auto x:e)cout<<" "<<x.u<<" "<<x.v<<" "<<x.l;cout<<"\n";
 }
 void gen(int i,int ls){if(i==E){test(ls);return;}int lo=0;if(i&&e[i].u==e[i-1].u&&e[i].v==e[i-1].v)lo=max(1,e[i-1].l);for(int l=lo;l<=cap-b-ls;l++){e[i].l=l;gen(i+1,ls+l);}}
 void run(){sort(e.begin(),e.end(),[](auto a,auto b){return a.u!=b.u?a.u<b.u:a.v<b.v;});E=e.size();if(q==6){cap=13;s=6;t=-7;}else if(q==7){cap=7;s=4;t=-11;}else if(q==10){cap=15;s=7;t=-7;}else return;gen(0,0);total_all+=total;cerr<<q<<" "<<b<<" total="<<total<<" challengers="<<chall<<"\n";}
};
int main(){string line;while(getline(cin,line)){if(line.empty()||line[0]!='K')continue;istringstream s(line);char k;int q,b,g;s>>k>>q>>b>>g;Check C;C.q=q;C.b=b;for(int z=0;z<g;z++){int i,j,m;s>>i>>j>>m;for(int t=0;t<m;t++)C.e.push_back({i,j,0});}C.run();}
 map<tuple<int,int,int,int>,int> expected={
 {{6,5,26,7},1},{{6,5,27,8},1},{{6,6,42,12},1},{{6,6,43,13},3},{{6,6,45,15},1},{{6,6,47,15},2},{{6,7,63,19},2},{{7,4,15,4},1},
 {{10,6,46,14},1},{{10,6,47,15},1},{{10,6,49,16},1},{{10,6,52,19},1}};
 assert(total_all==38564&&results==expected);cerr<<"PASS 38564 assignments, 16 challengers\n";
}

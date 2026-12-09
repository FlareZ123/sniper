#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=unsigned long long;using B=array<U,17>;using W=__uint128_t;
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);}int pc(W x){return pc((U)x)+pc((U)(x>>64));} int low(W x){return (U)x?low((U)x):64+low((U)(x>>64));}
bool dis(const B&a,const B&b){for(int i=0;i<17;i++)if(a[i]&b[i])return false;return true;}
int main(int argc,char**argv){int maxr=argc>1?atoi(argv[1]):34;ifstream f("c5-data.txt"),g("c5-groups.txt");int n,k,ng;f>>n>>k;vector<int> reg(k);for(int&x:reg)f>>x;vector<U> m(n);vector<B> b(n);for(int i=0;i<n;i++){f>>m[i];b[i].fill(0);for(int j=0,x;j<18;j++){f>>x;b[i][x/64]|=1ULL<<(x%64);}}g>>ng;vector<vector<int>>groups(ng);vector<U>a;for(int i=0;i<ng;i++){g>>k;groups[i].resize(k);for(int&x:groups[i])g>>x;a.push_back(m[groups[i][0]]);for(int x:groups[i])assert(m[x]==a.back());}
assert(f&&g&&n==15718&&reg.size()==58&&ng==870);
set<U> maskset(a.begin(),a.end());assert(maskset.size()==a.size());
auto rot=[](U y){return ((y<<1)&((1ULL<<58)-1))|(y>>57);};
for(U x:a){assert(pc(x)==14||pc(x)==15||pc(x)==16||pc(x)==18);assert(maskset.count(rot(x)));}
for(int i=0;i<ng;i++)for(int j=0;j<i;j++)assert(pc(a[i]|a[j])>=22);
vector<int> cap(ng); for(int i=0;i<ng;i++){int k=groups[i].size();assert(k==18);vector<U>e(k);for(int x=0;x<k;x++)for(int y=x+1;y<k;y++)if(dis(b[groups[i][x]],b[groups[i][y]])){e[x]|=1ULL<<y;e[y]|=1ULL<<x;}auto calc=[&](auto&&self,U c,int d)->void{if(d+pc(c)<=cap[i])return;cap[i]=max(cap[i],d);while(c){int x=low(c);c^=1ULL<<x;self(self,c&e[x],d+1);}};calc(calc,(1ULL<<k)-1,0);assert(cap[i]<=9||pc(a[i])==18);}
 map<pair<int,int>,long long> hist,pruned,found;long long nodes=0, leaves=0, extendible=0, unextended=0, omitted=0;vector<int> st;
auto test=[&](U mask)->void{int w=pc(mask),t=w-3;auto key=make_pair(w,(int)st.size());hist[key]++;if(st.size()==1)return; // analytic separate
 if(st.size()==2 && (a[st[0]]&a[st[1]]))return; // b_i+b_j <=18, w>=22
 if(st.size()==2)return; // disjoint types fill independently or at most 9 if internal overlap; see proof
 int csum=0;for(int i:st)csum+=cap[i];if(csum<t){pruned[key]++;return;}
 if(st.size()==3 && w>=31 && w<36){ // connected graph path or triangle: bound 27; disconnected: no deficit 3
   pruned[key]++;return;
 }
 vector<int> v;for(int i:st)for(int x:groups[i])v.push_back(x);int N=v.size();assert(N<=128);vector<W> ed(N);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(dis(b[v[i]],b[v[j]])){ed[i]|=W(1)<<j;ed[j]|=W(1)<<i;}
 // greedy coloring of the candidate graph gives an upper bound on clique size, branch on reverse colors
 vector<int> sol;auto dfs=[&](auto&&self,W cand,int depth)->bool{nodes++;if(depth>=t){U used=0;for(int x:sol)used|=m[v[x]];if(used!=mask){omitted++;return false;}leaves++;W ext=N==128?~W(0):(W(1)<<N)-1;for(int x:sol)ext&=ed[x];if(ext){extendible++;return false;}unextended++;if(unextended<=5){cerr<<"ORBIT-MAXIMAL "<<w<<" types";for(int i:st)cerr<<" "<<i;cerr<<" clique";for(int x:sol)cerr<<" "<<v[x];cerr<<"\n";}return true;}if(depth+pc(cand)<t)return false;vector<int>order,col;W remaining=cand;int c=0;while(remaining){c++;W av=remaining;while(av){int x=low(av);W bit=W(1)<<x;order.push_back(x);col.push_back(c);remaining^=bit;av&=remaining&~ed[x];}}for(int i=(int)order.size()-1;i>=0;i--){if(depth+col[i]<t)return false;int x=order[i];W bit=W(1)<<x;sol.push_back(x);if(self(self,cand&ed[x],depth+1))return true;sol.pop_back();cand^=bit;}return false;};
 if(dfs(dfs,N==128?~W(0):(W(1)<<N)-1,0)){found[key]++;if(found[key]<=10){cerr<<"FOUND "<<w<<" types";for(int i:st)cerr<<" "<<i;cerr<<" clique";for(int i:sol)cerr<<" "<<v[i];cerr<<"\n";}}else pruned[key]++;
};
auto go=[&](auto&&self,U mask,const vector<int>&cand)->void{test(mask);for(int i:cand){U u=mask|a[i];if(pc(u)>maxr)continue;vector<int>next;for(int j:cand)if(j>i&&pc(u|a[j])<=maxr)next.push_back(j);st.push_back(i);self(self,u,next);st.pop_back();}};int cnt=0;for(int i=0;i<ng;i++){U x=a[i],y=x;bool rep=true;for(int z=0;z<57;z++){y=((y<<1)&((1ULL<<58)-1))|(y>>57);if(y<x)rep=false;}if(!rep)continue;int anchor=cnt++;if(argc>2 && atoi(argv[2])!=anchor)continue;vector<int>cand;for(int j=0;j<ng;j++)if(i!=j&&pc(x|a[j])<=maxr)cand.push_back(j);st.push_back(i);go(go,x,cand);st.pop_back();}assert(cnt==15);if(argc>2)assert(0<=atoi(argv[2])&&atoi(argv[2])<cnt);cout<<"R "<<maxr<<" DFS nodes "<<nodes<<" leaves "<<leaves<<" extendible "<<extendible<<" unextended "<<unextended<<" omitted "<<omitted<<"\n";for(auto [k,v]:hist)cout<<k.first<<" "<<k.second<<" "<<v<<" "<<pruned[k]<<" "<<found[k]<<"\n";
}

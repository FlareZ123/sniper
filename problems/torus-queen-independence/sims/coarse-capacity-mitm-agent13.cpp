#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
const U S=0x1111111111111111ULL,H=0x8888888888888888ULL;
U reduce(U a){U t=((a+S)&H)>>3;return a-7*t;}
U add(U a,U b){return reduce(a+b);}
U neg(U a){return reduce(7*S-a);}
struct Node{U key,inds;bool operator<(const Node&b)const{return key<b.key||(key==b.key&&inds<b.inds);}};
int N,m,budget=36,cap=23;U target;vector<int>mods,rhs,weights;vector<U>keys;vector<vector<int>>col;vector<Node>tab[24];
void gen(int i,int w,U z,U inds,int k){tab[w].push_back({z,inds});for(int j=i;j<N;j++)if(w+weights[j]<=cap){assert(k<6&&j<511);gen(j,w+weights[j],add(z,keys[j]),inds|((U)(j+1)<<(9*k)),k+1);}}
vector<int>decode(U x){vector<int>v;while(x){v.push_back((x&511)-1);x>>=9;}return v;}
int main(){cin>>N>>m>>target;mods.resize(m);rhs.resize(m);weights.resize(N);keys.resize(N);col.resize(N,vector<int>(m));for(int&x:mods)cin>>x;for(int&x:rhs)cin>>x;for(int i=0;i<N;i++){cin>>weights[i]>>keys[i];for(int&x:col[i])cin>>x;}assert(cin&&N<511);gen(0,0,0,0,0);for(int c=0;c<=cap;c++){sort(tab[c].begin(),tab[c].end());cerr<<c<<" "<<tab[c].size()<<"\n";}set<vector<int>>sol;long long filter=0;
 for(int c=budget-cap;c<=budget/2;c++)for(auto a:tab[c]){U q=add(target,neg(a.key));auto&v=tab[budget-c];auto lo=lower_bound(v.begin(),v.end(),Node{q,0});for(;lo!=v.end()&&lo->key==q;lo++){filter++;auto x=decode(a.inds),y=decode(lo->inds);x.insert(x.end(),y.begin(),y.end());sort(x.begin(),x.end());bool ok=true;for(int j=0;j<m;j++){int s=0;for(int i:x)s+=col[i][j];if(s%mods[j]!=rhs[j]){ok=false;break;}}if(ok)sol.insert(x);}}
 cerr<<"FILTER "<<filter<<" SOLUTIONS "<<sol.size()<<"\n";for(auto v:sol){for(int i:v)cout<<i<<" ";cout<<"\n";}
}

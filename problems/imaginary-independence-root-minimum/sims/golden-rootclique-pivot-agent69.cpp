#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using L=int64_t;using I=__int128_t;
struct K{U a,b;bool operator==(const K&o)const{return a==o.a&&b==o.b;}};U ma,mb;
K add(K x,K y){U a=x.a+y.a,b=x.b+y.b;return {a>=ma?a-ma:a,b>=mb?b-mb:b};}
K sub(K x,K y){return {x.a>=y.a?x.a-y.a:ma-y.a+x.a,x.b>=y.b?x.b-y.b:mb-y.b+x.b};}
struct KH{size_t operator()(const K&k)const{U h=k.a*0x9e3779b97f4a7c15ull+k.b;h^=h>>30;h*=0xbf58476d1ce4e5b9ull;h^=h>>27;h*=0x94d049bb133111ebull;return h^(h>>31);}};
struct Row{L slack;int cost;K k;int id;};
struct H{K k;L slack;int cost,last,prev;};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int B,n;L R;K z;cin>>B>>R>>n>>ma>>mb>>z.a>>z.b;assert(ma<(1ull<<62)&&mb<(1ull<<62));vector<Row>a(n);for(auto&r:a)cin>>r.slack>>r.cost>>r.k.a>>r.k.b>>r.id;for(int i=1;i<n;i++)assert(a[i-1].slack<=a[i].slack);L half=R/2;vector<H> hs;hs.push_back({{0,0},0,0,-1,-1});
function<void(int,L,int,K,int)>dfs=[&](int i,L sl,int cost,K k,int prev){for(int j=i;j<n&&a[j].slack<=half-sl;j++){if(a[j].cost>B-cost)continue;int p=hs.size();if(p==INT_MAX)abort();hs.push_back({add(k,a[j].k),sl+a[j].slack,cost+a[j].cost,j,prev});dfs(j,sl+a[j].slack,cost+a[j].cost,hs.back().k,p);}};dfs(0,0,0,{0,0},0);cerr<<"halves "<<hs.size()<<"\n";
vector<int> order(hs.size());iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int x,int y){return hs[x].slack<hs[y].slack;});U look=0;for(int j=0;j<n;j++){L bound=min(half,(R-a[j].slack)/2);if(bound<0)continue;auto end=upper_bound(order.begin(),order.end(),bound,[&](L x,int y){return x<hs[y].slack;});look+=end-order.begin();}cerr<<"lookup bound "<<look<<"\n";if(argc>1&&string(argv[1])=="count")return 0;
unordered_map<K,vector<int>,KH> by;by.reserve(hs.size()*2);for(int i=0;i<(int)hs.size();i++)by[hs[i].k].push_back(i);cerr<<"distinct "<<by.size()<<"\n";
U tests=0,hits=0;auto emit=[&](int j,int i,int k){cout<<"candidate";if(j>=0)cout<<" "<<a[j].id;auto rec=[&](int t){while(t>0){cout<<" "<<a[hs[t].last].id;t=hs[t].prev;}};rec(i);rec(k);cout<<"\n";hits++;};if(z.a==0&&z.b==0)emit(-1,0,0);
for(int j=0;j<n;j++){auto&r=a[j];L bound=min(half,(R-r.slack)/2);if(bound<0||r.cost>B)continue;K target=sub(z,r.k);for(int i:order){const H&h=hs[i];if(h.slack>bound)break;if(h.last>j||h.cost+r.cost>B)continue;K need=sub(target,h.k);tests++;auto it=by.find(need);if(it==by.end())continue;for(int k:it->second){const H&t=hs[k];if(t.last>j||t.slack<h.slack||t.slack+h.slack+r.slack>R||t.cost+h.cost+r.cost>B)continue;emit(j,i,k);}}}
cerr<<"tests "<<tests<<" hits "<<hits<<"\n";
}

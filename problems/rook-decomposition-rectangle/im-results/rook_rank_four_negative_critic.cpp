// Critic, 2026-12-05. Exact negative checker for the rank-four rook boundary.
// g++ -O3 -std=c++17 rook_rank_four_negative_critic.cpp -o /tmp/rook-neg
// /tmp/rook-neg
// All arithmetic is integer; assertions are required (do NOT use -DNDEBUG).
// The only mathematical shortcuts are: a forest has line-graph rank <=1;
// Q(3,3) has rank >=3; Q(5,6) has rank >=4 (independent Python replay).
// For rank <= k, a leaf-terminal routing tree must have every crossing
// graph's line-graph rank <= k-1. Equal-neighborhood twins are compressed.
// At the top, root at a weighted centroid; below it try every binary split.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <array>
#include <set>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using V=vector<int>;using Mask=uint32_t;
struct G {V w,side; vector<Mask> adj; int n() const{return w.size();} int order()const{return accumulate(w.begin(),w.end(),0);} };
G sub(const G&g,Mask S){G h; V ids;for(int i=0;i<g.n();i++)if(S>>i&1){ids.push_back(i);h.w.push_back(g.w[i]);h.side.push_back(g.side[i]);}for(int i:ids){Mask m=0;for(int j=0;j<(int)ids.size();j++)if(g.adj[i]>>ids[j]&1)m|=1u<<j;h.adj.push_back(m);}return h;}
G norm(G g){ // remove isolates and coalesce same-side twins
 Mask S=0;for(int i=0;i<g.n();i++)if(g.adj[i])S|=1u<<i;g=sub(g,S);
 for(int i=0;i<g.n();i++)for(int j=i+1;j<g.n();){if(g.side[i]==g.side[j]&&g.adj[i]==g.adj[j]){g.w[i]+=g.w[j];g=sub(g,((1u<<g.n())-1)^(1u<<j));}else j++;}return g;
}
vector<Mask> comps(const G&g){vector<Mask> out;Mask rem=(1u<<g.n())-1;while(rem){Mask t=rem&-rem, S=t;while(t){int i=__builtin_ctz(t);t&=t-1;Mask a=g.adj[i]&~S;S|=a;t|=a;}out.push_back(S);rem&=~S;}return out;}
bool forest(const G&g){ // edge count = |V|-components for a simple forest
 long long m=0;for(int i=0;i<g.n();i++)for(int j=i+1;j<g.n();j++)if(g.adj[i]>>j&1)m+=g.w[i]*g.w[j];int c=0;for(auto S:comps(g)){int i=__builtin_ctz(S);c+=(g.adj[i]==0?g.w[i]:1);}return m==g.order()-c;
}
G cross(const G&g,const V&S,const V&A){G h;V type,grp;for(int t=0;t<g.n();t++){int ns[3]={A[t],S[t]-A[t],g.w[t]-S[t]};for(int c=0;c<3;c++)if(ns[c]){h.w.push_back(ns[c]);h.side.push_back(g.side[t]);type.push_back(t);grp.push_back(c);}}assert(h.n()<32);for(int i=0;i<h.n();i++){Mask a=0;for(int j=0;j<h.n();j++)if(grp[i]!=grp[j]&&(g.adj[type[i]]>>type[j]&1))a|=1u<<j;h.adj.push_back(a);}return h;}
bool crossforest(const G&g,const V&s,const V&a){
 int w[96]={};int n=g.n()*3;assert(n<=96);int p[96];for(int i=0;i<n;i++)p[i]=i;
 for(int i=0;i<g.n();i++){w[3*i]=a[i];w[3*i+1]=s[i]-a[i];w[3*i+2]=g.w[i]-s[i];}
 // type-edge cycles or doubled twins with two neighbors are sufficient and necessary
 int deg[96]={};auto root=[&](int i){while(i!=p[i])i=p[i];return i;};
 for(int i=0;i<g.n();i++)for(int j=i+1;j<g.n();j++)if(g.adj[i]>>j&1)for(int x=0;x<3;x++)for(int y=0;y<3;y++)if(x!=y&&w[3*i+x]&&w[3*j+y]){int u=3*i+x,v=3*j+y;deg[u]+=w[v];deg[v]+=w[u];if((w[u]>=2&&deg[u]>=2)||(w[v]>=2&&deg[v]>=2))return false;int r=root(u),t=root(v);if(r==t)return false;p[r]=t;}
 return true;
}
bool biclique(const G&g,int a,int b){
 // Enumerate supports of a-side vertices, then count their common neighbors.
 for(int side=0;side<2;side++){V ids;for(int i=0;i<g.n();i++)if(g.side[i]==side)ids.push_back(i);int q=ids.size();for(int S=1;S<(1<<q);S++){int n=0;Mask m=(1u<<g.n())-1;for(int j=0;j<q;j++)if(S>>j&1){n+=g.w[ids[j]];m&=g.adj[ids[j]];}if(n<a||__builtin_popcount((unsigned)S)>a)continue;int c=0;while(m){int i=__builtin_ctz(m);m&=m-1;c+=g.w[i];}if(c>=b)return true;}}
 return false;
}
bool k33(const G&g){for(int i=0;i<g.n();i++)for(int j=i;j<g.n();j++)for(int k=j;k<g.n();k++){if(g.w[i]<1+(j==i)+(k==i)||g.w[j]<1+(i==j)+(k==j)||g.w[k]<1+(i==k)+(j==k))continue;Mask m=g.adj[i]&g.adj[j]&g.adj[k];int s=0;while(m){int x=__builtin_ctz(m);m&=m-1;s+=g.w[x];}if(s>=3)return true;}return false;}
// Isomorphism-invariant cache key by sorting types using iterative color refinement;
// ties keep original order: may miss cache hits but never conflate nonisomorphic graphs.
string key(const G&g,int k){V col(g.n()),ids(g.n());iota(ids.begin(),ids.end(),0);for(int i:ids)col[i]=g.side[i]*100+g.w[i];for(int it=0;it<g.n();it++){vector<V> sig(g.n());for(int i:ids){sig[i].push_back(col[i]);V nb;for(int j:ids)if(g.adj[i]>>j&1)nb.push_back(col[j]);sort(nb.begin(),nb.end());sig[i].insert(sig[i].end(),nb.begin(),nb.end());}sort(ids.begin(),ids.end(),[&](int a,int b){return sig[a]<sig[b];});V nxt(g.n());int x=0;for(int j=0;j<g.n();j++){if(j&&sig[ids[j-1]]!=sig[ids[j]])x++;nxt[ids[j]]=x;}if(nxt==col)break;col=nxt;}stable_sort(ids.begin(),ids.end(),[&](int a,int b){return col[a]<col[b];});string s;s+=char(k);s+=char(g.n());for(int i:ids){s+=char(g.w[i]);s+=char(g.side[i]);}for(int i:ids)for(int j:ids)s+=char((g.adj[i]>>j)&1);return s;}
unordered_map<string,bool> cache; long long calls[6]={},hits[6]={},nodes[6]={};
bool rankle(G g,int k);
struct Solver {const G&g;int k; V mult; vector<int8_t> memo; vector<int8_t> cutMemo; 
 Solver(const G&g,int k):g(g),k(k){int m=1;for(int w:g.w){mult.push_back(m);m*=w+1;}memo.assign(m,-1);cutMemo.assign(m,-1);}
 int code(const V&s){int c=0;for(int i=0;i<g.n();i++)c+=mult[i]*s[i];return c;}
 bool cut(const V&s){int c=code(s);if(cutMemo[c]>=0)return cutMemo[c];return cutMemo[c]=(k==2?crossforest(g,s,s):rankle(cross(g,s,s),k-1));}
 bool go(const V&s){int n=accumulate(s.begin(),s.end(),0);if(n<=1)return true;int c=code(s);if(memo[c]>=0)return memo[c];nodes[k]++;
 if(!cut(s))return memo[c]=0;
 // Collect one lexicographic representative of each unordered nonempty split.
 V a(g.n(),0),b; vector<pair<int,V>> candidates;
 auto rec=[&](auto&&self,int i,int count)->void{if(i==g.n()){if(count==0||count==n)return;V t=s;for(int j=0;j<g.n();j++)t[j]-=a[j];if(a<t)return; // choose one of each complementary pair
 candidates.emplace_back(abs(n-2*count),a);return;}for(int x=0;x<=s[i];x++){a[i]=x;self(self,i+1,count+x);}};rec(rec,0,0);
 sort(candidates.begin(),candidates.end(),[](auto&a,auto&b){return a.first<b.first;});
 for(auto&cand:candidates){a=cand.second;b=s;for(int i=0;i<g.n();i++)b[i]-=a[i];if(!cut(a)||!cut(b))continue; // necessary for child existence
 if(k==2?!crossforest(g,s,a):!rankle(cross(g,s,a),k-1))continue;
 if(go(a)&&go(b))return memo[c]=1;
 }return memo[c]=0;}

 bool centroid(){int N=g.order();if(N<=2)return go(g.w);V a(g.n(),0);vector<V> parts;
 auto rec=[&](auto&&self,int i,int count)->void{if(count>N/2)return;if(i==g.n()){if(count&&cut(a))parts.push_back(a);return;}for(int x=0;x<=g.w[i];x++){a[i]=x;self(self,i+1,count+x);}};rec(rec,0,0);
 // Sort lexicographically to ensure no duplicate centroid partitions.
 sort(parts.begin(),parts.end());
 for(int i=0;i<(int)parts.size();i++)for(int j=i;j<(int)parts.size();j++){
   const V&A=parts[i],&B=parts[j];V C=g.w,S=g.w;int n=0;bool ok=true;for(int t=0;t<g.n();t++){C[t]-=A[t]+B[t];S[t]-=C[t];if(C[t]<0){ok=false;break;}n+=C[t];}if(!ok||n==0||n>N/2||C<B||!cut(C))continue;
   if(k==2?!crossforest(g,S,A):!rankle(cross(g,S,A),k-1))continue;
   if(go(A)&&go(B)&&go(C))return true;
 }
 return false;
 }
};
bool rankle(G g,int k){calls[k]++;if(k==1)return forest(g);g=norm(g);if(!g.n())return true;auto cc=comps(g);if(cc.size()>1){for(auto S:cc)if(!rankle(sub(g,S),k))return false;return true;}if(k==0){int nr=0,nc=0;for(int i=0;i<g.n();i++)(g.side[i]?nc:nr)+=g.w[i];return min(nr,nc)==1;}if(forest(g))return true;if(k==2&&k33(g))return false;if(k==3&&biclique(g,5,6))return false;
 string s=key(g,k);auto it=cache.find(s);if(it!=cache.end()){hits[k]++;return it->second;}Solver sol(g,k);bool ans=sol.centroid();cache.emplace(move(s),ans);return ans;}
G prof(const V&r,const V&c){G g;V type;for(int i=0;i<(int)r.size();i++)if(r[i]){g.w.push_back(r[i]);g.side.push_back(0);type.push_back(i);}for(int i=0;i<(int)c.size();i++)if(c[i]){g.w.push_back(c[i]);g.side.push_back(1);type.push_back(i);}for(int i=0;i<g.n();i++){Mask a=0;for(int j=0;j<g.n();j++)if(g.side[i]!=g.side[j]&&type[i]!=type[j])a|=1u<<j;g.adj.push_back(a);}return g;}


int main(){
 using P=pair<int,int>;using T=array<P,3>;
 for(auto rc:vector<P>{{9,14},{10,12},{11,11}}){
  int r=rc.first,c=rc.second,N=r+c;
  set<T> all,remaining;
  for(int a=0;a<=r;a++)for(int b=0;b<=c;b++)
   for(int d=0;d<=r-a;d++)for(int e=0;e<=c-b;e++){
    T p={P{a,b},P{d,e},P{r-a-d,c-b-e}};
    bool bal=true;for(auto [x,y]:p)if(x+y==0||x+y>N/2)bal=false;
    if(!bal)continue;sort(p.begin(),p.end());all.insert(p);
    bool obstructed=false;
    for(auto [x,y]:p){
     if((x>=5&&c-y>=6)||(x>=6&&c-y>=5)||
        (y>=5&&r-x>=6)||(y>=6&&r-x>=5))obstructed=true;
    }
    if(!obstructed)remaining.insert(p);
   }
  cout<<"Q("<<r<<","<<c<<"): "<<all.size()<<" balanced profiles; "<<remaining.size()<<" beyond the Q(5,6) rectangle obstruction"<<endl;
  assert(all.size()==(r==9?450:r==10?505:515));
  assert(remaining.size()==(r==9?1:2));
  for(T p:remaining){
   V rr,cc;for(auto [x,y]:p){rr.push_back(x);cc.push_back(y);cout<<"("<<x<<","<<y<<") ";}
   auto start=chrono::steady_clock::now();cache.clear();fill(begin(nodes),end(nodes),0);fill(begin(calls),end(calls),0);fill(begin(hits),end(hits),0);
   assert(!rankle(prof(rr,cc),3));
   cout<<"rank > 3; "<<nodes[2]<<" rank-two subtree states, "<<nodes[3]<<" rank-three subtree states; "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec"<<endl;
  }
 }
 cout<<"PASS: Q(9,14), Q(10,12), Q(11,11) all have rank > 4."<<endl;
}

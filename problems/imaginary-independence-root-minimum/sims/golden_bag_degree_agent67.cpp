// Exact directional lower bound for partial-3-tree exteriors of a maximum clique.
// Input n r categories w0 w1 w2 w3; output minimizing relaxed residue.
// Uses integer Venn support and a finite tree-decomposition dynamic program.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;using Z=__int128_t;using V=array<I,4>;
const I INF=(1LL<<62);
V add(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
Z dot(const V&a,const V&b){Z z=0;for(int i=0;i<4;i++)z+=Z(a[i])*b[i];return z;}
struct MV{I z=INF;V v{};};
MV scored(V v,const V&w){Z z=dot(v,w);assert(-INF<z&&z<INF);return {(I)z,v};}
MV merge_mv(MV a,MV b){if(a.z==INF||b.z==INF)return {};Z z=Z(a.z)+b.z;assert(-INF<z&&z<INF);return {(I)z,add(a.v,b.v)};}
void take(MV&a,const MV&b){if(b.z<a.z)a=b;}
int pc(int s){return __builtin_popcount((unsigned)s);}
int eb(int a,int b){if(a>b)swap(a,b);return b*(b-1)/2+a;}
bool edge(int mask,int a,int b){return mask>>eb(a,b)&1;}
int induced(int mask,const vector<int>&vs){int e=0;for(int j=1;j<(int)vs.size();j++)for(int i=0;i<j;i++)if(edge(mask,vs[i],vs[j]))e|=1<<eb(i,j);return e;}
vector<int> cliques(int k,int e){vector<int> f;for(int s=1;s<(1<<k);s++){bool ok=true;for(int j=1;j<k;j++)for(int i=0;i<j;i++)if((s>>i&1)&&(s>>j&1)&&!edge(e,i,j))ok=false;if(ok)f.push_back(s);}return f;}
V B[6][32];
template<class F> void atoms(int k,int cap,F visit){int N=1<<k;array<int,8> p{};auto rec=[&](auto&&self,int a,int d)->void{if(a==N){visit(d,p);return;}for(int x=0;x<=cap-d;x++){self(self,a+1,d+x);for(int s=a;s;s=(s-1)&a)p[s]++;}for(int s=a;s;s=(s-1)&a)p[s]-=cap-d+1;};rec(rec,0,0);}
int ipow(int a,int b){int x=1;while(b--)x*=a;return x;}
int encode(const vector<int>&a,int base){int x=0,m=1;for(int b:a){x+=b*m;m*=base;}return x;}
vector<int> decode(int x,int n,int base){vector<int>a(n);for(int&i:a){i=x%base;x/=base;}return a;}
struct Trans{MV local;vector<int>child;vector<MV>forest,lower;};
struct State{int s,e;vector<int> cats;vector<Trans>ts;vector<MV>tree;};
V bag_bound(int n,int r,int nc,const V&w){
 int m=n-r;assert(4<=r&&r<n&&n<=31&&1<=nc&&nc<=r);vector<int>lo(nc,r),hi(nc,-1),cat(r);for(int d=0;d<r;d++){int c=d*nc/r;cat[d]=c;lo[c]=min(lo[c],d);hi[c]=max(hi[c],d);}
 // L[k] is the local contribution minimum for k actual later neighbors,
 // their actual induced edge mask, their ordered degree categories, and root category.
 vector<vector<MV>>L(4);
 for(int k=0;k<=3;k++){
  int ne=1<<(k*(k-1)/2),nr=ipow(r,k),Ncat=ipow(nc,k);vector<vector<int>>fs(ne);for(int e=0;e<ne;e++)fs[e]=cliques(k,e);
  vector<MV>tab(ne*r*nr);auto ti=[&](int e,int d,int p){return (e*r+d)*nr+p;};
  atoms(k,r-1,[&](int d,const auto&p){int ind=0,mul=1;for(int j=0;j<k;j++){ind+=p[1<<j]*mul;mul*=r;}for(int e=0;e<ne;e++){V v=B[1][d];bool ok=true;for(int s:fs[e]){int j=1+pc(s);if(p[s]>r-j){ok=false;break;}v=add(v,B[j][p[s]]);}if(ok)take(tab[ti(e,d,ind)],scored(v,w));}});
  L[k].resize(ne*nc*Ncat);for(int c=0;c<Ncat;c++){auto cs=decode(c,k,nc);for(int d=0;d<r;d++){auto query=[&](auto&&self,int j,int ind,int mul)->void{if(j==k){for(int e=0;e<ne;e++)take(L[k][(e*nc+cat[d])*Ncat+c],tab[ti(e,d,ind)]);return;}for(int p=max(0,lo[cs[j]]-(r-d));p<=min(d,hi[cs[j]]);p++)self(self,j+1,ind+p*mul,mul*r);};query(query,0,0,1);}}
 }
 // All labeled states; canonicalize by minimum encoding over permutations.
 vector<vector<int>> ids(4);vector<State> states;
 for(int s=0;s<=3;s++){int ne=1<<(s*(s-1)/2),Ncat=ipow(nc,s);ids[s].resize(ne*Ncat,-1);
  for(int e=0;e<ne;e++)for(int c=0;c<Ncat;c++){
   auto a=decode(c,s,nc),p=vector<int>(s);iota(p.begin(),p.end(),0);int key=e*Ncat+c,mink=key;
   do{vector<int>b;for(int i:p)b.push_back(a[i]);mink=min(mink,induced(e,p)*Ncat+encode(b,nc));}while(next_permutation(p.begin(),p.end()));
   if(mink<key){ids[s][key]=ids[s][mink];assert(ids[s][key]>=0);}else{ids[s][key]=states.size();states.push_back({s,e,a,{},vector<MV>(m+1)});}
  }
 }
 auto sid=[&](int e,const vector<int>&a){return ids[a.size()][e*ipow(nc,a.size())+encode(a,nc)];};
 for(auto&st:states){int s=st.s;for(int cv=0;cv<nc;cv++)for(int mask=0;mask<(1<<s);mask++){
  vector<int>vs,cs;for(int j=0;j<s;j++)if(mask>>j&1){vs.push_back(j);cs.push_back(st.cats[j]);}int k=vs.size(),Ncat=ipow(nc,k),f=induced(st.e,vs);
  MV l=L[k][(f*nc+cv)*Ncat+encode(cs,nc)];if(l.z==INF)continue;
  int bag=st.e|(mask<<(s*(s-1)/2));vector<int>bc=st.cats;bc.push_back(cv);vector<int>child;
  for(int sub=0;sub<(1<<s);sub++)if(pc(sub)<3){vector<int>vv,cc;for(int j=0;j<s;j++)if(sub>>j&1){vv.push_back(j);cc.push_back(bc[j]);}vv.push_back(s);cc.push_back(cv);child.push_back(sid(induced(bag,vv),cc));}
  sort(child.begin(),child.end());child.erase(unique(child.begin(),child.end()),child.end());Trans tr{l,child,vector<MV>(m),vector<MV>(m)};tr.forest[0]=scored({},w);st.ts.push_back(move(tr));
 }}
 // A tree with separator S and h vertices cannot have >m-s vertices. No other capacity restriction is needed.
 for(int h=1;h<=m;h++)for(auto&st:states){if(h+st.s>m)continue;for(auto&tr:st.ts){int j=h-1;if(j){for(int c:tr.child)take(tr.lower[j],states[c].tree[j]);for(int i=1;i<=j;i++)take(tr.forest[j],merge_mv(tr.lower[i],tr.forest[j-i]));}take(st.tree[h],merge_mv(tr.local,tr.forest[j]));}}
 vector<MV>forest(m+1);forest[0]=scored(B[0][r],w);for(int h=1;h<=m;h++)for(int i=1;i<=h;i++)take(forest[h],merge_mv(states[0].tree[i],forest[h-i]));assert(forest[m].z!=INF&&dot(forest[m].v,w)==forest[m].z);return forest[m].v;
}
int main(){B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],X(B[0][d-1]));for(int j=1;j<6;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);int n,r,c;V w;while(cin>>n>>r>>c>>w[0]>>w[1]>>w[2]>>w[3]){V v=bag_bound(n,r,c,w);for(I a:v)cout<<a<<' ';cout<<'\n'<<flush;}}

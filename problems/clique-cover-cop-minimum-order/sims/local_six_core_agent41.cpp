// Six-point local losing-domain obstruction; standalone C++20.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;using U=uint64_t;
U bit(int i){return U(1)<<i;}int pc(U u){return popcount(u);}int take(U&u){int i=countr_zero(u);u&=u-1;return i;}
struct Search{
 int n,A,B,M,k;vector<int> row;U all;vector<U>has,bad,comp;vector<array<U,120>> perms;
 uint64_t raw=0,projections=0,canonical=0,pairs=0,rotations=0,surv=0;map<pair<int,int>,uint64_t>counts;int printlimit=10;
 Search(int n_,int A_,int B_):n(n_),A(A_),B(B_),M((1<<n)-1){for(int i=0;i<=M;i++)if(pc(i)>=2&&pc(i)<=n-2)row.push_back(i);k=row.size();if(k>=64)throw runtime_error("mask too large");all=bit(k)-1;has.resize(n);bad.resize(k);comp.resize(k);for(int i=0;i<k;i++){for(int x=0;x<n;x++)if(row[i]>>x&1)has[x]|=bit(i);for(int j=0;j<k;j++){if(pc(row[i]&~row[j])<2)bad[i]|=bit(j);if((row[i]&~row[j])&&(row[j]&~row[i])&&((row[i]|row[j])!=M))comp[i]|=bit(j);}}vector<int>p(n);iota(p.begin(),p.end(),0);do{array<U,120>pm{};for(int i=0;i<k;i++){int x=0;for(int j=0;j<n;j++)if(row[i]>>j&1)x|=1<<p[j];pm[i]=bit(lower_bound(row.begin(),row.end(),x)-row.begin());}perms.push_back(pm);}while(next_permutation(p.begin(),p.end()));}
 bool proj(U s,const vector<U>&d){for(int x=0;x<n;x++){U w=s&has[x],rr=s&~has[x];if(!w||!rr)return false;bool ok=false;while(rr){int r=take(rr);if(!(d[r]&w)){ok=true;break;}}if(!ok)return false;}return true;}
 bool canon(U s){for(const auto&p:perms){U v=0,t=s;while(t)v|=p[take(t)];U diff=s^v;if(diff&&(v&(diff&(-diff))))return false;}return true;}
 bool degree_possible(U s,int m){int p=pc(s);if(p>m)return false;for(int x=0;x<n;x++){int d=pc(s&has[x]);if(d==0||d==p||d+m-p<2||p-d+m-p<2)return false;}return true;}
 vector<int> masks(U s){vector<int>v;while(s)v.push_back(row[take(s)]);return v;}
 void show(U s){for(int r:masks(s))cout<<r<<",";}
 // Abstract local losing-state fixed point on target A and its two row supports.
 // LA[i,j] is a set of possible losing A vertices; LB[x],LC[x] possible row types in the other missing cliques.
 bool eliminate(U u,U v){vector<int>a=masks(u),b=masks(v);int na=a.size(),nb=b.size();vector<int>la(na*nb),lb(n),lc(n);for(int i=0;i<na;i++)for(int j=0;j<nb;j++)la[i*nb+j]=M&~(a[i]|b[j]);for(int x=0;x<n;x++){for(int i=0;i<na;i++)if(!(a[i]>>x&1))lb[x]|=1<<i;for(int j=0;j<nb;j++)if(!(b[j]>>x&1))lc[x]|=1<<j;}
 bool changed=true;while(changed){changed=false;
  for(int x=0;x<n;x++){
   for(int i=0;i<na;i++)if(lb[x]>>i&1){bool ok=true;for(int w=0;w<na;w++)if(a[w]>>x&1)for(int j=0;j<nb;j++)if(!(a[i]&la[w*nb+j]))ok=false;for(int j=0;j<nb;j++)if(b[j]>>x&1){bool yes=false;for(int w=0;w<na;w++)if(a[i]&la[w*nb+j])yes=true;if(!yes)ok=false;}if(!ok){lb[x]&=~(1<<i);changed=true;}}
   for(int j=0;j<nb;j++)if(lc[x]>>j&1){bool ok=true;for(int w=0;w<nb;w++)if(b[w]>>x&1)for(int i=0;i<na;i++)if(!(b[j]&la[i*nb+w]))ok=false;for(int i=0;i<na;i++)if(a[i]>>x&1){bool yes=false;for(int w=0;w<nb;w++)if(b[j]&la[i*nb+w])yes=true;if(!yes)ok=false;}if(!ok){lc[x]&=~(1<<j);changed=true;}}
   if(!lb[x]||!lc[x])return true;
  }
  for(int i=0;i<na;i++)for(int j=0;j<nb;j++){int q=la[i*nb+j];for(int x=0;x<n;x++)if((a[i]|b[j])>>x&1){int z=0,w=0;for(int k=0;k<na;k++)if(lb[x]>>k&1)z|=a[k];for(int k=0;k<nb;k++)if(lc[x]>>k&1)w|=b[k];q&=z&w;}if(!q)return true;if(q!=la[i*nb+j]){la[i*nb+j]=q;changed=true;}}
 }return false;}
 void pairtest(U u,U cand){
 // all V rows compatible with U. Precompute full projections: for each U row r,
 // all w in U containing x leave at least one point outside z in V.
 array<vector<U>,10>witness;for(int x=0;x<n;x++)for(U s=u&~has[x];s;){int r=take(s);if(bad[r]&u&has[x])continue;U allowed=cand;for(U w=u&has[x];w;){int h=take(w);for(U z=allowed;z;){int j=take(z);if(!(row[r]&~(row[h]|row[j])))allowed&=~bit(j);}}if(allowed)witness[x].push_back(allowed);}
 for(int x=0;x<n;x++)if(witness[x].empty())return;
 vector<U> bfull(k);for(U s=cand;s;){int r=take(s);for(U t=cand;t;){int w=take(t);bool fail=false;for(U z=u;z;){int j=take(z);if(!(row[r]&~(row[w]|row[j]))){fail=true;break;}}if(fail)bfull[r]|=bit(w);}}
 // Prune by all selected V rows lying in some admissible U-witness mask at each x.
 auto projection_possible=[&](U v){for(int x=0;x<n;x++){bool yes=false;for(U s:witness[x])if(!(v&~s)){yes=true;break;}if(!yes)return false;}return true;};
 auto v_possible=[&](U v,U avail){U possible=v|avail;for(int x=0;x<n;x++){if(!(possible&has[x]))return false;bool yes=false;for(U rr=possible&~has[x];rr;){int r=take(rr);if(!(bfull[r]&v&has[x])){yes=true;break;}}if(!yes)return false;}return true;};
 auto dfs=[&](auto&&self,U v,U avail,int sz)->void{
  if(!projection_possible(v)||!v_possible(v,avail))return;
  if(sz>=2&&degree_possible(v,B)&&proj(v,bfull)){
   pairs++;if(eliminate(u,v))rotations++;else{surv++;counts[{pc(u),sz}]++;if(printlimit-->0){cout<<"survive ";show(u);cout<<" | ";show(v);cout<<"\n";}}
  }
  if(sz==B)return;while(avail){int i=take(avail);self(self,v|bit(i),avail,sz+1);}
 };dfs(dfs,0,cand,0);
 }
 void utake(U u,int sz,U cand){raw++;if(!degree_possible(u,A)||!proj(u,bad))return;projections++;if(!canon(u))return;canonical++;pairtest(u,cand);}
 void run(){for(int card=2;card<=n-2;card++){int i=lower_bound(row.begin(),row.end(),(1<<card)-1)-row.begin();U avail=0;for(int j=i+1;j<k;j++)if(pc(row[j])>=card)avail|=bit(j);auto dfs=[&](auto&&self,U u,U a,int sz,U cand)->void{if(sz>=2)utake(u,sz,cand);if(sz==A)return;while(a){int j=take(a);U c=cand&comp[j];if(pc(c)<2)continue;bool ok=true;for(int x=0;x<n;x++)if(!(c&has[x])||!(c&~has[x]))ok=false;if(ok)self(self,u|bit(j),a,sz+1,c);}};dfs(dfs,bit(i),avail,1,comp[i]);cerr<<"card="<<card<<" raw="<<raw<<" projections="<<projections<<" canonical="<<canonical<<" pairs="<<pairs<<" rotations="<<rotations<<" survive="<<surv<<"\n";}for(auto [k,v]:counts)cout<<k.first<<","<<k.second<<": "<<v<<"\n";cout<<"done "<<n<<","<<A<<","<<B<<" pairs="<<pairs<<" survive="<<surv<<"\n";}
};
int main(){Search s(6,8,10);s.run();if(s.canonical!=10449||s.pairs!=1496240||s.rotations!=s.pairs||s.surv!=0)throw runtime_error("six-point certificate mismatch");cout<<"PASS\n";}

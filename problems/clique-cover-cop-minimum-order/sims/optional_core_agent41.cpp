// Exact local support obstruction for the three-clique cop-number problem.
#include <algorithm>
#include <array>
#include <bit>
#include <bitset>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <tuple>
#include <vector>
using namespace std;using U=uint32_t;using I=uint64_t;using V=vector<U>;
const int N=30;U bit(int a){return U(1)<<a;}U low(int n){return bit(n)-1;}int pc(U x){return popcount(x);}int take(U&x){int a=countr_zero(x);x&=x-1;return a;}void need(bool x,const char*s){if(!x)throw runtime_error(s);}
using BS=bitset<256>;
struct Less{bool operator()(const BS&a,const BS&b)const{for(size_t i=256;i-->0;)if(a[i]!=b[i])return a[i]<b[i];return false;}};
struct Bits{
 BS v;size_t i;Bits(BS a):v(a),i(v._Find_first()){}bool ok()const{return i<256;}void next(){i=v._Find_next(i);}int get()const{return i;}
};
#define EACH(i,s) for(Bits _##i(s);_##i.ok();_##i.next()) if(int i=_##i.get();true)
bool compat(U a,U b,int t){return (a&~b)&&(b&~a)&&((a|b)!=low(t));}
// A local greatest-fixed-point obstruction.  Return true if a required initial domain empties.
bool eliminate(const V&A,const V&B,int t){int na=A.size(),nb=B.size();need(na<64&&nb<64,"support mask width");vector<U>la(na*nb);vector<I>lb(t),lc(t);for(int i=0;i<na;i++)for(int j=0;j<nb;j++)la[i*nb+j]=low(t)&~(A[i]|B[j]);for(int x=0;x<t;x++){for(int i=0;i<na;i++)if(!(A[i]&bit(x)))lb[x]|=I(1)<<i;for(int j=0;j<nb;j++)if(!(B[j]&bit(x)))lc[x]|=I(1)<<j;}
 bool changed=true;while(changed){changed=false;
  for(int x=0;x<t;x++){
   for(I q=lb[x];q;){int i=countr_zero(q);q&=q-1;bool ok=true;for(int w=0;w<na;w++)if(A[w]&bit(x))for(int j=0;j<nb;j++)if(!(A[i]&la[w*nb+j]))ok=false;for(int j=0;j<nb;j++)if(B[j]&bit(x)){bool yes=false;for(int w=0;w<na;w++)if(A[i]&la[w*nb+j])yes=true;if(!yes)ok=false;}if(!ok){lb[x]&=~(I(1)<<i);changed=true;}}
   for(I q=lc[x];q;){int j=countr_zero(q);q&=q-1;bool ok=true;for(int w=0;w<nb;w++)if(B[w]&bit(x))for(int i=0;i<na;i++)if(!(B[j]&la[i*nb+w]))ok=false;for(int i=0;i<na;i++)if(A[i]&bit(x)){bool yes=false;for(int w=0;w<nb;w++)if(B[j]&la[i*nb+w])yes=true;if(!yes)ok=false;}if(!ok){lc[x]&=~(I(1)<<j);changed=true;}}
   if(!lb[x]||!lc[x])return true;
  }
  vector<U>qb(t),qc(t);for(int x=0;x<t;x++){for(I q=lb[x];q;){int i=countr_zero(q);q&=q-1;qb[x]|=A[i];}for(I q=lc[x];q;){int i=countr_zero(q);q&=q-1;qc[x]|=B[i];}}
  for(int i=0;i<na;i++)for(int j=0;j<nb;j++){U q=la[i*nb+j];for(U w=A[i]|B[j];w;){int x=take(w);q&=qb[x]&qc[x];}if(!q)return true;if(q!=la[i*nb+j]){la[i*nb+j]=q;changed=true;}}
 }return false;}
// Optimistic fixed point with U fixed and only a mandatory subset of V selected.
// A real support V lies between must and pool; preserve all its losing projections.
BS reduce(const V&A,const V&allRows,BS pool,BS must,int t){
 V B;vector<int>ids;EACH(i,pool){B.push_back(allRows[i]);ids.push_back(i);}int na=A.size(),nb=B.size();if(nb<2)return {};vector<char>alive(nb,1),mandatory(nb);for(int j=0;j<nb;j++)mandatory[j]=must[ids[j]];vector<U>X(na*nb);vector<vector<char>>Y(t,vector<char>(na)),Z(t,vector<char>(nb));for(int i=0;i<na;i++)for(int j=0;j<nb;j++)X[i*nb+j]=low(t)&~(A[i]|B[j]);for(int x=0;x<t;x++){for(int i=0;i<na;i++)Y[x][i]=!(A[i]&bit(x));for(int j=0;j<nb;j++)Z[x][j]=!(B[j]&bit(x));}
 bool change=true;while(change){change=false;
  U un=0,inter=low(t);for(int j=0;j<nb;j++)if(alive[j]){un|=B[j];inter&=B[j];}if(un!=low(t)||inter)return {};
  // Y: every fixed U arrival w; all mandatory V guards and a covering/avoiding set of possible guards.
  for(int x=0;x<t;x++)for(int i=0;i<na;i++)if(Y[x][i]){bool ok=true;for(int w=0;w<na;w++)if(A[w]&bit(x)){U u=0,v=low(t);for(int j=0;j<nb;j++)if(alive[j]){if(A[i]&X[w*nb+j]){u|=B[j];v&=B[j];}else if(mandatory[j])ok=false;}if(u!=low(t)||v)ok=false;}bool some=false;for(int j=0;j<nb;j++)if(alive[j]&&(B[j]&bit(x))){bool yes=false;for(int w=0;w<na;w++)if(A[i]&X[w*nb+j])yes=true;if(yes)some=true;else if(mandatory[j])ok=false;}if(!some)ok=false;if(!ok){Y[x][i]=0;change=true;}}
  // Z: every fixed U guard; some possible V arrival containing x, and every mandatory such arrival.
  for(int j=0;j<nb;j++)if(alive[j]){vector<char>good(nb);for(int w=0;w<nb;w++)if(alive[w]){bool ok=true;for(int i=0;i<na;i++)if(!(B[j]&X[i*nb+w]))ok=false;good[w]=ok;}
   for(int x=0;x<t;x++)if(Z[x][j]){bool ok=true,some=false;for(int w=0;w<nb;w++)if(alive[w]&&(B[w]&bit(x))){if(good[w])some=true;else if(mandatory[w])ok=false;}if(!some)ok=false;for(int i=0;i<na;i++)if(A[i]&bit(x)){bool yes=false;for(int w=0;w<nb;w++)if(alive[w]&&(B[j]&X[i*nb+w]))yes=true;if(!yes)ok=false;}if(!ok){Z[x][j]=0;change=true;}}
  }
  vector<U>qb(t),qc(t);for(int x=0;x<t;x++){for(int i=0;i<na;i++)if(Y[x][i])qb[x]|=A[i];for(int j=0;j<nb;j++)if(alive[j]&&Z[x][j])qc[x]|=B[j];if(!qb[x]||!qc[x])return {};}
  for(int j=0;j<nb;j++)if(alive[j]){bool ok=true;for(int i=0;i<na;i++){U q=X[i*nb+j];for(U w=A[i]|B[j];w;){int x=take(w);q&=qb[x]&qc[x];}if(!q)ok=false;if(q!=X[i*nb+j]){X[i*nb+j]=q;change=true;}}if(!ok){if(mandatory[j])return {};alive[j]=0;change=true;}}
 }
 BS ans;for(int j=0;j<nb;j++)if(alive[j])ans[ids[j]]=1;return ans;
}
bool unbounded=false;
struct Loc {
 int t,k;V rows;BS all;vector<BS>has,bad,comp;
 Loc(int t_):t(t_){for(U a=0;a<bit(t);a++)if(pc(a)>=2&&pc(a)<=t-2)rows.push_back(a);k=rows.size();need(k<=256,"local universe");for(int i=0;i<k;i++)all[i]=1;has.resize(t);bad.resize(k);comp.resize(k);for(int i=0;i<k;i++){for(int x=0;x<t;x++)if(rows[i]&bit(x))has[x][i]=1;for(int j=0;j<k;j++){if(pc(rows[i]&~rows[j])<2)bad[i][j]=1;if(compat(rows[i],rows[j],t))comp[i][j]=1;}}}
 V decode(const BS&s){V a;EACH(i,s)a.push_back(rows[i]);return a;}
 BS encode(const V&a){BS s;for(U x:a){auto i=lower_bound(rows.begin(),rows.end(),x);need(i!=rows.end()&&*i==x,"invalid row");s[i-rows.begin()]=1;}return s;}
 bool deg(BS s,int m){int p=s.count();if(p>m)return false;for(int x=0;x<t;x++){int d=(s&has[x]).count();if(!d||d==p||(!unbounded&&(d+m-p<2||p-d+m-p<2)))return false;}return true;}
 bool pro(BS s,const vector<BS>&d){for(int x=0;x<t;x++){BS w=s&has[x],rr=s&~has[x];if(w.none()||rr.none())return false;bool ok=false;EACH(r,rr)if((d[r]&w).none()){ok=true;break;}if(!ok)return false;}return true;}
 // Every valid partner support is contained in at least one of these maximal witness universes.
 vector<BS> universes(BS u,BS cand){vector<vector<BS>> ws(t);for(int x=0;x<t;x++){
  EACH(r,u&~has[x]){if((bad[r]&u&has[x]).any())continue;BS allow=cand;EACH(w,u&has[x]){EACH(j,allow)if(!(rows[r]&~(rows[w]|rows[j])))allow[j]=0;}if(allow.any())ws[x].push_back(allow);}
  if(ws[x].empty())return {};
 }
 sort(ws.begin(),ws.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<BS> out{cand};
 for(auto&v:ws){set<BS,Less> next;for(BS a:out)for(BS b:v){BS c=a&b;bool ok=true;for(int x=0;x<t;x++)if((c&has[x]).none()||(c&~has[x]).none())ok=false;if(ok)next.insert(c);}vector<BS> ns(next.begin(),next.end());sort(ns.begin(),ns.end(),[](BS a,BS b){return a.count()>b.count();});out.clear();for(BS a:ns){bool redundant=false;for(BS b:out)if((a&~b).none()){redundant=true;break;}if(!redundant)out.push_back(a);}if(out.empty())break;}
 return out;}
 I paircount=0,survivors=0,nodes=0,rootdead=0,rootlive=0; vector<BS> partner(BS u,int m){if(!pro(u,bad))return {};BS cand=all;EACH(i,u)cand&=comp[i];auto us=universes(u,cand);if(us.empty())return {};vector<BS>d(k);EACH(r,cand)EACH(w,cand){EACH(j,u)if(!(rows[r]&~(rows[w]|rows[j]))){d[r][w]=1;break;}}
 auto a=decode(u);set<BS,Less> out;
 auto dfs=[&](auto&&self,BS s,BS avail,int sz)->void{nodes++;BS possible=s|avail;if(sz){possible=reduce(a,rows,possible,s,t);if(possible.none())return;avail&=possible;}for(int x=0;x<t;x++){if((possible&has[x]).none())return;bool yes=false;EACH(r,possible&~has[x])if((d[r]&s&has[x]).none()){yes=true;break;}if(!yes)return;}
  if(sz>=2&&deg(s,m)&&pro(s,d))out.insert(s);
  if(sz==m)return;for(size_t i=avail._Find_first();i<256;i=avail._Find_next(i)){avail[i]=0;BS q=s;q[i]=1;self(self,q,avail,sz+1);}
 };
 for(BS v:us){BS p=reduce(a,rows,v,{},t);if(p.none()){rootdead++;continue;}rootlive++;dfs(dfs,{},p,0);}vector<BS>result;for(BS v:out){paircount++;if(!eliminate(a,decode(v),t)){survivors++;result.push_back(v);}}return result;}
};
// All possible first supports on t=6, up to simultaneous relabeling of target vertices.
void first(Loc&l,int m,const function<void(BS)>&f){int t=l.t;need(t<=8,"first target");vector<array<uint16_t,256>> maps;vector<vector<int>> mapsByRow(l.k);vector<int>p(t);iota(p.begin(),p.end(),0);do{array<uint16_t,256>q{};int id=maps.size();for(int i=0;i<l.k;i++){U x=0;for(int j=0;j<t;j++)if(l.rows[i]&bit(j))x|=bit(p[j]);q[i]=lower_bound(l.rows.begin(),l.rows.end(),x)-l.rows.begin();if(x==low(pc(x)))mapsByRow[i].push_back(id);}maps.push_back(q);}while(next_permutation(p.begin(),p.end()));I fact=1;for(int i=2;i<=t;i++)fact*=i;need(maps.size()==fact,"perm count");
 auto canonical=[&](BS s){int i0=s._Find_first(),card=pc(l.rows[i0]);array<int,16>idx;int n=0;EACH(i,s)idx[n++]=i;for(int h=0;h<n;h++)if(pc(l.rows[idx[h]])==card){for(int z:mapsByRow[idx[h]]){auto&q=maps[z];BS v;for(int j=0;j<n;j++)v[q[idx[j]]]=1;BS d=s^v;size_t first=d._Find_first();if(first<256&&v[first])return false;}}return true;};
 I visited=0,passed=0;array<I,16>bydepth{},canonicaldepth{};
 for(int card=2;card<=t-2;card++){int i=lower_bound(l.rows.begin(),l.rows.end(),low(card))-l.rows.begin();BS a;for(int j=i+1;j<l.k;j++)if(pc(l.rows[j])>=card)a[j]=1;BS s;s[i]=1;vector<U> groups{low(card),low(t)&~low(card)};
  auto dfs=[&](auto&&self,BS s,BS a,int z,BS cand,const vector<U>&groups)->void{visited++;bydepth[z]++;if(z>=2&&l.deg(s,m)&&l.pro(s,l.bad)){passed++;f(s);}if(z==m)return;for(size_t j=a._Find_first();j<256;j=a._Find_next(j)){a[j]=0;U row=l.rows[j];bool prefix=true;vector<U>newgroups;for(U g:groups){U in=g&row,out=g&~row;if(in&&out&&bit(countr_zero(out))<bit(31-countl_zero(in)))prefix=false;if(in)newgroups.push_back(in);if(out)newgroups.push_back(out);}if(!prefix)continue;BS c=cand&l.comp[j];bool ok=true;for(int x=0;x<t;x++)if((c&l.has[x]).none()||(c&~l.has[x]).none())ok=false;if(!ok)continue;BS b=s;b[j]=1;if(!canonical(b))continue;self(self,b,a,z+1,c,newgroups);}};dfs(dfs,s,a,1,l.comp[i],groups);cerr<<"first card="<<card<<" visited="<<visited<<" support_pass="<<passed<<" depth=";for(int j=1;j<=m;j++)cerr<<bydepth[j]<<",";cerr<<"\n";}
}
int main(int argc,char**argv){need(argc==4,"usage t a b");int t=stoi(argv[1]),a=stoi(argv[2]),b=stoi(argv[3]);need(t>=4&&t<=8&&a>=2&&a<=15&&a<=b&&b<64,"unsupported sizes");unbounded=(t==6&&a==12&&b==50);Loc l(t);I supports=0;first(l,a,[&](BS u){supports++;auto v=l.partner(u,b);for(BS s:v){cout<<"SURVIVE ";for(U x:l.decode(u))cout<<x<<",";cout<<" | ";for(U x:l.decode(s))cout<<x<<",";cout<<"\n";}if(supports%10000==0)cerr<<"progress supports="<<supports<<" pairs="<<l.paircount<<" survivors="<<l.survivors<<" roots="<<l.rootdead<<","<<l.rootlive<<" nodes="<<l.nodes<<"\n";});cout<<t<<","<<a<<","<<b<<" supports="<<supports<<" pairs="<<l.paircount<<" survive="<<l.survivors<<" roots="<<l.rootdead<<","<<l.rootlive<<" nodes="<<l.nodes<<"\n";if(t==6&&a==12&&b==50){need(supports==654830&&l.rootdead==75765&&l.rootlive==0&&l.nodes==0&&l.paircount==0&&l.survivors==0,"unbounded six certificate count");cout<<"PASS unbounded-six\n";}if(t==7&&a==7&&(b==8||b==12)){need(supports==313374&&l.rootdead==396699&&l.rootlive==94&&l.nodes==1292&&l.paircount==0&&l.survivors==0,"seven certificate count");cout<<"PASS bounded-seven\n";}}

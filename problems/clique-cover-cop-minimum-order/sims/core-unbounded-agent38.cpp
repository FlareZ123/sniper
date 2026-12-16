// Independent bounded support enumeration for a 7-element losing core.
// C++20, uses GNU unsigned __int128 for <=112 row types.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;
using S=__uint128_t;using R=unsigned;using Count=uint64_t;
S B(int i){return S(1)<<i;}R b(int i){return 1u<<i;}
int pop(S s){return __builtin_popcountll((uint64_t)s)+__builtin_popcountll((uint64_t)(s>>64));}
int take(S& s){if(!s)throw runtime_error("empty take");uint64_t l=s;int i=l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(s>>64));s&=s-1;return i;}
int next(S s){return take(s);}
int pc(R r){return __builtin_popcount(r);} int rtake(R &r){int i=__builtin_ctz(r);r&=r-1;return i;}
void need(bool q,const char* s){if(!q)throw runtime_error(s);}
struct Problem {
 int t,m,n,k;R full;S all=0;vector<R> rows;vector<S> has,bad,compat;vector<int> idx;
 vector<array<unsigned char,128>> perms;vector<vector<int>> maps_to_first;
 Count visited[16]{},accepted[16]{},roots=0,dead=0,nodes=0,pairs=0,survivors=0;
 Problem(int t_,int m_,int n_):t(t_),m(m_),n(n_),full((1u<<t)-1),idx(1u<<t,-1){
  for(R r=0;r<=full;r++)if(pc(r)>=2&&pc(r)<=t-2){idx[r]=rows.size();rows.push_back(r);}
  k=rows.size();need(k<128,"row mask overflow");for(int i=0;i<k;i++)all|=B(i);
  has.resize(t);bad.resize(k);compat.resize(k);maps_to_first.resize(k);
  for(int i=0;i<k;i++){for(int x=0;x<t;x++)if(rows[i]&b(x))has[x]|=B(i);for(int j=0;j<k;j++){if(pc(rows[i]&~rows[j])<2)bad[i]|=B(j);if((rows[i]&~rows[j])&&(rows[j]&~rows[i])&&(rows[i]|rows[j])!=full)compat[i]|=B(j);}}
  vector<int> p(t);iota(p.begin(),p.end(),0);
  do{array<unsigned char,128> map{};int id=perms.size();for(int i=0;i<k;i++){R r=0;for(int x=0;x<t;x++)if(rows[i]&b(x))r|=b(p[x]);map[i]=idx[r];if(r==(1u<<pc(r))-1)maps_to_first[i].push_back(id);}perms.push_back(map);}while(next_permutation(p.begin(),p.end()));
 }
 bool covers(S p){for(int x=0;x<t;x++)if(!(p&has[x])||!(p&~has[x]))return false;return true;}
 bool canonical(S s){int q[16],sz=0;for(S p=s;p;)q[sz++]=take(p);int c=pc(rows[q[0]]);for(int i=0;i<sz;i++)if(pc(rows[q[i]])==c)for(int z:maps_to_first[q[i]]){S image=0;auto &map=perms[z];for(int j=0;j<sz;j++)image|=B(map[q[j]]);S d=s^image;if(d&&((d&-d)&image))return false;}return true;}
 vector<int> decode(S p){vector<int> a;while(p)a.push_back(take(p));return a;}
 // An actual source clique of <=cap vertices has a multiset of row types.
 // If its support is required, pad to cap by duplicates; target degrees and
 // codegrees >=2 remain true. Exact feasibility of such padding by deficit DFS.
 bool degree_fill(S selected,S pool,int cap,const vector<S>& additional={}){
  if(cap==0){if(!covers(pool)||(selected&~pool))return false;for(S h:additional)if(!(h&pool))return false;return true;}
  int count=pop(selected);if(count>cap||!covers(pool))return false;
  array<int,8>d{};for(int x=0;x<t;x++)d[x]=pop(selected&has[x]);vector<int> extra;for(S h:additional)extra.push_back(pop(selected&h));
  auto go=[&](auto&&self,int s)->bool{
   if(s>cap)return false;int left=cap-s;S avail=pool;int best=-1,bestcnt=999;S needed=0;
   for(int x=0;x<t;x++){
    int a=d[x],z=s-a;if(a>cap-2||z>cap-2||a+left<2||z+left<2)return false;
    if(a==cap-2)avail&=~has[x];if(z==cap-2)avail&=has[x];
   }
   for(int x=0;x<t;x++)for(int yes=0;yes<2;yes++)if((yes?d[x]:s-d[x])<2){S p=avail&(yes?has[x]:~has[x]);int c=pop(p);if(!c)return false;if(c<bestcnt){best=x;bestcnt=c;needed=p;}}
   // Enforce at least two actual vertices in each projected losing domain.
   // Keep exact multiplicities separately from the distinct selected masks.
   for(size_t h=0;h<additional.size();h++)if(extra[h]<2){S p=avail&additional[h];int c=pop(p);if(!c||extra[h]+left<2)return false;if(c<bestcnt){best=t+(int)h;bestcnt=c;needed=p;}}
   if(best<0)return true; // Can pad arbitrarily once all lower bounds hold.
   if(!left)return false;
   while(needed){int i=take(needed);R r=rows[i];for(int x=0;x<t;x++)d[x]+=!!(r&b(x));for(size_t h=0;h<extra.size();h++)extra[h]+=!!(additional[h]&B(i));bool ok=self(self,s+1);for(size_t h=0;h<extra.size();h++)extra[h]-=!!(additional[h]&B(i));for(int x=0;x<t;x++)d[x]-=!!(r&b(x));if(ok)return true;}
   return false;
  };return go(go,count);
 }
 bool full_core=false;
 bool pro(S s){S witnessed=0;for(int x=0;x<t;x++){S w=s&has[x],rr=s&~has[x];bool ok=false;while(rr){int r=take(rr);if(!(bad[r]&w)){ok=true;witnessed|=B(r);}}if(!ok)return false;}return !full_core||witnessed==s;}
 // For each target point, a witness avoiding that point must escape every
 // first-source arrival and second-source guard. Form the union of possible
 // partner-support universes by intersecting one witness universe per point.
 vector<S> universes(S u,S pool){vector<vector<S>> w(t);vector<vector<S>> rw(k);for(int x=0;x<t;x++){S rr=u&~has[x];while(rr){int r=take(rr);S ww=u&has[x];if(bad[r]&ww)continue;S allow=pool;while(ww){int a=take(ww);S jj=allow;while(jj){int j=take(jj);if(!(rows[r]&~(rows[a]|rows[j])))allow&=~B(j);}}if(covers(allow)){w[x].push_back(allow);rw[r].push_back(allow);}}if(w[x].empty())return {};}
  if(full_core){for(S z=u;z;){int r=take(z);if(rw[r].empty())return {};w.push_back(rw[r]);}}sort(w.begin(),w.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<S> result{pool};for(auto &ws:w){set<S> cand;for(S a:result)for(S z:ws)if(covers(a&z))cand.insert(a&z);vector<S> v(cand.begin(),cand.end());sort(v.begin(),v.end(),[](S a,S b){return pop(a)>pop(b);});result.clear();for(S a:v){bool dominated=false;for(S b:result)if(!(a&~b)){dominated=true;break;}if(!dominated)result.push_back(a);}if(result.empty())break;}
  return result;
 }
 // Optimistic greatest fixed point with actual first support A and unknown
 // second support between mandatory and pool. All updates are necessary.
 S reduce(const vector<int>& A,S pool,S must){
  vector<int>C=decode(pool);int na=A.size(),nc=C.size();vector<R>X(na*nc);vector<S>Y(t),Z(t);S alive=0,mand=0;for(int j=0;j<nc;j++){alive|=B(j);if(must&B(C[j]))mand|=B(j);}for(int i=0;i<na;i++)for(int j=0;j<nc;j++)X[i*nc+j]=full&~(rows[A[i]]|rows[C[j]]);for(int x=0;x<t;x++){for(int i=0;i<na;i++)if(!(rows[A[i]]&b(x)))Y[x]|=B(i);for(int j=0;j<nc;j++)if(!(rows[C[j]]&b(x)))Z[x]|=B(j);}
  auto actual=[&](S a){S res=0;while(a)res|=B(C[take(a)]);return res;};
  bool changed=true;while(changed){changed=false;S alive_global=actual(alive);if(!covers(alive_global)||!degree_fill(must,alive_global,n))return 0;
   // Y[x] B robber: every A-to-B arrival admits a response for each
   // actual C guard. Such possible guards must permit degrees >=2.
   for(int x=0;x<t;x++){S ii=Y[x];while(ii){int i=take(ii);R r=rows[A[i]];bool ok=true;for(int w=0;w<na&&ok;w++)if(rows[A[w]]&b(x)){S good=0,jj=alive;while(jj){int j=take(jj);if(r&X[w*nc+j])good|=B(j);}if((mand&~good)||!degree_fill(must,actual(good),n))ok=false;}
    if(ok){S good=0,jj=alive;while(jj){int j=take(jj);bool yes=false;if(rows[C[j]]&b(x)){for(int w=0;w<na;w++)if(r&X[w*nc+j]){yes=true;break;}}else yes=true;if(yes)good|=B(j);}if((mand&~good)||!degree_fill(must,actual(good),n))ok=false;}
    if(!ok){Y[x]&=~B(i);changed=true;}}
    if(!Y[x])return 0;
   }
   // Z[x] C robber: each actual C arrival has a response with every B
   // guard, and each actual B arrival has some possible C guard.
   S jj=alive;while(jj){int j=take(jj);R r=rows[C[j]];S good=0,ww=alive;while(ww){int w=take(ww);bool yes=true;for(int i=0;i<na;i++)if(!(r&X[i*nc+w])){yes=false;break;}if(yes)good|=B(w);}
    for(int x=0;x<t;x++)if(Z[x]&B(j)){S allowed=0,zz=alive;while(zz){int w=take(zz);if(!(rows[C[w]]&b(x))||(good&B(w)))allowed|=B(w);}bool ok=(mand&~allowed)==0&&degree_fill(must,actual(allowed),n);for(int i=0;i<na&&ok;i++)if(rows[A[i]]&b(x)){bool yes=false;S pp=alive;while(pp){int w=take(pp);if(r&X[i*nc+w]){yes=true;break;}}if(!yes)ok=false;}if(!ok){Z[x]&=~B(j);changed=true;}}
   }
   // Every initial x,c placement has a losing B vertex in Y[x] nonadjacent
   // to c. Since each actual B vertex has a C neighbor, Y[x] contains >=2
   // actual vertices. Symmetric statement for Z[x].
   vector<S> by,cz;S ua=0,seen_y=0,seen_z=0;for(int i:A)ua|=B(i);
   for(int x=0;x<t;x++){S yy=0,y=Y[x];seen_y|=y;while(y)yy|=B(A[take(y)]);by.push_back(yy);S z=Z[x]&alive;seen_z|=z;cz.push_back(actual(z));}
   if(full_core){if(pop(seen_y)!=na)return 0;S lost=alive&~seen_z;if(lost&mand)return 0;if(lost){alive&=~lost;changed=true;}}
   if(!degree_fill(ua,ua,m,by)||!degree_fill(must,actual(alive),n,cz))return 0;
   vector<R> qb(t),qc(t);for(int x=0;x<t;x++){S z=Y[x];while(z)qb[x]|=rows[A[take(z)]];z=Z[x]&alive;while(z)qc[x]|=rows[C[take(z)]];if(!qb[x]||!qc[x])return 0;}
   jj=alive;while(jj){int j=take(jj);bool ok=true;for(int i=0;i<na;i++){R r=X[i*nc+j],w=rows[A[i]]|rows[C[j]];while(w){int x=rtake(w);r&=qb[x]&qc[x];}if(!r)ok=false;if(r!=X[i*nc+j]){X[i*nc+j]=r;changed=true;}}if(!ok){if(mand&B(j))return 0;alive&=~B(j);changed=true;}}
   if(full_core){R unionX=0;S z=alive;while(z){int j=take(z);for(int i=0;i<na;i++)unionX|=X[i*nc+j];}if(unionX!=full)return 0;}
  }
  return actual(alive);
 }
 bool exact_projection(S u,S v){for(int x=0;x<t;x++){S rr=v&~has[x];bool ok=false;while(rr){int r=take(rr);bool good=true;S ww=v&has[x];while(ww&&good){int w=take(ww);S zz=u;while(zz){int z=take(zz);if(!(rows[r]&~(rows[w]|rows[z]))){good=false;break;}}}if(good){ok=true;break;}}if(!ok)return false;}return true;}
 void partner(S u,S pool){if(!covers(pool))return;auto A=decode(u);for(S p:universes(u,pool)){roots++;p=reduce(A,p,0);if(!p){dead++;continue;}
   if(n==0){cout<<"LIVE root ";for(int a:A)cout<<rows[a]<<",";cout<<" | ";for(int c:decode(p))cout<<rows[c]<<",";cout<<endl;continue;}
   auto dfs=[&](auto&&self,S must,S avail,int count)->void{nodes++;S p=must|avail;if(count){p=reduce(A,p,must);if(!p)return;avail&=p;}
    if(count>=2&&covers(must)&&degree_fill(must,must,n)&&exact_projection(u,must)){pairs++;if(reduce(A,must,must)){survivors++;cout<<"SURVIVE ";for(int a:A)cout<<rows[a]<<",";cout<<" | ";for(int c:decode(must))cout<<rows[c]<<",";cout<<endl;}}
    if(count==n)return;while(avail){int i=take(avail);self(self,must|B(i),avail,count+1);}
   };dfs(dfs,0,p,0);
  }
 }
 void run(){
  for(int c=2;c<=t-2;c++){int i=idx[(1u<<c)-1];S a=0;for(int j=i+1;j<k;j++)if(pc(rows[j])>=c)a|=B(j);vector<R> groups{rows[i],full&~rows[i]};
   auto dfs=[&](auto&&self,S s,S future,int size,S pool,const vector<R>& groups)->void{visited[size]++;if(visited[size]%100000==0)cerr<<"progress card="<<c<<" depth="<<size<<" visited="<<visited[size]<<" accepted="<<accepted[size]<<" roots="<<roots<<" dead="<<dead<<" survivors="<<survivors<<endl;
    if(size>=2&&covers(s)&&degree_fill(s,s,m)&&pro(s)){accepted[size]++;partner(s,pool);}
    if(size==m)return;while(future){int j=take(future);R r=rows[j];bool prefix=true;vector<R> newgroups;for(R g:groups){R in=g&r,out=g&~r;if(in&&out&&__builtin_ctz(out)<31-__builtin_clz(in)){prefix=false;break;}if(in)newgroups.push_back(in);if(out)newgroups.push_back(out);}if(!prefix)continue;S p=pool&compat[j];if(!covers(p))continue;S v=s|B(j);bool capacity=true;for(int x=0;x<t;x++)if(pop(v&has[x])>m-2||pop(v&~has[x])>m-2)capacity=false;if(!capacity)continue;
    if(full_core){bool good=true;for(S zz=v;zz;){int rr=take(zz);bool yes=false;for(int x=0;x<t;x++)if(!(rows[rr]&b(x))&&!(v&has[x]&bad[rr])){yes=true;break;}if(!yes){good=false;break;}}if(!good)continue;}
    if(!canonical(v))continue;self(self,v,future,size+1,p,newgroups);}
   };dfs(dfs,B(i),a,1,compat[i],groups);
   cerr<<"card="<<c<<" visited=";for(int z=1;z<=m;z++)cerr<<visited[z]<<",";cerr<<" accepted=";for(int z=1;z<=m;z++)cerr<<accepted[z]<<",";cerr<<" roots="<<roots<<" dead="<<dead<<" nodes="<<nodes<<" pairs="<<pairs<<" survivors="<<survivors<<endl;
  }
  cout<<"FINAL t="<<t<<" a="<<m<<" b="<<n<<" visited=";for(int z=1;z<=m;z++)cout<<visited[z]<<",";cout<<" accepted=";for(int z=1;z<=m;z++)cout<<accepted[z]<<",";cout<<" roots="<<roots<<" dead="<<dead<<" nodes="<<nodes<<" pairs="<<pairs<<" survivors="<<survivors<<endl;
 }
};
int main(int argc,char**argv){need(argc==4||argc==5,"usage t a b [full]");int t=stoi(argv[1]),a=stoi(argv[2]),b=stoi(argv[3]);need(t>=4&&t<=7&&a>=2&&a<=10&&(b==0||(b>=2&&b<=12)),"range");Problem p(t,a,b);p.full_core=argc==5; p.run();}

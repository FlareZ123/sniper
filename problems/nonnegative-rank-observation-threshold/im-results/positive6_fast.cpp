// Exact independent-style positive RANK-six enumeration, 2026-12-08.
// Depends only on constructive forest deletion/partition/cover lemmas.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t; using V=uint64_t;
int pc(U x){return __builtin_popcount(x);} int bc(V x){return __builtin_popcountll(x);} int ft(U x){return __builtin_ctz(x);} int ft64(V x){return __builtin_ctzll(x);}
using DS=array<U,20>;
DS init(int n){DS a{};for(int j=0;j<n;j++)a[j]=1u<<j;return a;}
bool add(DS &a,U s){U all=0;for(U u=s;u;u&=u-1){U c=a[ft(u)];if(all&c)return false;all|=c;}for(U u=all;u;u&=u-1)a[ft(u)]=all;return true;}
bool forest(const vector<U>&rows,int q,U rs,U cs){auto a=init(q);for(U u=rs;u;u&=u-1)if(!add(a,rows[ft(u)]&cs))return false;return true;}
bool packgo(const vector<U>&r,int i,int w,int T,DS const&a,U cand){if(w>=T)return true;int total=0;for(U u=cand;u;u&=u-1)total+=pc(r[ft(u)]);if(w+total<T)return false;while(cand){int j=ft(cand);cand&=cand-1;DS b=a;if(!add(b,r[j]))continue;U cc=cand;for(U u=cc;u;u&=u-1){int k=ft(u);if(pc(r[j]&r[k])>=2)cc&=~(1u<<k);}if(packgo(r,j,w+pc(r[j]),T,b,cc))return true;}return false;}
bool newpack(const vector<U>&r,int q,int T){int n=r.size();if(!n)return false;DS a=init(q);add(a,r.back());U c=(1u<<(n-1))-1;for(U u=c;u;u&=u-1)if(pc(r[ft(u)]&r.back())>=2)c&=~(1u<<ft(u));return packgo(r,n-1,pc(r.back()),T,a,c);}
bool anypack(const vector<U>&r,int q,int T){return packgo(r,-1,0,T,init(q),(1u<<r.size())-1);}
// All rows in a forest class must have pairwise intersection <=1.
// Search exactly for a partition with at least `save` mergers, allowing unused rows as singletons.
bool saving(const vector<U>&r,int q,U left,int save){if(save<=0)return true;if(pc(left)<=save)return false;int i=ft(left);U rest=left^(1u<<i),compat=rest;for(U u=compat;u;u&=u-1)if(pc(r[i]&r[ft(u)])>=2)compat&=~(1u<<ft(u));
 // Groups of size >save+1 are unnecessary: refine a forest class to reduce its saving.
 for(U s=compat;s;s=(s-1)&compat){int k=pc(s);if(k>save)continue;if(forest(r,q,s|(1u<<i),(1u<<q)-1)&&saving(r,q,rest^s,save-k))return true;}
 return saving(r,q,rest,save);
}
bool matching(const array<U,20>&adj,U left,int need){if(!need)return true;if(pc(left)<2*need)return false;int i=ft(left);U rest=left^(1u<<i);for(U u=adj[i]&rest;u;u&=u-1)if(matching(adj,rest^(1u<<ft(u)),need-1))return true;return matching(adj,rest,need);}
bool connected(const vector<U>&r,const vector<U>&c){U rs=1,cs=0;while(true){U nr=rs,nc=cs;for(U u=rs;u;u&=u-1)nc|=r[ft(u)];for(U u=nc;u;u&=u-1)nr|=c[ft(u)];if(nr==rs&&nc==cs)return pc(rs)==(int)r.size()&&pc(cs)==(int)c.size();rs=nr;cs=nc;}}
struct Cover {vector<V> maximal;array<vector<V>,64> by;unordered_set<V>fail;
 bool go(V rem,int k){if(!rem)return true;if(!k)return false;V key=rem*16+k;if(fail.count(key))return false;int maxc=0;for(V x:maximal){int z=bc(x&rem);if((x&rem)==rem)return true;maxc=max(maxc,z);}if(maxc*k<bc(rem)){fail.insert(key);return false;}int e=-1,best=INT32_MAX;for(V u=rem;u;u&=u-1){int i=ft64(u);if((int)by[i].size()<best){e=i;best=by[i].size();}}auto a=by[e];sort(a.begin(),a.end(),[&](V x,V y){return bc(x&rem)>bc(y&rem);});for(V x:a)if(go(rem&~x,k-1))return true;fail.insert(key);return false;}
 bool check(const vector<U>&r,int q,int RANK){int p=r.size(),m=0;vector<V> rm(p),cm(q);for(int i=0;i<p;i++)for(U s=r[i];s;s&=s-1){int j=ft(s);rm[i]|=1ull<<m;cm[j]|=1ull<<m;m++;}assert(m<60);vector<V>ru(1u<<p),cu(1u<<q);for(U s=1;s<ru.size();s++)ru[s]=ru[s&(s-1)]|rm[ft(s)];for(U s=1;s<cu.size();s++)cu[s]=cu[s&(s-1)]|cm[ft(s)];unordered_set<V> masks;for(U s=1;s<ru.size();s++)for(U t=1;t<cu.size();t++){V v=ru[s]&cu[t];if(v&&!masks.count(v)&&forest(r,q,s,t))masks.insert(v);}vector<V> all(masks.begin(),masks.end());sort(all.begin(),all.end(),[](V a,V b){return bc(a)>bc(b)||(bc(a)==bc(b)&&a<b);});for(V v:all){bool sub=false;for(V w:maximal)if((v&w)==v){sub=true;break;}if(!sub){maximal.push_back(v);for(V u=v;u;u&=u-1)by[ft64(u)].push_back(v);}}return go((1ull<<m)-1,RANK);}
};
struct Group {int st,n,d;}; // columns in order of final degree, then lexicographic prefix
struct Cnt{V keys=0,keyskip=0,nodes=0,mandatory=0,capacity=0,rowpack=0,colpack=0,partition=0,rowcomb=0,disconn=0,residual=0,covered=0,bad=0;};
int m,RANK,PREV,T,D,p,q; Cnt tot;
vector<vector<int>> seq(int n,int sum,int cap){vector<vector<int>>out;vector<int>a;function<void(int,int,int)>go=[&](int k,int s,int c){if(!k){if(!s)out.push_back(a);return;}for(int x=min(c,s-2*(k-1));x>=max(2,(s+k-1)/k);x--){a.push_back(x);go(k-1,s-x,x);a.pop_back();}};go(n,sum,cap);return out;}
// Necessary twice-intersection constraints for non-deletable pairs and one-merger obstruction.
bool keyok(const vector<int>&r,const vector<int>&c){int demand=0,supply=0;for(int x:c)supply+=x*(x-1)/2;for(int i=0;i<(int)r.size();i++){int d=0;for(int j=0;j<(int)r.size();j++)if(i!=j&&(r[i]+r[j]>=T||(int)r.size()==RANK+1))d+=2;demand+=d;int maxd=0;for(int j=0;j<r[i];j++)maxd+=c[j]-1;if(d>maxd)return false;}return demand<=2*supply;}
struct Search{
 vector<int> rd,cd,rem;vector<U> r,c;array<U,20> rm{},cm{}; // bitmasks of mandatory neighbors
 int cap; // number of rows assigned
 Search(vector<int> a,vector<int>b):rd(move(a)),cd(move(b)),rem(cd),c(q){for(int i=0;i<p;i++)for(int j=0;j<p;j++)if(i!=j&&(rd[i]+rd[j]>=T||p==RANK+1))rm[i]|=1u<<j;for(int i=0;i<q;i++)for(int j=0;j<q;j++)if(i!=j&&(cd[i]+cd[j]>=T||q==RANK+1))cm[i]|=1u<<j;}
 bool possible(int i){ // rows [0,i) now fixed
   int future=p-i;int futurepair=0;for(int j=i;j<p;j++)futurepair+=rd[j]*(rd[j]-1)/2;
   int demand=0;array<U,20> adj{};vector<U> saturated;
   for(int a=0;a<q;a++){
     if(rem[a]<0||rem[a]>future)return false;
     if(rem[a]==0)saturated.push_back(c[a]);
     int need=0;
     for(int b=0;b<q;b++)if(a!=b){int common=pc(c[a]&c[b]);int ub=common+min(rem[a],rem[b]);if((cm[a]>>b)&1u){if(ub<2)return false;need+=max(0,2-common);}if(ub<=1)adj[a]|=1u<<b;}
     int maxsup=0;for(int j=i;j<i+rem[a];j++)maxsup+=rd[j]-1;if(need>maxsup)return false;demand+=need;
   }
   if(demand>2*futurepair)return false;
   if(q-RANK<=q/2&&matching(adj,(1u<<q)-1,q-RANK)){tot.partition++;return false;}
   if(anypack(saturated,p,T)){tot.colpack++;return false;}
   if((int)saturated.size()>q-RANK&&saving(saturated,p,(1u<<saturated.size())-1,q-RANK)){tot.partition++;return false;}
   // Every processed row must meet each mandatory future row at least twice.
   U avail=0;for(int j=0;j<q;j++)if(rem[j])avail|=1u<<j;
   U fixed=(1u<<i)-1,unfixed=((1u<<p)-1)^fixed;
   for(int a=0;a<i;a++){
     int n=pc(rm[a]&unfixed);if(!n)continue;
     if(pc(r[a]&avail)<2)return false;int sum=0;for(U u=r[a];u;u&=u-1)sum+=rem[ft(u)];if(sum<2*n)return false;
   }
   for(int a=i;a<p;a++){
     U need=rm[a]&fixed;if(!need)continue;int weights[20]{},count=0;for(U u=avail;u;u&=u-1){int j=ft(u);weights[count++]=pc(c[j]&need);}sort(weights,weights+count,greater<int>());int s=0;for(int j=0;j<min(count,rd[a]);j++)s+=weights[j];if(s<2*pc(need))return false;
   }
   return true;
 }
 void leaf(){if(!connected(r,c)){tot.disconn++;return;}tot.residual++; // all exact one-side prunes already applied
   Cover x;if(x.check(r,q,RANK)){tot.covered++;return;}
   tot.bad++;printf("BADPAT %d %d",p,q);for(U x:r)printf(" %u",x);puts("");fflush(stdout);
 }
 void go(vector<Group> const&groups,int i){tot.nodes++;if(i==p){leaf();return;}vector<Group> next;choose(groups,next,i,0,rd[i],0);}
 void choose(vector<Group>const&g,vector<Group>&next,int i,int at,int need,U mask){
   if(at==(int)g.size()){
     if(need)return;
     if(i&&rd[i]==rd[i-1]&&mask<r.back())return;
     // Exact new-row pair constraints.
     for(U u=rm[i]&((1u<<i)-1);u;u&=u-1)if(pc(mask&r[ft(u)])<2){tot.mandatory++;return;}
     r.push_back(mask);
     if(newpack(r,q,T)){tot.rowpack++;r.pop_back();return;}
     if(i+1>p-RANK&&saving(r,q,(1u<<(i+1))-1,p-RANK)){tot.partition++;r.pop_back();return;}
     for(U u=mask;u;u&=u-1){int j=ft(u);rem[j]--;c[j]|=1u<<i;}
     if(possible(i+1))go(next,i+1);else tot.capacity++;
     for(U u=mask;u;u&=u-1){int j=ft(u);rem[j]++;c[j]^=1u<<i;}
     r.pop_back();return;
   }
   auto [st,n,d]=g[at];int j=q-st-1;int left=rem[j]; // every column in group has same rem and final degree
   int future=p-i-1;
   // If rem exceeds future, all columns must be used now. If rem=0, none may be used.
   int lo=left>future?n:0,hi=left?min(n,need):0;
   for(int x=lo;x<=hi;x++){
     int old=next.size();if(n>x)next.push_back({st,n-x,d});if(x)next.push_back({st+n-x,x,d});
     U addmask=x?((1u<<x)-1)<<(q-st-n):0;
     choose(g,next,i,at+1,need-x,mask|addmask);
     next.resize(old);
   }
 }
 void run(){vector<Group>g;for(int a=0;a<q;){int b=a+1;while(b<q&&cd[q-b-1]==cd[q-a-1])b++;g.push_back({a,b-a,cd[q-a-1]});a=b;}go(g,0);}
};
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):33;RANK=argc>2?atoi(argv[2]):6;PREV=argc>3?atoi(argv[3]):25;T=m-PREV;D=T-1;assert(m<60&&RANK<16&&D>0);int p0=argc>4?atoi(argv[4]):RANK+1,p1=argc>4?p0:m/2;
 for(p=p0;p<=p1;p++){int q0=argc>5?atoi(argv[5]):p,q1=argc>5?q0:m/2;for(q=q0;q<=q1;q++){
   if(p<RANK+1||q<p||m<2*q||m>p*min(q,D)||m>q*min(p,D)||2*(p+q)>m+D+2*(D/2))continue;
   auto start=chrono::steady_clock::now();tot=Cnt{};auto rs=seq(p,m,min(D,q)),cs=seq(q,m,min(D,p));
   for(auto const& rd:rs)for(auto const&cd0:cs){if(p==q&&rd<cd0)continue;tot.keys++;
     if((p==RANK+1&&cd0.front()<p)||(q==RANK+1&&rd.front()<q)){tot.rowcomb++;continue;}
     if(!keyok(rd,cd0)||!keyok(cd0,rd)){tot.keyskip++;continue;}
     auto cd=cd0; // bit index j corresponds to descending order from low bit to high bit; groups traverse reverse.
     Search s(rd,cd);s.run();
   }
   printf("size %d %d %d keys %llu keyskip %llu rowcombkeys %llu nodes %llu mandatory %llu capacity %llu rowpack %llu colpack %llu partition %llu disconn %llu residual %llu cover %llu BAD %llu time %.3f\n",m,p,q,(unsigned long long)tot.keys,(unsigned long long)tot.keyskip,(unsigned long long)tot.rowcomb,(unsigned long long)tot.nodes,(unsigned long long)tot.mandatory,(unsigned long long)tot.capacity,(unsigned long long)tot.rowpack,(unsigned long long)tot.colpack,(unsigned long long)tot.partition,(unsigned long long)tot.disconn,(unsigned long long)tot.residual,(unsigned long long)tot.covered,(unsigned long long)tot.bad,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);
 }}
}

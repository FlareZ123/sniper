// Exact three-row reduction for one coordinate 3-cycle + two shifts, 25 orbits.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using M=__uint128_t;constexpr M FULL=(M(1)<<81)-1;
M B[81];int type[81];vector<array<int,81>> actions;
int pc(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int low(M x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
int rot(int x){return x/3+9*(x%3);}int hd(int a,int b,int n){int d=0;while(n--){d+=a%3!=b%3;a/=3;b/=3;}return d;}
int g(int x){return rot(x%27)+27*((x/27%3+1)%3)+81*((x/81%3+1)%3);}
int gauge(int x){while(x/27%3)x=g(x);return x%27+27*(x/81%3);}
M expand(M x){M m=0;for(;x;x&=x-1)m|=B[low(x)];return m;}
void print(M x){for(;x;x&=x-1)cout<<low(x)<<' ';cout<<'\n';}
void init(){int pw[5]={1,3,9,27,81};for(int u=0;u<81;u++){
 int a=u%27+81*(u/27);for(int j=0;j<5;j++)for(int x=0;x<3;x++)B[u]|=M(1)<<gauge(a+(x-a/pw[j]%3)*pw[j]);
 int i=u%3,j=u/3%3,k=u/9%3;type[u]=(i==j&&j==k)?0:(i!=j&&i!=k&&j!=k)?2:1;
 assert(pc(B[u])==(type[u]==0?9:11));
 }
 for(int x=0;x<81;x++)for(int y=0;y<81;y++)assert(bool(B[x]&(M(1)<<y))==bool(B[y]&(M(1)<<x)));
 array<int,3>a={0,1,2};do{array<int,3>p={0,1,2};do{
  int odd=((p[0]>p[1])+(p[0]>p[2])+(p[1]>p[2]))%2;int sign=odd?2:1;
  for(int s=0;s<2;s++)for(int d=0;d<3;d++)for(int e=0;e<3;e++){
   array<int,81>q;
   for(int u=0;u<81;u++){int v[3]={u%3,u/3%3,u/9%3};int z=u/27,first=a[v[p[0]]]+3*a[v[p[1]]]+9*a[v[p[2]]];int b=(sign*(s?z:0)+d)%3,c=(sign*(s?0:z)+e)%3;q[u]=gauge(first+27*b+81*c);}
   for(int x=0;x<81;x++){M m=0;for(M b=B[x];b;b&=b-1)m|=M(1)<<q[low(b)];assert(m==B[q[x]]);}
   actions.push_back(q);
  }
 }while(next_permutation(p.begin(),p.end()));}while(next_permutation(a.begin(),a.end()));
 sort(actions.begin(),actions.end());actions.erase(unique(actions.begin(),actions.end()),actions.end());assert(actions.size()==216);
 for(int t=0;t<3;t++){int a=t==0?0:t==1?1:5;set<int>s;for(auto&p:actions)s.insert(p[a]);for(int x=0;x<81;x++)assert(bool(s.count(x))==(type[x]==t));}
}
uint64_t pack(vector<int>x){uint64_t a=0;for(int v:x)a=(a<<7)|v;return a;}
vector<int>unpack(uint64_t x,int k){vector<int>a(k);for(int i=k-1;i>=0;i--){a[i]=x&127;x>>=7;}return a;}
bool extraCover(M d1,M d2,int s){
 if(!d1)return true;if(!s||pc(d1)+pc(d2)>12*s)return false;
 int best=99;M pivot=0;
 for(M a=d1;a;a&=a-1){int x=low(a);M options=B[x];int n=pc(options);if(n<best){best=n;pivot=options;}}
 for(M a=pivot;a;a&=a-1){int y=low(a);M b=B[y];M nd2=d2&~b;M nd1=(d1&~b)|(d2&b);nd1&=~(M(1)<<y);
 if(extraCover(nd1,nd2,s-1))return true;}
 return false;
}
bool cheap(M C,M I,int k){M U=FULL^I,T=I&~C;int s=25-k-pc(U);if(s<0)return false;M d1=0,d2=0;
 for(M t=T;t;t&=t-1){int x=low(t);int n=pc(B[x]&U);if(n<2){d1|=M(1)<<x;if(!n)d2|=M(1)<<x;}}
 if(pc(d1)+pc(d2)>12*s)return false;if(s<=3&&!extraCover(d1,d2,s))return false;
 if(!s){M adj[81]={};for(M a=T;a;a&=a-1){M e=B[low(a)]&U;if(pc(e)==2){int x=low(e),y=low(e&(e-1));adj[x]|=M(1)<<y;adj[y]|=M(1)<<x;}}
 M visited=0;for(M a=U;a;a&=a-1){int v=low(a);if(visited>>v&1)continue;M one=M(1)<<v,two=0,front=one;bool color=false;while(front){M nb=0;for(M w=front;w;w&=w-1)nb|=adj[low(w)];if(color){if(nb&two)return false;front=nb&~one;one|=front;}else{if(nb&one)return false;front=nb&~two;two|=front;}color=!color;}visited|=one|two;}}
 return true;
}
uint64_t raw=0;
void enumerate(int lo,int left,int target,M covered,uint64_t packed,int t,vector<uint64_t>&v){
 if(pc(covered)+11*left<target)return;
 if(!left){raw++;M C=0;for(auto x:unpack(packed,target-56))C|=M(1)<<x;if(cheap(C,covered,target-56))v.push_back(packed);return;}
 for(int x=lo;x<=81-left;x++)if(type[x]>=t)enumerate(x+1,left-1,target,covered|B[x],(packed<<7)|x,t,v);
}
struct Lift{
 M C0,U0,T,C1found=0,C2found=0;int m1,m2;uint64_t nodes=0,extrasNodes=0;
 Lift(M c,int m):C0(c),m1(m){m2=25-pc(C0)-m1;U0=FULL^expand(C0);T=FULL&~(C0|U0);}
 // A target in T is covered in both other rows if selected itself or
 // adjacent to a double. Otherwise selected neighbors must use both colors.
 bool color(M a,M b,M un,const vector<M>&edges,int ca,int cb){
  nodes++;
  for(;;){bool change=false;
   if(pc(a)>ca||pc(b)>cb)return false;
   if(pc(a)==ca&&un){b|=un;un=0;change=true;}
   else if(pc(b)==cb&&un){a|=un;un=0;change=true;}
   for(M e:edges){if((e&a)&&(e&b))continue;M u=e&un;
    if(!u)return false;
    if(pc(u)==1){if(!(e&a)){a|=u;un^=u;change=true;}else if(!(e&b)){b|=u;un^=u;change=true;}}
   }
   if(!change)break;
  }
  if(pc(a)>ca||pc(b)>cb)return false;
  M v=0;int best=100;
  for(M e:edges)if(!(e&a)||!(e&b)){M u=e&un;int p=pc(u);if(p<best){best=p;v=M(1)<<low(u);}}
  if(!v){int n=pc(un),na=min(n,ca-pc(a));if(n-na>cb-pc(b))return false;for(int i=0;i<na;i++){M bit=un&-un;a|=bit;un^=bit;}b|=un;C1found=a;C2found=b;return true;}
  return color(a|v,b,un^v,edges,ca,cb)||color(a,b|v,un^v,edges,ca,cb);
 }
 bool colorTest(M singles,const vector<M>&edges,int ca,int cb){M a=0,b=0;if(ca==cb&&singles){a=singles&-singles;singles^=a;}return color(a,b,singles,edges,ca,cb);}
 bool search(M selected,M doub,M forbidden,int left){
  extrasNodes++;M todo=T&~(selected|expand(doub)),singles=selected&~doub;
  vector<M>edges;vector<int>targets;M pivot=0;int best=100,def=0;
  for(M w=todo;w;w&=w-1){int x=low(w);M e=B[x]&singles;int n=pc(e);if(n<2){def+=2-n;M opt=B[x]&~(doub|forbidden);if(!opt)return false;int p=pc(opt);if(p<best){best=p;pivot=opt;}}
   else{edges.push_back(e);targets.push_back(x);}}
  if(def>12*left)return false;
  if(!pivot){
   int ca=m1-pc(doub),cb=m2-pc(doub);if(ca<0||cb<0)return false;
   if(colorTest(singles,edges,ca,cb)){C1found|=doub;C2found|=doub;return true;}
   if(!left)return false;
   // Shrink an unsatisfiable set of bichromatic constraints. Any extension
   // must alter the selection in at least one of its target neighborhoods.
   vector<M>core=edges;vector<int>ct=targets;
   for(int i=(int)core.size()-1;i>=0;i--){vector<M>e=core;e.erase(e.begin()+i);if(!colorTest(singles,e,ca,cb)){core.swap(e);ct.erase(ct.begin()+i);}}
   for(int x:ct)pivot|=B[x];pivot&=~(doub|forbidden);
  }
  if(!left||!pivot)return false;
  // Partition solutions according to first available next incidence in pivot.
  vector<pair<int,int>>opts;
  for(M a=pivot;a;a&=a-1){int x=low(a);int score=pc(B[x]&todo)+2*bool((M(1)<<x)&todo);opts.push_back({-score,x});}
  sort(opts.begin(),opts.end());M f=forbidden;
  for(auto [score,x]:opts){M bit=M(1)<<x;if(search(selected|bit,doub|(selected&bit),f,left-1))return true;f|=bit;}
  return false;
 }
 bool run(){int slack=25-pc(C0)-pc(U0);if(!search(U0,0,0,slack))return false;assert(pc(C1found)<=m1&&pc(C2found)<=m2);assert((expand(C0)|C1found|C2found)==FULL);assert((expand(C1found)|C0|C2found)==FULL);assert((expand(C2found)|C0|C1found)==FULL);cout<<"COVER:\n";print(C0);print(C1found);print(C2found);return true;}
};
int main(int argc,char**argv){init();for(int k=6;k<=8;k++){if(argc>1&&k!=atoi(argv[1]))continue;raw=0;vector<uint64_t>v;for(int t=0;t<3;t++){int a=t==0?0:t==1?1:5;enumerate(a+1,k-1,56+k,B[a],a,t,v);cout<<"k="<<k<<" anchor_type="<<t<<" cumulative="<<v.size()<<" raw="<<raw<<endl;}assert(is_sorted(v.begin(),v.end()));vector<char>seen(v.size());uint64_t rep=0,marked=0,lifts=0,nodes=0,extrasNodes=0;array<uint64_t,82>counts{};
 for(size_t i=0;i<v.size();i++)if(!seen[i]){auto s=unpack(v[i],k);M C0=0;int t=type[s[0]],base=s[0];for(int x:s)C0|=M(1)<<x;assert(base==(t==0?0:t==1?1:5));counts[pc(expand(C0))]++;
  for(auto&a:actions){vector<int>r(k);for(int j=0;j<k;j++)r[j]=a[s[j]];sort(r.begin(),r.end());if(r[0]!=base)continue;auto it=lower_bound(v.begin(),v.end(),pack(r));assert(it!=v.end()&&*it==pack(r));size_t j=it-v.begin();if(!seen[j]){seen[j]=1;marked++;}}
  rep++;for(int m1=k;m1<=(25-k)/2;m1++){Lift lift(C0,m1);lifts++;if(lift.run())return 1;nodes+=lift.nodes;extrasNodes+=lift.extrasNodes;}
  if(rep%1000==0)cout<<"k="<<k<<" rep="<<rep<<" marked="<<marked<<"/"<<v.size()<<" nodes="<<nodes<<" extrasNodes="<<extrasNodes<<endl;
 }
 assert(marked==v.size());cout<<"k="<<k<<" anchored="<<v.size()<<" reps="<<rep<<" lifts="<<lifts<<" nodes="<<nodes<<" extrasNodes="<<extrasNodes<<'\n';for(int q=56+k;q<=81;q++)if(counts[q])cout<<"coverage="<<q<<" reps="<<counts[q]<<'\n';cout<<flush;}
 cout<<"NO COVER\n";
}

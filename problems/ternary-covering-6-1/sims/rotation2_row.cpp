// Exact three-row reduction for one coordinate 3-cycle + two shifts.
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
 // Normalizer: independent shifts of the last two coordinates, their swap,
 // a common alphabet permutation of first triple, and its coordinate permutation;
 // an odd coordinate permutation reverses the cyclic action and the two shifts.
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
void enumerate(int lo,int left,int target,M covered,uint64_t packed,int t,vector<uint64_t>&v){
 if(pc(covered)+11*left<target)return;
 if(!left){v.push_back(packed);return;}
 for(int x=lo;x<=81-left;x++)if(type[x]>=t)enumerate(x+1,left-1,target,covered|B[x],(packed<<7)|x,t,v);
}
struct Lift{
 M C0,U0,T,C1found=0,C2found=0;vector<int>in,out;int m1,m2,mincov,slack;uint64_t leaves=0,nodes=0,passed=0;
 Lift(M c,int m):C0(c),m1(m){m2=24-pc(C0)-m1;U0=FULL^expand(C0);T=FULL&~(C0|U0);for(int i=0;i<81;i++)((U0>>i)&1?in:out).push_back(i);mincov=57+m1;if(pc(C0)==m1&&m1==m2)mincov=max(mincov,pc(FULL^U0));}
 bool complete(M S,M need,int r){nodes++;if(!need){C2found=S;return true;}if(!r||pc(need)>11*r)return false;int best=12;M options=0;for(M a=need;a;a&=a-1){int x=low(a);M cand=B[x]&~S;int q=pc(cand);if(q<best){best=q;options=cand;}}if(!best)return false;for(M a=options;a;a&=a-1){int x=low(a);if(complete(S|(M(1)<<x),need&~B[x],r-1))return true;}return false;}
 bool check(M C1,M I1){leaves++;if(pc(I1)<mincov)return false;M R=(U0&~C1)|((FULL^I1)&~C0);int left=m2-pc(R);if(left<0)return false;passed++;M need=FULL&~(expand(R)|C0|C1);if(complete(R,need,left)){C1found=C1;return true;}return false;}
 bool rec_out(int lo,int r,M c,M I){if(pc(I)+11*r<mincov||pc(T&~I)>slack+11*r)return false;if(!r)return check(c,I);for(int i=lo;i<=(int)out.size()-r;i++){int a=out[i];if(rec_out(i+1,r-1,c|(M(1)<<a),I|B[a]))return true;}return false;}
 bool rec_in(int lo,int r,int outside,M c,M I){if(pc(I)+11*(r+outside)<mincov||pc(T&~I)>slack+11*(r+outside))return false;if(!r)return rec_out(0,outside,c,I);for(int i=lo;i<=(int)in.size()-r;i++){int a=in[i];if(rec_in(i+1,r-1,outside,c|(M(1)<<a),I|B[a]))return true;}return false;}
 bool run(){int maxout=m1+m2-pc(U0);int lim=min(m1,m1==m2?maxout/2:maxout);for(int j=0;j<=lim;j++){slack=maxout-j;if(rec_in(0,m1-j,j,0,0)){assert(pc(C1found)==m1&&pc(C2found)<=m2);assert((expand(C0)|C1found|C2found)==FULL);assert((expand(C1found)|C0|C2found)==FULL);assert((expand(C2found)|C0|C1found)==FULL);cout<<"COVER:\n";print(C0);print(C1found);print(C2found);return true;}}return false;}
};
int main(int argc,char**argv){init();for(int k=6;k<=8;k++){if(argc>1&&k!=atoi(argv[1]))continue;vector<uint64_t>v;for(int t=0;t<3;t++){int a=t==0?0:t==1?1:5;enumerate(a+1,k-1,57+k,B[a],a,t,v);cout<<"k="<<k<<" anchor_type="<<t<<" cumulative="<<v.size()<<endl;}assert(is_sorted(v.begin(),v.end()));vector<char>seen(v.size());uint64_t rep=0,marked=0,lifts=0,leaves=0,nodes=0,passed=0;array<uint64_t,82>counts{};
 for(size_t i=0;i<v.size();i++)if(!seen[i]){auto s=unpack(v[i],k);M C0=0;int t=type[s[0]],base=s[0];for(int x:s)C0|=M(1)<<x;assert(base==(t==0?0:t==1?1:5));counts[pc(expand(C0))]++;
  for(auto&a:actions){vector<int>r(k);for(int j=0;j<k;j++)r[j]=a[s[j]];sort(r.begin(),r.end());if(r[0]!=base)continue;auto it=lower_bound(v.begin(),v.end(),pack(r));assert(it!=v.end()&&*it==pack(r));size_t j=it-v.begin();if(!seen[j]){seen[j]=1;marked++;}}
  rep++;for(int m1=k;m1<=(24-k)/2;m1++){Lift lift(C0,m1);lifts++;if(lift.run())return 1;leaves+=lift.leaves;nodes+=lift.nodes;passed+=lift.passed;}
  if(rep%10000==0)cout<<"k="<<k<<" rep="<<rep<<" marked="<<marked<<"/"<<v.size()<<" leaves="<<leaves<<" passed="<<passed<<" nodes="<<nodes<<endl;
 }
 assert(marked==v.size());cout<<"k="<<k<<" anchored="<<v.size()<<" reps="<<rep<<" lifts="<<lifts<<" leaves="<<leaves<<" passed="<<passed<<" nodes="<<nodes<<'\n';for(int q=57+k;q<=81;q++)if(counts[q])cout<<"coverage="<<q<<" reps="<<counts[q]<<'\n';cout<<flush;}
 cout<<"NO COVER\n";
}

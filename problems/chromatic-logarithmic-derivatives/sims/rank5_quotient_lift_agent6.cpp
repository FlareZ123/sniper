// Exact actual-lift fallback for unresolved rank-four quotient profiles.
#define main quotient_main
#include "rank5_quotient_agent6.cpp"
#undef main
#include <boost/multiprecision/cpp_int.hpp>
#include <set>
#include <map>
using boost::multiprecision::cpp_int;
struct Lift {int id,v;vector<int> g;};
vector<Core> Q,orig;vector<vector<Lift>> lifts;
ll lift_raw=0,lift_nonsimple=0,lift_prior=0,lift_test=0,lift_wit=0,lift_unresolved=0,lift_exact=0,lift_profiles=0;
ll lift_nodes=0,lift_depth=0;
// Exact nonnegative moment envelope, four times the endpoint quadratic.
bool safe_lift(const H&h,int a,int b,Moment A,Moment B,int dep){
 ++lift_nodes;lift_depth=max(lift_depth,ll(dep));I DD=I(B.hi-A.lo)*(B.hi-A.lo);
 I E=maxquad4(A.E,B.E,DD),Tau=I(N-a)*(N-a);
 if(E*Tau<4*I(T)*T*(I(h.d)*Tau+I(N)*N))return true;
 if(b-a<=1)return false;
 int mid=(a+b)/2;Moment C=moment(h,mid);return safe_lift(h,a,mid,A,C,dep+1)&&safe_lift(h,mid,b,C,B,dep+1);
}
H poly5(const Core&C,const vector<int>&l,int M){
 H h;h.d=M-5;int half=C.p/2,sz1=1<<half,sz2=1<<(C.p-half),a[64]={},b[64]={};
 for(int x=1;x<sz1;++x)a[x]=a[x&(x-1)]+l[__builtin_ctz(unsigned(x))];for(int x=1;x<sz2;++x)b[x]=b[x&(x-1)]+l[half+__builtin_ctz(unsigned(x))];
 for(auto t:C.terms){int j=a[t.mask&(sz1-1)]+b[t.mask>>half]-t.k;assert(j>=0&&j<=M);h.c[j]+=t.c;}
 for(int j=0;j<5;++j)for(int k=1;k<=M;++k)h.c[k]+=h.c[k-1];
 for(int j=0;j<=M;++j){assert(h.c[j]>=0);if(j>h.d)assert(h.c[j]==0);}assert(h.c[0]==1);return h;
}
// Exact Bernstein fallback: return 0 certificate, 1 witness, 2 unresolved.
int exact_rec(const vector<cpp_int>&b,int depth,uint64_t left){
 int n=int(b.size())-1;bool nonneg=true,positive=false;for(auto&v:b){nonneg&=v>=0;positive|=v>0;}if(nonneg&&positive)return 0;
 if(depth>=24)return 2;
 vector<cpp_int> cur=b,l(n+1),r(n+1);l[0]=cur[0]<<n;r[n]=cur[n]<<n;
 for(int k=1;k<=n;++k){for(int i=0;i<=n-k;++i)cur[i]+=cur[i+1];l[k]=cur[0]<<(n-k);r[n-k]=cur[n-k]<<(n-k);}
 if(cur[0]<=0){cerr<<"WITNESS z="<<(2*left+1)<<"/"<<(uint64_t(1)<<(depth+1))<<"\n";return 1;}
 int x=exact_rec(l,depth+1,2*left);return x?x:exact_rec(r,depth+1,2*left+1);
}
int exact_lift(const H&h){
 ++lift_exact;int d=h.d,n=2*d+2;vector<I> RR(2*d+1),DD(2*d+1),P(n+1);
 for(int i=0;i<=d;++i)for(int j=0;j<=d;++j){I v=I(h.c[i])*h.c[j];RR[i+j]+=v;DD[i+j]+=v*i*j;}
 for(int j=0;j<=2*d;++j){I u=(I(d)-I(j)*(j+1)/2)*RR[j]+2*DD[j];P[j]+=u+RR[j];P[j+1]-=2*u;P[j+2]+=u;}
 vector<cpp_int> fact(n+1),B(n+1);fact[0]=1;for(int j=1;j<=n;++j)fact[j]=fact[j-1]*j;
 for(int i=0;i<=n;++i){cpp_int choose=1;for(int j=0;j<=i;++j){B[i]+=cpp_int(P[j])*choose*fact[j]*fact[n-j];choose=choose*(i-j)/(j+1);}}
 assert(B[0]>0&&B[n]>0);return exact_rec(B,0,0);
}
bool prior(const Core&C,const vector<int>&l){
 if(C.p<=8||C.id==1||C.id==18||C.id==23||C.id==25||C.id==30||C.id==48)return true;
 int mn=*min_element(l.begin(),l.end()),mx=*max_element(l.begin(),l.end());
 return mx-mn<=2||mn>=5||(C.p>=11&&mn>=4)||(C.p==12&&count_if(l.begin(),l.end(),[](int a){return a<4;})==1);
}
void eval_lift(const Core&C,const vector<int>&l,int v,int M){
 // The selected class is fixed by the stabilizer; this pruning retains one representative of every marked lift orbit.
 for(auto&a:C.aut)if(a[v]==v){for(int i=0;i<C.p;++i){if(l[i]<l[a[i]])break;if(l[i]>l[a[i]])return;}}
 ++lift_raw;for(int w:C.words){int s=0;for(int i=0;i<C.p;++i)if(w>>i&1)s+=l[i];if(s<3){++lift_nonsimple;return;}}
 if(prior(C,l)){++lift_prior;return;}
 ++lift_test;H h=poly5(C,l,M);if(safe_lift(h,0,ZMAX,moment(h,0),moment(h,ZMAX),0))return;
 int q=exact_lift(h);if(q){if(q==1)++lift_wit;else ++lift_unresolved;cerr<<"LIFTFAIL "<<C.id<<" v="<<v<<" M="<<M<<":";for(int x:l)cerr<<" "<<x;cerr<<" kind="<<q<<"\n";}
}
void enumerate_lifts(const Core&C,const vector<vector<int>>&G,const vector<int>&q,vector<int>&l,int v,int pos,int M){
 if(pos==int(G.size())){eval_lift(C,l,v,M);return;}
 auto&g=G[pos];int len=q[pos];assert(g.size()==1||g.size()==2);
 if(g.size()==1){if(len>L)return;l[g[0]]=len;enumerate_lifts(C,G,q,l,v,pos+1,M);}
 else for(int a=max(1,len-L);a<=min(L,len-1);++a){l[g[0]]=a;l[g[1]]=len-a;enumerate_lifts(C,G,q,l,v,pos+1,M);}
}
void profile(int id,const vector<int>&q,int M){
 ++lift_profiles;set<vector<int>> orbit;
 for(auto&a:Q[id].aut){vector<int>w(q.size());for(int i=0;i<int(q.size());++i)w[i]=q[a[i]];orbit.insert(w);}
 ll b=lift_raw,t=lift_test,f=lift_wit+lift_unresolved;
 for(auto&u:lifts[id]){
  auto&C=orig[u.id];if(C.p<=8||C.id==1||C.id==18||C.id==23||C.id==25||C.id==30||C.id==48)continue;
  vector<vector<int>> G(q.size());for(int i=0;i<C.p;++i)if(i!=u.v)G[u.g[i]].push_back(i);
  vector<int>l(C.p);l[u.v]=L;
  for(auto&w:orbit)enumerate_lifts(C,G,w,l,u.v,0,M+L);
 }
 cout<<"profile "<<id<<" M="<<M<<":";for(int x:q)cout<<" "<<x;cout<<" raw "<<lift_raw-b<<" tested "<<lift_test-t<<" failed "<<lift_wit+lift_unresolved-f<<"\n"<<flush;
}
int main(int argc,char**argv){
 assert(argc>=4);L=stoi(argv[3]);assert(L>=2&&L<=24);
 for(int z=0;z<=N;++z){auto&p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<=MAXM;++j){p.lo[j]=p.lo[j-1]*z/N;p.hi[j]=(p.hi[j-1]*z+N-1)/N;p.ml[j]=j*p.lo[j];p.mh[j]=j*p.hi[j];p.ah[j]=j*j*p.hi[j];}}
 ifstream in(argv[1]);int count;in>>brank>>count;
 for(int c=0;c<count;++c){Core C;int A,R,B,K,u;in>>C.id>>C.p>>A>>R>>B>>K;for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;C.bases.resize(K);for(auto&t:C.bases)in>>t.mask>>t.Ia>>t.Ea;Q.push_back(C);}
 ifstream in5(argv[2]);in5>>count;for(int c=0;c<count;++c){Core C;int A,R,B,u;in5>>C.id>>C.p>>A>>R>>B;for(int j=0;j<C.p;++j)in5>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in5>>x;C.terms.resize(R);for(auto&t:C.terms)in5>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in5>>x;orig.push_back(C);}
 in5>>count;lifts.resize(count);for(int i=0;i<count;++i){int id,k;in5>>id>>k;assert(id==i);for(int j=0;j<k;++j){Lift u;in5>>u.id>>u.v;u.g.resize(orig[u.id].p);for(int&x:u.g)in5>>x;lifts[i].push_back(u);}}
 string line;set<pair<int,vector<int>>> seen;
 while(getline(cin,line)){if(line.rfind("FAIL ",0)!=0)continue;int id,M;char ch;istringstream ss(line.substr(5));ss>>id>>ch;size_t c=line.find(" M="),k=line.find(":",c);M=stoi(line.substr(c+3,k-c-3));istringstream ls(line.substr(k+1));vector<int>q(Q[id].p);for(int&x:q)ls>>x;if(!seen.insert({id,q}).second)continue;profile(id,q,M);}
 cout<<"profiles "<<lift_profiles<<" raw "<<lift_raw<<" nonsimple "<<lift_nonsimple<<" prior "<<lift_prior<<" tests "<<lift_test<<" witnesses "<<lift_wit<<" unresolved "<<lift_unresolved<<" exact "<<lift_exact<<" nodes "<<lift_nodes<<" depth "<<lift_depth<<"\n";return lift_wit||lift_unresolved?1:0;
}

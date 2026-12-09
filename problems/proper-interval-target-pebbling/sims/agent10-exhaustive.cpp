// Independent exhaustive oracle for ordered interval pebbling, Agent 10.
// g++ -O3 -std=c++17 exhaustive.cpp -o exhaustive && ./exhaustive
#include <bits/stdc++.h>
using namespace std;
using Vec=vector<int>; using Bits=vector<uint64_t>;
int n,P,base; vector<Vec> states; vector<int> idx; vector<Vec> adj; long long nd=0,nu=0,ng=0;
int code(const Vec& a){int r=0; for(int x:a)r=r*base+x;return r;}
void compose(int i,int rem,Vec& a){if(i==n){states.push_back(a);return;}for(int x=0;x<=rem;++x){a[i]=x;compose(i+1,rem-x,a);}}
bool test(const Bits& b,int i){return (b[i>>6]>>(i&63))&1;}
void setbit(Bits& b,int i){b[i>>6]|=1ULL<<(i&63);}
// Sweep an interval from first to last in step direction, returning the final sink supply.
int sweep(Vec c,const Vec& d,int first,int last,int s,bool unit=false){
 for(int v=first;v!=last;v+=s){
  if(c[v]<d[v])return -1;int p=(c[v]-d[v])/2;
  Vec ns;for(int w=v+s; s*(last-w)>=0;w+=s)if(adj[v][w])ns.push_back(w);
  if(ns.empty())continue;
  if(unit){while(p--){int w=ns.back();for(int z:ns)if(c[z]<d[z]||(c[z]-d[z])%2){w=z;break;}++c[w];}}
  else{for(int w:ns){int t=c[w]<d[w]?d[w]-c[w]:(c[w]-d[w])%2;int a=min(p,t);p-=a;c[w]+=a;}c[ns.back()]+=p;}
 }
 return c[last];
}
// Independently enumerate source allocations rather than using binary search.
bool interval_dp(const Vec& c,const Vec& d){
 Vec A(n,-1),B(n,-1); if(c[0]>=d[0])A[0]=c[0]-d[0]; B[0]=max(0,d[0]-c[0]);
 for(int j=1;j<n;++j)for(int i=0;i<j;++i){
  if(A[i]>=0){Vec x=c,y=d;x[i]=A[i];y[i]=0;int z=sweep(x,y,i,j,1);if(z>=0){int b=max(0,d[j]-z);if(B[j]<0||b<B[j])B[j]=b;}}
  if(B[i]>=0&&c[j]>=d[j]){Vec x=c,y=d;x[i]=0;y[j]=0;y[i]=B[i];for(int p=0;p<=c[j]-d[j];++p){x[j]=p;int z=sweep(x,y,j,i,-1);if(z>=B[i]){A[j]=max(A[j],c[j]-d[j]-p);break;}}}
 }
 return A[n-1]>=0||B[n-1]==0;
}
// Exact reachability of every demand by recurrence over all legal next moves.
vector<Bits> oracle(bool decreasing){int N=states.size(),W=(N+63)/64;vector<Bits> out(N,Bits(W));
 for(int i=0;i<N;++i){const Vec& c=states[i];for(int j=0;j<N;++j){bool yes=true;for(int v=0;v<n;++v)if(states[j][v]>c[v]){yes=false;break;}if(yes)setbit(out[i],j);}
  for(int v=0;v<n;++v)if(c[v]>=2)for(int w=0;w<n;++w)if(adj[v][w]&&(!decreasing||w<v)){
   Vec a=c;a[v]-=2;++a[w];int j=idx[code(a)];assert(j<i);for(int k=0;k<W;++k)out[i][k]|=out[j][k];
  }
 }return out;
}
void check_graph(const Vec& R){adj.assign(n,Vec(n));for(int i=0;i<n;++i)for(int j=i+1;j<=R[i];++j)adj[i][j]=adj[j][i]=1;
 auto d=oracle(true),u=oracle(false);int N=states.size();++ng;
 for(int i=0;i<N;++i)for(int j=0;j<N;++j){auto &c=states[i],&t=states[j];if(accumulate(t.begin(),t.end(),0)>accumulate(c.begin(),c.end(),0))continue;
  int x=sweep(c,t,n-1,0,-1),y=sweep(c,t,n-1,0,-1,true);assert(x==y);assert((x>=t[0])==test(d[i],j));++nd;
  assert(interval_dp(c,t)==test(u[i],j));++nu;
 }
}
void graphs(int i,int last,Vec& R){if(i==n){check_graph(R);return;}for(int r=max(i,last);r<n;++r){R[i]=r;graphs(i+1,r,R);}}
int main(){for(n=1;n<=6;++n){P=n<=5?6:4;base=P+1;states.clear();Vec a(n);compose(0,P,a);sort(states.begin(),states.end(),[](auto& a,auto& b){int x=accumulate(a.begin(),a.end(),0),y=accumulate(b.begin(),b.end(),0);return x==y?a<b:x<y;});int M=1;for(int i=0;i<n;++i)M*=base;idx.assign(M,-1);for(int i=0;i<(int)states.size();++i)idx[code(states[i])]=i;Vec R(n);graphs(0,0,R);cout<<"n="<<n<<" P="<<P<<" cumulative graphs="<<ng<<" directed="<<nd<<" unrestricted="<<nu<<endl;}}

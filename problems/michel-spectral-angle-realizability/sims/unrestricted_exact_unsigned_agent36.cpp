// Exact order-five SCC census for the unrestricted unsigned algorithm.
// Compile: c++ -O3 -std=c++17 unrestricted_exact_unsigned_agent36.cpp -o /tmp/u36
// Run: /tmp/u36
#include <bits/stdc++.h>
using namespace std;
#ifndef ORDER
#define ORDER 5
#endif
const int N=ORDER,FULL=(1<<N)-1;
int rows[N],out[N];
bool strong(){for(int i=0;i<N;i++){int s=1<<i,t;do{t=s;for(int j=0;j<N;j++)if(rows[j]&s)s|=1<<j;}while(s!=t);if(s!=FULL)return false;}return true;}
// Independent reference: complete forced phase closure for a fixed arbitrary support.
bool closure(int S,int q){
 int g[N],p[N],I[N];for(int i=0;i<N;i++){g[i]=i;p[i]=0;I[i]=rows[i]&S;if(((S>>i&1)&&!I[i])||(!(S>>i&1)&&__builtin_popcount((unsigned)I[i])==1))return false;}
 auto merge=[&](int i,int j,int off){int a=g[i],b=g[j],d=(p[i]+off-p[j]+q)%q;if(a==b)return d==0?0:-1;for(int k=0;k<N;k++)if(g[k]==b)g[k]=a,p[k]=(p[k]+d)%q;return 1;};
 while(true){bool ch=false;for(int i=0;i<N;i++){if(!I[i])continue;int key[N],num[N]={0},rep[N],ng=0;for(int j=0;j<N;j++)if(I[i]>>j&1){int k=g[j]*q+p[j],a=0;while(a<ng&&key[a]!=k)a++;if(a==ng){key[ng]=k;rep[ng++]=j;}num[a]++;}int z=0;bool act=S>>i&1;int target=g[i]*q+(p[i]+1)%q;if(ng==1&&act)z=merge(i,rep[0],1);else if(ng==2&&((num[0]==1&&(!act||target==key[1]))||(num[1]==1&&(!act||target==key[0]))))z=merge(rep[0],rep[1],0);if(z<0)return false;ch|=z>0;}if(!ch)return true;}
}
// New full-support closure, labels are the unused root rows.
// Return -1 on all-active success, or exceptional row and phase gauge on failure.
int full_closure(int q,int*p){
 int g[N];for(int i=0;i<N;i++)g[i]=i,p[i]=0;
 while(true){bool ch=false;for(int i=0;i<N;i++){
  assert(rows[i]);int key[N],num[N]={0},rep[N],ng=0;
  for(int j=0;j<N;j++)if(rows[i]>>j&1){int k=g[j]*q+p[j],a=0;while(a<ng&&key[a]!=k)a++;if(a==ng){key[ng]=k;rep[ng++]=j;}num[a]++;}
  int target=g[i]*q+(p[i]+1)%q,j=-1;
  if(ng==1&&key[0]!=target)j=rep[0];else if(ng==2){if(num[0]==1&&target==key[1])j=rep[0];else if(num[1]==1&&target==key[0])j=rep[1];}
  if(j<0)continue;assert(g[i]==i);int a=g[i],b=g[j],d=(p[j]-p[i]-1+2*q)%q;
  if(a==b){assert(d!=0);for(int k=0;k<N;k++)assert(g[k]==i);
   for(int k=0;k<N;k++)if(k!=i)for(int l=0;l<N;l++)if(rows[k]>>l&1)assert((p[l]-p[k]+q)%q==1);
   return i;
  }
  for(int k=0;k<N;k++)if(g[k]==a)g[k]=b,p[k]=(p[k]+d)%q;
  ch=true;
 }if(!ch)return -1;}
}
int peel(int s,int r){while(true){int old=s;for(int i=0;i<N;i++)if(i!=r){int z=rows[i]&s;if(s>>i&1){if(!z)s^=1<<i;}else if(z&&!(z&(z-1)))s^=z;}if(s==old)return s;}}
bool one_row(int q,int r,int*p){
 int t=FULL^(1<<r),col[N];for(int j=0;j<N;j++)col[j]=(out[j]|(1<<j))&~(1<<r);
 while(true){int old=t;for(int j=0;j<N;j++){int z=col[j]&t;if(z&&!(z&(z-1)))t^=z;}if(t==old)break;}
 if(t)return true;
 int groups[N+1]={0};for(int j=0;j<N;j++)if(rows[r]>>j&1)groups[(p[j]-p[r]-1+2*q)%q]|=1<<j;
 for(int act=0;act<2;act++){
  int init=act?FULL:(FULL^(1<<r));auto get=[&](int allow){int s=peel(init&allow,r);return ((s>>r&1)==act)?s:0;};
  int non=FULL^rows[r];if(!act&&get(non))return true;
  for(int a=0;a<q;a++)if(groups[a]&&(!act||a==0)){int s=get(non|groups[a]);if(s&&__builtin_popcount((unsigned)(s&groups[a]))>=(act?1:2))return true;}
  for(int a=0;a<q;a++)if(groups[a])for(int b=a+1;b<q;b++)if(groups[b]){
   int s=get(non|groups[a]|groups[b]);
   if(s&&__builtin_popcount((unsigned)(s&groups[a]))>=(!act||b==0?2:1)&&__builtin_popcount((unsigned)(s&groups[b]))>=(!act||a==0?2:1))return true;
  }
  int s=get(FULL),ng=0;for(int a=0;a<q;a++)ng+=bool(s&groups[a]);if(s&&ng>=3)return true;
 }
 return false;
}
int main(){
 static_assert(N>=2&&N<=5,"census only intended through order five");
 vector<bool>seen(1u<<(N*N));vector<array<array<uint32_t,1<<N>,N>> perms;array<int,N>p;iota(p.begin(),p.end(),0);
 do{array<array<uint32_t,1<<N>,N>T;for(int i=0;i<N;i++)for(int s=0;s<(1<<N);s++){T[i][s]=0;for(int j=0;j<N;j++)if(s>>j&1)T[i][s]|=1u<<(p[i]*N+p[j]);}perms.push_back(T);}while(next_permutation(p.begin(),p.end()));
 long reps=0,scc=0,tests=0,no=0,failures=0,smaller=0;
 for(uint32_t M=0;M<(1u<<(N*N));M++){
  if(seen[M])continue;reps++;for(int i=0;i<N;i++)rows[i]=(M>>(i*N))&FULL;
  for(auto&T:perms){uint32_t x=0;for(int i=0;i<N;i++)x|=T[i][rows[i]];seen[x]=true;}
  if(!strong())continue;scc++;for(int j=0;j<N;j++){out[j]=0;for(int i=0;i<N;i++)if(rows[i]>>j&1)out[j]|=1<<i;}
  for(int q=2;q<=N+1;q++){
   tests++;int p[N],r=full_closure(q,p);bool ans;
   if(r<0)ans=true;else{failures++;ans=one_row(q,r,p);if(ans)smaller++;}
   bool truth=false;for(int s=FULL;s>=1;s--)if(closure(s,q)){truth=true;break;}
   if(ans!=truth){cerr<<"MISMATCH q="<<q<<" rows=";for(int i:rows)cerr<<i<<",";cerr<<"\n";return 1;}
   no+=!ans;
  }
 }
 cout<<"reps="<<reps<<" SCC="<<scc<<" tests="<<tests<<" full-support failures="<<failures<<" smaller-support YES="<<smaller<<" exact NO="<<no<<"\n";
}

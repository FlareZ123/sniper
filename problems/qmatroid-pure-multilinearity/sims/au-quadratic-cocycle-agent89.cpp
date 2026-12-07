#include <bits/stdc++.h>
using namespace std;
// Odd prime q; K=F_q(sqrt(d)), d nonsquare. Row-major base-q^2 encoding.
int q,k,d,N; vector<vector<int>> ad,ml; vector<int> neg,inv,bar,tr;
vector<int> dets; vector<array<int,4>> dig;
int add(int a,int b){return ad[a][b];}
int mul(int a,int b){return ml[a][b];}
int sub(int a,int b){return ad[a][neg[b]];}
int mat(int a,int b,int c,int d){return ((d*k+c)*k+b)*k+a;}
int mplus(int a,int b){auto x=dig[a],y=dig[b];return mat(add(x[0],y[0]),add(x[1],y[1]),add(x[2],y[2]),add(x[3],y[3]));}
int scal(int t,int a){auto x=dig[a];return mat(mul(t,x[0]),mul(t,x[1]),mul(t,x[2]),mul(t,x[3]));}
int mm(int a,int b){auto x=dig[a],y=dig[b];return mat(add(mul(x[0],y[0]),mul(x[1],y[2])),add(mul(x[0],y[1]),mul(x[1],y[3])),add(mul(x[2],y[0]),mul(x[3],y[2])),add(mul(x[2],y[1]),mul(x[3],y[3])));}
int adj(int a){auto x=dig[a];return mat(x[3],neg[x[1]],neg[x[2]],x[0]);}
int cb(int a){auto x=dig[a];return mat(bar[x[0]],bar[x[1]],bar[x[2]],bar[x[3]]);}
int f(int a,int m){auto x=dig[a],y=dig[m];return tr[add(add(mul(x[0],y[0]),mul(x[1],y[2])),add(mul(x[2],y[1]),mul(x[3],y[3])))];}
int main(int argc,char**argv){
 if(argc!=2) return 2;
 q=atoi(argv[1]); if(q!=3&&q!=5&&q!=7) return 2;
 k=q*q;N=k*k*k*k;set<int>s;
 for(int a=0;a<q;a++)s.insert(a*a%q);
 d=1;while(s.count(d))d++;
 ad.assign(k,vector<int>(k));ml=ad;neg.resize(k);inv.resize(k);bar.resize(k);tr.resize(k);
 for(int a=0;a<k;a++){int u=a%q,v=a/q;bar[a]=u+q*((q-v)%q);tr[a]=2*u%q;neg[a]=(q-u)%q+q*((q-v)%q);for(int b=0;b<k;b++){int x=b%q,y=b/q;ad[a][b]=(u+x)%q+q*((v+y)%q);ml[a][b]=(u*x+d*v*y)%q+q*((u*y+v*x)%q);if(ml[a][b]==1)inv[a]=b;}}
 dig.resize(N);dets.resize(N);
 for(int a=0;a<N;a++){int z=a;for(int i=0;i<4;i++){dig[a][i]=z%k;z/=k;}auto x=dig[a];dets[a]=sub(mul(x[0],x[3]),mul(x[1],x[2]));}
 int I=mat(1,0,0,1);vector<int> bad;
 for(int a=0;a<N;a++)if(dets[a]&&mm(a,cb(a))==I)bad.push_back(a);
 assert(bad.size()==(size_t)q*(q+1)*(q*q+1));
 cout<<"q="<<q<<" N="<<N<<" bad="<<bad.size()<<endl;
 vector<int>gen;
 for(int t:{1,q}){gen.push_back(mat(1,t,0,1));gen.push_back(mat(1,0,t,1));}
 int prim=2;for(;prim<k;prim++){int x=1,c=0;do{x=mul(x,prim);c++;}while(x!=1);if(c==k-1)break;}
 assert(prim<k);gen.push_back(mat(prim,0,0,1));
 vector<pair<int,int>>gs;for(int g:gen)gs.push_back({cb(g),scal(inv[dets[g]],adj(g))});
 vector<char>seen(N);vector<int> reps;
 for(int a=0;a<N;a++)if(dets[a]&&!seen[a]){reps.push_back(a);vector<int>v={a};seen[a]=1;for(size_t i=0;i<v.size();i++)for(auto [g,h]:gs){int b=mm(mm(g,v[i]),h);assert(dets[b]);if(!seen[b]){seen[b]=1;v.push_back(b);}}}
 for(int a=0;a<N;a++)assert(bool(seen[a])==bool(dets[a]));
 cout<<"reps="<<reps.size()<<endl;
 long long total=0;int rn=0;
 for(int a:reps){
  vector<int> fa;for(int m:bad)fa.push_back(f(a,m));
  vector<int>tas(q);for(int t=0;t<q;t++)tas[t]=scal(t,a);
  long long count=0;
  for(int b=0;b<N;b++){
   bool ok=1;for(int t=0;t<q;t++)if(!dets[mplus(b,tas[t])]){ok=0;break;}if(!ok)continue;
   count++;uint64_t covered=0,goal=(1ull<<(q*q))-1;
   for(int i=0;i<(int)bad.size();i++){covered|=1ull<<(fa[i]*q+f(b,bad[i]));if(covered==goal)break;}
   if(covered!=goal){cout<<"FAIL a="<<a<<" b="<<b<<" cover="<<covered<<" count="<<__builtin_popcountll(covered)<<endl;return 1;}
  }
  total+=count;cout<<"rep "<<++rn<<" a="<<a<<" pairs="<<count<<endl;
 }
 cout<<"PASS total="<<total<<endl;
}

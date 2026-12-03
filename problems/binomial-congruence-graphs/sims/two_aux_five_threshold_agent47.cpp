#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
const int MAXD=2047,NW=(MAXD+64)/64;
struct Bits{
 array<U,NW> v{};
 void set(int i){v[i>>6]|=1ull<<(i&63);}
 bool get(int i)const{return v[i>>6]>>(i&63)&1;}
 bool any(int w)const{for(int j=0;j<w;j++)if(v[j])return true;return false;}
 int first(int w)const{for(int j=0;j<w;j++)if(v[j])return 64*j+__builtin_ctzll(v[j]);return -1;}
 void clear(int i){v[i>>6]&=~(1ull<<(i&63));}
 bool intersects(const Bits& b,int w)const{for(int j=0;j<w;j++)if(v[j]&b.v[j])return true;return false;}
 Bits shift(int t,int w)const{Bits b;int d=t/64,r=t%64;for(int j=w-1;j>=d;j--){b.v[j]=v[j-d]<<r;if(r&&j>d)b.v[j]|=v[j-d-1]>>(64-r);}return b;}
};
struct Edge{int r,s,x,y;};
bool feasible(Bits seed,const Bits& forbid,const vector<int>& imp,int D,int words){
 seed.set(0);Bits todo=seed;U mask=(D%64==63)?~0ull:((1ull<<(D%64+1))-1);
 while(todo.any(words)){
  if(seed.intersects(forbid,words))return false;
  int x=todo.first(words);todo.clear(x);
  Bits add=seed.shift(x,words);if(imp[x]>=0)add.set(imp[x]);add.v[words-1]&=mask;
  for(int j=0;j<words;j++){U w=add.v[j]&~seed.v[j];seed.v[j]|=w;todo.v[j]|=w;}
 }
 return !seed.intersects(forbid,words);
}
bool colork(const vector<vector<int>>& adj,int k){
 int N=adj.size();vector<int>deg(N),active(N,1);queue<int>q;
 for(int i=0;i<N;i++){deg[i]=adj[i].size();if(deg[i]<k-1)q.push(i);}int remaining=N;
 while(!q.empty()){int i=q.front();q.pop();if(!active[i])continue;active[i]=0;remaining--;for(int j:adj[i])if(active[j]&&--deg[j]==k-2)q.push(j);}if(remaining<k)return true;
 vector<int> color(N,-1),mask(N,0);function<bool(int)>dfs=[&](int left){if(!left)return true;int best=-1,bests=-1;for(int i=0;i<N;i++)if(active[i]&&color[i]<0){int s=__builtin_popcount(mask[i]);if(s==k-1)return false;if(best<0||s>bests||(s==bests&&deg[i]>deg[best]))best=i,bests=s;}for(int c=0;c<k-1;c++)if(!(mask[best]>>c&1)){color[best]=c;vector<int>changes;for(int j:adj[best])if(active[j]&&color[j]<0&&!(mask[j]>>c&1)){mask[j]|=1<<c;changes.push_back(j);}if(dfs(left-1))return true;for(int j:changes)mask[j]^=1<<c;color[best]=-1;if(bests==0)break;}return false;};return dfs(remaining);
}
struct MonoM{int m;Bits ns;vector<Bits>P;};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):5,W=argc>2?atoi(argv[2]):717,lo=argc>3?atoi(argv[3]):1;assert(k>=3&&k<=10&&lo>=1&&lo<=W&&W<=MAXD);uint64_t triples=0,monos=0,union1=0,union2=0,mchecks=0,mpass=0,nchecks=0;
 for(int D=lo;D<=W;D++){
  int words=D/64+1;vector<MonoM> mons;
  for(int m=k;m<=D;m++){
   if((D/m+1)*(D/m+2)/2<k*(k-1))break;
   MonoM mm;mm.m=m;mm.P.resize(D+1);
   for(int n=m+1;n<=D;n++)if(gcd(m,n)==1&&D<=m*n-m-n){
    if(D>=n*(D*([&]{int a=n%m,b=m,u=1,v=0;while(b){int q=a/b,t=a-q*b;a=b;b=t;t=u-q*v;u=v;v=t;}return (u%m+m)%m;}())%m))continue;
    int count=0;for(int y=0;y*n<=D;y++)count+=(D-y*n)/m+1;
    if(count<k*(k-1))continue;
    mm.ns.set(n);monos++;for(int y=0;y*n<=D;y++)for(int x=0;x*m+y*n<=D;x++)mm.P[x*m+y*n].set(n);
   }
   if(mm.ns.any(words))mons.push_back(move(mm));
  }
  for(int b=k+1;b*(k-1)<=D;b++)for(int a=k;a<b&&a*(k-2)+b*(k-1)<=D;a++){
   int A=a/gcd(a,b),R=min(A-1,(D-a*(k-2))/b);if(R<k-1)continue;triples++;
   Bits forbid;vector<Edge>edges;
   for(int r=0;a*r<=D;r++)for(int s=0;a*r+b*s<=D;s++){
    int x=D-a*r-b*s,y=D-a*s-b*r;
    if(r==s||r>=A||s>=A||y<0){forbid.set(x);continue;}if(r<s)edges.push_back({r,s,x,y});
   }
   if(forbid.get(0))continue;
   for(auto E:edges)if(forbid.get(E.x)||forbid.get(E.y)){forbid.set(E.x);forbid.set(E.y);}
   vector<Edge>valid;vector<int>imp(D+1,-1);vector<vector<int>>un(R+1);
   for(auto E:edges)if(!forbid.get(E.x)&&!forbid.get(E.y)){valid.push_back(E);imp[E.x]=E.y;imp[E.y]=E.x;if(E.s<=R){un[E.r].push_back(E.s);un[E.s].push_back(E.r);}}
   if(colork(un,k))continue;union1++;
   Bits blank;if(!feasible(blank,forbid,imp,D,words))continue;
   for(auto E:valid){Bits seed;seed.set(E.x);seed.set(E.y);if(!feasible(seed,forbid,imp,D,words)){forbid.set(E.x);forbid.set(E.y);}}
   if(forbid.get(0))continue;
   vector<Edge>v2;un.assign(R+1,{});vector<vector<int>>lower(R+1);
   for(auto E:valid)if(!forbid.get(E.x)&&!forbid.get(E.y)){v2.push_back(E);if(E.s<=R){un[E.r].push_back(E.s);un[E.s].push_back(E.r);lower[E.s].push_back(E.x);}}
   valid.swap(v2);if(colork(un,k))continue;union2++;
   vector<int>f;for(int j=0;j<=D;j++)if(forbid.get(j))f.push_back(j);
   for(auto&mm:mons){int m=mm.m;if(forbid.get(m))continue;bool bad=false;for(int z:f)if(z%m==0){bad=true;break;}if(bad)continue;mchecks++;
    Bits ns=mm.ns;auto&P=mm.P;
    // Remove every n that realizes a forbidden residual or asymmetric edge.
    for(int z:f){for(int w=0;w<words;w++)ns.v[w]&=~P[z].v[w];if(!ns.any(words))break;}
    if(!ns.any(words))continue;
    for(auto E:valid){for(int w=0;w<words;w++)ns.v[w]&=~(P[E.x].v[w]^P[E.y].v[w]);if(!ns.any(words))break;}
    if(!ns.any(words))continue;mpass++;
    // A maximal label in a k-critical graph has >=k-1 lower neighbors.
    Bits keep;
    for(int v=k-1;v<=R;v++)if((int)lower[v].size()>=k-1){
     vector<Bits>at(k);at[0]=ns;int seen=0;
     for(int z:lower[v]){seen++;for(int i=min(k-1,seen);i>=1;i--)for(int w=0;w<words;w++)at[i].v[w]|=at[i-1].v[w]&P[z].v[w];}
     for(int w=0;w<words;w++)keep.v[w]|=at[k-1].v[w];
    }
    while(keep.any(words)){int n=keep.first(words);keep.clear(n);nchecks++;vector<vector<int>>adj(R+1);for(auto E:valid)if(E.s<=R&&P[E.x].get(n)){adj[E.r].push_back(E.s);adj[E.s].push_back(E.r);}if(!colork(adj,k)){
     cout<<"WITNESS D="<<D<<" a="<<a<<" b="<<b<<" m="<<m<<" n="<<n<<" rmax="<<R<<"\n";for(int i=0;i<=R;i++){cout<<i<<":";for(int j:adj[i])cout<<j<<",";cout<<"\n";}
     cerr<<"COUNTS "<<triples<<' '<<monos<<' '<<union1<<' '<<union2<<' '<<mchecks<<' '<<mpass<<' '<<nchecks<<'\n';return 0;
    }}
   }
  }
  if(D%25==0)cerr<<D<<" counts "<<triples<<' '<<monos<<' '<<union1<<' '<<union2<<' '<<mchecks<<' '<<mpass<<' '<<nchecks<<'\n';
 }
 cerr<<"NONE "<<triples<<' '<<monos<<' '<<union1<<' '<<union2<<' '<<mchecks<<' '<<mpass<<' '<<nchecks<<'\n';
}

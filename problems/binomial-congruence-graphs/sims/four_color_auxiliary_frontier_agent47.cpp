#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
const int N=6,MAXD=383;
struct Bits{
 array<U,N> v{};
 bool operator==(const Bits& b)const{return v==b.v;}
 bool operator<(const Bits& b)const{return v<b.v;}
 void set(int i){v[i>>6]|=1ull<<(i&63);}
 bool get(int i)const{return v[i>>6]>>(i&63)&1;}
 bool any()const{for(U x:v)if(x)return true;return false;}
 bool intersects(const Bits& b)const{for(int j=0;j<N;j++)if(v[j]&b.v[j])return true;return false;}
 bool contains(const Bits& b)const{for(int j=0;j<N;j++)if((v[j]&b.v[j])!=b.v[j])return false;return true;}
 int count()const{int s=0;for(U x:v)s+=__builtin_popcountll(x);return s;}
 int first()const{for(int i=0;i<N;i++)if(v[i])return 64*i+__builtin_ctzll(v[i]);return -1;}
 int pop(){int x=first();if(x>=0)v[x>>6]&=v[x>>6]-1;return x;}
 Bits operator|(const Bits& b)const{Bits c;for(int i=0;i<N;i++)c.v[i]=v[i]|b.v[i];return c;}
 Bits operator&(const Bits& b)const{Bits c;for(int i=0;i<N;i++)c.v[i]=v[i]&b.v[i];return c;}
 Bits operator-(const Bits& b)const{Bits c;for(int i=0;i<N;i++)c.v[i]=v[i]&~b.v[i];return c;}
 Bits shift(int t)const{Bits c;int d=t/64,r=t%64;if(d>=N)return c;for(int i=N-1;i>=d;i--){c.v[i]=v[i-d]<<r;if(r&&i>d)c.v[i]|=v[i-d-1]>>(64-r);}return c;}
};
struct Edge{int r,s,x,y;Bits seed;};
struct System{
 int D,a,b,R,A;Bits forbid,mask;vector<Bits>imp;vector<Edge>edges;
 System(int D,int a,int b,int R):D(D),a(a),b(b),R(R),A(a/gcd(a,b)),imp(D+1){
  for(int z=0;z<=D;z++)mask.set(z);
  for(int r=0;a*r<=D;r++)for(int s=0;a*r+b*s<=D;s++){
   int x=D-a*r-b*s,y=D-a*s-b*r;
   if(r==s||r>=A||s>=A||y<0){forbid.set(x);continue;}
   imp[x].set(y);if(r<s&&s<=R){Bits z;z.set(x);z.set(y);edges.push_back({r,s,x,y,z});}
  }
 }
 bool close(Bits seed,Bits& out)const{seed.set(0);Bits todo=seed;while(todo.any()){
  if(seed.intersects(forbid))return false;
  int x=todo.pop();Bits add=((seed.shift(x)|imp[x])&mask)-seed;
  seed=seed|add;todo=todo|add;
 }out=seed;return !seed.intersects(forbid);}
 Bits addgen(Bits M,int g)const{for(int s=g;s<=D;s*=2)M=M|(M.shift(s)&mask);return M;}
 bool valid(Bits M)const{if(M.intersects(forbid))return false;Bits t=M;while(t.any())if(!M.contains(imp[t.pop()]))return false;return true;}
 int numgen(Bits M)const{Bits S;S.set(0);int n=0;for(int z=1;z<=D;z++)if(M.get(z)&&!S.get(z)){n++;S=addgen(S,z);}return n;}
};
// Return a 3-coloring, empty if none. Vertices outside graph can be assigned 0.
vector<int> coloring(int R,const vector<Edge>& edges,const Bits* M=nullptr){
 int n=R+1;vector<vector<int>>adj(n);for(auto&e:edges)if(!M||M->contains(e.seed)){adj[e.r].push_back(e.s);adj[e.s].push_back(e.r);}
 vector<int> deg(n),active(n,1),col(n,-1),sat(n);queue<int>q;vector<int> peel;
 for(int i=0;i<n;i++){deg[i]=adj[i].size();if(deg[i]<3)q.push(i);}
 while(!q.empty()){int i=q.front();q.pop();if(!active[i])continue;active[i]=0;peel.push_back(i);for(int j:adj[i])if(active[j]&&--deg[j]==2)q.push(j);}
 function<bool(int)>dfs=[&](int left){if(!left)return true;int best=-1,bests=-1;for(int i=0;i<n;i++)if(active[i]&&col[i]<0){int s=__builtin_popcount(sat[i]);if(s==3)return false;if(best<0||s>bests||(s==bests&&deg[i]>deg[best]))best=i,bests=s;}for(int c=0;c<3;c++)if(!(sat[best]>>c&1)){col[best]=c;vector<int>changes;for(int j:adj[best])if(active[j]&&col[j]<0&&!(sat[j]>>c&1)){sat[j]|=1<<c;changes.push_back(j);}if(dfs(left-1))return true;for(int j:changes)sat[j]^=1<<c;col[best]=-1;if(bests==0)break;}return false;};
 if(!dfs(n-peel.size()))return {};
 for(auto it=peel.rbegin();it!=peel.rend();it++){int i=*it,m=0;for(int j:adj[i])if(col[j]>=0)m|=1<<col[j];for(int c=0;c<3;c++)if(!(m>>c&1)){col[i]=c;break;}assert(col[i]>=0);}
 return col;
}
struct Cover{
 const System& S; int cap; vector<int> allowed,ans,stack; uint64_t &calls; set<pair<Bits,int>> dead;
 Cover(const System& S,int cap,uint64_t& calls):S(S),cap(cap),calls(calls){for(int g=1;g<=S.D;g++){Bits q,z;q.set(g);if(S.close(q,z))allowed.push_back(g);}}
 bool dfs(Bits M,Bits T,int last){calls++;Bits U;if(!S.close(M|T,U))return false;
   Bits missing=U-M;int x=missing.first();if(x<0){ans=stack;return true;}if(x<=last||(int)stack.size()==cap)return false;
   // Branch on the next smallest irredundant generator, which is at most x.
   for(int g:allowed){if(g<=last)continue;if(g>x)break;if(M.get(g))continue;
    Bits V=S.addgen(M,g);if(V.intersects(S.forbid))continue;
    stack.push_back(g);if(dfs(V,U,g))return true;stack.pop_back();}
   return false;
 }
 bool find(Bits T){Bits M;M.set(0);return dfs(M,T,0);}
};
int main(int argc,char**argv){int W=argc>1?atoi(argv[1]):151;int minD=argc>2?atoi(argv[2]):1;int cap=argc>3?atoi(argv[3]):6;assert(W<=MAXD&&W>=1&&minD>=1&&cap>=3);uint64_t triples=0,base=0,unions=0,nodes=0,winners=0,covercalls=0;
 for(int D=minD;D<=W&&cap>=3;D++){for(int b=5;3*b<=D&&cap>=3;b++)for(int a=4;a<b&&2*a+3*b<=D&&cap>=3;a++){
  int A=a/gcd(a,b),R=min(A-1,(D-2*a)/b);if(R<3)continue;triples++;
  System S(D,a,b,R);Bits M0;if(!S.close(Bits{},M0))continue;base++;
  vector<Edge> edges;for(auto e:S.edges){Bits z;if(S.close(M0|e.seed,z))edges.push_back(e);}if(coloring(R,edges).size())continue;unions++;
  set<Bits>seen;vector<Bits>targets;
  function<void(Bits)> dfs=[&](Bits M){if(!seen.insert(M).second)return;nodes++;auto c=coloring(R,edges,&M);if(c.empty()){targets.push_back(M);return;}for(auto e:edges)if(c[e.r]==c[e.s]){Bits z;if(S.close(M|e.seed,z)&&!(z==M))dfs(z);}};
  dfs(M0);if(targets.empty())continue;winners++;
  // All noncolorable extensions contain at least one target. Remove targets containing another.
  sort(targets.begin(),targets.end(),[](auto&x,auto&y){return x.count()<y.count();});vector<Bits>minimal;
  for(auto M:targets){bool redundant=false;for(auto T:minimal)if(M.contains(T)){redundant=true;break;}if(!redundant)minimal.push_back(M);}
  for(auto M:minimal)while(cap>=3){Cover C(S,cap,covercalls);if(!C.find(M))break;
   cout<<"WITNESS "<<D<<' '<<a<<' '<<b<<" cap="<<cap<<" generators=";for(int g:C.ans)cout<<g<<',';cout<<" counts "<<triples<<' '<<base<<' '<<unions<<' '<<nodes<<' '<<winners<<' '<<covercalls<<endl;
   cap=(int)C.ans.size()-1;
  }
 }
 if(D%10==0)cerr<<D<<" cap="<<cap<<" triples="<<triples<<" base="<<base<<" unions="<<unions<<" nodes="<<nodes<<" winners="<<winners<<" covercalls="<<covercalls<<'\n';}
 cerr<<"FINAL "<<triples<<' '<<base<<' '<<unions<<' '<<nodes<<' '<<winners<<' '<<covercalls<<" cap="<<cap<<'\n';
}

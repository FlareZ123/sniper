#include <bits/stdc++.h>
using namespace std; using U=uint32_t; using ll=long long;
mt19937_64 rng(20261203); int n; U all; vector<U> G; vector<int8_t> ac; vector<U> touched; int bbest; long long nodes;
int pc(U x){return __builtin_popcount(x);} int bit(U x){return __builtin_ctz(x);} U mask(int i){return U(1)<<i;} 
void edge(vector<U>&g,int i,int j){g[i]^=mask(j);g[j]^=mask(i);} 
U flood(const vector<U>&g,U S,U root){U reached=root,front=root;while(front){int i=bit(front);front&=front-1;U p=g[i]&S&~reached;reached|=p;front|=p;}return reached;}
U closed(const vector<U>&g,U S){U C=S;while(S){int i=bit(S);S&=S-1;C|=g[i];}return C;}
bool cds(const vector<U>&g,U S){return S&&closed(g,S)==all&&flood(g,S,S&-S)==S;}
int gamma_best; vector<U> CN; U forced;
void gamma_rec(const vector<U>&g,U S,U C,U choices,int budget){
 if(!budget){if(C==all&&S&&flood(g,S,S&-S)==S)gamma_best=min(gamma_best,pc(S));return;}
 if(C==all&&S&&flood(g,S,S&-S)==S){gamma_best=min(gamma_best,pc(S));return;}
 if(pc(choices)<budget)return;
 if(C!=all){U u=all^C;int v=-1,mi=100;while(u){int x=bit(u);u&=u-1;int d=pc(CN[x]&choices);if(d<mi){mi=d;v=x;}}if(!mi)return;U opts=CN[v]&choices;
 // Partition by first chosen vertex dominating v, allowing vertices preceding it that do not dominate v.
 while(opts){int i=bit(opts);opts&=opts-1;choices&=~mask(i);gamma_rec(g,S|mask(i),C|CN[i],choices,budget-1);if(gamma_best<=pc(S)+budget)return;}
 }else{ // dominated but disconnected: at least one new vertex must neighbor a component
 U R=flood(g,S,S&-S);U opts=closed(g,R)&choices;while(opts){int i=bit(opts);opts&=opts-1;choices&=~mask(i);gamma_rec(g,S|mask(i),C|CN[i],choices,budget-1);if(gamma_best<=pc(S)+budget)return;}
 }
}
int gamma(const vector<U>&g){CN.resize(n);forced=0;for(int i=0;i<n;++i){CN[i]=g[i]|mask(i);U S=all^mask(i);if(flood(g,S,S&-S)!=S)forced|=mask(i);}U C=closed(g,forced);if(cds(g,forced))return pc(forced);
 // radius two center 0 upper bound; greedily cover other vertices by neighbors, retain forced if useful
 U ds=mask(0),dC=CN[0];while(dC!=all){int best=-1,val=-1;U cand=g[0]&~ds;while(cand){int i=bit(cand);cand&=cand-1;int v=pc(CN[i]&~dC);if(v>val)val=v,best=i;}if(val<=0)return n;ds|=mask(best);dC|=CN[best];}gamma_best=pc(ds); 
 // Try remove vertices of general connected dominating set as extra upper bound.
 for(int k=pc(forced);k<gamma_best;++k){gamma_rec(g,forced,C,all^forced,k-pc(forced));if(gamma_best==k)break;}
 return gamma_best;}
// max independent set in subset. Recur on highest degree, split isolated vertices.
int alpha(U S){if(!S)return 0;int8_t &ans=ac[S];if(ans>=0)return ans;touched.push_back(S);U T=S,iso=0;int best=-1,dmax=-1;while(T){int i=bit(T);T&=T-1;int d=pc(G[i]&S);if(!d)iso|=mask(i);if(d>dmax)best=i,dmax=d;}if(iso)return ans=pc(iso)+alpha(S^iso);if(dmax==1)return ans=pc(S)/2;return ans=max(alpha(S^mask(best)),1+alpha(S&~(G[best]|mask(best))));}

// Exact branch search, with monotone far-edge upper bounds and bipartite clauses.
struct Far {array<U,20> f{}; int e=0,m=0;};
Far farof(const vector<U>&g){Far F;for(int i=0;i<n;++i){F.f[i]=all^closed(g,g[i]|mask(i));int d=pc(F.f[i]);F.e+=d;F.m+=(d>0);}F.e/=2;return F;}
Far after(const vector<U>&g,const Far&F,int u,int v){Far R=F;U x=F.f[u]&(g[v]|mask(v)),y=F.f[v]&(g[u]|mask(u));R.e-=pc(x)+pc(y)-bool(x&mask(v));R.f[u]&=~x;R.f[v]&=~y;while(x){int i=bit(x);x&=x-1;R.f[i]&=~mask(u);}while(y){int i=bit(y);y&=y-1;R.f[i]&=~mask(v);}R.m=0;for(int i=0;i<n;i++)R.m+=bool(R.f[i]);return R;}
int loss(const vector<U>&g,const Far&F,int u,int v){U x=F.f[u]&(g[v]|mask(v)),y=F.f[v]&(g[u]|mask(u));return pc(x)+pc(y)-bool(x&mask(v));}
int aroot; vector<int> pRoot,role; vector<U> BP; int mode; long long pruneRoot=0; long long visited=0,pruneFar=0,pruneB=0,pruneIso=0,branchB=0,branchIso=0; int bestRaw=-100000,bestT=-100000;vector<U> bestg;
int raw(const Far&F){return 4*F.e-(mode==184?F.m*(n-1):n*(n-1));}
// Exact maximum closure for positive induced far-density, using subset enumeration
// only when a cheap valid degree upper bound fails to settle the question.
bool canDense(const Far&F){if(mode==185)return raw(F)>0;if(raw(F)>0)return true;U S=0;for(int i=0;i<n;i++)if(F.f[i])S|=mask(i); // remove vertices with nonpositive marginal
 int e=F.e;bool changed=true;while(changed){changed=false;U T=S;while(T){int i=bit(T);T&=T-1;int d=pc(F.f[i]&S);if(4*d<=n-1){S^=mask(i);e-=d;changed=true;}}}int m=pc(S);if(4*e>m*(n-1))return true;if(2*(m-1)<=n-1)return false;
 int deg[20],nd=0;U T=S;while(T){int i=bit(T);T&=T-1;deg[nd++]=pc(F.f[i]&S);}sort(deg,deg+nd,greater<int>());bool ambiguous=false;for(int k=(n+1)/2+1;k<m;k++){int s=0;for(int i=0;i<k;i++)s+=min(deg[i],k-1);if(4*min(e,s/2)>k*(n-1)){ambiguous=true;break;}}if(!ambiguous)return false;
 // A positive proper subset is reachable by deleting vertices. Branch with exact edge counts.
 // Enumerate deleted subset in lexicographic order, stopping once no enough vertices remain.
 auto dfs=[&](auto&&self,U R,U choices,int E)->bool{int m=pc(R);if(4*E>m*(n-1))return true;if(2*(m-1)<=n-1)return false;while(choices){int v=bit(choices);choices&=choices-1;int d=pc(F.f[v]&R);if(self(self,R^mask(v),choices,E-d))return true;}return false;};return dfs(dfs,S,S,e);}
// Max induced bipartite coloring (two disjoint independent sets). Uses exact maximum-independent-set recursion above.
U biI,biJ;vector<U> ag;int maxb;
U alphaWitness(U S){U I=0;while(S){int i=bit(S);int a=alpha(S);if(alpha(S&~(G[i]|mask(i)))+1==a){I|=mask(i);S&=~(G[i]|mask(i));}else S^=mask(i);}return I;}
void miw(U P,U X,U I){if(!P&&!X){int z=pc(I)+alpha(all^I);if(z>maxb){maxb=z;biI=I;biJ=alphaWitness(all^I);}return;}if(pc(I)+pc(P)+alpha(all^I)<=maxb)return;U W=P|X;int u=-1,maxp=-1;while(W){int i=bit(W);W&=W-1;int v=pc(P&~(G[i]|mask(i)));if(v>maxp)u=i,maxp=v;}U todo=P&(G[u]|mask(u));while(todo){int i=bit(todo);todo&=todo-1;U comp=all&~(G[i]|mask(i));miw(P&comp,X&comp,I|mask(i));P&=~mask(i);X|=mask(i);}}
struct Bip{int b;U I,J;};Bip bw(const vector<U>&g){G=g;for(U x:touched)ac[x]=-1;touched.clear();maxb=0;miw(all,0,0);return {maxb,biI,biJ};}
struct Edge{int u,v;};
vector<int> twins(const vector<U>&g,const vector<U>&forb){vector<int> C(n);iota(C.begin(),C.end(),0);for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(C[j]==j&&role[i]==role[j]){U maskout=all^mask(i)^mask(j);if(((g[i]^g[j])&maskout)==0&&((forb[i]^forb[j])&maskout)==0){C[i]=j;break;}}return C;}
int orbit(int a,int b,const vector<int>&C){a=C[a];b=C[b];if(a>b)swap(a,b);return a*n+b;}
struct Clause{vector<Edge> edges; int orbitcount=100000;int edgecount=100000;int cost=0;U I=0,J=0;};
// Assess a candidate coloring, reducing to exactly target vertices while minimizing the available internal-edge count.
Clause assess(U I,U J,int target,const vector<U>&allowed,const vector<int>&C,const vector<U>&g,const Far&F){if(pc(I|J)<target)return {};while(pc(I|J)>target){int rem=-1,high=-1;U T=I|J;while(T){int i=bit(T);T&=T-1;int v=pc(allowed[i]&((I&mask(i))?I:J));if(v>high)high=v,rem=i;}I&=~mask(rem);J&=~mask(rem);}
 Clause z;z.I=I;z.J=J;z.orbitcount=0;z.edgecount=0;z.cost=0;vector<int> seen(n*n);for(U S:{I,J}){U T=S;while(T){int i=bit(T);T&=T-1;U Q=allowed[i]&T;while(Q){int j=bit(Q);Q&=Q-1;z.edgecount++;int o=orbit(i,j,C);if(!seen[o]++){z.edges.push_back({i,j});z.orbitcount++;}z.cost+=loss(g,F,i,j);}}}return z;}
bool better(const Clause&a,const Clause&b){if(a.orbitcount!=b.orbitcount)return a.orbitcount<b.orbitcount;if(a.edgecount!=b.edgecount)return a.edgecount<b.edgecount;return a.cost>b.cost;}
Clause getClause(const vector<U>&g,const Far&F,const vector<U>&allow,const vector<int>&C,Bip low,Bip high,int t){Clause best=assess(high.I,high.J,t,allow,C,g,F);auto tryextend=[&](U I,U J){while(pc(I|J)<t){U avail=all^(I|J);int bi=-1,bcol=-1,bcost=10000;while(avail){int i=bit(avail);avail&=avail-1;if(!(g[i]&I)){int c=pc(allow[i]&I);if(c<bcost)bcost=c,bi=i,bcol=0;}if(!(g[i]&J)){int c=pc(allow[i]&J);if(c<bcost)bcost=c,bi=i,bcol=1;}}if(bi<0)return;if(bcol==0)I|=mask(bi);else J|=mask(bi);}auto z=assess(I,J,t,allow,C,g,F);if(better(z,best))best=move(z);};tryextend(low.I,low.J);
 // Recolor/extend several local variants of the maximal-supergraph and current-graph colorings.
 for(Bip B:{low,high}){for(int r=-1;r<n;r++){U I=B.I,J=B.J;if(r>=0){I&=~mask(r);J&=~mask(r);}tryextend(I,J);if(best.orbitcount<=1)return best;}}
 // Greedy randomized independent colors with current-best neighborhood swaps, deterministic RNG.
 for(int it=0;it<10&&best.orbitcount>1;it++){U I=best.I,J=best.J;int rem1=bit((I|J)&-(I|J));U S=I|J;int r=rng()%pc(S);while(r--)S&=S-1;rem1=bit(S);I&=~mask(rem1);J&=~mask(rem1);tryextend(I,J);}
 return best;}
void show(const vector<U>&g,int gc,int b,const Far&F){cerr<<"GRAPH n="<<n<<" raw="<<raw(F)<<" e="<<F.e<<" m="<<F.m<<" gamma="<<gc<<" b="<<b<<" edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g[i]&mask(j))cerr<<i<<","<<j<<" ";cerr<<"\n";}
// Branching on remaining nonedge needed to make v square-universal.
bool dfs(vector<U> g,vector<U> forb,int forceUniversal=-1,int depth=0){++visited;if(visited%100000==0)cerr<<"nodes "<<visited<<" far "<<pruneFar<<" bip "<<pruneB<<" iso "<<pruneIso<<" depth "<<depth<<"\n";Far F=farof(g);if(!canDense(F)){pruneFar++;return false;}
 // Canonical greedy height-two spanning tree: root has all its actual neighbors.
 for(int i=1;i<=aroot;i++)if(i==aroot||pRoot[i-1]!=pRoot[i])for(int j=1;j<=i;j++){
   int d=pc(g[j]&BP[i]);if(d>pRoot[i-1]){pruneRoot++;return false;}
   if(d==pRoot[i-1]){U T=BP[i]&~g[j];while(T){int v=bit(T);T&=T-1;forb[j]|=mask(v);forb[v]|=mask(j);}}
 }
 // Among square-universal vertices choose the root of maximum ordinary degree.
 for(int i=1;i<n;i++)if(!F.f[i]){
   if(pc(g[i])>aroot){pruneRoot++;return false;}
   if(pc(g[i])==aroot){U T=all&~(g[i]|mask(i));while(T){int v=bit(T);T&=T-1;forb[i]|=mask(v);forb[v]|=mask(i);}}
 }
 vector<U> allow(n),maxg=g;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!((g[i]|forb[i])&mask(j))){if(mode==185?4*(F.e-loss(g,F,i,j))>n*(n-1):canDense(after(g,F,i,j))){allow[i]|=mask(j);allow[j]|=mask(i);maxg[i]|=mask(j);maxg[j]|=mask(i);}else{forb[i]|=mask(j);forb[j]|=mask(i);}}
 if(forceUniversal>=0&&F.f[forceUniversal]){
  // Among far partners, pick the one admitting the fewest possible length-1/2 paths.
  int v=forceUniversal,u0=-1;vector<vector<Edge>> paths0;U Ufar=F.f[v];while(Ufar){int u=bit(Ufar);Ufar&=Ufar-1;vector<vector<Edge>> paths;if(allow[v]&mask(u))paths.push_back({{v,u}});U common=maxg[v]&maxg[u];while(common){int w=bit(common);common&=common-1;vector<Edge>P;if(!(g[v]&mask(w)))P.push_back({v,w});if(!(g[u]&mask(w)))P.push_back({u,w});if(P.size())paths.push_back(move(P));}if(u0<0||paths.size()<paths0.size()){u0=u;paths0=move(paths);}if(paths0.empty())break;}
  if(paths0.empty()){pruneIso++;return false;}branchIso++;for(auto &p:paths0){auto h=g;for(auto e:p)edge(h,e.u,e.v);if(dfs(move(h),forb,v,depth+1))return true;}return false;
 }
 int gc=gamma(g);Bip low=bw(maxg);if(low.b>gc+2){pruneB++;return false;}Bip high=bw(g);if(high.b-gc<=2){if(raw(F)>0){show(g,gc,high.b,F);
    // Record a witness, then continue to every possible supergraph up to role-preserving twin symmetry.
    auto C=twins(g,forb);vector<Edge> ext;vector<int> seen(n*n);for(int i=0;i<n;i++){U V=allow[i]&~((mask(i)<<1)-1);while(V){int j=bit(V);V&=V-1;int o=orbit(i,j,C);if(!seen[o]++)ext.push_back({i,j});}}
    for(auto e:ext){auto h=g;edge(h,e.u,e.v);dfs(move(h),forb,-1,depth+1);int o=orbit(e.u,e.v,C);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(orbit(i,j,C)==o&&(allow[i]&mask(j))){forb[i]|=mask(j);forb[j]|=mask(i);}}return false;
 } // For 184, a final counterexample must make at least one currently peripheral vertex square-universal.
  if(mode==185){pruneFar++;return false;}branchIso++;auto C=twins(g,forb);for(int v=0;v<n;v++)if(C[v]==v&&F.f[v]&&closed(maxg,maxg[v]|mask(v))==all){if(dfs(g,forb,v,depth+1))return true;}return false;
 }
 auto C=twins(g,forb);Clause cl=getClause(g,F,allow,C,low,high,gc+3);
 if(cl.orbitcount==0){pruneB++;return false;}assert(cl.orbitcount<100000);branchB++;
 // Prefer high far-loss edges, so early branches prune aggressively.
 sort(cl.edges.begin(),cl.edges.end(),[&](Edge a,Edge b){return loss(g,F,a.u,a.v)>loss(g,F,b.u,b.v);});
 for(auto e:cl.edges){auto h=g;edge(h,e.u,e.v);if(dfs(move(h),forb,-1,depth+1))return true;int o=orbit(e.u,e.v,C); // Exclude the whole symmetric edge orbit for later branches.
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(orbit(i,j,C)==o&&(allow[i]&mask(j))){forb[i]|=mask(j);forb[j]|=mask(i);}}
 return false;
}
vector<vector<int>> partitions;void part(int left,int k,int lo,vector<int>&v){if(k==0){if(!left)partitions.push_back(v);return;}for(int x=lo;x<=left/k;x++){v.push_back(x);part(left-x,k-1,x,v);v.pop_back();}}
int main(int argc,char**argv){n=atoi(argv[1]);mode=atoi(argv[2]);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):100000;all=(1u<<n)-1;ac.assign(all+1,-1);int idx=0;for(int a=2;a<=n-2;a++){partitions.clear();vector<int> v;part(n-1-a,a,0,v);for(auto p:partitions){vector<U> g(n);int next=a+1;for(int i=1;i<=a;i++){edge(g,0,i);for(int j=0;j<p[i-1];j++)edge(g,i,next++);}assert(next==n);if(!canDense(farof(g)))continue;int id=idx++;if(id<start||id>=end)continue;cerr<<"ROOT "<<id<<" a "<<a<<" p ";for(int x:p)cerr<<x<<",";cerr<<" far "<<farof(g).e<<" nodes "<<visited<<"\n";vector<U> forb(n);aroot=a;pRoot=p;role.assign(n,0);for(int i=1;i<=a;i++)role[i]=1+p[i-1];BP.assign(a+1,0);next=a+1;for(int i=1;i<=a;i++){BP[i]=BP[i-1];for(int j=0;j<p[i-1];j++){int v=next++;role[v]=n+1+p[i-1];BP[i]|=mask(v);forb[0]|=mask(v);forb[v]|=mask(0);for(int k=i+1;k<=a;k++){forb[k]|=mask(v);forb[v]|=mask(k);}}}if(dfs(g,forb)){cerr<<"COUNTEREXAMPLE root "<<id<<" nodes "<<visited<<"\n";return 0;}cerr<<"DONE ROOT "<<id<<" nodes "<<visited<<" far "<<pruneFar<<" bip "<<pruneB<<" iso "<<pruneIso<<" rootprune "<<pruneRoot<<"\n";}}cerr<<"FINISHED n="<<n<<" mode="<<mode<<" roots="<<idx<<" range="<<start<<":"<<end<<" nodes="<<visited<<"\n";}

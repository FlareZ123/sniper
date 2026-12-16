// Exact Q12 completion certificate. Compile beside the two earlier checkers.
#define Q12_SHADOW_LIBRARY
#include "q12-shadow-agent23.cpp"
#include <bitset>
#include <functional>
#include <queue>

namespace completion {
constexpr int V=4096;
using Mask=bitset<V>;
vector<int> prereq[V];Mask ideal[V],prefix[13];
I profiles_left=0,shapes=0,shape_left=0,certified=0;

// Bound the induced edges in the halved Q12 graph. Deleting one parity bit
// identifies it with the distance-1-or-2 graph on Q11.
void halved_bound(){
 vector<int> F={0,0},E={0,0};
 for(int k=1;k<=11;k++){
  int half=1<<(k-1);vector<int> J(2*half+1),G(2*half+1);
  for(int s=1;s<=2*half;s++)G[s]=G[s-1]+__builtin_popcount(unsigned(s-1));
  for(int a=0;a<=half;a++)for(int b=0;b<=a;b++){
   assert(E[a]+E[b]+b<=G[a+b]);
   J[a+b]=max(J[a+b],F[a]+F[b]+b+min((k-1)*b,E[a]+E[b]));
  }
  F.swap(J);E.swap(G);
 }
 for(int s=1;s<=681;s++)assert(4*F[s]<=97*s);
 // Multiply the local paired-charge inequality by 17*22*384.
 for(int k=0;k<=6;k++){
  int y=bin(12-2*k,2)/3;
  int lhs=(3*k*22+17*y)*384;
  int rhs=17*22*(k<2?384:384+4*k*(k-1)-97);
  assert(lhs<=rhs);
 }
}
void improved_constants(){
 fill(M,M+MAXN+1,0);
 for(int j=1;j<n;j++){
  I cur=scale,tot=scale;
  for(int k=j;k<n;k++){
   if(k>j){assert(cur*(n-k)%(k/2+1)==0);cur=cur*(n-k)/(k/2+1);tot+=cur;}
   if(j==1){assert(tot%3==0);M[k]=max(M[k],17*tot/3);}
   else M[k]=max(M[k],I(bin(n,j)/(j+1))*tot);
  }
 }
 assert(3*M[1]==17*scale&&M[2]==34*scale&&2*M[3]==323*scale);
}
void ideals(){
 for(int z=0;z<=n;z++)for(int x=V-1;x>=0;x--)if(__builtin_popcount(unsigned(x))==z){
  ideal[x].set(x);
  for(int j=0;j<n;j++)if(x>>j&1){
   prereq[x].push_back(x^(1<<j));
   if(j+1<n&&!(x>>(j+1)&1))prereq[x].push_back(x^(3<<j));
  }
  for(int y:prereq[x])ideal[x]|=ideal[y];
  for(int i=z;i<=n;i++)prefix[i].set(x);
 }
}
struct Flow {
 struct Edge {int to,rev;I cap;};
 vector<vector<Edge>> g;vector<int> level,it;
 Flow(int n):g(n),level(n),it(n){}
 void add(int u,int v,I c){g[u].push_back({v,int(g[v].size()),c});g[v].push_back({u,int(g[u].size())-1,0});}
 bool bfs(int s,int t){fill(level.begin(),level.end(),-1);queue<int>q;q.push(s);level[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap>0&&level[e.to]<0){level[e.to]=level[u]+1;q.push(e.to);}}return level[t]>=0;}
 I dfs(int u,int t,I c){if(u==t)return c;for(int&i=it[u];i<int(g[u].size());i++){auto&e=g[u][i];if(e.cap>0&&level[e.to]==level[u]+1){I r=dfs(e.to,t,min(c,e.cap));if(r){e.cap-=r;g[e.to][e.rev].cap+=r;return r;}}}return 0;}
 I run(int s,int t){I ans=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);while(I f=dfs(s,t,I(1)<<50))ans+=f;}return ans;}
};
// Certify no shifted cheap witness with both first and second deficits
// strictly below their respective charge targets. Multipliers merely
// guide the exact max-flow check; no numerical optimizer is trusted.
bool flow_closes(const vector<int>& dist,int r){
 Mask T,allowed;int n1=0,n2=0;
 for(int x=0;x<V;x++){if(dist[x]==0)T.set(x);n1+=dist[x]<=1;n2+=dist[x]<=2;}
 for(int x=0;x<V;x++)if(T[x])assert((ideal[x]&~T).none());
 for(int x=0;x<V;x++){
  if(__builtin_popcount(unsigned(x))>H)continue;
  Mask J=ideal[x]|T;bool ok=J.count()<=unsigned(t);
  for(int i=0;i<=n&&ok;i++)ok=(J&prefix[i]).count()<=unsigned(cap[i]);
  if(ok)allowed.set(x);
 }
 if((T&~allowed).any())return true;
 int low1=n1-(17*r+2)/3+1,low2=n2-34*r+1;
 constexpr int weights[][3]={{70,141,209},{305,626,800},{225,443,532},{477,0,2048},{1,2,3}};
 for(auto&w:weights){
  int la=w[0],a=w[1],b=w[2];I pos=0;const I BIG=I(1)<<50;Flow g(V+2);
  for(int x=0;x<V;x++)if(allowed[x]){
   I c=I(a)*(dist[x]<=1)+I(b)*(dist[x]<=2)-I(la)*(n-2*__builtin_popcount(unsigned(x)));
   if(c>0){g.add(V,x,c);pos+=c;}else if(c<0)g.add(x,V+1,-c);
   if(T[x])g.add(V,x,BIG);
   for(int y:prereq[x]){assert(allowed[y]);g.add(x,y,BIG);}
  }
  assert(pos<BIG);I value=pos-g.run(V,V+1);
  I needed=I(a)*low1+I(b)*low2-I(la)*d;
  if(value<needed){cout<<"flow closes rank "<<r<<" weights "<<la<<' '<<a<<' '<<b<<" margin "<<needed-value<<'\n';return true;}
 }
 return false;
}
void check_shape(const vector<int>& F){
 using namespace newq12;++shapes;int r=F.size();vector<int> distF(1<<m,INF);queue<int>q;
 for(int x:F){distF[x]=0;q.push(x);}while(!q.empty()){int x=q.front();q.pop();for(int j=0;j<m;j++){int y=x^(1<<j);if(distF[y]>distF[x]+1){distF[y]=distF[x]+1;q.push(y);}}}
 auto L=[&](int k){Face l{};for(int x=0;x<(1<<m);x++){int i=__builtin_popcount(unsigned(x));if(distF[x]<=k+1)++l[i];if(distF[x]<=k)++l[i+1];}return l;};
 Face l0=L(0);if(excess(l0)>0)return;
 for(int k=1;k<n;k++){
  if(M[k]*r>I(N)*scale)break;Face l=L(k);int ex=excess(l);if(I(ex)*scale>=M[k]*r)return;
  for(int la=0;la<=12;la++)for(int mu=0;mu<=16;mu++){ex=max(ex,joint(l,l0,la,mu,16));if(I(ex)*scale>=M[k]*r)return;}
 }
 ++shape_left;vector<int> dist(V);for(int x=0;x<V;x++)dist[x]=max(0,distF[x>>1]-(1-(x&1)));
 if(flow_closes(dist,r))++certified;else{cout<<"UNCLOSED rank "<<r;for(int x:F)cout<<' '<<x;cout<<'\n';}
}
// All shifted downsets with exactly the specified grade counts. Descending
// masks respect all adjacent shifts; subfaces must have been chosen earlier.
void exact_shapes(const Face&f){
 vector<int> F={0};vector<char> in(1<<m);in[0]=1;
 for(int j=m-f[1];j<m;j++){F.push_back(1<<j);in[1<<j]=1;}
 function<void(int)> grade=[&](int k){
  if(k>linkH||f[k]==0){check_shape(F);return;}
  vector<int> allowed;for(int x=(1<<m)-1;x>=0;x--)if(__builtin_popcount(unsigned(x))==k){bool ok=true;for(int j=0;j<m;j++)if((x>>j&1)&&!in[x^(1<<j)]){ok=false;break;}if(ok)allowed.push_back(x);}
  function<void(int,int)> choose=[&](int start,int left){
   if(left==0){grade(k+1);return;}
   for(int i=start;i+left<=int(allowed.size());i++){
    int x=allowed[i];bool ok=true;for(int j=0;j<m-1;j++)if((x>>j&3)==1&&!in[x^(3<<j)]){ok=false;break;}
    if(!ok)continue;F.push_back(x);in[x]=1;choose(i+1,left-1);in[x]=0;F.pop_back();
   }
  };
  choose(0,f[k]);
 };
 grade(2);
}
void stronger_second(const Face& f){
 using namespace newq12;int r=accumulate(f.begin(),f.end(),0);invalid=false;
 Face l0=active_L(f,0);if(invalid||excess(l0)>0)return;++two_fit;
 if(shell_closes(f,r))return;++two_fail;
 for(int k=1;k<n;k++){
  if(M[k]*r>I(N)*scale)break;Face l=active_L(f,k);if(invalid)return;int ex=excess(l);
  for(int la=0;la<=12;la++)for(int mu=0;mu<=16;mu++){ex=max(ex,joint(l,l0,la,mu,16));if(I(ex)*scale>=M[k]*r)return;}
 }
 ++profiles_left;exact_shapes(f);
}
}
int main(){
 using namespace newq12;using namespace completion;n=12;m=11;N=V;d=N/2-1;
 for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];
 edge_bounds();for(int i=1;i<=H;i++){lo[i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)lo[i][q]=kk(i,q,1);}capacities();constants();halved_bound();improved_constants();linkH=H-1;ideals();
 for(int k=0;k<=m;k++)for(int i=0;i<=m-k;i++){up[k][i].resize(bin(m,i)+1);for(int q=0;q<=bin(m,i);q++)up[k][i][q]=kk(m-i,q,k);}
 for(int a=0;a<=m;a++)for(int k=0;k<=a;k++)for(int i=1;i<=a-k;i++){active_up[a][k][i].resize(bin(a,i)+1);for(int q=0;q<=bin(a,i);q++)active_up[a][k][i][q]=kk(a-i,q,k);}
 Face f{};f[0]=1;enumerate_new(f,1,1);
 for(int a=0;a<=m;a++)for(int i=2;i<=linkH;i++)if(maxq[a][i])Uniform(a,i,maxq[a][i],maxl[a][i]).run();
 use_two=true;for(const Face&f:pending)stronger_second(f);
 cout<<"all="<<all<<" active_fit="<<active_fit<<" active_fail="<<pending.size()<<" two_fit="<<two_fit<<" two_fail="<<two_fail<<" profiles_left="<<profiles_left<<" shapes="<<shapes<<" shape_left="<<shape_left<<" certified="<<certified<<'\n';
 assert(all==251075&&active_fit==124574&&pending.size()==33912&&two_fit==2835&&two_fail==406&&profiles_left==98&&shapes==720&&shape_left==16&&certified==shape_left);
}

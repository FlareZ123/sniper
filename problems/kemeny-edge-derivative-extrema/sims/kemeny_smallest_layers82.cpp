// Independent complete rooted-distance-layer enumeration; no graph dataset.
// Reuse the checked integer grounded-inverse primitives from the graph6 replay.
#define main graph6_verifier_main
#include "kemeny_smallest_counterexample82.cpp"
#undef main
#include <algorithm>
#include <vector>
using namespace std;
constexpr I LIMIT=1000000000000LL;
U choose[46][46]{};
U extcount(int r,int need){U s=0;for(int j=max(0,need);j<=r;j++)s+=choose[r][j];return s;}
struct Search{
 Graph g;Inverse inv;int n,disty,y,minedges;I Lnum,Lden;
 vector<int>sizes,starts,lay;vector<pair<int,int>> optional;
 U covered=0,pruned=0,exact=0,res_safe=0,patterns=0,nodes=0,ties=0;
 Search(int nn):n(nn),Lnum(I(n)*n*(n-2)*(n-2)),Lden(6*(n-1)){g.n=n;}
 void add(int u,int v){assert(!(g.nbr[u]&(1u<<v)));g.nbr[u]|=1u<<v;g.nbr[v]|=1u<<u;g.deg[u]++;g.deg[v]++;g.q+=2;}
 void del(int u,int v){assert(g.nbr[u]&(1u<<v));g.nbr[u]^=1u<<v;g.nbr[v]^=1u<<u;g.deg[u]--;g.deg[v]--;g.q-=2;}
 I det(bool remove_y){
   I A[10][10]{};int m=0,vs[10];for(int i=1;i<n;i++)if(!remove_y||i!=y)vs[m++]=i;
   if(!m)return 1;
   for(int i=0;i<m;i++)for(int j=0;j<=i;j++)A[i][j]=(i==j?g.deg[vs[i]]:-int((g.nbr[vs[i]]>>vs[j])&1));
   I prev=1;
   for(int k=0;k<m-1;k++){
     I p=A[k][k];assert(p>0&&p<=LIMIT);
     for(int i=k+1;i<m;i++)for(int j=k+1;j<=i;j++){
        I z=p*A[i][j]-A[i][k]*A[j][k];assert(z%prev==0);A[i][j]=z/prev;assert(-LIMIT<=A[i][j]&&A[i][j]<=LIMIT);
     }prev=p;
   }
   assert(A[m-1][m-1]>0&&A[m-1][m-1]<=LIMIT);return A[m-1][m-1];
 }
 void exact_check(I de,I nu){
    inv.calc(g);I r=inv.rnum(0,y);assert(r>0&&r*de==nu*inv.det);
    I den=I(g.q)*g.q*inv.det*inv.det;I fa=0,fb=0,s1=0,s2=0;
    for(int i=0;i<n;i++){
      I phi=inv.adj[i][0]-inv.adj[i][y];s1+=I(g.deg[i])*phi;s2+=I(g.deg[i])*phi*phi;
      I ai=(i==0?g.q:0)-g.deg[i],bi=(i==y?g.q:0)-g.deg[i];
      for(int j=0;j<n;j++){
        I aj=(j==0?g.q:0)-g.deg[j],bj=(j==y?g.q:0)-g.deg[j];fa+=ai*aj*inv.adj[i][j];fb+=bi*bj*inv.adj[i][j];
      }
    }
    I num=(fa+fb)*inv.det-I(g.q)*(I(g.q)*s2-s1*s1);
    I cmp=num*Lden+Lnum*den;
    if(cmp<0){cerr<<"COUNTEREXAMPLE n="<<n<<" y="<<y<<" edges="<<g.q/2<<"\n";abort();}
    if(cmp==0){ties++;assert(g.q==2*(n-1)&&g.deg[0]==1&&g.deg[y]==1);for(int i=0;i<n;i++)assert(g.deg[i]<=2);}
 }
 void branch(int start){
    int r=int(optional.size())-start;int need=minedges-g.q/2;if(need>r)return;
    nodes++;I de=det(false),nu=det(true);
    if(I(g.q+2*r)*nu*nu*Lden<4*Lnum*de*de){U c=extcount(r,need);covered+=c;pruned+=c;return;}
    if(need<=0){covered++;if(I(g.q)*nu*nu*Lden<4*Lnum*de*de)res_safe++;else{exact++;exact_check(de,nu);}}
    for(int i=start;i<int(optional.size());i++){
       if(g.q/2+int(optional.size())-i<minedges)break;
       auto [u,v]=optional[i];add(u,v);branch(i+1);del(u,v);
    }
 }
 void masks(int v,int lower){
    if(v==n){
       if(g.q/2+int(optional.size())<minedges)return;
       patterns++;branch(0);return;
    }
    int i=lay[v],p=sizes[i-1],s=starts[i-1];bool first=v==starts[i];
    if(first)lower=1;
    for(unsigned m=lower;m<(1u<<p);m++){
       unsigned bits=m;while(bits){int j=__builtin_ctz(bits);bits&=bits-1;add(s+j,v);}
       masks(v+1,v==y?1:m);
       bits=m;while(bits){int j=__builtin_ctz(bits);bits&=bits-1;del(s+j,v);}
    }
 }
 void profile(){
    if(sizes.size()<(n>=8?4:2))return;
    starts.clear();lay.clear();optional.clear();int j=0;
    for(int i=0;i<int(sizes.size());i++){
       starts.push_back(j);for(int a=0;a<sizes[i];a++)lay.push_back(i);
       for(int a=0;a<sizes[i];a++)for(int b=a+1;b<sizes[i];b++)optional.emplace_back(j+a,j+b);
       j+=sizes[i];
    }
    assert(j==n);
    int maxe=optional.size();for(int i=1;i<int(sizes.size());i++)maxe+=sizes[i-1]*sizes[i];
    for(disty=(n>=8?3:1);disty<int(sizes.size());disty++){
       y=starts[disty];I div=I(disty)*disty*Lden;minedges=int((2*Lnum+div-1)/div);
       if(minedges>maxe)continue;
       masks(1,1);assert(g.q==0);
    }
 }
 void comp(int left){if(!left){profile();return;}for(int x=1;x<=left;x++){sizes.push_back(x);comp(left-x);sizes.pop_back();}}
 void run(){
    assert(n>=2&&n<=10);
    if(n>=8){
      assert(I(n)*(n-1)*Lden<4*Lnum); // adjacent
      assert(I(n*(n-1)-2)*Lden<Lnum); // distance two, nonedge
    }
    sizes={1};comp(n-1);
    assert(covered==pruned+res_safe+exact);assert(ties==1);
    const U counts[]={0,0,1,4,10,117,890,6577,158315,4493817,88834258};
    assert(covered==counts[n]);
    cout<<"LAYER PASS n="<<n<<" covered="<<covered<<" pruned="<<pruned<<" resistance-safe="<<res_safe<<" exact="<<exact<<" patterns="<<patterns<<" nodes="<<nodes<<" ties="<<ties<<"\n";
 }
};
int main(int argc,char**argv){
 for(int i=0;i<46;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
 assert(argc==2);Search(atoi(argv[1])).run();
}

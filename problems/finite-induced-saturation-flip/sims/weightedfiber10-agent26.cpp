#define main unweighted_fiber_main
#include "type0fiber26.cpp"
#undef main
// Exact labeled heavy-bag compatible guard clearing through 10 actual vertices.
// Test and mask utilities come from the original unweighted source; no canonical quotient here.
std::map<Counts,Test> tests;
Test& test(Counts k){auto it=tests.find(k);if(it==tests.end())it=tests.try_emplace(k,k).first;return it->second;}
bool adj(U g,int a,int b){return a!=b&&(g&bit(a,b));}
bool rep(U g,Counts k,const std::vector<int>&col,int u,int v,int rt,int ct,int r,int s,int i,int j){
 int tags[10],st[10],n=0;Counts K{};
 auto add=[&](int a,int t){tags[n]=a;st[n++]=t;K[col[a]]++;};
 for(int a=0;a<size(k);a++){
  if(a==u){if(i)add(a,1);if(j)add(a,2);if(r-i-(j!=0)>0)add(a,0);}
  else if(a==v){if(j)add(a,1);if(s-j>0)add(a,0);}
  else add(a,0);
 }
 assert(n<=9);U h=0;
 for(int b=1;b<n;b++)for(int a=0;a<b;a++){
  int x=tags[a],y=tags[b],p=st[a],q=st[b];bool e;
  if(x==y)e=x==u?rt:ct;
  else if((x==u&&y==v)||(x==v&&y==u)){
   if(x!=u)std::swap(p,q);
   e=adj(g,x,y)^(p==1||(p==2&&q==1));
  }else e=adj(g,x,y);
  if(e)h|=bit(a,b);
 }
 auto&T=test(K);return T.ok(h,T.all);
}
bool roworder(U g,Counts k,const std::vector<int>&col,const std::vector<int>&w,int u,int v){
 int r=w[u],s=w[v];
 for(int a=0;a<2;a++)for(int b=0;b<2;b++){
  bool ok=true;
  for(int i=0;i<r&&ok;i++)for(int j=0;j<s&&ok;j++)
   ok=rep(g,k,col,u,v,a,b,r,s,i,j);
  if(ok)return true;
 }
 return false;
}
bool block(U g,Counts k,const std::vector<int>&col,const std::vector<int>&w,int u,int v){
 if(w[u]==1&&w[v]==1)return true;
 if(w[u]==1)std::swap(u,v);
 if(w[v]==1){ // one heavy row bag: all nontrivial splits have identical 2+1 representative.
  for(int a=0;a<2;a++)if(rep(g,k,col,u,v,a,0,w[u],1,1,0))return true;
  return false;
 }
 return roworder(g,k,col,w,u,v)||roworder(g,k,col,w,v,u);
}
unsigned long long profiles=0,total=0,reached=0,failed=0;
void analyzeW(Counts k,const std::vector<U>&states,const std::vector<int>&w){
 int n=size(k);auto&T=test(k);const auto&col=T.col;std::vector<uint8_t> flags(1ull<<T.ne,0);std::vector<U> queue;queue.reserve(states.size());
 for(U g:states){flags[g]=1;if(T.target(g)){flags[g]=2;queue.push_back(g);}}
 size_t bad=0;
 for(size_t h=0;h<queue.size();h++){U g=queue[h];for(int j=1;j<n;j++)for(int i=0;i<j;i++){
  U z=g^bit(i,j);if(flags[z]!=1)continue;
  if(block(g,k,col,w,i,j)){flags[z]=2;queue.push_back(z);}else bad++;
 }}
 profiles++;total+=states.size();reached+=queue.size();failed+=bad;
 std::cout<<"W "<<k[0]<<","<<k[1]<<","<<k[2]<<" w=";for(int x:w)std::cout<<x<<",";
 std::cout<<" states="<<states.size()<<" reached="<<queue.size()<<" missed="<<states.size()-queue.size()<<" failed="<<bad<<std::endl;
 if(queue.size()!=states.size()){for(U g:states)if(flags[g]!=2)std::cout<<"WBAD "<<g<<std::endl;}
}
int main(int argc,char**argv){initBull();int lim=argc>1?atoi(argv[1]):10;assert(lim<=10);
 for(int n=3;n<=lim-3;n++)for(int c=1;c<n-1;c++)for(int e=1;e<n-c;e++){
  int f=n-c-e;if(e>f)continue;Counts k{c,e,f};auto&T=test(k);std::vector<U> states;
  for(U g=0;g<(1ull<<T.ne);g++)if(T.ok(g,T.all))states.push_back(g);
  std::vector<int> loc{0,c,c+e};
  for(int h:loc)for(int w=4;w<=lim-n+1;w++){std::vector<int> ws(n,1);ws[h]=w;analyzeW(k,states,ws);}
  if(n<=lim-6){
   // Two heavy bags. Choose representatives of unordered pair of colors; if equal, the first two of that color.
   for(int a=0;a<3;a++)for(int b=a;b<3;b++){
    if(a==b&&k[a]<2)continue;int i=loc[a],j=loc[b]+(a==b);
    for(int x=4;x<=lim-n-2;x++)for(int y=4;y<=lim-n+2-x;y++){
     std::vector<int> ws(n,1);ws[i]=x;ws[j]=y;analyzeW(k,states,ws);
    }
   }
  }
 }
 std::cout<<"TOTAL profiles="<<profiles<<" states="<<total<<" reached="<<reached<<" failed="<<failed<<std::endl;
}
